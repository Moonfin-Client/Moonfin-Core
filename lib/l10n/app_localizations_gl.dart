// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Recheo';

  @override
  String get animeMarkerMixed => 'Mixto';

  @override
  String get animeMarkerAnimeCanon => 'Canon do anime';

  @override
  String get animeMarkerMangaCanon => 'Canon do manga';

  @override
  String get animeMarkerSubbed => 'Subtitulado';

  @override
  String get animeMarkerDubbed => 'Dobrado';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subtitulado/Dobrado';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dob';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dob';

  @override
  String get animeMarkerPending => 'Pendente';

  @override
  String get animeMarkerRecap => 'Resumo';

  @override
  String get interfaceLanguage => 'Idioma da interface';

  @override
  String get systemLanguageDefault => 'Predeterminado do sistema';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signingIn => 'Iniciando sesión...';

  @override
  String get empty => 'Baleiro';

  @override
  String connectingToServer(String serverName) {
    return 'Conectando a $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Contrasinal';

  @override
  String get username => 'Nome de usuario';

  @override
  String get email => 'Correo electrónico';

  @override
  String get quickConnectInstruction =>
      'Introduce este código no panel web do teu servidor:';

  @override
  String get quickConnectScanHint =>
      'Ou escanea isto cun teléfono coa sesión iniciada no teu servidor';

  @override
  String get quickConnectTapOrScanHint =>
      'Toca para aprobar no teu navegador ou escanea este código con outro dispositivo';

  @override
  String get timesUpTitle => 'Rematou o tempo';

  @override
  String get timesUpMessage => 'Esta conta non está dispoñible agora mesmo.';

  @override
  String timesUpMessageNamed(String name) {
    return 'A conta de $name non está dispoñible agora mesmo.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'De volta en $minutes minutos',
      one: 'De volta en 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Podes usalo de novo hoxe ás $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Podes usalo de novo mañá ás $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Podes usalo de novo o $day ás $time.';
  }

  @override
  String get waitingForAuthorization => 'Agardando autorización...';

  @override
  String get back => 'Atrás';

  @override
  String get serverUnavailable => 'O servidor non está dispoñible';

  @override
  String get loginFailed => 'Fallou o inicio de sesión';

  @override
  String get loginForbidden =>
      'Esta conta non pode iniciar sesión agora mesmo. Pode que estea fóra do horario permitido, bloqueada ou desactivada. Téntao máis tarde ou consulta cun administrador.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect non dispoñible: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect non dispoñible ($status): $detail';
  }

  @override
  String get whosWatching => 'Quen está mirando?';

  @override
  String get signedInOnThisDevice => 'Sesión iniciada neste dispositivo';

  @override
  String get pinRequired => 'PIN obrigatorio';

  @override
  String get passwordRequired => 'Contrasinal obrigatorio';

  @override
  String continueAsUser(String name) {
    return 'Continuar como $name';
  }

  @override
  String switchToUser(String name) {
    return 'Cambiar a $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Sesión iniciada como $user en $server';
  }

  @override
  String get accountActive => 'Activo';

  @override
  String get profilePictureChange => 'Cambiar imaxe';

  @override
  String get profilePictureRemove => 'Eliminar imaxe';

  @override
  String get profilePictureEditHint => 'Cambiar imaxe de perfil';

  @override
  String profilePictureUnsupported(String server) {
    return 'Esta imaxe non se pode usar como imaxe de perfil en $server';
  }

  @override
  String get profilePictureFailed =>
      'Non se puido actualizar a imaxe de perfil';

  @override
  String get avatarPickerTitle => 'Escoller un avatar';

  @override
  String get avatarPickerSubtitle =>
      'Esta será a túa imaxe de perfil neste servidor.';

  @override
  String get avatarPickerPeople => 'Persoas';

  @override
  String get avatarPickerAnimals => 'Animais';

  @override
  String get avatarPickerUse => 'Usar este avatar';

  @override
  String get avatarPickerUpdated => 'Imaxe de perfil actualizada';

  @override
  String get avatarPickerUploadPhoto => 'Subir unha foto';

  @override
  String get avatarPickerNow => 'Agora';

  @override
  String get avatarPickerNew => 'Nova';

  @override
  String get avatarPickerYourPicture => 'A túa imaxe actual';

  @override
  String get avatarPickerKeepCurrent => 'Manter a imaxe actual';

  @override
  String get addUser => 'Engadir usuario';

  @override
  String get selectServer => 'Seleccione Servidor';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versión $version';
  }

  @override
  String get savedServers => 'Servidores gardados';

  @override
  String get discoveredServers => 'Servidores descubertos';

  @override
  String get noneFound => 'Non se atopou ningún';

  @override
  String get unableToConnectToServer => 'Non se puido conectar ao servidor';

  @override
  String get addServer => 'Engadir servidor';

  @override
  String get embyConnect => 'Emby Conectar';

  @override
  String get removeServer => 'Eliminar servidor';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Queres eliminar \"$serverName\" dos teus servidores?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get remove => 'Retirar';

  @override
  String get connectToServer => 'Conectar ao servidor';

  @override
  String get serverAddress => 'Enderezo do servidor';

  @override
  String get serverAddressHint => 'https://o-teu-servidor.exemplo.com';

  @override
  String get connect => 'Conectar';

  @override
  String get secureStorageUnavailable => 'Almacenamento seguro non dispoñible';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin non puido acceder ao teu anel de chaves do sistema. O inicio de sesión pode continuar, pero é posible que o almacenamento seguro de tokens non estea dispoñible ata que se desbloquee o anel de chaves.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema da aplicación';

  @override
  String get detailScreenStyle => 'Estilo da pantalla de detalles';

  @override
  String get detailScreenStyleSubtitle =>
      'Clásico é a disposición centrada orixinal de Moonfin. Moderno é unha disposición cinematográfica adaptable.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Úsase para música, libros e listas de reprodución mentres o deseño de $themeName está activado';
  }

  @override
  String get detailScreenStyleMoonfin => 'Clásico';

  @override
  String get detailScreenStyleModern => 'Moderno';

  @override
  String get detailScreenStyleSpotlight => 'Destaque';

  @override
  String get spotlightMoreActions => 'Máis accións';

  @override
  String get spotlightCastCrewStudios => 'Elenco, equipo técnico e estudios';

  @override
  String get spotlightChaptersExtras => 'Capítulos e extras';

  @override
  String get spotlightFileDetails => 'Detalles do ficheiro';

  @override
  String get spotlightSimilarRecommendations => 'Similares e recomendacións';

  @override
  String get spotlightSeasonsEpisodes => 'Tempadas e episodios';

  @override
  String get spotlightMoreEpisodes => 'Máis episodios';

  @override
  String get spotlightFilmography => 'Filmografía';

  @override
  String get spotlightCollectionsCard => 'Coleccións';

  @override
  String get spotlightPlaylistOrder => 'Orde da lista de reprodución';

  @override
  String get spotlightMoviesAndShows => 'Películas e series';

  @override
  String get spotlightSimilarSeerr => 'Similares (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Recomendacións (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persoas',
      one: '1 persoa',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count datos',
      one: '1 dato',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etiquetas',
      one: '1 etiqueta',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estudios',
      one: '1 estudio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos',
      one: '1 capítulo',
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
      other: '$count tempadas',
      one: '1 tempada',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count películas',
      one: '1 película',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count álbums',
      one: '1 álbum',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coleccións',
      one: '1 colección',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count títulos',
      one: '1 título',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalista';

  @override
  String get detailScreenStyleStage => 'Escenario';

  @override
  String get detailScreenStylePremiere => 'Estrea';

  @override
  String get detailScreenStyleQuickLook => 'Vista rápida';

  @override
  String get detailScreenStyleFrost => 'Xeada';

  @override
  String get detailScreenStyleMarquee => 'Marquesiña';

  @override
  String get quickLookOpenFullPage => 'Abrir páxina completa';

  @override
  String get quickLookBackToClose => 'Atrás para pechar';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played de $total';
  }

  @override
  String get expandedTabs => 'Pestanas despregadas';

  @override
  String get expandedTabsSubtitle =>
      'Mostra automaticamente o contido das pestanas mentres navegas por elas. Desactívao para abrir e pechar cada pestana manualmente.';

  @override
  String get showTechnicalDetails => 'Mostrar os detalles técnicos?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Mostra o códec, a resolución e a información do fluxo no resumo do báner';

  @override
  String get detailShowFullDate => 'Mostrar data completa';

  @override
  String get detailShowFullDateSubtitle =>
      'Mostrar a data completa de estrea ou emisión en lugar de só o ano nas páxinas de detalles';

  @override
  String get recommendationSystem => 'Sistema de recomendacións';

  @override
  String get recommendationSystemSubtitle =>
      'Usa o algoritmo local de recomendacións de Moonfin (Recomendacións Moonfin) ou as métricas de similitude en liña de TMDb. Nota: as recomendacións en liña requiren a integración con Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Recomendacións Moonfin';

  @override
  String get recommendationSystemJellyfin => 'Recomendacións do servidor';

  @override
  String get recommendationSystemTmdb => 'Similitude de TMDb';

  @override
  String get recommendationSystemHybrid => 'Híbrido';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Aplicar o límite de clasificación parental?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limita as suxestións de Recomendacións Moonfin segundo a clasificación parental do contido de destino';

  @override
  String get interfaceStyle => 'Estilo da interface';

  @override
  String get interfaceStyleSubtitle =>
      'Automático adáptase ao teu dispositivo. Escolle Apple ou Material para forzar un aspecto concreto.';

  @override
  String get appIcon => 'Icona da aplicación';

  @override
  String get appIconClassic => 'Clásico';

  @override
  String get appIconDeepSea => 'Mar profundo';

  @override
  String get appIconPearl => 'Perla';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Solpor';

  @override
  String get appIconEmber => 'Brasa';

  @override
  String get appIconLagoon => 'Lagoa';

  @override
  String get appIconGilded => 'Dourado';

  @override
  String get appIconNeon => 'Neón';

  @override
  String get appIconGraphite => 'Grafito';

  @override
  String get appIconBlossom => 'Flor';

  @override
  String get appIconStarlight => 'Luz estelar';

  @override
  String get appIconAndroidCloses =>
      'Moonfin pecharase para cambiar a icona. Ábreo de novo desde a nova icona.';

  @override
  String get interfaceStyleAutomatic => 'Automático';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Deseño da interface';

  @override
  String get interfaceLayoutSubtitle =>
      'Substitúe o deseño detectado se o dispositivo se recoñece mal. Reinicia Moonfin para aplicar os cambios.';

  @override
  String get interfaceLayoutAutomatic => 'Automático';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Escritorio';

  @override
  String get interfaceLayoutPhone => 'Teléfono';

  @override
  String get glassQuality => 'Calidade de Glass';

  @override
  String get oledMode => 'Modo OLED';

  @override
  String get oledModeSubtitle =>
      'Intensifica os negros e realza as imaxes. Ideal para pantallas OLED.';

  @override
  String get oledModeSubtle => 'Sutil';

  @override
  String get oledModeVivid => 'Vívido';

  @override
  String get glassQualitySubtitle =>
      'Auto escolle o mellor efecto Glass para este dispositivo. Completo forza un desenfoque real; Reducido usa un efecto lixeiro que aforra enerxía da GPU.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Completo';

  @override
  String get glassQualityReduced => 'Reducido';

  @override
  String get performanceMode => 'Rendemento';

  @override
  String get performanceModeSubtitle =>
      'Automático analiza este dispositivo e limita os recursos nos que teñen pouca memoria: mantén menos imaxes en memoria e deixa os tráilers como imaxes fixas. Ten pleno efecto no seguinte inicio.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Estándar';

  @override
  String get performanceModeReduced => 'Reducido';

  @override
  String get rendererMode => 'Renderizador';

  @override
  String get rendererModeSubtitle =>
      'Automático usa Impeller nos dispositivos onde os gráficos o executan con fluidez e Skia no resto. Escolle Skia se as animacións ou o vídeo se ven mal. Aplícase no seguinte inicio.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Desactivado porque o rendemento está configurado como Reducido neste dispositivo';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Cambia entre Moonfin e Neon Pulse sen reiniciar a aplicación';

  @override
  String get customThemeTitle => 'Tema personalizado';

  @override
  String get customThemeSubtitle =>
      'Os temas personalizados modifican os elementos visuais de todo Moonfin. Escolle unha destas opcións segundo o teu estilo.';

  @override
  String get keyboardStyle => 'Estilo do teclado';

  @override
  String get keyboardStyleDescription =>
      'Nativo usa o teclado propio da túa TV. Clásico é o teclado orixinal de Moonfin. Cristal é un panel translúcido con teclas máis grandes. Acoplado ocupa a parte inferior da pantalla e mostra o que escribes enriba das teclas.';

  @override
  String get keyboardStyleNative => 'Nativo';

  @override
  String get keyboardStyleClassic => 'Clásico';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Acoplado';

  @override
  String get keyboardSpace => 'espazo';

  @override
  String get keyboardHoldForAccents => 'mantén premido para os acentos';

  @override
  String get keyboardClose => 'pechar';

  @override
  String get controller => 'Mando';

  @override
  String get gamepadNavigation => 'Navegación con mando';

  @override
  String get gamepadNavigationDescription =>
      'Permite mover o foco e seleccionar elementos cun mando conectado';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Look actual de Moonfin que todos che gustaron';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Estilo Synthwave con brillo magenta, texto cian e contraste cromado máis forte';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Estilo Liquid Glass cun fondo de degradado en movemento, superficies esmeriladas e acento azul Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Estilo retro de pixel art cunha paleta contundente, bordos cadrados, sombras marcadas e unha tipografía de píxeles';

  @override
  String get embyConnectSignInSubtitle =>
      'Inicia sesión coa túa conta de Emby Connect';

  @override
  String get emailOrUsername => 'Correo electrónico ou nome de usuario';

  @override
  String get selectAServer => 'Seleccione un servidor';

  @override
  String get tryAgain => 'Téntao de novo';

  @override
  String get noLinkedServers =>
      'Non hai servidores vinculados a esta conta de Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'As credenciais de Emby Connect non son válidas';

  @override
  String get invalidEmbyConnectLogin =>
      'Nome de usuario ou contrasinal de Emby Connect non válido';

  @override
  String get embyConnectExchangeNotSupported =>
      'O servidor non admite o intercambio Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Erro de rede ao contactar con Emby Connect ou co servidor seleccionado';

  @override
  String get signInWithPlex => 'Iniciar sesión con Plex';

  @override
  String get plexLinkInstructions =>
      'Accede a plex.tv/link en calquera dispositivo e introduce este código';

  @override
  String get plexOpenLink => 'Abrir plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Agardando a que aprobes o código...';

  @override
  String get plexSignInWithPassword => 'Iniciar sesión cun contrasinal';

  @override
  String get plexVerificationCode => 'Código de verificación';

  @override
  String get plexNoServers => 'Non se atoparon servidores de Plex nesta conta';

  @override
  String get loadingLinkedServers => 'Cargando servidores vinculados...';

  @override
  String get connectingToServerEllipsis => 'Conectando ao servidor...';

  @override
  String get noReachableAddress =>
      'Non se proporcionou ningún enderezo accesible';

  @override
  String get invalidServerExchangeResponse =>
      'Resposta non válida do punto final de intercambio do servidor';

  @override
  String unableToConnectTo(String target) {
    return 'Non se puido conectar a $target';
  }

  @override
  String get exitApp => 'Saír de Moonfin?';

  @override
  String get exitAppConfirmation => 'Estás seguro de que queres saír?';

  @override
  String get exit => 'Saír';

  @override
  String get gameMenu => 'Menú';

  @override
  String get gamePaused => 'Pausado';

  @override
  String get gameSaveState => 'Gardar estado';

  @override
  String get games => 'Xogos';

  @override
  String get gameLoadState => 'Cargar estado';

  @override
  String get gameFastForward => 'Avance rápido';

  @override
  String get gameOrientation => 'Orientación do xogo';

  @override
  String get gameOrientationSubtitle => 'Orientación da pantalla ao xogar';

  @override
  String get landscape => 'Horizontal';

  @override
  String get portrait => 'Vertical';

  @override
  String get gameEmulatorSettings => 'Configuración do emulador';

  @override
  String get gameNoCoreOptions => 'Este núcleo non ten opcións axustables.';

  @override
  String get gameHoldToOpenMenu => 'Mantén premido para abrir o menú';

  @override
  String get gameKeepPlaying => 'Seguir xogando';

  @override
  String get gameSaveAndExit => 'Gardar e saír';

  @override
  String get gameExitGame => 'Saír do xogo';

  @override
  String get gameSavingBeforeExit => 'Gardando…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Non se puido gardar o estado. Segues xogando.';

  @override
  String get gamePlaybackUnsupported =>
      'Aínda non se poden executar xogos neste dispositivo.';

  @override
  String get noHomeRowsLoaded => 'Non se puideron cargar filas de inicio';

  @override
  String get noHomeRowsHint =>
      'Proba a actualizar ou reducir as seccións de casa activas.';

  @override
  String get retryHomeRows => 'Volve tentar as filas de inicio';

  @override
  String get guide => 'Guía';

  @override
  String get recordings => 'Gravacións';

  @override
  String get schedule => 'Horario';

  @override
  String get series => 'Series';

  @override
  String get noItemsFound => 'Non se atoparon elementos';

  @override
  String get home => 'Inicio';

  @override
  String get browseAll => 'Explorar todo';

  @override
  String get genres => 'Xéneros';

  @override
  String get collectionPlaceholder =>
      'Os elementos da colección aparecerán aquí';

  @override
  String get browseByLetter => 'Navega por letra';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'A navegación alfabética aparecerá aquí';

  @override
  String get suggestions => 'Suxestións';

  @override
  String get suggestionsPlaceholder => 'Os elementos suxeridos aparecerán aquí';

  @override
  String get failedToLoadLibraries =>
      'Produciuse un erro ao cargar as bibliotecas';

  @override
  String get noLibrariesFound => 'Non se atoparon bibliotecas';

  @override
  String get library => 'Biblioteca';

  @override
  String get displaySettings => 'Configuración de visualización';

  @override
  String get allGenres => 'Todos os xéneros';

  @override
  String get noGenresFound => 'Non se atopou ningún xénero';

  @override
  String failedToLoadFolderError(String error) {
    return 'Produciuse un erro ao cargar o cartafol: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Este cartafol está baleiro';

  @override
  String itemCountLabel(int count) {
    return '$count elementos';
  }

  @override
  String get failedToLoadFavorites =>
      'Produciuse un erro ao cargar os favoritos';

  @override
  String get retry => 'Volve tentar';

  @override
  String get noFavoritesYet => 'Aínda non hai favoritos';

  @override
  String get favorites => 'Favoritos';

  @override
  String totalCountItems(int count) {
    return '$count Elementos';
  }

  @override
  String get continuing => 'Continuando';

  @override
  String get ended => 'Rematou';

  @override
  String get seriesStatusUnreleased => 'Sen estrear';

  @override
  String get sortAndFilter => 'Ordenar e filtrar';

  @override
  String get type => 'Tipo';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get display => 'Mostrar';

  @override
  String get imageType => 'Tipo de imaxe';

  @override
  String get posterSize => 'Tamaño do póster';

  @override
  String get small => 'Pequeno';

  @override
  String get medium => 'Medio';

  @override
  String get large => 'Grande';

  @override
  String get extraLarge => 'Extra grande';

  @override
  String get uiScaleGrandparents => 'Avós';

  @override
  String get uiScaleGreatGrandparents => 'Bisavós';

  @override
  String get scrollDirection => 'Dirección de desprazamento';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Xéneros';
  }

  @override
  String get views => 'Vistas';

  @override
  String get albums => 'Álbums';

  @override
  String get albumArtists => 'Artistas do álbum';

  @override
  String get artists => 'Artistas';

  @override
  String get bookmarks => 'Marcadores';

  @override
  String get noSavedBookmarks =>
      'Aínda non se gardou ningún marcador para este título.';

  @override
  String get openBook => 'Libro Aberto';

  @override
  String get chapter => 'Capítulo';

  @override
  String get page => 'Páx';

  @override
  String get bookmark => 'Marcador';

  @override
  String get justNow => 'Xusto agora';

  @override
  String minutesAgo(int count) {
    return 'hai ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'hai ${count}h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d hai';
  }

  @override
  String get discoverySubjects => 'Materias de descubrimento';

  @override
  String get apply => 'Aplicar';

  @override
  String get openLink => 'Abrir ligazón';

  @override
  String get scanWithYourPhone => 'Escanee co seu teléfono';

  @override
  String get audiobookGenres => 'Xéneros de audiolibros';

  @override
  String get scrollLeft => 'Desprácese á esquerda';

  @override
  String get scrollRight => 'Desprácese á dereita';

  @override
  String get scrollToTop => 'Ir ao principio';

  @override
  String get couldNotLoadGenre =>
      'Non se puido cargar este xénero neste momento.';

  @override
  String get continueReading => 'Continúe lendo';

  @override
  String get savedHighlights => 'Destacados gardados';

  @override
  String get continueListening => 'Seguir escoitando';

  @override
  String get listen => 'Escoita';

  @override
  String get resume => 'Retomar';

  @override
  String get failedToLoadLibrary => 'Produciuse un erro ao cargar a biblioteca';

  @override
  String get popularNow => 'Popular agora';

  @override
  String get savedForLater => 'Gardado para máis tarde';

  @override
  String get topListens => 'Principais escoitas';

  @override
  String get unreadDiscoveries => 'Descubrimentos sen ler';

  @override
  String get pickUpAgain => 'Recoller de novo';

  @override
  String get bookHighlightsDescription =>
      'Os teus libros con elementos destacados, favoritos ou progreso da lectura.';

  @override
  String get handPickedFromLibrary => 'Escollido a dedo da túa biblioteca.';

  @override
  String get handPickedFromListeningQueue =>
      'Escollido a dedo da túa cola de escoita.';

  @override
  String get booksWithHighlights =>
      'Libros con aspectos destacados, favoritos ou progreso da lectura.';

  @override
  String get jumpBackNarration => 'Volve á narración sen buscar o teu lugar.';

  @override
  String get unreadBooksReady =>
      'Libros sen ler listos para a próxima hora tranquila.';

  @override
  String get quickAccessFavorites =>
      'Acceso rápido aos libros aos que segues volvendo.';

  @override
  String get searchAudiobooks => 'Busca audiolibros';

  @override
  String get searchYourLibrary => 'Busca na túa biblioteca';

  @override
  String get pickUpStory => 'Retoma a historia onde a deixaches';

  @override
  String get savedPlacesChapters =>
      'Os teus lugares gardados e capítulos sen rematar';

  @override
  String authorsCount(int count) {
    return '$count autores';
  }

  @override
  String genresCount(int count) {
    return '$count xéneros';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent % completado';
  }

  @override
  String get readyWhenYouAre => 'Listo cando estea';

  @override
  String get details => 'Detalles';

  @override
  String get listeningRoom => 'Sala de audición';

  @override
  String get bookmarksAndProgress => 'Marcadores e progreso';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count títulos dispostos para a primeira lectura.';
  }

  @override
  String get titles => 'Títulos';

  @override
  String get allTitles => 'Todos os títulos';

  @override
  String get authors => 'Autores';

  @override
  String get browseByAuthor => 'Navegar por autor';

  @override
  String get browseByGenre => 'Buscar por xénero';

  @override
  String get discover => 'Descubrir';

  @override
  String get noBookmarkedItems =>
      'Aínda non hai elementos marcados como favoritos';

  @override
  String get nothingMatchesSection =>
      'Aínda non hai nada que coincida con esta sección. Proba con outra pestana ou volve despois de que remate a sincronización da biblioteca.';

  @override
  String get audiobooks => 'Audiolibros';

  @override
  String noLabelFound(String label) {
    return 'Non se atopou $label';
  }

  @override
  String get folder => 'Cartafol';

  @override
  String get filters => 'Filtros';

  @override
  String get readingStatus => 'Estado de lectura';

  @override
  String get playedStatus => 'Estado de xogo';

  @override
  String get readStatus => 'Ler';

  @override
  String get watched => 'Visto';

  @override
  String get unread => 'Non lido';

  @override
  String get unwatched => 'Non visto';

  @override
  String get seriesStatus => 'Estado da serie';

  @override
  String get allLibraries => 'Todas as bibliotecas';

  @override
  String get books => 'Libros';

  @override
  String get latestBooks => 'Últimos libros';

  @override
  String get latestAudiobooks => 'Últimos audiolibros';

  @override
  String get latestComics => 'Últimos cómics';

  @override
  String get comics => 'Cómics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Libro';

  @override
  String get bookFormatAudiobook => 'Audiolibro';

  @override
  String get bookFormatComic => 'Cómic';

  @override
  String get noBooksFound => 'Non se atoparon libros para este autor.';

  @override
  String get noBooksFoundDescription =>
      'Esta biblioteca aínda non contén libros, audiolibros nin cómics.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% lido';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get bookHeroRead => 'Ler';

  @override
  String get bookHeroListen => 'Escoitar';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Autor descoñecido';

  @override
  String get uncategorized => 'Sen categorizar';

  @override
  String get overview => 'Visión xeral';

  @override
  String get noLibrivoxDescription =>
      'LibriVox aínda non proporcionou ningunha descrición para este título.';

  @override
  String get readers => 'Lectores';

  @override
  String get openLinks => 'Abrir Ligazóns';

  @override
  String get librivoxPage => 'Páxina de LibriVox';

  @override
  String get internetArchive => 'Arquivo de Internet';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Descargar Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count seccións';
  }

  @override
  String firstPublished(int year) {
    return 'Publicado por primeira vez $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Aínda non hai unha visión xeral dispoñible en Open Library para este título.';

  @override
  String get subjects => 'Materias';

  @override
  String get all => 'Todos';

  @override
  String booksCount(int count) {
    return '$count libros';
  }

  @override
  String get couldNotLoadSubject =>
      'Non se puido cargar este asunto neste momento.';

  @override
  String get audiobookDetails => 'Detalles do audiolibro';

  @override
  String authorsCountTitle(int count) {
    return '$count Autores';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiolibros',
      one: '1 audiolibro',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lista de pistas';

  @override
  String get itemListPlaceholder => 'A lista de elementos aparecerá aquí';

  @override
  String get failedToLoad => 'Produciuse un erro ao cargar';

  @override
  String get delete => 'Eliminar';

  @override
  String get save => 'Gardar';

  @override
  String get moreLikeThis => 'Máis así';

  @override
  String get castAndCrew => 'Elenco e equipo';

  @override
  String get collection => 'Colección';

  @override
  String get episodes => 'Episodios';

  @override
  String get nextUp => 'A continuación';

  @override
  String get seasons => 'Tempadas';

  @override
  String get chapters => 'Capítulos';

  @override
  String get features => 'Características';

  @override
  String get movies => 'Películas';

  @override
  String get musicVideos => 'Videos musicais';

  @override
  String get other => 'Outros';

  @override
  String get discography => 'Discografía';

  @override
  String get similarArtists => 'Artistas similares';

  @override
  String get tableOfContents => 'Índice';

  @override
  String get tracklist => 'Lista de cancións';

  @override
  String discNumber(int number) {
    return 'Disco $number';
  }

  @override
  String get biography => 'Biografía';

  @override
  String get authorDetails => 'Detalles do autor';

  @override
  String get noOverviewAvailable =>
      'Aínda non hai unha visión xeral dispoñible para este título.';

  @override
  String get noBiographyAvailable =>
      'Non hai biografía dispoñible para este autor.';

  @override
  String get unableToLoadAuthorDetails =>
      'Non se poden cargar os detalles do autor neste momento.';

  @override
  String published(int year) {
    return 'Publicado $year';
  }

  @override
  String get publicationDateUnknown => 'Data de publicación descoñecida';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tempadas',
      one: '1 tempada',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Remata en $time';
  }

  @override
  String get items => 'Elementos';

  @override
  String get extras => 'Extras';

  @override
  String get additionalParts => 'Partes adicionais';

  @override
  String get behindTheScenes => 'Tras as cámaras';

  @override
  String get deletedScenes => 'Escenas eliminadas';

  @override
  String get featurettes => 'Reportaxes';

  @override
  String get interviews => 'Entrevistas';

  @override
  String get scenes => 'Escenas';

  @override
  String get shorts => 'Curtametraxes';

  @override
  String get trailers => 'Tráilers';

  @override
  String timeRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String endsIn(String time) {
    return 'Remata en $time';
  }

  @override
  String get view => 'Ver';

  @override
  String get resumeReading => 'Retomar a lectura';

  @override
  String get read => 'Ler';

  @override
  String resumeFrom(String position) {
    return 'Retomar de $position';
  }

  @override
  String get play => 'Reproducir';

  @override
  String get startOver => 'Comezar de novo';

  @override
  String get restart => 'Reiniciar';

  @override
  String get readOffline => 'Ler sen conexión';

  @override
  String get playOffline => 'Xoga sen conexión';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtítulos';

  @override
  String get version => 'Versión';

  @override
  String get cast => 'Transmitir';

  @override
  String get castMembers => 'Transmitir';

  @override
  String get trailer => 'Tráiler';

  @override
  String get finished => 'Rematou';

  @override
  String get favorited => 'Favorito';

  @override
  String get favorite => 'Favorito';

  @override
  String get playlist => 'Lista de reprodución';

  @override
  String get downloaded => 'Descargado';

  @override
  String get finalizingDownload => 'Finalizando…';

  @override
  String get queuedDownload => 'En cola';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count máis en cola',
      one: '1 máis en cola',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Descargar Todo';

  @override
  String get download => 'Descargar';

  @override
  String get deleteDownloaded => 'Eliminar descargado';

  @override
  String get goToSeries => 'Ir á Serie';

  @override
  String get goToAlbum => 'Ir ao álbum';

  @override
  String get goToArtist => 'Ir a Artista';

  @override
  String get goToAlbumOrArtist => 'Ir ao álbum ou ao artista';

  @override
  String get editMetadata => 'Editar metadatos';

  @override
  String get less => 'Menos';

  @override
  String get more => 'Máis';

  @override
  String get deleteItem => 'Eliminar elemento';

  @override
  String get deletePlaylist => 'Eliminar lista de reprodución';

  @override
  String get deletePlaylistMessage =>
      'Queres eliminar esta lista de reprodución do servidor?';

  @override
  String get deleteItemMessage => 'Queres eliminar este elemento do servidor?';

  @override
  String get failedToDeletePlaylist =>
      'Produciuse un erro ao eliminar a lista de reprodución';

  @override
  String get failedToDeleteItem => 'Produciuse un erro ao eliminar o elemento';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Non se puido completar a eliminación polo seguinte erro: $error';
  }

  @override
  String get renamePlaylist => 'Cambiar o nome da lista de reprodución';

  @override
  String get playlistName => 'Nome da lista de reprodución';

  @override
  String get deleteDownloadedAlbum => 'Eliminar o álbum descargado';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Queres eliminar as pistas descargadas para \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Elimináronse as pistas descargadas';

  @override
  String get downloadedTracksDeleteFailed =>
      'Non se puideron eliminar algunhas pistas descargadas';

  @override
  String get noTracksLoaded => 'Non se cargaron pistas';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Non se cargaron $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Descargando elementos $title ($count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Estás seguro de que queres eliminar \"$name\" do servidor? Esta acción non se pode desfacer.';
  }

  @override
  String get itemDeleted => 'Elemento eliminado';

  @override
  String get noPlayableTrailerFound =>
      'Non se atopou ningún tráiler reproducible.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Formato de libro non compatible: .$extension';
  }

  @override
  String get audioTrack => 'Pista de audio';

  @override
  String get noOtherAudioTracks => 'Non hai outras pistas de audio';

  @override
  String get subtitleTrack => 'Pista de subtítulos';

  @override
  String get none => 'Ningún';

  @override
  String get downloadSubtitlesLabel => 'Descargar subtítulos...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Busca usando o complemento OpenSubtitles';

  @override
  String get downloadSubtitles => 'Descargar subtítulos';

  @override
  String get searchingSubtitles => 'Buscando subtítulos…';

  @override
  String get fetchingSubtitles => 'Obtendo subtítulos';

  @override
  String get downloadingSubtitle => 'Descargando subtítulo…';

  @override
  String get selectedSubtitleInvalid =>
      'O subtítulo seleccionado non é válido.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtítulo descargado e seleccionado: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtítulos descargados. Pode tardar un momento en aparecer mentres Jellyfin actualiza o elemento.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Non se atoparon subtítulos remotos para $language.';
  }

  @override
  String get selectVersion => 'Seleccione Versión';

  @override
  String versionNumber(int number) {
    return 'Versión $number';
  }

  @override
  String get downloadAllQuality => 'Descargar todo — Calidade';

  @override
  String get downloadQuality => 'Descargar Calidade';

  @override
  String get downloadQualityHigh => 'Alto';

  @override
  String get downloadQualityMedium => 'Medio';

  @override
  String get downloadQualityLow => 'Baixo';

  @override
  String get downloadQualityMobile => 'Móbil';

  @override
  String get originalFileNoReencoding =>
      'Ficheiro orixinal, sen recodificación';

  @override
  String get originalFilesNoReencoding =>
      'Ficheiros orixinais, sen recodificación';

  @override
  String get noEpisodesLoaded => 'Non se cargaron episodios';

  @override
  String get downloadScopeTitle => 'Que descargar';

  @override
  String get downloadAllEpisodes => 'Todos os episodios';

  @override
  String get downloadUnwatchedEpisodes => 'Todos os episodios non vistos';

  @override
  String get downloadAllMovies => 'Todas as películas';

  @override
  String get downloadUnwatchedMovies => 'Todas as películas non vistas';

  @override
  String get downloadAllItems => 'Todos os elementos';

  @override
  String get downloadUnwatchedItems => 'Todos os elementos non vistos';

  @override
  String get downloadScopeLoading => 'Cargando elementos...';

  @override
  String get downloadScopeLoadFailed =>
      'Non se puideron cargar os elementos para descargar';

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
    return '$count sen determinar';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Descargando $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Eliminar ficheiros descargados';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Queres eliminar ficheiros locais para $typeLabel?\n\nIsto liberará espazo de almacenamento. Podes volver descargar máis tarde.';
  }

  @override
  String get downloadedFilesDeleted => 'Elimináronse os ficheiros descargados';

  @override
  String get failedToDeleteFiles =>
      'Produciuse un erro ao eliminar os ficheiros';

  @override
  String get deleteFiles => 'Eliminar ficheiros';

  @override
  String get director => 'DIRECTOR';

  @override
  String get starring => 'PROTAGONISTAS';

  @override
  String get directors => 'DIRECTORES';

  @override
  String get writer => 'GUIONISTA';

  @override
  String get writers => 'GUIONISTAS';

  @override
  String get episodeDirector => 'Director do episodio';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (director do episodio)';
  }

  @override
  String get episodeWriter => 'Guionista do episodio';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (guionista do episodio)';
  }

  @override
  String get guestStar => 'Estrela convidada';

  @override
  String guestStarWithRole(String role) {
    return '$role (estrela convidada)';
  }

  @override
  String get studio => 'ESTUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count máis';
  }

  @override
  String totalEpisodes(int count) {
    return 'Episodios de $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episodio $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Capítulo $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos',
      one: '1 capítulo',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Nacido $date';
  }

  @override
  String died(String date) {
    return 'Morreu $date';
  }

  @override
  String age(int age) {
    return 'Idade $age';
  }

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get readMore => 'Ler máis';

  @override
  String get shuffle => 'Aleatorio';

  @override
  String get shuffleAll => 'Reproducir todo en aleatorio';

  @override
  String get shuffleAllMusic => 'Reproducir toda a música en modo aleatorio';

  @override
  String get carSignInPrompt => 'Inicia sesión en Moonfin no teu teléfono';

  @override
  String get carServerUnreachable => 'Non se pode conectar co teu servidor';

  @override
  String get carListenNow => 'Escoitar agora';

  @override
  String get carRecentlyPlayed => 'Reproducido recentemente';

  @override
  String get carInstantMix => 'Mestura instantánea';

  @override
  String downloadsCount(int count) {
    return '$count descargas';
  }

  @override
  String get perfectMatch => 'Combinación perfecta';

  @override
  String get aiTranslated => 'Traducido por IA';

  @override
  String get machineTranslated => 'Tradución automática';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Estéreo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'O subtítulo remoto $action require o permiso de xestión de subtítulos Jellyfin para este usuario.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Non se puido atopar este elemento no servidor para o subtítulo remoto $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Fallou o subtítulo remoto $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Fallou o subtítulo remoto $action (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Produciuse un erro aos subtítulos remotos de $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'todos os episodios descargados para \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'todos os episodios descargados desta tempada';

  @override
  String get stillWatching => 'Aínda estás vendo?';

  @override
  String get unableToLoadTrailerStream =>
      'Non se puido cargar a emisión do tráiler.';

  @override
  String get trailerTimedOut =>
      'Esgotouse o tempo de espera do tráiler durante a carga.';

  @override
  String get playbackFailedForTrailer =>
      'Produciuse un erro na reprodución deste tráiler.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'A emisión non está dispoñible durante a reprodución sen conexión.';

  @override
  String castActionFailed(String label, String error) {
    return 'Fallou a acción de $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Produciuse un erro ao establecer o volume de emisión: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Controis';
  }

  @override
  String get deviceVolume => 'Volume do dispositivo';

  @override
  String get unavailable => 'Non dispoñible';

  @override
  String get pause => 'Pausa';

  @override
  String get syncPosition => 'Posición de sincronización';

  @override
  String stopCast(String label) {
    return 'Detén $label';
  }

  @override
  String get playerQueue => 'Cola de reprodución';

  @override
  String get playerPreviousQueueItem => 'Elemento anterior da cola';

  @override
  String get playerNextQueueItem => 'Seguinte elemento da cola';

  @override
  String get queueIsEmpty => 'A cola está baleira';

  @override
  String trackNumber(int number) {
    return 'Seguimento $number';
  }

  @override
  String get remotePlayback => 'Reprodución remota';

  @override
  String get castingToGoogleCast => 'Emitindo a Google Cast';

  @override
  String get castingViaAirPlay => 'Emisión a través de AirPlay';

  @override
  String get castingViaDlna => 'Emisión a través de DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundos';
  }

  @override
  String get longPressToUnlock => 'Mantén presionado para desbloquear';

  @override
  String get off => 'Desactivado';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automático';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Retraso de audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Retraso de subtítulos';

  @override
  String get reset => 'Restablecer';

  @override
  String get unknown => 'Descoñecido';

  @override
  String get unknownSize => 'Tamaño descoñecido';

  @override
  String get unknownCodec => 'Códec descoñecido';

  @override
  String get playbackInformation => 'Información de reprodución';

  @override
  String get showMpvStats => 'Mostrar estatísticas de mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Ocultar estatísticas de mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Mostrar estatísticas de reprodución';

  @override
  String get hidePlaybackStats => 'Ocultar estatísticas de reprodución';

  @override
  String get playbackStatsNetworkActivity => 'Actividade da rede';

  @override
  String get playbackStatsBufferHealth => 'Estado do búfer';

  @override
  String get playbackStatsBufferMemory => 'Memoria do búfer';

  @override
  String get playbackStatsRebuffers => 'Pausas do búfer';

  @override
  String get keyboardShortcutsTitle => 'Atallos de teclado';

  @override
  String get keyboardShortcutsSubtitle =>
      'Teclas para a aplicación, o reprodutor de vídeo e o lector';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Preme ? ou F1 mentres se reproduce un vídeo para ver esta lista sen saír do reprodutor.';

  @override
  String get keyboardShortcutsSectionApp => 'En todas partes';

  @override
  String get keyboardShortcutsSectionAppScope => 'En calquera pantalla';

  @override
  String get keyboardShortcutsSectionPlayer => 'Reprodutor de vídeo';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Mentres un vídeo está aberto, en reprodución ou en pausa';

  @override
  String get keyboardShortcutsSectionReader => 'Lector de libros e cómics';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Mentres les un libro ou un cómic';

  @override
  String get keyNameArrowKeys => 'Teclas de frecha';

  @override
  String get keyNameSpace => 'Espazo';

  @override
  String get keyNameEnter => 'Intro';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Retroceso';

  @override
  String get keyNameDelete => 'Eliminar';

  @override
  String get keyNamePageUp => 'Páx. arriba';

  @override
  String get keyNamePageDown => 'Páx. abaixo';

  @override
  String get keyNameHome => 'Inicio';

  @override
  String get keyNameEnd => 'Fin';

  @override
  String get keyNameShift => 'Maiús';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Roda do rato';

  @override
  String get shortcutMoveFocus => 'Moverse entre elementos';

  @override
  String get shortcutActivate => 'Abrir o elemento seleccionado';

  @override
  String get shortcutGoBack => 'Volver';

  @override
  String get shortcutToggleFullscreen =>
      'Activar ou desactivar a pantalla completa';

  @override
  String get shortcutQuit => 'Saír de Moonfin';

  @override
  String get shortcutPlayPause => 'Reproducir ou pausar';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Mostrar os controis ou reproducir/pausar se xa están visibles';

  @override
  String get shortcutSeekBack =>
      'Retroceder (mantén premido para saltos maiores)';

  @override
  String get shortcutSeekForward =>
      'Avanzar (mantén premido para saltos maiores)';

  @override
  String get shortcutVolumeUp => 'Subir o volume';

  @override
  String get shortcutVolumeDown => 'Baixar o volume';

  @override
  String get shortcutMute => 'Silenciar ou activar o son';

  @override
  String get shortcutToggleSubtitles => 'Activar ou desactivar os subtítulos';

  @override
  String get shortcutSlower => 'Ralentizar';

  @override
  String get shortcutFaster => 'Acelerar';

  @override
  String get shortcutPlaybackInfo => 'Mostrar a información de reprodución';

  @override
  String get shortcutMpvStats => 'Activar ou desactivar as estatísticas de mpv';

  @override
  String get shortcutRecropBlackBars => 'Volver recortar as franxas negras';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Saír da pantalla completa ou deter se non está activada';

  @override
  String get shortcutHideControls => 'Ocultar os controis';

  @override
  String get shortcutStopPlayback => 'Deter a reprodución';

  @override
  String get shortcutNextItem => 'Elemento seguinte';

  @override
  String get shortcutPreviousItem => 'Elemento anterior';

  @override
  String get shortcutSkipSegment =>
      'Saltar a introdución ou os créditos cando apareza a opción';

  @override
  String get shortcutShowShortcuts => 'Mostrar esta lista';

  @override
  String get shortcutNextPage => 'Páxina seguinte';

  @override
  String get shortcutPreviousPage => 'Páxina anterior';

  @override
  String get shortcutScrollPage => 'Desprazar a páxina (libros electrónicos)';

  @override
  String get shortcutFirstPage => 'Primeira páxina ou inicio do capítulo';

  @override
  String get shortcutLastPage => 'Última páxina ou final do capítulo';

  @override
  String get shortcutZoom => 'Achegar ou afastar o zoom (cómics)';

  @override
  String get shortcutResetZoom => 'Restablecer o zoom (cómics)';

  @override
  String get playback => 'Reprodución';

  @override
  String get playMethod => 'Método de xogo';

  @override
  String get directPlay => 'Xoga en directo';

  @override
  String get directStream => 'Transmisión directa';

  @override
  String get transcoding => 'Transcodificación';

  @override
  String get transcodeReasons => 'Razóns de transcodificación';

  @override
  String get player => 'Reprodutor';

  @override
  String get container => 'Recipiente';

  @override
  String get bitrate => 'Taxa de bits';

  @override
  String get video => 'Vídeo';

  @override
  String get resolution => 'Resolución';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Renderizador de vídeo';

  @override
  String get videoRendererDescription =>
      'A fiestra nativa ofrece o movemento máis fluído e envía o HDR á pantalla sen alteralo. Proba outra opción se o vídeo non funciona ben.';

  @override
  String get videoRendererNativeWindow => 'Fiestra nativa (recomendada)';

  @override
  String get videoRendererNativeHdrOnly => 'Fiestra nativa só para HDR';

  @override
  String get videoRendererInApp => 'Na aplicación (herdado)';

  @override
  String get track => 'Pista';

  @override
  String get channels => 'Canles';

  @override
  String get format => 'Formato';

  @override
  String get external => 'Externo';

  @override
  String get embedded => 'Incrustado';

  @override
  String castSessionError(String protocol) {
    return 'Erro de sesión $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Produciuse un erro ao cargar os detalles do libro: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'A representación EPUB na aplicación aínda non está dispoñible nesta plataforma.';

  @override
  String get bookReadingUnavailableTitle =>
      'Non se poden ler libros en Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Ábreo en Moonfin nun teléfono, nunha tableta ou nun ordenador para lelo. Os audiolibros seguen reproducíndose aquí.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Este formato (.$extension) aínda non se pode renderizar na aplicación.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'A representación de documentos incorporados non está dispoñible nesta plataforma.';

  @override
  String get couldNotOpenExternalViewer =>
      'Non se puido abrir o visor externo.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Produciuse un erro ao abrir o lector na aplicación: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'O marcador xa se gardou en $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Engadiuse o marcador: $label';
  }

  @override
  String get noBookmarksYet =>
      'Aínda non hai marcadores.\nToca a icona do marcador mentres les para gardar a túa posición.';

  @override
  String get noTableOfContentsAvailable =>
      'Non hai táboa de contido dispoñible';

  @override
  String pageLabel(int number) {
    return 'Páxina $number';
  }

  @override
  String get position => 'Posición';

  @override
  String get bookReader => 'Lector de libros';

  @override
  String formatExtension(String extension) {
    return 'Formato: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% de lectura';
  }

  @override
  String get updating => 'Actualizando...';

  @override
  String get markUnread => 'Marcar como non lido';

  @override
  String get markAsRead => 'Marcar como lido';

  @override
  String get reloadReader => 'Recargar lector';

  @override
  String get noPagesFound => 'Non se atopou ningunha páxina.';

  @override
  String get failedToDecodePageImage =>
      'Produciuse un erro ao descodificar a imaxe da páxina.';

  @override
  String resetZoom(String zoom) {
    return 'Restablecer o zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Páxina única';

  @override
  String get twoPageSpread => 'Difusión de dúas páxinas';

  @override
  String get addBookmark => 'Engadir marcador';

  @override
  String get bookmarksEllipsis => 'Marcadores...';

  @override
  String get markedAsRead => 'Marcado como lido';

  @override
  String get markedAsUnread => 'Marcado como non lido';

  @override
  String failedToUpdateReadState(String error) {
    return 'Produciuse un erro ao actualizar o estado de lectura: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Luz';

  @override
  String get themeDark => 'Tema: Escuro';

  @override
  String get themeSepia => 'Temática: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverter cores (disposición fixa)';

  @override
  String get invertColorsPdf => 'Inverter cores (PDF)';

  @override
  String get preparingInAppReader => 'Preparando o lector na aplicación...';

  @override
  String get pdfDataNotAvailable => 'Datos PDF non dispoñibles.';

  @override
  String get readerFallbackModeActive => 'Modo alternativo do lector activo';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Esta plataforma non pode aloxar o motor de documentos incorporado para ficheiros $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Use Reload Reader despois de cambiar a unha plataforma de destino compatible (Android, iOS, macOS).';

  @override
  String get openExternally => 'Abrir Externamente';

  @override
  String get noEpubChaptersFound => 'Non se atoparon capítulos EPUB.';

  @override
  String get readerNotReady => 'O lector non está preparado.';

  @override
  String get seriesRecordings => 'Gravacións da serie';

  @override
  String get now => 'Agora';

  @override
  String get sports => 'Deportes';

  @override
  String get news => 'Novas';

  @override
  String get kids => 'Nenos';

  @override
  String get premiere => 'Estrea';

  @override
  String get guideRepeatBadge => 'Repetir';

  @override
  String get guideTimeline => 'Cronoloxía da guía';

  @override
  String failedToLoadGuide(String error) {
    return 'Produciuse un erro ao cargar a guía: $error';
  }

  @override
  String get noChannelsFound => 'Non se atopou ningunha canle';

  @override
  String get noProgramData => 'Sen datos de programación';

  @override
  String get liveBadge => 'EN VIVO';

  @override
  String get liveTvJumpToLive => 'Ir ao directo';

  @override
  String guideNextProgram(String time, String title) {
    return 'A continuación: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min restantes';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours h restantes';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours h $minutes min restantes';
  }

  @override
  String get movie => 'Película';

  @override
  String get removedFromFavoriteChannels => 'Quitouse das canles favoritas';

  @override
  String get addedToFavoriteChannels => 'Engadida ás canles favoritas';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Produciuse un erro ao actualizar a canle favorita';

  @override
  String get unfavoriteChannel => 'Eliminar a canle de favoritos';

  @override
  String get favoriteChannel => 'Canal favorito';

  @override
  String get record => 'Gravar';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Próxima gravación da serie: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'A gravación da serie está programada, pero a guía non ten vindeiros episodios';

  @override
  String get seriesRecordingSkipsShowing =>
      'A gravación da serie omitirá esta emisión';

  @override
  String get seriesRecordingEpisodesQuestion => 'Que episodios queres gravar?';

  @override
  String get seriesRecordingAllEpisodes => 'Todos os episodios';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Todas as emisións, incluídas as repeticións';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episodios aínda non gravados';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Omite os episodios que xa están na túa biblioteca e grava cada episodio unha vez';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Só episodios novos';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Só primeiras emisións, sen repeticións';

  @override
  String get seriesRecordingSettings => 'Axustes da serie';

  @override
  String get seriesRecordingUpdated => 'Gravación da serie actualizada';

  @override
  String get failedToUpdateSeriesRecording =>
      'Non se puido actualizar a gravación da serie';

  @override
  String get recordCurrentEpisode => 'Gravar este episodio';

  @override
  String get recordCurrentProgram => 'Gravar este programa';

  @override
  String get cancelCurrentRecording => 'Cancelar esta gravación';

  @override
  String get cancelRecordingAction => 'Cancelar a gravación';

  @override
  String get programSetToRecord => 'Programa configurado para gravar';

  @override
  String get recordingCancelled => 'Cancelouse a gravación';

  @override
  String get unableToCreateRecording => 'Non se puido crear a gravación';

  @override
  String get recordSeries => 'Gravar serie';

  @override
  String get seriesSetToRecord => 'Serie programada para gravar';

  @override
  String get seriesRecordingCancelled => 'Gravación da serie cancelada';

  @override
  String get unableToCreateSeriesRecording =>
      'Non se puido crear a gravación da serie';

  @override
  String get watch => 'Ver';

  @override
  String get watchChannelLive => 'Ver a canle en directo';

  @override
  String get liveTvWatchFromStart => 'Ver desde o comezo';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Este programa estase gravando, polo que podes velo desde o principio.';

  @override
  String get close => 'Pechar';

  @override
  String failedToPlayChannel(String name) {
    return 'Produciuse un erro ao xogar $name';
  }

  @override
  String get playbackStreamLost =>
      'A reprodución detívose e non se puido recuperar.';

  @override
  String get playbackVideoUnsupported =>
      'Este dispositivo non pode reproducir o formato deste vídeo. Proba cun reprodutor externo.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Reconectando… ($attempt de $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Axustando a pantalla a $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Cargando transmisión...';

  @override
  String get playerStoppingPrevious => 'Detendo a reprodución anterior...';

  @override
  String get playerRestoringPosition => 'Restaurando a posición...';

  @override
  String get failedToLoadRecordings =>
      'Produciuse un erro ao cargar as gravacións';

  @override
  String get scheduledInNext24Hours => 'Programado nas próximas 24 horas';

  @override
  String get recentRecordings => 'Gravacións recentes';

  @override
  String get tvSeries => 'Serie de TV';

  @override
  String get failedToLoadSchedule =>
      'Produciuse un erro ao cargar a programación';

  @override
  String get noScheduledRecordings => 'Non hai gravacións programadas';

  @override
  String get cancelRecording => 'Cancelar a gravación?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Cancelar a gravación programada de \"$name\"?';
  }

  @override
  String get no => 'Non';

  @override
  String get yesCancel => 'Si, cancela';

  @override
  String get failedToCancelRecording =>
      'Produciuse un erro ao cancelar a gravación';

  @override
  String get failedToLoadSeriesRecordings =>
      'Produciuse un erro ao cargar as gravacións da serie';

  @override
  String get noSeriesRecordings => 'Non hai gravacións en serie';

  @override
  String get cancelSeriesRecording => 'Cancelar a gravación da serie';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Queres cancelar a gravación da serie?';

  @override
  String stopRecordingName(String name) {
    return 'Queres deixar de gravar \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Produciuse un erro ao cancelar a gravación da serie';

  @override
  String get searchThisLibrary => 'Busca nesta biblioteca...';

  @override
  String get searchEllipsis => 'Busca...';

  @override
  String noResultsForQuery(String query) {
    return 'Non hai resultados para \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Produciuse un erro na busca: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Aínda buscando en $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Tipo de conta Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Medios gardados';

  @override
  String get tvShows => 'Programas de TV';

  @override
  String get music => 'Música';

  @override
  String get musicAlbums => 'Álbums musicais';

  @override
  String get noMediaInFilter => 'Non hai contido multimedia neste filtro';

  @override
  String get noDownloadedMediaYet =>
      'Aínda non hai ningún contido multimedia descargado';

  @override
  String get browseLibrary => 'Explorar biblioteca';

  @override
  String get deleteDownload => 'Eliminar a descarga';

  @override
  String removeItemAndFiles(String name) {
    return 'Queres eliminar \"$name\" e os seus ficheiros?';
  }

  @override
  String tracksCount(int count) {
    return '$count pistas';
  }

  @override
  String get album => 'Álbum';

  @override
  String get playAlbum => 'Reproducir álbum';

  @override
  String failedToLoadAlbum(String error) {
    return 'Produciuse un erro ao cargar o álbum: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Non se atoparon pistas descargadas para $name.';
  }

  @override
  String get season => 'Tempada';

  @override
  String get errorLoadingEpisodes =>
      'Produciuse un erro ao cargar os episodios';

  @override
  String get noDownloadedEpisodes => 'Non hai episodios descargados';

  @override
  String get deleteEpisode => 'Eliminar Episodio';

  @override
  String removeName(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes mín';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'T$season E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'T$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Episodio $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episodios $first-$last';
  }

  @override
  String get seriesNotFound => 'Serie non atopada';

  @override
  String get errorLoadingSeries => 'Erro ao cargar a serie';

  @override
  String get downloadedEpisodes => 'Episodios descargados';

  @override
  String seasonNumber(int number) {
    return 'Tempada $number';
  }

  @override
  String seasonChip(int number) {
    return 'T$number';
  }

  @override
  String get specials => 'Especiais';

  @override
  String get deleteSeason => 'Eliminar tempada';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Queres eliminar todos os episodios descargados en $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Xestión de almacenamento';

  @override
  String get storageBreakdown => 'Avaría de almacenamento';

  @override
  String get downloadedItems => 'Elementos descargados';

  @override
  String get activeDownloads => 'Descargas activas';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used de $limit';
  }

  @override
  String get savedMediaSelectItems => 'Seleccionar elementos';

  @override
  String get savedMediaNoDownloads => 'Aínda non hai nada gardado';

  @override
  String get savedMediaNoDownloadsDetail =>
      'As descargas que inicies aparecerán aquí e poderás reproducilas sen conexión.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Non hai ningunha descarga en curso agora mesmo';

  @override
  String get savedMediaNoResults => 'Ningunha descarga coincide con esa busca';

  @override
  String get savedMediaPlayFromStart => 'Reproducir desde o principio';

  @override
  String get savedMediaGoToDetails => 'Ir aos detalles';

  @override
  String get savedMediaDeleteDownload => 'Eliminar descarga';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Eliminar $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count episodios',
      one: 'Eliminar 1 episodio',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Abrir serie';

  @override
  String get savedMediaPlayNextUnwatched => 'Reproducir o seguinte non visto';

  @override
  String get savedMediaRead => 'Ler';

  @override
  String get savedMediaCancelDownload => 'Cancelar descarga';

  @override
  String get sortBySize => 'Tamaño';

  @override
  String get sortByName => 'Nome';

  @override
  String get sortByDateAdded => 'Data de adición';

  @override
  String get storageLimit => 'Límite de almacenamento';

  @override
  String get noLimit => 'Sen límite';

  @override
  String get deleteAllDownloads => 'Eliminar todas as descargas';

  @override
  String get deleteAllDownloadsWarning =>
      'Isto eliminará todos os ficheiros multimedia descargados e non se pode desfacer.';

  @override
  String get deleteAll => 'Eliminar todo';

  @override
  String get deleteSelected => 'Eliminar o seleccionado';

  @override
  String deleteSelectedCount(int count) {
    return 'Queres eliminar $count os elementos descargados?';
  }

  @override
  String get musicAndAudiobooks => 'Música e audiolibros';

  @override
  String get images => 'Imaxes';

  @override
  String get database => 'Base de datos';

  @override
  String ofStorageLimit(String limit) {
    return 'límite de $limit';
  }

  @override
  String get settings => 'Configuración';

  @override
  String get settingsSearchHint => 'Buscar axustes';

  @override
  String get authentication => 'Autenticación';

  @override
  String get autoLoginServerManagement =>
      'Inicio de sesión automático, xestión do servidor';

  @override
  String get pinCode => 'Código PIN';

  @override
  String get setUpPinCodeProtection => 'Configura a protección do código PIN';

  @override
  String get parentalControls => 'Controis parentais';

  @override
  String get contentRatingRestrictions =>
      'Restricións de clasificación do contido';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolución, comportamento';

  @override
  String get languageSizeAppearance => 'Lingua, tamaño, aparencia';

  @override
  String get qualityStorage => 'Calidade, almacenamento';

  @override
  String get mediaRequestIntegration => 'Integración de solicitudes de medios';

  @override
  String get switchServer => 'Cambiar servidor';

  @override
  String get signOut => 'Pechar sesión';

  @override
  String get versionLicenses => 'Versión, licenzas';

  @override
  String get account => 'Conta';

  @override
  String get signInAndSecurity => 'Inicio de sesión e seguridade';

  @override
  String get administration => 'Administración';

  @override
  String get serverSettingsUsersLibraries =>
      'Configuración do servidor, usuarios, bibliotecas';

  @override
  String get customization => 'Personalización';

  @override
  String get themeAndLayout => 'Tema e maquetación';

  @override
  String get videoAndSubtitles => 'Vídeo e subtítulos';

  @override
  String get pluginAndRequests => 'Plugin e solicitudes';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personaliza a conta, a reprodución e o comportamento da interface';

  @override
  String optionsCount(int count) {
    return '$count opcións';
  }

  @override
  String get themeAndAppearance => 'Tema e aparencia';

  @override
  String get focusBorderColor => 'Cor do bordo do foco';

  @override
  String get focusColorThemeDefault => 'Predeterminado do tema';

  @override
  String get watchedIndicators => 'Indicadores observados';

  @override
  String get showPosterLabels => 'Etiquetas dos pósteres';

  @override
  String get showPosterLabelsSubtitle =>
      'Mostra as etiquetas nos pósteres, como 4K ou HDR.';

  @override
  String get always => 'Sempre';

  @override
  String get mixedRowsOnly => 'Só en filas mixtas';

  @override
  String get hideUnwatched => 'Ocultar sen vixiar';

  @override
  String get episodesOnly => 'Só episodios';

  @override
  String get never => 'Nunca';

  @override
  String get focusExpansionAnimation => 'Animación de expansión de foco';

  @override
  String get desktopUiScale => 'Escala de IU de escritorio';

  @override
  String get scaleFocusedCards =>
      'Escala tarxetas e fichas enfocadas ou enfocadas';

  @override
  String get seriesThumbnails => 'Miniaturas da serie';

  @override
  String get seriesThumbnailsDescription =>
      'Só episodios: usa obras de arte da serie que coincidan con cada tipo de imaxe de fila';

  @override
  String get homeRowInfoOverlay =>
      'Superposición de información da fila de inicio';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Mostra o título e os metadatos ao explorar as filas de inicio';

  @override
  String get clockDisplay => 'Visualización do reloxo';

  @override
  String get inMenus => 'En Menús';

  @override
  String get inVideo => 'En Vídeo';

  @override
  String get seasonalEffects => 'Efectos estacionais';

  @override
  String get seasonalEffectsDescription =>
      'Efectos visuais e decoración estacional';

  @override
  String get loadingAnimation => 'Animación de carga';

  @override
  String get loadingAnimationDescription =>
      'Personalizar as animacións de carga usadas en Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Configuración da animación de carga';

  @override
  String get loadingAnimationImage => 'Imaxe';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo de Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Indicador xiratorio';

  @override
  String get loadingAnimationImageRunner => 'Corredor';

  @override
  String get loadingAnimationImageMoonPhases => 'Fases da lúa';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fases de Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fases de Neonfin';

  @override
  String get loadingAnimationSize => 'Tamaño da animación';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatura';

  @override
  String get loadingAnimationSizeSmall => 'Pequeno';

  @override
  String get loadingAnimationSizeMedium => 'Medio';

  @override
  String get loadingAnimationSizeLarge => 'Grande';

  @override
  String get loadingAnimationPosition => 'Posición da animación';

  @override
  String get loadingAnimationPositionTopLeft => 'Arriba á esquerda';

  @override
  String get loadingAnimationPositionTopCenter => 'Arriba no centro';

  @override
  String get loadingAnimationPositionTopRight => 'Arriba á dereita';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Centro-esquerda';

  @override
  String get loadingAnimationPositionMiddle => 'Centro';

  @override
  String get loadingAnimationPositionMiddleRight => 'Centro-dereita';

  @override
  String get loadingAnimationPositionBottomLeft => 'Abaixo á esquerda';

  @override
  String get loadingAnimationPositionBottomCenter => 'Abaixo no centro';

  @override
  String get loadingAnimationPositionBottomRight => 'Abaixo á dereita';

  @override
  String get loadingAnimationPositionBouncing => 'Rebotando';

  @override
  String get loadingAnimationSpeed => 'Velocidade da animación';

  @override
  String get loadingAnimationSpeedSlow => 'Lento';

  @override
  String get loadingAnimationSpeedModerate => 'Moderada';

  @override
  String get loadingAnimationSpeedFast => 'Rápida';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Mostrar texto';

  @override
  String get loadingAnimationPreview => 'Vista previa';

  @override
  String get snow => 'Neve';

  @override
  String get fireworks => 'Fogos artificiais';

  @override
  String get confetti => 'Confeti';

  @override
  String get fallingLeaves => 'Follas Caídas';

  @override
  String get seasonalChristmas => 'Nadal';

  @override
  String get seasonalPetals => 'Pétalos de primavera';

  @override
  String get seasonalFireflies => 'Vagalumes';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Densidade';

  @override
  String get seasonalDensityLight => 'Lixeiro';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Intenso';

  @override
  String get seasonalFollower => 'Seguidor de foco';

  @override
  String get seasonalFollowerDescription =>
      'Unha peza festiva, como a plancheta de Halloween, segue o que seleccionas en Inicio';

  @override
  String get seasonalFollowerPointerDescription =>
      'Un elemento festivo, como a planchette de Halloween, substitúe o punteiro do rato en Inicio';

  @override
  String get seasonalRow => 'Fila de tempada';

  @override
  String get seasonalRowDescription =>
      'Mostrar unha fila de películas festivas da túa biblioteca, con suxestións de Seerr cando estean dispoñibles.';

  @override
  String get seasonalRowSubtitle => 'De tempada';

  @override
  String get seasonalRowCountry => 'País';

  @override
  String get seasonalRowCountryAuto => 'Automático';

  @override
  String get countryUnitedStates => 'Estados Unidos';

  @override
  String get countryCanada => 'Canadá';

  @override
  String get seasonalRowCountryOther => 'Outros';

  @override
  String get seasonalRowHolidays => 'Festividades';

  @override
  String get seasonalRowHolidaysHint =>
      'Desmarca unha festividade para ocultar a súa fila.';

  @override
  String get seasonalRowAllYear => 'Amosar todo o ano';

  @override
  String get seasonalRowAllYearDescription =>
      'Amosa tamén unha fila festiva fóra das datas sinaladas, cunha festividade marcada distinta cada día.';

  @override
  String get holidayNewYear => 'Aninovo';

  @override
  String get holidayValentines => 'Día de San Valentín';

  @override
  String get holidayEaster => 'Pascua';

  @override
  String get holidayPride => 'Orgullo';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Acción de Grazas';

  @override
  String get holidayChristmas => 'Películas de Nadal';

  @override
  String get holidayLunarNewYear => 'Aninovo lunar';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Música temática';

  @override
  String get playThemeMusicOnDetailPages =>
      'Reproducir música temática nas páxinas de detalles';

  @override
  String get themeMusicVolume => 'Tema Musical Volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Música temática en Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Xoga ao navegar pola pantalla de inicio';

  @override
  String get loopThemeMusic => 'Música do tema en bucle';

  @override
  String get loopThemeMusicSubtitle =>
      'Repite a pista en vez de reproducila unha soa vez';

  @override
  String get detailsBackgroundBlur => 'Detalles desenfoque de fondo';

  @override
  String get detailsBackgroundOpacity => 'Opacidade do fondo';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Desenfoque de fondo de navegación';

  @override
  String get maxStreamingBitrate => 'Velocidade de bits de transmisión máxima';

  @override
  String get maxResolution => 'Resolución máxima';

  @override
  String get playerZoomMode => 'Modo de zoom do xogador';

  @override
  String get settingsScrollWheelAction => 'Roda do rato';

  @override
  String get settingsScrollWheelActionDescription =>
      'Escolle o que fai desprazar a roda do rato sobre o vídeo durante a reprodución.';

  @override
  String get scrollWheelActionOff => 'Desactivado';

  @override
  String get scrollWheelActionSeek => 'Buscar (adiante / atrás)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Encaixar';

  @override
  String get autoCrop => 'Recorte automático';

  @override
  String get cropBlackBars => 'Recortar franxas negras';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detecta as franxas negras codificadas despois de iniciar a reprodución, recórtaas e enche a pantalla. Podes volver recortalas desde o botón de zoom do reprodutor.';

  @override
  String get cropBlackBarsRecropInterval => 'Intervalo de novo recorte';

  @override
  String get cropBlackBarsOnce => 'Unha vez ao inicio';

  @override
  String get cropBlackBarsEverySecond => 'Cada segundo';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Segue os cambios na relación de aspecto durante a reprodución.';

  @override
  String get playerRecroppingBlackBars =>
      'Recortando de novo as franxas negras';

  @override
  String get playerBlackBarsCropped => 'Franxas negras recortadas';

  @override
  String get playerNoBlackBarsFound => 'Non se atoparon franxas negras';

  @override
  String get playerBlackBarsNotDetected =>
      'Non se puideron detectar franxas negras. Téntao de novo nunha escena máis luminosa';

  @override
  String get stretch => 'Estirar';

  @override
  String get refreshRateSwitching => 'Cambio da taxa de actualización';

  @override
  String get disabled => 'Desactivado';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Detección automática';

  @override
  String get scaleOnTv => 'Escala na TV';

  @override
  String get scaleOnDevice => 'Escala no dispositivo';

  @override
  String get trickPlay => 'Xogo de truco';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Mostrar miniaturas de vista previa ao buscar';

  @override
  String get trickplayDisplayStyleSingle => 'Miniatura única';

  @override
  String get trickplayDisplayStyleStrip => 'Tira de fotogramas';

  @override
  String get trickplayModeFull => 'Pantalla completa';

  @override
  String get trickplaySettingsPreviewHint =>
      'Arrastra o control deslizante para previsualizar o desprazamento';

  @override
  String get trickplayPreviewScale => 'Tamaño da vista previa';

  @override
  String get trickplayVerticalOffset => 'Distancia desde a barra de progreso';

  @override
  String get trickplayFollowScrubPosition =>
      'Seguir a posición de desprazamento';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'A vista previa desprázase pola barra de progreso ao arrastrar, en vez de quedar centrada';

  @override
  String get trickplayPauseWhileScrubbing => 'Pausar ao desprazarse';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'A reprodución páusase mentres te desprazas e retómase cando premes reproducir. Desactiva esta opción para seguir reproducindo e saltar directamente ao novo punto';

  @override
  String get showDescriptionOnPause => 'Mostrar a descrición en pausa';

  @override
  String get dimVideoShowOverview =>
      'Atenua o vídeo e mostra o texto xeral mentres está en pausa';

  @override
  String get showChapterMarkers => 'Marcas de capítulo';

  @override
  String get showChapterMarkersDescription =>
      'Marcar onde comeza cada capítulo na barra de progreso';

  @override
  String get osdLockButton => 'Botón de bloqueo OSD';

  @override
  String get osdLockButtonDescription =>
      'Mostra un botón de bloqueo que bloquea a entrada táctil ata que se preme durante moito tempo';

  @override
  String get playerSwipeGestures => 'Xestos de volume e brillo';

  @override
  String get playerSwipeGesturesDescription =>
      'Desliza cara arriba ou cara abaixo no reprodutor para cambiar o brillo á esquerda e o volume á dereita';

  @override
  String get playerSwipeSeek => 'Deslizar para avanzar ou retroceder';

  @override
  String get playerSwipeSeekDescription =>
      'Desliza cara á esquerda ou cara á dereita no reprodutor para retroceder ou avanzar cos controis ocultos';

  @override
  String get invertGestureIndicators => 'Inverter os indicadores de xestos';

  @override
  String get invertGestureIndicatorsDescription =>
      'Coloca os indicadores visuais de brillo e volume no mesmo lado ou no lado oposto da pantalla respecto ao xesto';

  @override
  String get gestureIndicatorSame => 'Mesmo lado';

  @override
  String get gestureIndicatorInverted => 'Invertido';

  @override
  String get osdButtons => 'Botóns do reprodutor';

  @override
  String get osdButtonsDescription => 'Escolle que botóns mostra o reprodutor';

  @override
  String get osdButtonsSectionDescription =>
      'Os controis de reprodución móstranse sempre. O resto depende de ti, e cada tipo de dispositivo garda a súa propia lista.';

  @override
  String get detailButtons => 'Botóns de acción';

  @override
  String get detailButtonsDescription =>
      'Escolle que botóns mostra a pantalla de detalles';

  @override
  String get detailButtonsSectionDescription =>
      'Reproducir vai sempre en primeiro lugar e os botóns bloqueados non se ocultan. Todo o demais depende de ti, e cada tipo de dispositivo garda a súa propia lista.';

  @override
  String get actionButtonsOnScreen => 'Botóns de acción en pantalla';

  @override
  String get actionButtonsOnScreenDescription =>
      'Personalizar cantos botóns de acción aparecen antes de agruparse no menú Máis accións.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage mostra como máximo 5 botóns, Quick Look 6 e Frost 5 ou 6 segundo a pantalla. O resto está en Máis.';

  @override
  String get actionButtonsOnScreenAuto => 'Automático (predeterminado do tema)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (só reproducir)';

  @override
  String get actionButtonsOnScreenAll => 'Todos (desprazamento horizontal)';

  @override
  String get detailMetadata => 'Fila de metadatos';

  @override
  String get detailMetadataDescription =>
      'Escolle e reordena os metadatos que mostra a pantalla de detalles';

  @override
  String get detailMetadataSectionDescription =>
      'Activa ou desactiva os elementos de metadatos e organiza a orde en que aparecen na pantalla de detalles. Cada tipo de dispositivo garda a súa propia lista.';

  @override
  String get detailMetadataYear => 'Ano de estrea';

  @override
  String get detailMetadataParentalRating => 'Clasificación por idade';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Duración e tempadas';

  @override
  String get detailMetadataStatus => 'Estado da serie';

  @override
  String get detailMetadataStatusSubtitle =>
      'Mostra se a serie continúa, rematou ou volve';

  @override
  String get detailMetadataGenres => 'Xéneros';

  @override
  String get detailMetadataSeerrAvailability => 'Dispoñibilidade en Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Mostra o estado das solicitudes e da dispoñibilidade do contido en Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Próximos episodios';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Usa Sonarr e TMDB para mostrar as próximas datas de estrea';

  @override
  String get detailSections => 'Seccións';

  @override
  String get detailSectionsDescription =>
      'Escolle que seccións da pantalla de detalles se mostran';

  @override
  String get detailSectionsScreenDescription =>
      'Só se mostran as seccións compatibles co estilo actual da pantalla de detalles. Se ocultas unha, ocultarase en todos os estilos que a teñan.';

  @override
  String get detailSectionGroupHeader => 'Cabeceira';

  @override
  String get detailSectionGroupSections => 'Seccións';

  @override
  String get detailSectionGroupPerson => 'Páxinas de persoas';

  @override
  String get detailSectionGroupCollection => 'Páxinas de colección';

  @override
  String get detailSectionGroupOther => 'Outros';

  @override
  String get detailSectionLogo => 'Logotipo';

  @override
  String get detailSectionLogoSubtitle =>
      'Mostra o título como texto cando está desactivado';

  @override
  String get detailSectionTagline => 'Eslogan';

  @override
  String get detailSectionPoster => 'Cartel';

  @override
  String get detailSectionVersionBadge => 'Insignia de versión';

  @override
  String get detailSectionUpNext => 'A continuación';

  @override
  String get detailSectionLyrics => 'Letras';

  @override
  String get detailSectionCast => 'Transmitir';

  @override
  String get detailSectionCastSubtitle => 'Tamén nas páxinas de colección';

  @override
  String get detailSectionCrew => 'Dirección e guión';

  @override
  String get detailSectionStudios => 'Estudios';

  @override
  String get detailSectionChapters => 'Capítulos';

  @override
  String get detailSectionExtras => 'Extras';

  @override
  String get detailSectionCollections => 'Coleccións';

  @override
  String get detailSectionMoreLikeThis => 'Máis así';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Tamén álbums e artistas similares';

  @override
  String get detailSectionMoreEpisodes => 'Máis episodios';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Nas páxinas de episodios';

  @override
  String get detailSectionMediaInfo => 'Información do contido';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Ficheiro, fluxos e comprobación de reprodución directa';

  @override
  String get detailSectionSeerrGenresTags => 'Xéneros e etiquetas';

  @override
  String get detailSectionSeerrStats => 'Estatísticas';

  @override
  String get detailSectionSeerrStreaming => 'Servizos de streaming';

  @override
  String get seerrStreamingOn => 'Dispoñible en';

  @override
  String get detailSectionSeerrRecommendations => 'Recomendacións';

  @override
  String get detailSectionSeerrSimilar => 'Títulos similares';

  @override
  String get detailSectionSeerrCollection => 'Báner da colección';

  @override
  String get detailSectionSeerrPersonAppearances => 'Aparicións';

  @override
  String get detailSectionSeerrPersonCrew => 'Créditos do equipo técnico';

  @override
  String get detailSectionPersonPagesSubtitle => 'Nas páxinas de persoas';

  @override
  String get detailSectionBiography => 'Biografía';

  @override
  String get detailSectionBirthplace => 'Lugar de nacemento';

  @override
  String get detailSectionPersonLinks => 'Ligazóns';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB e redes sociais';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Móstrase nas páxinas que Minimalist pasa a Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Aparicións especiais';

  @override
  String get detailSectionMusicVideos => 'Vídeos musicais';

  @override
  String get detailSectionPlaylistOrder => 'Orde da lista de reprodución';

  @override
  String get detailSectionBookGenres => 'Xéneros de libros';

  @override
  String get detailSectionPhotoExif => 'Detalles da foto';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Seguinte: $date (T$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Hoxe';

  @override
  String get upcomingEpisodeTomorrow => 'Mañá';

  @override
  String get radarrCalendarRow => 'Próximas películas (Radarr)';

  @override
  String get sonarrCalendarRow => 'Próximas series (Sonarr)';

  @override
  String get mergedCalendarRow => 'Próximas estreas';

  @override
  String get arrCalendarsRowSubtitle => 'Calendarios de Radarr e Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Calendario de Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Calendario de Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'En $days días',
      one: 'Mañá',
      zero: 'Hoxe',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Cinema';

  @override
  String get calendarReleaseDigital => 'Dixital';

  @override
  String get calendarReleasePhysical => 'Físico';

  @override
  String get upcomingCalendars => 'Próximos calendarios';

  @override
  String get upcomingCalendarsDescription =>
      'Escolle o que amosan as filas de Radarr e Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Mostrar próximas estreas en cine';

  @override
  String get radarrCalendarShowDigital => 'Mostrar próximas estreas dixitais';

  @override
  String get radarrCalendarShowPhysical => 'Mostrar próximas estreas físicas';

  @override
  String get calendarShowReleaseDate => 'Mostrar a data de estrea en Inicio';

  @override
  String get radarrCalendarHideDownloaded =>
      'Ocultar películas que xa están no servidor';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Mostrar información do episodio';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Ocultar episodios que xa están no servidor';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Combinar os calendarios de Sonarr e Radarr';

  @override
  String get moveUp => 'Mover arriba';

  @override
  String get moveDown => 'Mover abaixo';

  @override
  String get buttonOrderHint =>
      'Usa as frechas para cambiar a orde. Nun mando, esquerda e dereita moven o botón resaltado. Ao desactivar un, pasa debaixo dos demais.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Só aparece mentres estás nunha sesión en grupo';

  @override
  String get orientationLock => 'Bloqueo de orientación';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get audioBehavior => 'Comportamento de audio';

  @override
  String get downmixToStereo => 'Downmix a estéreo';

  @override
  String get defaultAudioLanguage => 'Idioma de audio predeterminado';

  @override
  String get fallbackAudioLanguage => 'Idioma de audio alternativo';

  @override
  String get preferDefaultAudioTrack =>
      'Preferir a pista de audio predeterminada';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Escolle a pista marcada como predeterminada no ficheiro antes de buscar coincidencias de idioma.';

  @override
  String get preferAudioDescription => 'Preferir as pistas de audiodescrición';

  @override
  String get preferAudioDescriptionDescription =>
      'Prefire as pistas de audiodescrición en vez das normais.';

  @override
  String get autoServerDefault => 'Automático (Servidor predeterminado)';

  @override
  String get english => 'inglés';

  @override
  String get spanish => 'español';

  @override
  String get french => 'francés';

  @override
  String get german => 'alemán';

  @override
  String get italian => 'italiano';

  @override
  String get portuguese => 'portugués';

  @override
  String get japanese => 'xaponés';

  @override
  String get korean => 'coreano';

  @override
  String get chinese => 'chinés';

  @override
  String get russian => 'ruso';

  @override
  String get arabic => 'árabe';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'holandés';

  @override
  String get swedish => 'sueco';

  @override
  String get norwegian => 'noruegués';

  @override
  String get danish => 'danés';

  @override
  String get finnish => 'finés';

  @override
  String get polish => 'polaco';

  @override
  String get ac3Passthrough => 'Paso AC3';

  @override
  String get dtsPassthrough => 'Paso DTS';

  @override
  String get trueHdSupport => 'Soporte TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Audio Bitstream DTS só para AVR; require soporte do receptor e pista fonte DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec alternativo de audio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Escolle o formato de destino para transcodificar o audio multicanle cando o fluxo de orixe non se pode reproducir de forma nativa nin transmitir directamente.';

  @override
  String get transcodeAudioCodecs => 'Códecs de audio para transcodificar';

  @override
  String get transcodeAudioCodecsDescription =>
      'O servidor converte o audio nestes formatos en lugar de envialo tal cal.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Detección automática\n(Recomendado)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Predeterminado)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Só estéreo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Eficiente)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Sen perdas)';

  @override
  String get settingsMaxAudioChannels => 'Máximo de canles de audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configura o número máximo de canles da túa configuración de audio. Os fluxos multicanle que superen este límite reduciranse (downmix) ou transcodificaranse.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Detección automática\n(Predeterminado do hardware)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Estéreo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Cuadrafónico';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Paso directo (avanzado)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough do códec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Activa só os formatos compatibles coa túa receptora AVR ou HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Paso EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Passthrough DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Paso DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Como chega o son envolvente comprimido á túa TV ou receptor.';

  @override
  String get settingsAudioDelayDecoded => 'Retardo de audio (descodificado)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Aplícase a todos os vídeos cando este dispositivo descodifica o audio. Un valor negativo adianta o son.';

  @override
  String get settingsAudioDelayPassthrough => 'Retardo de audio (paso directo)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Aplícase a todos os vídeos cando o audio se envía por paso directo ao teu televisor ou receptor. Un valor negativo adianta o son.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Desactivado (descodificar sempre neste dispositivo)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automático (segundo a compatibilidade detectada do dispositivo)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (escolle os formatos abaixo)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'O teu dispositivo Apple decide por si mesmo que audio chega sen alterar ao receptor. DTS e TrueHD sempre se descodifican primeiro no dispositivo.';

  @override
  String get settingsAudioPassthroughOutput => 'Saída de paso directo';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Quen empaqueta os fluxos de bits para a ligazón HDMI. Proba o empaquetador da aplicación se o paso directo queda sen son ou falla neste dispositivo.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automático, empaquetador do sistema (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Empaquetador da aplicación (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplicación (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Empaquetador da aplicación só para TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplicación (só TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Funciona coa maioría dos televisores e receptores. Comeza por aquí.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Proba isto se o paso directo queda sen son ou falla con Automático.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Proba isto se TrueHD se reproduce sen Atmos con Automático, pero outros formatos non se inician co empaquetador da aplicación.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Descodificar paso directo sen son';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Se a saída non pode reproducir unha pista de paso directo e queda sen son, descodifica a pista neste dispositivo.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mestura todo o audio descodificado en dúas canles.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Transmitir E-AC-3 en bitstream, incluído Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Transmitir DTS-HD en bitstream, incluído DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Transmitir TrueHD en bitstream, incluído Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Capacidades de audio detectadas';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Aínda non hai ningunha captura de capacidades en tempo de execución.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Decodificación';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Ruta de audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altofalante';

  @override
  String get settingsAudioRouteHeadphones => 'Auriculares';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count can. PCM';
  }

  @override
  String get nightMode => 'Modo nocturno';

  @override
  String get compressDynamicRange => 'Comprimir rango dinámico';

  @override
  String get advancedMpv => 'mpv avanzado';

  @override
  String get enableCustomMpvConf => 'Activar mpv.conf personalizado';

  @override
  String get applyMpvConfBeforePlayback =>
      'Aplique un mpv.conf especificado polo usuario antes de comezar a reprodución';

  @override
  String get unsafeAdvancedMpvOptions => 'Opcións avanzadas de mpv non seguras';

  @override
  String get unsafeMpvOptionsDescription =>
      'Permitir un conxunto máis amplo de opcións mpv. Pode romper o comportamento de reprodución.';

  @override
  String get hardwareDecoding => 'Decodificación de hardware';

  @override
  String get hardwareDecodingSubtitle =>
      'Pode mellorar o rendemento, pero pode causar problemas de reprodución nalgúns dispositivos.';

  @override
  String get nextUpAndQueuing => 'Seguinte e cola';

  @override
  String get nextUpDisplay => 'Visualización seguinte';

  @override
  String get extended => 'Estendido';

  @override
  String get minimal => 'Mínimo';

  @override
  String get nextUpTimeout => 'Próximo tempo de espera';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Cola de medios';

  @override
  String get autoQueueNextEpisodes =>
      'Poñer en cola automaticamente os próximos episodios';

  @override
  String get stillWatchingPrompt => 'Aínda mirando o aviso';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Despois de $episodes episodios / $hours h';
  }

  @override
  String get resumeAndSkip => 'Reanudar e ignorar';

  @override
  String get resumeRewind => 'Reanudar o rebobinado';

  @override
  String get unpauseRewind => 'Desactivar o rebobinado';

  @override
  String get fiveSeconds => '5 segundos';

  @override
  String get tenSeconds => '10 segundos';

  @override
  String get fifteenSeconds => '15 segundos';

  @override
  String get thirtySeconds => '30 segundos';

  @override
  String get skipBackLength => 'Lonxitude de salto atrás';

  @override
  String get skipForwardLength => 'Lonxitude de salto adiante';

  @override
  String get customMpvConfPath => 'Ruta personalizada mpv.conf';

  @override
  String get notSetMpvConf =>
      'Non definido. Moonfin probará un mpv.conf predeterminado nos cartafoles aplicación/datos.';

  @override
  String get selectMpvConf => 'Seleccione mpv.conf';

  @override
  String get pathToMpvConf => '/ruta/a/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Os axustes de estilo (tamaño, cor, compensación) aplícanse aos subtítulos baseados en texto (SRT, VTT, TTML). Os subtítulos ASS/SSA usan o seu propio estilo incrustado a menos que se desactive a \"Reprodución directa ASS/SSA\". Os subtítulos de mapas de bits (PGS, DVB, VobSub) non se poden modificar.';

  @override
  String get defaultSubtitleLanguage => 'Idioma de subtítulos predeterminado';

  @override
  String get subtitleDownloadLanguages => 'Idiomas de descarga de subtítulos';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Idiomas para buscar ao descargar subtítulos, ata 5. Automático busca un idioma escollido a partir do teu idioma de subtítulos predeterminado ou do vídeo.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Idioma secundario preferido para os subtítulos';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Mostrar unha segunda pista de subtítulos ao mesmo tempo. Despois, o menú de subtítulos preguntará primeiro pola pista principal ou pola secundaria';

  @override
  String get defaultToNoSubtitles => 'O predeterminado é Sen subtítulos';

  @override
  String get turnOffSubtitlesByDefault =>
      'Desactiva os subtítulos de forma predeterminada';

  @override
  String get subtitleSize => 'Tamaño do subtítulo';

  @override
  String get primarySubtitleSlot => 'Pista principal';

  @override
  String get secondarySubtitleSlot => 'Pista secundaria';

  @override
  String get secondarySubtitleTrack => 'Subtítulos secundarios';

  @override
  String get secondaryDelayAdjustment => 'Axuste de atraso secundario';

  @override
  String decreaseValue(String setting) {
    return 'Diminuír $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Aumentar $setting';
  }

  @override
  String get textFillColor => 'Cor de recheo do texto';

  @override
  String get backgroundColor => 'Cor de fondo';

  @override
  String get textStrokeColor => 'Cor do trazo do texto';

  @override
  String get subtitleCustomization => 'Personalización de subtítulos';

  @override
  String get subtitleCustomizationDescription =>
      'Personaliza o aspecto dos subtítulos';

  @override
  String get subtitleMode => 'Modo de subtítulos';

  @override
  String get subtitleModeFlagged => 'Marcados';

  @override
  String get subtitleModeAlways => 'Sempre';

  @override
  String get subtitleModeForeign => 'Estranxeiro';

  @override
  String get subtitleModeForced => 'Forzados';

  @override
  String get subtitleModeFlaggedDescription =>
      'Reproduce as pistas marcadas internamente nos metadatos do ficheiro como \"predeterminada\" ou \"forzada\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Carga e mostra automaticamente os subtítulos cada vez que comeza un vídeo.';

  @override
  String get subtitleModeForeignDescription =>
      'Activa automaticamente os subtítulos se a pista de audio predeterminada está nun idioma estranxeiro.';

  @override
  String get subtitleModeForcedDescription =>
      'Só carga os subtítulos marcados explicitamente co indicador de metadatos \"forzado\".';

  @override
  String get subtitleModeNoneDescription =>
      'Desactiva completamente a carga automática de subtítulos.';

  @override
  String get fallbackSubtitleLanguage => 'Idioma de subtítulos alternativo';

  @override
  String get subtitleStream => 'Fluxo de subtítulos';

  @override
  String get subtitlePreviewText =>
      'O raposo marrón rápido salta sobre o can preguiceiro';

  @override
  String get verticalOffset => 'Desfase vertical';

  @override
  String get pgsDirectPlay => 'Reprodución directa de PGS';

  @override
  String get directPlayPgsSubtitles => 'Subtítulos PGS de reprodución directa';

  @override
  String get assSsaDirectPlay => 'Reprodución directa de ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Reprodución directa de subtítulos ASS/SSA';

  @override
  String get white => 'Branco';

  @override
  String get black => 'Negro';

  @override
  String get yellow => 'Amarelo';

  @override
  String get green => 'Verde';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'Vermello';

  @override
  String get transparent => 'Transparente';

  @override
  String get semiTransparentBlack => 'Negro semitransparente';

  @override
  String get semiTransparentWhite => 'Branco semitransparente';

  @override
  String get lightGray => 'Gris claro';

  @override
  String get darkGray => 'Gris escuro';

  @override
  String get blue => 'Azul';

  @override
  String get magenta => 'Maxenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Escritorio';

  @override
  String get mobile => 'Móbil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Cargouse a configuración do perfil $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Non se puido cargar a configuración do perfil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Sincronizouse a configuración local co perfil $profile.';
  }

  @override
  String get syncing => 'Sincronizando...';

  @override
  String resetProfileTitle(String profile) {
    return 'Restablecer $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Isto elimina o perfil $profile do servidor e restaura todos os axustes sincronizados deste dispositivo aos seus valores predeterminados.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Isto elimina todos os perfís gardados do servidor e restaura todos os axustes sincronizados deste dispositivo aos seus valores predeterminados.';

  @override
  String profileReset(String profile) {
    return 'Restableceuse o perfil $profile aos valores predeterminados.';
  }

  @override
  String get resetRatingsTitle => 'Restablecer as valoracións?';

  @override
  String get resetRatingsDescription =>
      'Isto restaura todos os axustes de valoracións aos seus valores predeterminados, incluídas as fontes que se mostran e a orde na que aparecen.';

  @override
  String get ratingsReset =>
      'Restablecéronse as valoracións aos valores predeterminados.';

  @override
  String failedToResetProfile(String profile) {
    return 'Non se puido restablecer o perfil $profile.';
  }

  @override
  String get profileSyncHidden => 'Sincronización de perfil oculto';

  @override
  String get enablePluginSyncDescription =>
      'Activa a sincronización do complemento do servidor na configuración do complemento para mostrar aquí os controis do perfil.';

  @override
  String get quality => 'Calidade';

  @override
  String get defaultDownloadQuality => 'Calidade de descarga predeterminada';

  @override
  String get network => 'Rede';

  @override
  String get wifiOnlyDownloads => 'Descargas só para WiFi';

  @override
  String get tvOfflineDownloads => 'Activar descargas sen conexión';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Mostrar accións de descarga nas páxinas dos elementos';

  @override
  String get reportDownloadsActivity => 'Mostrar as descargas no servidor';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permite que o administrador do servidor vexa as túas descargas transcodificadas no panel';

  @override
  String get onlyDownloadOnWifi => 'Descarga só cando está conectado a WiFi';

  @override
  String get storage => 'Almacenamento';

  @override
  String get storageUsed => 'Almacenamento utilizado';

  @override
  String get manage => 'Xestionar';

  @override
  String get calculating => 'Calculando...';

  @override
  String get downloadLocation => 'Descargar Localización';

  @override
  String get defaultLabel => 'Por defecto';

  @override
  String get sdCard => 'Tarxeta SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android só lle permite a Moonfin escribir nos cartafoles dos que é propietario e este dispositivo non ten almacenamento extraíble. Activa «Gardar no cartafol Descargas» arriba para gardar as descargas nun lugar accesible para outras aplicacións.';

  @override
  String get saveToDownloadsFolder => 'Gardar no cartafol Descargas';

  @override
  String get downloadsVisibleToOtherApps =>
      'Descargas/Moonfin: visible para outras aplicacións';

  @override
  String get dangerZone => 'Zona de perigo';

  @override
  String get clearAllDownloads => 'Borrar todas as descargas';

  @override
  String get original => 'Orixinal';

  @override
  String get changeDownloadLocation => 'Cambiar a localización de descarga';

  @override
  String get changeDownloadLocationDescription =>
      'As novas descargas gardaranse no cartafol seleccionado. As descargas existentes permanecerán na súa localización actual e pódense xestionar desde a configuración de almacenamento.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cannotWriteToFolder =>
      'Non se pode escribir no cartafol seleccionado. Escolle unha localización diferente ou concede permisos de almacenamento.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Queres gardar no cartafol Descargas?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Os medios descargados gardaranse en Descargas/Moonfin no teu dispositivo. Estes ficheiros serán visibles para outras aplicacións, como a túa galería ou reprodutor de música.\n\nAs descargas existentes permanecerán na súa localización actual.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcodificación: tempo restante non dispoñible';

  @override
  String get enable => 'Activar';

  @override
  String get clearAllDownloadsWarning =>
      'Isto eliminará todos os medios descargados e non se pode desfacer.';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get navigationStyle => 'Estilo de navegación';

  @override
  String get topBar => 'Barra superior';

  @override
  String get leftSidebar => 'Barra lateral esquerda';

  @override
  String get showShuffleButton => 'Mostrar o botón Shuffle';

  @override
  String get showGenresButton => 'Botón Mostrar xéneros';

  @override
  String get showFavoritesButton => 'Mostrar botón de favoritos';

  @override
  String get showLiveTvButton => 'Mostrar botón de TV en directo';

  @override
  String get showDownloadsButton => 'Mostrar botón de descargas';

  @override
  String get showLibrariesInButton =>
      'Mostrar bibliotecas na barra de ferramentas';

  @override
  String get showLibrariesIndividually => 'Mostrar bibliotecas por separado';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Mostra cada biblioteca como un botón propio na barra de navegación en vez de dentro do menú Bibliotecas';

  @override
  String get navbarAlwaysExpanded =>
      'Mostrar sempre as etiquetas da barra de navegación';

  @override
  String get showSeerrButton => 'Mostrar o botón de Seerr';

  @override
  String get navbarOpacity => 'Opacidade da barra de navegación';

  @override
  String get navbarColor => 'Cor da barra de navegación';

  @override
  String get mediaBarOverlayColor => 'Cor de superposición';

  @override
  String get mediaBarOverlayOpacity => 'Opacidade da superposición';

  @override
  String get gray => 'Gris';

  @override
  String get darkBlue => 'Azul escuro';

  @override
  String get purple => 'Roxo';

  @override
  String get teal => 'Cerceta';

  @override
  String get navy => 'Mariña';

  @override
  String get charcoal => 'Carbón vexetal';

  @override
  String get brown => 'marrón';

  @override
  String get darkRed => 'Vermello Escuro';

  @override
  String get darkGreen => 'Verde escuro';

  @override
  String get slate => 'Lousa';

  @override
  String get indigo => 'Índigo';

  @override
  String get libraryDisplay => 'Exposición da biblioteca';

  @override
  String get posterLabel => 'Cartel';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Bandeira';

  @override
  String get overridePerLibrarySettings =>
      'Anular a configuración por biblioteca';

  @override
  String get applyImageTypeToAllLibraries =>
      'Aplicar tipo de imaxe a todas as bibliotecas';

  @override
  String get multiServerLibraries => 'Bibliotecas multiservidor';

  @override
  String get showLibrariesFromAllServers =>
      'Mostra as bibliotecas de todos os servidores conectados';

  @override
  String get mergeLibrariesByType =>
      'Combinar bibliotecas de películas e series';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Coas bibliotecas multiservidor activadas, mostra unha biblioteca de Películas e outra de Series para todos os servidores. Un título presente en varios servidores aparece só unha vez.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count servidores',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Non se cambiou en $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Engadidos e estreados recentemente';

  @override
  String get hideWatchedInRecentRows => 'Ocultar vistos';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Ocultar o contido visto nas filas de inicio Engadidos recentemente e Estreados recentemente.';

  @override
  String get mergeRecentRowsByType => 'Combinar filas recentes por tipo';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combina bibliotecas separadas do mesmo tipo nas filas de inicio «Engadidos recentemente» e «Estreados recentemente».';

  @override
  String get libraryView => 'Vista da biblioteca';

  @override
  String get libraryStyle => 'Estilo da biblioteca de vídeo';

  @override
  String get libraryStyleDescription =>
      'Clásico é a cabeceira orixinal con botóns de icona. Moderno coloca a busca e os botóns etiquetados para ordenar, agrupar e filtrar nunha soa barra. Acoplado move os controis e as letras a un panel lateral.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Clásico é a cabeceira orixinal con botóns de icona. Moderno engade etiquetas con texto para ordenar, agrupar e filtrar debaixo da busca. Acoplado mantén os controis nunha barra na parte inferior da pantalla.';

  @override
  String get libraryStyleClassic => 'Clásico';

  @override
  String get libraryStyleModern => 'Moderno';

  @override
  String get libraryStyleDocked => 'Acoplado';

  @override
  String get bookLibraryStyle => 'Estilo da biblioteca de libros';

  @override
  String get bookLibraryStyleDescription =>
      'Clásico mostra os andeis orixinais baixo un título destacado. Sala de lectura ábrese co que estás lendo en tarxetas grandes. Libraría permite explorar toda a biblioteca nunha grella.';

  @override
  String get bookLibraryStyleClassic => 'Clásico';

  @override
  String get bookLibraryStyleReadingRoom => 'Sala de lectura';

  @override
  String get bookLibraryStyleBookstore => 'Libraría';

  @override
  String get musicLibraryStyle => 'Estilo da biblioteca de música';

  @override
  String get musicLibraryStyleDescription =>
      'Clásico mostra as filas orixinais baixo unha tarxeta de retomar. Acceso rápido comeza cunha grella dos teus álbums e listas de reprodución recentes. Inmersivo ábrese co álbum que estás escoitando.';

  @override
  String get musicLibraryStyleClassic => 'Clásico';

  @override
  String get musicLibraryStyleQuickAccess => 'Acceso rápido';

  @override
  String get musicLibraryStyleImmersive => 'Inmersivo';

  @override
  String get jumpBackIn => 'Seguir escoitando';

  @override
  String get yourPlaylists => 'As túas listas de reprodución';

  @override
  String get fromThisAlbum => 'Deste álbum';

  @override
  String get searchMusic => 'Buscar música';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count en curso';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Explorar todos os $count títulos',
      one: 'Explorar 1 título',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Buscar libros';

  @override
  String get libraryShowLabel => 'Mostrar';

  @override
  String get libraryAToZ => 'De A a Z';

  @override
  String get libraryJumpToLetter => 'Ir á letra';

  @override
  String get groupItemsIntoCollections => 'Agrupar os elementos en coleccións';

  @override
  String get hideCollectionAssociatedItems =>
      'Ocultar os elementos asociados a coleccións ao navegar polas bibliotecas';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Aviso sobre a agrupación de bibliotecas';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Para usar esta opción, asegúrate de que as opcións de biblioteca \"Agrupar as películas en coleccións\" e/ou \"Agrupar as series en coleccións\" estean activadas na configuración de visualización da túa biblioteca no servidor de Jellyfin ou Emby.';

  @override
  String get libraryVisibility => 'Visibilidade da biblioteca';

  @override
  String get libraryVisibilityDescription =>
      'Alterna a visibilidade da páxina de inicio por biblioteca. Reinicia Moonfin para que os cambios teñan efecto.';

  @override
  String get showInNavigation => 'Mostrar na navegación';

  @override
  String get showInLatestMedia => 'Mostra nos últimos medios';

  @override
  String get libraryOrder => 'Orde das bibliotecas';

  @override
  String get libraryOrderSubtitle => 'Escolle a orde das túas bibliotecas';

  @override
  String get libraryOrderDescription =>
      'As túas bibliotecas aparecen nesta orde en Os meus contidos, nas filas de engadidos recentemente e na barra de navegación. A orde gárdase na túa conta do servidor, así que tamén a usan outras aplicacións nas que inicies sesión.';

  @override
  String get libraryOrderTvHint =>
      'Preme esquerda ou dereita para mover a biblioteca resaltada.';

  @override
  String get libraryOrderSaveFailed =>
      'Non se puido gardar a orde das bibliotecas';

  @override
  String get sourceLibraries => 'Bibliotecas de orixe';

  @override
  String get sourceCollections => 'Coleccións Fonte';

  @override
  String get excludedGenres => 'Xéneros excluídos';

  @override
  String get selectAll => 'Seleccione Todo';

  @override
  String itemsSelected(int count) {
    return '$count seleccionados';
  }

  @override
  String get mediaBar => 'Barra de medios';

  @override
  String get mediaSources => 'Fontes de medios';

  @override
  String get behavior => 'Comportamento';

  @override
  String get seconds => 'segundos';

  @override
  String get mediaBarMode => 'Estilo de barra multimedia';

  @override
  String get mediaBarModeDescription =>
      'Escolla entre varios estilos de barra multimedia ou desactive a barra multimedia';

  @override
  String get peekHomeRows => 'Asomar filas de Inicio';

  @override
  String get peekHomeRowsDescription =>
      'Mostrar a metade superior da primeira fila na parte inferior da barra multimedia';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Desactivado';

  @override
  String get mediaBarModeBookshelf => 'Estante';

  @override
  String get mediaBarModeGallery => 'Galería';

  @override
  String get mediaBarModeBanner => 'Bandeira';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Activar a barra multimedia';

  @override
  String get showFeaturedContentSlideshow =>
      'Mostrar presentación de diapositivas de contido destacado na casa';

  @override
  String get contentType => 'Tipo de contido';

  @override
  String get mediaBarSourceType => 'Orixe';

  @override
  String get mediaBarSourceRandom => 'Aleatorio';

  @override
  String get mediaBarSortOrder => 'Orde';

  @override
  String get mediaBarSortOrderDescription =>
      'Orde na que se mostran as diapositivas seleccionadas na barra multimedia';

  @override
  String get mediaBarSortDefault => 'Orde predeterminada da fonte';

  @override
  String get mediaBarSortRandom => 'Aleatorio';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Data de engadido (máis recentes primeiro)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Data de engadido (máis antigas primeiro)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Data de lanzamento (máis recentes primeiro)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Data de lanzamento (máis antigos primeiro)';

  @override
  String get mediaBarNewReleaseBanner => 'Faixa de nova estrea';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Canto tempo despois da emisión dun episodio segue contando como novo.';

  @override
  String get mediaBarNewSeries => 'Nova serie';

  @override
  String get mediaBarNewSeason => 'Nova tempada';

  @override
  String get mediaBarNewEpisode => 'Novo episodio';

  @override
  String get mediaBarNewEpisodes => 'Novos episodios';

  @override
  String get mediaBarNewMovie => 'Nova película';

  @override
  String get mediaBarNewReleasesSection => 'Novas estreas';

  @override
  String get mediaBarSourceNewReleasesAll => 'Novas estreas';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Sinala series, tempadas, episodios e películas novas.';

  @override
  String get mediaBarNewReleaseKinds => 'Etiquetas';

  @override
  String get mediaBarNewEpisodeDays => 'Período de novo episodio';

  @override
  String get mediaBarNewMovieDays => 'Período de nova película';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Canto tempo segue marcada como nova unha película desde a súa estrea. As películas de cine adoitan chegar aos servidores un tempo despois de estrearse, así que dálle máis tempo ca aos episodios.';

  @override
  String get mediaBarNewMovieDetail => 'Mostrar lema';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Debaixo de «Nova película», mostra o lema da película. Se non ten, a etiqueta móstrase soa.';

  @override
  String get mediaBarFollowedFirst => 'Series seguidas primeiro';

  @override
  String get mediaBarFollowedFirstDescription =>
      'As series que comezaches ou marcaches como favoritas aparecen primeiro.';

  @override
  String get moviesAndTvShows => 'Películas e programas de televisión';

  @override
  String get moviesOnly => 'Só películas';

  @override
  String get tvShowsOnly => 'Só programas de televisión';

  @override
  String get itemCount => 'Número de elementos';

  @override
  String get noneSelected => 'Ningún seleccionado';

  @override
  String get noneExcluded => 'Ningún excluído';

  @override
  String get autoAdvance => 'Avance automático';

  @override
  String get autoAdvanceSlides =>
      'Avanza automaticamente á seguinte diapositiva';

  @override
  String get autoAdvanceInterval => 'Intervalo de avance automático';

  @override
  String get trailerPreview => 'Vista previa do tráiler';

  @override
  String get autoPlayTrailers =>
      'Reproduce automaticamente tráilers na barra multimedia despois de 3 segundos';

  @override
  String get trailerAudio => 'Audio dos tráilers';

  @override
  String get enableTrailerAudio =>
      'Activar o audio dos tráilers na barra multimedia';

  @override
  String get trailerVolume => 'Volume dos tráilers';

  @override
  String get trailerVolumeDescription =>
      'Volume dos tráilers na barra multimedia';

  @override
  String get trailerCaptions => 'Subtítulos dos tráilers';

  @override
  String get trailerCaptionsDescription =>
      'Mostrar subtítulos nos tráilers de YouTube';

  @override
  String get episodePreview => 'Vista previa do episodio';

  @override
  String get mediaPreview => 'Vista previa multimedia';

  @override
  String get episodePreviewDescription =>
      'Xoga unha vista previa en liña de 30 segundos en tarxetas enfocadas, sobrepasadas ou presionadas durante moito tempo';

  @override
  String get mediaPreviewDescription =>
      'Xoga unha vista previa en liña de 30 segundos en tarxetas enfocadas, sobrepasadas ou presionadas durante moito tempo';

  @override
  String get previewAudio => 'Vista previa de audio';

  @override
  String get enablePreviewAudio =>
      'Activa o audio para as vistas previas do tráiler e dos episodios';

  @override
  String get previewVolume => 'Volume da vista previa';

  @override
  String get previewVolumeDescription =>
      'Volume ao que se reproducen as vistas previas multimedia nas tarxetas';

  @override
  String get latestMedia => 'Últimos Medios';

  @override
  String get recentlyReleased => 'Lanzado recentemente';

  @override
  String get recentlyReleasedSeriesType =>
      'Ordenar series estreadas recentemente por';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ordenar as filas do inicio de series estreadas recentemente pola data de emisión da serie, da última tempada ou do último episodio';

  @override
  String get myMedia => 'Os meus medios';

  @override
  String get myMediaSmall => 'Os meus medios (pequeno)';

  @override
  String get continueWatching => 'Seguir vendo';

  @override
  String get resumeAudio => 'Reanudar o audio';

  @override
  String get resumeBooks => 'Libros de curriculum vitae';

  @override
  String get activeRecordings => 'Gravacións activas';

  @override
  String get playlists => 'Listas de reprodución';

  @override
  String get liveTV => 'TV en directo';

  @override
  String get favoriteChannels => 'Canles favoritas';

  @override
  String get resetToDefaults => 'Restablecer os valores predeterminados';

  @override
  String get homeRowPosterSize => 'Tamaño do póster da fila de inicio';

  @override
  String get configureImageTypeForEachRow =>
      'Configure o tipo de imaxe para cada fila de inicio activada';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Combina Continuar vendo e Seguinte';

  @override
  String get combineBothRows =>
      'Combina ambas filas nunha única sección de inicio';

  @override
  String get continueWatchingDefaultAction => 'Acción predeterminada';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Que ocorre ao seleccionar un elemento de Seguir vendo ou A continuación';

  @override
  String get goToDetailsScreen => 'Ir aos detalles';

  @override
  String get playImmediately => 'Reproducir inmediatamente';

  @override
  String get nextUpMaxDays => 'Máximo de días en A continuación';

  @override
  String get nextUpMaxDaysDescription =>
      'Canto tempo permanece unha serie en «A continuación» despois da última vez que a viches';

  @override
  String daysValue(int days) {
    return '$days días';
  }

  @override
  String get fullScreenRows => 'Filas de inicio expandidas';

  @override
  String get fullScreenRowsDescription =>
      'Limita as filas de inicio a 1 fila por pantalla';

  @override
  String get homeRowsPadding => 'Espazado das filas';

  @override
  String get homeRowsPaddingDescription =>
      'Personalizar o espazamento entre as filas de inicio';

  @override
  String get homeRowsPaddingClassic => 'Espazado das filas clásicas';

  @override
  String get homeRowsPaddingModern => 'Espazado das filas modernas';

  @override
  String get homeRowsGenresAndStudios => 'Xéneros e estudios';

  @override
  String get homeRowsExternalLists => 'Listas externas';

  @override
  String get homeRowsStreamingServices => 'Servizos de streaming';

  @override
  String get perRowSettings => 'Configuración por fila';

  @override
  String get autoLogin => 'Inicio de sesión automático';

  @override
  String get lastUser => 'Último Usuario';

  @override
  String get currentUser => 'Usuario actual';

  @override
  String get alwaysAuthenticate => 'Autenticarse sempre';

  @override
  String get requirePasswordWithToken =>
      'Require contrasinal incluso co token almacenado';

  @override
  String get confirmExit => 'Confirmar a saída';

  @override
  String get showConfirmationBeforeExiting =>
      'Mostra a confirmación antes de saír';

  @override
  String get blockContentWithRatings =>
      'Bloquear contido coas seguintes clasificacións:';

  @override
  String get noContentRatingsFound =>
      'Aínda non se atoparon clasificacións de contido neste servidor.';

  @override
  String get couldNotLoadServerRatings =>
      'Non se puideron cargar as valoracións do servidor. Mostrando só as valoracións gardadas.';

  @override
  String get couldNotRefreshRatings =>
      'Non se puideron actualizar as valoracións do servidor. Mostrando valoracións gardadas.';

  @override
  String get enablePinCode => 'Activa o código PIN';

  @override
  String get pinSynced => 'PIN sincronizado';

  @override
  String get pinResetFailed =>
      'Non se puido borrar o PIN do servidor. Se segue configurado, pídelle a un administrador do servidor que o elimine.';

  @override
  String get requirePinToAccess => 'Solicita un PIN para acceder á túa conta';

  @override
  String get changePin => 'Cambiar o PIN';

  @override
  String get setNewPinCode => 'Establece un novo código PIN';

  @override
  String get removePin => 'Eliminar o PIN';

  @override
  String get removePinProtection => 'Eliminar a protección do código PIN';

  @override
  String get screensaver => 'Salvapantallas';

  @override
  String get inAppScreensaver => 'Salvapantallas na aplicación';

  @override
  String get enableBuiltInScreensaver =>
      'Activa o protector de pantalla integrado';

  @override
  String get mode => 'Modo';

  @override
  String get libraryArt => 'Biblioteca Arte';

  @override
  String get logo => 'Logotipo';

  @override
  String get clock => 'Reloxo';

  @override
  String get timeout => 'Tempo de espera';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Nivel de atenuación';

  @override
  String get screensaverDuringAudio =>
      'Amosar durante a música e os audiolibros';

  @override
  String get screensaverDuringAudioDescription =>
      'Permite que o protector de pantalla se active mentres se reproduce audio, para que a portada non quede horas na pantalla.';

  @override
  String get sleepAfterIdle => 'Permitir o repouso da TV tras';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Pecha Moonfin tras este tempo sen premer ningún botón para que tomen o relevo o protector de pantalla e o temporizador de apagado da túa TV. O que estea en pausa detense primeiro para conservar o punto onde o deixaches.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Tras este tempo sen premer ningún botón, devólveselle a pantalla ao protector de pantalla e ao modo de repouso do teu Apple TV. Moonfin permanece aberto para que retomes xusto onde o deixaches.';

  @override
  String get maxAgeRating => 'Clasificación de idade máxima';

  @override
  String get any => 'Calquera';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Require clasificación de idade';

  @override
  String get onlyShowRatedContent => 'Mostra só contido clasificado';

  @override
  String get displayClockDuringScreensaver =>
      'Mostra o reloxo durante o protector de pantalla';

  @override
  String get clockModeStatic => 'Estático';

  @override
  String get clockModeBouncing => 'Rebotando';

  @override
  String get screensaverGeneralSettings => 'Configuración xeral';

  @override
  String get screensaverVisualComponents => 'Compoñentes visuais';

  @override
  String get screensaverLibraryContent => 'Contido da biblioteca';

  @override
  String get screensaverBackdrop => 'Fondo';

  @override
  String get screensaverBackdropBlack => 'Negro';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Sereno';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Compoñente adicional';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo de Moonfin';

  @override
  String get screensaverComponentRunner => 'Corredor';

  @override
  String get screensaverComponentMovement => 'Movemento dos compoñentes';

  @override
  String get screensaverComponentPosition => 'Posición dos compoñentes';

  @override
  String get screensaverComponentSize => 'Tamaño dos compoñentes';

  @override
  String get screensaverSourceLibrariesDefault => 'Todas (predeterminado)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (críticos)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Público)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacrítico';

  @override
  String get metacriticUser => 'Metacritic (usuario)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Valoración da comunidade';

  @override
  String get ratings => 'Valoracións';

  @override
  String get additionalRatings => 'Valoracións adicionais';

  @override
  String get mdblistWatchingNow => 'Véndose en MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count vendo';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users vendo agora · $movies películas · $shows series';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users viron hoxe · $movies películas · $shows series';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'Mostra as clasificacións de MDBList e TMDB';

  @override
  String get ratingLabels => 'Etiquetas de valoración';

  @override
  String get showLabelsNextToIcons =>
      'Mostra as etiquetas xunto ás iconas de valoración';

  @override
  String get ratingBadges => 'Insignias de valoración';

  @override
  String get showDecorativeBadges =>
      'Mostra distintivos decorativos detrás das valoracións';

  @override
  String get episodeRatings => 'Clasificación dos episodios';

  @override
  String get showRatingsOnEpisodes =>
      'Mostrar valoracións en episodios individuais';

  @override
  String get ratingSources => 'Fontes de valoración';

  @override
  String get ratingSourcesDescription =>
      'Activa e reordena as fontes de valoración que se mostran na aplicación';

  @override
  String get pluginDetected => 'Complemento detectado';

  @override
  String get pluginNotDetected => 'Plugin non detectado';

  @override
  String get pluginNotDetectedDescription =>
      'Actualmente non se detecta o complemento do servidor. A configuración local aínda usa os seus valores gardados ou os valores predeterminados integrados.';

  @override
  String get moonbaseAddress => 'Enderezo de Moonbase';

  @override
  String get pluginConnected => 'Conectado';

  @override
  String pluginConnectedVersion(String version) {
    return 'Conectado, versión $version';
  }

  @override
  String get pluginSyncOn => 'Sincronización activada';

  @override
  String get pluginSyncOff => 'Sincronización desactivada';

  @override
  String get syncProfileDescription =>
      'Este dispositivo sincronízase co perfil que escollas ata que elixas outro.';

  @override
  String get profileAppliesEverywhere => 'Aplícase en todas partes';

  @override
  String get profileOverridesGlobal => 'Substitúe os axustes globais';

  @override
  String get profileThisDevice => 'Este dispositivo';

  @override
  String get profileLoad => 'Cargar';

  @override
  String get profileLoadSubtitle => 'Do servidor a este dispositivo';

  @override
  String get profileSaveSubtitle => 'Deste dispositivo ao servidor';

  @override
  String resetNamedProfile(String profile) {
    return 'Restablecer o perfil $profile';
  }

  @override
  String get recentRequests => 'Solicitudes recentes';

  @override
  String get recentlyAdded => 'Engadido recentemente';

  @override
  String get trending => 'Tendencias';

  @override
  String get popularMovies => 'Películas populares';

  @override
  String get movieGenres => 'Xéneros cinematográficos';

  @override
  String get upcomingMovies => 'Próximas películas';

  @override
  String get studios => 'Estudios';

  @override
  String get popularSeries => 'Serie Popular';

  @override
  String get seriesGenres => 'Xéneros da serie';

  @override
  String get upcomingSeries => 'Próxima serie';

  @override
  String get networks => 'Redes';

  @override
  String get tags => 'Etiquetas';

  @override
  String get genresAndTags => 'Xéneros e etiquetas';

  @override
  String get seerrDiscoveryRows => 'Filas de descubrimento de Seerr';

  @override
  String get seerrDiscoverSliders => 'Carruseis de Descubrir en Seerr';

  @override
  String get yourWatchlist => 'A túa lista de seguimento';

  @override
  String get resetRowsToDefaults =>
      'Restablecer as filas aos valores predeterminados';

  @override
  String get enableSeerr => 'Activar Seerr';

  @override
  String get showSeerrInNavigation =>
      'Mostrar Seerr na navegación (require o complemento do servidor)';

  @override
  String get seerrUnavailable =>
      'Non dispoñible porque a compatibilidade con Seerr do complemento do servidor está desactivada.';

  @override
  String get nsfwFilter => 'Filtro NSFW';

  @override
  String get hideAdultContent => 'Ocultar contido para adultos nos resultados';

  @override
  String get showMissingCollectionItems =>
      'Mostrar elementos que faltan na colección';

  @override
  String get showMissingCollectionItemsDesc =>
      'Incluír os elementos que faltan nas páxinas de colección';

  @override
  String get showSeerrAvailabilityBadges =>
      'Mostrar insignias de dispoñibilidade de Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Mostra o estado de Seerr nos pósteres e nas tempadas en toda a aplicación';

  @override
  String get seerrBadgeStyle => 'Estilo da insignia';

  @override
  String get seerrBadgeStyleDescription =>
      'A insignia pon o punto de Seerr nunha esquina. A faixa mostra o estado na parte superior do póster.';

  @override
  String get seerrBadgeStyleBadge => 'Insignia';

  @override
  String get seerrNotificationsSection => 'Notificacións';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Notificacións de solicitudes novas';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Avísame cando alguén envíe unha solicitude';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Actualizacións das solicitudes';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Aprobadas, rexeitadas e engadidas á túa biblioteca';

  @override
  String get seerrNotifyIssuesTitle => 'Actualizacións dos problemas';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Problemas novos, respostas e resolucións';

  @override
  String get seerrNotifyNewMediaTitle => 'Novo contido engadido';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Calquera novidade engadida á biblioteca do servidor';

  @override
  String get seerrTestNotification => 'Enviar notificación de proba';

  @override
  String get seerrTestNotificationDesc =>
      'Comprobar a entrega de notificacións push na aplicación e en segundo plano';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dispositivos',
      one: '1 dispositivo',
    );
    return 'Enviouse a $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Enviouse a notificación na aplicación. As notificacións push do servidor non están activadas.';

  @override
  String get seerrTestNotificationFailed =>
      'Non se puido enviar a notificación de proba';

  @override
  String get seerrPushServerStatus => 'Push do servidor';

  @override
  String get seerrPushDeviceStatus => 'Push do dispositivo';

  @override
  String get seerrPushDeviceRegistered => 'Rexistrado';

  @override
  String get seerrPushDeviceNotRegistered => 'Non rexistrado';

  @override
  String get notificationsTitle => 'Notificacións';

  @override
  String get notificationsSettingsSubtitle =>
      'Alertas do servidor, horas de silencio e historial';

  @override
  String get notificationsSeerrLink =>
      'Escolle que alertas de solicitudes, incidencias e biblioteca recibes';

  @override
  String get notificationsLibrarySection => 'Biblioteca';

  @override
  String get notificationsNewEpisodes => 'Novos episodios';

  @override
  String get notificationsNewEpisodesDescription =>
      'As películas sempre envían notificacións. As series que ves son as que marcaches como favoritas ou xa comezaches.';

  @override
  String get notificationsNewEpisodesAll => 'Todas as series';

  @override
  String get notificationsNewEpisodesWatching => 'Só as series que vexo';

  @override
  String get notificationsRecordings => 'Gravacións';

  @override
  String get notificationsRecordingsSubtitle =>
      'Cando unha gravación que programaches remata ou falla';

  @override
  String get notificationsOtherSection => 'Outros';

  @override
  String get quietHours => 'Horas de silencio';

  @override
  String get quietHoursSubtitle =>
      'Reter as notificacións no móbil e enviar un resumo cando rematen';

  @override
  String get quietHoursStart => 'Comeza';

  @override
  String get quietHoursEnd => 'Remata';

  @override
  String get notificationHistory => 'Historial de notificacións';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sen ler',
      one: '1 sen ler',
      zero: 'Nada sen ler',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Aínda non hai notificacións';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dispositivos',
      one: '1 dispositivo',
    );
    return 'Enviada a $_temp0.';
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
          '$countString dispositivos xa non están rexistrados e elimináronse.',
      one: '1 dispositivo xa non está rexistrado e eliminouse.',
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
      other: 'Non se puido contactar con $countString dispositivos.',
      one: 'Non se puido contactar con 1 dispositivo.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Enviouse a notificación na aplicación. Non hai dispositivos rexistrados para notificacións push.';

  @override
  String get notificationChannelGeneral => 'Xeral';

  @override
  String get notificationChannelRequests => 'Novas solicitudes';

  @override
  String get notificationChannelRequestUpdates =>
      'Actualizacións de solicitudes';

  @override
  String get notificationChannelIssues => 'Problemas';

  @override
  String get notificationChannelNewMedia => 'Contido novo';

  @override
  String get notificationChannelReminders => 'Lembretes';

  @override
  String get notificationChannelMessages => 'Mensaxes do servidor';

  @override
  String get notificationChannelWatchParty => 'Visionados en grupo';

  @override
  String get notificationChannelRecordings => 'Gravacións';

  @override
  String loggedInAs(String username) {
    return 'Sesión iniciada como: $username';
  }

  @override
  String get discoverRows => 'Páxina de descubrimento de Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Activa as filas que queres ver na páxina principal de Seerr. Arrastra para reordenar. A orde personalizada sincronízase con Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Activa as filas que queres ver na páxina principal de Seerr. Arrastra para reordenar. A orde personalizada sincronízase con Moonbase.';

  @override
  String get enabled => 'Activado';

  @override
  String get hidden => 'Oculto';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String versionValue(String version) {
    return 'Versión $version';
  }

  @override
  String get openSourceLicenses => 'Licenzas de código aberto';

  @override
  String get sourceCode => 'Código fonte';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Busca actualizacións agora';

  @override
  String get checksLatestDesktopRelease =>
      'Consulta a última versión de escritorio desta plataforma';

  @override
  String get youAreUpToDate => 'Estás ao día.';

  @override
  String get couldNotCheckForUpdates =>
      'Non se puideron buscar actualizacións neste momento.';

  @override
  String get noCompatibleUpdate =>
      'Non se atopou ningún paquete de actualización compatible para esta plataforma.';

  @override
  String get updateChecksNotSupported =>
      'As comprobacións de actualización non son compatibles nesta plataforma.';

  @override
  String get updateNotificationsDisabled =>
      'As notificacións de actualización están desactivadas.';

  @override
  String get pleaseWaitBeforeChecking => 'Agarde antes de comprobar de novo.';

  @override
  String get latestUpdateAlreadyShown =>
      'Xa se mostrou a última actualización.';

  @override
  String get updateAvailable => 'Actualización dispoñible.';

  @override
  String updateAvailableVersion(String version) {
    return 'Actualización dispoñible: v$version';
  }

  @override
  String get updateNotifications => 'Actualizar notificacións';

  @override
  String get showWhenUpdatesAvailable =>
      'Mostra cando hai actualizacións dispoñibles';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version dispoñible';
  }

  @override
  String get readReleaseNotes => 'Ler as notas da versión';

  @override
  String get downloadingUpdate => 'Descargando actualización...';

  @override
  String get updateDownloadFailed =>
      'Fallou a descarga da actualización. Téntao de novo.';

  @override
  String get openReleasesPage => 'Abre a páxina de lanzamentos';

  @override
  String get navigation => 'Navegación';

  @override
  String get watchedIndicatorsBackdrops => 'Indicadores observados, fondos';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Cor do foco, indicadores observados, fondos';

  @override
  String get navbarStyleToolbarAppearance =>
      'Estilo da barra de navegación, botóns da barra de ferramentas, aparencia';

  @override
  String get featuredContentAppearance => 'Contido destacado, aparencia';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Límite da caché de imaxes';

  @override
  String get clearImageCache => 'Limpar a caché de imaxes';

  @override
  String get imageCacheCleared => 'Limpouse a caché de imaxes';

  @override
  String get clear => 'Limpar';

  @override
  String get browse => 'Explorar';

  @override
  String get noResults => 'Sen resultados';

  @override
  String get seerrAvailableStatus => 'Dispoñible';

  @override
  String get seerrRequestedStatus => 'Solicitado';

  @override
  String get seerrDownloading => 'Descargando';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Descargando · $done / $total';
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
    return 'Descargando · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importando';

  @override
  String get seerrWaitingForImport => 'Descargada, á espera de importación';

  @override
  String get seerrDownloadStalled => 'Estancada';

  @override
  String get seerrDownloadFailed => 'Fallou a descarga';

  @override
  String get seerrImportBlocked => 'Importación bloqueada';

  @override
  String get seerrNotFoundYet => 'Aínda non se atopou';

  @override
  String get seerrSearchingIndexers => 'Buscando nos indexadores';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Aínda non atopado · buscado $when';
  }

  @override
  String get seerrNotAvailableYet => 'Aínda non dispoñible';

  @override
  String seerrAvailableOn(String date) {
    return 'Dispoñible o $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Próximo episodio o $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Obter outra versión';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service eliminará $release do cliente de descargas, bloqueará esa versión para que non se volva descargar e buscará outra.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Eliminada. $service está buscando outra versión.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Non se puido eliminar a descarga';

  @override
  String itemsCount(int count) {
    return '$count elementos';
  }

  @override
  String get seerrSettings => 'Configuración de Seerr';

  @override
  String get requestMore => 'Solicita máis';

  @override
  String get requestMore4k => 'Solicitar máis en 4K';

  @override
  String get request => 'Solicitude';

  @override
  String get request4k => 'Solicitar en 4K';

  @override
  String get requested4k => '4K solicitado';

  @override
  String get cancelRequest => 'Cancelar solicitude';

  @override
  String get cancelRequest4k => 'Cancelar solicitude en 4K';

  @override
  String get playInMoonfin => 'Xoga en Moonfin';

  @override
  String get requestedByLabel => 'Solicitado por';

  @override
  String requestedByName(String name) {
    return 'Solicitado por $name';
  }

  @override
  String get manageRequests => 'Xestionar solicitudes';

  @override
  String get watchlist => 'Lista de seguimento';

  @override
  String get onWatchlist => 'Na lista de seguimento';

  @override
  String get approve => 'Aprobar';

  @override
  String get declineAction => 'Declinar';

  @override
  String get similar => 'Semellante';

  @override
  String get recommendations => 'Recomendacións';

  @override
  String cancelRequestForTitle(String title) {
    return 'Cancelar a solicitude de \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Cancelar $count solicitudes de \"$title\"?';
  }

  @override
  String get keep => 'Manteña';

  @override
  String get removeRequest => 'Eliminar solicitude';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Eliminarase a túa solicitude fallida de «$title». Poderás volver solicitala máis tarde.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Non se eliminou a solicitude. Volveuse tentar ou xa chegou parte dela.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Eliminarase a solicitude fallida de «$title» feita por $name. Poderá volver solicitala máis tarde.';
  }

  @override
  String get removeFailedRequestError =>
      'Non se puido eliminar a solicitude. Téntao de novo.';

  @override
  String get itemNotFoundInLibrary =>
      'Non se atopou o elemento na túa biblioteca de Moonfin';

  @override
  String get errorSearchingLibrary =>
      'Produciuse un erro ao buscar na biblioteca';

  @override
  String budgetAmount(String amount) {
    return 'Orzamento: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Ingresos: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Solicitar $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Solicitar $type en 4K';
  }

  @override
  String get submitRequest => 'Enviar solicitude';

  @override
  String get allSeasons => 'Todas as estacións';

  @override
  String get seerrSeriesContinuing =>
      'Serie en emisión · Pódense solicitar futuras tempadas';

  @override
  String get seerrSeriesMatchDescription =>
      'Non puidemos emparellar esta serie automaticamente. Escolle a correcta abaixo.';

  @override
  String get seerrSeriesNoMatch =>
      'Non atopamos ningunha coincidencia para esta serie, polo que non se pode solicitar.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr non atopou ningunha coincidencia para esta serie ou non foi posible contactar con el. Téntao de novo ou comproba a serie en Seerr.';

  @override
  String get advancedOptions => 'Opcións avanzadas';

  @override
  String get noServiceServersConfigured =>
      'Non se configuraron servidores de servizo';

  @override
  String get server => 'Servidor';

  @override
  String get qualityProfile => 'Perfil de calidade';

  @override
  String get rootFolder => 'Cartafol raíz';

  @override
  String get showMore => 'Mostrar máis';

  @override
  String get appearances => 'Aparicións';

  @override
  String get crewSection => 'Tripulación';

  @override
  String get noRequests => 'Sen solicitudes';

  @override
  String get pendingStatus => 'Pendente';

  @override
  String get declinedStatus => 'Rexeitou';

  @override
  String get partiallyAvailable => 'Dispoñible parcialmente';

  @override
  String get downloadingStatus => 'Descargando';

  @override
  String get approvedStatus => 'Aprobado';

  @override
  String get notRequestedStatus => 'Non solicitado';

  @override
  String get blocklistedStatus => 'Bloqueado';

  @override
  String get deletedStatus => 'Eliminado';

  @override
  String get failedStatus => 'Fallou';

  @override
  String get processingStatus => 'En proceso';

  @override
  String modifiedByName(String name) {
    return 'Modificado por $name';
  }

  @override
  String get completedStatus => 'Completada';

  @override
  String get requestErrorDuplicate => 'Este título xa se solicitou';

  @override
  String get requestErrorQuota => 'Acadaches o límite de solicitudes';

  @override
  String get requestErrorBlocklisted => 'Este título está na lista de bloqueo';

  @override
  String get requestErrorNoSeasons => 'Non quedan tempadas por solicitar';

  @override
  String get requestErrorPermission =>
      'Non tes permiso para facer esta solicitude';

  @override
  String get seerrRequestsTitle => 'Solicitudes';

  @override
  String get seerrIssuesTitle => 'Problemas';

  @override
  String get sortNewest => 'Máis recentes';

  @override
  String get sortLastModified => 'Última modificación';

  @override
  String get noIssues => 'Non hai problemas';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Quédanche $remaining de $limit solicitudes de películas';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Quédanche $remaining de $limit solicitudes de tempadas';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Forma parte de $name';
  }

  @override
  String get viewCollection => 'Ver a colección';

  @override
  String get requestCollection => 'Solicitar a colección';

  @override
  String requestMoviesCount(int count) {
    return 'Solicitar $count películas';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Solicitando $current de $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Solicitáronse $count películas';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Solicitáronse $ok de $total películas';
  }

  @override
  String get reportIssue => 'Informar dun problema';

  @override
  String get issueTypeVideo => 'Vídeo';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get issueTypeMetadata => 'Detalles ou imaxes';

  @override
  String get issueTypeVersion => 'Versión ou edición incorrecta';

  @override
  String get issueDetailsOptional => 'Detalles (opcional)';

  @override
  String get issueDetailsRequiredHint =>
      'Describe o problema para comunicalo en «Outro».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Usa $max caracteres como máximo.';
  }

  @override
  String get issueReportPrivate =>
      'Só ti e os administradores podedes ver o teu informe.';

  @override
  String get issueReportSharedWithTracker =>
      'Só ti e os administradores podedes ver o teu informe en Silo. Tamén se envía, co teu nome, ao sistema de seguimento de problemas que usan.';

  @override
  String get issueReported => 'Problema comunicado';

  @override
  String get issueStatusDismissed => 'Desestimado';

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
    return 'Comunicado por $name e $count máis';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Os comentarios tamén se envían ao sistema de seguimento de problemas que usan os administradores do teu servidor.';

  @override
  String get withdrawIssueAction => 'Retirar incidencia';

  @override
  String get withdrawIssueConfirm =>
      'Retirar esta incidencia? Eliminaranse o teu informe e os teus comentarios.';

  @override
  String get deleteSiloIssueConfirm =>
      'Eliminar esta incidencia? Eliminaranse os seus informes e a súa cronoloxía. Calquera copia no xestor de incidencias manterase.';

  @override
  String get issueReportDisabled =>
      'Os informes de problemas están desactivados neste servidor.';

  @override
  String get issueReportUnavailable =>
      'Este título xa non está dispoñible para ti.';

  @override
  String get issueReportQuota =>
      'Tes demasiados problemas abertos. Poderás comunicar máis cando se resolvan algúns.';

  @override
  String get issueReportLater =>
      'Agora mesmo non podes comunicar máis problemas. Téntao de novo máis tarde.';

  @override
  String get issueReportFailed =>
      'Non se puido comunicar este problema. Téntao de novo.';

  @override
  String get issueActionFailed =>
      'Non se puido actualizar este problema. Téntao de novo.';

  @override
  String get whatsWrong => 'Que ocorre?';

  @override
  String get allEpisodes => 'Todos os episodios';

  @override
  String get episode => 'Episodio';

  @override
  String get openStatus => 'Aberto';

  @override
  String get resolvedStatus => 'Resolto';

  @override
  String get resolveAction => 'Resolver';

  @override
  String get reopenAction => 'Reabrir';

  @override
  String reportedByName(String name) {
    return 'Informado por $name';
  }

  @override
  String commentsCount(int count) {
    return '$count comentarios';
  }

  @override
  String get addComment => 'Engadir un comentario';

  @override
  String get deleteIssueConfirm => 'Eliminar este problema?';

  @override
  String get submitReport => 'Enviar o informe';

  @override
  String get tmdbScore => 'Puntuación TMDB';

  @override
  String get releaseDateLabel => 'Data de lanzamento';

  @override
  String get firstAirDateLabel => 'Primeira cita de emisión';

  @override
  String get revenueLabel => 'Ingresos';

  @override
  String get runtimeLabel => 'Tempo de execución';

  @override
  String get budgetLabel => 'Orzamento';

  @override
  String get originalLanguageLabel => 'Lingua orixinal';

  @override
  String get seasonsLabel => 'Tempadas';

  @override
  String get episodesLabel => 'Episodios';

  @override
  String get access => 'Acceso';

  @override
  String get add => 'Engadir';

  @override
  String get address => 'Enderezo';

  @override
  String get analytics => 'Analítica';

  @override
  String get catalog => 'Catálogo';

  @override
  String get content => 'Contido';

  @override
  String get copy => 'Copiar';

  @override
  String get create => 'Crear';

  @override
  String get disable => 'Desactivar';

  @override
  String get done => 'Feito';

  @override
  String get edit => 'Editar';

  @override
  String get encoding => 'Codificación';

  @override
  String get error => 'Erro';

  @override
  String get forward => 'Avanzar';

  @override
  String get general => 'Xeral';

  @override
  String get go => 'Vaia';

  @override
  String get install => 'Instalar';

  @override
  String get installed => 'Instalado';

  @override
  String get interval => 'Intervalo';

  @override
  String get name => 'Nome';

  @override
  String get networking => 'Rede';

  @override
  String get next => 'Seguinte';

  @override
  String get path => 'Camiño';

  @override
  String get paused => 'En pausa';

  @override
  String get permissions => 'Permisos';

  @override
  String get processing => 'Procesamento';

  @override
  String get profile => 'Perfil';

  @override
  String get provider => 'Provedor';

  @override
  String get refresh => 'Actualizar';

  @override
  String get remote => 'Mando a distancia';

  @override
  String get rename => 'Cambiar o nome';

  @override
  String get revoke => 'Revogar';

  @override
  String get role => 'Papel';

  @override
  String get root => 'Raíz';

  @override
  String get run => 'Corre';

  @override
  String get search => 'Buscar';

  @override
  String get select => 'Seleccione';

  @override
  String get send => 'Enviar';

  @override
  String get sessions => 'Sesións';

  @override
  String get set => 'Establecer';

  @override
  String get status => 'Estado';

  @override
  String get stop => 'Deter';

  @override
  String get streaming => 'Transmisión en directo';

  @override
  String get time => 'Tempo';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Desinstalar';

  @override
  String get up => 'Arriba';

  @override
  String get update => 'Actualizar';

  @override
  String get upload => 'Cargar';

  @override
  String get unmute => 'Activar o silencio';

  @override
  String get mute => 'Silenciar';

  @override
  String get branding => 'Marca';

  @override
  String get adminDrawerDashboard => 'Panel de control';

  @override
  String get adminDrawerAnalytics => 'Analítica';

  @override
  String get adminDrawerSettings => 'Configuración';

  @override
  String get adminDrawerBranding => 'Marca';

  @override
  String get adminDrawerUsers => 'Usuarios';

  @override
  String get adminDrawerLibraries => 'Bibliotecas';

  @override
  String get adminDrawerDisplay => 'Visualización';

  @override
  String get adminDrawerMetadata => 'Metadatos';

  @override
  String get adminDrawerNfo => 'Configuración NFO';

  @override
  String get adminDrawerTranscoding => 'Transcodificación';

  @override
  String get adminDrawerResume => 'Retomar';

  @override
  String get adminDrawerStreaming => 'Transmisión en directo';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dispositivos';

  @override
  String get adminDrawerActivity => 'Actividade';

  @override
  String get adminDrawerNetworking => 'Rede';

  @override
  String get adminDrawerApiKeys => 'Claves API';

  @override
  String get adminDrawerBackups => 'Copias de seguridade';

  @override
  String get adminDrawerLogs => 'Rexistros';

  @override
  String get adminDrawerScheduledTasks => 'Tarefas programadas';

  @override
  String get adminDrawerPlugins => 'Complementos';

  @override
  String get adminDrawerRepositories => 'Repositorios';

  @override
  String get adminDrawerLiveTv => 'TV en directo';

  @override
  String get adminExitTooltip => 'Saír do administrador';

  @override
  String get adminPremiereNoteLiveTv =>
      'A TV en directo require Emby Premiere. Sen el, o servidor non importa canles nin grava nada.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore require Emby Premiere cando remate a proba.';

  @override
  String get adminGeneralRunAtStartup => 'Executar o servidor ao iniciar';

  @override
  String get adminGeneralLaunchWebApp =>
      'Abrir a aplicación web nun navegador cando se inicie o servidor';

  @override
  String get adminGeneralBannerText => 'Texto do báner da pantalla de inicio';

  @override
  String get adminGeneralBannerTextHelp =>
      'Móstrase a todos os usuarios na súa pantalla de inicio';

  @override
  String get adminGeneralSectionMaintenance => 'Modo de mantemento';

  @override
  String get adminGeneralMaintenanceMode =>
      'Poñer o servidor en modo de mantemento';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Os usuarios só ven a mensaxe de mantemento.';

  @override
  String get adminGeneralMaintenanceMessage => 'Mensaxe de mantemento';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Déixaa en branco para mostrar unha mensaxe xeral no idioma de cada usuario.';

  @override
  String get adminGeneralSectionUpdates => 'Actualizacións automáticas';

  @override
  String get adminGeneralAutoUpdate => 'Actualizar o servidor automaticamente';

  @override
  String get adminGeneralAutoRestart =>
      'Reiniciar automaticamente para aplicar as actualizacións';

  @override
  String get adminGeneralAutoRestartHelp =>
      'O servidor só se reinicia cando non hai usuarios activos.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Tras un evento do sistema ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Require Emby Premiere tras unha proba gratuíta de 14 días';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby fai copias de seguridade mediante o complemento Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'O complemento Backup & Restore non está instalado. Instálao desde o catálogo de complementos para facer copias de seguridade deste servidor.';

  @override
  String get adminEmbyBackupNow => 'Facer copia de seguridade agora';

  @override
  String get adminEmbyFullBackup => 'Copia de seguridade completa';

  @override
  String get adminEmbyLightBackups => 'Copias de seguridade da base de datos';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Restaurar $name? Substitúe as bibliotecas, os axustes, os usuarios e os contrasinais deste servidor, e este apágase ao rematar. Pode que teñas que inicialo de novo manualmente.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Restaurar o ID do servidor';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Desactiva isto ao restaurar a mesma copia de seguridade en máis dun servidor.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'A restauración rematou e o servidor está a apagarse. Iníciao de novo se non se reinicia só.';

  @override
  String get adminHiddenRemotely =>
      'Ocultar nas pantallas de inicio de sesión ao conectarse en remoto';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Ocultar nas pantallas de inicio de sesión en dispositivos nos que nunca iniciou sesión';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Limita cantos vídeos pode reproducir este usuario á vez.';

  @override
  String get adminUnlimited => 'Sen límite';

  @override
  String get adminAutoRemoteQuality => 'Calidade remota automática (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Úsase en remoto cando o reprodutor está en calidade automática. Déixao baleiro para detectalo.';

  @override
  String get adminAllowCameraUpload => 'Permitir a subida desde a cámara';

  @override
  String get adminAllowSubtitleDownloading =>
      'Permitir a descarga de subtítulos';

  @override
  String get adminAllowMediaConversion => 'Permitir a conversión multimedia';

  @override
  String get adminAllowSyncTranscoding =>
      'Permitir descargas que requiran transcodificación';

  @override
  String get adminAllowSharingPersonalItems =>
      'Permitir compartir listas de reprodución con outros usuarios';

  @override
  String get adminAllowPreferenceAccess =>
      'Permitir cambiar o propio contrasinal e a imaxe de perfil';

  @override
  String get adminTagMode => 'Modo de etiquetas';

  @override
  String get adminEmbyConnect => 'Emby Conectar';

  @override
  String get adminEmbyConnectUser =>
      'Nome de usuario ou correo electrónico de Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Permite que este usuario inicie sesión desde calquera aplicación de Emby sen coñecer o enderezo do servidor.';

  @override
  String get adminEmbyConnectLink => 'Vincular';

  @override
  String get adminEmbyConnectUnlink => 'Desvincular';

  @override
  String get adminEmbyConnectLinked => 'Vinculado a Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Invitación enviada. O vínculo crearase cando a acepten.';

  @override
  String get adminEmbyConnectUnlinked => 'Vínculo con Emby Connect eliminado';

  @override
  String get adminEmbyConnectNotFound =>
      'Non hai ningunha conta de Emby Connect con ese nome de usuario ou correo electrónico.';

  @override
  String get adminLibImportPlaylists =>
      'Importar ficheiros de listas de reprodución';

  @override
  String get adminLibExcludeFromSearch => 'Excluír da busca global';

  @override
  String get adminLibForcedSubtitlesOnly => 'Descargar só subtítulos forzados';

  @override
  String get adminLibImportCollections =>
      'Importar coleccións desde descargadores de metadatos';

  @override
  String get adminLibThumbnailInterval =>
      'Intervalo das miniaturas de vista previa';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Cada $count segundos';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Nos marcadores de capítulo';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Gardar as miniaturas de vista previa nos cartafoles multimedia';

  @override
  String get adminLibrarySectionMarkers => 'Marcadores de introdución';

  @override
  String get adminLibIntroDetection => 'Detectar introducións';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Detectar introducións durante a análise da biblioteca';

  @override
  String get adminProviderEmbyGuide => 'Datos da guía de Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Escolle unha grella. Se non aparece ningunha, comproba o código postal. As grellas requiren Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Espertar o servidor para as gravacións';

  @override
  String get adminDrawerLiveTvChannels => 'Canles de TV en directo';

  @override
  String get adminPageDescLiveTvChannels =>
      'Activar e desactivar canles e definir a súa orde';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Aínda non hai canles. Aparecerán aquí en canto se configure un sintonizador e o servidor importe as súas canles.';

  @override
  String get adminTranscodingHwaAdvanced => 'Avanzado';

  @override
  String get adminTranscodingHwaHelp =>
      'O modo avanzado permíteche escoller e ordenar os códecs por hardware.';

  @override
  String get adminTranscodingHwDecoders =>
      'Descodificadores por hardware preferidos';

  @override
  String get adminTranscodingHwEncoders =>
      'Codificadores por hardware preferidos';

  @override
  String get adminTranscodingTempPathHelp =>
      'Onde o transcodificador garda os seus ficheiros de traballo. Déixao baleiro para usar o cartafol de datos do servidor.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Reduce a velocidade da transcodificación cando xa hai abondo no búfer, para diminuír o uso da CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Aumenta o volume cando se mestura o audio a menos canles. 1 mantén o volume orixinal.';

  @override
  String get adminTranscodingFontExtraction =>
      'Permitir extraer fontes sobre a marcha';

  @override
  String get adminTranscodingMaxResolution =>
      'Resolución máxima de transcodificación';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Un límite en cada transcodificación, independentemente da calidade que pida a aplicación.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapeamento de tons nas transcodificacións por software';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapeamento de tons nas transcodificacións por hardware';

  @override
  String get adminTranscodingToneMapHelp =>
      'Evita que o vídeo HDR se vexa escuro e descolorido ao transcodificalo.';

  @override
  String get adminNetworkingLocalAddress => 'Enderezo IP local';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'O enderezo local que o servidor envía ás aplicacións. Déixao baleiro para detectalo automaticamente.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS está xestionado por un proxy inverso';

  @override
  String get adminNetworkingExternalDomain => 'Dominio externo';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Un dominio ou nome de DNS dinámico para conexións remotas, sen o protocolo nin o porto. Un certificado personalizado requíreo.';

  @override
  String get adminNetworkingUpnp => 'Activar a asignación automática de portos';

  @override
  String get adminNetworkingUpnpHelp =>
      'Tenta asignar o porto público ao porto local con UPnP. Algúns routers non o admiten.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Ler as cabeceiras de proxy para obter os enderezos dos clientes';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Usa cabeceiras como X-Forwarded-For para atopar o enderezo de cada cliente. Actívao só detrás dun proxy inverso.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Só cando conteñan enderezos remotos';

  @override
  String get adminNetworkingIpv4Only => 'Usar IPv4 para as solicitudes saíntes';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Para cando non se poida acceder aos provedores de metadatos e a outros servizos a través de IPv6.';

  @override
  String get adminOnePerLine => 'Un por liña';

  @override
  String get adminStreamingStreamLimit =>
      'Máximo de transmisións de vídeo simultáneas';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Cantos vídeos se poden reproducir á vez no servidor. 0 significa sen límite.';

  @override
  String get adminSyncJobsConversions => 'Tarefas de conversión';

  @override
  String get adminSyncJobsDownloads => 'Tarefas de descarga';

  @override
  String get adminSyncJobsEmpty => 'Non hai tarefas';

  @override
  String get adminSyncJobCancel => 'Cancelar tarefa';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Cancelar $name e eliminalo da lista?';
  }

  @override
  String get adminSyncJobConverting => 'Convertendo';

  @override
  String get adminSyncJobReady => 'Listo para transferir';

  @override
  String get adminSyncJobTransferring => 'Transferindo';

  @override
  String get adminSyncJobCompletedWithError => 'Completado con erros';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Base de datos';

  @override
  String get adminPageDescDatabase => 'Tamaño da caché e mantemento';

  @override
  String get adminDatabaseWarning =>
      'Son opcións avanzadas. Déixaas nos valores predeterminados salvo que teñas un motivo para cambialas.';

  @override
  String get adminDatabaseCacheSize => 'Tamaño da caché da base de datos (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Que parte de cada ficheiro da base de datos garda o servidor na memoria. Un valor maior pode facer que o servidor vaia máis rápido. Aplícase tras reiniciar.';

  @override
  String get adminDatabaseOptimize =>
      'Optimizar a base de datos ao apagar o servidor';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Normalmente non fai nada, pero de cando en vez executa unha análise que mellora as consultas do servidor. Os apagados poden tardar máis.';

  @override
  String get adminDatabaseAnalysisLimit => 'Límite de filas da análise';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Aproximadamente cantas filas de cada índice le o paso de optimización. Máis filas dan mellor resultado, pero poden facer máis lentos os apagados.';

  @override
  String get adminDatabaseVacuum =>
      'Compactar a base de datos no próximo inicio';

  @override
  String get adminDatabaseVacuumHelp =>
      'Reconstrúe o ficheiro da base de datos para que ocupe o mínimo espazo posible, o que pode mellorar o rendemento. Non se pode usar o servidor mentres se executa e non mostra o progreso, así que non o forces a pechar. Desactívase automaticamente despois dese inicio.';

  @override
  String get adminDrawerCinemaIntros => 'Introducións de cinema';

  @override
  String get adminPageDescCinemaIntros =>
      'Tráilers e introducións antes da reprodución';

  @override
  String get adminCinemaIntrosPlayBefore => 'Reproducir introducións antes de';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Incluír tráilers de películas novas e de próxima estrea';

  @override
  String get adminCinemaIntrosOlder => 'Incluír tráilers de películas antigas';

  @override
  String get adminCinemaIntrosLibrary =>
      'Incluír tráilers de películas das miñas bibliotecas';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Require ter configurados tráilers locais.';

  @override
  String get adminCinemaIntrosCount => 'Número de tráilers para reproducir';

  @override
  String get adminCinemaIntrosParental => 'Control parental intelixente';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Só escolle tráilers coa mesma clasificación por idade ou inferior á do contido que se está vendo.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Reproducir introducións só antes de contido non visto';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Reproducir só tráilers similares ao que se está vendo';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Segundo os xéneros, etiquetas e estudios compartidos, entre outros.';

  @override
  String get adminCinemaIntrosCustom => 'Introducións personalizadas';

  @override
  String get adminCinemaIntrosCustomPath =>
      'Cartafol de introducións personalizadas';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Un cartafol con vídeos. Escóllese un ao azar e reprodúcese despois dos tráilers.';

  @override
  String get adminCinemaIntrosCodecPath => 'Cartafol de introducións por códec';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Un cartafol con vídeos. O que teña un nome de ficheiro que coincida co códec de vídeo, o códec de audio, o perfil de audio ou unha etiqueta reprodúcese antes do contido principal.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To e servidor DLNA';

  @override
  String get adminDlnaPlayTo => 'Activar DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby pode atopar dispositivos na túa rede e controlalos de forma remota.';

  @override
  String get adminDlnaServer => 'Activar o servidor DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Permite que o servidor transmita contido multimedia a dispositivos DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Usuario predeterminado';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Indica de que usuario son as bibliotecas que ven os dispositivos conectados. Un perfil de dispositivo pode substituílo.';

  @override
  String get adminDlnaDebugLog => 'Activar o rexistro de depuración de DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Xera ficheiros de rexistro grandes. Actívao só durante a resolución de problemas.';

  @override
  String get adminDrawerCameraUpload => 'Subida desde a cámara';

  @override
  String get adminPageDescCameraUpload =>
      'Onde se gardan as fotos dos teléfonos';

  @override
  String get adminCameraUploadPath => 'Cartafol de subida desde a cámara';

  @override
  String get adminCameraUploadPathHelp =>
      'Déixao en branco para usar o cartafol predeterminado. Un cartafol personalizado tamén se debe engadir como biblioteca.';

  @override
  String get adminCameraUploadSubfolders =>
      'Crear un subcartafol para cada dispositivo';

  @override
  String get adminDrawerConversions => 'Conversións';

  @override
  String get adminPageDescConversions => 'Contido convertido e descargas';

  @override
  String get adminConversionsTempPath => 'Cartafol de ficheiros temporais';

  @override
  String get adminConversionsTempPathHelp =>
      'Onde se garda o contido multimedia mentres se converte.';

  @override
  String get adminConversionsFullSpeed => 'Converter á máxima velocidade';

  @override
  String get adminConversionsFullSpeedHelp =>
      'As conversións execútanse a baixa velocidade de forma predeterminada para manter a carga baixa.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Estado e clave da licenza';

  @override
  String get adminPremiereActive => 'Premiere está activo neste servidor.';

  @override
  String get adminPremiereInactive =>
      'Este servidor non ten clave de Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Hai unha clave definida, pero non está activa. Pode estar mal escrita ou caducada.';

  @override
  String get adminPremiereCurrentKey => 'Clave actual';

  @override
  String get adminPremiereNewKey => 'Nova clave';

  @override
  String get adminPremiereNewKeyHint =>
      'Pega a clave do teu correo de Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Gardar clave';

  @override
  String get adminPremiereRemoveKey => 'Quitar clave';

  @override
  String get adminPremiereKeyRejected =>
      'Emby gardou a clave, pero non a aceptou.';

  @override
  String get adminPremiereLoadFailed =>
      'Non se puido cargar o estado de Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Requírese Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Isto require unha subscrición activa de Emby Premiere no servidor.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Isto require unha subscrición activa de Emby Premiere. Emby garda o axuste, pero non o usará ata que Premiere estea activo.';

  @override
  String get embyPremiereLearnMore => 'Máis información';

  @override
  String get embyPremiereSaveAnyway => 'Gardar igualmente';

  @override
  String get embyPremiereEnterKey => 'Introducir clave';

  @override
  String get adminPremiereNote =>
      'Require Emby Premiere. O servidor garda este axuste, pero non o usará ata que Premiere estea activo.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID de $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Persoa';

  @override
  String get adminExternalIdTypeArtist => 'Artista';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Artista do álbum';

  @override
  String get adminExternalIdTypeOtherArtist => 'Outro artista';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grupo de lanzamento';

  @override
  String get adminExternalIdTypeBook => 'Libro';

  @override
  String get adminPlaybackHwAccelWarning =>
      'A aceleración por hardware pode ser inestable nalgúns sistemas. Mantén o sistema operativo e os controladores de vídeo actualizados e volve poñelo en Ningún se o vídeo deixa de reproducirse.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Os cambios nos axustes de metadatos aplícanse ao contido novo. Para actualizar o contido existente, actualízao desde a súa páxina de detalles ou actualiza a biblioteca.';

  @override
  String get adminLibFetcherSettings => 'Axustes de obtención';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Opcións de imaxe para $type';
  }

  @override
  String get adminLibFetchImages => 'Obter imaxes';

  @override
  String get adminLibMaxBackdrops => 'Número máximo de fondos por elemento';

  @override
  String get adminLibMinBackdropWidth => 'Ancho mínimo de descarga do fondo';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Caixa';

  @override
  String get adminImageTypeBoxRear => 'Caixa (traseira)';

  @override
  String get adminImageTypeDisc => 'Disco';

  @override
  String get adminImageTypeMenu => 'Menú';

  @override
  String get adminActivityMediaDetails => 'Detalles multimedia';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'p. ex., 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Idioma orixinal';

  @override
  String get adminMetadataFieldDateAdded => 'Data de adición';

  @override
  String get adminMetadataFieldArtists => 'Artistas';

  @override
  String get adminMetadataFieldAlbumArtists => 'Artistas do álbum';

  @override
  String get adminMetadataFieldAlbum => 'Álbum';

  @override
  String get adminMetadataFieldSeriesName => 'Nome da serie';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Número de episodio';

  @override
  String get adminMetadataFieldSeasonNumber => 'Número de tempada';

  @override
  String get adminMetadataFieldTrackNumber => 'Número de pista';

  @override
  String get adminMetadataFieldDiscNumber => 'Número de disco';

  @override
  String get adminMetadataFieldAirTime => 'Hora de emisión';

  @override
  String get adminMetadataFieldRuntime => 'Duración en minutos';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Lugar de nacemento';

  @override
  String get adminMetadataFieldBirthDate => 'Data de nacemento';

  @override
  String get adminMetadataFieldBirthYear => 'Ano de nacemento';

  @override
  String get adminMetadataFieldDeathDate => 'Data de falecemento';

  @override
  String get adminMetadataFieldAspectRatio => 'Relación de aspecto orixinal';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Emítese antes da tempada';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Emítese despois da tempada';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Emítese antes do episodio';

  @override
  String get adminMetadataNamesHelp => 'Separa varios nomes con punto e coma.';

  @override
  String get adminMetadataSectionRatings => 'Valoracións';

  @override
  String get adminMetadataItemLocked =>
      'Os metadatos deste elemento están bloqueados. Desbloquéaos antes de identificalo.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Introduce un nome ou un ID externo.';

  @override
  String get adminLibMetadataReaders => 'Lectores de metadatos';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Provedores de elementos similares: $type';
  }

  @override
  String get adminLibMediaSegmentProviders =>
      'Provedores de segmentos multimedia';

  @override
  String get adminLibEnableLibrary => 'Activar a biblioteca';

  @override
  String get adminLibEnableLibraryHelp =>
      'Ao desactivar a biblioteca, ocúltase en todas as vistas de usuario.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Gardar letras nos cartafoles multimedia';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Usar delimitador de etiquetas personalizado';

  @override
  String get adminLibCustomTagDelimiters =>
      'Delimitador de etiquetas personalizado';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Caracteres que se tratarán como delimitadores para separar etiquetas.';

  @override
  String get adminLibDelimiterWhitelist => 'Lista branca de delimitadores';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elementos que se excluirán da división de etiquetas, un por liña.';

  @override
  String get adminLibDownloadLanguages => 'Idiomas de descarga';

  @override
  String get adminLibraryFolderRequired =>
      'Engade polo menos un cartafol a esta biblioteca.';

  @override
  String get adminRenameLibraryWarning =>
      'Ao cambiar o nome dunha biblioteca pérdense todos os seus metadatos. Continúa con precaución.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Queres quitar a biblioteca «$name»? Os ficheiros do disco non se eliminan.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Estas localizacións multimedia quitaranse da biblioteca:';

  @override
  String get adminRefreshMode => 'Modo de actualización';

  @override
  String get adminRefreshModeScan => 'Escanear ficheiros novos e actualizados';

  @override
  String get adminRefreshModeMissing => 'Buscar metadatos que faltan';

  @override
  String get adminReplaceTrickplayImages =>
      'Substituír as imaxes trickplay existentes';

  @override
  String get adminRefreshDialogHelp =>
      'Os metadatos actualízanse segundo os axustes e os servizos de internet activados no panel.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown de $total';
  }

  @override
  String get adminLiveTvTabSources => 'Sintonizadores e guía';

  @override
  String get adminLiveTvTabRecordings => 'Gravacións';

  @override
  String get adminLiveTvAddTuner => 'Engadir dispositivo sintonizador';

  @override
  String get adminLiveTvEditTuner => 'Editar dispositivo sintonizador';

  @override
  String get adminLiveTvTunerType => 'Tipo de sintonizador';

  @override
  String get adminLiveTvDetectDevices => 'Detectar os meus dispositivos';

  @override
  String get adminLiveTvNoNewDevices => 'Non se atoparon dispositivos novos';

  @override
  String get adminLiveTvDrmNote => 'As canles con DRM non se importarán.';

  @override
  String get adminLiveTvTunerSaved => 'Sintonizador gardado';

  @override
  String get adminLiveTvDeleteTuner => 'Eliminar dispositivo sintonizador';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Seguro que queres eliminar este dispositivo sintonizador?';

  @override
  String get adminLiveTvDeleteProvider => 'Eliminar provedor de guía';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Seguro que queres eliminar este provedor de guía?';

  @override
  String get adminLiveTvProviderSaved => 'Provedor de guía gardado';

  @override
  String get adminLiveTvAddProvider => 'Engadir provedor';

  @override
  String get adminLiveTvRefreshGuide => 'Actualizar datos da guía';

  @override
  String get adminLiveTvMapChannels => 'Asociar canles';

  @override
  String get adminLiveTvNoTunerChannels =>
      'Non se atoparon canles do sintonizador';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Unha ruta ou un URL a un ficheiro XMLTV. O servidor le o ficheiro e comproba se hai actualizacións. Ti es responsable de crear e actualizar o ficheiro.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Crea unha conta en $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Iniciar sesión';

  @override
  String get adminLiveTvSdLineup => 'Lista de canles';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Selecciona unha lista de canles. Se non aparece ningunha, comproba o teu nome de usuario, o contrasinal e o código postal.';

  @override
  String get adminLiveTvGuideDays =>
      'Número de días de datos da guía para descargar';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Máis días permítenche programar con máis antelación e ver máis emisións, pero a descarga tarda máis. Automático elixe un valor segundo o número de canles.';

  @override
  String get adminLiveTvRecordingPath => 'Ruta de gravación predeterminada';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Onde se gardan as gravacións. Se está baleiro, úsase o cartafol de datos do programa do servidor.';

  @override
  String get adminLiveTvStartWhenPossible => 'Comezar cando sexa posible';

  @override
  String get adminLiveTvStopWhenPossible => 'Deter cando sexa posible';

  @override
  String get adminLiveTvMinutesBefore => 'minutos antes';

  @override
  String get adminLiveTvMinutesAfter => 'minutos despois';

  @override
  String get adminLiveTvSectionGuide => 'Datos da guía';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Axustes de gravación predeterminados';

  @override
  String get adminLiveTvSectionMetadata => 'Metadatos da gravación';

  @override
  String adminUserLastActivity(String time) {
    return 'Última actividade $time';
  }

  @override
  String get adminCurrentPassword => 'Contrasinal actual';

  @override
  String get adminChannelAccess => 'Acceso ás canles';

  @override
  String get adminDeviceAccess => 'Acceso aos dispositivos';

  @override
  String get adminDeleteFromAllLibraries => 'Todas as bibliotecas';

  @override
  String get adminUserDisabledBanner =>
      'Este usuario está desactivado. Desactiva a opción «Desactivado» en Permisos para que poida volver iniciar sesión.';

  @override
  String get adminNewPasswordEmpty =>
      'O novo contrasinal non pode estar baleiro';

  @override
  String get adminScheduleStartBeforeEnd =>
      'A hora de inicio debe ser anterior á hora de fin';

  @override
  String get adminDashboardAlerts => 'Alertas';

  @override
  String get adminSessionGoHome => 'Ir á pantalla de inicio';

  @override
  String get adminPlayMethodRemux => 'Remultiplexación';

  @override
  String get adminPlayMethodDirectStream => 'Transmisión directa';

  @override
  String get adminPlayMethodDirectPlay => 'Reprodución directa';

  @override
  String get adminLogLevelTrace => 'Traza';

  @override
  String get adminLogLevelDebug => 'Depuración';

  @override
  String get adminLogLevelInformation => 'Información';

  @override
  String get adminLogLevelWarning => 'Aviso';

  @override
  String get adminLogLevelError => 'Erro';

  @override
  String get adminLogLevelCritical => 'Crítico';

  @override
  String get adminLogLevelNone => 'Ningún';

  @override
  String get adminActivityAllUsers => 'Todos os usuarios';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Executouse por última vez $time e tardou $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Fallou';

  @override
  String get adminTaskResultCancelled => 'Cancelado';

  @override
  String get adminTaskResultAborted => 'Interrompido polo apagado do servidor';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Eliminar activador de tarefa';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Seguro que queres eliminar este activador de tarefa?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Cada $minutes minutos';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Cada $hours horas';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minutos';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours horas';
  }

  @override
  String get adminTimeLimitHours => 'Límite de tempo (horas)';

  @override
  String get adminTranscodingDecodingFor =>
      'Activar a descodificación por hardware para';

  @override
  String get adminTranscodingThreadCountHelp =>
      'O número máximo de fíos que pode usar unha transcodificación. Menos fíos reducen o uso da CPU, pero poden ser demasiado lentos para unha reprodución fluída.';

  @override
  String get adminTranscodingThreadMax => 'Máximo';

  @override
  String get adminTranscodingFfmpegPath => 'Ruta de FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'O FFmpeg que executa o servidor. Configúrase no servidor, non aquí.';

  @override
  String get adminTranscodingAudioSeek =>
      'Estratexia de desprazamento do audio';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Como xestiona o servidor o audio cando te desprazas por unha transmisión HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Recortar o audio copiado';

  @override
  String get adminTranscodingTranscodeAudio => 'Transcodificar audio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Mínimo para retomar audiolibro (minutos)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Os audiolibros detidos antes deste tempo contan como non reproducidos.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Minutos restantes para retomar audiolibro';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Os audiolibros detidos con menos destes minutos restantes contan como reproducidos.';

  @override
  String get adminBrandingSplashSection => 'Pantalla inicial';

  @override
  String get adminBrandingSectionWebClient => 'Cliente web';

  @override
  String get adminBrandingSplashSizeHint =>
      'As imaxes personalizadas deben ter unha relación de aspecto 16x9 e un tamaño mínimo de 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Axustes do enderezo do servidor';

  @override
  String get adminNetworkingSectionHttps => 'Axustes de HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Axustes de acceso remoto';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protocolos IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Descubrimento de rede';

  @override
  String get adminNetworkingSectionFirewall => 'Axustes da devasa e do proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Número de porto HTTP local';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'O número de porto TCP para o servidor HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Escoitar no porto HTTPS. Tamén cómpre configurar un certificado válido para que isto teña efecto.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Número de porto HTTPS local';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'O número de porto TCP para o servidor HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Engade un subdirectorio ao URL do servidor, por exemplo https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Vincular ao enderezo de rede local';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Substitúe o enderezo IP local do servidor HTTP. Déixao baleiro para vincular a todos os enderezos. Un cambio precisa reiniciar.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Enderezos IP ou entradas IP/máscara de rede das redes consideradas locais para os límites de ancho de banda e de acceso remoto. Déixao baleiro para considerar locais todos os enderezos RFC1918.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Enderezos IP ou nomes de host dos servidores proxy diante deste servidor. Son necesarios para ler as cabeceiras X-Forwarded-For. Un cambio precisa reiniciar.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Ruta do certificado SSL personalizado';

  @override
  String get adminNetworkingCertPathHelp =>
      'Ruta a un ficheiro PKCS #12 cun certificado e unha chave privada, para TLS nun dominio personalizado.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Introduce o contrasinal se o teu certificado o precisa.';

  @override
  String get adminNetworkingAllowRemote =>
      'Permitir conexións remotas a este servidor';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Cando está desactivado, bloquéanse todas as conexións remotas.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Enderezos IP ou entradas IP/máscara de rede de redes remotas. Déixao baleiro para permitir todos os enderezos remotos.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Modo de filtro de enderezos IP remotos';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'O porto público asignado ao porto HTTP local.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'O porto público asignado ao porto HTTPS local.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Activar o descubrimento automático';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Permite que as aplicacións atopen este servidor no porto UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Usar o mesmo URI publicado do servidor para o acceso interno e externo';

  @override
  String get adminNetworkingPublishedUri => 'URI publicado do servidor';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Substitúe o URI que ofrece o servidor segundo a interface ou o enderezo IP do cliente.';

  @override
  String get adminNetworkingInternalUri => 'URI interno';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI publicado do servidor para acceso interno.';

  @override
  String get adminNetworkingExternalUri => 'URI externo';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI publicado do servidor para acceso externo.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Outros URI publicados';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI para unha subrede ou interface, escritos como subrede=URI.';

  @override
  String get adminBackupsHelp =>
      'Crea e restaura instantáneas do teu servidor. Poden incluír a base de datos, os metadatos, os subtítulos e as imaxes trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Segundo o tamaño da túa biblioteca, a copia de seguridade pode tardar un pouco.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Hai tarefas programadas en execución';

  @override
  String get adminBackupTasksWarning =>
      'Detén estas tarefas ou agarda a que rematen antes de crear unha copia de seguridade.';

  @override
  String get adminBackupArchiveNotFound =>
      'O servidor non puido atopar este arquivo de copia de seguridade.';

  @override
  String get adminRestoreInProgress => 'Restauración en curso';

  @override
  String get adminRestoreWaitingForServer =>
      'Agardando a que o servidor volva estar dispoñible.';

  @override
  String get adminRestoreSucceeded => 'Restauración completada';

  @override
  String get adminLogWatch => 'Ver';

  @override
  String get adminLogStopWatching => 'Deixar de ver';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Confirmar a instalación do complemento';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instalar un complemento de terceiros implica riscos. Pode conter código inestable ou malicioso e cambiar en calquera momento. Instala só complementos de autores nos que confíes e ten en conta o que poden facer, como consultar servizos externos, ralentizar as exploracións da biblioteca ou engadir tarefas en segundo plano.';

  @override
  String get adminGroupOverview => 'Visión xeral';

  @override
  String get adminGroupLibrary => 'Biblioteca';

  @override
  String get adminGroupPlayback => 'Reprodución';

  @override
  String get adminGroupPeople => 'Persoas';

  @override
  String get adminGroupSystem => 'Sistema';

  @override
  String get adminAreasLabel => 'Áreas de administración';

  @override
  String get adminPagesLabel => 'Páxinas';

  @override
  String get adminPageDescDashboard =>
      'Estado do servidor, sesións e actividade recente';

  @override
  String get adminPageDescAnalytics =>
      'Tamaño das bibliotecas, códecs e formatos';

  @override
  String get adminPageDescActivity => 'Todo o que pasou no servidor';

  @override
  String get adminPageDescTasks =>
      'Exploracións, limpezas e os seus activadores';

  @override
  String get adminPageDescLibraries =>
      'Cartafoles, exploradores e provedores de metadatos';

  @override
  String get adminPageDescDisplay =>
      'Como se mostran as bibliotecas aos usuarios';

  @override
  String get adminPageDescMetadata => 'Idioma, país e imaxes predeterminados';

  @override
  String get adminPageDescNfo => 'Lectura e gardado de NFO de Kodi';

  @override
  String get adminPageDescLiveTv =>
      'Sintonizadores, datos da guía e gravacións';

  @override
  String get adminPageDescTranscoding =>
      'Aceleración por hardware, codificadores, mapeado de tons';

  @override
  String get adminPageDescResume =>
      'Cando os elementos contan como iniciados ou reproducidos';

  @override
  String get adminPageDescStreaming => 'Límite de taxa de bits remota';

  @override
  String get adminPageDescTrickplay =>
      'Miniaturas de vista previa ao desprazar';

  @override
  String get adminPageDescUsers => 'Contas, acceso e control parental';

  @override
  String get adminPageDescDevices =>
      'Dispositivos con sesión iniciada e os seus nomes';

  @override
  String get adminPageDescApiKeys => 'Chaves para aplicacións e scripts';

  @override
  String get adminPageDescSettings =>
      'Nome do servidor, idioma, rutas, rendemento';

  @override
  String get adminPageDescBranding =>
      'Mensaxe de inicio de sesión, CSS personalizado, pantalla inicial';

  @override
  String get adminPageDescNetworking => 'Portos, HTTPS, LAN e acceso remoto';

  @override
  String get adminPageDescPlugins => 'Complementos instalados e catálogo';

  @override
  String get adminPageDescRepositories => 'De onde proceden os complementos';

  @override
  String get adminPageDescBackups =>
      'Crear e restaurar copias de seguridade do servidor';

  @override
  String get adminPageDescLogs => 'Ficheiros de rexistro do servidor';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Buscar en $count axustes';
  }

  @override
  String get adminSearchNoResults => 'Ningún axuste coincide';

  @override
  String get adminSearchClear => 'Limpar busca';

  @override
  String get adminUnsavedChanges => 'Cambios sen gardar';

  @override
  String get adminDiscard => 'Descartar';

  @override
  String get adminLeaveTitle => 'Descartar os cambios sen gardar?';

  @override
  String get adminLeaveMessage =>
      'Os cambios desta páxina aínda non se gardaron.';

  @override
  String get adminKeepEditing => 'Seguir editando';

  @override
  String get adminDashboardLoadFailed => 'Produciuse un erro ao cargar o panel';

  @override
  String get adminMediaOverview => 'Visión xeral dos medios';

  @override
  String get adminMediaTotalsError =>
      'Non se puideron cargar os totais de medios do servidor.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Unha lectura rápida sobre canto contido hai neste servidor.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Actualizacións de complementos dispoñibles: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Complementos que requiren reinicio: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tarefas programadas fallidas: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribución de medios';

  @override
  String get analyticsVideoCodecs => 'Códecs de vídeo';

  @override
  String get analyticsAudioCodecs => 'Codecs de audio';

  @override
  String get analyticsContainers => 'Contenedores';

  @override
  String get analyticsTopGenres => 'Xéneros principais';

  @override
  String get analyticsReleaseYears => 'Anos de lanzamento';

  @override
  String get analyticsContentRatings => 'Valoracións do contido';

  @override
  String get analyticsRuntimeBuckets => 'Cubos de tempo de execución';

  @override
  String get analyticsFileFormats => 'Formatos de ficheiros';

  @override
  String get analyticsNoData => 'Non hai datos dispoñibles.';

  @override
  String get adminServerInfo => 'Información do servidor';

  @override
  String get adminRestartPending => 'Reiniciar pendente';

  @override
  String get adminServerPaths => 'Rutas do servidor';

  @override
  String get adminServerActions => 'Accións do servidor';

  @override
  String get adminRestartServer => 'Reinicie o servidor';

  @override
  String get adminShutdownServer => 'Apagar o servidor';

  @override
  String get adminLibraryScanStarted => 'Comezou a exploración da biblioteca';

  @override
  String errorGeneric(String error) {
    return 'Erro: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Reinicio do servidor en curso';

  @override
  String get adminServerRebootMessage =>
      'Reinicio do servidor en curso, reinicie Moonfin';

  @override
  String get adminActiveSessions => 'Sesións activas';

  @override
  String get adminSessionsLoadFailed =>
      'Produciuse un erro ao cargar as sesións';

  @override
  String get adminNoActiveSessions => 'Non hai sesións activas';

  @override
  String get adminRecentActivity => 'Actividade recente';

  @override
  String get adminNoRecentActivity => 'Non hai actividade recente';

  @override
  String adminCommandFailed(String error) {
    return 'Fallou o comando: $error';
  }

  @override
  String get adminSendMessage => 'Enviar mensaxe';

  @override
  String get adminMessageTextHint => 'Texto da mensaxe';

  @override
  String get adminSetVolume => 'Establecer volume';

  @override
  String get sessionPrev => 'Ant.';

  @override
  String get sessionRewind => 'Rebobinar';

  @override
  String get sessionForward => 'Avanzar';

  @override
  String get sessionNext => 'Seguinte';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Agora xogando';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Accións';

  @override
  String get videoCodec => 'Códec de vídeo';

  @override
  String get audioCodec => 'Codec de audio';

  @override
  String get hwAccel => 'Acel. HW';

  @override
  String get completion => 'Finalización';

  @override
  String get adminClearDates => 'Datas claras';

  @override
  String get adminActivitySeverityAll => 'Todas as gravidades';

  @override
  String get adminActivityDateRange => 'Intervalo de datas';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o rexistro de actividade: $error';
  }

  @override
  String get adminNoActivityEntries => 'Non hai entradas de actividade';

  @override
  String get adminEditDeviceName => 'Editar o nome do dispositivo';

  @override
  String get adminCustomName => 'Nome personalizado';

  @override
  String get adminDeviceNameUpdated => 'Actualizouse o nome do dispositivo';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar o dispositivo: $error';
  }

  @override
  String get adminDeleteDevice => 'Eliminar dispositivo';

  @override
  String get adminDeviceDeleted => 'Eliminouse o dispositivo';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar o dispositivo: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Eliminar o dispositivo \"$name\"? O usuario terá que iniciar sesión de novo neste dispositivo.';
  }

  @override
  String get adminDeleteAllDevices => 'Eliminar todos os dispositivos';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Eliminar $count dispositivos? Os usuarios afectados terán que iniciar sesión de novo. O teu dispositivo actual non se verá afectado.';
  }

  @override
  String get adminDevicesDeletedAll => 'Elimináronse os dispositivos';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Elimináronse algúns dispositivos; $count non se puideron eliminar.';
  }

  @override
  String get adminDevicesLoadFailed =>
      'Produciuse un erro ao cargar os dispositivos';

  @override
  String get adminSearchDevices => 'Busca dispositivos';

  @override
  String get adminThisDevice => 'Este dispositivo';

  @override
  String get adminEditName => 'Editar o nome';

  @override
  String get adminLibrariesLoadFailed =>
      'Produciuse un erro ao cargar as bibliotecas';

  @override
  String get adminNoLibraries => 'Non hai bibliotecas configuradas';

  @override
  String get adminScanAllLibraries => 'Escanear todas as bibliotecas';

  @override
  String get adminAddLibrary => 'Engadir biblioteca';

  @override
  String adminScanFailed(String error) {
    return 'Produciuse un erro ao iniciar a exploración: $error';
  }

  @override
  String get adminRenameLibrary => 'Cambiar o nome da biblioteca';

  @override
  String get adminNewName => 'Novo nome';

  @override
  String adminLibraryRenamed(String name) {
    return 'Renomeouse a biblioteca como \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Produciuse un erro ao renomear: $error';
  }

  @override
  String get adminDeleteLibrary => 'Eliminar biblioteca';

  @override
  String adminLibraryDeleted(String name) {
    return 'Eliminouse a biblioteca \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a biblioteca: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Produciuse un erro ao engadir o camiño: $error';
  }

  @override
  String get adminRemovePath => 'Eliminar o camiño';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Quitar \"$path\" desta biblioteca?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Produciuse un erro ao quitar o camiño: $error';
  }

  @override
  String get adminLibraryLoadFailed =>
      'Produciuse un erro ao cargar a biblioteca';

  @override
  String get adminNoMediaPaths => 'Non se configuraron rutas multimedia';

  @override
  String get adminAddPath => 'Engadir camiño';

  @override
  String get adminBrowseFilesystem =>
      'Explorar o sistema de ficheiros do servidor:';

  @override
  String get adminPreferredMetadataLanguage => 'Idioma de metadatos preferido';

  @override
  String get adminMetadataLanguageHint => 'p.ex. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Código de país de metadatos';

  @override
  String get adminMetadataCountryHint => 'p.ex. EU, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Camiños';

  @override
  String get adminLibraryTabOptions => 'Opcións';

  @override
  String get adminLibraryTabDownloaders => 'Descargadores';

  @override
  String get adminLibMetadataSavers => 'Gardadores de metadatos';

  @override
  String get adminLibSubtitleDownloaders => 'Descargadores de subtítulos';

  @override
  String get adminLibLyricDownloaders => 'Descargadores de letras';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Descargadores de metadatos: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Obtedores de imaxes: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Este servidor non ofrece ningún descargador para este tipo de biblioteca.';

  @override
  String get adminLibrarySectionGeneral => 'Xeral';

  @override
  String get adminLibrarySectionMetadata => 'Metadatos';

  @override
  String get adminLibrarySectionEmbedded => 'Información incrustada';

  @override
  String get adminLibrarySectionSubtitles => 'Subtítulos';

  @override
  String get adminLibrarySectionImages => 'Imaxes';

  @override
  String get adminLibrarySectionSeries => 'Series';

  @override
  String get adminLibrarySectionMusic => 'Música';

  @override
  String get adminLibrarySectionMovies => 'Películas';

  @override
  String get adminLibRealtimeMonitor => 'Activar a supervisión en tempo real';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detecta os cambios nos ficheiros e procésaos automaticamente.';

  @override
  String get adminLibEnablePhotos => 'Mostrar as fotos';

  @override
  String get adminLibSaveLocalMetadata =>
      'Gardar as ilustracións nos cartafoles multimedia';

  @override
  String get adminLibRefreshInterval =>
      'Actualización automática dos metadatos';

  @override
  String get adminLibRefreshNever => 'Nunca';

  @override
  String get adminLibDefault => 'Predeterminado';

  @override
  String get adminLibDisplayTitle => 'Visualización';

  @override
  String get adminLibDisplaySection => 'Visualización da biblioteca';

  @override
  String get adminLibFolderView =>
      'Mostrar unha vista de cartafoles para ver os cartafoles multimedia simples';

  @override
  String get adminLibSpecialsInSeasons =>
      'Mostrar os especiais dentro das tempadas nas que se emitiron';

  @override
  String get adminLibGroupMovies => 'Agrupar as películas en coleccións';

  @override
  String get adminLibGroupShows => 'Agrupar as series en coleccións';

  @override
  String get adminLibExternalSuggestions =>
      'Mostrar contido externo nas suxestións';

  @override
  String get adminLibDateAddedSection => 'Comportamento da data de engadido';

  @override
  String get adminLibDateAddedLabel => 'Usar a data de engadido de';

  @override
  String get adminLibDateAddedImport => 'Data de exploración na biblioteca';

  @override
  String get adminLibDateAddedFile => 'Data de creación do ficheiro';

  @override
  String get adminLibMetadataTitle => 'Metadatos e imaxes';

  @override
  String get adminLibMetadataLangSection => 'Idioma de metadatos preferido';

  @override
  String get adminLibChaptersSection => 'Capítulos';

  @override
  String get adminLibDummyChapterDuration =>
      'Duración dos capítulos simulados (segundos)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Duración dos capítulos xerados para o contido que non ten ningún. Establece 0 para desactivalo.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolución das imaxes dos capítulos';

  @override
  String get adminLibNfoTitle => 'Configuración NFO';

  @override
  String get adminLibNfoHelp =>
      'Os metadatos NFO son compatibles con Kodi e clientes similares. A configuración aplícase a todas as bibliotecas que gardan metadatos NFO.';

  @override
  String get adminLibKodiUser =>
      'Usuario do que se gardarán os datos de visualización nos ficheiros NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Gardar os camiños das imaxes nos ficheiros NFO';

  @override
  String get adminLibPathSubstitution =>
      'Activar a substitución de camiños para os camiños de imaxe dos NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copiar as imaxes de extrafanart nun cartafol extrathumbs';

  @override
  String get adminLibNone => 'Ningún';

  @override
  String adminLibRefreshDays(int days) {
    return '$days días';
  }

  @override
  String get adminLibEmbeddedTitles => 'Usar os títulos incrustados';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Usar os títulos incrustados para os extras';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Usar a información de episodio incrustada';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Permitir os subtítulos incrustados';

  @override
  String get adminLibEmbeddedAllowAll => 'Permitir todo';

  @override
  String get adminLibEmbeddedAllowText => 'Só texto';

  @override
  String get adminLibEmbeddedAllowImage => 'Só imaxe';

  @override
  String get adminLibEmbeddedAllowNone => 'Ningún';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Omitir a descarga se hai subtítulos incrustados';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Omitir a descarga se a pista de audio coincide co idioma de descarga';

  @override
  String get adminLibRequirePerfectMatch =>
      'Esixir unha coincidencia perfecta dos subtítulos';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Gardar os subtítulos nos cartafoles multimedia';

  @override
  String get adminLibChapterImageExtraction =>
      'Extraer as imaxes dos capítulos';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extraer as imaxes dos capítulos durante a exploración da biblioteca';

  @override
  String get adminLibTrickplayExtraction =>
      'Activar a extracción de imaxes de Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extraer as imaxes de Trickplay durante a exploración da biblioteca';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Gardar as imaxes de Trickplay nos cartafoles multimedia';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Combinar automaticamente as series repartidas en varios cartafoles';

  @override
  String get adminLibSeasonZeroName => 'Nome que se mostra para a tempada cero';

  @override
  String get adminLibLufsScan =>
      'Activar a análise LUFS para a normalización do audio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferir a etiqueta de artistas non estándar';

  @override
  String get adminLibAutoAddToCollection =>
      'Engadir automaticamente as películas ás coleccións';

  @override
  String get adminLibraryNameRequired => 'O nome da biblioteca é necesario';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Produciuse un erro ao crear a biblioteca: $error';
  }

  @override
  String get adminLibraryName => 'Nome da biblioteca';

  @override
  String get adminSelectedPaths => 'Camiños seleccionados:';

  @override
  String get adminCreateLibrary => 'Crear biblioteca';

  @override
  String get paths => 'Camiños:';

  @override
  String get adminDisableUser => 'Desactivar Usuario';

  @override
  String get adminEnableUser => 'Activar Usuario';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Desactivar a $name? Non poderá iniciar sesión.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Activar a $name? Poderá iniciar sesión de novo.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Desactivouse o usuario \"$name\"';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Activouse o usuario \"$name\"';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar a política do usuario: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Produciuse un erro ao cargar os usuarios';

  @override
  String get adminSearchUsers => 'Busca usuarios';

  @override
  String get adminEditUser => 'Editar Usuario';

  @override
  String get adminAddUser => 'Engadir usuario';

  @override
  String adminUserCreateFailed(String error) {
    return 'Produciuse un erro ao crear o usuario: $error';
  }

  @override
  String get adminCreateUser => 'Crear usuario';

  @override
  String get adminPasswordOptional => 'Contrasinal (opcional)';

  @override
  String get adminUsernameRequired =>
      'O nome de usuario non pode estar baleiro';

  @override
  String adminSaveFailed(String error) {
    return 'Produciuse un erro ao gardar: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Os contrasinais non coinciden';

  @override
  String adminFailed(String error) {
    return 'Fallou: $error';
  }

  @override
  String get adminUserLoadFailed => 'Produciuse un erro ao cargar o usuario';

  @override
  String get adminDeleteUser => 'Eliminar usuario';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Os administradores teñen acceso completo ao servidor. Concede con precaución.';

  @override
  String get administrator => 'Administrador';

  @override
  String get adminHiddenUser => 'Usuario oculto';

  @override
  String get adminAllowMediaPlayback => 'Permitir a reprodución multimedia';

  @override
  String get adminAllowAudioTranscoding =>
      'Permitir a transcodificación de audio';

  @override
  String get adminAllowVideoTranscoding =>
      'Permitir a transcodificación de vídeo';

  @override
  String get adminAllowRemuxing => 'Permitir a remuxaxe';

  @override
  String get adminForceRemoteTranscoding =>
      'Forzar a transcodificación da fonte remota';

  @override
  String get adminAllowContentDownloading => 'Permitir a descarga de contido';

  @override
  String get adminAllowPublicSharing => 'Permitir compartir en público';

  @override
  String get adminAllowRemoteControl =>
      'Permitir o control remoto doutros usuarios';

  @override
  String get adminAllowSharedDeviceControl =>
      'Permitir o control de dispositivos compartidos';

  @override
  String get adminAllowRemoteAccess => 'Permitir o acceso remoto';

  @override
  String get adminLeaveEmptyNoLimit => 'Deixe baleiro sen límite';

  @override
  String get adminMaxActiveSessions => 'Máximo de sesións activas';

  @override
  String get adminAllowLiveTvAccess => 'Permitir o acceso á TV en directo';

  @override
  String get adminAllowLiveTvManagement =>
      'Permitir a xestión de TV en directo';

  @override
  String get adminAllowCollectionManagement =>
      'Permitir a xestión da recadación';

  @override
  String get adminAllowSubtitleManagement => 'Permitir a xestión de subtítulos';

  @override
  String get adminAllowLyricManagement => 'Permitir a xestión da letra';

  @override
  String get adminEnableAllLibraryAccess =>
      'Activa o acceso a todas as bibliotecas';

  @override
  String get adminChangePassword => 'Cambiar contrasinal';

  @override
  String get adminNewPassword => 'Contrasinal novo';

  @override
  String get adminConfirmPassword => 'Confirme o contrasinal';

  @override
  String get adminSetPassword => 'Establecer contrasinal';

  @override
  String get adminResetPassword => 'Restablecer o contrasinal';

  @override
  String get adminPasswordReset => 'Restablecer o contrasinal';

  @override
  String get adminPasswordUpdated => 'Contrasinal actualizado';

  @override
  String get adminUserSettings => 'Configuración de usuario';

  @override
  String get adminLibraryAccess => 'Acceso á biblioteca';

  @override
  String get adminEnableAllDevices => 'Activa o acceso a todos os dispositivos';

  @override
  String get adminEnableAllChannels => 'Activa o acceso a todas as canles';

  @override
  String get adminParentalControl => 'Control parental';

  @override
  String get adminMaxParentalRating =>
      'Clasificación parental máxima permitida';

  @override
  String get adminMaxParentalRatingHint =>
      'O contido cunha clasificación superior ocultarase a este usuario.';

  @override
  String get adminParentalRatingNone => 'Ningunha';

  @override
  String get adminBlockUnratedItems =>
      'Bloquear os elementos sen clasificación ou con clasificación non recoñecida';

  @override
  String get adminUnratedBook => 'Libros';

  @override
  String get adminUnratedChannelContent => 'Canles';

  @override
  String get adminUnratedLiveTvChannel => 'TV en directo';

  @override
  String get adminUnratedMovie => 'Películas';

  @override
  String get adminUnratedMusic => 'Música';

  @override
  String get adminUnratedTrailer => 'Tráilers';

  @override
  String get adminUnratedSeries => 'Series';

  @override
  String get adminAccessSchedules => 'Horarios de acceso';

  @override
  String get adminAccessSchedulesHint =>
      'Permite o acceso só durante os horarios programados a continuación. Se non se define ningún horario, o acceso permítese todo o día.';

  @override
  String get adminAddSchedule => 'Engadir un horario';

  @override
  String get adminScheduleDay => 'Día';

  @override
  String get adminScheduleStart => 'Inicio';

  @override
  String get adminScheduleEnd => 'Fin';

  @override
  String get adminDayEveryday => 'Todos os días';

  @override
  String get adminDayWeekday => 'Día laborable';

  @override
  String get adminDayWeekend => 'Fin de semana';

  @override
  String get adminDaySunday => 'Domingo';

  @override
  String get adminDayMonday => 'Luns';

  @override
  String get adminDayTuesday => 'Martes';

  @override
  String get adminDayWednesday => 'Mércores';

  @override
  String get adminDayThursday => 'Xoves';

  @override
  String get adminDayFriday => 'Venres';

  @override
  String get adminDaySaturday => 'Sábado';

  @override
  String get adminAllowedTags => 'Etiquetas permitidas';

  @override
  String get adminAllowedTagsHint =>
      'Só se mostra o contido con estas etiquetas. Déixao baleiro para permitir todo.';

  @override
  String get adminBlockedTags => 'Etiquetas bloqueadas';

  @override
  String get adminBlockedTagsHint =>
      'O contido con estas etiquetas ocúltase a este usuario.';

  @override
  String get adminAddTag => 'Engadir unha etiqueta';

  @override
  String get adminAuthProvider => 'Provedor de autenticación';

  @override
  String get adminPasswordResetProvider =>
      'Provedor de restablecemento do contrasinal';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Máximo de intentos de inicio de sesión fallidos antes do bloqueo';

  @override
  String get adminLoginAttemptsHint =>
      'Establece 0 para o valor predeterminado, ou -1 para desactivar o bloqueo.';

  @override
  String get adminSyncPlayAccess => 'Acceso a SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Permitir crear grupos e unirse a eles';

  @override
  String get adminSyncPlayJoin => 'Permitir unirse a grupos';

  @override
  String get adminSyncPlayNone => 'Sen acceso';

  @override
  String get adminContentDeletionFolders =>
      'Permitir a eliminación de contido de';

  @override
  String get adminResetPasswordWarning =>
      'Isto eliminará o contrasinal. O usuario poderá iniciar sesión sen contrasinal.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'O servidor devolveu HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Seguro que queres eliminar a $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Eliminouse o usuario \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar o usuario: $error';
  }

  @override
  String get adminCreateApiKey => 'Crear clave de API';

  @override
  String get adminAppName => 'Nome da aplicación';

  @override
  String get adminApiKeyCreated => 'Clave da API creada';

  @override
  String get adminApiKeyCreatedNoToken =>
      'A chave creouse correctamente. O servidor non devolveu o token. Comproba as claves da API do servidor.';

  @override
  String get adminKeyCopied => 'Copiouse a clave no portapapeis';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Produciuse un erro ao crear a clave: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Falta o token de chave na resposta do servidor';

  @override
  String get adminRevokeApiKey => 'Revogar a chave da API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Revogar a clave de $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Revogouse a chave da API';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Produciuse un erro ao revogar a clave: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'Produciuse un erro ao cargar as claves da API';

  @override
  String get adminApiKeysTitle => 'Claves API';

  @override
  String get adminCreateKey => 'Crear clave';

  @override
  String get adminNoApiKeys => 'Non se atoparon chaves API';

  @override
  String get adminUnknownApp => 'Aplicación descoñecida';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreada: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Crear unha copia de seguranza';

  @override
  String get adminBackupDatabase => 'Base de datos';

  @override
  String get adminBackupDatabaseAlways => 'Sempre incluída';

  @override
  String get adminBackupMetadata => 'Metadatos';

  @override
  String get adminBackupSubtitles => 'Subtítulos';

  @override
  String get adminBackupTrickplay => 'Imaxes de Trickplay';

  @override
  String get adminCreatingBackup => 'Creando copia de seguranza...';

  @override
  String get adminBackupCreated => 'Creouse a copia de seguranza correctamente';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Produciuse un erro ao crear a copia de seguranza: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Falta a ruta da copia de seguranza na resposta do servidor';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesto: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o manifesto: $error';
  }

  @override
  String get adminConfirmRestore => 'Confirmar a restauración';

  @override
  String get adminRestoringBackup => 'Restaurando a copia de seguranza...';

  @override
  String adminRestoreFailed(String error) {
    return 'Produciuse un erro ao restaurar a copia de seguranza: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Produciuse un erro ao cargar as copias de seguranza';

  @override
  String get adminCreateBackup => 'Crear copia de seguranza';

  @override
  String get adminNoBackups => 'Non se atoparon copias de seguranza';

  @override
  String get adminViewDetails => 'Ver detalles';

  @override
  String get restore => 'Restaurar';

  @override
  String get adminLogsLoadFailed =>
      'Produciuse un erro ao cargar os rexistros do servidor';

  @override
  String get adminNoLogFiles => 'Non se atoparon ficheiros de rexistro';

  @override
  String get adminLogCopied => 'Copiouse o rexistro no portapapeis';

  @override
  String get adminSaveLogFile => 'Gardar ficheiro de rexistro';

  @override
  String adminSavedTo(String path) {
    return 'Gardouse en $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Produciuse un erro ao gardar o ficheiro: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Produciuse un erro ao cargar $fileName';
  }

  @override
  String get adminSearchInLog => 'Busca no rexistro';

  @override
  String get adminNoMatchingLines => 'Non hai liñas coincidentes';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Produciuse un erro ao cargar as tarefas: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Non se atoparon tarefas programadas';

  @override
  String get adminNoTasksMatchFilter =>
      'Ningunha tarefa coincide co filtro actual';

  @override
  String adminTaskStartFailed(String error) {
    return 'Produciuse un erro ao iniciar a tarefa: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Produciuse un erro ao deter a tarefa: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Produciuse un erro ao cargar a tarefa: $error';
  }

  @override
  String get adminRunNow => 'Corre agora';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Produciuse un erro ao quitar o disparador: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Produciuse un erro ao engadir o disparador: $error';
  }

  @override
  String get adminLastExecution => 'Última Execución';

  @override
  String get adminTriggers => 'Disparadores';

  @override
  String get adminAddTrigger => 'Engadir disparador';

  @override
  String get adminNoTriggers => 'Non hai activadores configurados';

  @override
  String get adminTriggerType => 'Tipo de disparador';

  @override
  String get adminNoLimit => 'Sen límite';

  @override
  String adminHours(String hours) {
    return '$hours hora(s)';
  }

  @override
  String get adminDayOfWeek => 'Día da semana';

  @override
  String get adminSearchPlugins => 'Busca complementos...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Produciuse un erro ao activar ou desactivar o complemento: $error';
  }

  @override
  String get adminUninstallPlugin => 'Desinstalar o complemento';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Seguro que queres desinstalar \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Produciuse un erro ao desinstalar o complemento: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Produciuse un erro ao instalar o paquete: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Produciuse un erro ao instalar a actualización: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os complementos: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Ningún complemento coincide coa túa busca';

  @override
  String get adminNoPluginsInstalled => 'Non hai complementos instalados';

  @override
  String adminInstallUpdate(String version) {
    return 'Instalar a actualización (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o catálogo: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Ningún paquete coincide coa túa busca';

  @override
  String get adminNoPackagesAvailable => 'Non hai paquetes dispoñibles';

  @override
  String get adminExperimentalIntegration => 'Integración experimental';

  @override
  String get adminExperimentalWarning =>
      'A integración da configuración do complemento aínda é experimental. É posible que algunhas páxinas de configuración non se mostren correctamente.';

  @override
  String get continueAction => 'Continuar';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" quitarase despois de reiniciar o servidor';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Produciuse un erro ao desinstalar: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Actualizando \"$name\" á v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Produciuse un erro ao cargar o complemento: $error';
  }

  @override
  String get adminPluginNotFound => 'Non se atopou o complemento';

  @override
  String adminPluginVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get adminEnablePlugin => 'Activar o complemento';

  @override
  String get adminPluginSettingsPage =>
      'Páxina de configuración do complemento';

  @override
  String get adminRevisionHistory => 'Historial de revisións';

  @override
  String get adminNoChangelog => 'Non hai rexistro de cambios dispoñible.';

  @override
  String get adminRemoveRepository => 'Eliminar repositorio';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Seguro que queres quitar \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Produciuse un erro ao gardar os repositorios: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os repositorios: $error';
  }

  @override
  String get adminRepositoryNameHint => 'p.ex. Establo Jellyfin';

  @override
  String get adminRepositoryUrl => 'URL do repositorio';

  @override
  String get adminAddEntry => 'Engadir entrada';

  @override
  String get adminInvalidUrl => 'URL non válido';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Non foi posible cargar a configuración do complemento: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Non foi posible abrir $uri';
  }

  @override
  String get adminOpenInBrowser => 'Abrir no navegador';

  @override
  String get adminOpenExternally => 'Abrir externamente';

  @override
  String get adminGeneralSettings => 'Configuración xeral';

  @override
  String get adminServerName => 'Nome do servidor';

  @override
  String get adminPreferredMetadataCountry => 'País de metadatos preferido';

  @override
  String get adminCachePath => 'Ruta da caché';

  @override
  String get adminMetadataPath => 'Camiño dos metadatos';

  @override
  String get adminLibraryScanConcurrency =>
      'Simultánea de exploración da biblioteca';

  @override
  String get adminParallelImageEncodingLimit =>
      'Límite de codificación de imaxes paralelas';

  @override
  String get adminSlowResponseThreshold => 'Limiar de resposta lenta (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Produciuse un erro ao cargar a configuración de marca';

  @override
  String get adminLoginDisclaimer =>
      'Exención de responsabilidade de inicio de sesión';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML que aparece debaixo do formulario de inicio de sesión';

  @override
  String get adminCustomCss => 'CSS personalizado';

  @override
  String get adminCustomCssHint => 'CSS personalizado aplicado á interface web';

  @override
  String get adminEnableSplashScreen => 'Activar a pantalla de inicio';

  @override
  String get adminStreamingLoadFailed =>
      'Produciuse un erro ao cargar a configuración de streaming';

  @override
  String get adminStreamingDescription =>
      'Establece límites de bitrate de transmisión global para conexións remotas.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Límite de taxa de bits do cliente remoto (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Deixa baleiro ou 0 para ilimitado';

  @override
  String get adminPlaybackLoadFailed =>
      'Produciuse un erro ao cargar a configuración de reprodución';

  @override
  String get adminHardwareAcceleration => 'Aceleración de hardware';

  @override
  String get adminVaapiDevice => 'Dispositivo VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Activa a codificación de hardware';

  @override
  String get adminEnableHardwareDecoding =>
      'Activar a decodificación de hardware para:';

  @override
  String get adminEncodingThreads => 'Codificación de fíos';

  @override
  String get adminAutomatic => '0 = automático';

  @override
  String get adminTranscodingTempPath => 'Ruta temporal de transcodificación';

  @override
  String get adminEnableFallbackFont => 'Activa o tipo de letra alternativo';

  @override
  String get adminFallbackFontPath => 'Ruta de letra alternativa';

  @override
  String get adminAllowSegmentDeletion => 'Permitir a eliminación de segmentos';

  @override
  String get adminSegmentKeepSeconds => 'Mantemento de segmentos (segundos)';

  @override
  String get adminThrottleBuffering => 'Buffer do acelerador';

  @override
  String get adminTrickplayLoadFailed =>
      'Produciuse un erro ao cargar a configuración de Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Activa a aceleración de hardware';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Activa a extracción só de fotogramas clave';

  @override
  String get adminKeyFrameSubtitle => 'Máis rápido pero con menor precisión';

  @override
  String get adminScanBehavior => 'Comportamento da exploración';

  @override
  String get adminProcessPriority => 'Prioridade do proceso';

  @override
  String get adminImageSettings => 'Configuración da imaxe';

  @override
  String get adminIntervalMs => 'Intervalo (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Cantas veces capturar fotogramas';

  @override
  String get adminWidthResolutions => 'Resolucións de ancho';

  @override
  String get adminTileWidth => 'Ancho da tella';

  @override
  String get adminTileHeight => 'Altura da tella';

  @override
  String get adminQualitySubtitle =>
      'Valores máis baixos = mellor calidade, ficheiros máis grandes';

  @override
  String get adminProcessThreads => 'Procesar fíos';

  @override
  String get adminResumeLoadFailed =>
      'Produciuse un erro ao cargar a configuración do currículo';

  @override
  String get adminResumeDescription =>
      'Configure cando se debe marcar o contido como reproducido parcialmente ou totalmente.';

  @override
  String get adminMinResumePercentage => 'Porcentaxe mínima de currículo';

  @override
  String get adminMinResumeSubtitle =>
      'O contido debe reproducirse por encima desta porcentaxe para gardar o progreso';

  @override
  String get adminMaxResumePercentage => 'Porcentaxe máxima de currículo';

  @override
  String get adminMaxResumeSubtitle =>
      'Considérase que o contido se reproduciu completamente despois desta porcentaxe';

  @override
  String get adminMinResumeDuration =>
      'Duración mínima do currículo (segundos)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Os elementos máis curtos que este non se poden retomar';

  @override
  String get adminMinAudiobookResume =>
      'Porcentaxe mínima de currículo de audiolibro';

  @override
  String get adminMaxAudiobookResume =>
      'Porcentaxe máxima de currículo de audiolibro';

  @override
  String get adminNetworkingLoadFailed =>
      'Produciuse un erro ao cargar a configuración de rede';

  @override
  String get adminNetworkingWarning =>
      'Os cambios na configuración de rede poden requirir un reinicio do servidor.';

  @override
  String get adminEnableRemoteAccess => 'Activa o acceso remoto';

  @override
  String get ports => 'Portos';

  @override
  String get adminHttpPort => 'Porto HTTP';

  @override
  String get adminHttpsPort => 'Porto HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porto HTTPS público';

  @override
  String get adminBaseUrl => 'URL base';

  @override
  String get adminBaseUrlHint => 'p.ex. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Activa HTTPS';

  @override
  String get adminLocalNetwork => 'Rede local';

  @override
  String get adminLocalNetworkAddresses => 'Enderezos de redes locais';

  @override
  String get adminKnownProxies => 'Proxies coñecidos';

  @override
  String get adminRemoteIpFilter => 'Filtro IP remoto';

  @override
  String get adminRemoteIpFilterEntries => 'Filtro IP remoto';

  @override
  String get adminCertificatePath => 'Camiño do certificado';

  @override
  String get whitelist => 'Lista branca';

  @override
  String get blacklist => 'Lista negra';

  @override
  String get notSet => 'Non definido';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os metadatos: $error';
  }

  @override
  String get adminRefreshMetadata => 'Actualizar metadatos';

  @override
  String get recursive => 'Recursiva';

  @override
  String get adminReplaceAllMetadata => 'Substitúe todos os metadatos';

  @override
  String get adminMetadataRefreshRequested =>
      'Solicitude de actualización de metadatos';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Produciuse un erro ao actualizar os metadatos: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Non se atoparon coincidencias remotas';

  @override
  String get adminRemoteResults => 'Resultados remotos';

  @override
  String get adminRemoteMetadataApplied => 'Aplicáronse metadatos remotos';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fallou a busca remota: $error';
  }

  @override
  String get adminUpdateContentType => 'Actualizar o tipo de contido';

  @override
  String get adminContentType => 'Tipo de contido';

  @override
  String get adminContentTypeUpdated => 'Tipo de contido actualizado';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar o tipo de contido: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Produciuse un erro ao cargar o editor de metadatos';

  @override
  String get adminNoPeopleEntries => 'Non hai entradas de persoas';

  @override
  String get adminNoExternalIds => 'Non hai ID externos dispoñibles';

  @override
  String adminImageUpdated(String imageType) {
    return 'Actualizouse a imaxe $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Produciuse un erro ao descargar a imaxe: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Formato de imaxe non compatible';

  @override
  String get adminImageReadFailed =>
      'Produciuse un erro ao ler a imaxe seleccionada';

  @override
  String adminImageUploaded(String imageType) {
    return 'Cargouse a imaxe $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Produciuse un erro ao cargar a imaxe: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Eliminar a imaxe $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Eliminouse a imaxe $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a imaxe: $error';
  }

  @override
  String get adminAllProviders => 'Todos os provedores';

  @override
  String get adminNoRemoteImages => 'Non se atoparon imaxes remotas';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Produciuse un erro no descubrimento do sintonizador: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Sintonizador M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Ficheiro ou URL';

  @override
  String get adminTunerIpAddress => 'Enderezo IP do sintonizador';

  @override
  String get adminTunerFriendlyName => 'Nome descritivo';

  @override
  String get adminTunerUserAgent => 'Axente de usuario';

  @override
  String get adminTunerCount => 'Límite de conexións simultáneas';

  @override
  String get adminTunerCountHelp =>
      'Número máximo de fluxos que permite o sintonizador á vez. Establece 0 para ilimitado.';

  @override
  String get adminTunerFallbackBitrate =>
      'Taxa de bits máxima de transmisión alternativa';

  @override
  String get adminTunerImportFavoritesOnly => 'Importar só as canles favoritas';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Permitir a transcodificación por hardware';

  @override
  String get adminTunerAllowFmp4 =>
      'Permitir o contedor de transcodificación fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Permitir compartir fluxos';

  @override
  String get adminTunerEnableStreamLooping => 'Activar a repetición de fluxos';

  @override
  String get adminTunerIgnoreDts => 'Ignorar DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Ler a entrada á velocidade de fotogramas nativa';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Ficheiro ou URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefixo de película';

  @override
  String get adminXmltvMovieCategories => 'Categorías de películas';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separa as categorías cunha barra vertical.';

  @override
  String get adminXmltvKidsCategories => 'Categorías infantís';

  @override
  String get adminXmltvNewsCategories => 'Categorías de novas';

  @override
  String get adminXmltvSportsCategories => 'Categorías de deportes';

  @override
  String get adminSdUsername => 'Nome de usuario';

  @override
  String get adminSdPassword => 'Contrasinal';

  @override
  String get adminSdCountry => 'País';

  @override
  String get adminSdCountrySelect => 'Selecciona un país';

  @override
  String get adminSdPostalCode => 'Código postal';

  @override
  String get adminEnableAllTuners => 'Activar todos os sintonizadores';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Produciuse un erro ao quitar o sintonizador: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Produciuse un erro ao quitar o provedor: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Camiño de gravación da serie';

  @override
  String get adminMovieRecordingPath => 'Camiño de gravación de películas';

  @override
  String get adminGuideDaysAuto => 'Automático';

  @override
  String get adminRecordingPostProcessor =>
      'Camiño da aplicación de posprocesamento';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumentos do posprocesador';

  @override
  String get adminSaveRecordingNfo => 'Gardar os metadatos NFO das gravacións';

  @override
  String get adminSaveRecordingImages => 'Gardar as imaxes das gravacións';

  @override
  String get adminLiveTvSectionPaths => 'Camiños de gravación';

  @override
  String get adminLiveTvSectionPostProcessing => 'Posprocesamento';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Produciuse un erro ao gardar a configuración: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Produciuse un erro ao cargar a administración de TV en directo';

  @override
  String get adminTunerDevices => 'Dispositivos sintonizadores';

  @override
  String get adminNoTunerHosts => 'Non se configuraron hosts de sintonizador';

  @override
  String get adminGuideProviders => 'Provedores de guías';

  @override
  String get adminGuideRefreshStarted =>
      'Comezou a actualización dos datos da guía';

  @override
  String get adminGuideRefreshUnavailable =>
      'A tarefa de actualización da guía non está dispoñible neste servidor.';

  @override
  String get adminNoListingProviders =>
      'Non se configuraron provedores de listas';

  @override
  String get adminSettingsSaved => 'Configuración gardada';

  @override
  String get adminBackupsNotAvailable =>
      'As copias de seguranza non están dispoñibles nesta compilación do servidor.';

  @override
  String get adminRestoreWarning1 =>
      'A restauración substituirá TODOS os datos actuais do servidor polos datos de copia de seguranza.';

  @override
  String get adminRestoreWarning2 =>
      'Sobrescribiranse a configuración actual do servidor, os usuarios e os datos da biblioteca.';

  @override
  String get adminRestoreWarning3 =>
      'O servidor reiniciarase despois da restauración.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Restaurar agora a copia de seguranza $name?';
  }

  @override
  String get adminBackupsTitle => 'Copias de seguridade';

  @override
  String get adminUnknownDate => 'Data descoñecida';

  @override
  String get adminUnnamedBackup => 'Copia de seguranza sen nome';

  @override
  String get adminApply => 'Aplicar';

  @override
  String get adminLogsTitle => 'Rexistros do servidor';

  @override
  String get adminLogsNewestFirst => 'O máis novo primeiro';

  @override
  String get adminLogsOldestFirst => 'Primeiro máis vello';

  @override
  String get adminLogsJustNow => 'Xusto agora';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'hai $minutes min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'hai $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'hai $days d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Produciuse un erro ao cargar $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count coincidencias';
  }

  @override
  String get adminLogViewerNoMatches => 'Non hai liñas coincidentes';

  @override
  String get adminMetadataEditorTitle => 'Editor de metadatos';

  @override
  String get adminMetadataIdentify => 'Identificar';

  @override
  String get adminMetadataType => 'Tipo';

  @override
  String get adminMetadataDetails => 'Detalles';

  @override
  String get adminMetadataExternalIds => 'Identificacións externas';

  @override
  String get adminMetadataImages => 'Imaxes';

  @override
  String get adminMetadataFieldTitle => 'Título';

  @override
  String get adminMetadataFieldSortTitle => 'Ordenar título';

  @override
  String get adminMetadataFieldOriginalTitle => 'Título orixinal';

  @override
  String get adminMetadataFieldPremiereDate => 'Data de estrea (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data de finalización (AAAA-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Ano de produción';

  @override
  String get adminMetadataFieldOfficialRating => 'Clasificación oficial';

  @override
  String get adminMetadataFieldCommunityRating => 'Valoración da comunidade';

  @override
  String get adminMetadataFieldCriticRating => 'Valoración da crítica';

  @override
  String get adminMetadataFieldCustomRating => 'Clasificación personalizada';

  @override
  String get adminMetadataFieldTagline => 'Eslogan';

  @override
  String get adminMetadataFieldOverview => 'Visión xeral';

  @override
  String get adminMetadataFieldDisplayOrder => 'Orde de visualización';

  @override
  String get adminMetadataDisplayOrderAired => 'Emisión';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Data de emisión orixinal';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluto';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Dixital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Arco argumental';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produción';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativa';

  @override
  String get adminMetadataDisplayOrderRegional => 'Rexional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD alternativo';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Data de modificación';

  @override
  String get adminMetadataDisplayOrderSortName => 'Nome de ordenación';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Data de lanzamento';

  @override
  String get adminMetadataSettings => 'Axustes de metadatos';

  @override
  String get adminMetadataDownloadLanguage => 'Idioma de descarga preferido';

  @override
  String get adminMetadataCountryRegion => 'País/rexión';

  @override
  String get adminMetadataInheritHelp =>
      'Déixao en Predeterminado para herdar o axuste dun elemento principal ou do valor predeterminado do servidor.';

  @override
  String get adminMetadataField3DFormat => 'Formato 3D';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Compositor';

  @override
  String get adminMetadataPersonKindWriter => 'Guionista';

  @override
  String get adminMetadataPersonKindGuestStar => 'Estrela convidada';

  @override
  String get adminMetadataPersonKindProducer => 'Produtor';

  @override
  String get adminMetadataPersonKindConductor => 'Director de orquestra';

  @override
  String get adminMetadataPersonKindLyricist => 'Letrista';

  @override
  String get adminMetadataPersonKindArranger => 'Arranxador';

  @override
  String get adminMetadataPersonKindEngineer => 'Enxeñeiro';

  @override
  String get adminMetadataPersonKindMixer => 'Mesturador';

  @override
  String get adminMetadataPersonKindRemixer => 'Remesturador';

  @override
  String get adminMetadataPersonKindCreator => 'Creador';

  @override
  String get adminMetadataPersonKindArtist => 'Artista';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artista do álbum';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrador';

  @override
  String get adminMetadataPersonKindPenciller => 'Debuxante';

  @override
  String get adminMetadataPersonKindInker => 'Entintador';

  @override
  String get adminMetadataPersonKindColorist => 'Colorista';

  @override
  String get adminMetadataPersonKindLetterer => 'Rotulista';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Portadista';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Tradutor';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrador';

  @override
  String get adminMetadataAirDays => 'Días de emisión';

  @override
  String get adminMetadataLockItem =>
      'Bloquear este elemento para evitar futuros cambios nos metadatos';

  @override
  String get adminMetadataEnabledFields => 'Campos activados';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Desmarca un campo para bloquealo e evitar que cambien os seus datos.';

  @override
  String get adminMetadataLockFieldName => 'Nome';

  @override
  String get adminMetadataLockFieldOverview => 'Visión xeral';

  @override
  String get adminMetadataLockFieldGenres => 'Xéneros';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Clasificación por idade';

  @override
  String get adminMetadataLockFieldCast => 'Persoas';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Lugares de produción';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Lugar de nacemento';

  @override
  String get adminMetadataLockFieldRuntime => 'Tempo de execución';

  @override
  String get adminMetadataLockFieldStudios => 'Estudios';

  @override
  String get adminMetadataLockFieldTags => 'Etiquetas';

  @override
  String get adminMetadataGenres => 'Xéneros';

  @override
  String get adminMetadataTags => 'Etiquetas';

  @override
  String get adminMetadataStudios => 'Estudios';

  @override
  String get adminMetadataPeople => 'Persoas';

  @override
  String get adminMetadataAddGenre => 'Engadir xénero';

  @override
  String get adminMetadataAddTag => 'Engadir etiqueta';

  @override
  String get adminMetadataAddStudio => 'Engadir estudio';

  @override
  String get adminMetadataAddPerson => 'Engadir persoa';

  @override
  String get adminMetadataEditPerson => 'Editar persoa';

  @override
  String get adminMetadataRole => 'Papel';

  @override
  String get adminMetadataImagePrimary => 'Primaria';

  @override
  String get adminMetadataImageBackdrop => 'Fondo';

  @override
  String get adminMetadataImageLogo => 'Logotipo';

  @override
  String get adminMetadataImageBanner => 'Bandeira';

  @override
  String get adminMetadataImageThumb => 'Polgar';

  @override
  String get adminMetadataProvider => 'Provedor';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Actualizouse a imaxe $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Cargouse a imaxe $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Eliminouse a imaxe $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Produciuse un erro ao descargar a imaxe: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Produciuse un erro ao ler a imaxe seleccionada';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Produciuse un erro ao cargar a imaxe: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Eliminar a imaxe $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Isto elimina a imaxe actual do elemento.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a imaxe: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Escoller a imaxe $imageType';
  }

  @override
  String get adminMetadataUpload => 'Cargar';

  @override
  String get adminMetadataUpdate => 'Actualizar';

  @override
  String get adminMetadataRemoteImage => 'Imaxe remota';

  @override
  String get adminPluginsInstalled => 'Instalado';

  @override
  String get adminPluginsCatalog => 'Catálogo';

  @override
  String get adminPluginsActive => 'Activo';

  @override
  String get adminPluginsRestart => 'Reiniciar';

  @override
  String get adminPluginsRestartRequired => 'Cómpre reiniciar';

  @override
  String get adminPluginsNoSearchResults =>
      'Ningún complemento coincide coa túa busca';

  @override
  String get adminPluginsNoneInstalled => 'Non hai complementos instalados';

  @override
  String get adminPluginsNoneActive => 'Non hai complementos activos';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Non hai complementos que requiran reiniciar o servidor';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Actualización dispoñible: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Actualización dispoñible';

  @override
  String get adminPluginsPendingRemoval =>
      'Pendente de eliminación despois do reinicio';

  @override
  String get adminPluginsChangesPending => 'Cambios pendentes de reiniciar';

  @override
  String get adminPluginsEnable => 'Activar';

  @override
  String get adminPluginsDisable => 'Desactivar';

  @override
  String get adminPluginsInstallUpdate => 'Instalar actualización';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instalar a actualización (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ningún paquete coincide coa túa busca';

  @override
  String get adminPluginsCatalogEmpty => 'Non hai paquetes dispoñibles';

  @override
  String adminPluginsInstalling(String name) {
    return 'Estase instalando \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integración experimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'A integración da configuración do complemento aínda é experimental. É posible que algúns campos ou deseños aínda non se mostren correctamente.';

  @override
  String get adminPluginDetailToggle404 =>
      'Produciuse un erro ao alternar o complemento. O servidor non puido atopar esta versión do complemento. Proba a actualizar os complementos e despois téntao de novo.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Produciuse un erro ao alternar o complemento. Consulte os rexistros do servidor para obter máis detalles.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Configuración de $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detalles';

  @override
  String get adminPluginDetailDeveloper => 'Desenvolvedor';

  @override
  String get adminPluginDetailRepository => 'Repositorio';

  @override
  String get adminPluginDetailBundled => 'Empaquetado';

  @override
  String get adminPluginDetailEnablePlugin => 'Activar o complemento';

  @override
  String get adminPluginDetailRestartRequired =>
      'É necesario reiniciar o servidor para que os cambios teñan efecto.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Este complemento eliminarase despois de reiniciar o servidor.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Este complemento non funcionou correctamente e é posible que non funcione correctamente.';

  @override
  String get adminPluginDetailNotSupported =>
      'Este complemento non é compatible coa versión actual do servidor.';

  @override
  String get adminPluginDetailSuperseded =>
      'Este complemento foi substituído por unha versión máis recente.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Produciuse un erro ao cargar os repositorios: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Eliminar repositorio';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Seguro que queres quitar \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Retirar';

  @override
  String adminReposSaveFailed(String error) {
    return 'Produciuse un erro ao gardar os repositorios: $error';
  }

  @override
  String get adminReposEmpty => 'Non hai repositorios configurados';

  @override
  String get adminReposEmptySubtitle =>
      'Engade un repositorio para buscar complementos dispoñibles';

  @override
  String get adminReposUnnamed => '(sen nome)';

  @override
  String get adminReposEditTitle => 'Editar repositorio';

  @override
  String get adminReposAddTitle => 'Engadir repositorio';

  @override
  String get adminReposUrl => 'URL do repositorio';

  @override
  String get adminReposNameHint => 'p.ex. Establo Jellyfin';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL non válido';

  @override
  String get adminGeneralSettingsTitle => 'Configuración xeral';

  @override
  String get adminGeneralMetadataLanguage => 'Idioma de metadatos preferido';

  @override
  String get adminGeneralMetadataLanguageHint => 'p.ex. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'País de metadatos preferido';

  @override
  String get adminGeneralMetadataCountryHint => 'p.ex. EU, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Simultánea de exploración da biblioteca';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Límite de codificación de imaxes paralelas';

  @override
  String get adminUnknownError => 'Erro descoñecido';

  @override
  String get adminBrowse => 'Explorar';

  @override
  String get adminCloseBrowser => 'Pechar o navegador';

  @override
  String get adminNetworkingTitle => 'Rede';

  @override
  String get adminNetworkingRestartWarning =>
      'Os cambios na configuración de rede poden requirir un reinicio do servidor.';

  @override
  String get adminNetworkingEnableHttps => 'Activa HTTPS';

  @override
  String get adminNetworkingAddressHint => 'p.ex. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxies coñecidos';

  @override
  String get adminNetworkingProxyHint => 'p.ex. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista branca';

  @override
  String get adminNetworkingBlacklist => 'Lista negra';

  @override
  String get adminNetworkingAddEntry => 'Engadir entrada';

  @override
  String get adminBrandingTitle => 'Marca';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Exención de responsabilidade de inicio de sesión';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML que aparece debaixo do formulario de inicio de sesión';

  @override
  String get adminBrandingCustomCss => 'CSS personalizado';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS personalizado aplicado á interface web';

  @override
  String get adminBrandingEnableSplash => 'Activar a pantalla de inicio';

  @override
  String get adminBrandingSplashUpload => 'Cargar unha imaxe';

  @override
  String get adminBrandingSplashUploaded => 'Actualizouse a pantalla de inicio';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Produciuse un erro ao cargar a pantalla de inicio';

  @override
  String get adminBrandingSplashDeleted => 'Eliminouse a pantalla de inicio';

  @override
  String get adminBrandingNoSplash =>
      'Non hai ningunha pantalla de inicio personalizada';

  @override
  String get adminPlaybackHwAccel => 'Aceleración de hardware';

  @override
  String get adminPlaybackHwAccelLabel => 'Aceleración de hardware';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Activa a codificación de hardware';

  @override
  String get adminPlaybackQsvDevice => 'Dispositivo QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Activar o decodificador NVDEC mellorado';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferir o decodificador por hardware nativo do sistema';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Decodificación HEVC de 10 bits';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Decodificación VP9 de 10 bits';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Decodificación HEVC RExt de 8/10 bits';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Decodificación HEVC RExt de 12 bits';

  @override
  String get adminPlaybackHwEncodingSection => 'Codificación por hardware';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Permitir a codificación HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Permitir a codificación AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Activar o codificador H.264 de baixo consumo de Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Activar o codificador HEVC de baixo consumo de Intel';

  @override
  String get adminPlaybackToneMapping => 'Mapeamento de tons';

  @override
  String get adminPlaybackEnableTonemapping => 'Activar o mapeamento de tons';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Activar o mapeamento de tons VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Activar o mapeamento de tons de VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algoritmo de mapeamento de tons';

  @override
  String get adminPlaybackTonemappingMode => 'Modo de mapeamento de tons';

  @override
  String get adminPlaybackTonemappingRange => 'Rango de mapeamento de tons';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Desaturación do mapeamento de tons';

  @override
  String get adminPlaybackTonemappingPeak => 'Pico do mapeamento de tons';

  @override
  String get adminPlaybackTonemappingParam => 'Parámetro do mapeamento de tons';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Brillo do mapeamento de tons VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contraste do mapeamento de tons VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Predefinición do codificador';

  @override
  String get adminPlaybackH264Crf => 'CRF de codificación H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF de codificación H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Método de desentrelazado';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Duplicar a velocidade de fotogramas ao desentrelazar';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Activar a codificación de audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Amplificación do downmix de audio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritmo de downmix a estéreo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Tamaño máximo da cola de multiplexación';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Codificación';

  @override
  String get adminPlaybackEncodingThreads => 'Codificación de fíos';

  @override
  String get adminPlaybackFallbackFont => 'Activa o tipo de letra alternativo';

  @override
  String get adminPlaybackFallbackFontPath => 'Ruta de letra alternativa';

  @override
  String get adminPlaybackStreaming => 'Transmisión en directo';

  @override
  String get adminResumeVideo => 'Vídeo';

  @override
  String get adminResumeAudiobooks => 'Audiolibros';

  @override
  String get adminStreamingBitrateLimit =>
      'Límite de taxa de bits do cliente remoto (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Deixa baleiro ou 0 para ilimitado';

  @override
  String get adminTrickplayHwAccel => 'Activa a aceleración de hardware';

  @override
  String get adminTrickplayHwEncoding => 'Activa a codificación de hardware';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Activa a extracción só de fotogramas clave';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Máis rápido pero con menor precisión';

  @override
  String get adminTrickplayNonBlocking => 'Sen bloqueo';

  @override
  String get adminTrickplayBlocking => 'Bloqueo';

  @override
  String get adminTrickplayPriorityHigh => 'Alto';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Por riba do normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Por debaixo do normal';

  @override
  String get adminTrickplayPriorityIdle => 'Inactivo';

  @override
  String get adminTrickplayImageSettings => 'Configuración da imaxe';

  @override
  String get adminTrickplayInterval => 'Intervalo (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Cantas veces capturar fotogramas';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ancho de píxeles separados por comas (por exemplo, 320)';

  @override
  String get adminTrickplayQuality => 'Calidade';

  @override
  String get adminTrickplayQScale => 'Escala de calidade';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Valores máis baixos = mellor calidade, ficheiros máis grandes';

  @override
  String get adminTrickplayJpegQuality => 'Calidade JPEG';

  @override
  String get adminTrickplayProcessing => 'Procesamento';

  @override
  String get adminTasksEmpty => 'Non se atoparon tarefas programadas';

  @override
  String get adminTasksNoFilterMatch =>
      'Ningunha tarefa coincide co filtro actual';

  @override
  String get adminTaskCancelling => 'Cancelando...';

  @override
  String get adminTaskRunning => 'Correndo...';

  @override
  String get adminTaskNeverRun => 'Nunca corras';

  @override
  String get adminTaskStop => 'Deter';

  @override
  String get adminRunningTasks => 'Tarefas en execución';

  @override
  String get adminTaskRun => 'Corre';

  @override
  String get adminTaskDetailLastExecution => 'Última Execución';

  @override
  String get adminTaskDetailStarted => 'Comezou';

  @override
  String get adminTaskDetailEnded => 'Rematou';

  @override
  String get adminTaskDetailDuration => 'Duración';

  @override
  String get adminTaskDetailErrorLabel => 'Erro:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Diariamente ás $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Cada $day ás $time';
  }

  @override
  String get adminTaskTriggerStartup => 'No inicio da aplicación';

  @override
  String get adminTaskTriggerTypeDaily => 'Diariamente';

  @override
  String get adminTaskTriggerTypeWeekly => 'Semanalmente';

  @override
  String get adminTaskTriggerTypeInterval => 'Nun intervalo';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalo';

  @override
  String get adminTaskTriggerEveryHour => 'Cada hora';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tempo';

  @override
  String get adminActivityJustNow => 'Xusto agora';

  @override
  String get adminActivityLastHour => 'Última hora';

  @override
  String get adminActivityToday => 'Hoxe';

  @override
  String get adminActivityYesterday => 'Onte';

  @override
  String get adminActivityOlder => 'Máis vello';

  @override
  String adminActivityDaysAgo(int days) {
    return 'hai $days d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'hai $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'hai $minutes min';
  }

  @override
  String get adminActivityNow => 'agora';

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
      'Configura a xeración de imaxes de Trickplay para as miniaturas de vista previa ao buscar.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porto HTTPS público';

  @override
  String get adminNetworkingBaseUrl => 'URL base';

  @override
  String get adminNetworkingBaseUrlHint => 'p.ex. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Porto HTTP público';

  @override
  String get adminNetworkingRequireHttps => 'Esixir HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Redirixe todas as solicitudes remotas a HTTPS. Non ten efecto se o servidor non ten un certificado válido.';

  @override
  String get adminNetworkingCertPassword => 'Contrasinal do certificado';

  @override
  String get adminNetworkingEnableIpv4 => 'Activar IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Activar IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Redes LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtro IP remoto';

  @override
  String get adminPlaybackVaapiDevice => 'Dispositivo VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automático';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Ruta temporal de transcodificación';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Permitir a eliminación de segmentos';

  @override
  String get adminPlaybackSegmentKeep => 'Mantemento de segmentos (segundos)';

  @override
  String get adminPlaybackThrottleBuffering => 'Buffer do acelerador';

  @override
  String get adminPlaybackThrottleDelay => 'Atraso de limitación (segundos)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Permitir a extracción de subtítulos sobre a marcha';

  @override
  String get adminResumeMinPct => 'Porcentaxe mínima de currículo';

  @override
  String get adminResumeMinPctSubtitle =>
      'O contido debe reproducirse por encima desta porcentaxe para gardar o progreso';

  @override
  String get adminResumeMaxPct => 'Porcentaxe máxima de currículo';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Considérase que o contido se reproduciu completamente despois desta porcentaxe';

  @override
  String get adminResumeMinDuration =>
      'Duración mínima do currículo (segundos)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Os elementos máis curtos que este non se poden retomar';

  @override
  String get adminTrickplayScanBehavior => 'Comportamento da exploración';

  @override
  String get adminTrickplayProcessPriority => 'Prioridade do proceso';

  @override
  String get adminTrickplayTileWidth => 'Ancho da tella';

  @override
  String get adminTrickplayTileHeight => 'Altura da tella';

  @override
  String get adminTrickplayProcessThreads => 'Procesar fíos';

  @override
  String get adminTrickplayWidthResolutions => 'Resolucións de ancho';

  @override
  String get adminMetadataDefault => 'Por defecto';

  @override
  String get adminMetadataContentTypeUpdated => 'Tipo de contido actualizado';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Produciuse un erro ao actualizar o tipo de contido: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Limiar de resposta lenta (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Activar os avisos de resposta lenta';

  @override
  String get adminGeneralQuickConnect => 'Activar Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Servidor';

  @override
  String get adminGeneralSectionMetadata => 'Metadatos';

  @override
  String get adminGeneralSectionPaths => 'Camiños';

  @override
  String get adminGeneralSectionPerformance => 'Rendemento';

  @override
  String get adminGeneralCachePath => 'Ruta da caché';

  @override
  String get adminGeneralMetadataPath => 'Camiño dos metadatos';

  @override
  String get adminGeneralServerName => 'Nome do servidor';

  @override
  String get adminGeneralDisplayLanguage => 'Idioma de visualización preferido';

  @override
  String get adminSettingsLoadFailed =>
      'Produciuse un erro ao cargar a configuración';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Produciuse un erro ao actualizar as asignacións: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Límite de tempo: $duration';
  }

  @override
  String get folders => 'Cartafoles';

  @override
  String get libraries => 'Bibliotecas';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay desactivado';

  @override
  String get syncPlayDisabledMessage =>
      'Activa SyncPlay en Configuración para usar a reprodución sincronizada.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servidor non compatible';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay require un servidor Jellyfin. O servidor actual non o admite.';

  @override
  String get syncPlayGroupFallbackName => 'Grupo SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grupo SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# participantes',
      one: '# participante',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignora esperar';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Non manteñas o grupo mentres este dispositivo se almacena no búfer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continúa localmente sen esperar membros lentos';

  @override
  String get syncPlayRepeat => 'Repetir';

  @override
  String get syncPlayRepeatSubtitle => 'Repetir un elemento ou toda a cola';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleSubtitle =>
      'Reproducir a cola en orde ou de xeito aleatorio';

  @override
  String get syncPlayShuffleModeShuffled => 'Barallado';

  @override
  String get syncPlayShuffleModeSorted => 'Ordenado';

  @override
  String get syncPlayParticipantYou => 'Ti';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'aínda non hai nada na cola';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Outras persoas poden unirse desde a súa pantalla de SyncPlay mentres este grupo exista.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sincronizar a cola de reprodución actual';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Substitúe a cola do grupo polo que se reproduce localmente';

  @override
  String get syncPlayLeaveGroup => 'Deixa o grupo';

  @override
  String get syncPlayGroupQueue => 'Fila de grupo';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Elemento $index';
  }

  @override
  String get syncPlayPlayNow => 'Xoga agora';

  @override
  String get syncPlayCreateNewGroup => 'Crear un novo grupo';

  @override
  String get syncPlayCreateGroupSubtitle => 'Ver xuntos con quen se una';

  @override
  String get syncPlayGroupName => 'Nome do grupo';

  @override
  String get syncPlayDefaultGroupName => 'O meu grupo SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Crear grupo';

  @override
  String get syncPlayAvailableGroups => 'Grupos dispoñibles';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Grupos dispoñibles · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Non hai grupos dispoñibles';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Aquí aparecerán os grupos que creen outras persoas neste servidor.';

  @override
  String get syncPlayJoinGroupQuestion => 'Queres unirte ao grupo de SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Ao unirte a un grupo de SyncPlay pode substituír a túa cola de reprodución actual. Queres continuar?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Unirse a un grupo pode substituír a túa cola de reprodución actual.';

  @override
  String get syncPlayJoin => 'Únete';

  @override
  String get syncPlayStateIdle => 'Inactivo';

  @override
  String get syncPlayStateWaiting => 'Agardando';

  @override
  String get syncPlayStatePaused => 'En pausa';

  @override
  String get syncPlayStatePlaying => 'Xogando';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName uniuse ao grupo de SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName saíu do grupo de SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Acceso a SyncPlay denegado';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Non tes acceso a un ou varios elementos deste grupo de SyncPlay. Pídalle ao propietario do grupo que verifique os permisos da biblioteca ou que elixa unha cola diferente.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sincronizando a reprodución con $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'A busca por voz non está dispoñible.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Produciuse un erro na reprodución directa de Dolby Vision';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Non se puido iniciar a reprodución directa para esta emisión de Dolby Vision. Volver tentar usar a transcodificación do servidor?';

  @override
  String get retryWithTranscode => 'Volve tentar coa transcodificación';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision non é compatible';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Este dispositivo non pode decodificar directamente o contido Dolby Vision. Use HDR10 alternativo ou solicite a transcodificación do servidor.';

  @override
  String get rememberMyChoice => 'Lembra a miña elección';

  @override
  String get playHdr10Fallback => 'Reproducir HDR10 alternativa';

  @override
  String get requestTranscode => 'Solicitar transcodificación';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# filas descubertas',
      one: '# fila descuberta',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Ver Todo';

  @override
  String get noItems => 'Non hai elementos';

  @override
  String get switchUser => 'Cambiar usuario';

  @override
  String get remoteControl => 'Control remoto';

  @override
  String get mediaBarLoading => 'Cargando barra multimedia...';

  @override
  String get mediaBarError => 'Non se puido cargar a barra multimedia';

  @override
  String get offlineServerUnavailable =>
      'Conectado a Internet, pero o servidor actual non está dispoñible.';

  @override
  String get offlineNoInternet =>
      'Estás sen conexión. Só está dispoñible o contido descargado.';

  @override
  String get offlineFileNotAvailable => 'Ficheiro non dispoñible';

  @override
  String get offlineSwitchServer => 'Cambiar servidor';

  @override
  String get offlineSavedMedia => 'Medios gardados';

  @override
  String get offlineBannerTitle => 'Non tes conexión';

  @override
  String get offlineBannerSubtitle => 'Móstranse as túas descargas';

  @override
  String get serverUnreachableBannerTitle =>
      'Non se pode conectar co teu servidor';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Reproducindo desde as descargas ata que volva';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Reprodución remota';

  @override
  String castControlFailed(String error) {
    return 'Fallou o control de Cast: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Controis de $kind';
  }

  @override
  String get castDeviceVolume => 'Volume do dispositivo';

  @override
  String get castVolumeUnavailable => 'Non dispoñible';

  @override
  String castStopKind(String kind) {
    return 'Deter $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtítulos';

  @override
  String get pinConfirmTitle => 'Confirmar o PIN';

  @override
  String get pinSetTitle => 'Establecer PIN';

  @override
  String get pinEnterTitle => 'Introduce o PIN';

  @override
  String get pinReenterToConfirm => 'Volve introducir o teu PIN para confirmar';

  @override
  String pinEnterNDigit(int length) {
    return 'Introduce un PIN de $length díxitos';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Introduce o teu PIN de $length díxitos';
  }

  @override
  String get kidsMode => 'Modo infantil';

  @override
  String get kidsModeSubtitle =>
      'Simplifica a aplicación e bloquea a saída cun PIN';

  @override
  String get kidsModeExit => 'Saír do modo infantil';

  @override
  String get kidsModeExitSubtitle =>
      'Introduce o teu PIN para restaurar a aplicación completa';

  @override
  String get kidsModeNoPin =>
      'Non hai ningún PIN do modo infantil neste dispositivo, así que o modo infantil segue activado. Borrar os datos da aplicación desactívao.';

  @override
  String get kidsShowsTitle => 'As miñas series';

  @override
  String get kidsShowsSayIt => 'Dimo';

  @override
  String get kidsShowsSpellIt => 'Solétrao';

  @override
  String get kidsShowsEmpty => 'Aínda non hai series aquí';

  @override
  String get kidsSpellPickLetter => 'Escolle unha letra';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Non hai nada que se chame «$letters»';
  }

  @override
  String get kidsSpellTryAnother => 'Proba outra letra ou escolle un destes';

  @override
  String get kidsMoviesTitle => 'As miñas películas';

  @override
  String get kidsMoviesEmpty => 'Aínda non hai películas aquí';

  @override
  String get kidsGamesTitle => 'Os meus xogos';

  @override
  String get kidsGamesEmpty => 'Aínda non hai xogos aquí';

  @override
  String kidsHomeGreeting(String name) {
    return 'Ola, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Preguntar a $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Envíalles unha mensaxe para desactivar o modo infantil';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ou $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Agardando a resposta de $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title dixo que si';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title dixo que agora non';
  }

  @override
  String get kidsModeAskEnded =>
      'Ninguén respondeu. Podes preguntar de novo máis tarde.';

  @override
  String get kidsModeAskFailed =>
      'Non se puido enviar a mensaxe. Téntao de novo.';

  @override
  String kidsAskTitle(String name) {
    return '$name quere saír do Modo infantil';
  }

  @override
  String kidsAskBody(String name) {
    return 'Ao aprobar, desactivarase o Modo infantil no dispositivo que está usando $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'O Modo infantil estase desactivando para $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'O Modo infantil segue activado para $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title xa respondeu';
  }

  @override
  String get kidsAskGone => 'Esta solicitude rematou';

  @override
  String get kidsAskInKidsMode =>
      'Este dispositivo está no Modo infantil, polo que unha persoa adulta debe responder desde o seu propio dispositivo.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Introduce o PIN do Modo infantil para cambiar a $name';
  }

  @override
  String get kidsPlayerWords => 'Palabras na pantalla';

  @override
  String get kidsPlayerAlmostDone => 'Case remata!';

  @override
  String get pinIncorrect => 'PIN incorrecto';

  @override
  String pinTryAgainIn(String wait) {
    return 'Demasiados intentos. Volve tentalo en $wait.';
  }

  @override
  String get pinMismatch => 'Os PIN non coinciden';

  @override
  String get pinForgot => 'Esqueciches o PIN?';

  @override
  String get pinClear => 'Limpar';

  @override
  String get pinBackspace => 'Retroceso';

  @override
  String get quickConnectAuthorized =>
      'Solicitude de Quick Connect autorizada.';

  @override
  String get quickConnectInvalidOrExpired =>
      'O código de Quick Connect non é válido ou caducou.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect non é compatible neste servidor.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Produciuse un erro ao autorizar o código de Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect está desactivado neste servidor.';

  @override
  String get quickConnectForbidden =>
      'A túa conta non pode autorizar esta solicitude de Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Non se atopou o código de Quick Connect. Proba cun novo código.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Fallou Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Introduce o código';

  @override
  String get quickConnectAuthorize => 'Autorizar';

  @override
  String remoteCommandFailed(String error) {
    return 'Fallou o comando: $error';
  }

  @override
  String get remoteControlTitle => 'Control remoto';

  @override
  String get remoteFailedToLoadSessions =>
      'Produciuse un erro ao cargar as sesións';

  @override
  String get remoteNoSessions => 'Sen sesións controlables';

  @override
  String get remoteStartPlayback => 'Inicia a reprodución noutro dispositivo';

  @override
  String get unknownUser => 'Descoñecido';

  @override
  String get unknownItem => 'Descoñecido';

  @override
  String get remoteNothingPlaying => 'Non se xoga nada nesta sesión';

  @override
  String get castingStarted => 'A emisión comezou no dispositivo seleccionado';

  @override
  String castingFailed(String error) {
    return 'Produciuse un erro ao iniciar o Cast: $error';
  }

  @override
  String get noRemoteDevices =>
      'Non hai dispositivos de reprodución remota dispoñibles.';

  @override
  String get noRemoteDevicesIos =>
      'Non hai dispositivos de reprodución remota dispoñibles.\n\nEn iOS, os obxectivos de AirPlay poden non estar dispoñibles no simulador.';

  @override
  String get trackActionPlayNext => 'Xoga a seguinte';

  @override
  String get trackActionViewDetails => 'Ver detalles';

  @override
  String get trackActionAddToQueue => 'Engadir á cola';

  @override
  String get trackActionAddToPlaylist => 'Engadir á lista de reprodución';

  @override
  String get trackActionCancelDownload => 'Cancelar a descarga';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Eliminar da lista de reprodución';

  @override
  String get trackActionMoveUp => 'Mover arriba';

  @override
  String get trackActionMoveDown => 'Mover abaixo';

  @override
  String get trackActionRemoveFromFavorites => 'Eliminar dos favoritos';

  @override
  String get trackActionAddToFavorites => 'Engadir a Favoritos';

  @override
  String get trackActionGoToAlbum => 'Ir ao álbum';

  @override
  String get trackActionGoToArtist => 'Ir a Artista';

  @override
  String trackActionDownloading(String name) {
    return 'Descargando $name...';
  }

  @override
  String get trackActionDeletedFile => 'Ficheiro descargado eliminado';

  @override
  String get trackActionDeleteFileFailed =>
      'Non se puido eliminar o ficheiro descargado';

  @override
  String get shuffleBy => 'Barallar por';

  @override
  String get shuffleLibrary => 'Biblioteca';

  @override
  String get shuffleGenre => 'Xénero';

  @override
  String get posterDisplayTitle => 'Mostrar';

  @override
  String get posterImageType => 'Tipo de imaxe';

  @override
  String get imageTypePoster => 'Cartel';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Bandeira';

  @override
  String get playlistAddFailed =>
      'Produciuse un erro ao engadir á lista de reprodución';

  @override
  String get playlistCreateFailed =>
      'Produciuse un erro ao crear a lista de reprodución';

  @override
  String get playlistNew => 'Nova lista de reprodución';

  @override
  String get playlistCreate => 'Crear';

  @override
  String get playlistCreateNew => 'Crear unha nova lista de reprodución';

  @override
  String get playlistNoneFound => 'Non se atoparon listas de reprodución';

  @override
  String get addToPlaylist => 'Engadir á lista de reprodución';

  @override
  String get removeFromPlaylist => 'Quitar da lista de reprodución';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Quitar $item de $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Non se puido eliminar da lista de reprodución';

  @override
  String get lyricsNotAvailable => 'Non hai letras dispoñibles';

  @override
  String get upNext => 'A continuación';

  @override
  String get playNext => 'Xoga a seguinte';

  @override
  String get stillWatchingContent =>
      'Detívose a reprodución. Aínda estás vendo?';

  @override
  String get stillWatchingStop => 'Deter';

  @override
  String get stillWatchingContinue => 'Continuar';

  @override
  String skipSegment(String segment) {
    return 'Omitir $segment';
  }

  @override
  String get liveTv => 'TV en directo';

  @override
  String get continueWatchingAndNextUp => 'Seguir vendo e seguinte';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Descargando $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Descargando $fileName';
  }

  @override
  String get nextEpisode => 'Próximo Episodio';

  @override
  String get moreFromThisSeason => 'Máis desta tempada';

  @override
  String get playerTooltipPlaybackSpeed => 'Velocidade de reprodución';

  @override
  String get playerTooltipCastControls => 'Controis de emisión';

  @override
  String get playerTooltipPlaybackQuality => 'Taxa de bits';

  @override
  String get playerTooltipEnterFullscreen => 'Entra en pantalla completa';

  @override
  String get playerTooltipExitFullscreen => 'Saír da pantalla completa';

  @override
  String get playerTooltipFloatOnTop => 'Flota enriba';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Desactivar flotar na parte superior';

  @override
  String get playerTooltipPictureInPicture => 'Imaxe en imaxe';

  @override
  String get playerTooltipExitPictureInPicture => 'Saír de imaxe en imaxe';

  @override
  String get playerPlayingInPictureInPicture =>
      'Reproducindo en imaxe en imaxe';

  @override
  String get playerTooltipLockLandscape => 'Bloquear paisaxe';

  @override
  String get playerTooltipUnlockOrientation => 'Permitir a rotación';

  @override
  String get playerTooltipPrevious => 'Anterior';

  @override
  String get playerTooltipSeekBack => 'Busca atrás';

  @override
  String get playerTooltipSeekForward => 'Busca adiante';

  @override
  String get playerTooltipMinimize => 'Minimizar o reprodutor';

  @override
  String get miniPlayerOpenPlayer => 'Abrir o reprodutor';

  @override
  String get contextMenuMarkWatched => 'Marcar como visto';

  @override
  String get contextMenuMarkUnwatched => 'Marcar como non vixiado';

  @override
  String get contextMenuAddToFavorites => 'Engadir a Favoritos';

  @override
  String get contextMenuRemoveFromFavorites => 'Eliminar dos favoritos';

  @override
  String get contextMenuGoToSeason => 'Ir á tempada';

  @override
  String get contextMenuGoToSeries => 'Ir á Serie';

  @override
  String get contextMenuHideFromContinueWatching => 'Ocultar de Seguir vendo';

  @override
  String get contextMenuHideFromNextUp => 'Ocultar de A continuación';

  @override
  String get contextMenuAddToCollection => 'Engadir a unha colección';

  @override
  String get contextMenuRemoveFromCollection => 'Quitar da colección';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Queres quitar $item de $collection? O elemento permanecerá na túa biblioteca.';
  }

  @override
  String get removeFromCollectionFailed => 'Non se puido eliminar da colección';

  @override
  String get settingsAdministrationSubtitle =>
      'Acceda ao panel de administración do servidor';

  @override
  String get settingsDynamicContent => 'Contido dinámico';

  @override
  String get settingsDynamicContentSubtitle =>
      'Barra multimedia e superposicións visuais';

  @override
  String get settingsAboutSubtitle =>
      'Versión da aplicación, información legal e créditos';

  @override
  String get settingsSortServersBy => 'Ordenar servidores por';

  @override
  String get settingsLastUsed => 'Último uso';

  @override
  String get settingsAlphabetical => 'Alfabético';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Permitir os certificados autoasinados';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Confía nos servidores que usan certificados TLS autoasinados ou dunha CA privada. Actívao só para os servidores que controles. Isto desactiva a validación de certificados en todas as conexións.';

  @override
  String get untrustedServerCertificate =>
      'O certificado deste servidor non é de confianza. Se é o teu propio servidor e usa un certificado autoasinado ou privado, podes permitilo aquí.';

  @override
  String get clientCertTitle => 'Certificado de cliente';

  @override
  String clientCertHost(String host) {
    return 'Certificado para $host';
  }

  @override
  String get clientCertChooseFile => 'Escoller ficheiro';

  @override
  String get clientCertPassword => 'Contrasinal do certificado';

  @override
  String get clientCertStartUpload => 'Enviar desde o teléfono';

  @override
  String get clientCertUploadHint =>
      'Escanea este código co teléfono ou abre o enderezo no seu navegador; despois escolle o ficheiro e introduce o seu contrasinal.';

  @override
  String get clientCertStopUpload => 'Deixar de agardar';

  @override
  String get clientCertNoFileData =>
      'Non se puido ler o ficheiro. Téntao de novo.';

  @override
  String get clientCertPickFailed =>
      'Non se puido abrir o selector de ficheiros.';

  @override
  String get clientCertUploadFailed =>
      'Non se puido iniciar a páxina de envío. Téntao de novo.';

  @override
  String get clientCertNoSecureStorage =>
      'Este dispositivo non ten almacenamento seguro, polo que non se pode gardar o certificado. En Linux, instala libsecret e téntao de novo.';

  @override
  String get clientCertDecodeFailed =>
      'Non se puido ler ese ficheiro como un certificado. Asegúrate de que sexa un .p12 ou .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Ese contrasinal non desbloquea este certificado.';

  @override
  String get clientCertRequired =>
      'Este servidor necesita un certificado de cliente (mTLS). Engade un para este host para continuar.';

  @override
  String clientCertExpired(String date) {
    return 'O certificado deste servidor caducou o $date. Substitúeo para continuar.';
  }

  @override
  String get clientCertAddButton => 'Engadir certificado de cliente';

  @override
  String get settingsClientCertificates => 'Certificados de cliente';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certificados que esta aplicación presenta aos servidores que o requiren (mTLS)';

  @override
  String get clientCertSubject => 'Suxeito';

  @override
  String clientCertExpires(String date) {
    return 'Caduca o $date';
  }

  @override
  String get clientCertReplace => 'Substituír';

  @override
  String get clientCertAdd => 'Engadir certificado';

  @override
  String get clientCertAddHostPrompt =>
      'Que host do servidor necesita un certificado?';

  @override
  String get itemBlockedByParentalControls => 'Isto non está dispoñible';

  @override
  String get blockedRatingsCeilingHint =>
      'Bloquear unha clasificación por idade tamén bloquea todas as superiores.';

  @override
  String get blockedRatingsUnrankedSection =>
      'Bloquea só a propia clasificación';

  @override
  String get settingsHomePage => 'Páxina de inicio';

  @override
  String get settingsTwentyFourHourClock => 'Reloxo de 24 horas';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Usa o formato de 24 horas onde se mostre o reloxo';

  @override
  String get settingsDateFormat => 'Formato de data';

  @override
  String get settingsDateFormatDescription =>
      'Escolle entre mes-día, día-mes ou o formato rexional predeterminado para as datas do calendario e de lanzamento';

  @override
  String get dateFormatSystem => 'Formato rexional predeterminado';

  @override
  String get dateFormatMonthDay => 'Mes / día (nov 10)';

  @override
  String get dateFormatDayMonth => 'Día / mes (10 nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Mostra o botón aleatorio na barra de navegación';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Mostra o botón de xéneros na barra de navegación';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Mostra o botón de favoritos na barra de navegación';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Mostra o botón de TV en directo na barra de navegación cando o servidor teña unha biblioteca de TV en directo';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Mostra o botón de bibliotecas na barra de navegación';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Mostrar o botón de Seerr na barra de navegación';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mostrar sempre as etiquetas de texto na barra de navegación superior';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Alterna a visibilidade da páxina de inicio por biblioteca. Reinicia Moonfin para que os cambios teñan efecto.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Barra multimedia e vistas previas locais';

  @override
  String get settingsVisualOverlays => 'Superposicións visuais';

  @override
  String get settingsSeasonalSurprise => 'Sorpresa estacional';

  @override
  String get useNativeEmulator => 'Emulación nativa';

  @override
  String get useNativeEmulatorSubtitle =>
      'Xogar con núcleos nativos en lugar do reprodutor web de EmulatorJS';

  @override
  String get emulatorCores => 'Núcleos do emulador';

  @override
  String get emulatorCoresSubtitle =>
      'Descarga sistemas para xogar de xeito nativo';

  @override
  String get emulatorCoresDescription =>
      'Escolle que sistemas queres instalar. O proxecto libretro proporciona os núcleos, que permiten executar os xogos de xeito nativo en vez de facelo nunha vista de navegador.';

  @override
  String get emulatorCoreDownloading => 'Descargando';

  @override
  String get emulatorCoreUnavailable => 'Non dispoñible para este dispositivo';

  @override
  String get emulatorCoreDownloadFailed =>
      'Non se puido descargar o núcleo. Comproba a túa conexión e téntao de novo.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Restablecer os axustes de $system aos valores predeterminados';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Axustes restablecidos aos valores predeterminados.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Non se puideron restablecer os axustes. Comproba a túa conexión e téntao de novo.';

  @override
  String get downloadedGames => 'Xogos descargados';

  @override
  String get downloadedGamesSubtitle =>
      'Liberar espazo ocupado polos ficheiros dos xogos';

  @override
  String get downloadedGamesDescription =>
      'Os xogos cópianse neste dispositivo antes de reproducirse. Elimina os que xa remataches para liberar espazo. As partidas gardadas consérvanse no servidor e non se eliminan.';

  @override
  String get downloadedGamesEmpty =>
      'Aínda non se descargou ningún xogo neste dispositivo.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count xogos, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Eliminar todos';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Queres eliminar $title deste dispositivo? Descargarase de novo a próxima vez que xogues.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Queres eliminar todos os xogos descargados deste dispositivo? Descargaranse de novo a próxima vez que xogues.';

  @override
  String get settingsHigh => 'Alto';

  @override
  String get settingsLow => 'Baixo';

  @override
  String get settingsCustomPath => 'Camiño personalizado';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Introduza o camiño do cartafol de descarga';

  @override
  String get settingsConcurrentDownloads => 'Descargas simultáneas';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Número máximo de elementos para descargar á vez.';

  @override
  String get settingsAppInfo => 'INFORMACIÓN DA APLICACIÓN';

  @override
  String get settingsReportAnIssue => 'Informar dun problema';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Abre o rastreador de problemas en GitHub';

  @override
  String get settingsJoinDiscord => 'Únete a Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatea coa comunidade';

  @override
  String get settingsJoinTheDiscord => 'Únete ao Discord';

  @override
  String get settingsSupportMoonfin => 'Apoio Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Invita a un café ao desenvolvedor';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Licenzas';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avisos de licenza de código aberto';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Como manexa Moonfin os teus datos';

  @override
  String get settingsCheckForUpdates => 'Consulta as actualizacións';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Consulta a última versión de Moonfin';

  @override
  String get settingsBoth => 'Ambos';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Filtro de tipo de contido aleatorio';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Pistas de audio, procesamento e opcións de paso';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Reproducción e secuenciación automatizadas';

  @override
  String get settingsSyncplaySubtitle =>
      'Lóxica de sincronización para sesións de grupo';

  @override
  String get settingsSkipIntrosAndOutros => 'Omitir intros e outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmentos de $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Conta atrás dos segmentos multimedia';

  @override
  String get settingsProgressBar => 'Barra de progreso';

  @override
  String get settingsTimer => 'Temporizador';

  @override
  String get settingsNone => 'Ningún';

  @override
  String get settingsSkipButtonAutoHide =>
      'Ocultar automaticamente o botón de saltar';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Oculta automaticamente o botón para saltar a introdución e o final despois duns segundos.';

  @override
  String get settingsPromptUser => 'Usuario avisado';

  @override
  String get settingsSkip => 'Saltar';

  @override
  String get settingsDoNothing => 'Non facer nada';

  @override
  String get settingsMaxBitrateDescription =>
      'Limita a taxa de bits de transmisión. O contido superior a este limiar transcodificarase para que se axuste.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limita a resolución máxima que solicitará o xogador. O contido de maior resolución transcodificarase cara abaixo.';

  @override
  String get settingsPlayerZoomDescription =>
      'Como se debe escalar o vídeo para que se axuste á pantalla.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motor de reprodución (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Escolle o motor de reprodución predeterminado nos dispositivos Android TV. Os cambios aplícanse á seguinte sesión de reprodución.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recomendado)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (herdado)';

  @override
  String get settingsRedetectDisplay => 'Volver detectar a pantalla';

  @override
  String get settingsRedetectDisplayDescription =>
      'Comproba de novo que formatos HDR admite a TV. Usa esta opción se os títulos en Dolby Vision ou HDR10 se están transcodificando tras acender tarde a TV ou o receptor.';

  @override
  String get settingsDisplayIsSdr => 'A miña TV non é HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Deixa de anunciar compatibilidade con HDR para esta pantalla. Usa esta opción só se a detección segue indicando HDR que a túa TV non pode mostrar realmente.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Pantalla detectada de novo: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Non se detectaron formatos HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Pantalla gardada como SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Alternativa';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Comportamento dos títulos Dolby Vision en dispositivos sen decodificación Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pregunta cada vez';

  @override
  String get settingsPreferHdr10Fallback => 'Prefiro o HDR10 alternativo';

  @override
  String get settingsPreferServerTranscode =>
      'Prefire a transcodificación do servidor';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Perfil 7 Reprodución directa';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controla se os fluxos da capa de mellora do perfil Dolby Vision 7 deben reproducir directamente.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Activado';

  @override
  String get settingsDisabledPreferTranscode => 'Desactivado';

  @override
  String get settingsResumeRewindDescription =>
      'Ao retomar a reprodución (desde Continuar a visualización ou desde a páxina dun elemento multimedia), cantos segundos se deben rebobinar?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Ao retomar a reprodución despois de premer o botón de pausa, cantos segundos se deben rebobinar?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Cantos segundos para retroceder despois de premer o botón de rebobinado.';

  @override
  String get settingsOneSecond => '1 segundo';

  @override
  String get settingsThreeSeconds => '3 segundos';

  @override
  String get settingsFortyFiveSeconds => '45 segundos';

  @override
  String get settingsSixtySeconds => '60 segundos';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Cantos segundos para saltar cara adiante despois de premer o botón de avance rápido.';

  @override
  String get settingsHideControlsAfter => 'Ocultar controis tras';

  @override
  String get settingsHideControlsAfterDescription =>
      'O tempo que permanecen en pantalla os controis do reprodutor despois de premer un botón, tocar ou mover o rato.';

  @override
  String get settingsHdrControlsDimming => 'Atenuar controis en HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'O branco vese moito máis brillante xunto ao vídeo HDR, polo que os controis se atenúan nesta medida durante a reprodución.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 ao decodificador externo';

  @override
  String get settingsCinemaMode => 'Modo Cine';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reproduce tráilers/prerolls antes dunha función principal';

  @override
  String get settingsCinemaModeEpisodes => 'Modo cinema para episodios';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Reproducir tamén vídeos previos antes dos episodios de series';

  @override
  String get settingsNextUpDisplayDescription =>
      'A extensión ampliada mostra unha tarxeta completa con ilustración e descrición do episodio. Minimal mostra unha superposición de conta atrás compacta. Desactivado oculta o aviso por completo.';

  @override
  String get settingsShort => 'Curto';

  @override
  String get settingsLong => 'Longo';

  @override
  String get settingsVeryLong => 'Moi longo';

  @override
  String get settingsVideoStartDelay => 'Retraso de inicio do vídeo';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'TV en directo directo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Activa a reprodución directa para a TV en directo';

  @override
  String get settingsOpenGroups => 'Grupos Abertos';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Crea, únete ou xestiona grupos de SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay activado';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Activa as funcións de visualización en grupo';

  @override
  String get settingsSyncplayButton => 'Botón SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Mostra o botón SyncPlay na barra de navegación';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Corrección avanzada';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Activa a lóxica de sincronización detallada';

  @override
  String get settingsSyncplaySyncCorrection => 'Corrección de sincronización';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Axusta automaticamente a reprodución para estar sincronizada';

  @override
  String get settingsSyncplaySpeedToSync => 'Velocidade para sincronizar';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Usa o axuste da velocidade de reprodución para sincronizar';

  @override
  String get settingsSyncplaySkipToSync => 'Saltar a Sincronización';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Usa a busca para sincronizar';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Retraso de velocidade mínima';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Retraso de velocidade máxima';

  @override
  String get settingsSyncplaySpeedDuration => 'Duración da velocidade';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Retraso mínimo de salto';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Compensación extra';

  @override
  String get onNow => 'En agora';

  @override
  String get collections => 'Coleccións';

  @override
  String get lastPlayed => 'Última xogada';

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
    return 'Lanzamentos recentes de $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Reproducir automaticamente o seguinte episodio';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Reproduce automaticamente o seguinte episodio cando estea dispoñible.';

  @override
  String get skipSilenceTitle => 'Omitir os silencios';

  @override
  String get skipSilenceSubtitle =>
      'Omite automaticamente os segmentos de audio silenciosos cando o fluxo o admita.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Permitir efectos de audio externos';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Permite que as aplicacións de ecualización e efectos (p. ex. Wavelet) se conecten ás sesións de reprodución de Media3.';

  @override
  String get disableTunnelingTitle => 'Desactivar a tunelización';

  @override
  String get disableTunnelingSubtitle =>
      'Forza a reprodución sen tunelización. Útil en dispositivos con descontinuidades de audio/vídeo ao tunelizar.';

  @override
  String get enableTunnelingTitle => 'Activar a tunelización';

  @override
  String get enableTunnelingSubtitle =>
      'Avanzado. Encamiña o audio e o vídeo por unha ruta de hardware acoplada. Está desactivado de forma predeterminada porque provoca cortes de audio/vídeo nalgúns dispositivos.';

  @override
  String get mapDolbyVisionP7Title =>
      'Asignar o perfil 7 de Dolby Vision a HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Reproduce os fluxos do perfil 7 de Dolby Vision como HEVC compatible con HDR10 en dispositivos sen Dolby Vision.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Reproducir Dolby Vision con HDR10+ como HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Omite a capa Dolby Vision dos vídeos que tamén teñen HDR10+. Activa esta opción se eses vídeos se reproducen con son pero coa pantalla en negro.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Usar os estilos de subtítulos incrustados';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Aplica as cores, os tipos de letra e a posición incrustados na pista de subtítulos. Desactívao para usar as túas preferencias de estilo.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Usar os tamaños de letra dos subtítulos incrustados';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Aplica as suxestións de tamaño de letra incrustadas na pista de subtítulos. Desactívao para usar o tamaño dos subtítulos das túas preferencias de estilo.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Mostrar os detalles do contido';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Mostra os detalles do elemento seleccionado na parte superior das páxinas de Biblioteca.';

  @override
  String get libraryCardTitles => 'Títulos baixo os pósteres';

  @override
  String get libraryCardTitlesDescription =>
      'Mostrar o título e os detalles de cada elemento baixo a súa imaxe nas grades da biblioteca.';

  @override
  String get useDetailedSubHeadings => 'Usar subcabeceiras detalladas';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Mostra unha subfila detallada ou mínima nas páxinas de Biblioteca.';

  @override
  String get savedThemesDeleteDialogTitle => 'Eliminar o tema gardado?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Quitar \"$themeName\" da caché deste dispositivo?';
  }

  @override
  String get themeStore => 'Tenda de temas';

  @override
  String get themeStoreSubtitle => 'Explora e garda temas da comunidade';

  @override
  String get themeStoreDescription =>
      'Garda un tema para usalo como os demais temas gardados.';

  @override
  String get themeStoreEmpty => 'Non hai ningún tema dispoñible neste momento.';

  @override
  String get themeStoreLoadFailed =>
      'Non foi posible cargar a Tenda de temas. Comproba a túa conexión e téntao de novo.';

  @override
  String get themeStoreSave => 'Gardar';

  @override
  String get themeStoreSaveAndApply => 'Gardar e aplicar';

  @override
  String get themeStoreSaved => 'Gardado';

  @override
  String get themeStoreInvalidMessage => 'Non foi posible cargar este tema.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Non se puido descargar este tema. Comproba a conexión e téntao de novo.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Gardouse \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Eliminouse \"$themeName\" deste dispositivo.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Non foi posible eliminar \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Temas gardados';

  @override
  String get savedThemesEmpty =>
      'Non se atopou ningún tema gardado para este servidor.';

  @override
  String get savedThemesListDescription =>
      'Temas do teu servidor e os que gardaches desde a Tenda de temas. Aquí só se poden eliminar os temas da Tenda de temas.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Activo actualmente';
  }

  @override
  String get savedThemesDeleteTooltip => 'Eliminar o tema gardado';

  @override
  String get savedThemesManageSubtitle =>
      'Xestiona os temas do complemento descargados neste dispositivo';

  @override
  String get themePreview => 'Vista previa';

  @override
  String get themePreviewKeep => 'Manteña';

  @override
  String get themePreviewRevert => 'Reverter';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName ten o seu propio deseño';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Queres usar tamén o seu deseño neste dispositivo? Cambia: $settings.';
  }

  @override
  String get themeLayoutUse => 'Usar a súa disposición';

  @override
  String get themeLayoutKeepMine => 'Manter os meus axustes';

  @override
  String get themeLayoutRestore => 'Restaurar a miña disposición anterior';

  @override
  String get themeLayoutScreens => 'Disposición da páxina de detalles';

  @override
  String get themeLayoutMediaBar => 'Disposición da barra multimedia';

  @override
  String get themeScreenLayouts => 'Usar a disposición do tema';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName organiza a barra multimedia ao seu xeito, en lugar do modo anterior';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName organiza esta páxina ao seu xeito, en lugar do estilo anterior';
  }

  @override
  String get themeEditor => 'Editor de temas';

  @override
  String get themeEditorSubtitle =>
      'Abre o Editor de temas de Moonfin no teu navegador';

  @override
  String get homeScreen => 'Pantalla de inicio';

  @override
  String get bottomBar => 'Barra inferior';

  @override
  String get homeRowsStyleClassic => 'Clásico';

  @override
  String get homeRowsStyleModern => 'Moderno';

  @override
  String get homeRowsStyleCarousel => 'Carrusel';

  @override
  String get homeRowsSection => 'Filas de inicio';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Clásico mantén o tipo de imaxe e a superposición de información por fila. Moderno usa filas de retrato a imaxe de fondo.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Tarxetas modernas na fila Os meus medios';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Mostra pósteres personalizables que se expanden ao recibir o foco. Desactiva esta opción para mostrar sempre a miniatura horizontal.';

  @override
  String get homeRowsAllRows => 'Todas as filas';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'As filas configuradas como «Seguir todas as filas» usan esta opción';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Imaxe da tarxeta para as filas configuradas como «Seguir todas as filas»';

  @override
  String get homeRowTypeCarouselDescription =>
      'Panel de detalles debaixo da fila';

  @override
  String get homeRowTypeModernDescription =>
      'Liña breve de información debaixo da tarxeta';

  @override
  String get homeRowTypeClassicDescription =>
      'Escoller un tipo de imaxe, con detalles na parte superior de Inicio';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'As tarxetas manteñen a súa forma, sen detalles';

  @override
  String get homeRowFollowAllRows => 'Seguir todas as filas';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type agora mesmo';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Seguir todas as filas ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detalles activados';

  @override
  String get homeRowDetailsOff => 'Detalles desactivados';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Mostrar os detalles do elemento enfocado no panel debaixo da fila';

  @override
  String get homeRowDetailsModernDescription =>
      'Mostrar as valoracións e a sinopse do elemento enfocado debaixo da súa tarxeta';

  @override
  String get homeRowDetailsClassicDescription =>
      'Mostrar os detalles do elemento enfocado na parte superior de Inicio';

  @override
  String get homeRowImageTypeDescription => 'Imaxe da tarxeta para esta fila';

  @override
  String get homeRowOptions => 'Opcións';

  @override
  String get homeRowShowOnHome => 'Mostrar en Inicio';

  @override
  String get homeRowMusicNote =>
      'As filas de música manteñen as portadas cadradas e nunca mostran detalles, polo que aquí non se ofrecen Carrusel, Tipo de imaxe nin Detalles.';

  @override
  String get homeRowMyMediaNote =>
      'A fila «Os meus medios» mantén as súas tarxetas de biblioteca e nunca mostra detalles, polo que aquí non se ofrecen Carrusel, Tipo de imaxe nin Detalles.';

  @override
  String get homeRowMergedNextUpNote =>
      'Fusionada con «Seguir vendo», que define o aspecto desta fila.';

  @override
  String get sortOrder => 'Orde';

  @override
  String get ascending => 'Ascendente';

  @override
  String get descending => 'Descendente';

  @override
  String get displayFavoritesRows => 'Mostrar as filas de favoritos';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Mostra as filas de películas favoritas, series e outras filas de favoritos nas seccións de inicio.';

  @override
  String get favoritesRowSorting => 'Ordenación das filas de favoritos';

  @override
  String get favoritesRowSortingDescription =>
      'Ordena as filas de favoritos por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Ordenar as filas de favoritos en orde ascendente ou descendente.';

  @override
  String get displayCollectionsRows => 'Mostrar as filas de coleccións';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Mostra as filas de coleccións nas seccións de inicio.';

  @override
  String get collectionsRowSorting => 'Ordenación das filas de coleccións';

  @override
  String get collectionsRowSortingDescription =>
      'Ordena as filas de coleccións por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Ordenar as filas de coleccións en orde ascendente ou descendente.';

  @override
  String get collectionsRowShowEpisodes => 'Mostrar episodios individuais';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expandir as series de TV para mostrar cada episodio por separado.';

  @override
  String get displayGenresRows => 'Mostrar as filas de xéneros';

  @override
  String get displayGenresRowsSubtitle =>
      'Mostra as filas de xéneros nas seccións de inicio.';

  @override
  String get genresRowSorting => 'Ordenación das filas de xéneros';

  @override
  String get genresRowSortingDescription =>
      'Ordena as filas de xéneros por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get genresRowSortOrderDescription =>
      'Ordenar as filas de xéneros en orde ascendente ou descendente.';

  @override
  String get genresRowItems => 'Elementos das filas de xéneros';

  @override
  String get genresRowItemsDescription =>
      'Mostra películas, series ou ambas nas filas de xéneros.';

  @override
  String get displayStudiosRows => 'Mostrar a fila de estudios';

  @override
  String get displayStudiosRowsSubtitle =>
      'Mostra a fila «Estudio» nas seccións de Inicio.';

  @override
  String get sinceYouWatched => 'Porque viches';

  @override
  String get sinceYouWatchedRowTitle => 'Porque viches';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Porque viches \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Fila «Porque viches» $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Mostrar filas de «Porque viches»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Mostra e personaliza as filas de «Porque viches» en Seccións de inicio.';

  @override
  String get sinceYouWatchedSource => 'Fonte das recomendacións';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Elixe a fonte de recomendacións (o algoritmo local personalizado de «Moonfin recomenda», as recomendacións do teu servidor multimedia con «O servidor recomenda» ou as métricas de similitude de TMDb. Nota: as recomendacións en liña requiren integración con Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Recomendacións Moonfin';

  @override
  String get sinceYouWatchedSourceServer => 'Recomendacións do servidor';

  @override
  String get sinceYouWatchedSourceOnline => 'Similitude de TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Tipo de orixe';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Escolle o tipo de elementos para recomendar';

  @override
  String get sinceYouWatchedSourceItem => 'Elemento de orixe';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Escolle o elemento de orixe no que basear as recomendacións';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Vistos recentemente';

  @override
  String get sinceYouWatchedNumRows => 'Número de filas para engadir';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Elixe cantas filas de «Porque viches» mostrar (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Incluír vistos anteriormente';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Incluír elementos vistos nas recomendacións';

  @override
  String get studiosRowSorting => 'Orde da fila de estudios';

  @override
  String get studiosRowSortingDescription =>
      'Fila de estudios por nome, engadidos recentemente e moito máis.';

  @override
  String get studiosRowSortOrderDescription =>
      'Escolle unha orde ascendente ou descendente.';

  @override
  String get selectStudiosToInclude => 'Seleccionar estudios para incluír';

  @override
  String get selectStudiosToIncludeDescription =>
      'Selecciona que estudios se deben incluír na fila de inicio.';

  @override
  String get selectAllStudios => 'Seleccione Todo';

  @override
  String get deselectAllStudios => 'Desmarcar todo';

  @override
  String get tvStudiosFilter => 'Estudios de TV';

  @override
  String get movieStudiosFilter => 'Estudios de cine';

  @override
  String get selectedStudiosFilter => 'Estudios seleccionados';

  @override
  String get unselectedStudiosFilter => 'Estudios non seleccionados';

  @override
  String get filtersHeader => 'Filtros';

  @override
  String get showHeader => 'Mostrar';

  @override
  String get displayPlaylistsRows =>
      'Mostrar as filas de listas de reprodución';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Mostra as filas de listas de reprodución nas seccións de inicio.';

  @override
  String get playlistsRowSorting =>
      'Ordenación das filas de listas de reprodución';

  @override
  String get playlistsRowSortingDescription =>
      'Ordena as filas de listas de reprodución por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ordenar as filas de listas de reprodución en orde ascendente ou descendente.';

  @override
  String get playlistsRowShowEpisodes => 'Mostrar episodios individuais';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expandir as series de TV para mostrar cada episodio por separado.';

  @override
  String get displayAudioRows => 'Mostrar as filas de audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Mostra as filas de audio nas seccións de inicio.';

  @override
  String get audioRowsSorting => 'Ordenación das filas de audio';

  @override
  String get audioRowsSortingDescription =>
      'Ordena as filas de audio por data de engadido, data de lanzamento, alfabeticamente e máis.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ordenar as filas de audio en orde ascendente ou descendente.';

  @override
  String get sorting => 'Ordenación';

  @override
  String get imdbRowsSorting => 'Ordenación de filas de IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Ordena as filas de IMDb por nome, data de estrea, valoración e moito máis.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Ordena as filas de IMDb en orde ascendente ou descendente.';

  @override
  String get tmdbRowsSorting => 'Ordenación de filas de TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Ordena as filas de TMDB por nome, data de estrea, valoración e máis.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Ordena as filas de TMDB en orde ascendente ou descendente.';

  @override
  String get seerrRowsSorting => 'Ordenación de filas de Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Ordena as filas de Seerr por nome, data de estrea, valoración e moito máis.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Ordena as filas de Seerr en orde ascendente ou descendente.';

  @override
  String get externalRowSortDefault => 'Predeterminada (orde da lista)';

  @override
  String get externalRowSortName => 'Nome';

  @override
  String get externalRowSortReleaseDate => 'Data de lanzamento';

  @override
  String get externalRowSortRating => 'Valoración';

  @override
  String get externalRowSortPopularity => 'Popularidade';

  @override
  String get externalRowSortShuffle => 'Aleatorio';

  @override
  String get audioPlaylists => 'Listas de reprodución de audio';

  @override
  String get appearance => 'Aparencia';

  @override
  String get layout => 'Disposición';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Teclado';

  @override
  String get navButtons => 'Botóns';

  @override
  String get rendering => 'Renderización';

  @override
  String get mpvConfiguration => 'Configuración de MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Aplicación de reprodutor externo';

  @override
  String get externalPlayerAppDescription =>
      'Define un reprodutor externo para activar a opción de reproducir cunha pulsación longa';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Mostra o selector de aplicacións cando comece a reprodución.';

  @override
  String get loadingInstalledPlayers =>
      'Cargando os reprodutores instalados...';

  @override
  String get connection => 'Conexión';

  @override
  String get locallyDecodedCodecs => 'Códecs descodificados localmente';

  @override
  String get transcodeTargetCodecs => 'Códecs de destino de transcodificación';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Compatible con este dispositivo';

  @override
  String get notSupportedOnThisDevice => 'Non compatible con este dispositivo';

  @override
  String get mediaPlayerBehavior => 'Comportamento do reprodutor multimedia';

  @override
  String get playbackEnhancements => 'Melloras da reprodución';

  @override
  String get alwaysOn => 'Sempre activo.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Substituír Omitir créditos pola vista de A continuación';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Mostra a superposición de A continuación en vez do botón Omitir créditos.';

  @override
  String get playerRouting => 'Encamiñamento do reprodutor';

  @override
  String get preferSoftwareDecoders =>
      'Preferir os decodificadores por software';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Usa FFmpeg (audio) e libgav1 (AV1) antes que os decodificadores por hardware. Desactívao se falla o passthrough de audio por HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Reprodución directa de HEVC (descodificación por software)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Reproduce HEVC ata 1080p desde o ficheiro orixinal en lugar de pedirlle ao servidor que o transcodifique. Este Apple TV descodifícao por software, polo que os ficheiros pesados de 10 bits ou cunha taxa de bits alta poden dar tiróns.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Reprodución directa de AV1 4K (descodificación por software)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Reproduce AV1 por riba de 1080p, incluído HDR10, desde o ficheiro orixinal en lugar de pedirlle ao servidor que o transcodifique. Este dispositivo descodifica AV1 por software, polo que os ficheiros 4K pesados ou cunha taxa de bits alta poden dar tiróns.';

  @override
  String get cadenceSlowdown => '24 fps fluídos nunha TV de 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Cando «Axustar taxa de fotogramas» estea desactivado, reproduce o vídeo a 24 fps un 0,1% máis amodo para adaptarse á TV sen fotogramas perdidos. Non se usa cando o audio se envía por paso directo a un receptor.';

  @override
  String get upscaleLowResolutionVideo => 'Escalar vídeo por baixo de 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Aumenta a nitidez do vídeo SD e 720p para adaptalo á túa pantalla. Require iOS, tvOS ou macOS 26 e consome máis enerxía. HDR e Dolby Vision reprodúcense con normalidade.';

  @override
  String get upscaleFullHdVideo => 'Escalar vídeo de 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Aumenta a nitidez do vídeo de 1080p en pantallas de máis de 1080p, como unha TV 4K. Require iOS, tvOS ou macOS 26 e consome máis enerxía. No Apple TV, Dolby Atmos en Dolby Digital Plus reprodúcese como son envolvente estándar.';

  @override
  String get upscaleAnimationLineArt => 'Escalar anime con arte lineal';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Usa un escalador deseñado para animación debuxada en series animadas e en calquera contido do xénero Anime, ata 1080p. Require iOS, tvOS ou macOS 26 e consome máis enerxía.';

  @override
  String get hdrToneMapping => 'Mapeo de tons HDR';

  @override
  String get hdrToneMappingDescription =>
      'Axústao ao brillo máximo da túa pantalla e Moonfin aplicará o mapeo de tons aos títulos HDR10 masterizados con maior brillo en lugar da pantalla. Require tvOS ou macOS 26. Dolby Vision e HDR10+ reprodúcense con normalidade. No Apple TV, Dolby Atmos en Dolby Digital Plus reprodúcese como son envolvente estándar.';

  @override
  String get binauralHeadphones => 'Audio binaural para auriculares';

  @override
  String get binauralHeadphonesSubtitle =>
      'Reproduce o audio 5.1 e 7.1 como estéreo 3D para que o son envolvente veña do teu arredor. Só se usa mentres tes auriculares conectados.';

  @override
  String get atmosSpeakerLayout => 'Disposición de altofalantes Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Mantén Dolby Atmos nos vídeos que o propio Apple TV descodifica, como AV1. Elixe a disposición de altofalantes do teu receptor ou barra de son, ou déixao desactivado se non admite Atmos.';

  @override
  String get loudnessTarget => 'Obxectivo de sonoridade';

  @override
  String get loudnessTargetDescription =>
      'Eleva o nivel das películas e series cunha mestura de volume baixo ata unha sonoridade uniforme. Nunca baixa o volume. Mentres está activado, Atmos reprodúcese como son envolvente estándar e o paso directo está desactivado.';

  @override
  String get loudnessTargetStandard => 'Estándar (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Alto (-16 LUFS)';

  @override
  String get bufferAhead => 'Búfer anticipado';

  @override
  String get bufferAheadDescription =>
      'Canto se carga un vídeo por adiantado mentres se reproduce. Un valor maior axuda cunha conexión débil, pero usa máis almacenamento. Non afecta á TV en directo nin aos vídeos transcodificados.';

  @override
  String get bufferAheadWholeVideo => 'Vídeo completo';

  @override
  String get cadenceTipTitle => 'Activar «Axustar taxa de fotogramas»';

  @override
  String get cadenceTipMessage =>
      'Este vídeo non se pode reproducir con fluidez coa frecuencia de actualización actual da túa TV. No teu Apple TV, abre Axustes > Vídeo e audio > Axustar ao contido e activa «Axustar taxa de fotogramas».';

  @override
  String get cadenceTipSlowdownHint =>
      'Ou activa «24 fps fluídos nunha TV de 60 Hz» en Moonfin, dentro de Reprodución > Calidade e descodificación.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Abre a reprodución de vídeo na aplicación externa seleccionada en Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Só TV en directo';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Usa o reprodutor externo para a TV en directo e mantén todo o demais no reprodutor integrado.';

  @override
  String get automaticQueuing => 'Cola automática';

  @override
  String get preferSdhSubtitles => 'Preferir os subtítulos SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioriza as pistas de subtítulos SDH/CC ao seleccionar automaticamente.';

  @override
  String get preferTextSubtitles => 'Preferir subtítulos de texto';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioriza os subtítulos de texto (SRT, VTT) sobre os formatos baseados en imaxe (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Preferir subtítulos externos';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioriza os ficheiros de subtítulos externos sobre as pistas integradas.';

  @override
  String get rewindSubtitles => 'Subtítulos ao retroceder brevemente';

  @override
  String get rewindSubtitlesDescription =>
      'Cos subtítulos desactivados, se retrocedes 30 segundos ou menos móstranse ata que a reprodución alcanza o punto onde estabas.';

  @override
  String get quickSubtitleToggle => 'Alternancia rápida de subtítulos';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Preme Arriba mentres os controis estean ocultos ou preme brevemente o botón CC do mando para activar ou desactivar os subtítulos. Mantén premido CC para elixir unha pista.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Toca o botón de subtítulos para activalos ou desactivalos. Manteno premido para elixir unha pista.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Preme C ou fai clic no botón de subtítulos para activalos ou desactivalos. Mantén premido o botón para elixir unha pista.';

  @override
  String get quickSubtitleToggleToast => 'Notificación ao alternar subtítulos';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Mostrar unha notificación breve ao alternar rapidamente os subtítulos.';

  @override
  String get playerSubtitlesOff => 'Subtítulos: desactivados';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtítulos: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Non hai subtítulos dispoñibles';

  @override
  String get webDiagnostics => 'Diagnóstico web';

  @override
  String get webDiagnosticsTitle => 'Diagnóstico web de Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Usa esta páxina para diagnosticar problemas de conectividade do navegador (CORS, contido mixto e configuración de descubrimento).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detectouse un fallo de contido mixto';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detectouse un fallo de CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin detectou unha páxina HTTPS que tenta chamar a un URL de servidor HTTP. Os navegadores bloquean esta solicitude antes de que chegue ao teu servidor.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin detectou un fallo de solicitude a nivel de navegador que adoita deberse á falta de cabeceiras CORS ou de preflight no servidor multimedia.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL de destino: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalle: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Contexto de execución actual';

  @override
  String get webDiagnosticsOrigin => 'Orixe';

  @override
  String get webDiagnosticsScheme => 'Esquema';

  @override
  String get webDiagnosticsPluginMode => 'Modo de complemento';

  @override
  String get webDiagnosticsWebRtcScan => 'Exploración WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL de servidor forzado';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL de servidor predeterminado';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL do proxy de descubrimento';

  @override
  String get notConfigured => 'non configurado';

  @override
  String get webDiagnosticsMixedContent => 'Contido mixto';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Esta páxina cárgase por HTTPS, pero un ou máis URL configurados son HTTP. Os navegadores bloquean que as páxinas HTTPS chamen a API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Solución: serve o teu servidor multimedia ou o punto final do proxy por HTTPS, ou carga Moonfin por HTTP só en redes locais de confianza.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Non se detectou ningunha configuración obvia de contido mixto na configuración de execución actual.';

  @override
  String get webDiagnosticsCorsChecklist => 'Lista de comprobación de CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Permite a orixe do navegador en Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inclúe Authorization, X-Emby-Authorization e X-Emby-Token en Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Expón Content-Range e Accept-Ranges para o comportamento de transmisión e busca.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Devolve 204 ás solicitudes de preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Exemplo de fragmento de cabeceiras (estilo nginx)';

  @override
  String get note => 'Nota';

  @override
  String get webDiagnosticsNonWebNote =>
      'Esta ruta de diagnóstico está pensada para compilacións web. Se ves isto noutra plataforma, é posible que estas comprobacións non se apliquen.';

  @override
  String get backToServerSelect => 'Volver á selección de servidor';

  @override
  String get signOutAllUsers => 'Pechar a sesión de todos os usuarios';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'O permiso do micrófono está denegado permanentemente. Actívao na configuración do sistema.';

  @override
  String get voiceSearchPermissionRequired =>
      'Requírese o permiso do micrófono para a busca por voz.';

  @override
  String get voiceSearchNoMatch => 'Non se entendeu. Téntao de novo.';

  @override
  String get voiceSearchNoSpeechDetected => 'Non se detectou ningunha fala.';

  @override
  String get voiceSearchMicrophoneError => 'Erro do micrófono.';

  @override
  String get voiceSearchNeedsInternet =>
      'A busca por voz precisa conexión a internet.';

  @override
  String get voiceSearchServiceBusy =>
      'O servizo de voz está ocupado. Téntao de novo.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'O permiso do micrófono está denegado permanentemente.';

  @override
  String get microphonePermissionDenied =>
      'O permiso do micrófono está denegado.';

  @override
  String get speechRecognitionUnavailable =>
      'O recoñecemento de voz non está dispoñible neste dispositivo.';

  @override
  String get openIosRoutePicker => 'Abrir o selector de rutas de iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'O selector de rutas de AirPlay non está dispoñible neste dispositivo.';

  @override
  String get videos => 'Vídeos';

  @override
  String get programs => 'Programas';

  @override
  String get songs => 'Cancións';

  @override
  String get photoAlbums => 'Álbums de fotos';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Persoas';

  @override
  String get recentlyReleasedEpisodes => 'Episodios lanzados recentemente';

  @override
  String get watchAgain => 'Ver de novo';

  @override
  String get guestAppearances => 'Aparicións como convidado';

  @override
  String get appearancesSeerr => 'Aparicións (Seerr)';

  @override
  String get crewContributionsSeerr => 'Contribucións do equipo (Seerr)';

  @override
  String get personWebsite => 'Sitio web oficial';

  @override
  String get watchWithGroup => 'Ver co grupo';

  @override
  String get watchPartyGroupSubtitles => 'Subtítulos para todo o mundo';

  @override
  String get watchPartyOwnSubtitles => 'Escolla de cada persoa';

  @override
  String get watchPartyLobby => 'Na sala de espera';

  @override
  String get watchPartyUpNextLabel => 'A continuación';

  @override
  String get watchPartyRoomSettings => 'Axustes da sala';

  @override
  String get watchPartyCodeOrLink => 'Código da sala ou ligazón de convite';

  @override
  String get watchPartyCopyInvite => 'Copiar ligazón de convite';

  @override
  String get watchPartyInviteCopied => 'Ligazón de convite copiada';

  @override
  String get watchPartyLetEveryoneVote =>
      'Permitir votar películas a todo o mundo';

  @override
  String get watchPartyVoteHelp =>
      'Engade películas para que todo o mundo vote e logo reproduce a que queiras. Os episodios de TV seguen sendo escolla túa.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Vota polo que queiras ver. O anfitrión reproducirá unha.';

  @override
  String get watchPartySearchMovies => 'Buscar películas';

  @override
  String get watchPartyNoSuggestions => 'Aínda non hai películas para votar.';

  @override
  String get watchPartySuggested => 'Engadida á votación do visionado en grupo';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votos',
      one: '$count voto',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Visionado en grupo';

  @override
  String get watchPartyUnavailable =>
      'Este servidor non ofrece visionado en grupo.';

  @override
  String get watchPartyRoomCode => 'Código da sala';

  @override
  String get watchPartyStart => 'Iniciar unha sala compartida';

  @override
  String get watchPartyPickTitle =>
      'Abre un título e escolle «Ver en grupo» para decidir o que ve todo o mundo.';

  @override
  String get watchPartyWaitingForHost =>
      'Agardando a que o anfitrión escolla algo.';

  @override
  String get watchPartyShareCode =>
      'Outras persoas únense con este código desde a súa pantalla de visionado en grupo.';

  @override
  String get watchPartyReconnecting => 'Reconectando...';

  @override
  String get watchPartyOffline => 'sen conexión';

  @override
  String get watchPartyStartForEveryone => 'Iniciar para todo o mundo';

  @override
  String watchPartyResumeAt(String time) {
    return 'Retomar en $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Comezar desde o principio';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Onde quedou $name, o punto menos avanzado ao que chegou calquera aquí.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'O punto menos avanzado ao que chegou alguén aquí.';

  @override
  String get watchPartyResumeYours =>
      'Onde o deixaches. Todo o mundo comeza desde aí.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persoas aínda non o comezaron.',
      one: '1 persoa aínda non o comezou.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Volver á sala de espera';

  @override
  String get watchPartyGuestsCanPause =>
      'Os convidados poden reproducir e pausar';

  @override
  String get watchPartyEnd => 'Rematar para todos';

  @override
  String get watchPartyEnded => 'O visionado en grupo rematou.';

  @override
  String get watchPartyStaged => 'Escollido para o visionado en grupo';

  @override
  String watchPartyUpNext(String title) {
    return 'A continuación: $title';
  }

  @override
  String get watchParties => 'SyncPlay activado';

  @override
  String get watchPartyStartWith => 'Iniciar salas compartidas con';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reaccións e votacións. Funciona en Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Propio de Jellyfin. As túas amizades noutras aplicacións de Jellyfin poden unirse.';

  @override
  String get watchPartyServiceNote =>
      'Podes unirte a salas dos dous tipos. Isto só elixe o que inicias.';

  @override
  String get watchPartyDuringParty => 'Durante unha festa';

  @override
  String get watchPartyChatOverlay => 'Mostrar o chat sobre o vídeo';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'As mensaxes novas móstranse durante uns segundos';

  @override
  String get watchPartyAlerts => 'Avisos de sesións en grupo';

  @override
  String get watchPartyAlertsSubtitle =>
      'Avísame cando alguén neste servidor inicie unha';

  @override
  String get watchPartyJoinWithCode => 'Unirse cun código';

  @override
  String get watchPartyOnThisServer => 'Neste servidor';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count neste servidor';
  }

  @override
  String get watchPartyRoomsHint =>
      'Necesitas acceso ao elemento para unirte. A sala péchase cando sae a última persoa.';

  @override
  String get watchPartyRoomsEmpty =>
      'Aquí aparecen as sesións en grupo que podes ver. Tes un código dalguén? Escolle Unirse cun código.';

  @override
  String get watchPartyPasteHint =>
      'Aquí tamén funciona pegar unha ligazón de convite. Nun móbil, a ligazón abre Moonfin directamente na festa.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vendo',
      one: '$count vendo',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Festa de $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Todos controlan';

  @override
  String get watchPartyVotingNow => 'Votando que ver';

  @override
  String get watchPartyNeedsMoonbase =>
      'As sesións en grupo necesitan Moonbase neste servidor';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Pídelle a quen xestione o servidor que instale o complemento Moonbase. En Jellyfin, SyncPlay segue funcionando sen el.';

  @override
  String get watchPartyWrongPin => 'Ese PIN non funcionou. Téntao de novo.';

  @override
  String get watchPartyTooManyTries => 'Demasiados intentos. Agarda un minuto.';

  @override
  String get watchPartyFull => 'Esta sala está chea.';

  @override
  String get watchPartyNoSuchCode => 'Non hai ningunha sala con ese código.';

  @override
  String get watchPartyNoAccess => 'Non tes acceso ao que están vendo.';

  @override
  String get watchPartyRemoved => 'O anfitrión eliminoute da sala.';

  @override
  String get watchPartyYours => 'A túa sesión en grupo';

  @override
  String get watchPartyInviteHint =>
      'Pégaa en calquera chat. Abre unha páxina neste servidor cun botón «Abrir en Moonfin».';

  @override
  String get watchPartySendInvite => 'Envía a invitación';

  @override
  String get watchPartyScanInvite =>
      'Escanea co teu teléfono para obter a ligazón de invitación e envíaa desde aí. Ou simplemente comparte o código.';

  @override
  String get watchPartyStartsTogether =>
      'Reproducir agarda polo reprodutor de todos, 10 segundos como máximo, e despois conta atrás 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sincronizado';

  @override
  String get watchPartyStatusCatchingUp => 'Poñéndose ao día';

  @override
  String get watchPartyStatusBuffering => 'Cargando búfer';

  @override
  String get watchPartyStatusNotWatching => 'Non está vendo';

  @override
  String get watchPartyStatusReady => 'Listo';

  @override
  String get watchPartyStatusJoining => 'Uníndose';

  @override
  String get watchPartyHost => 'Anfitrión';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Agardando polo reprodutor de $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Agardando por $count reprodutores',
      one: 'Agardando por $count reprodutor',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Comezando igualmente en $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Comezando xuntos';

  @override
  String watchPartyToastPaused(String name) {
    return '$name pausou';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name retomou';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name saltou a $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name uniuse';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name saíu';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name cambiou a $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Agora es o anfitrión';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Agora $name é o anfitrión';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Agora todos poden controlar a reprodución';

  @override
  String get watchPartyToastHostControls =>
      'Agora só o anfitrión controla a reprodución';

  @override
  String get watchPartyOnlyHostControls =>
      'Só o anfitrión pode controlar a reprodución.';

  @override
  String get watchPartyToastReconnecting => 'Reconectando ao grupo...';

  @override
  String get watchPartyToastReconnected => 'De volta na sala';

  @override
  String watchPartyToastEnded(String name) {
    return '$name rematou a festa';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Enviar ao grupo';

  @override
  String get watchPartyBackToClose => 'Atrás para pechar';

  @override
  String get watchPartyType => 'Tipo';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Non pode ser';

  @override
  String get watchPartyReplyPausePlease => 'Pausa, por favor';

  @override
  String get watchPartyReplyBrb => 'Agora volvo';

  @override
  String get watchPartyReplyAgain => 'Outra vez!';

  @override
  String get watchPartyReactionLove => 'Encántame';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Uau';

  @override
  String get watchPartyReactionSad => 'Triste';

  @override
  String get watchPartyReactionFire => 'Lume';

  @override
  String get watchPartyReactionPopcorn => 'Flocos de millo';

  @override
  String get watchPartyMakeHost => 'Facer anfitrión';

  @override
  String get watchPartyEveryoneControls =>
      'Todos poden controlar a reprodución';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Calquera pode reproducir, pausar e saltar';

  @override
  String get watchPartyRoomPin => 'PIN da sala';

  @override
  String get watchPartyRoomPinHint => 'Pedir un PIN antes de que alguén se una';

  @override
  String get watchPartyPinDigits => 'De 4 a 8 díxitos';

  @override
  String get watchPartyLeave => 'Saír';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Saír · Organiza $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name iniciou unha sesión en grupo';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count na sala de espera',
      one: '$title · $count na sala de espera',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'É a primeira en Festas de visionado de Inicio';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Este convite é para un servidor que aínda non engadiches, $address. Engádeo e inicia sesión para unirte.';
  }

  @override
  String get disk => 'Disco';

  @override
  String get openInBrowser => 'Abrir no navegador';

  @override
  String get achievementBadges => 'Insignias de logros';

  @override
  String get achievementBadgesSubtitle =>
      'Insignias, rangos e misións que gañas polo que ves';

  @override
  String get achievementsBadges => 'Insignias';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked de $total insignias';
  }

  @override
  String get achievementsUnlockToasts => 'Notificacións de desbloqueo';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Mostrar unha notificación cando desbloquees unha insignia';

  @override
  String get achievementsUnlockedNotification => 'Logro desbloqueado';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logros desbloqueados',
      one: '$count logro desbloqueado',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count máis';
  }

  @override
  String get achievementsQuests => 'Misións';

  @override
  String achievementsQuestCount(int count) {
    return '$count completadas';
  }

  @override
  String get achievementsLeaderboard => 'Clasificación';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Como te comparas con outros usuarios deste servidor';

  @override
  String get achievementsRecap => 'Resumo';

  @override
  String get achievementsRecapSubtitle => 'O que viches recentemente';

  @override
  String get achievementsLibraryCompletion => 'Progreso da biblioteca';

  @override
  String achievementsLibraryCount(int count) {
    return '$count bibliotecas';
  }

  @override
  String achievementsScore(int score) {
    return '$score puntos';
  }

  @override
  String get achievementsScoreLabel => 'Puntuación';

  @override
  String get achievementsTopRank => 'Rango máximo acadado';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points puntos para $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Xeira de $days días';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Mellor: $days días';
  }

  @override
  String get achievementsShowcase => 'Vitrina';

  @override
  String get achievementsUnlocked => 'Desbloqueadas';

  @override
  String get achievementsLocked => 'Bloqueado';

  @override
  String get achievementsNothingHere => 'Aínda non hai nada aquí.';

  @override
  String get achievementsHiddenBadge => 'Logro oculto';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Desbloqueada o $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pts';
  }

  @override
  String get achievementsDailyQuests => 'Diariamente';

  @override
  String get achievementsWeeklyQuests => 'Semanalmente';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Renovar misións diarias';

  @override
  String get achievementsRerollWeekly => 'Renovar misións semanais';

  @override
  String get achievementsRerollOffer => 'Cambiar este conxunto por outro';

  @override
  String get achievementsRerollSpentDaily =>
      'Usado hoxe, volve á medianoite (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Usado esta semana, volve o luns (UTC)';

  @override
  String get achievementsRerollConfirm => 'Queres renovar estas misións?';

  @override
  String get achievementsRerollConfirmBody =>
      'Tes un cambio diario e un semanal, e esta acción gástao.';

  @override
  String get achievementsRerollFailed =>
      'Non se puideron renovar esas misións.';

  @override
  String get achievementsSuggested => 'Suxestións para ver';

  @override
  String get achievementsNoSuggestions =>
      'Non hai nada que suxerir para esta insignia.';

  @override
  String get achievementsProgressLabel => 'Progreso';

  @override
  String get achievementsLoadout => 'Equipamento';

  @override
  String get achievementsLoadoutSubtitle =>
      'Puntos para gastar e os potenciadores que tes';

  @override
  String get achievementsAppearance => 'Aparencia';

  @override
  String get achievementsAppearanceSubtitle =>
      'O avatar e o título do teu perfil';

  @override
  String get achievementsAvatars => 'Avatares';

  @override
  String get achievementsTitles => 'Títulos';

  @override
  String get achievementsEquipped => 'Equipado';

  @override
  String get achievementsOwned => 'En propiedade';

  @override
  String achievementsEarnedAt(int score) {
    return 'Conséguese cunha puntuación total de $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Este servidor non ten avatares nin títulos para usar.';

  @override
  String get achievementsAppearanceFailed =>
      'Non se puido cambiar o aspecto do perfil.';

  @override
  String get achievementsPowerUps => 'Potenciadores';

  @override
  String get achievementsStats => 'Estatísticas';

  @override
  String get achievementsStatsSubtitle =>
      'Os teus récords e o estado do servidor';

  @override
  String get achievementsStatsWatched => 'Visto';

  @override
  String get achievementsStatsBests => 'Mellores marcas';

  @override
  String get achievementsStatsHabits => 'Hábitos';

  @override
  String get achievementsStatsVariety => 'Variedade';

  @override
  String get achievementsStatsServer => 'Este servidor';

  @override
  String get achievementsStatsClock => 'Cando ves contido';

  @override
  String get achievementsStatItems => 'Elementos vistos';

  @override
  String get achievementsStatMovies => 'Películas vistas';

  @override
  String get achievementsStatSeries => 'Series rematadas';

  @override
  String get achievementsStatHours => 'Horas vistas';

  @override
  String get achievementsStatDays => 'Días vendo contido';

  @override
  String get achievementsStatRewatches => 'Veces visto';

  @override
  String get achievementsStatBestWatchStreak => 'Mellor xeira de visualización';

  @override
  String get achievementsStatBestLoginStreak =>
      'Mellor xeira de inicio de sesión';

  @override
  String get achievementsStatMostEpisodes => 'Máis episodios nun día';

  @override
  String get achievementsStatMostMovies => 'Máis películas nun día';

  @override
  String get achievementsStatLongestItem => 'Elemento máis longo';

  @override
  String get achievementsStatBestCombo => 'Mellor combo';

  @override
  String get achievementsStatLateNight => 'Sesións de madrugada';

  @override
  String get achievementsStatEarlyMorning => 'Sesións de madrugada';

  @override
  String get achievementsStatWeekend => 'Sesións de fin de semana';

  @override
  String get achievementsStatDaysSignedIn => 'Días con sesión iniciada';

  @override
  String get achievementsStatLibraries => 'Bibliotecas visitadas';

  @override
  String get achievementsStatGenres => 'Xéneros vistos';

  @override
  String get achievementsStatDecades => 'Décadas vistas';

  @override
  String get achievementsStatCountries => 'Países vistos';

  @override
  String get achievementsStatLanguages => 'Idiomas vistos';

  @override
  String get achievementsStatUsers => 'Usuarios';

  @override
  String get achievementsStatBadgesUnlocked => 'Insignias desbloqueadas';

  @override
  String get achievementsStatScoreEarned => 'Puntos acadados';

  @override
  String get achievementsStatCommonBadge => 'Insignia máis común';

  @override
  String get achievementsActivity => 'Actividade';

  @override
  String get achievementsActivitySubtitle =>
      'O que desbloqueou o servidor ultimamente';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user desbloqueou $badge';
  }

  @override
  String get achievementsShop => 'Tenda';

  @override
  String get achievementsShopSubtitle => 'Gasta puntos en máis potenciadores';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Non hai nada á venda agora mesmo.';

  @override
  String get achievementsBuyConfirm => 'Mercar isto?';

  @override
  String get achievementsBuyConfirmBody =>
      'Descóntase directamente do teu banco de puntos.';

  @override
  String get achievementsBuyFailed => 'Non se puido completar a compra.';

  @override
  String get achievementsScoreBank => 'Saldo de puntos';

  @override
  String get achievementsBoost => 'Potenciador de XP';

  @override
  String get achievementsBoostBody =>
      'Duplica a puntuación durante unha hora. Se o usas de novo, a hora reiníciase.';

  @override
  String get achievementsDoubleCredit => 'Dobre crédito';

  @override
  String get achievementsDoubleCreditBody =>
      'O seguinte que remates conta o dobre para as insignias.';

  @override
  String get achievementsStreakFreeze => 'Conxelador de xeira';

  @override
  String get achievementsStreakFreezeBody =>
      'Cobre un día perdido. Só podes ter 1 en reserva.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tes $count',
      one: 'Tes 1',
      zero: 'Non tes ningún',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'En curso';

  @override
  String get achievementsUsePowerUp => 'Usar este potenciador?';

  @override
  String get achievementsUsePowerUpBody => 'Gástase en canto confirmes.';

  @override
  String get achievementsPowerUpFailed => 'Non se puido usar ese potenciador.';

  @override
  String get achievementsHours => 'Horas';

  @override
  String get achievementsStreak => 'Xeira';

  @override
  String get achievementsPeriodWeek => 'Semana';

  @override
  String get achievementsPeriodMonth => 'Mes';

  @override
  String get achievementsPeriodYear => 'Ano';

  @override
  String achievementsDaysWatched(int count) {
    return '$count días vendo contido';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count insignias gañadas';
  }

  @override
  String get achievementsTopDirectors => 'Directores máis vistos';

  @override
  String get achievementsTopActors => 'Actores máis vistos';

  @override
  String get achievementsLoadFailed => 'Non se puideron cargar os teus logros.';

  @override
  String get friends => 'Amigos';

  @override
  String get friendsSubtitle =>
      'Consulta quen está en liña e conversa coa xente deste servidor';

  @override
  String get friendsShowButton => 'Mostrar o botón de amigos';

  @override
  String get friendsShowButtonSubtitle =>
      'Amigos e chat do complemento Achievement Badges';

  @override
  String get friendsMessages => 'Mensaxes';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensaxes sen ler',
      one: '1 mensaxe sen ler',
      zero: 'Ningunha mensaxe sen ler',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Solicitudes de amizade';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agardando por ti',
      one: '1 agardando por ti',
      zero: 'Nada agardando',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Engadir amigos';

  @override
  String get friendsAddSubtitle => 'Buscar persoas neste servidor';

  @override
  String get friendsPrivacy => 'Privacidade';

  @override
  String get friendsPrivacySubtitle => 'O que poden ver os teus amigos';

  @override
  String get friendsOnline => 'En liña';

  @override
  String get friendsOffline => 'Sen conexión';

  @override
  String get friendsNone =>
      'Aínda non tes amigos. Engade persoas deste servidor para velas aquí.';

  @override
  String friendsWatching(String title) {
    return 'Vendo $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Viu por última vez $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Última conexión $time';
  }

  @override
  String get friendsLoadFailed =>
      'Non se puido cargar isto. Comproba a túa conexión e téntao de novo.';

  @override
  String get friendsActionFailed =>
      'Iso non funcionou. Téntao de novo nun intre.';

  @override
  String get friendsIncoming => 'Agardando por ti';

  @override
  String get friendsOutgoing => 'Enviadas por ti';

  @override
  String get friendsNoRequests => 'Non hai solicitudes de amizade.';

  @override
  String get friendsAccept => 'Aceptar';

  @override
  String get friendsDecline => 'Declinar';

  @override
  String get friendsCancelRequest => 'Cancelar solicitude';

  @override
  String friendsRequestFrom(String name) {
    return '$name quere facer amizade contigo';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Retirar a solicitude que lle enviaches a $name?';
  }

  @override
  String get friendsSearchHint => 'Buscar persoas';

  @override
  String get friendsNoMatches => 'Ninguén coincide con ese nome.';

  @override
  String friendsRequestSent(String name) {
    return 'Solicitude enviada a $name';
  }

  @override
  String get friendsSendRequest => 'Engadir como amigo';

  @override
  String get friendsSendMessage => 'Enviar mensaxe';

  @override
  String friendsOpenItem(String title) {
    return 'Abrir $title';
  }

  @override
  String get friendsRemove => 'Quitar amigo';

  @override
  String friendsRemoveBody(String name) {
    return 'Queres quitar a $name dos teus amigos? Podes volver engadilo máis tarde.';
  }

  @override
  String get friendsBlock => 'Bloquear';

  @override
  String get friendsUnblock => 'Desbloquear';

  @override
  String friendsBlockBody(String name) {
    return 'Bloquear a $name? Non poderedes enviarvos mensaxes directas. Os chats de grupo que compartides seguirán abertos.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Desbloquear a $name?';
  }

  @override
  String get friendsBlocked => 'Usuarios bloqueados';

  @override
  String friendsProfileHidden(String name) {
    return '$name mantén o seu perfil privado.';
  }

  @override
  String get friendsAppearOffline => 'Aparecer sen conexión';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Os teus amigos sempre te ven sen conexión';

  @override
  String get friendsHideNowPlaying => 'Ocultar o que estou vendo';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Os teus amigos aínda te ven en liña, pero non o que está en reprodución';

  @override
  String get friendsHideLastWatched => 'Ocultar o último que vin';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Os teus amigos non verán o último que viches mentres estás sen conexión';

  @override
  String get friendsMessageNotifications => 'Notificacións de mensaxes';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Mostrar un báner cando un amigo che envíe unha mensaxe';

  @override
  String get friendsMuteDuringPlayback => 'Silenciar durante a reprodución';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Sen báneres de mensaxes mentres se reproduce un vídeo ou se xoga';

  @override
  String get friendsSaveFailed => 'Non se puideron gardar os teus axustes.';

  @override
  String get chatNew => 'Nova mensaxe';

  @override
  String get chatNewSubtitle => 'Iniciar unha conversa cun amigo';

  @override
  String get chatNewGroup => 'Novo grupo';

  @override
  String get chatNewGroupSubtitle => 'Conversa con varios amigos á vez';

  @override
  String get chatNone => 'Aínda non hai mensaxes.';

  @override
  String get chatYou => 'Ti';

  @override
  String chatYouSaid(String text) {
    return 'Ti: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Buscar emojis';

  @override
  String get chatNoRecentEmoji => 'Non hai emojis recentes';

  @override
  String get chatViewPhoto => 'Ver foto';

  @override
  String get chatHint => 'Escribe unha mensaxe';

  @override
  String get chatAttach => 'Enviar unha foto';

  @override
  String get chatEdited => 'editada';

  @override
  String get chatSeen => 'Visto';

  @override
  String get chatSent => 'Enviado';

  @override
  String get chatEditing => 'Editando mensaxe';

  @override
  String get chatMessageOptions => 'Opcións da mensaxe';

  @override
  String get chatDeleteBody => 'Eliminar esta mensaxe para todos?';

  @override
  String get chatClear => 'Limpar conversa';

  @override
  String get chatClearBody =>
      'Eliminar todas as mensaxes deste chat para todos os participantes?';

  @override
  String get chatGroupInfo => 'Información do grupo';

  @override
  String get chatGroupName => 'Nome do grupo';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membros',
      one: '1 membro',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Propietario';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Facer administrador';

  @override
  String get chatRemoveAdmin => 'Quitar como administrador';

  @override
  String get chatRemoveMember => 'Quitar do grupo';

  @override
  String get chatAddMember => 'Engadir persoas';

  @override
  String get chatNobodyToAdd => 'Non queda ninguén por engadir.';

  @override
  String get chatLeave => 'Deixa o grupo';

  @override
  String get chatLeaveBody =>
      'Queres saír deste grupo? Alguén terá que volver engadirte para que poidas regresar.';

  @override
  String get chatCreate => 'Crear grupo';

  @override
  String get chatPickMembers => 'Escolle polo menos dous amigos';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nova mensaxe de $name';
  }

  @override
  String get chatImageTooLarge => 'Esa imaxe supera os 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Só se poden enviar imaxes PNG, JPEG, GIF e WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'O navegador incrustado non está dispoñible nesta plataforma.';

  @override
  String get adminRestartServerConfirmation =>
      'Seguro que queres reiniciar o servidor?';

  @override
  String get adminShutdownServerConfirmation =>
      'Seguro que queres apagar o servidor? Terás que reinicialo manualmente.';

  @override
  String get internal => 'Interno';

  @override
  String get idle => 'Inactivo';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Non se atopou ningún usuario';

  @override
  String get adminNoUsersMatchSearch => 'Ningún usuario coincide coa túa busca';

  @override
  String get adminNoDevicesFound => 'Non se atopou ningún dispositivo';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ningún dispositivo coincide cos filtros actuais';

  @override
  String get remoteAccess => 'Acceso remoto';

  @override
  String get localOnly => 'Só local';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Produciuse un erro ao cargar a analítica multimedia';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analítica combinada de todas as bibliotecas multimedia.';

  @override
  String get analyticsTopArtists => 'Artistas principais';

  @override
  String get analyticsTopAuthors => 'Autores principais';

  @override
  String get analyticsTopContributors => 'Colaboradores principais';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotecas',
      one: '1 biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Aínda non hai totais de contido indexado para esta selección.';

  @override
  String get analyticsLibraryDetails => 'Detalles da biblioteca';

  @override
  String get analyticsLibraryBreakdown => 'Distribución por biblioteca';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Non hai ningunha biblioteca dispoñible.';

  @override
  String get analyticsLibraryShare => 'Proporción de elementos por biblioteca';

  @override
  String get analyticsTopRating => 'Valoración máis común';

  @override
  String get analyticsTypicalRuntime => 'Duración habitual';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% dos elementos';
  }

  @override
  String get adminServerAdministrationTitle => 'Administración do servidor';

  @override
  String get adminServerPathData => 'Datos';

  @override
  String get adminServerPathImageCache => 'Caché de imaxes';

  @override
  String get adminServerPathCache => 'Caché';

  @override
  String get adminServerPathLogs => 'Rexistros';

  @override
  String get adminServerPathMetadata => 'Metadatos';

  @override
  String get adminServerPathTranscode => 'Transcodificación';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Este servidor non devolveu ningún camiño.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% usado';
  }

  @override
  String get userActivity => 'Actividade dos usuarios';

  @override
  String get systemEvents => 'Eventos do sistema';

  @override
  String get needsAttention => 'Precisa atención';

  @override
  String get homeVideos => 'Vídeos caseiros';

  @override
  String get mixedContent => 'Contido mixto';

  @override
  String get homeVideosAndPhotos => 'Vídeos caseiros e fotos';

  @override
  String get mixedMoviesAndShows => 'Películas e series mixtas';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Non se atopou ningunha gravación';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Non se atoparon páxinas de imaxe no arquivo .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Fallou o renderizador incrustado ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Fallou o renderizador de EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Falta o ficheiro local para o lector: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status ao abrir os datos do libro desde $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Non hai ningún punto final de libro lexible dispoñible';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Formato de arquivo de banda deseñada non admitido: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'O complemento de extracción de CBR non está dispoñible nesta plataforma.';

  @override
  String get failedToExtractCbrArchive =>
      'Produciuse un erro ao extraer o arquivo .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'A extracción de CB7 non está dispoñible nesta plataforma.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'O complemento de extracción de CB7 non está dispoñible nesta plataforma.';

  @override
  String get autoHdrSwitching => 'Cambio automático a HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Activa automaticamente o HDR na reprodución de vídeo HDR e restaura o modo de pantalla ao saír.';

  @override
  String get whenFullscreen => 'En pantalla completa';

  @override
  String get changeArtwork => 'Cambiar a ilustración';

  @override
  String get missing => 'Falta';

  @override
  String get clearAllArtworkButton => 'Limpar todas as ilustracións?';

  @override
  String get clearAllArtworkWarning =>
      'Seguro que queres limpar todas as ilustracións descargadas?';

  @override
  String get confirmClear => 'Confirmar a limpeza';

  @override
  String confirmClearMessage(String itemType) {
    return 'Seguro que queres limpar esta imaxe ($itemType)?';
  }

  @override
  String get uploadButton => 'Cargar?';

  @override
  String get resolutionLabel => 'Resolución: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Mostrar só as ilustracións no idioma da interface';

  @override
  String get confirmClearAll => 'Confirmar a limpeza de todo';

  @override
  String get imageUploadSuccess => 'A imaxe cargouse correctamente!';

  @override
  String imageUploadFailed(String error) {
    return 'Produciuse un erro ao cargar a imaxe: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Produciuse un erro ao definir a imaxe: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Produciuse un erro ao eliminar a imaxe: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Produciuse un erro ao limpar todas as ilustracións: $error';
  }

  @override
  String get yes => 'Si';

  @override
  String get posterCategory => 'Cartel';

  @override
  String get backdropsCategory => 'Fondos';

  @override
  String get bannerCategory => 'Báner';

  @override
  String get logoCategory => 'Logotipo';

  @override
  String get thumbnailCategory => 'Miniatura';

  @override
  String get artCategory => 'Arte';

  @override
  String get discArtCategory => 'Arte do disco';

  @override
  String get screenshotCategory => 'Captura de pantalla';

  @override
  String get boxCoverCategory => 'Portada da caixa';

  @override
  String get boxRearCoverCategory => 'Contraportada da caixa';

  @override
  String get menuArtCategory => 'Arte do menú';

  @override
  String get confirmItemPoster => 'cartel';

  @override
  String get confirmItemBackdrop => 'fondo';

  @override
  String get confirmItemBanner => 'báner';

  @override
  String get confirmItemLogo => 'logotipo';

  @override
  String get confirmItemThumbnail => 'miniatura';

  @override
  String get confirmItemArt => 'arte';

  @override
  String get confirmItemDiscArt => 'arte do disco';

  @override
  String get confirmItemScreenshot => 'captura de pantalla';

  @override
  String get confirmItemBoxCover => 'portada da caixa';

  @override
  String get confirmItemBoxRearCover => 'contraportada da caixa';

  @override
  String get confirmItemMenuArt => 'arte do menú';

  @override
  String get resolutionAll => 'Todas';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Media (720p)';

  @override
  String get resolutionLow => 'Baixa (<720p)';

  @override
  String get sources => 'Fontes';

  @override
  String get audiobookChapters => 'Capítulos';

  @override
  String get audiobookBookmarks => 'Marcadores';

  @override
  String get audiobookNotes => 'Notas';

  @override
  String get audiobookQueue => 'Cola';

  @override
  String get audiobookTimeline => 'Cronoloxía';

  @override
  String get audiobookTimelineEmpty => 'A cronoloxía está baleira';

  @override
  String get audiobookFocusedTimeline => 'Cronoloxía enfocada';

  @override
  String get audiobookFullTimeline => 'Liña temporal completa';

  @override
  String get audiobookExportBookmarks => 'Exportar os marcadores';

  @override
  String get audiobookExportNotes => 'Exportar as notas';

  @override
  String get audiobookExportAll => 'Exportar todo';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exportouse a $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Fallou a exportación: $error';
  }

  @override
  String get audiobookLyrics => 'Letras';

  @override
  String get audiobookAddBookmark => 'Engadir un marcador';

  @override
  String get audiobookAddNote => 'Engadir unha nota';

  @override
  String get audiobookEditNote => 'Editar a nota';

  @override
  String get audiobookNoteHint => 'Escribe unha nota para este momento';

  @override
  String get audiobookSleepTimer => 'Temporizador de sono';

  @override
  String get audiobookSleepOff => 'Desactivado';

  @override
  String get audiobookSleepEndOfChapter => 'Fin do capítulo';

  @override
  String get audiobookSleepCustom => 'Personalizado';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Quedan $remaining';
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
  String get audiobookPlaybackSpeed => 'Velocidade de reprodución';

  @override
  String get audiobookRemainingTime => 'Restante';

  @override
  String get audiobookElapsedTime => 'Transcorrido';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Atrás ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Adiante ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Capítulo anterior';

  @override
  String get audiobookNextChapter => 'Capítulo seguinte';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Capítulo $current de $total';
  }

  @override
  String get audiobookNoChapters => 'Non hai capítulos';

  @override
  String get audiobookNoBookmarks => 'Aínda non hai marcadores';

  @override
  String get audiobookNoNotes => 'Aínda non hai notas';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Marcador engadido en $position';
  }

  @override
  String get audiobookSpeedReset => 'Restablecer a 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Gardar';

  @override
  String get audiobookCancel => 'Cancelar';

  @override
  String get audiobookDelete => 'Eliminar';

  @override
  String get subtitlePreferencesDescription =>
      'Cambia os modos de subtítulos, os idiomas predeterminados, a aparencia e as opcións de renderización.';

  @override
  String get subtitleRendering => 'Renderización dos subtítulos';

  @override
  String get displayOptions => 'Opcións de visualización';

  @override
  String get releaseDateAscending => 'Data de lanzamento (ascendente)';

  @override
  String get releaseDateDescending => 'Data de lanzamento (descendente)';

  @override
  String get groupContributions => 'Agrupar as contribucións';

  @override
  String get groupMultipleRoles => 'Agrupar múltiples roles';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Aviso de acceso de escritura á biblioteca';

  @override
  String get libraryWriteAccessHowToFix => 'Como solucionalo:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Concede permisos de escritura ao usuario do servizo Jellyfin (p. ex., jellyfin ou o PUID/PGID de Docker) para os cartafoles da túa biblioteca multimedia no servidor.\n\n2. Ou ben vai ao panel de control de Jellyfin -> Bibliotecas, edita esta biblioteca e desactiva \'Gardar as ilustracións nos cartafoles multimedia\' para almacenalas na base de datos interna de Jellyfin.';

  @override
  String get dismiss => 'Descartar';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'A túa biblioteca \"$libraryName\" está configurada para gardar as ilustracións directamente nos cartafoles multimedia (\'Gardar as ilustracións nos cartafoles multimedia\' está activado). Non obstante, Jellyfin comprobou o acceso de escritura e non ten permiso para escribir ficheiros neste directorio:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Semella que Jellyfin non puido actualizar a ilustración. A túa biblioteca está configurada para gardar as ilustracións directamente nos cartafoles multimedia (\'Gardar as ilustracións nos cartafoles multimedia\' está activado). Este erro adoita producirse cando o proceso do servidor Jellyfin non ten permiso para escribir ficheiros nos teus directorios multimedia.';

  @override
  String get replay => 'Reproducir de novo';

  @override
  String get fileInformation => 'Información do ficheiro';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Tamaño: $size  •  Formato: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Data en que se engadiu: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Mostrar todas as pistas de audio ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Mostrar todas as pistas de subtítulos ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Comprobando a capacidade de reprodución directa...';

  @override
  String get directPlayCapabilityLabel => 'Capacidade de reprodución directa: ';

  @override
  String get forced => 'Forzado';

  @override
  String get transcodeContainerNotSupported =>
      'O reprodutor non admite o formato do contedor.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'O códec de vídeo non é compatible.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'O códec de audio non é compatible.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'O formato dos subtítulos non é compatible (require incrustalos no vídeo).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'O perfil de audio non é compatible.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'O perfil de vídeo non é compatible.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'O nivel de vídeo non é compatible.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Este dispositivo non admite a resolución do vídeo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'A profundidade de bits do vídeo non é compatible.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'A velocidade de fotogramas do vídeo non é compatible.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'A taxa de bits do ficheiro supera o límite de transmisión do reprodutor.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'A taxa de bits do vídeo supera o límite de transmisión.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'A taxa de bits do audio supera o límite de transmisión.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'O número de canles de audio non é compatible.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'O códec de audio ($codec) non é compatible directamente.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Consello: se o teu receptor de audio ou barra de son admite $codec, activa Paso directo de audio nos axustes de audio.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'O número de canles de audio (${channels}ch) supera o límite do reprodutor.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Consello: axusta \'Canles de audio máximas\' ou a mestura multicanle nos axustes de audio.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Os subtítulos ASS/SSA requiren transcodificación porque a reprodución directa está desactivada.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Consello: activa \'Reprodución directa de ASS/SSA\' nos axustes de reprodución para reproducir directamente sen transcodificar.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Os subtítulos PGS requiren transcodificación porque a reprodución directa está desactivada.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Consello: activa \'Reprodución directa de PGS\' nos axustes de reprodución para reproducir directamente sen transcodificar.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'O formato de subtítulos ($codec) non é compatible directamente e debe incrustarse.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'A taxa de bits do ficheiro ($fileBitrate) supera o límite de transmisión configurado ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'A taxa de bits do ficheiro ($fileBitrate) supera o límite de transmisión configurado no servidor ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Consello: aumenta \'Taxa de bits máxima de transmisión\' nos axustes de reprodución para permitir a transmisión directa.';

  @override
  String get transcodeResolutionHint =>
      'Consello: aumenta \'Resolución máxima\' nos axustes de reprodución para permitir a transmisión directa.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Esta pantalla non admite o rango dinámico de vídeo (p. ex., Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'A reprodución directa da capa de mellora de Dolby Vision perfil 7 está desactivada.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Consello: activa \'Reprodución directa de Dolby Vision perfil 7\' nos axustes de reprodución se a túa pantalla o admite.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Prefírese a transcodificación como alternativa para Dolby Vision segundo os axustes do usuario.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Consello: establece \'Alternativa para Dolby Vision\' en \'Reproducir como HDR10\' nos axustes de reprodución para evitar a transcodificación.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'A pantalla conectada non indica compatibilidade con HDR nin con Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'A pantalla conectada non ten a compatibilidade con HDR10 necesaria para a alternativa de Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'A frecuencia de mostraxe do audio non é compatible.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'A profundidade de bits do audio non é compatible.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Os fotogramas de referencia de vídeo superan os límites do reprodutor.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'O vídeo anamórfico non é compatible.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Non se admite vídeo entrelazado.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'A pista de audio secundaria require transcodificación.';

  @override
  String get transcodeDirectPlayError =>
      'A reprodución directa non é compatible con este formato multimedia.';

  @override
  String get sortServerOrder => 'Orde do servidor';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortReleaseAscending => 'Orde de lanzamento (ascendente)';

  @override
  String get sortReleaseDescending => 'Orde de lanzamento (descendente)';

  @override
  String get sortCustomDragDrop => 'Personalizado (arrastrar e soltar)';

  @override
  String sortCurrent(String option) {
    return 'Orde: $option';
  }

  @override
  String get playlistSortOptions =>
      'Opcións de ordenación da lista de reprodución';

  @override
  String playlistSortPill(String sort) {
    return 'Orde: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtro: $filter';
  }

  @override
  String get resetSort => 'Restablecer a ordenación';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Ver de novo T$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Ver de novo a lista de reprodución';

  @override
  String get noSubtitlesFound => 'Non se atoparon subtítulos.';

  @override
  String get adminControls => 'Controis de administración';

  @override
  String get impellerRendering => 'Motor de renderización (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller é o renderizador de GPU moderno de Flutter, para animacións máis fluídas e menos interrupcións. Nalgúns descodificadores de TV e GPU antigas pode provocar defectos visuais ou vídeo en negro; desactívao se os detectas. Automático escolle o mellor valor predeterminado para o teu dispositivo. Reinicia Moonfin para aplicalo.';

  @override
  String get impellerAuto => 'Automático';

  @override
  String get impellerOn => 'Activado';

  @override
  String get impellerOff => 'Desactivado';

  @override
  String get impellerRestartTitle => 'Cómpre reiniciar';

  @override
  String get impellerRestartMessage =>
      'Moonfin ten que reiniciarse para cambiar o motor de renderización. Pecha a aplicación agora e ábrea de novo para aplicalo.';

  @override
  String get impellerCloseNow => 'Pechar a aplicación agora';

  @override
  String get adminRefreshLibrary => 'Actualizar a biblioteca';

  @override
  String get adminRefreshAllLibraries => 'Actualizar todas as bibliotecas';

  @override
  String get adminRepoSortDateOldest =>
      'Data de engadido (máis antigas primeiro)';

  @override
  String get adminRepoSortDateNewest =>
      'Data de engadido (máis recentes primeiro)';

  @override
  String get adminRepoSortNameAsc => 'Alfabético (A a Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabético (Z a A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Cargando a analítica do servidor... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Igual que a orixe';

  @override
  String get imdbTop250Movies => 'Top 250 películas de IMDb';

  @override
  String get imdbTop250TvShows => 'Top 250 series de TV de IMDb';

  @override
  String get imdbMostPopularMovies => 'Películas máis populares de IMDb';

  @override
  String get imdbMostPopularTvShows => 'Series de TV máis populares de IMDb';

  @override
  String get imdbLowestRatedMovies => 'Películas peor valoradas de IMDb';

  @override
  String get imdbTopEnglishMovies => 'Mellores películas en inglés de IMDb';

  @override
  String get addToWatchlist => 'Engadir á lista de seguimento';

  @override
  String get removeFromWatchlist => 'Quitar da lista de seguimento';

  @override
  String get watchlistUpdateFailed =>
      'Non se puido actualizar a lista de seguimento';

  @override
  String get adminSearchParameters => 'Parámetros de busca';

  @override
  String get adminCurrentMetadata => 'Metadatos actuais';

  @override
  String get adminLabelYear => 'Ano';

  @override
  String get adminReplaceImages => 'Substituír as imaxes existentes';

  @override
  String get adminBackToSearch => 'Volver aos criterios de busca';

  @override
  String get grouping => 'Agrupación';

  @override
  String get groupByType => 'Agrupar por tipo';

  @override
  String get playlistTypes => 'Tipos de listas de reprodución';

  @override
  String get playlistTypeVideo => 'Vídeo';

  @override
  String get playlistTypeMusicVideo => 'Vídeo musical';

  @override
  String get playlistTypeAudio => 'Audio (música)';

  @override
  String get playlistTypeAudiobook => 'Audiolibro';

  @override
  String get playlistTypeBook => 'Libro';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Mixto';

  @override
  String get videoPlaylistsSection => 'Listas de reprodución de vídeo';

  @override
  String get musicVideoPlaylistsSection =>
      'Listas de reprodución de videoclips';

  @override
  String get audioPlaylistsSection => 'Listas de reprodución de audio';

  @override
  String get audiobookPlaylistsSection =>
      'Listas de reprodución de audiolibros';

  @override
  String get bookPlaylistsSection => 'Listas de reprodución de libros';

  @override
  String get photoPlaylistsSection => 'Listas de reprodución de fotos';

  @override
  String get mixedPlaylistsSection => 'Listas de reprodución mixtas';

  @override
  String get currentTime => 'Hora actual';

  @override
  String get playbackTimeDisplay => 'Tempo da barra de progreso';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Escolle que etiquetas de tempo aparecen arredor da barra de progreso de reprodución.';

  @override
  String get playbackTimeTotal => 'Duración total';

  @override
  String get playbackTimeRemaining => 'Tempo restante';

  @override
  String get playbackTimeEndsAt => 'Remata ás';

  @override
  String get playbackTimeElapsed => 'Tempo transcorrido';

  @override
  String get playbackTimeVideoSection => 'Reprodutor de vídeo';

  @override
  String get playbackTimeMusicSection => 'Reprodutor de música';

  @override
  String get playbackTimeSlotDescription =>
      'Escolle o que se mostra aquí ou ocúltao.';

  @override
  String get playbackTimeAboveBarLeft => 'Enriba da barra, esquerda';

  @override
  String get playbackTimeAboveBarCenter => 'Enriba da barra, centro';

  @override
  String get playbackTimeAboveBarRight => 'Enriba da barra, dereita';

  @override
  String get playbackTimeBelowBarLeft => 'Debaixo da barra, esquerda';

  @override
  String get playbackTimeBelowBarCenter => 'Debaixo da barra, centro';

  @override
  String get playbackTimeBelowBarRight => 'Debaixo da barra, dereita';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Escolle o que se mostra á dereita da barra de progreso da música.';

  @override
  String get groupByTitle => 'Agrupar por';

  @override
  String get groupByDecade => 'Década (ano)';

  @override
  String get groupByParentalRating => 'Clasificación por idade';

  @override
  String get groupByStudio => 'Estudio';

  @override
  String get showAlphabeticalFilters => 'Mostrar o alfabeto';

  @override
  String get libraryFolderView => 'Vista por cartafoles';

  @override
  String get personalRatingStyle => 'Estilo da valoración persoal';

  @override
  String get personalRatingThumbs => 'Gústame / non me gusta';

  @override
  String get personalRatingStars => '5 estrelas';

  @override
  String get personalRatingNumeric => 'Puntuación numérica sobre 10';

  @override
  String get personalRatingIntervals => 'Intervalos de valoración';

  @override
  String get personalRatingIntervalWhole => 'Enteiro (1)';

  @override
  String get personalRatingIntervalHalf => 'Medio (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Cuarto (0,25)';

  @override
  String get rate => 'Valorar';

  @override
  String get like => 'Gústame';

  @override
  String get dislike => 'Non me gusta';

  @override
  String get personalRatingClear => 'Eliminar valoración';

  @override
  String get personalRatingRated => 'Valorado';

  @override
  String get personalRatingMine => 'A miña valoración';

  @override
  String get personalRatingSaveFailed => 'Non se puido gardar a valoración';

  @override
  String get increase => 'Aumentar';

  @override
  String get decrease => 'Diminuír';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'En curso';

  @override
  String get filterUnreleased => 'Sen estrear';

  @override
  String get filterTrailers => 'Tráilers';

  @override
  String get filterExtras => 'Extras';

  @override
  String get filterThemeSongs => 'Música de fondo';

  @override
  String get filterThemeVideos => 'Vídeos de fondo';

  @override
  String get source => 'Orixe';

  @override
  String get years => 'Anos';

  @override
  String get audioLanguage => 'Idioma do audio';

  @override
  String get subtitleLanguage => 'Idioma dos subtítulos';

  @override
  String get clearFilters => 'Limpar filtros';

  @override
  String get seerrShortcutsRow => 'Explorar en Seerr';

  @override
  String get seerrReleased => 'Estrea';

  @override
  String get seerrMinRating => 'Valoración mínima';

  @override
  String get seerrMinVotes => 'Votos mínimos';

  @override
  String get seerrOriginalLanguage => 'Lingua orixinal';

  @override
  String get seerrRuntime => 'Tempo de execución';

  @override
  String get seerrStatusReturning => 'En emisión';

  @override
  String get seerrStatusPlanned => 'Planificado';

  @override
  String get seerrStatusInProduction => 'En produción';

  @override
  String get seerrStatusCanceled => 'Cancelado';

  @override
  String get seerrStatusPilot => 'Piloto';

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
  String get subtitleHdrSeparate => 'Estilo HDR independente';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'O branco é moito máis brillante en HDR que en SDR, así que un estilo máis tenue aquí evita o deslumbramento';

  @override
  String get subtitleBold => 'Texto en negra';

  @override
  String get subtitleStrokeWidth => 'Grosor do contorno do texto';

  @override
  String get subtitleFont => 'Tipo de letra';

  @override
  String get subtitleFontDescription =>
      'Os tipos de letra descárganse de Google Fonts a primeira vez que os escolles';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Non se puido descargar $font';
  }

  @override
  String get subtitleShadow => 'Sombra do texto';

  @override
  String get subtitleShadowIntensity => 'Intensidade da sombra';

  @override
  String get subtitleShadowOffset => 'Desprazamento da sombra';

  @override
  String get subtitleShadowBlur => 'Desenfoque da sombra';

  @override
  String get scrollSensitivity => 'Sensibilidade de desprazamento';

  @override
  String get scrollSensitivitySubtitle =>
      'Distancia que despraza cada paso da roda do rato';

  @override
  String get mediaDetailsAndSpoilers => 'Detalles multimedia e spoilers';

  @override
  String get openTrailersExternally =>
      'Abrir tráilers nunha aplicación externa';

  @override
  String get openTrailersExternallySubtitle =>
      'Os tráilers ábrense na aplicación de YouTube ou no navegador no canto do reprodutor integrado';

  @override
  String get hideDetailsMediaDescription => 'Ocultar descrición do contido';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Oculta o texto descritivo da película ou do episodio.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Alternar visibilidade das descricións multimedia';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Ocultar as descricións multimedia en varias páxinas de detalles.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Visibilidade das descricións multimedia';

  @override
  String get hideMediaDescriptionMovie => 'Páxinas de películas';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Ocultar as descricións nas páxinas de detalles das películas';

  @override
  String get hideMediaDescriptionShow => 'Páxinas de series';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Ocultar as descricións nas páxinas de detalles das series de TV';

  @override
  String get hideMediaDescriptionSeason => 'Páxinas de tempadas';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Ocultar as descricións nas páxinas de detalles das tempadas';

  @override
  String get hideMediaDescriptionEpisode => 'Páxinas de episodios';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Ocultar as descricións nas páxinas de detalles dos episodios, nas listas de episodios da tempada e no panel do reprodutor';

  @override
  String get hideMediaDescriptionBoxSet => 'Páxinas de coleccións';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Ocultar as descricións nas páxinas de coleccións e cofres';

  @override
  String get detailUseSeriesThumbnails => 'Usar miniaturas da serie';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Substituír todas as miniaturas na páxina de detalles clásica pola miniatura da serie';

  @override
  String get minimalistEpisodeDetails => 'Detalles de episodio en Minimalista';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Mostra a descrición, a duración e o progreso de cada episodio nas tarxetas de episodio do estilo Minimalista.';

  @override
  String get hideHomeMediaDescription => 'Ocultar descrición do contido';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Oculta o texto descritivo da película ou do episodio.';

  @override
  String get hideHomeWatchProgress => 'Ocultar o progreso de reprodución';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Oculta a barra de progreso nos pósteres que xa comezaches a ver.';

  @override
  String get hideHomeUnwatchedCount => 'Ocultar contador de non vistos';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Oculta a insignia que indica cantos episodios quedan por ver.';

  @override
  String get continueWatchingAndNextUpHeader => 'Seguir vendo e A continuación';

  @override
  String get setupSkip => 'Omitir configuración';

  @override
  String get setupNavbarQuestion => 'Onde debería ir a navegación?';

  @override
  String get setupMediaBarQuestion =>
      'Como queres que se vexa a parte superior da pantalla de inicio?';

  @override
  String get setupHomeRowsQuestion => 'Como queres que se vexan as filas?';

  @override
  String get setupDetailQuestion =>
      'Como queres que se vexa unha película ou serie ao abrila?';

  @override
  String get setupTourQuestion => 'Xa está todo listo. Aquí tes que máis hai.';

  @override
  String get setupPlaybackLanguages => 'Idiomas de reprodución';

  @override
  String get setupOptional => 'Opcional';

  @override
  String get setupStyleClassic => 'Clásico';

  @override
  String get setupStyleModern => 'Moderno';

  @override
  String get setupRowsClassicHint => 'Compacto. Máis filas na pantalla á vez.';

  @override
  String get setupRowsModernHint =>
      'Tarxetas máis grandes cos títulos debaixo.';

  @override
  String get setupRowsCarouselHint =>
      'Pósteres cun panel de detalles grande debaixo.';

  @override
  String get setupDetailClassicHint => 'Todo centrado nunha soa columna.';

  @override
  String get setupDetailModernHint =>
      'Cinematográfico, con lapelas para o elenco e os extras.';

  @override
  String get setupStyleSpotlight => 'Destaque';

  @override
  String get setupDetailSpotlightHint =>
      'Imaxe principal primeiro, con tarxetas emerxentes para o elenco e os extras.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'A pantalla completa, con seccións en vertical en lugar de lapelas.';

  @override
  String get setupStyleMinimalist => 'Minimalista';

  @override
  String get setupDetailMinimalistHint =>
      'Imaxes, un botón de reprodución e os episodios.';

  @override
  String get setupStyleStage => 'Escenario';

  @override
  String get setupDetailStageHint =>
      'O póster en primeiro plano, co botón de reproducir debaixo e os detalles ao lado.';

  @override
  String get setupStylePremiere => 'Estrea';

  @override
  String get setupDetailPremiereHint =>
      'O título centrado sobre un fondo a pantalla completa, co resto da información máis abaixo.';

  @override
  String get setupStyleQuickLook => 'Vista rápida';

  @override
  String get setupDetailQuickLookHint =>
      'Un panel sobre a pantalla na que estabas, co botón de reproducir e o básico, e a páxina completa a un botón.';

  @override
  String get setupStyleFrost => 'Xeada';

  @override
  String get setupDetailFrostHint =>
      'O título nunha xanela de cristal sobre a súa imaxe desenfocada, con pestanas baixo os botóns.';

  @override
  String get setupStyleMarquee => 'Marquesiña';

  @override
  String get setupDetailMarqueeHint =>
      'Pestanas iluminadas sobre o título, unha entrada para reproducir e cada parte da páxina na súa propia pestana.';

  @override
  String get marqueeNowShowing => 'En carteleira';

  @override
  String get marqueeDirectorsWriters => 'Directores e guionistas';

  @override
  String get marqueePartOf => 'Parte de';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Reprodución directa neste dispositivo';

  @override
  String get marqueeEpisodeDetails => 'Detalles do episodio';

  @override
  String get marqueeOpenSeason => 'Abrir tempada';

  @override
  String get marqueeNowReading => 'Lendo agora';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, libro $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Capítulo $number de $count';
  }

  @override
  String get marqueePerson => 'Persoa';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count títulos',
      one: 'En 1 título',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Proximamente';

  @override
  String get marqueeNotInLibrary => 'Non está na túa biblioteca';

  @override
  String marqueeRequestedOn(String date) {
    return 'Solicitado o $date';
  }

  @override
  String get marqueeArtist => 'Artista';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmes',
      one: '1 filme',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position de $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count na túa biblioteca';
  }

  @override
  String get marqueeDirectPlayNo => 'Transcodificación neste dispositivo';

  @override
  String get setupNavbarStyleQuestion =>
      'Como queres que se vexa a barra inferior?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Como queres que se vexa a barra superior?';

  @override
  String get setupSidebarStyleQuestion =>
      'Como queres que se vexa a barra lateral?';

  @override
  String get setupNavbarStyleDockHint =>
      'Unha cápsula flotante con etiquetas debaixo de cada pestana.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Buscar ten o seu propio botón e a barra encóllese mentres te desprazas.';

  @override
  String get setupNavbarStyleStripHint =>
      'Unha barra de ancho completo ao longo do bordo inferior.';

  @override
  String get setupPickALook => 'Escolle un aspecto';

  @override
  String get setupTourMoreHeader => 'Hai máis agardándote nos axustes';

  @override
  String get setupTourBulletRequests => 'Solicitudes de Seerr';

  @override
  String get setupTourBulletThemes => 'Temas personalizados';

  @override
  String get setupTourBulletDownloads => 'Descargas sen conexión';

  @override
  String get setupTourBulletMore => 'E moito máis';

  @override
  String setupStepOf(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get setupCurrent => 'Actual';

  @override
  String get setupMoonbaseTitle => 'Engadir Moonbase ao teu servidor';

  @override
  String get setupMoonbaseHint =>
      'Un complemento gratuíto do servidor que desbloquea máis funcións de Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase é gratuíto e execútase no teu servidor. Con el, Moonfin obtén:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Só un administrador do servidor pode instalalo. Envíalle esta ligazón.';

  @override
  String get setupMoonbaseManualSteps =>
      'Para instalalo cómpre seguir uns pasos no teu servidor. Están todos nesta ligazón.';

  @override
  String get setupMoonbaseInstalling => 'Instalando Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase está instalado. Activarase ao reiniciar o servidor, o que deterá calquera reprodución en curso.';

  @override
  String get setupMoonbaseRestarting =>
      'O servidor estase reiniciando. Moonbase activarase cando volva.';

  @override
  String get moonbaseFeatureSync =>
      'Axustes sincronizados nos teus dispositivos';

  @override
  String get moonbaseFeatureRatings =>
      'Valoracións adicionais e críticas de TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Filas personalizadas das túas listas favoritas';

  @override
  String get moonbaseFeatureGames =>
      'Xogos retro con partidas gardadas sincronizadas';

  @override
  String get moonbaseFeatureCalendar => 'Un calendario co que está por vir';

  @override
  String get moonbaseFeatureCollections =>
      'A túa propia orde para cada colección';

  @override
  String get moonbaseFeatureMessages => 'Mensaxes do administrador do servidor';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Non se puido instalar Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Arriba e abaixo para previsualizar · OK para escoller · Atrás dúas veces para omitir';

  @override
  String get setupNavbarTopHint => 'Pestanas na parte superior da pantalla.';

  @override
  String get setupNavbarLeftHint =>
      'Unha barra estreita de iconas no lado esquerdo.';

  @override
  String get setupNavbarBottomHint =>
      'Pestanas no bordo inferior, ao alcance do polgar.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Imaxe de gran tamaño co título, os detalles e a sinopse superpostos.';

  @override
  String get setupMediaBarMakdHint =>
      'Imaxe de gran tamaño encabezada polo logotipo do título.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Títulos colocados como lombos de libros, co destacado de fronte.';

  @override
  String get setupMediaBarGalleryHint =>
      'O título destacado despregado, cos seguintes aliñados ao lado.';

  @override
  String get setupMediaBarBannerHint =>
      'Un báner máis baixo sobre as túas filas, para que collan máis na pantalla.';

  @override
  String get setupMediaBarAyaHint =>
      'Imaxes primeiro nun panel enmarcado, coas túas filas xusto debaixo.';

  @override
  String get setupMediaBarOffHint =>
      'Sen zona destacada. Inicio ábrese directamente nas túas filas.';

  @override
  String get runSetupAgain => 'Executar a configuración de novo';

  @override
  String get serverMessages => 'Mensaxes';

  @override
  String get serverMessagesEmpty => 'Aínda non hai mensaxes do teu servidor';

  @override
  String get serverMessagesMarkAllRead => 'Marcar todas como lidas';

  @override
  String get serverMessagesShowButton => 'Mostrar o botón de mensaxes';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Engade un botón ao menú para as mensaxes enviadas polo administrador do servidor';

  @override
  String get showBookDiscoverTab => 'Mostrar Descubrir na biblioteca de libros';

  @override
  String get showBookDiscoverTabDescription =>
      'Explora títulos de Open Library e LibriVox nas túas bibliotecas de libros e audiolibros';

  @override
  String get bookFoldersAsSeries =>
      'Tratar os cartafoles de libros como series';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Trata os cartafoles con libros como series en lugar de depender dos metadatos individuais de cada libro';

  @override
  String get autoDownloadNewEpisodes =>
      'Descargar novos episodios automaticamente';

  @override
  String get autoDownloadStop => 'Deter descarga automática';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descarga episodios novos, ata $count non vistos á vez',
      one: 'Descarga episodios novos, ata 1 non visto á vez',
      zero: 'Descarga todos os episodios novos',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Activada • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'As calidades transcodificadas só se descargan mentres Moonfin está aberto. A calidade orixinal tamén se descarga en segundo plano.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'As descargas transcodificadas non se poden retomar tras unha interrupción e comezan de novo desde o principio. A calidade orixinal si se pode retomar.';

  @override
  String get autoDownloadForegroundOnly =>
      'Só se descarga mentres Moonfin está aberto';

  @override
  String get autoDownloadQualityTitle => 'Calidade de descarga automática';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Descarga automática activada para $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Descarga automática detida para $title';
  }

  @override
  String get smartDownloadsSection => 'Descargas intelixentes';

  @override
  String get smartDownloadsEnable => 'Descargar os seguintes episodios';

  @override
  String get smartDownloadsEnableDescription =>
      'Cando rematas un episodio en calquera dispositivo, Moonfin descarga os seguintes. Os episodios que descarga elimínanse unha vez vistos.';

  @override
  String get smartDownloadsKeepReady => 'Episodios que manter descargados';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mantén descargados os seguintes $count episodios',
      one: 'Mantén descargado o seguinte episodio',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Os episodios xa descargados quedan no teu dispositivo. O novo número aplícase ás futuras descargas.';

  @override
  String get autoDownloadSection => 'Descargas automáticas';

  @override
  String get autoDownloadEnable => 'Activar descargas automáticas';

  @override
  String get autoDownloadEnableSubtitle =>
      'Descarga novos episodios das series que segues. Os episodios existentes aínda se poden descargar manualmente.';

  @override
  String get autoDownloadKeepUnwatched => 'Manter episodios non vistos';

  @override
  String get autoDownloadKeepAll => 'Todos';

  @override
  String get autoDownloadDelete => 'Eliminar episodios descargados';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Cando eliminar os episodios descargados das series que segues despois de velos';

  @override
  String get removeWatchedDownloads => 'Eliminar descargas vistas';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Cando eliminar os episodios e películas que descargaches. Só se eliminan os que vexas despois de activar esta opción';

  @override
  String get removeWatchedAsk => 'Preguntarme';

  @override
  String get deleteFinishedDownloadTitle => 'Eliminar esta descarga?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Remataches $title. Elimina a descarga para liberar espazo ou mantena e deixa de preguntar.';
  }

  @override
  String get notNow => 'Agora non';

  @override
  String get keepDownloaded => 'Manter descargado';

  @override
  String get keepDownloadedSubtitle =>
      'Non eliminar nunca automaticamente despois de velo';

  @override
  String get autoDownloadDeleteNever => 'Nunca';

  @override
  String get autoDownloadDeleteImmediately => 'Xusto despois de velo';

  @override
  String get autoDownloadDeleteAfterDay => '1 día despois de velo';

  @override
  String get autoDownloadDeleteAfterWeek => '1 semana despois de velo';

  @override
  String get autoDownloadBackgroundRefresh => 'Comprobar en segundo plano';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Permitir que o sistema comprobe se hai novos episodios periodicamente mentres Moonfin está pechado';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'A actualización en segundo plano está desactivada para Moonfin. Actívaa nos Axustes de iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'O uso en segundo plano está restrinxido para Moonfin nos Axustes de Android.';

  @override
  String get autoDownloadCheckNow => 'Comprobar agora';

  @override
  String get autoDownloadChecking => 'Comprobando...';

  @override
  String get autoDownloadNeverChecked => 'Aínda non se comprobou';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodios en cola',
      one: '1 episodio en cola',
      zero: 'nada novo',
    );
    return 'Última comprobación $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'A última comprobación ($when) fallou: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Series seguidas';

  @override
  String get autoDownloadNoSubscriptions =>
      'Abre unha serie e escolle «Descargar novos episodios automaticamente» no seu menú de descargas';

  @override
  String get autoDownloadRemove => 'Deixar de seguir';

  @override
  String get autoDownloadStorageFull => 'Almacenamento insuficiente';

  @override
  String get autoDownloadWaitingForWifi => 'Agardando por Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Descargando';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Descargando ($done/$total)';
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
      other: 'Descargas completadas',
      one: 'Descarga completada',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name gardado para usar sen conexión';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos gardados para usar sen conexión',
      one: '1 elemento gardado para usar sen conexión',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios',
      one: '1 episodio',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Fallou a descarga';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Mensaxe remota';

  @override
  String get serverMessagesNotificationReceived => 'Mensaxe recibida';

  @override
  String get downloadStorageLimitReached =>
      'Acadouse o límite de almacenamento. Libera espazo ou aumenta o límite.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Almacenamento insuficiente: precísanse $needed, $free libres';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Almacenamento insuficiente para novos episodios';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodios están agardando espazo.',
      one: '$name precisa $size.',
    );
    return '$_temp0 Libera espazo ou aumenta o límite de descargas.';
  }

  @override
  String get pageTransitions => 'Transicións de páxina';

  @override
  String get pageTransitionsSubtitle =>
      'Axusta a duración do fundido ao navegar entre páxinas';

  @override
  String get navigationSpeed => 'Velocidade de navegación';

  @override
  String get navigationSpeedSubtitle =>
      'Axusta a rapidez coa que se move o indicador de foco entre elementos e filas';

  @override
  String get modernCardsTransitionSpeed =>
      'Velocidade de transición das tarxetas modernas';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Axusta a velocidade de animación ao expandir as tarxetas modernas seleccionadas';

  @override
  String get animationSpeedExtraSlow => 'Moi lento';

  @override
  String get animationSpeedSlow => 'Lento';

  @override
  String get animationSpeedMedium => 'Medio';

  @override
  String get animationSpeedFast => 'Rápida';

  @override
  String get animationSpeedOff => 'Desactivado';

  @override
  String get pageTransitionFadeNone => 'Sen fundido';

  @override
  String get pageTransitionFadeShort => 'Fundido curto';

  @override
  String get pageTransitionFadeMedium => 'Fundido medio';

  @override
  String get pageTransitionFadeLong => 'Fundido longo';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Sensibilidade ao deslizar no panel táctil';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Canto se move o foco con cada deslizamento no panel táctil do Siri Remote';

  @override
  String get appleTvHomeScreen => 'Pantalla de inicio de Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'O que amosa a pantalla de inicio de Apple TV sobre a icona de Moonfin cando está seleccionada. Este axuste permanece neste dispositivo.';

  @override
  String get topShelfLatestMedia => 'Contido máis recente';

  @override
  String get topShelfAppBanner => 'Báner de Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Manter o vídeo fóra da Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'En horizontal, o módulo da cámara cobre un bordo da pantalla. Esta opción mantén a imaxe afastada del, o que só afecta a vídeos o bastante anchos para chegar ata aí.';

  @override
  String get bottomNavbarStyle => 'Estilo da barra inferior';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Dividido';

  @override
  String get bottomNavbarStyleStrip => 'Faixa';

  @override
  String get bottomNavbarTabs => 'Pestanas da barra inferior';

  @override
  String get bottomNavbarTabsDescription =>
      'Fixa ata 3 pestanas entre Inicio e Ti. Todo o demais está no menú da barra inferior.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automático';

  @override
  String get bottomNavbarTabsPinned => 'Fixadas';

  @override
  String get bottomNavbarTabsAvailable => 'Dispoñible';

  @override
  String get bottomNavbarTabsReset => 'Restablecer a automático';

  @override
  String get bottomNavbarTabsLimit =>
      'Podes fixar ata 3 pestanas. Quita unha para fixar outra.';

  @override
  String get bottomNavbarTabTurnedOff => 'Desactivada en Botóns';

  @override
  String get bottomNavbarSplitSearchNote =>
      'No estilo Dividido, Buscar ten sempre o seu propio botón.';

  @override
  String get bottomNavbarButtonsNote =>
      'Estas opcións deciden que se amosa no menú da barra inferior e que pestanas podes fixar nela. As pestanas que xa están na barra non aparecen aquí.';

  @override
  String get navYou => 'Ti';

  @override
  String get cinemaSkipPrerolls => 'Botón para saltar no modo cinema';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Mostrar un botón «Saltar» durante os tráilers, os anuncios e outros contidos previos do modo Cinema.';

  @override
  String get detailsPage => 'Páxina de detalles';

  @override
  String get storageAndDownloads => 'Almacenamento e descargas';

  @override
  String get integrations => 'Integracións';

  @override
  String get settingsSync => 'Sincronización de axustes';

  @override
  String get settingsSyncSubtitle =>
      'Sincronización do complemento Moonbase e perfís de personalización';

  @override
  String get navigationBar => 'Barra de navegación';

  @override
  String get homeRows => 'Filas';

  @override
  String get arrangeRows => 'Organizar filas';

  @override
  String get arrangeRowsSubtitle =>
      'Activar e desactivar filas e movelas con Esquerda e Dereita';

  @override
  String get homeRowsSubtitle =>
      'Activar ou desactivar filas e cambiar a súa orde';

  @override
  String get rowOptions => 'Opcións das filas';

  @override
  String get rowOptionsSubtitle => 'Orde e contido de cada fila';

  @override
  String get imageTypePerRow => 'Tipo de imaxe por fila';

  @override
  String get externalSources => 'Fontes externas';

  @override
  String get qualityAndDecoding => 'Calidade e decodificación';

  @override
  String get qualityAndDecodingSubtitle =>
      'Taxa de bits, resolución, descodificación, HDR e Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Saltos e reprodución automática';

  @override
  String get advancedPlayback => 'Reprodución avanzada';

  @override
  String get advancedPlaybackSubtitle =>
      'Encamiñamento do reprodutor, reprodutores externos e mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Abrir nun reprodutor externo';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transcodificar transmisión: calidade alta (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transcodificar transmisión: calidade media (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transcodificar transmisión: calidade baixa (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Inicio de sesión, código PIN, modo infantil, control parental e sincronización de axustes';

  @override
  String get settingsGeneralSubtitle => 'Idioma, reloxo, entrada e rendemento';

  @override
  String get settingsAppearanceSubtitle =>
      'Navegación, pantalla de inicio, bibliotecas, páxina de detalles e temas';

  @override
  String get settingsHomeScreenSubtitle =>
      'Filas, barra multimedia, aparencia e fontes externas';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Visibilidade, orde e páxinas das bibliotecas';

  @override
  String get settingsDetailsPageSubtitle =>
      'Deseño, botóns, seccións, valoracións e música de fondo';

  @override
  String get settingsPlaybackSubtitle =>
      'Reprodutor, calidade, audio, subtítulos, saltos e visionado en grupo';

  @override
  String get settingsStorageSubtitle =>
      'Descargas, localización de almacenamento e caché de imaxes';

  @override
  String get settingsServicesSubtitle => 'Seerr e insignias de logros';

  @override
  String get settingsSignInSection => 'Inicio de sesión';

  @override
  String get settingsFamilySection => 'Familia';

  @override
  String get settingsServersSection => 'Servidores';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsInputSection => 'Entrada';

  @override
  String get settingsMotionSection => 'Movemento';

  @override
  String get settingsContentsSection => 'Contidos';

  @override
  String get settingsLooksSection => 'Aspecto';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio e subtítulos';

  @override
  String get settingsSkippingAndQueueSection => 'Saltos e cola';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay activado';

  @override
  String get settingsAdvancedSection => 'Avanzado';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Descodificación e renderización';

  @override
  String get settingsAudioStreamSection => 'Fluxo de audio';

  @override
  String get settingsAudioOutputSection => 'Saída de audio';

  @override
  String get settingsPassthroughSettingsSection => 'Axustes de paso directo';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Filas de Seerr na páxina de inicio';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Filas personalizadas de Inicio gardadas';

  @override
  String get settingsRewatchSection => 'Volver ver';

  @override
  String get favoritesSwitchViewSection => 'Cambiar vista';

  @override
  String get playerSettingsSubtitle =>
      'Controis, avance e retroceso, botóns do reprodutor e vista previa';

  @override
  String get siloPasswordChangeTitle => 'Escolle un novo contrasinal';

  @override
  String get siloPasswordChangeMessage =>
      'Esta conta ten un contrasinal temporal. Escolle un novo para rematar de iniciar sesión.';

  @override
  String get siloPasswordChangeNew => 'Novo contrasinal';

  @override
  String get siloPasswordChangeConfirm => 'Confirmar novo contrasinal';

  @override
  String get siloPasswordChangeSubmit => 'Cambiar contrasinal';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usa polo menos $count caracteres',
      one: 'Usa polo menos 1 carácter',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Ese contrasinal é demasiado longo';

  @override
  String get siloPasswordChangeMismatch => 'Os contrasinais non coinciden';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Escolle un contrasinal diferente do temporal';

  @override
  String get siloPasswordChangeFailed =>
      'Non se puido cambiar o contrasinal. Téntao de novo.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Esta conta ten un contrasinal temporal e este servidor non permite cambialo aquí. Cámbiao na aplicación web de Silo e despois inicia sesión de novo.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Cambiouse o teu contrasinal. Inicia sesión co novo contrasinal.';

  @override
  String get siloServerRowSubtitle => 'Do teu servidor';

  @override
  String get playlistSortReleaseDate => 'Data de lanzamento';

  @override
  String get playlistSortCriticRating => 'Valoración da crítica';

  @override
  String get playlistSortRuntime => 'Tempo de execución';

  @override
  String get playlistSortLastPlayed => 'Última xogada';

  @override
  String get playlistSortPlayCount => 'Número de reproducións';

  @override
  String get playlistSortRandom => 'Aleatorio';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activos',
      one: '1 activo',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Ningunha pista coincide cos filtros activos';

  @override
  String get librarySortPlaylistOrder => 'Orde da lista de reprodución';

  @override
  String get librarySortDateAdded => 'Data de adición';

  @override
  String get librarySortDateEpisodeAdded => 'Data de adición do episodio';

  @override
  String get librarySortParentalRating => 'Clasificación por idade';

  @override
  String get librarySortMyRating => 'A miña valoración';

  @override
  String get librarySortAlbumArtist => 'Artista do álbum';

  @override
  String get librarySortAlbum => 'Álbum';

  @override
  String get librarySortArtist => 'Artista';

  @override
  String get librarySortTrackNumber => 'Número de pista';

  @override
  String get librarySortGenre => 'Xénero';

  @override
  String get librarySortFoldersFirst => 'Cartafoles primeiro';

  @override
  String get librarySortLength => 'Duración';

  @override
  String get homeScreenBackdrop => 'Fondo da pantalla de inicio';

  @override
  String get homeScreenBackdropFullScreen => 'Pantalla completa';

  @override
  String get homeScreenBackdropCorner => 'Esquina';

  @override
  String get homeScreenBackdropTop => 'Superior';

  @override
  String get detailsScreenBackdrop => 'Fondo da pantalla de detalles';

  @override
  String get shuffleBackdrops => 'Fondos aleatorios';

  @override
  String get shuffleBackdropsDescription =>
      'Mostrar os fondos na orde do servidor ou en orde aleatoria';

  @override
  String get backdropDuration => 'Duración do fondo';

  @override
  String get detailsBackdropSize => 'Tamaño do fondo';

  @override
  String get detailsBackdropFullScreen => 'Pantalla completa';

  @override
  String get detailsBackdropFit => 'Encaixar';

  @override
  String get libraryBackdrops => 'Fondos da biblioteca';

  @override
  String get playbackInfoChannel => 'Canle';

  @override
  String get playbackInfoProgram => 'Programa';

  @override
  String get playbackInfoWhy => 'Motivo';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Comprobación de compatibilidade do servidor';

  @override
  String get playbackInfoBitrateUnavailable => 'Taxa de bits non dispoñible';

  @override
  String get playbackInfoQualityLimit => 'Límite de calidade';

  @override
  String get playbackInfoFrameRate => 'Taxa de fotogramas';

  @override
  String get playbackInfoDelivery => 'Entrega';

  @override
  String get playbackInfoFile => 'Ficheiro';

  @override
  String get playbackInfoTechnical => 'Técnico';

  @override
  String get playbackInfoDevice => 'Dispositivo';

  @override
  String get playbackInfoAudioRoute => 'Ruta de audio';

  @override
  String get playbackInfoSurround51 => '5.1 envolvente';

  @override
  String get playbackInfoSurround71 => '7.1 envolvente';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count canles';
  }

  @override
  String get playbackInfoBurnedIn => 'Incrustados polo servidor';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (orixinal: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (convertido desde $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, convertido desde $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Reproducindo o ficheiro orixinal tal cal.';

  @override
  String get playbackInfoNoteDirectStream =>
      'O servidor está a reempaquetar o ficheiro sen convertelo.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'O servidor está retransmitindo a canle sen convertela.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'cabeceira do fluxo';

  @override
  String get playbackInfoRateSourceMeasured => 'medido';

  @override
  String get playbackInfoRateSourceServer => 'servidor';

  @override
  String get playbackInfoServerFrameRate => 'Taxa de fotogramas do servidor';

  @override
  String get playbackInfoScan => 'Exploración';

  @override
  String get playbackInfoProgressive => 'Progresiva';

  @override
  String get playbackInfoInterlaced => 'Entrelazada';

  @override
  String get playbackInfoRepeatedFields => 'Telecinado (campos repetidos)';

  @override
  String get playbackInfoHdmiOutput => 'Saída HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Correccións de frecuencia';

  @override
  String get playbackInfoAudioOutput => 'Saída';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Paso directo ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Descodificado ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'O servidor está a converter o vídeo para que este dispositivo poida reproducilo.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'O servidor está a converter o audio para que este dispositivo poida reproducilo.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'O servidor está a converter o vídeo e o audio para que este dispositivo poida reproducilos.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'O servidor está a converter este ficheiro para que este dispositivo poida reproducilo.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'O servidor está convertendo o vídeo para non superar o límite de transmisión.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'O servidor está convertendo o audio para non superar o límite de transmisión.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'O servidor está convertendo o vídeo e o audio para non superar o límite de transmisión.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'O servidor está convertendo este ficheiro para non superar o límite de transmisión.';

  @override
  String get playbackInfoNoteOffline => 'Reproducindo unha copia descargada.';

  @override
  String get playbackInfoWhyForced =>
      'A transcodificación está forzada nos axustes';

  @override
  String get playbackInfoWhyBitrate =>
      'A taxa de bits supera o límite de transmisión';

  @override
  String get playbackInfoWhyContainer =>
      'Este dispositivo non pode reproducir este tipo de ficheiro';

  @override
  String get playbackInfoWhyVideo =>
      'Este dispositivo non pode reproducir este formato de vídeo';

  @override
  String get playbackInfoWhyHdr =>
      'Este dispositivo non pode mostrar este formato HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Este dispositivo non pode reproducir este formato de audio';

  @override
  String get playbackInfoWhySubtitles =>
      'Os subtítulos están a incrustarse no vídeo';

  @override
  String get playbackInfoWhyOther =>
      'Non se puido reproducir o ficheiro directamente';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate supera o límite de transmisión de $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Este dispositivo non pode abrir ficheiros $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Este dispositivo non pode reproducir vídeo $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'O servidor non puido verificar o perfil $codec deste fluxo.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Este dispositivo non pode reproducir vídeo $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Este dispositivo non pode reproducir vídeo $codec de nivel $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Este dispositivo non pode reproducir vídeo de $bits bits';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Este dispositivo non pode reproducir vídeo $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Este dispositivo non pode reproducir vídeo a $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Este dispositivo non pode reproducir vídeo entrelazado';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Este dispositivo non pode reproducir vídeo anamórfico';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Este dispositivo non pode mostrar $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Este dispositivo non pode reproducir audio $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Este dispositivo non pode reproducir $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Este dispositivo non pode reproducir audio $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Este dispositivo non pode reproducir audio a $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Este dispositivo non pode reproducir audio de $bits bits';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'A pista de audio está nun ficheiro separado';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Este dispositivo só pode reproducir a primeira pista de audio';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Os subtítulos $format están a incrustarse no vídeo';
  }

  @override
  String get playbackInfoDroppedFrames => 'Fotogramas perdidos';

  @override
  String get playFromServer => 'Reproducir desde o servidor';

  @override
  String get settingsApplePlayerUi => 'Reprodutor de vídeo';

  @override
  String get settingsApplePlayerUiStandard => 'Estándar';

  @override
  String get settingsApplePlayerUiNative => 'Estilo nativo de Apple';

  @override
  String get playerTransportPosition => 'Botóns de reprodución';

  @override
  String get playerTransportPositionDescription =>
      'Mostrar os botóns de reprodución, salto e desprazamento no centro do vídeo ou ancorados na barra inferior';

  @override
  String get playerTransportOnScreen => 'En pantalla';

  @override
  String get playerTransportDocked => 'Acoplado';

  @override
  String get incompleteRecording => 'Incompleta';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded de $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Emisión completa programada: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Copia completa gravada: $dateTime';
  }

  @override
  String get noCompleteShowingFound =>
      'Non se atopou ningunha emisión completa';

  @override
  String get keepAsComplete => 'Manter como completa';

  @override
  String get keptAsComplete => 'Marcado como completado';

  @override
  String get unableToKeepAsComplete => 'Non se puido marcar como completado';

  @override
  String recordPromptTitle(String name) {
    return 'Gravar $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Esta emisión comezou hai $minutes minutos, polo que a gravación perderá o inicio.',
      one: 'Esta emisión comezou hai 1 minuto, polo que a gravación perderá o inicio.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Gravar tamén a próxima emisión para obter unha gravación completa?';

  @override
  String get recordPromptSearchLater =>
      'Gravar tamén automaticamente unha emisión futura en canto se atope algunha, para obter unha gravación completa?';

  @override
  String get recordPromptNow => 'Agora';

  @override
  String get recordPromptLater => 'Próxima emisión';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min xa emitidos',
      one: '1 min xa emitido',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Coincidencia só polo título e a descrición. Comproba que sexa o mesmo programa.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'As descricións non coinciden, polo que podería ser un programa diferente.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Mesmo episodio (T$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Xa ten gravación programada';

  @override
  String get recordPromptTomorrow => 'Mañá';

  @override
  String get recordNowOnly => 'Gravar só agora';

  @override
  String recordNowAnd(String when) {
    return 'Gravar agora e $when';
  }

  @override
  String get recordNowAndLater => 'Gravar agora e nunha emisión futura';

  @override
  String recordOnlyLater(String when) {
    return 'Gravar só $when';
  }

  @override
  String get recordLaterShowingOnly => 'Gravar só unha emisión futura';

  @override
  String get laterShowingOnlyRequested => 'Gravarase a emisión futura.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Non se puido solicitar a próxima emisión, polo que non se gravará nada.';

  @override
  String get laterShowingRequested =>
      'Iniciouse a gravación. Tamén se gravará unha emisión futura.';

  @override
  String get unableToRequestLaterShowing =>
      'Iniciouse a gravación, pero non se puido solicitar unha emisión futura.';

  @override
  String get siloCodeSignIn => 'Iniciar sesión cun código';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Escanea o código QR co teu teléfono ou vai a $address en calquera dispositivo coa sesión iniciada e introduce este código:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Introduce este código en Silo nun dispositivo no que teñas a sesión iniciada:';

  @override
  String get siloCodeSignInOpened =>
      'Código atopado. Aproba o inicio de sesión no teu outro dispositivo.';

  @override
  String get siloCodeSignInDenied => 'Rexeitouse este inicio de sesión.';

  @override
  String get siloCodeSignInNewCode => 'Obter un novo código';

  @override
  String get siloCodeSignInOff =>
      'O inicio de sesión cun código está desactivado neste servidor.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Esta conta ten un contrasinal temporal. Inicia sesión co contrasinal unha vez para substituílo.';

  @override
  String get siloApproveSignIn => 'Aprobar un inicio de sesión';

  @override
  String get siloApproveSignInHint => 'Código mostrado no outro dispositivo';

  @override
  String get siloApproveSignInApprove => 'Aprobar';

  @override
  String get siloApproveSignInDone =>
      'Aprobado. O outro dispositivo está iniciando sesión.';

  @override
  String get siloApproveSignInNoRequest =>
      'Non hai ningún inicio de sesión pendente con ese código. Compróbao ou obtén un novo código no outro dispositivo.';

  @override
  String get siloNativeOfferTitle => 'Conectar directamente con Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Este enderezo é o servizo compatible con Jellyfin de $serverName. Moonfin pode conectarse directamente a Silo en $address, coas funcións propias de Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Usar Silo';

  @override
  String get siloNativeOfferKeep => 'Manter Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Este servidor de Silo necesita unha versión máis recente de Moonfin. Actualiza Moonfin para usalo.';

  @override
  String get siloServerUpdateRequired =>
      'Este servidor de Silo é demasiado antigo para esta versión de Moonfin. Actualiza Silo para usalo.';

  @override
  String get siloTooManyAttempts => 'Demasiados intentos. Téntao máis tarde.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Demasiados intentos. Volve tentalo en $wait.';
  }

  @override
  String get siloServerBusy =>
      'O servidor está ocupado ou aínda está iniciándose. Téntao de novo máis tarde.';

  @override
  String siloServerBusyWait(String wait) {
    return 'O servidor está ocupado ou aínda está iniciándose. Téntao de novo en $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'A reprodución non está dispoñible neste servidor de Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Este servidor de Silo necesita unha versión máis recente de Moonfin para reproducir.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Rematouse a reprodución no servidor de Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'A reprodución detívose no servidor Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN para $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Desbloquear';

  @override
  String get siloPinRemember => 'Lembrar o PIN neste dispositivo';

  @override
  String get siloPinWrong => 'Ese PIN non é correcto.';

  @override
  String get siloPinLocked => 'Demasiados PIN incorrectos. Téntao máis tarde.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Demasiados PIN incorrectos. Téntao de novo dentro de $wait.';
  }

  @override
  String get siloPinFailed => 'Non se puido comprobar o PIN. Téntao de novo.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tráilers',
      one: '1 tráiler',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Tráiler $number';
  }

  @override
  String get subtitled => 'Subtitulado';

  @override
  String get rommAccount => 'Conta de RomM';

  @override
  String get rommAccountIntro =>
      'Vincula a túa conta de RomM para xogar desde a túa propia biblioteca de RomM e gardar as túas partidas en RomM.';

  @override
  String get rommLinkAccount => 'Vincular conta de RomM';

  @override
  String get rommLinkInstructions =>
      'Inicia sesión en RomM e introduce este código para vincular a túa conta.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Escanea o código QR co teu teléfono ou vai a $url';
  }

  @override
  String get rommOpen => 'Abrir RomM';

  @override
  String get rommWaitingForApproval =>
      'Agardando a que aprobes o código en RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Vinculada como $username';
  }

  @override
  String get rommLinked => 'A túa conta de RomM está vinculada.';

  @override
  String get rommUnlinkNote =>
      'Ao desvincular a conta, Moonfin deixará de usar a túa chave de RomM. A chave permanecerá en RomM ata que a elimines dos teus tokens da API.';

  @override
  String get rommUnlink => 'Desvincular';

  @override
  String get rommLinkExpired =>
      'O código caducou antes de aprobarse. Vincula a conta de novo para obter outro.';

  @override
  String get rommLinkDenied => 'Rexeitouse a vinculación en RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin non puido conectar con RomM. Téntao de novo nun momento.';

  @override
  String get rommNotAvailable =>
      'Este servidor non ten ningunha biblioteca de RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Non se puido cargar a túa conta de RomM.';

  @override
  String get reviews => 'Críticas';

  @override
  String get detailSectionReviews => 'Críticas';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count críticas',
      one: '1 crítica',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Ler en TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Por enderezo, ou cunha conta de Plex ou Emby Connect';

  @override
  String get addServerChooseHow => 'Escolle como queres conectarte.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby ou Silo na túa rede ou en liña';

  @override
  String get addServerPlexChoice =>
      'Usa a túa conta de Plex para atopar os seus servidores';

  @override
  String get addServerAddressHelp =>
      'O mesmo enderezo que abrirías no navegador, incluído o porto.';

  @override
  String get addServerDetectNote =>
      'Funciona con Jellyfin, Emby e Silo. Un enderezo de Plex abre o inicio de sesión de Plex.';

  @override
  String addServerChecking(String address) {
    return 'Comprobando $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Comproba o enderezo e o porto, e que o servidor estea en execución.';

  @override
  String get addServerFound => 'Servidor atopado';

  @override
  String get addServerFoundNote => 'Continúa para escoller quen inicia sesión.';

  @override
  String get addServerUseDifferentAddress => 'Usar outro enderezo';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artistas',
      one: '1 artista',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cancións',
      one: '1 canción',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listas de reprodución',
      one: '1 lista de reprodución',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reproducións',
      one: '1 reprodución',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Todos os artistas';

  @override
  String get libraryZToA => 'De Z a A';

  @override
  String get musicSortYear => 'Ano';

  @override
  String get musicFilter => 'Filtrar';

  @override
  String get musicGenreFilterTitle => 'Filtrar por xénero';

  @override
  String get openAlbum => 'Abrir álbum';

  @override
  String get openPlaylist => 'Abrir lista de reprodución';

  @override
  String get allSongsAToZ => 'Todas as cancións de A a Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Todo';

  @override
  String get musicMixEverythingSubtitle => '300 cancións aleatorias';

  @override
  String get mostPlayed => 'Máis reproducidas';

  @override
  String get musicMixMostPlayedSubtitle => 'O teu top 100';

  @override
  String get musicMixFreshArrivals => 'Recén chegadas';

  @override
  String get musicMixFreshArrivalsSubtitle => 'As 100 cancións máis recentes';

  @override
  String get musicMixRediscover => 'Redescubrir';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favoritos que non reproduciches ultimamente';

  @override
  String get musicSortMostAlbums => 'Máis álbums';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Libro $index de $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoritos',
      one: '1 favorito',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'De Z a A';

  @override
  String get bookSortMostTitles => 'Máis títulos';

  @override
  String get bookSurpriseMe => 'Sorpréndeme';

  @override
  String get bookShuffleAudiobooks => 'Reproducir audiolibros en aleatorio';

  @override
  String get bookStartReading => 'Comezar a ler';

  @override
  String get bookOtherBooks => 'Outros libros';

  @override
  String get bookDiscoverSearchBooks => 'Buscar en Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Buscar en LibriVox';

  @override
  String get bookDiscoverFeatured => 'Destacado';

  @override
  String get bookReaderControlsAutoHide =>
      'Os controis ocúltanse automaticamente';

  @override
  String get bookReaderControlsStayVisible => 'Os controis permanecen visibles';

  @override
  String get settingsLivePreview => 'Vista previa en directo';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Móstrase na vista previa de $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Non se mostra na vista previa';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Os álbums, artistas e listas de reprodución de audio están desactivados. Para mostrar algún, vai a Filas, abre $group baixo $disabled e actívao.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Para ver álbums, artistas ou listas de reprodución de audio en Inicio, activa primeiro $setting. Despois vai a Filas, abre $group baixo $disabled e activa algún.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'A fila de coleccións está desactivada. Para mostrala, vai a Filas, abre $group baixo $disabled e actívaa.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Para ver a fila de coleccións en Inicio, activa primeiro $setting. Despois vai a Filas, abre $group baixo $disabled e actívaa.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'O modo infantil mantén estas filas fóra de Inicio, polo que estes axustes non o modifican.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Activa unha fila en Filas, baixo $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Activa $setting e despois activa unha fila en Filas';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'O modo infantil mantén isto fóra de Inicio';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Non hai música para mostrar, polo que Inicio omite estas filas.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Non hai nada que mostrar nestas filas, polo que Inicio as omite.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Non hai coleccións para mostrar, polo que Inicio omite esta fila.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Isto só cambia as filas dunha colección individual engadida en Filas. A fila de coleccións mantense igual.';

  @override
  String get settingsPreviewSaved => 'Gardado';

  @override
  String get smartSearch => 'Busca intelixente';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Busca intelixente en $seerr';
  }

  @override
  String get calendar => 'Calendario';

  @override
  String get showCalendarButton => 'Mostrar o botón de calendario';

  @override
  String get showCalendarButtonSubtitle =>
      'Mostrar o calendario dos próximos episodios e películas na barra de navegación';

  @override
  String get calendarFullCalendar => 'Calendario completo';

  @override
  String get calendarUpcoming => 'Próximos';

  @override
  String get calendarRecentlyAired => 'Emitidos recentemente';

  @override
  String get calendarRemindMe => 'Lembrarme';

  @override
  String get calendarReminderSet => 'Lembrete activado';

  @override
  String get calendarReminderFailed => 'Non se puido gardar o lembrete';

  @override
  String get calendarReadyToWatch => 'Listos para ver';

  @override
  String get calendarComingUpThisWeek => 'Próximos esta semana';

  @override
  String get calendarNothingUpcoming => 'Non hai nada programado';

  @override
  String get calendarNothingRecent => 'Non se emitiu nada recentemente';

  @override
  String get calendarEmptyDay => 'Non hai nada este día';

  @override
  String get calendarStartsIn => 'Comeza en';

  @override
  String get calendarUnitDays => 'días';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day ás $time';
  }

  @override
  String get calendarAllDay => 'Todo o día';

  @override
  String get calendarBadgeSeriesPremiere => 'Estrea da serie';

  @override
  String get calendarBadgeSeasonPremiere => 'Nova tempada';

  @override
  String get calendarBadgeSeasonFinale => 'Final';

  @override
  String get calendarBadgeMidseasonFinale => 'Final de media tempada';

  @override
  String get calendarBadgeSeriesFinale => 'Final da serie';

  @override
  String get calendarBadgeNew => 'NOVO';

  @override
  String get calendarStatusInLibrary => 'Na biblioteca';

  @override
  String get calendarNotMonitored => 'Non monitorizado';

  @override
  String get calendarMovieDetails => 'Detalles da película';

  @override
  String get calendarProblemAdminsOnly =>
      'Neste servidor, o calendario está limitado aos administradores.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Un administrador debe iniciar sesión en Seerr desde Moonfin antes de que se poida cargar o calendario.';

  @override
  String get calendarProblemNotConfigured =>
      'Aínda non hai ningún servidor de Sonarr nin de Radarr vinculado.';

  @override
  String get calendarProblemFailed => 'Non se puido cargar o calendario.';

  @override
  String get calendarSettingsSubtitle =>
      'Estilo, filtros e accións para o calendario';

  @override
  String get calendarSettingsView => 'Ver';

  @override
  String get calendarSettingsStyle => 'Estilo do calendario';

  @override
  String get calendarSettingsStyleDescription =>
      'O que abre o botón Calendario. O mes completo está a un só botón en ambos os casos.';

  @override
  String get calendarSettingsStyleAgenda => 'Axenda';

  @override
  String get calendarSettingsStyleCountdown => 'Conta atrás';

  @override
  String get calendarSettingsWeekStart => 'Primeiro día da semana';

  @override
  String get calendarSettingsWhatShows => 'O que se amosa';

  @override
  String get calendarSettingsScope => 'Mostrar';

  @override
  String get calendarSettingsScopeDescription =>
      'As miñas series mantén as series que marcaches como favoritas ou comezaches a ver';

  @override
  String get calendarSettingsScopeEverything => 'Todo';

  @override
  String get calendarSettingsScopeMyShows => 'As miñas series';

  @override
  String get calendarSettingsUnmonitored => 'Incluír non supervisados';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Mostrar tamén episodios e películas que Sonarr e Radarr non están configurados para descargar';

  @override
  String get calendarSettingsSpecials => 'Especiais';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Episodios da tempada 0, como extras e especiais de festivos';

  @override
  String get calendarSettingsBadges => 'Etiquetas de estrea e final';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Marcar estreas, finais e novas tempadas';

  @override
  String get calendarSettingsColorBy => 'Colorear por';

  @override
  String get calendarSettingsColorByDescription =>
      'O tipo distingue os episodios das películas. O estado amosa o que está na túa biblioteca, o que está por chegar ou o que falta.';

  @override
  String get calendarSettingsColorByType => 'Tipo';

  @override
  String get calendarSettingsImageType => 'Imaxe da tarxeta';

  @override
  String get calendarSettingsImageTypeDescription =>
      'As imaxes das filas de conta atrás';

  @override
  String get calendarSettingsSpoilerSafe => 'A proba de spoilers';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Ocultar títulos e fotogramas dos episodios das series que non levas ao día';

  @override
  String get calendarSettingsActions => 'Accións';

  @override
  String get calendarSettingsSelectAction => 'Ao seleccionar un elemento';

  @override
  String get calendarSettingsSelectActionDescription =>
      'O que fai OK ou un toque nun elemento que xa está na túa biblioteca';

  @override
  String get calendarSettingsSelectDetails => 'Abrir detalles';

  @override
  String get calendarSettingsSelectPlay =>
      'Reproducir cando estea na biblioteca';

  @override
  String get calendarSettingsRequestButton => 'Botón de solicitude';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Mostrar o botón de solicitude de Seerr nas películas e tempadas que faltan';

  @override
  String get calendarSettingsReminders => 'Lembretes';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Mostrar «Lembrarme», que envía unha notificación cando un título chega á túa biblioteca';

  @override
  String get calendarRowSeeAll => 'Tarxeta «Ver todo»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Rematar as filas de próximos títulos cunha tarxeta que abre o calendario';

  @override
  String get showNextAirDate => 'Data da próxima emisión ao final';

  @override
  String get showNextAirDateSubtitle =>
      'Cando o seguinte episodio aínda non está na túa biblioteca, a tarxeta de final de episodio indica cando se emite';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours desbloqueado';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pulsacións máis',
      one: '1 pulsación máis',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toques máis',
      one: '1 toque máis',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Reproducir';

  @override
  String get afterHoursLeaderboards => 'Clasificacións';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Puntuacións de $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Puntuacións neste dispositivo';

  @override
  String get afterHoursGameOver => 'Fin da partida';

  @override
  String afterHoursNewRank(int rank) {
    return 'Novo #$rank na clasificación';
  }

  @override
  String get afterHoursPlayAgain => 'Xogar de novo';

  @override
  String get afterHoursBackToArcade => 'Volver ao arcade';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote => 'Xira a horizontal mentres xogas';

  @override
  String get afterHoursTouch => 'Táctil';

  @override
  String get afterHoursNewTag => 'NOVO';

  @override
  String get afterHoursNoScores => 'Aínda non hai puntuacións';

  @override
  String get afterHoursPerfect => 'PERFECTO';

  @override
  String get afterHoursBoxSet => 'COFRE';

  @override
  String get afterHoursBufferRun => 'Carreira de búfer';

  @override
  String get afterHoursBufferRunGenre =>
      'Carreira sen fin con gravidade invertida';

  @override
  String get afterHoursBufferRunPitch =>
      'O corredor da pantalla de carga por fin ten onde ir. Co dobre salto, a gravidade dálle a volta e mándao ao teito.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK salta; no aire cambia de lado. Abaixo desliza. No teito trocan Arriba e Abaixo.';

  @override
  String get afterHoursBufferRunTouch =>
      'Toca para saltar e no aire para dar a volta. Desliza cara ao teu lado para esvarar.';

  @override
  String get afterHoursFastForward => 'Avance rápido';

  @override
  String get afterHoursFastForwardGenre => 'Carreira de tres carrís';

  @override
  String get afterHoursFastForwardPitch =>
      'Unha carreira rápida por tres corredores do vestíbulo. Salta os obstáculos baixos e lembra que os carros de flocos de millo non se moven por ninguén.';

  @override
  String get afterHoursFastForwardRemote =>
      'Arriba e Abaixo cambian de carril. OK salta.';

  @override
  String get afterHoursFastForwardTouch =>
      'Desliza cara arriba ou abaixo para cambiar de carril. Toca para saltar.';

  @override
  String get afterHoursCableCrawl => 'Cable serpeante';

  @override
  String get afterHoursCableCrawlGenre => 'Serpe en grella';

  @override
  String get afterHoursCableCrawlPitch =>
      'Guía un cable HDMI por detrás do moble da TV e conéctao ao sinal. Cada barra faino máis longo.';

  @override
  String get afterHoursCableCrawlRemote =>
      'As frechas xiran. O cable nunca para.';

  @override
  String get afterHoursCableCrawlTouch => 'Desliza para xirar.';

  @override
  String get afterHoursCaseStack => 'Torre de caixas';

  @override
  String get afterHoursCaseStackGenre => 'Xogo de amorear cun só botón';

  @override
  String get afterHoursCaseStackPitch =>
      'Constrúe unha torre de caixas de Blu-ray ata o alto do estante, cada unha cun título da túa propia biblioteca. O que sobresaia polo bordo recórtase, así que encáixaas á perfección.';

  @override
  String get afterHoursCaseStackRemote => 'OK solta o estoxo.';

  @override
  String get afterHoursCaseStackTouch => 'Toca en calquera lugar para soltar.';

  @override
  String get afterHoursPixelPurge => 'Purga de píxeles';

  @override
  String get afterHoursPixelPurgeGenre => 'Rompebloques con pa';

  @override
  String get afterHoursPixelPurgePitch =>
      'Unha mala codificación deixou a imaxe chea de artefactos en bloque, que baixan un pouco cada segundo. Fai rebotar o botón de reprodución na barra de progreso para eliminalos antes de que cheguen a ela.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Esquerda e dereita moven a barra de progreso. A bóla lánzase soa.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Arrastra para mover a barra de progreso.';

  @override
  String get afterHoursHowToPlay => 'Como xogar';

  @override
  String get afterHoursStart => 'Inicio';

  @override
  String get afterHoursBackToGame => 'Volver ao xogo';

  @override
  String get afterHoursEnemies => 'Inimigos';

  @override
  String get afterHoursObstacles => 'Obstáculos';

  @override
  String get afterHoursPowerups => 'Potenciadores';

  @override
  String get afterHoursCastShieldLine => 'Un escudo que aguanta un golpe.';

  @override
  String get afterHoursCastPointsLine => '25 puntos cada unidade.';

  @override
  String get afterHoursCastLagBat => 'Morcego lag';

  @override
  String get afterHoursCastLagBatLine =>
      'Ataca á altura da cabeza. Esvara por debaixo.';

  @override
  String get afterHoursCastGremlin => 'Gremlin de estática';

  @override
  String get afterHoursCastGremlinLine =>
      'Salta cara a ti polo chan ou polo teito. Sáltao.';

  @override
  String get afterHoursCastCable => 'Rolo de cable';

  @override
  String get afterHoursCastCableLine => 'Baixo no chan ou no teito. Sáltao.';

  @override
  String get afterHoursCastBanner => 'Báner de búfer';

  @override
  String get afterHoursCastBannerLine =>
      'Desliza baixo o cartel. O poste é un muro do outro lado.';

  @override
  String get afterHoursCastSkipIntro => 'Saltar introdución';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tres segundos de impulso que esmaga calquera cousa.';

  @override
  String get afterHoursCastPopcorn => 'Flocos de millo';

  @override
  String get afterHoursCastRollingReel => 'Bobina solta';

  @override
  String get afterHoursCastRollingReelLine =>
      'Roda polo teu carril máis rápido do que corres. Sáltaa.';

  @override
  String get afterHoursCastUsher => 'Acomodador';

  @override
  String get afterHoursCastUsherLine =>
      'Camiña cara a ti e cambia de carril unha vez.';

  @override
  String get afterHoursCastVelvetRope => 'Corda de veludo';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Baixa. Sáltaa ou cambia de carril.';

  @override
  String get afterHoursCastPopcornCart => 'Carro de flocos de millo';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Demasiado alto para saltalo. Cambia de carril.';

  @override
  String get afterHoursCastFrontRowPass => 'Pase de primeira fila';

  @override
  String get afterHoursCastMagnet => 'Imán';

  @override
  String get afterHoursCastMagnetLine =>
      'Atrae entradas de todos os carrís durante oito segundos.';

  @override
  String get afterHoursCastTicket => 'Entrada';

  @override
  String get afterHoursCastBug => 'Bicho de interferencias';

  @override
  String get afterHoursCastBugLine => 'Móvese ao chou.';

  @override
  String get afterHoursCastTangle => 'Maraña';

  @override
  String get afterHoursCastTangleLine => 'Persegue amodo o teu enchufe.';

  @override
  String get afterHoursCastStatic => 'Estático';

  @override
  String get afterHoursCastStaticLine =>
      'Unha cela morta. Aparece unha cada tres sinais.';

  @override
  String get afterHoursCastBrick => 'Transformador';

  @override
  String get afterHoursCastBrickLine =>
      'Un bloque de 2 por 2 cada cinco sinais.';

  @override
  String get afterHoursCastGhost => 'Pantasma';

  @override
  String get afterHoursCastGhostLine =>
      'Cinco segundos atravesando todo agás o bordo.';

  @override
  String get afterHoursCastSnip => 'Tesourada';

  @override
  String get afterHoursCastSnipLine =>
      'Corta o cable pola metade e dá puntos extra.';

  @override
  String get afterHoursCastSignal => 'Sinal';

  @override
  String get afterHoursCastSignalLine => 'Puntos e dous segmentos máis.';

  @override
  String get afterHoursCastShelfCat => 'Gato do andel';

  @override
  String get afterHoursCastShelfCatLine =>
      'Bate nun estoxo ao entrar e ese desliza máis rápido.';

  @override
  String get afterHoursCastBluCase => 'Estoxo Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Un título da túa biblioteca. O que sobresae recórtase.';

  @override
  String get afterHoursCastSteelbook => 'Estoxo metálico';

  @override
  String get afterHoursCastSteelbookLine =>
      'Cada dez estoxos. Deslízase moito máis rápido.';

  @override
  String get afterHoursCastPerfect => 'Caída perfecta';

  @override
  String get afterHoursCastPerfectLine =>
      'Se o cravas, a pila faise un pouco máis ancha.';

  @override
  String get afterHoursCastBoxSet => 'Cofre de discos';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tres caídas perfectas seguidas fan a pila moito máis ancha.';

  @override
  String get afterHoursCastDeadPixel => 'Píxel morto';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Cae dos bloques eliminados. Se o colles, encolle a barra.';

  @override
  String get afterHoursCastMacroblock => 'Macrobloque';

  @override
  String get afterHoursCastMacroblockLine => 'Un golpe elimínao.';

  @override
  String get afterHoursCastKeyframe => 'Fotograma clave';

  @override
  String get afterHoursCastKeyframeLine =>
      'Aguanta tres golpes e solta un potenciador.';

  @override
  String get afterHoursCastHdrLine =>
      'Unha barra o dobre de ancha durante oito segundos.';

  @override
  String get afterHoursCastBufferNet => 'Búfer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Unha rede baixo a barra que evita un fallo.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Toca para saltar e no aire para cambiar de lado. Desliza cara ao teu lado para esvarar.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Esquerda e Dereita deslizan a barra.';

  @override
  String get remoteMediaNotificationTitle =>
      'Notificación de reprodución remota';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Mostrar os controis multimedia do sistema ao ver contido noutro dispositivo';

  @override
  String get remoteActivityWatching => 'Vendo en Moonfin';

  @override
  String get remoteActivityListening => 'Escoitando en Moonfin';

  @override
  String get clickpadSeeking => 'Permitir o desprazamento co Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Cando esquerda, dereita e os deslizamentos do panel táctil permiten desprazarse polo vídeo. Se non, o primeiro mostra os controis.';

  @override
  String get clickpadSeekingControlsVisible => 'Cando se mostran os controis';

  @override
  String get clickpadSeekingPausedOnly => 'Só en pausa';

  @override
  String get topNavbarStyle => 'Estilo da barra superior';

  @override
  String get topNavbarStyleClassic => 'Clásico';

  @override
  String get topNavbarStyleTabline => 'Liña de pestanas';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'A barra estándar';

  @override
  String get topNavbarStyleTablineHint =>
      'Pestanas de texto subliñadas, sen fondo';

  @override
  String get topNavbarStyleAtlasHint =>
      'As pestanas abren un panel con accesos directos e imaxes';

  @override
  String get sidebarStyle => 'Estilo da barra lateral';

  @override
  String get sidebarStyleClassic => 'Clásico';

  @override
  String get sidebarStyleReel => 'Carrete';

  @override
  String get sidebarStyleMosaic => 'Mosaico';

  @override
  String get sidebarStyleClassicHint => 'A barra lateral estándar';

  @override
  String get sidebarStyleReelHint => 'Unha roda que xira entre as seccións';

  @override
  String get sidebarStyleMosaicHint =>
      'Un panel de recadros coas imaxes das bibliotecas';

  @override
  String navContinueIn(String section) {
    return 'Continuar en $section';
  }

  @override
  String navFeatured(String title) {
    return 'Destacado: $title';
  }

  @override
  String get navOpenMenu => 'Abrir menú';

  @override
  String get navReelSwipeHint => 'Desliza para xirar, toca no centro para ir';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Porque gozas con $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Porque viches';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Porque viches $title';
  }

  @override
  String get siloSectionForYou => 'Para ti';

  @override
  String get siloSectionHiddenGems => 'Xoias ocultas';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Mellor valorados na túa biblioteca';

  @override
  String get siloSectionNextInYourSeries => 'A continuación nas túas series';

  @override
  String get siloSectionPickedFromYourHistory => 'Escollido do teu historial';

  @override
  String get siloSectionPopularOnServer => 'Popular neste servidor';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Gustoulles a perfís coma ti';

  @override
  String get siloSectionRandomPicks => 'Selección aleatoria';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Audiolibros engadidos recentemente';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Libros electrónicos engadidos recentemente';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Engadidos recentemente en $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Manga engadido recentemente';

  @override
  String get siloSectionRecentlyAddedMovies =>
      'Películas engadidas recentemente';

  @override
  String get siloSectionRecentlyAddedTv => 'Series engadidas recentemente';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Audiolibros publicados recentemente';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Libros electrónicos publicados recentemente';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Episodios estreados recentemente en $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Lanzados recentemente en $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Manga publicado recentemente';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Películas estreadas recentemente';

  @override
  String get siloSectionRecommendedForYou => 'Recomendado para ti';

  @override
  String get siloSectionReturningShows => 'Series que volven';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Clásicos de Nadal';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Comedias de Nadal';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Nadal en familia';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Favoritos de Nadal';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Nadal de Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Comedias románticas de Nadal';

  @override
  String get siloSectionSeasonalEasterFaith => 'Historias de Pascua';

  @override
  String get siloSectionSeasonalEasterFamily => 'Películas de Pascua';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Favoritos en familia';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Noite de cine en familia';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Halloween de animación';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween en familia';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Favoritos de Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Terror de Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV de Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Películas de Aninovo';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Debuxos animados do sábado pola mañá';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Favoritos do sábado pola mañá';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Mañás de sábado dos 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Cinema irlandés';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'TV irlandesa';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Éxitos de verán';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Películas clásicas de verán';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nostalxia de verán';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Películas de Acción de Grazas';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Favoritos reconfortantes';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Favoritos de San Valentín';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Historias de amor clásicas';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Dramas románticos';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Comedias románticas de San Valentín';

  @override
  String get siloSectionSeasonalPicks => 'Selección de tempada';

  @override
  String siloSectionTopGenre(String genre) {
    return 'O mellor de $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Mellores escollas de hoxe';

  @override
  String get siloSectionTopRated => 'Mellor valorados';

  @override
  String get siloSectionTopRatedMovies => 'Películas mellor valoradas';

  @override
  String get siloSectionTopRatedTv => 'Series mellor valoradas';

  @override
  String get siloSectionTrendingOnServer => 'Tendencia no servidor';

  @override
  String get siloSectionTrendingThisWeek => 'Tendencia esta semana';

  @override
  String get recordingsScopeMine => 'As miñas';

  @override
  String get recordingsScopeEveryone => 'Todas';

  @override
  String get myRecordings => 'As miñas gravacións';

  @override
  String get myRecordingsEmpty =>
      'Aquí aparecerán as gravacións que programes.';

  @override
  String get addToMyRecordings => 'Engadir ás miñas gravacións';

  @override
  String get addedToMyRecordings => 'Engadida ás miñas gravacións';

  @override
  String get addSeriesToMyRecordings => 'Engadir serie ás miñas gravacións';

  @override
  String ownerRecordingOne(String name) {
    return '$name está gravando isto';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first e $second están gravando isto';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Outros $count usuarios están gravando isto',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name tamén está agardando por isto';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first e $second tamén están agardando por isto';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Outros $count usuarios tamén están agardando por isto',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name tamén ten isto en «As miñas gravacións». Se a cancelas, deterase para todo o mundo.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first e $second tamén teñen isto en «As miñas gravacións». Se a cancelas, deterase para todo o mundo.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Outros $count usuarios tamén teñen isto en «As miñas gravacións». Ao cancelar, detense para todos.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name tamén ten isto en «As miñas gravacións». Ao eliminar, quitarase para todos.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first e $second tamén teñen isto en «As miñas gravacións». Ao eliminar, quitarase para todos.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Outros $count usuarios tamén teñen isto en «As miñas gravacións». Ao eliminar, bórrase para todos.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Manteña';

  @override
  String get sharedCancelForEveryone => 'Cancelar para todos';

  @override
  String get sharedDeleteForEveryone => 'Eliminar para todos';

  @override
  String get sharedSeriesChange =>
      'Outros usuarios tamén gravan esta serie. Os cambios aplícanse a todos.';

  @override
  String get sharedKeepAsIs => 'Manter como está';

  @override
  String get sharedChangeForEveryone => 'Cambiar para todos';

  @override
  String get showOriginalTitle => 'Mostrar título orixinal';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Mostrar o título orixinal nas páxinas de detalles cando sexa distinto do título traducido';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Mostrar o título orixinal nos elementos da biblioteca cando sexa distinto do título traducido';

  @override
  String get originalTitleModeOff => 'Desactivado';

  @override
  String get originalTitleModeReplace => 'Mostrar título orixinal';

  @override
  String get originalTitleModeSubtitle => 'Mostrar como subtítulo';

  @override
  String get originalTitleModeParentheses => 'Mostrar entre parénteses';

  @override
  String get readerLayoutSingle => 'Unha páxina';

  @override
  String get readerLayoutTwoPage => 'Dúas páxinas';

  @override
  String get readerLayoutVertical => 'Vertical';

  @override
  String get readerRightToLeft => 'De dereita a esquerda (manga)';

  @override
  String get readerLeftToRight => 'De esquerda a dereita';

  @override
  String get readerThumbnails => 'Miniaturas';

  @override
  String get readerHighlight => 'Resaltar';

  @override
  String get readerHighlightSaved => 'Resaltado gardado';

  @override
  String get readerTextSelected => 'Texto seleccionado';

  @override
  String get readerSearchInDocument => 'Buscar no documento';

  @override
  String get readerContents => 'Contidos';

  @override
  String get readerHighlights => 'Resaltados';

  @override
  String get readerNoHighlights => 'Aínda non hai resaltados';

  @override
  String get readerSettings => 'Axustes de lectura';

  @override
  String get readerThemeOriginal => 'Orixinal';

  @override
  String get readerThemePaper => 'Papel';

  @override
  String get readerThemeQuiet => 'Tenue';

  @override
  String get readerThemeCalm => 'Sereno';

  @override
  String get readerThemeNight => 'Noite';

  @override
  String get readerFontSystem => 'Sistema';

  @override
  String get readerFontSerif => 'Con serifa';

  @override
  String get readerFontSans => 'Sen serifa';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Xustificar';

  @override
  String get readerBold => 'Negra';

  @override
  String get readerScroll => 'Desprazamento';

  @override
  String get readerInvertColors => 'Inverter as cores';

  @override
  String get readerMarkRead => 'Marcar como lido';

  @override
  String get readerReload => 'Recargar';

  @override
  String get readerFontBook => 'Libro';

  @override
  String get readerLinkFailed => 'Non se puido abrir esta ligazón';

  @override
  String get readerFitPage => 'Axustar á páxina';

  @override
  String get readerFitWidth => 'Axustar ao ancho';

  @override
  String get readerFitHeight => 'Axustar ao alto';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Ler o seguinte número';

  @override
  String get readerPdfWrongPassword => 'Ese contrasinal non abre este PDF';

  @override
  String get shufflePickBadge => 'AXÚDAME A ESCOLLER';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current de $total';
  }

  @override
  String get shufflePickYourAnswers => 'AS TÚAS RESPOSTAS';

  @override
  String get shufflePickChange => 'Cambiar';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'PREGUNTA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Película ou serie?';

  @override
  String get shufflePickTypeSub => 'Escolle unha ou deixa que sexa calquera.';

  @override
  String get shufflePickMovie => 'Unha película';

  @override
  String get shufflePickShow => 'Unha serie';

  @override
  String get shufflePickEither => 'Calquera';

  @override
  String get shufflePickAnythingGoes => 'Vale calquera';

  @override
  String get shufflePickMovieOrShow => 'Película ou serie';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString películas',
      one: '1 película',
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
      other: '$countString series',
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
      other: '$countString títulos',
      one: '1 título',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Que biblioteca?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Só se mostran bibliotecas con películas.';

  @override
  String get shufflePickLibrarySubShows =>
      'Só se mostran bibliotecas con series.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Só se mostran bibliotecas con películas ou series.';

  @override
  String get shufflePickAllLibraries => 'Todas as bibliotecas';

  @override
  String get shufflePickGenreTitle => 'Algún xénero en mente?';

  @override
  String get shufflePickGenreSub => 'Escolle un ou déixao aberto.';

  @override
  String get shufflePickAnyGenre => 'Calquera xénero';

  @override
  String get shufflePickTimeTitle => 'Canto tempo tes?';

  @override
  String get shufflePickTimeSub => 'Só escolleremos películas que encaixen.';

  @override
  String get shufflePickTimeShort => 'Menos de 90 minutos';

  @override
  String get shufflePickTimeShortHint => 'Algo rápido';

  @override
  String get shufflePickTimeNormal => 'Unhas 2 horas';

  @override
  String get shufflePickTimeNormalHint => 'Unha noite de cine normal';

  @override
  String get shufflePickTimeLong => 'Algo épico';

  @override
  String get shufflePickTimeLongHint => 'Benvidas as longas';

  @override
  String get shufflePickDoesntMatter => 'Tanto ten';

  @override
  String get shufflePickAnyLength => 'Calquera duración';

  @override
  String get shufflePickSeenTitle => 'Xa o viches?';

  @override
  String get shufflePickSeenSub =>
      'Escolle algo novo ou volve a un vello favorito.';

  @override
  String get shufflePickSomethingNew => 'Algo novo';

  @override
  String get shufflePickSomethingNewHint => 'Aínda non o vin';

  @override
  String get shufflePickRewatch => 'Algo xa visto';

  @override
  String get shufflePickRewatchHint => 'Un vello favorito';

  @override
  String get shufflePickSeenOrNot => 'Visto ou non';

  @override
  String get shufflePickProgressTitle => 'Algo novo ou seguir vendo?';

  @override
  String get shufflePickProgressSub =>
      'Comeza unha serie nova ou retoma unha que xa comezaches.';

  @override
  String get shufflePickStartNew => 'Comezar algo novo';

  @override
  String get shufflePickStartNewHint => 'Series que non comezaches';

  @override
  String get shufflePickKeepWatching => 'Seguir vendo';

  @override
  String get shufflePickKeepWatchingHint => 'Retoma onde o deixaches';

  @override
  String get shufflePickNewOrStarted => 'Novo ou comezado';

  @override
  String get shufflePickSurprise => 'Sorpréndeme';

  @override
  String get shufflePickPicked => 'ESCOLLIDO PARA TI';

  @override
  String get shufflePickClosest => 'MELLOR COINCIDENCIA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nada coincidiu con todas as respostas, polo que esta escolla ignora as túas respostas de $answers.',
      one:
          'Nada coincidiu con todas as respostas, polo que esta escolla ignora a túa resposta de $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'visto ou non';

  @override
  String get shufflePickRelaxProgress => 'novo ou comezado';

  @override
  String get shufflePickRelaxTime => 'duración';

  @override
  String get shufflePickRelaxGenre => 'xénero';

  @override
  String get shufflePickRelaxLibrary => 'biblioteca';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first e $second';
  }

  @override
  String get shufflePickMoreInfo => 'Máis información';

  @override
  String get shufflePickNotThisOne => 'Este non';

  @override
  String get shufflePickShuffleAgain => 'Sortear de novo';

  @override
  String get shufflePickStartOver => 'Comezar de novo';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Escolla $current de $totalString coincidencias',
      one: 'Escolla $current de 1 coincidencia',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TAMÉN ENCAIXAN';

  @override
  String get shufflePickInProgress => 'En curso';

  @override
  String get shufflePickNothing => 'Non hai nada para escoller';

  @override
  String get shufflePickLoadFailed => 'Non se puido cargar desde o servidor.';

  @override
  String get subtitleSyncTitle => 'Sincronizar co audio';

  @override
  String get subtitleSyncAction => 'Sincronizar';

  @override
  String get subtitleSyncReset => 'Restablecer sincronización';

  @override
  String get subtitleSyncOriginalTiming => 'Sincronización orixinal';

  @override
  String get subtitleSyncHint =>
      'O servidor escoita o audio e axusta os subtítulos para que coincidan. Nun vídeo longo isto pode levar uns minutos.';

  @override
  String get subtitleSyncQueued => 'Agardando polo servidor';

  @override
  String get subtitleSyncAnalyzing => 'Escoitando o audio';

  @override
  String get subtitleSyncMatching => 'Aliñando os subtítulos';

  @override
  String get subtitleSyncAlreadySynced =>
      'Os subtítulos xa coinciden co audio.';

  @override
  String get subtitleSyncNoMatch =>
      'Estes subtítulos non coinciden co audio. É probable que sexan doutra versión.';

  @override
  String get subtitleSyncNoAudio =>
      'O servidor non pode ler o audio deste vídeo.';

  @override
  String get subtitleSyncUnavailable =>
      'O servidor non pode sincronizar os subtítulos agora mesmo. Téntao de novo máis tarde.';

  @override
  String get subtitleSyncChanged =>
      'Os subtítulos cambiaron mentres se sincronizaban. Téntao de novo.';

  @override
  String get subtitleSyncFailed => 'Non se puideron sincronizar os subtítulos.';

  @override
  String get subtitleSyncResetDone => 'Restaurouse a sincronización orixinal.';

  @override
  String get subtitleSyncError =>
      'Non se puido conectar coa sincronización de subtítulos do servidor.';

  @override
  String get subtitleSyncForbidden =>
      'Esta conta non pode sincronizar subtítulos.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sincronizado ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'O servidor segue sincronizando. O novo axuste de tempo mostrarase a próxima vez que se carguen os subtítulos.';

  @override
  String get favoriteMoviesRow => 'Películas favoritas';

  @override
  String get favoriteSeriesRow => 'Series favoritas';

  @override
  String get favoriteEpisodesRow => 'Episodios favoritos';

  @override
  String get favoritePeopleRow => 'Persoas favoritas';

  @override
  String get favoriteArtistsRow => 'Artistas favoritos';

  @override
  String get favoriteMusicVideosRow => 'Vídeos musicais favoritos';

  @override
  String get favoriteAlbumsRow => 'Álbums favoritos';

  @override
  String get favoriteSongsRow => 'Cancións favoritas';

  @override
  String get imdbListsTitle => 'Listas de IMDb';

  @override
  String get imdbListsSubtitle => 'Ordenar as filas das listas de IMDb.';

  @override
  String get tmdbListsTitle => 'Listas de TMDB';

  @override
  String get tmdbListsSubtitle => 'Ordenar as filas das listas de TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'É necesario configurar a clave da API de TMDB nos axustes de Moonbase para usar esta función.';

  @override
  String get seerrRowsTitle => 'Filas de Seerr';

  @override
  String get seerrRowsSubtitle =>
      'Configurar as filas de descubrimento de Seerr.';

  @override
  String get customRowsTitle => 'Filas personalizadas';

  @override
  String get customRowsSubtitle =>
      'AVANZADO: Configura filas personalizadas na pantalla de inicio desde distintas fontes.';

  @override
  String get mediaTypeBadgesTitle => 'Insignias de tipo de contido';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Mostrar as etiquetas PELÍCULA / SERIE nas tarxetas externas da fila de inicio';

  @override
  String get refreshCustomRowsTitle => 'Actualizar filas personalizadas';

  @override
  String get refreshCustomRowsSubtitle =>
      'Forza unha actualización completa das cachés das filas personalizadas.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Actualizando filas personalizadas';

  @override
  String get refreshCustomRowsProgressBody =>
      'Recargando as túas filas personalizadas e actualizando as súas cachés...';

  @override
  String get refreshCustomRowsDone =>
      'Actualizáronse as túas filas personalizadas.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Non se puideron actualizar as filas personalizadas: $detail';
  }

  @override
  String get rewatchRowTitle => 'Volver ver';

  @override
  String get displayRewatchRow => 'Mostrar a fila de volver ver';

  @override
  String get displayRewatchRowSubtitle =>
      'Mostra a fila «Volver ver» nas seccións de Inicio.';

  @override
  String get rewatchSortDescription =>
      'Escolle o método de ordenación para os elementos completados';

  @override
  String get rewatchSortRecentlyWatched => 'Vistos recentemente';

  @override
  String get rewatchSortRandom => 'Aleatorio';

  @override
  String get rewatchIncludeMovies => 'Incluír películas';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Mostra películas vistas na fila «Volver ver»';

  @override
  String get rewatchIncludeShows => 'Incluír series';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Mostra series vistas na fila «Volver ver»';

  @override
  String get rewatchIncludeCollections => 'Incluír coleccións';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Mostra coleccións vistas na fila «Volver ver»';

  @override
  String get homeRowKindCollections => 'Fila de coleccións';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Fila de coleccións de $server';
  }

  @override
  String get homeRowKindGenres => 'Fila de xéneros';

  @override
  String get homeRowKindPlaylists => 'Fila de listas de reprodución';

  @override
  String get homeRowKindAudio => 'Fila de audio';

  @override
  String get stillWatchingPromptDescription =>
      'Preguntar se queres seguir vendo tras X episodios consecutivos.';

  @override
  String get audioRedetectTitle =>
      'Volver detectar e aplicar os axustes recomendados';

  @override
  String get audioRedetectSubtitle =>
      'Volve executar a detección de audio e restablece os axustes recomendados.';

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
