// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Mieszany';

  @override
  String get animeMarkerAnimeCanon => 'Kanon anime';

  @override
  String get animeMarkerMangaCanon => 'Kanon mangi';

  @override
  String get animeMarkerSubbed => 'Z napisami';

  @override
  String get animeMarkerDubbed => 'Z dubbingiem';

  @override
  String get animeMarkerSubbedAndDubbed => 'Napisy / dubbing';

  @override
  String get animeMarkerSubbedShort => 'Napisy';

  @override
  String get animeMarkerDubbedShort => 'Dubbing';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Napisy/Dubbing';

  @override
  String get animeMarkerPending => 'Oczekuje';

  @override
  String get animeMarkerRecap => 'Przypomnienie';

  @override
  String get interfaceLanguage => 'Język interfejsu';

  @override
  String get systemLanguageDefault => 'Domyślny język systemu';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signingIn => 'Logowanie...';

  @override
  String get empty => 'Pusto';

  @override
  String connectingToServer(String serverName) {
    return 'Łączenie z $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Hasło';

  @override
  String get username => 'Nazwa użytkownika';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Wpisz ten kod w panelu internetowym swojego serwera:';

  @override
  String get quickConnectScanHint =>
      'Lub zeskanuj ten kod telefonem zalogowanym na Twoim serwerze';

  @override
  String get quickConnectTapOrScanHint =>
      'Dotknij, aby zatwierdzić w przeglądarce, lub zeskanuj ten kod innym urządzeniem';

  @override
  String get timesUpTitle => 'Czas minął';

  @override
  String get timesUpMessage => 'To konto jest teraz niedostępne.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Konto użytkownika $name nie jest teraz dostępne.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Wróć za $minutes minuty',
      many: 'Wróć za $minutes minut',
      few: 'Wróć za $minutes minuty',
      one: 'Wróć za $minutes minutę',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Możesz korzystać ponownie dzisiaj o $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Możesz korzystać ponownie jutro o $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Możesz korzystać ponownie $day o $time.';
  }

  @override
  String get waitingForAuthorization => 'Oczekiwanie na autoryzację...';

  @override
  String get back => 'Cofnij';

  @override
  String get serverUnavailable => 'Serwer jest niedostępny';

  @override
  String get loginFailed => 'Logowanie nie powiodło się';

  @override
  String get loginForbidden =>
      'W tej chwili nie można się zalogować na to konto. Może to być spowodowane próbą logowania poza dozwolonymi godzinami, blokadą konta lub jego wyłączeniem. Spróbuj ponownie później lub zapytaj administratora.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect niedostępne: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect niedostępne ($status): $detail';
  }

  @override
  String get whosWatching => 'Kto ogląda?';

  @override
  String get signedInOnThisDevice => 'Zalogowano na tym urządzeniu';

  @override
  String get pinRequired => 'PIN wymagany';

  @override
  String get passwordRequired => 'Hasło wymagane';

  @override
  String continueAsUser(String name) {
    return 'Kontynuuj jako $name';
  }

  @override
  String switchToUser(String name) {
    return 'Zmień na $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Zalogowano jako $user na $server';
  }

  @override
  String get accountActive => 'Aktywny';

  @override
  String get profilePictureChange => 'Zmień zdjęcie';

  @override
  String get profilePictureRemove => 'Usuń zdjęcie';

  @override
  String get profilePictureEditHint => 'Zmień zdjęcie profilowe';

  @override
  String profilePictureUnsupported(String server) {
    return 'Tego obrazu nie można użyć jako zdjęcie profilowe na $server';
  }

  @override
  String get profilePictureFailed =>
      'Nie udało się zaktualizować zdjęcia profilowego';

  @override
  String get avatarPickerTitle => 'Choose an avatar';

  @override
  String get avatarPickerSubtitle =>
      'To zostanie Twoim zdjęciem profilowym na tym serwerze.';

  @override
  String get avatarPickerPeople => 'Osoby';

  @override
  String get avatarPickerAnimals => 'Zwierzęta';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Zaktualizowano zdjęcie profilowe';

  @override
  String get avatarPickerUploadPhoto => 'Prześlij zdjęcie';

  @override
  String get avatarPickerNow => 'Teraz';

  @override
  String get avatarPickerNew => 'Nowe';

  @override
  String get avatarPickerYourPicture => 'Twoje obecne zdjęcie';

  @override
  String get avatarPickerKeepCurrent => 'Zachowaj obecne zdjęcie';

  @override
  String get addUser => 'Dodaj użytkownika';

  @override
  String get selectServer => 'Wybierz serwer';

  @override
  String appVersionFooter(String version) {
    return 'Wersja Moonfin $version';
  }

  @override
  String get savedServers => 'Zapisane serwery';

  @override
  String get discoveredServers => 'Wykryte serwery';

  @override
  String get noneFound => 'Nie znaleziono';

  @override
  String get unableToConnectToServer => 'Nie można połączyć się z serwerem';

  @override
  String get addServer => 'Dodaj serwer';

  @override
  String get embyConnect => 'Połącz z Emby';

  @override
  String get removeServer => 'Usuń serwer';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Usunąć „$serverName” z listy serwerów?';
  }

  @override
  String get cancel => 'Anuluj';

  @override
  String get remove => 'Usuń';

  @override
  String get connectToServer => 'Połącz się z serwerem';

  @override
  String get serverAddress => 'Adres serwera';

  @override
  String get serverAddressHint => 'https://twój-serwer.example.com';

  @override
  String get connect => 'Połącz';

  @override
  String get secureStorageUnavailable => 'Bezpieczny magazyn niedostępny';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nie mógł uzyskać dostępu do pęku kluczy systemowych. Logowanie może być kontynuowane, ale bezpieczne przechowywanie tokenów może być niedostępne do czasu odblokowania pęku kluczy.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Motyw aplikacji';

  @override
  String get detailScreenStyle => 'Styl widoku szczegółów';

  @override
  String get detailScreenStyleSubtitle =>
      'Wygląd strony filmów i seriali po otwarciu.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Używane dla muzyki, książek i list odtwarzania, gdy układ $themeName jest aktywny';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasyczny';

  @override
  String get detailScreenStyleModern => 'Nowoczesny';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Więcej akcji';

  @override
  String get spotlightCastCrewStudios => 'Obsada, twórcy i wytwórnie';

  @override
  String get spotlightChaptersExtras => 'Rozdziały i materiały dodatkowe';

  @override
  String get spotlightFileDetails => 'Szczegóły pliku';

  @override
  String get spotlightSimilarRecommendations => 'Podobne i polecane';

  @override
  String get spotlightSeasonsEpisodes => 'Sezony i odcinki';

  @override
  String get spotlightMoreEpisodes => 'Więcej odcinków';

  @override
  String get spotlightFilmography => 'Filmografia';

  @override
  String get spotlightCollectionsCard => 'Kolekcje';

  @override
  String get spotlightPlaylistOrder => 'Kolejność playlisty';

  @override
  String get spotlightMoviesAndShows => 'Filmy i seriale';

  @override
  String get spotlightSimilarSeerr => 'Podobne (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Polecane (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoby',
      many: '$count osób',
      few: '$count osoby',
      one: '$count osoba',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count informacji',
      many: '$count informacji',
      few: '$count informacje',
      one: '$count informacja',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagu',
      many: '$count tagów',
      few: '$count tagi',
      one: '$count tag',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wytwórni',
      many: '$count wytwórni',
      few: '$count wytwórnie',
      one: '$count wytwórnia',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rozdziału',
      many: '$count rozdziałów',
      few: '$count rozdziały',
      one: '$count rozdział',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count materiału dodatkowego',
      many: '$count materiałów dodatkowych',
      few: '$count materiały dodatkowe',
      one: '$count materiał dodatkowy',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonu',
      many: '$count sezonów',
      few: '$count sezony',
      one: '$count sezon',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odcinka',
      many: '$count odcinków',
      few: '$count odcinki',
      one: '$count odcinek',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmu',
      many: '$count filmów',
      few: '$count filmy',
      one: '$count film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serialu',
      many: '$count seriali',
      few: '$count seriale',
      one: '$count serial',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utworu',
      many: '$count utworów',
      few: '$count utwory',
      one: '$count utwór',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumu',
      many: '$count albumów',
      few: '$count albumy',
      one: '$count album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolekcji',
      many: '$count kolekcji',
      few: '$count kolekcje',
      one: '$count kolekcja',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tytułu',
      many: '$count tytułów',
      few: '$count tytuły',
      one: '$count tytuł',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistyczny';

  @override
  String get detailScreenStyleStage => 'Scena';

  @override
  String get detailScreenStylePremiere => 'Premiera';

  @override
  String get detailScreenStyleQuickLook => 'Szybki podgląd';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Otwórz pełną stronę';

  @override
  String get quickLookBackToClose => 'Back to close';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played z $total';
  }

  @override
  String get expandedTabs => 'Rozszerzone zakładki';

  @override
  String get expandedTabsSubtitle =>
      'Automatycznie pokazuj treść zakładki podczas przeglądania. Wyłącz, aby otwierać i zamykać zakładki ręcznie.';

  @override
  String get showTechnicalDetails => 'Pokazuj szczegóły techniczne';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Pokazuj informacje o kodeku, rozdzielczości i strumieniu w podsumowaniu banera';

  @override
  String get detailShowFullDate => 'Pokaż pełną datę';

  @override
  String get detailShowFullDateSubtitle =>
      'Wyświetlaj pełną datę premiery lub emisji zamiast samego roku na stronach szczegółowych';

  @override
  String get recommendationSystem => 'System rekomendacji';

  @override
  String get recommendationSystemSubtitle =>
      'Użyj algorytmu „Moonfin poleca” działającego na lokalnej bibliotece, silnika „Serwer poleca” z Twojego serwera multimediów lub internetowych metryk podobieństwa TMDb. Uwaga: rekomendacje internetowe wymagają integracji z Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin poleca';

  @override
  String get recommendationSystemJellyfin => 'Serwer poleca';

  @override
  String get recommendationSystemTmdb => 'Podobieństwo TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrydowy';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Zastosuj limit klasyfikacji wiekowej';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ogranicz sugestie Moonfin do klasyfikacji wiekowej wybranego materiału';

  @override
  String get interfaceStyle => 'Styl interfejsu';

  @override
  String get interfaceStyleSubtitle =>
      'Tryb automatyczny dopasowuje wygląd do urządzenia. Wybierz Apple lub Material, aby wymusić konkretny styl.';

  @override
  String get appIcon => 'Ikona aplikacji';

  @override
  String get appIconClassic => 'Klasyczny';

  @override
  String get appIconDeepSea => 'Głębokie morze';

  @override
  String get appIconPearl => 'Perła';

  @override
  String get appIconAurora => 'Zorza';

  @override
  String get appIconDusk => 'Zmierzch';

  @override
  String get appIconEmber => 'Żar';

  @override
  String get appIconLagoon => 'Laguna';

  @override
  String get appIconGilded => 'Pozłacana';

  @override
  String get appIconNeon => 'Neonowa';

  @override
  String get appIconGraphite => 'Grafitowa';

  @override
  String get appIconBlossom => 'Kwitnąca';

  @override
  String get appIconStarlight => 'Gwiaździsta';

  @override
  String get appIconAndroidCloses =>
      'Aplikacja Moonfin zostanie zamknięta, aby zmienić ikonę. Otwórz ją ponownie za pomocą nowej ikony.';

  @override
  String get interfaceStyleAutomatic => 'Automatyczny';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Układ interfejsu';

  @override
  String get interfaceLayoutSubtitle =>
      'Zmień wykryty układ, jeśli urządzenie zostało rozpoznane nieprawidłowo. Uruchom Moonfin ponownie, aby zastosować zmiany.';

  @override
  String get interfaceLayoutAutomatic => 'Automatyczny';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Komputer';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Jakość efektu szkła';

  @override
  String get oledMode => 'Tryb OLED';

  @override
  String get oledModeSubtitle =>
      'Pogłębia czerń i podkreśla grafikę. Najlepiej wygląda na ekranach OLED.';

  @override
  String get oledModeSubtle => 'Subtelny';

  @override
  String get oledModeVivid => 'Intensywny';

  @override
  String get glassQualitySubtitle =>
      'Automatycznie wybiera najlepszy efekt szkła dla tego urządzenia. Pełny wymusza rzeczywiste rozmycie, a Zmniejszony używa lżejszego efektu szkła, który mniej obciąża GPU.';

  @override
  String get glassQualityAuto => 'Automatycznie';

  @override
  String get glassQualityFull => 'Pełny';

  @override
  String get glassQualityReduced => 'Zmniejszony';

  @override
  String get performanceMode => 'Wydajność';

  @override
  String get performanceModeSubtitle =>
      'Tryb automatyczny ocenia możliwości urządzenia i ogranicza funkcje na urządzeniach z małą ilością pamięci. Przechowuje mniej obrazów w pamięci i wyświetla zwiastuny jako nieruchome obrazy. Zmiany zostaną w pełni zastosowane przy następnym uruchomieniu.';

  @override
  String get performanceModeAuto => 'Automatyczna';

  @override
  String get performanceModeStandard => 'Standardowa';

  @override
  String get performanceModeReduced => 'Ograniczona';

  @override
  String get rendererMode => 'Silnik renderowania';

  @override
  String get rendererModeSubtitle =>
      'Tryb automatyczny używa silnika Impeller na urządzeniach, na których działa on płynnie, a na pozostałych korzysta ze Skia. Wybierz Skia, jeśli animacje lub wideo nie wyświetlają się prawidłowo. Zmiana zostanie zastosowana przy następnym uruchomieniu aplikacji.';

  @override
  String get rendererModeAuto => 'Automatycznie';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Wyłączone, ponieważ wydajność tego urządzenia jest ustawiona na „Ograniczona”';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Zastosuj niestandardowy motyw i wybierz interfejs inspirowany stylem Apple lub Material.';

  @override
  String get customThemeTitle => 'Niestandardowy motyw';

  @override
  String get customThemeSubtitle =>
      'Niestandardowe motywy zmieniają wygląd Moonfin. Wybierz opcję najlepiej pasującą do Twojego stylu.';

  @override
  String get keyboardStyle => 'Styl klawiatury';

  @override
  String get keyboardStyleDescription =>
      'Systemowa korzysta z wbudowanej klawiatury telewizora. Klasyczna to oryginalna klawiatura Moonfin. Szklana to półprzezroczysty panel z większymi klawiszami. Zadockowana zajmuje dolną część ekranu i wyświetla wpisywany tekst nad klawiszami.';

  @override
  String get keyboardStyleNative => 'Systemowa';

  @override
  String get keyboardStyleClassic => 'Klasyczna';

  @override
  String get keyboardStyleGlass => 'Szklana';

  @override
  String get keyboardStyleDocked => 'Zadokowana';

  @override
  String get keyboardSpace => 'spacja';

  @override
  String get keyboardHoldForAccents => 'hold for accents';

  @override
  String get keyboardClose => 'zamknij';

  @override
  String get controller => 'Kontroler';

  @override
  String get gamepadNavigation => 'Nawigacja kontrolerem';

  @override
  String get gamepadNavigationDescription =>
      'Pozwala używać podłączonego kontrolera do przesuwania zaznaczenia i wybierania pozycji';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'Klasyczny, czysty styl Moonfin.';

  @override
  String get themeNeonPulse => 'Neonowy Puls';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave z magentową poświatą, cyjanowym tekstem i silniejszym kontrastem chromu';

  @override
  String get themeGlass => 'Szklany';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass z gradientowym tłem, matowymi powierzchniami i akcentem w kolorze Apple-blue';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikselowy styl z grubą paletą kolorów, kanciastymi ramkami, twardymi cieniami i pikselową czcionką';

  @override
  String get embyConnectSignInSubtitle =>
      'Zaloguj się na swoje konto Emby Connect';

  @override
  String get emailOrUsername => 'E-mail lub nazwa użytkownika';

  @override
  String get selectAServer => 'Wybierz serwer';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get noLinkedServers =>
      'Brak serwerów połączonych z tym kontem Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nieprawidłowe dane logowania Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Nieprawidłowa nazwa użytkownika lub hasło Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serwer nie obsługuje logowania przez Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Błąd sieci podczas łączenia z Emby Connect lub wybranym serwerem';

  @override
  String get signInWithPlex => 'Zaloguj się przez Plex';

  @override
  String get plexLinkInstructions =>
      'Przejdź na stronę plex.tv/link na dowolnym urządzeniu i wpisz ten kod';

  @override
  String get plexOpenLink => 'Otwórz plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Oczekiwanie na zatwierdzenie kodu...';

  @override
  String get plexSignInWithPassword => 'Zaloguj się za pomocą hasła';

  @override
  String get plexVerificationCode => 'Kod weryfikacyjny';

  @override
  String get plexNoServers => 'Nie znaleziono serwerów Plex na tym koncie';

  @override
  String get loadingLinkedServers => 'Pobieranie listy serwerów...';

  @override
  String get connectingToServerEllipsis => 'Łączenie z serwerem...';

  @override
  String get noReachableAddress => 'Nie podano osiągalnego adresu';

  @override
  String get invalidServerExchangeResponse =>
      'Nieprawidłowa odpowiedź podczas komunikacji z serwerem';

  @override
  String unableToConnectTo(String target) {
    return 'Nie można połączyć się z $target';
  }

  @override
  String get exitApp => 'Wyjść z Moonfin?';

  @override
  String get exitAppConfirmation => 'Czy na pewno chcesz wyjść?';

  @override
  String get exit => 'Wyjdź';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Wstrzymano';

  @override
  String get gameSaveState => 'Zapisz stan';

  @override
  String get games => 'Gry';

  @override
  String get gameLoadState => 'Wczytaj stan';

  @override
  String get gameFastForward => 'Przewijanie do przodu';

  @override
  String get gameOrientation => 'Orientacja gry';

  @override
  String get gameOrientationSubtitle => 'Orientacja ekranu podczas grania';

  @override
  String get landscape => 'Pozioma';

  @override
  String get portrait => 'Pionowa';

  @override
  String get gameEmulatorSettings => 'Opcje emulatora';

  @override
  String get gameNoCoreOptions => 'Ten rdzeń nie ma żadnych opcji do zmiany.';

  @override
  String get gameHoldToOpenMenu => 'Przytrzymaj aby otworzyć menu';

  @override
  String get gameKeepPlaying => 'Graj dalej';

  @override
  String get gameSaveAndExit => 'Zapisz i wyjdź';

  @override
  String get gameExitGame => 'Wyjdź z gry';

  @override
  String get gameSavingBeforeExit => 'Zapisywanie…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Could not save state. Still playing.';

  @override
  String get gamePlaybackUnsupported =>
      'Odtwarzanie gier nie jest jeszcze obsługiwane na tym urządzeniu.';

  @override
  String get noHomeRowsLoaded => 'Nie udało się wczytać sekcji ekranu głównego';

  @override
  String get noHomeRowsHint =>
      'Spróbuj odświeżyć stronę lub zmniejszyć liczbę aktywnych sekcji na ekranie głównym.';

  @override
  String get retryHomeRows => 'Odśwież sekcje';

  @override
  String get guide => 'Program TV';

  @override
  String get recordings => 'Nagrania';

  @override
  String get schedule => 'Harmonogram';

  @override
  String get series => 'Seriale';

  @override
  String get noItemsFound => 'Nie znaleziono żadnych pozycji';

  @override
  String get home => 'Strona główna';

  @override
  String get browseAll => 'Przeglądaj wszystko';

  @override
  String get genres => 'Gatunki';

  @override
  String get collectionPlaceholder => 'Tutaj pojawią się pozycje z kolekcji';

  @override
  String get browseByLetter => 'Alfabetycznie';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Tutaj pojawi się lista alfabetyczna';

  @override
  String get suggestions => 'Sugestie';

  @override
  String get suggestionsPlaceholder => 'Tutaj pojawią się sugerowane pozycje';

  @override
  String get failedToLoadLibraries => 'Nie udało się wczytać bibliotek';

  @override
  String get noLibrariesFound => 'Nie znaleziono bibliotek';

  @override
  String get library => 'Biblioteka';

  @override
  String get displaySettings => 'Ustawienia wyświetlania';

  @override
  String get allGenres => 'Wszystkie gatunki';

  @override
  String get noGenresFound => 'Nie znaleziono gatunków';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nie udało się wczytać folderu: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ten folder jest pusty';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
    );
    return '$_temp0';
  }

  @override
  String get failedToLoadFavorites => 'Nie udało się wczytać ulubionych';

  @override
  String get retry => 'Ponów';

  @override
  String get noFavoritesYet => 'Nie ma jeszcze ulubionych';

  @override
  String get favorites => 'Ulubione';

  @override
  String totalCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
    );
    return '$_temp0';
  }

  @override
  String get continuing => 'W trakcie';

  @override
  String get ended => 'Zakończone';

  @override
  String get seriesStatusUnreleased => 'Przed premierą';

  @override
  String get sortAndFilter => 'Sortuj i filtruj';

  @override
  String get type => 'Typ';

  @override
  String get sortBy => 'Sortuj według';

  @override
  String get display => 'Wyświetlanie';

  @override
  String get imageType => 'Typ obrazu';

  @override
  String get posterSize => 'Rozmiar plakatu';

  @override
  String get small => 'Mały';

  @override
  String get medium => 'Średni';

  @override
  String get large => 'Duży';

  @override
  String get extraLarge => 'Bardzo duży';

  @override
  String get uiScaleGrandparents => 'Dla dziadków';

  @override
  String get uiScaleGreatGrandparents => 'Dla pradziadków';

  @override
  String get scrollDirection => 'Kierunek przewijania';

  @override
  String get scrollDirectionVertical => 'Pionowy';

  @override
  String get scrollDirectionHorizontal => 'Poziomy';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Gatunki';
  }

  @override
  String get views => 'Widoki';

  @override
  String get albums => 'Albumy';

  @override
  String get albumArtists => 'Wykonawcy albumu';

  @override
  String get artists => 'Wykonawcy';

  @override
  String get bookmarks => 'Zakładki';

  @override
  String get noSavedBookmarks =>
      'Nie ma jeszcze zapisanych zakładek dla tego tytułu.';

  @override
  String get openBook => 'Otwórz książkę';

  @override
  String get chapter => 'Rozdział';

  @override
  String get page => 'Strona';

  @override
  String get bookmark => 'Zakładka';

  @override
  String get justNow => 'Przed chwilą';

  @override
  String minutesAgo(int count) {
    return '${count}m temu';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h temu';
  }

  @override
  String daysAgo(int count) {
    return '${count}d temu';
  }

  @override
  String get discoverySubjects => 'Tematy';

  @override
  String get apply => 'Zastosuj';

  @override
  String get openLink => 'Otwórz link';

  @override
  String get scanWithYourPhone => 'Zeskanuj telefonem';

  @override
  String get audiobookGenres => 'Gatunki audiobooków';

  @override
  String get scrollLeft => 'Przewiń w lewo';

  @override
  String get scrollRight => 'Przewiń w prawo';

  @override
  String get scrollToTop => 'Przewiń na górę';

  @override
  String get couldNotLoadGenre => 'Nie można teraz wczytać tego gatunku.';

  @override
  String get continueReading => 'Kontynuuj czytanie';

  @override
  String get savedHighlights => 'Zapisane fragmenty';

  @override
  String get continueListening => 'Kontynuuj słuchanie';

  @override
  String get listen => 'Słuchaj';

  @override
  String get resume => 'Kontynuuj';

  @override
  String get failedToLoadLibrary => 'Nie udało się wczytać biblioteki';

  @override
  String get popularNow => 'Popularne teraz';

  @override
  String get savedForLater => 'Zapisane na później';

  @override
  String get topListens => 'Najczęściej słuchane';

  @override
  String get unreadDiscoveries => 'Nieprzeczytane propozycje';

  @override
  String get pickUpAgain => 'Wróć do czytania';

  @override
  String get bookHighlightsDescription =>
      'Twoje książki z zaznaczeniami, dodane do ulubionych lub z zapisanym postępem czytania.';

  @override
  String get handPickedFromLibrary => 'Starannie wybrane z Twojej biblioteki.';

  @override
  String get handPickedFromListeningQueue =>
      'Starannie wybrane z Twojej kolejki słuchania.';

  @override
  String get booksWithHighlights =>
      'Książki z zaznaczeniami, dodane do ulubionych lub z zapisanym postępem czytania.';

  @override
  String get jumpBackNarration =>
      'Wróć do słuchania dokładnie tam, gdzie skończyłeś.';

  @override
  String get unreadBooksReady => 'Nieprzeczytane książki na wolną chwilę.';

  @override
  String get quickAccessFavorites =>
      'Szybki dostęp do książek, do których ciągle wracasz.';

  @override
  String get searchAudiobooks => 'Wyszukaj audiobooki';

  @override
  String get searchYourLibrary => 'Szukaj w bibliotece';

  @override
  String get pickUpStory =>
      'Kontynuuj historię w miejscu, w którym ją przerwałeś';

  @override
  String get savedPlacesChapters =>
      'Twoje zapisane miejsca i niedokończone rozdziały';

  @override
  String authorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autora',
      many: '$count autorów',
      few: '$count autorzy',
      one: '1 autor',
    );
    return '$_temp0';
  }

  @override
  String genresCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gatunku',
      many: '$count gatunków',
      few: '$count gatunki',
      one: '$count gatunek',
    );
    return '$_temp0';
  }

  @override
  String percentCompleted(int percent) {
    return 'Przeczytano $percent%';
  }

  @override
  String get readyWhenYouAre => 'Czekamy, aż zaczniesz';

  @override
  String get details => 'Szczegóły';

  @override
  String get listeningRoom => 'Strefa słuchania';

  @override
  String get bookmarksAndProgress => 'Zakładki i postęp';

  @override
  String titlesArrangedForBrowsing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tytułu dostępnego do przeglądania',
      many: '$count tytułów dostępnych do przeglądania',
      few: '$count tytuły dostępne do przeglądania',
      one: '$count tytuł dostępny do przeglądania',
    );
    return '$_temp0.';
  }

  @override
  String get titles => 'Tytuły';

  @override
  String get allTitles => 'Wszystkie tytuły';

  @override
  String get authors => 'Autorzy';

  @override
  String get browseByAuthor => 'Przeglądaj według autora';

  @override
  String get browseByGenre => 'Przeglądaj według gatunku';

  @override
  String get discover => 'Odkrywaj';

  @override
  String get noBookmarkedItems => 'Nie masz jeszcze żadnych zakładek';

  @override
  String get nothingMatchesSection =>
      'Nic jeszcze nie pasuje do tej sekcji. Wybierz inną kartę lub wróć po zakończeniu synchronizacji biblioteki.';

  @override
  String get audiobooks => 'Audiobooki';

  @override
  String noLabelFound(String label) {
    return 'Nie znaleziono $label';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Filtry';

  @override
  String get readingStatus => 'Stan czytania';

  @override
  String get playedStatus => 'Stan obejrzenia';

  @override
  String get readStatus => 'Przeczytane';

  @override
  String get watched => 'Obejrzane';

  @override
  String get unread => 'Nieprzeczytana';

  @override
  String get unwatched => 'Nieobejrzane';

  @override
  String get seriesStatus => 'Status serialu';

  @override
  String get allLibraries => 'Wszystkie biblioteki';

  @override
  String get books => 'Książki';

  @override
  String get latestBooks => 'Najnowsze książki';

  @override
  String get latestAudiobooks => 'Najnowsze audiobooki';

  @override
  String get latestComics => 'Ostatnio dodane komiksy';

  @override
  String get comics => 'Komiksy';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count książek',
      many: '$count książek',
      few: '$count książki',
      one: '1 książka',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Książka';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String get bookFormatComic => 'Komiks';

  @override
  String get noBooksFound => 'Nie znaleziono książek';

  @override
  String get noBooksFoundDescription =>
      'Ta biblioteka nie zawiera jeszcze żadnych książek, audiobooków ani komiksów.';

  @override
  String bookPercentRead(int percent) {
    return 'Przeczytano $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Pozostało $time';
  }

  @override
  String get bookHeroRead => 'Czytaj';

  @override
  String get bookHeroListen => 'Słuchaj';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Nieznany autor';

  @override
  String get uncategorized => 'Bez kategorii';

  @override
  String get overview => 'Przegląd';

  @override
  String get noLibrivoxDescription =>
      'LibriVox nie dostarczył jeszcze opisu dla tego tytułu.';

  @override
  String get readers => 'Lektorzy';

  @override
  String get openLinks => 'Otwórz linki';

  @override
  String get librivoxPage => 'Strona LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'Kanał RSS';

  @override
  String get downloadZip => 'Pobierz ZIP';

  @override
  String sectionCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekcji',
      many: '$count sekcji',
      few: '$count sekcje',
      one: '$count sekcja',
    );
    return '$_temp0';
  }

  @override
  String firstPublished(int year) {
    return 'Pierwsze wydanie $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Open Library nie ma jeszcze opisu tego tytułu.';

  @override
  String get subjects => 'Tematy';

  @override
  String get all => 'Wszystko';

  @override
  String booksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count książki',
      many: '$count książek',
      few: '$count książki',
      one: '$count książka',
    );
    return '$_temp0';
  }

  @override
  String get couldNotLoadSubject => 'Nie udało się wczytać tego tematu.';

  @override
  String get audiobookDetails => 'Szczegóły audiobooka';

  @override
  String authorsCountTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autora',
      many: '$count autorów',
      few: '$count autorów',
      one: '$count autor',
    );
    return '$_temp0';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiobooków',
      many: '$count audiobooków',
      few: '$count audiobooki',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lista utworów';

  @override
  String get itemListPlaceholder => 'Tutaj pojawi się lista pozycji';

  @override
  String get failedToLoad => 'Nie udało się wczytać';

  @override
  String get delete => 'Usuń';

  @override
  String get save => 'Zapisz';

  @override
  String get moreLikeThis => 'Więcej podobnych';

  @override
  String get castAndCrew => 'Obsada i twórcy';

  @override
  String get collection => 'Kolekcja';

  @override
  String get episodes => 'Odcinki';

  @override
  String get nextUp => 'Następne';

  @override
  String get seasons => 'Sezony';

  @override
  String get chapters => 'Rozdziały';

  @override
  String get features => 'Dodatki specjalne';

  @override
  String get movies => 'Filmy';

  @override
  String get musicVideos => 'Teledyski';

  @override
  String get other => 'Inne';

  @override
  String get discography => 'Dyskografia';

  @override
  String get similarArtists => 'Podobni artyści';

  @override
  String get tableOfContents => 'Spis treści';

  @override
  String get tracklist => 'Lista utworów';

  @override
  String discNumber(int number) {
    return 'Płyta $number';
  }

  @override
  String get biography => 'Biografia';

  @override
  String get authorDetails => 'O autorze';

  @override
  String get noOverviewAvailable => 'Nie ma jeszcze przeglądu tego tytułu.';

  @override
  String get noBiographyAvailable => 'Brak biografii tego autora.';

  @override
  String get unableToLoadAuthorDetails =>
      'Nie można teraz wczytać danych autora.';

  @override
  String published(int year) {
    return 'Wydano w $year';
  }

  @override
  String get publicationDateUnknown => 'Data publikacji nieznana';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonów',
      many: '$count sezonów',
      few: '$count sezony',
      one: '1 sezon',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Koniec o $time';
  }

  @override
  String get items => 'Pozycje';

  @override
  String get extras => 'Dodatki';

  @override
  String get additionalParts => 'Dodatkowe części';

  @override
  String get behindTheScenes => 'Kulisy produkcji';

  @override
  String get deletedScenes => 'Usunięte sceny';

  @override
  String get featurettes => 'Materiały specjalne';

  @override
  String get interviews => 'Wywiady';

  @override
  String get scenes => 'Sceny';

  @override
  String get shorts => 'Krótkie filmy';

  @override
  String get trailers => 'Zwiastuny';

  @override
  String timeRemaining(String time) {
    return '$time pozostało';
  }

  @override
  String endsIn(String time) {
    return 'Koniec za $time';
  }

  @override
  String get view => 'Wyświetl';

  @override
  String get resumeReading => 'Kontynuuj czytanie';

  @override
  String get read => 'Czytaj';

  @override
  String resumeFrom(String position) {
    return 'Kontynuuj od $position';
  }

  @override
  String get play => 'Odtwórz';

  @override
  String get startOver => 'Zacznij od nowa';

  @override
  String get restart => 'Odtwórz od początku';

  @override
  String get readOffline => 'Czytaj offline';

  @override
  String get playOffline => 'Odtwórz offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Napisy';

  @override
  String get version => 'Wersja';

  @override
  String get cast => 'Przesyłaj';

  @override
  String get castMembers => 'Obsada';

  @override
  String get trailer => 'Zwiastun';

  @override
  String get finished => 'Ukończono';

  @override
  String get favorited => 'Ulubione';

  @override
  String get favorite => 'Dodaj do ulubionych';

  @override
  String get playlist => 'Dodaj do playlisty';

  @override
  String get downloaded => 'Pobrano';

  @override
  String get finalizingDownload => 'Finalizowanie…';

  @override
  String get queuedDownload => 'W kolejce';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count pozycji w kolejce',
      many: 'Jeszcze $count pozycji w kolejce',
      few: 'Jeszcze $count pozycje w kolejce',
      one: 'Jeszcze $count pozycja w kolejce',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Pobierz wszystko';

  @override
  String get download => 'Pobierz';

  @override
  String get deleteDownloaded => 'Usuń pobrane';

  @override
  String get goToSeries => 'Otwórz serial';

  @override
  String get goToAlbum => 'Przejdź do albumu';

  @override
  String get goToArtist => 'Przejdź do artysty';

  @override
  String get goToAlbumOrArtist => 'Idź do albumu lub artysty';

  @override
  String get editMetadata => 'Edytuj metadane';

  @override
  String get less => 'Mniej';

  @override
  String get more => 'Więcej';

  @override
  String get deleteItem => 'Usuń pozycję';

  @override
  String get deletePlaylist => 'Usuń playlistę';

  @override
  String get deletePlaylistMessage => 'Usunąć tę playlistę z serwera?';

  @override
  String get deleteItemMessage => 'Usunąć tę pozycję z serwera?';

  @override
  String get failedToDeletePlaylist => 'Nie udało się usunąć playlisty';

  @override
  String get failedToDeleteItem => 'Nie udało się usunąć pozycji';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Operacja usunięcia zakończyła się błędem: $error';
  }

  @override
  String get renamePlaylist => 'Zmień nazwę playlisty';

  @override
  String get playlistName => 'Nazwa playlisty';

  @override
  String get deleteDownloadedAlbum => 'Usuń pobrany album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Usunąć pobrane utwory z „$title”?';
  }

  @override
  String get downloadedTracksDeleted => 'Pobrane utwory zostały usunięte';

  @override
  String get downloadedTracksDeleteFailed =>
      'Niektórych pobranych utworów nie udało się usunąć';

  @override
  String get noTracksLoaded => 'Brak dostępnych utworów';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Brak $itemLabel do pobrania';
  }

  @override
  String downloadingTitle(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
    );
    return 'Pobieranie „$title” ($_temp0)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Na pewno chcesz usunąć „$name” z serwera? Tej operacji nie można cofnąć.';
  }

  @override
  String get itemDeleted => 'Usunięto pozycję';

  @override
  String get noPlayableTrailerFound =>
      'Nie znaleziono zwiastuna do odtworzenia.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nieobsługiwany format: .$extension';
  }

  @override
  String get audioTrack => 'Ścieżka dźwiękowa';

  @override
  String get noOtherAudioTracks => 'Brak innych ścieżek audio';

  @override
  String get subtitleTrack => 'Ścieżka napisów';

  @override
  String get none => 'Brak';

  @override
  String get downloadSubtitlesLabel => 'Pobierz napisy...';

  @override
  String get searchOpenSubtitlesPlugin => 'Szukaj w OpenSubtitles';

  @override
  String get downloadSubtitles => 'Pobierz napisy';

  @override
  String get searchingSubtitles => 'Wyszukiwanie napisów…';

  @override
  String get fetchingSubtitles => 'Pobieranie napisów';

  @override
  String get downloadingSubtitle => 'Pobieranie napisów…';

  @override
  String get selectedSubtitleInvalid => 'Wybrane napisy są nieprawidłowe.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Napisy pobrane i wybrane: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Napisy pobrane. Mogą pojawić się po chwili, gdy Jellyfin odświeży materiał.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nie znaleziono napisów po $language.';
  }

  @override
  String get selectVersion => 'Wybierz wersję';

  @override
  String versionNumber(int number) {
    return 'Wersja $number';
  }

  @override
  String get downloadAllQuality => 'Pobierz wszystko — jakość';

  @override
  String get downloadQuality => 'Jakość pobierania';

  @override
  String get downloadQualityHigh => 'Wysoka';

  @override
  String get downloadQualityMedium => 'Średnia';

  @override
  String get downloadQualityLow => 'Niska';

  @override
  String get downloadQualityMobile => 'Mobilna';

  @override
  String get originalFileNoReencoding =>
      'Oryginalny plik, bez ponownego kodowania';

  @override
  String get originalFilesNoReencoding => 'Oryginalne pliki';

  @override
  String get noEpisodesLoaded => 'Brak odcinków do pobrania';

  @override
  String get downloadScopeTitle => 'Co pobrać';

  @override
  String get downloadAllEpisodes => 'Wszystkie odcinki';

  @override
  String get downloadUnwatchedEpisodes => 'Wszystkie nieobejrzane odcinki';

  @override
  String get downloadAllMovies => 'Wszystkie filmy';

  @override
  String get downloadUnwatchedMovies => 'Wszystkie nieobejrzane filmy';

  @override
  String get downloadAllItems => 'All items';

  @override
  String get downloadUnwatchedItems => 'All unwatched items';

  @override
  String get downloadScopeLoading => 'Wczytywanie pozycji...';

  @override
  String get downloadScopeLoadFailed =>
      'Nie udało się wczytać pozycji do pobrania';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size łącznie';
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
    return '$size łącznie';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'Nieznane: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Pobieranie „$name” ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Usuń pobrane pliki';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Usunąć lokalne pliki $typeLabel?\n\nZwolni to miejsce na urządzeniu. Pliki będzie można pobrać ponownie później.';
  }

  @override
  String get downloadedFilesDeleted => 'Pobrane pliki zostały usunięte';

  @override
  String get failedToDeleteFiles => 'Nie udało się usunąć plików';

  @override
  String get deleteFiles => 'Usuń pliki';

  @override
  String get director => 'REŻYSER';

  @override
  String get starring => 'W ROLACH GŁÓWNYCH';

  @override
  String get directors => 'REŻYSERIA';

  @override
  String get writer => 'SCENARIUSZ';

  @override
  String get writers => 'SCENARZYŚCI';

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
  String get studio => 'WYTWÓRNIA';

  @override
  String studioMoreCount(int count) {
    return '+$count więcej';
  }

  @override
  String totalEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odcinka',
      many: '$count odcinków',
      few: '$count odcinki',
      one: '$count odcinek',
    );
    return '$_temp0';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Odcinek $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Rozdział $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utworów',
      many: '$count utworów',
      few: '$count utwory',
      one: '1 utwór',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rozdziału',
      many: '$count rozdziałów',
      few: '$count rozdziały',
      one: '$count rozdział',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Data urodzenia $date';
  }

  @override
  String died(String date) {
    return 'Data śmierci $date';
  }

  @override
  String age(int age) {
    return 'Wiek $age';
  }

  @override
  String get showLess => 'Pokaż mniej';

  @override
  String get readMore => 'Czytaj więcej';

  @override
  String get shuffle => 'Losowo';

  @override
  String get shuffleAll => 'Losowo wszystko';

  @override
  String get shuffleAllMusic => 'Odtwarzaj muzykę losowo';

  @override
  String get carSignInPrompt => 'Zaloguj się do Moonfin na telefonie';

  @override
  String get carServerUnreachable => 'Nie można połączyć się z serwerem';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pobrania',
      many: '$count pobrań',
      few: '$count pobrania',
      one: '$count pobranie',
    );
    return '$_temp0';
  }

  @override
  String get perfectMatch => 'Idealne dopasowanie';

  @override
  String get aiTranslated => 'Przetłumaczone przez AI';

  @override
  String get machineTranslated => 'Tłumaczenie maszynowe';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate kl./s';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Wykonanie $action wymaga uprawnienia do zarządzania napisami w Jellyfin dla tego użytkownika.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Nie znaleziono na serwerze $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Napisy zdalne $action nieudane: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Napisy $action nieudane (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nieudane $action napisów.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'wszystkie pobrane odcinki serialu „$name”';
  }

  @override
  String get deleteSeasonFiles => 'wszystkie pobrane odcinki w tym sezonie';

  @override
  String get stillWatching => 'Nadal oglądasz?';

  @override
  String get unableToLoadTrailerStream => 'Nie udało się wczytać zwiastuna.';

  @override
  String get trailerTimedOut =>
      'Przekroczono limit czasu podczas wczytywania zwiastuna.';

  @override
  String get playbackFailedForTrailer =>
      'Odtwarzanie tego zwiastuna nie powiodło się.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Przesyłanie jest niedostępne podczas odtwarzania w trybie offline.';

  @override
  String castActionFailed(String label, String error) {
    return '$label nieudane: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nieudane przesyłanie głośności: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Sterowanie $label';
  }

  @override
  String get deviceVolume => 'Głośność urządzenia';

  @override
  String get unavailable => 'Niedostępne';

  @override
  String get pause => 'Wstrzymaj';

  @override
  String get syncPosition => 'Synchronizuj pozycję';

  @override
  String stopCast(String label) {
    return 'Zatrzymaj $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Kolejka jest pusta';

  @override
  String trackNumber(int number) {
    return 'Utwór $number';
  }

  @override
  String get remotePlayback => 'Odtwarzanie zdalne';

  @override
  String get castingToGoogleCast => 'Przesyłanie do Google Cast';

  @override
  String get castingViaAirPlay => 'Przesyłanie przez AirPlay';

  @override
  String get castingViaDlna => 'Przesyłanie przez DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds s';
  }

  @override
  String get longPressToUnlock => 'Przytrzymaj, aby odblokować';

  @override
  String get off => 'Wyłączone';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Auto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Opóźnienie dźwięku';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Opóźnienie napisów';

  @override
  String get reset => 'Resetuj';

  @override
  String get unknown => 'Nieznane';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Informacje o odtwarzaniu';

  @override
  String get showMpvStats => 'Pokaż statystyki mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Ukryj statystyki mpv (Shift+I)';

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
  String get keyboardShortcutsTitle => 'Skróty klawiszowe';

  @override
  String get keyboardShortcutsSubtitle =>
      'Skróty dla aplikacji, odtwarzacza wideo i czytnika';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Naciśnij ? lub F1 podczas odtwarzania wideo, aby wyświetlić tę listę bez opuszczania odtwarzacza.';

  @override
  String get keyboardShortcutsSectionApp => 'Wszędzie';

  @override
  String get keyboardShortcutsSectionAppScope => 'Na każdym ekranie';

  @override
  String get keyboardShortcutsSectionPlayer => 'Odtwarzacz wideo';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Gdy wideo jest otwarte, odtwarzane lub wstrzymane';

  @override
  String get keyboardShortcutsSectionReader => 'Czytnik książek i komiksów';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Podczas czytania książki lub komiksu';

  @override
  String get keyNameArrowKeys => 'Klawisze strzałek';

  @override
  String get keyNameSpace => 'Spacja';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Usuń';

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
  String get keyNameScrollWheel => 'Kółko myszy';

  @override
  String get shortcutMoveFocus => 'Przechodź między pozycjami';

  @override
  String get shortcutActivate => 'Otwórz wybraną pozycję';

  @override
  String get shortcutGoBack => 'Wróć';

  @override
  String get shortcutToggleFullscreen => 'Włącz lub wyłącz pełny ekran';

  @override
  String get shortcutQuit => 'Zamknij Moonfin';

  @override
  String get shortcutPlayPause => 'Odtwórz lub wstrzymaj';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Pokaż elementy sterujące lub odtwórz/wstrzymaj, jeśli są już widoczne';

  @override
  String get shortcutSeekBack =>
      'Cofnij (przytrzymaj, aby wykonywać większe skoki)';

  @override
  String get shortcutSeekForward =>
      'Przewiń do przodu (przytrzymaj, aby wykonywać większe skoki)';

  @override
  String get shortcutVolumeUp => 'Zwiększ głośność';

  @override
  String get shortcutVolumeDown => 'Zmniejsz głośność';

  @override
  String get shortcutMute => 'Wycisz lub włącz dźwięk';

  @override
  String get shortcutToggleSubtitles => 'Włącz lub wyłącz napisy';

  @override
  String get shortcutSlower => 'Zmniejsz prędkość odtwarzania';

  @override
  String get shortcutFaster => 'Zwiększ prędkość odtwarzania';

  @override
  String get shortcutPlaybackInfo => 'Pokaż informacje o odtwarzaniu';

  @override
  String get shortcutMpvStats => 'Włącz lub wyłącz statystyki mpv';

  @override
  String get shortcutRecropBlackBars => 'Ponownie wykryj czarne pasy';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Wyjdź z pełnego ekranu lub zatrzymaj odtwarzanie, jeśli pełny ekran jest wyłączony';

  @override
  String get shortcutHideControls => 'Hide controls';

  @override
  String get shortcutStopPlayback => 'Zatrzymaj odtwarzanie';

  @override
  String get shortcutNextItem => 'Następna pozycja';

  @override
  String get shortcutPreviousItem => 'Poprzednia pozycja';

  @override
  String get shortcutSkipSegment => 'Skip intro or credits when offered';

  @override
  String get shortcutShowShortcuts => 'Pokaż tę listę';

  @override
  String get shortcutNextPage => 'Następna strona';

  @override
  String get shortcutPreviousPage => 'Poprzednia strona';

  @override
  String get shortcutScrollPage => 'Przewijaj stronę (e-booki)';

  @override
  String get shortcutFirstPage => 'Pierwsza strona lub początek rozdziału';

  @override
  String get shortcutLastPage => 'Ostatnia strona lub koniec rozdziału';

  @override
  String get shortcutZoom => 'Przybliż lub oddal (komiksy)';

  @override
  String get shortcutResetZoom => 'Przywróć powiększenie (komiksy)';

  @override
  String get playback => 'Odtwarzanie';

  @override
  String get playMethod => 'Metoda odtwarzania';

  @override
  String get directPlay => 'Direct Play';

  @override
  String get directStream => 'Direct Stream';

  @override
  String get transcoding => 'Transkodowanie';

  @override
  String get transcodeReasons => 'Powody transkodowania';

  @override
  String get player => 'Odtwarzacz';

  @override
  String get container => 'Kontener';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Wideo';

  @override
  String get resolution => 'Rozdzielczość';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Renderowanie wideo';

  @override
  String get videoRendererDescription =>
      'Osobne okno zapewnia najpłynniejsze odtwarzanie i przesyła obraz HDR bezpośrednio do wyświetlacza, bez modyfikacji. Jeśli występują problemy z odtwarzaniem wideo, wypróbuj inną opcję.';

  @override
  String get videoRendererNativeWindow => 'Osobne okno (zalecane)';

  @override
  String get videoRendererNativeHdrOnly => 'Osobne okno tylko dla HDR';

  @override
  String get videoRendererInApp => 'W aplikacji (tryb starszego typu)';

  @override
  String get track => 'Ścieżka';

  @override
  String get channels => 'Kanały';

  @override
  String get format => 'Format';

  @override
  String get external => 'Zewnętrzne';

  @override
  String get embedded => 'Osadzone';

  @override
  String castSessionError(String protocol) {
    return 'Błąd sesji $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nie udało się wczytać informacji o książce: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Renderowanie plików EPUB w aplikacji nie jest jeszcze dostępne na tej platformie.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ten format (.$extension) nie jest jeszcze obsługiwany.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Wyświetlanie dokumentów w aplikacji jest niedostępne na tej platformie.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nie udało się otworzyć zewnętrznego odtwarzacza.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nie udało się otworzyć czytnika w aplikacji: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Zakładka już zapisana w $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Zakładka dodana: $label';
  }

  @override
  String get noBookmarksYet =>
      'Nie masz jeszcze żadnych zakładek.\nStuknij ikonę zakładki podczas czytania, aby zapisać miejsce.';

  @override
  String get noTableOfContentsAvailable => 'Brak spisu treści';

  @override
  String pageLabel(int number) {
    return 'Strona $number';
  }

  @override
  String get position => 'Pozycja';

  @override
  String get bookReader => 'Czytnik książek';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'Przeczytano $percent%';
  }

  @override
  String get updating => 'Aktualizowanie...';

  @override
  String get markUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get markAsRead => 'Oznacz jako przeczytane';

  @override
  String get reloadReader => 'Uruchom ponownie czytnik';

  @override
  String get noPagesFound => 'Nie znaleziono żadnych stron.';

  @override
  String get failedToDecodePageImage => 'Nie udało się wczytać obrazu strony.';

  @override
  String resetZoom(String zoom) {
    return 'Przywróć powiększenie (${zoom}x)';
  }

  @override
  String get singlePage => 'Pojedyncza strona';

  @override
  String get twoPageSpread => 'Widok dwustronnicowy';

  @override
  String get addBookmark => 'Dodaj zakładkę';

  @override
  String get bookmarksEllipsis => 'Zakładki...';

  @override
  String get markedAsRead => 'Oznaczono jako przeczytane';

  @override
  String get markedAsUnread => 'Oznaczono jako nieprzeczytane';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nie udało się zaktualizować stanu czytania: $error';
  }

  @override
  String get themeSystem => 'Motyw: systemowy';

  @override
  String get themeLight => 'Motyw: jasny';

  @override
  String get themeDark => 'Motyw: ciemny';

  @override
  String get themeSepia => 'Motyw: sepia';

  @override
  String get invertColorsFixedLayout => 'Odwróć kolory (stały układ)';

  @override
  String get invertColorsPdf => 'Odwróć kolory (PDF)';

  @override
  String get preparingInAppReader => 'Przygotowywanie czytnika...';

  @override
  String get pdfDataNotAvailable => 'Dane w formacie PDF są niedostępne.';

  @override
  String get readerFallbackModeActive => 'Aktywny tryb awaryjny czytnika';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ta platforma nie obsługuje wbudowanego silnika $extension plików.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Użyj Reload Reader po przejściu na obsługiwaną platformę docelową (Android, iOS, macOS).';

  @override
  String get openExternally => 'Otwórz zewnętrznie';

  @override
  String get noEpubChaptersFound => 'Nie znaleziono rozdziałów EPUB.';

  @override
  String get readerNotReady => 'Czytnik nie jest gotowy.';

  @override
  String get seriesRecordings => 'Nagrania serialu';

  @override
  String get now => 'Teraz';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Wiadomości';

  @override
  String get kids => 'Dla dzieci';

  @override
  String get premiere => 'Premiera';

  @override
  String get guideRepeatBadge => 'Powtórka';

  @override
  String get guideTimeline => 'Oś czasu programu TV';

  @override
  String failedToLoadGuide(String error) {
    return 'Nie udało się wczytać przewodnika: $error';
  }

  @override
  String get noChannelsFound => 'Nie znaleziono kanałów';

  @override
  String get noProgramData => 'Brak danych programu';

  @override
  String get liveBadge => 'NA ŻYWO';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Następnie: $time   $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m zostało';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h zostało';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m zostało';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Usunięto kanał z ulubionych';

  @override
  String get addedToFavoriteChannels => 'Dodano kanał do ulubionych';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Nie udało się zmienić statusu ulubionego kanału';

  @override
  String get unfavoriteChannel => 'Usuń kanał z ulubionych';

  @override
  String get favoriteChannel => 'Dodaj kanał do ulubionych';

  @override
  String get record => 'Nagraj';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Następne nagranie serialu: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Zaplanowano nagrywanie serialu, ale w programie nie ma nadchodzących odcinków';

  @override
  String get seriesRecordingSkipsShowing =>
      'The series recording will skip this showing';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Which episodes should be recorded?';

  @override
  String get seriesRecordingAllEpisodes => 'Wszystkie odcinki';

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
  String get recordCurrentEpisode => 'Nagraj ten odcinek';

  @override
  String get recordCurrentProgram => 'Nagraj ten program';

  @override
  String get cancelCurrentRecording => 'Anuluj to nagranie';

  @override
  String get cancelRecordingAction => 'Anuluj nagrywanie';

  @override
  String get programSetToRecord => 'Nagrywanie zaplanowane';

  @override
  String get recordingCancelled => 'Nagrywanie anulowane';

  @override
  String get unableToCreateRecording => 'Nie udało się rozpocząć nagrywania';

  @override
  String get recordSeries => 'Nagrywaj serial';

  @override
  String get seriesSetToRecord => 'Zaplanowano nagrywanie serialu';

  @override
  String get seriesRecordingCancelled => 'Anulowano nagrywanie serialu';

  @override
  String get unableToCreateSeriesRecording =>
      'Nie udało się zaplanować nagrywania serialu';

  @override
  String get watch => 'Oglądaj';

  @override
  String get watchChannelLive => 'Oglądaj kanał na żywo';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Zamknij';

  @override
  String failedToPlayChannel(String name) {
    return 'Nie udało się odtworzyć $name';
  }

  @override
  String get playbackStreamLost =>
      'Odtwarzanie zostało zatrzymane i nie udało się go wznowić.';

  @override
  String get playbackVideoUnsupported =>
      'This device can\'t play this video\'s format. Try an external player.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Ponowne łączenie… ($attempt z $total)';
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
  String get failedToLoadRecordings => 'Nie udało się wczytać nagrań';

  @override
  String get scheduledInNext24Hours =>
      'Zaplanowane w ciągu najbliższych 24 godzin';

  @override
  String get recentRecordings => 'Najnowsze nagrania';

  @override
  String get tvSeries => 'Seriale telewizyjne';

  @override
  String get failedToLoadSchedule => 'Nie udało się wczytać harmonogramu';

  @override
  String get noScheduledRecordings => 'Brak zaplanowanych nagrań';

  @override
  String get cancelRecording => 'Anulować nagrywanie?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Anulować zaplanowane nagrywanie „$name”?';
  }

  @override
  String get no => 'Nie';

  @override
  String get yesCancel => 'Tak, Anuluj';

  @override
  String get failedToCancelRecording => 'Nie udało się anulować nagrywania';

  @override
  String get failedToLoadSeriesRecordings =>
      'Nie udało się wczytać nagrań serialu';

  @override
  String get noSeriesRecordings => 'Brak nagrań seriali';

  @override
  String get cancelSeriesRecording => 'Anuluj nagrywanie serialu';

  @override
  String get cancelSeriesRecordingQuestion => 'Anulować nagrywanie serialu?';

  @override
  String stopRecordingName(String name) {
    return 'Zatrzymać nagrywanie „$name”?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nie udało się anulować nagrywania serialu';

  @override
  String get searchThisLibrary => 'Przeszukaj bibliotekę...';

  @override
  String get searchEllipsis => 'Szukaj...';

  @override
  String noResultsForQuery(String query) {
    return 'Brak wyników dla „$query”';
  }

  @override
  String searchFailedError(String error) {
    return 'Wyszukiwanie nieudane: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Typ konta Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokalny';

  @override
  String get savedMedia => 'Pobrane';

  @override
  String get tvShows => 'Seriale';

  @override
  String get music => 'Muzyka';

  @override
  String get musicAlbums => 'Albumy muzyczne';

  @override
  String get noMediaInFilter => 'Brak materiałów pasujących do tego filtra';

  @override
  String get noDownloadedMediaYet => 'Brak pobranych materiałów';

  @override
  String get browseLibrary => 'Przeglądaj bibliotekę';

  @override
  String get deleteDownload => 'Usuń pobrany plik';

  @override
  String removeItemAndFiles(String name) {
    return 'Usunąć „$name” wraz z jego plikami?';
  }

  @override
  String tracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utworu',
      many: '$count utworów',
      few: '$count utwory',
      one: '$count utwór',
    );
    return '$_temp0';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Odtwórz album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nie udało się wczytać albumu: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nie znaleziono pobranych utworów dla $name.';
  }

  @override
  String get season => 'Sezon';

  @override
  String get errorLoadingEpisodes => 'Nie udało się wczytać odcinków';

  @override
  String get noDownloadedEpisodes => 'Brak pobranych odcinków';

  @override
  String get deleteEpisode => 'Usuń odcinek';

  @override
  String removeName(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season O$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Odcinek $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Nie znaleziono serialu';

  @override
  String get errorLoadingSeries => 'Nie udało się wczytać serialu';

  @override
  String get downloadedEpisodes => 'Pobrane odcinki';

  @override
  String seasonNumber(int number) {
    return 'Sezon $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Odcinki specjalne';

  @override
  String get deleteSeason => 'Usuń sezon';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Usunąć wszystkie pobrane odcinki w $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odcinków',
      many: '$count odcinków',
      few: '$count odcinki',
      one: '1 odcinek',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Zarządzanie pamięcią';

  @override
  String get storageBreakdown => 'Podział pamięci';

  @override
  String get downloadedItems => 'Pobrane';

  @override
  String get activeDownloads => 'Aktywne pobierania';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used z $limit';
  }

  @override
  String get savedMediaSelectItems => 'Wybierz pozycje';

  @override
  String get savedMediaNoDownloads => 'Brak pobranych materiałów';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Rozpoczęte pobierania pojawią się tutaj i będzie można je odtwarzać bez połączenia z internetem.';

  @override
  String get savedMediaNoActiveDownloads => 'Obecnie nic się nie pobiera';

  @override
  String get savedMediaNoResults => 'Brak pobrań pasujących do wyszukiwania';

  @override
  String get savedMediaPlayFromStart => 'Odtwórz od początku';

  @override
  String get savedMediaGoToDetails => 'Przejdź do szczegółów';

  @override
  String get savedMediaDeleteDownload => 'Usuń pobranie';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Usuń $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuń $count odcinka',
      many: 'Usuń $count odcinków',
      few: 'Usuń $count odcinki',
      one: 'Usuń $count odcinek',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Otwórz serial';

  @override
  String get savedMediaPlayNextUnwatched => 'Odtwórz następny nieobejrzany';

  @override
  String get savedMediaRead => 'Czytaj';

  @override
  String get savedMediaCancelDownload => 'Anuluj pobieranie';

  @override
  String get sortBySize => 'Rozmiar';

  @override
  String get sortByName => 'Nazwa';

  @override
  String get sortByDateAdded => 'Data dodania';

  @override
  String get storageLimit => 'Limit pamięci';

  @override
  String get noLimit => 'Bez limitu';

  @override
  String get deleteAllDownloads => 'Usuń wszystkie pobrane pliki';

  @override
  String get deleteAllDownloadsWarning =>
      'Usunie to wszystkie pobrane pliki multimedialne. Tej operacji nie można cofnąć.';

  @override
  String get deleteAll => 'Usuń wszystko';

  @override
  String get deleteSelected => 'Usuń wybrane';

  @override
  String deleteSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pobranej pozycji',
      many: '$count pobranych pozycji',
      few: '$count pobrane pozycje',
      one: '$count pobraną pozycję',
    );
    return 'Usunąć $_temp0?';
  }

  @override
  String get musicAndAudiobooks => 'Muzyka i audiobooki';

  @override
  String get images => 'Obrazy';

  @override
  String get database => 'Baza danych';

  @override
  String ofStorageLimit(String limit) {
    return 'z $limit limitu';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get settingsSearchHint => 'Szukaj w ustawieniach';

  @override
  String get authentication => 'Uwierzytelnianie';

  @override
  String get autoLoginServerManagement =>
      'Automatyczne logowanie, zarządzanie serwerem';

  @override
  String get pinCode => 'Kod PIN';

  @override
  String get setUpPinCodeProtection => 'Skonfiguruj ochronę kodem PIN';

  @override
  String get parentalControls => 'Kontrola rodzicielska';

  @override
  String get contentRatingRestrictions => 'Ograniczenia klasyfikacji wiekowej';

  @override
  String get bitRateResolutionBehavior =>
      'Bitrate, rozdzielczość i sposób odtwarzania';

  @override
  String get languageSizeAppearance => 'Język, rozmiar, wygląd';

  @override
  String get qualityStorage => 'Jakość, pamięć';

  @override
  String get mediaRequestIntegration => 'Obsługa próśb o treści';

  @override
  String get switchServer => 'Przełącz serwer';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get versionLicenses => 'Wersja, licencje';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Logowanie i bezpieczeństwo';

  @override
  String get administration => 'Administracja';

  @override
  String get serverSettingsUsersLibraries =>
      'Ustawienia serwera, użytkownicy, biblioteki';

  @override
  String get customization => 'Personalizacja';

  @override
  String get themeAndLayout => 'Motyw i układ';

  @override
  String get videoAndSubtitles => 'Wideo i napisy';

  @override
  String get pluginAndRequests => 'Wtyczki i prośby';

  @override
  String get customizeAccountPlaybackInterface =>
      'Dostosuj konto, odtwarzanie i interfejs';

  @override
  String optionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opcji',
      many: '$count opcji',
      few: '$count opcje',
      one: '$count opcja',
    );
    return '$_temp0';
  }

  @override
  String get themeAndAppearance => 'Motyw i wygląd';

  @override
  String get focusBorderColor => 'Kolor obramowania zaznaczenia';

  @override
  String get focusColorThemeDefault => 'Domyślny motyw';

  @override
  String get watchedIndicators => 'Wskaźniki obejrzenia';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Zawsze';

  @override
  String get mixedRowsOnly => 'Tylko sekcje mieszane';

  @override
  String get hideUnwatched => 'Ukryj nieobejrzane';

  @override
  String get episodesOnly => 'Tylko odcinki';

  @override
  String get never => 'Nigdy';

  @override
  String get focusExpansionAnimation => 'Animacja powiększenia zaznaczenia';

  @override
  String get desktopUiScale => 'Skalowanie interfejsu';

  @override
  String get scaleFocusedCards =>
      'Skaluj karty i kafelki po najechaniu lub zaznaczeniu';

  @override
  String get seriesThumbnails => 'Wyświetlaj miniatury seriali';

  @override
  String get seriesThumbnailsDescription =>
      'Dla seriali używaj głównej grafiki serialu zamiast miniatury odcinka.';

  @override
  String get homeRowInfoOverlay => 'Informacje w sekcjach';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Pokazuj tytuł i metadane podczas przeglądania sekcji ekranu głównego';

  @override
  String get clockDisplay => 'Wyświetlaj zegar';

  @override
  String get inMenus => 'W menu';

  @override
  String get inVideo => 'W wideo';

  @override
  String get seasonalEffects => 'Efekty sezonowe';

  @override
  String get seasonalEffectsDescription =>
      'Efekty wizualne i dekoracje sezonowe';

  @override
  String get loadingAnimation => 'Animacja wczytywania';

  @override
  String get loadingAnimationDescription =>
      'Dostosuj animacje wczytywania używane w Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Konfiguracja animacji wczytywania';

  @override
  String get loadingAnimationImage => 'Obraz';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Wskaźnik';

  @override
  String get loadingAnimationImageRunner => 'Biegacz';

  @override
  String get loadingAnimationImageMoonPhases => 'Fazy Księżyca';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fazy Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fazy Neonfin';

  @override
  String get loadingAnimationSize => 'Rozmiar animacji';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatura';

  @override
  String get loadingAnimationSizeSmall => 'Mała';

  @override
  String get loadingAnimationSizeMedium => 'Średnia';

  @override
  String get loadingAnimationSizeLarge => 'Duża';

  @override
  String get loadingAnimationPosition => 'Położenie animacji';

  @override
  String get loadingAnimationPositionTopLeft => 'Lewy górny róg';

  @override
  String get loadingAnimationPositionTopCenter => 'Góra — środek';

  @override
  String get loadingAnimationPositionTopRight => 'Prawy górny róg';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Lewa strona — środek';

  @override
  String get loadingAnimationPositionMiddle => 'Środek';

  @override
  String get loadingAnimationPositionMiddleRight => 'Prawa strona — środek';

  @override
  String get loadingAnimationPositionBottomLeft => 'Lewy dolny róg';

  @override
  String get loadingAnimationPositionBottomCenter => 'Dół — środek';

  @override
  String get loadingAnimationPositionBottomRight => 'Prawy dolny róg';

  @override
  String get loadingAnimationPositionBouncing => 'Odbijanie';

  @override
  String get loadingAnimationSpeed => 'Prędkość animacji';

  @override
  String get loadingAnimationSpeedSlow => 'Wolna';

  @override
  String get loadingAnimationSpeedModerate => 'Umiarkowana';

  @override
  String get loadingAnimationSpeedFast => 'Szybka';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Pokaż tekst';

  @override
  String get loadingAnimationPreview => 'Podgląd';

  @override
  String get snow => 'Śnieg';

  @override
  String get fireworks => 'Fajerwerki';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Spadające liście';

  @override
  String get seasonalChristmas => 'Boże Narodzenie';

  @override
  String get seasonalPetals => 'Wiosenne płatki';

  @override
  String get seasonalFireflies => 'Świetliki';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Intensywność';

  @override
  String get seasonalDensityLight => 'Niska';

  @override
  String get seasonalDensityNormal => 'Normalna';

  @override
  String get seasonalDensityHeavy => 'Wysoka';

  @override
  String get seasonalFollower => 'Focus Follower';

  @override
  String get seasonalFollowerDescription =>
      'A holiday piece, like Halloween\'s planchette, follows what you select on Home';

  @override
  String get seasonalFollowerPointerDescription =>
      'A holiday piece, like Halloween\'s planchette, replaces the mouse pointer on Home';

  @override
  String get seasonalRow => 'Wiersz sezonowy';

  @override
  String get seasonalRowDescription =>
      'Wyświetlaj wiersz filmów świątecznych z biblioteki oraz propozycje z Seerr, jeśli są dostępne.';

  @override
  String get seasonalRowSubtitle => 'Sezonowe';

  @override
  String get seasonalRowCountry => 'Kraj';

  @override
  String get seasonalRowCountryAuto => 'Automatycznie';

  @override
  String get countryUnitedStates => 'Stany Zjednoczone';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Inny';

  @override
  String get seasonalRowHolidays => 'Święta';

  @override
  String get seasonalRowHolidaysHint =>
      'Odznacz święto, aby ukryć jego wiersz.';

  @override
  String get seasonalRowAllYear => 'Show All Year';

  @override
  String get seasonalRowAllYearDescription =>
      'Show a holiday row outside the holiday dates too, a different ticked holiday each day.';

  @override
  String get holidayNewYear => 'Nowy Rok';

  @override
  String get holidayValentines => 'Walentynki';

  @override
  String get holidayEaster => 'Wielkanoc';

  @override
  String get holidayPride => 'Miesiąc Dumy';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Święto Dziękczynienia';

  @override
  String get holidayChristmas => 'Filmy bożonarodzeniowe';

  @override
  String get holidayLunarNewYear => 'Księżycowy Nowy Rok';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Muzyka motywu';

  @override
  String get playThemeMusicOnDetailPages =>
      'Odtwarzaj muzykę motywu na stronach szczegółów';

  @override
  String get themeMusicVolume => 'Głośność muzyki motywu';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Muzyka motywu w sekcjach ekranu głównego';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Odtwarzaj podczas przeglądania ekranu głównego';

  @override
  String get loopThemeMusic => 'Odtwarzaj muzykę motywu w pętli';

  @override
  String get loopThemeMusicSubtitle =>
      'Powtarzaj utwór zamiast odtwarzać go tylko raz';

  @override
  String get detailsBackgroundBlur => 'Rozmycie tła';

  @override
  String get detailsBackgroundOpacity => 'Przezroczystość tła';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Rozmycie tła podczas przeglądania';

  @override
  String get maxStreamingBitrate => 'Maksymalny bitrate streamingu';

  @override
  String get maxResolution => 'Maksymalna rozdzielczość';

  @override
  String get playerZoomMode => 'Tryb powiększenia odtwarzacza';

  @override
  String get settingsScrollWheelAction => 'Scroll myszy';

  @override
  String get settingsScrollWheelActionDescription =>
      'Wybierz co będzie robić scroll myszki podczas odtwarzania.';

  @override
  String get scrollWheelActionOff => 'Wyłączone';

  @override
  String get scrollWheelActionSeek => 'Przewijanie (przód / tył)';

  @override
  String get scrollWheelActionVolume => 'Głośność';

  @override
  String get playerTooltipVolume => 'Głośność';

  @override
  String get fit => 'Dopasuj';

  @override
  String get autoCrop => 'Wypełnij ekran';

  @override
  String get cropBlackBars => 'Przytnij czarne pasy';

  @override
  String get settingsCropBlackBarsDescription =>
      'Wykrywaj i przycinaj czarne pasy zapisane w obrazie po rozpoczęciu odtwarzania, aby wypełnić ekran. Możesz ponownie wykryć pasy za pomocą przycisku powiększenia w odtwarzaczu.';

  @override
  String get cropBlackBarsRecropInterval =>
      'Częstotliwość ponownego wykrywania';

  @override
  String get cropBlackBarsOnce => 'Raz na początku';

  @override
  String get cropBlackBarsEverySecond => 'Co sekundę';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Dostosowuj obraz do zmian proporcji podczas odtwarzania.';

  @override
  String get playerRecroppingBlackBars => 'Ponowne wykrywanie czarnych pasów';

  @override
  String get playerBlackBarsCropped => 'Black bars cropped';

  @override
  String get playerNoBlackBarsFound => 'No black bars found';

  @override
  String get playerBlackBarsNotDetected =>
      'Couldn\'t detect black bars. Try again in a brighter scene';

  @override
  String get stretch => 'Rozciągnij';

  @override
  String get refreshRateSwitching => 'Zmiana częstotliwości odświeżania';

  @override
  String get disabled => 'Wyłączone';

  @override
  String get manual => 'Ręcznie';

  @override
  String get autoDetect => 'Wykryj automatycznie';

  @override
  String get scaleOnTv => 'Skaluj na TV';

  @override
  String get scaleOnDevice => 'Skaluj na urządzeniu';

  @override
  String get trickPlay => 'Podgląd klatek (Trick Play)';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Pokazuj podgląd klatek podczas przewijania';

  @override
  String get trickplayDisplayStyleSingle => 'Pojedyncza miniatura';

  @override
  String get trickplayDisplayStyleStrip => 'Pasek miniatur';

  @override
  String get trickplayModeFull => 'Pełny ekran';

  @override
  String get trickplaySettingsPreviewHint =>
      'Przeciągnij suwak, aby podejrzeć przewijanie';

  @override
  String get trickplayPreviewScale => 'Rozmiar podglądu';

  @override
  String get trickplayVerticalOffset => 'Odległość od paska postępu';

  @override
  String get trickplayFollowScrubPosition => 'Podążaj za pozycją przewijania';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Podgląd przesuwa się wzdłuż paska postępu podczas przewijania zamiast pozostawać na środku';

  @override
  String get trickplayPauseWhileScrubbing => 'Wstrzymuj podczas przewijania';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Odtwarzanie jest wstrzymywane podczas przewijania i wznawiane po naciśnięciu odtwarzania. Wyłącz tę opcję, aby odtwarzanie trwało dalej i od razu przeskakiwało do nowej pozycji';

  @override
  String get showDescriptionOnPause => 'Pokazuj opis podczas pauzy';

  @override
  String get dimVideoShowOverview =>
      'Przyciemnij wideo i pokazuj opis podczas pauzy';

  @override
  String get showChapterMarkers => 'Znaczniki rozdziałów';

  @override
  String get showChapterMarkersDescription =>
      'Oznaczaj na pasku postępu miejsca rozpoczęcia rozdziałów';

  @override
  String get osdLockButton => 'Przycisk blokady OSD';

  @override
  String get osdLockButtonDescription =>
      'Pokazuj przycisk blokady, który blokuje dotyk do czasu długiego naciśnięcia';

  @override
  String get playerSwipeGestures => 'Gesty głośności i jasności';

  @override
  String get playerSwipeGesturesDescription =>
      'Przesuwaj palcem w górę lub w dół: po lewej stronie, aby zmienić jasność, a po prawej - głośność';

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
  String get osdButtons => 'Przyciski odtwarzacza';

  @override
  String get osdButtonsDescription =>
      'Wybierz przyciski wyświetlane w odtwarzaczu';

  @override
  String get osdButtonsSectionDescription =>
      'Sterowanie odtwarzaniem jest zawsze widoczne. Pozostałe przyciski możesz dostosować, a ich układ jest zapisywany osobno dla każdego typu urządzenia.';

  @override
  String get detailButtons => 'Przyciski akcji';

  @override
  String get detailButtonsDescription =>
      'Wybierz przyciski wyświetlane na ekranie szczegółów';

  @override
  String get detailButtonsSectionDescription =>
      'Odtwarzanie jest zawsze na początku, a zablokowane przyciski pozostają widoczne. Resztę możesz ustawić po swojemu, osobno dla każdego typu urządzenia.';

  @override
  String get actionButtonsOnScreen => 'Przyciski akcji na ekranie';

  @override
  String get actionButtonsOnScreenDescription =>
      'Ustaw, ile przycisków akcji ma być widocznych, zanim pozostałe trafią do menu „Więcej akcji”.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage shows at most 5 buttons, Quick Look 6, and Frost 5 or 6 depending on the screen. The rest are under More.';

  @override
  String get actionButtonsOnScreenAuto => 'Automatycznie (domyślne dla motywu)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (tylko odtwarzanie)';

  @override
  String get actionButtonsOnScreenAll => 'Wszystkie (przewijanie poziome)';

  @override
  String get detailMetadata => 'Wiersz metadanych';

  @override
  String get detailMetadataDescription =>
      'Wybierz metadane wyświetlane na ekranie szczegółów i ustaw ich kolejność';

  @override
  String get detailMetadataSectionDescription =>
      'Włączaj lub wyłączaj poszczególne metadane i ustawiaj kolejność ich wyświetlania na ekranie szczegółów. Każdy typ urządzenia przechowuje własną listę.';

  @override
  String get detailMetadataYear => 'Rok wydania';

  @override
  String get detailMetadataParentalRating => 'Klasyfikacja wiekowa';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Czas trwania i sezony';

  @override
  String get detailMetadataStatus => 'Status serialu';

  @override
  String get detailMetadataStatusSubtitle =>
      'Pokazuje, czy serial jest kontynuowany, zakończony lub powraca';

  @override
  String get detailMetadataGenres => 'Gatunki';

  @override
  String get detailMetadataSeerrAvailability => 'Dostępność w Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Pokazuje status prośby i dostępności materiału w Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Nadchodzące odcinki';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Korzysta z Sonarr i TMDB, aby wyświetlać daty nadchodzących premier';

  @override
  String get detailSections => 'Sekcje';

  @override
  String get detailSectionsDescription =>
      'Wybierz które elementy z Ekranu szczegółów pokazać';

  @override
  String get detailSectionsScreenDescription =>
      'Na liście znajdują się tylko te sekcje, które mogą być wyświetlane w bieżącym stylu Ekranu Szczegółów. Ukrycie sekcji ukrywa ją we wszystkich stylach, które ją zawierają.';

  @override
  String get detailSectionGroupHeader => 'Nagłówek';

  @override
  String get detailSectionGroupSections => 'Sekcje';

  @override
  String get detailSectionGroupPerson => 'Strony osób';

  @override
  String get detailSectionGroupCollection => 'Strony kolekcji';

  @override
  String get detailSectionGroupOther => 'Inne';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Wyświetla tytuł jako tekst po wyłączeniu';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Znaczek wersji';

  @override
  String get detailSectionUpNext => 'Następnie';

  @override
  String get detailSectionLyrics => 'Słowa';

  @override
  String get detailSectionCast => 'Obsada';

  @override
  String get detailSectionCastSubtitle => 'Również na stronach kolekcji';

  @override
  String get detailSectionCrew => 'Reżyseria i scenariusz';

  @override
  String get detailSectionStudios => 'Studia';

  @override
  String get detailSectionChapters => 'Rozdziały';

  @override
  String get detailSectionExtras => 'Dodatki';

  @override
  String get detailSectionCollections => 'Kolekcje';

  @override
  String get detailSectionMoreLikeThis => 'Podobne tytuły';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Także podobne albumy i wykonawcy';

  @override
  String get detailSectionMoreEpisodes => 'Więcej odcinków';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Na stronach odcinków';

  @override
  String get detailSectionMediaInfo => 'Informacje';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Plik, strumienie i weryfikacja Direct Play';

  @override
  String get detailSectionSeerrGenresTags => 'Gatunki i tagi';

  @override
  String get detailSectionSeerrStats => 'Statystyki';

  @override
  String get detailSectionSeerrStreaming => 'Streaming services';

  @override
  String get seerrStreamingOn => 'Streaming on';

  @override
  String get detailSectionSeerrRecommendations => 'Rekomendacje';

  @override
  String get detailSectionSeerrSimilar => 'Podobne tytuły';

  @override
  String get detailSectionSeerrCollection => 'Baner kolekcji';

  @override
  String get detailSectionSeerrPersonAppearances => 'Występy';

  @override
  String get detailSectionSeerrPersonCrew => 'Twórcy';

  @override
  String get detailSectionPersonPagesSubtitle => 'Na stronach osób';

  @override
  String get detailSectionBiography => 'Biografia';

  @override
  String get detailSectionBirthplace => 'Miejsce urodzenia';

  @override
  String get detailSectionPersonLinks => 'Links';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB and social media';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Shown on pages Minimalist hands to Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Występy gościnne';

  @override
  String get detailSectionMusicVideos => 'Teledyski';

  @override
  String get detailSectionPlaylistOrder => 'Kolejność odtwarzania';

  @override
  String get detailSectionBookGenres => 'Gatunki książek';

  @override
  String get detailSectionPhotoExif => 'Szczegóły zdjęcia';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Następny: $date (S$season\\:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Dzisiaj';

  @override
  String get upcomingEpisodeTomorrow => 'Jutro';

  @override
  String get radarrCalendarRow => 'Upcoming Movies (Radarr)';

  @override
  String get sonarrCalendarRow => 'Upcoming TV Shows (Sonarr)';

  @override
  String get mergedCalendarRow => 'Nadchodzące premiery';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendarze Radarr i Sonarr';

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
  String get calendarReleaseDigital => 'Cyfrowa';

  @override
  String get calendarReleasePhysical => 'Physical';

  @override
  String get upcomingCalendars => 'Kalendarze nadchodzących premier';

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
  String get moveUp => 'Przesuń wyżej';

  @override
  String get moveDown => 'Przesuń niżej';

  @override
  String get buttonOrderHint =>
      'Użyj strzałek, aby zmienić kolejność. Na pilocie przyciski lewo / prawo przesuwają zaznaczony przycisk. Wyłączenie przycisku przeniesie go na koniec listy.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Only shows while you\'re in a watch party';

  @override
  String get orientationLock => 'Blokada orientacji';

  @override
  String get fullscreen => 'Pełny ekran';

  @override
  String get audioBehavior => 'Zachowanie dźwięku';

  @override
  String get downmixToStereo => 'Miksuj do stereo';

  @override
  String get defaultAudioLanguage => 'Domyślny język audio';

  @override
  String get fallbackAudioLanguage => 'Zapasowy język audio';

  @override
  String get preferDefaultAudioTrack => 'Preferuj domyślną ścieżkę audio';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Preferuj ścieżki audiodeskrypcji';

  @override
  String get preferAudioDescriptionDescription =>
      'Preferuj audiodeskrypcję zamiast zwykłej ścieżki audio.';

  @override
  String get autoServerDefault => 'Automatycznie (domyślne serwera)';

  @override
  String get english => 'angielski';

  @override
  String get spanish => 'hiszpański';

  @override
  String get french => 'francuski';

  @override
  String get german => 'niemiecki';

  @override
  String get italian => 'włoski';

  @override
  String get portuguese => 'portugalski';

  @override
  String get japanese => 'japoński';

  @override
  String get korean => 'koreański';

  @override
  String get chinese => 'chiński';

  @override
  String get russian => 'rosyjski';

  @override
  String get arabic => 'arabski';

  @override
  String get hindi => 'hinduski';

  @override
  String get dutch => 'Holenderski';

  @override
  String get swedish => 'Szwedzki';

  @override
  String get norwegian => 'norweski';

  @override
  String get danish => 'duński';

  @override
  String get finnish => 'fiński';

  @override
  String get polish => 'polski';

  @override
  String get ac3Passthrough => 'Przekazywanie AC3';

  @override
  String get dtsPassthrough => 'Przekazywanie DTS';

  @override
  String get trueHdSupport => 'Obsługa TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Przesyłaj dźwięk DTS bezpośrednio do amplitunera jako bitstream; wymaga to obsługi DTS przez amplituner oraz ścieżki źródłowej DTS';

  @override
  String get settingsAudioFallbackCodec => 'Zapasowy kodek audio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Wybierz format docelowy transkodowania dźwięku wielokanałowego, gdy strumienia źródłowego nie można odtworzyć bezpośrednio ani przekazać bez dekodowania.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Wykryj automatycznie\n(Zalecane)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Domyślnie)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Tylko stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Wydajny)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Bezstratny)';

  @override
  String get settingsMaxAudioChannels => 'Maksymalna liczba kanałów audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Skonfiguruj maksymalną liczbę kanałów obsługiwaną przez Twój zestaw audio. Strumienie wielokanałowe przekraczające ten limit zostaną zmiksowane w dół lub transkodowane.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Wykrywanie automatyczne\n(domyślne ustawienie sprzętu)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kwadrofonia';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Przekazywanie dźwięku (zaawansowane)';

  @override
  String get settingsAudioCodecPassthrough => 'Przekazywanie kodeków';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Włączaj tylko formaty obsługiwane przez Twój amplituner lub odbiornik HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Przekazywanie EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Przekazywanie DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Przekazywanie DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Przekazywanie dźwięku';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Sposób przesyłania skompresowanego dźwięku przestrzennego do telewizora lub amplitunera.';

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
      'Wyłączone (zawsze dekoduj na tym urządzeniu)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatycznie (zgodnie z możliwościami urządzenia)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ręcznie (wybierz formaty poniżej)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Your Apple device decides on its own which audio reaches your receiver untouched. DTS and TrueHD are always decoded on the device first.';

  @override
  String get settingsAudioPassthroughOutput => 'Wyjście przekazywania dźwięku';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Określa, co pakuje strumienie bitowe dla połączenia HDMI. Jeśli przekazywanie dźwięku jest bezgłośne lub działa nieprawidłowo na tym urządzeniu, wypróbuj pakowanie przez aplikację.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatyczne, pakowanie systemowe (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Pakowanie przez aplikację (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikacja (IEC)';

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
      'Miksuj cały zdekodowany dźwięk do dwóch kanałów.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, w tym Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX => 'Bitstream DTS-HD, w tym DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, w tym Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Przekazywanie TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Wykryte możliwości audio';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Brakuje jeszcze danych o możliwościach audio.';

  @override
  String get settingsAudioRouteLabel => 'Wyjście';

  @override
  String get settingsAudioDecodeLabel => 'Dekodowanie';

  @override
  String get settingsAudioPassthroughLabel => 'Przekazywanie dźwięku';

  @override
  String get settingsAudioHdRoute => 'Wyjście audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Głośnik';

  @override
  String get settingsAudioRouteHeadphones => 'Słuchawki';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Tryb nocny';

  @override
  String get compressDynamicRange => 'Kompresuj zakres dynamiki';

  @override
  String get advancedMpv => 'Zaawansowane mpv';

  @override
  String get enableCustomMpvConf => 'Włącz niestandardowy plik mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Przed rozpoczęciem odtwarzania zastosuj określony przez użytkownika plik mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Niebezpieczne zaawansowane opcje mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Zezwól na szerszy zestaw opcji mpv. Może przerwać odtwarzanie.';

  @override
  String get hardwareDecoding => 'Dekodowanie sprzętowe';

  @override
  String get hardwareDecodingSubtitle =>
      'Może poprawić wydajność, ale może powodować problemy z odtwarzaniem na niektórych urządzeniach.';

  @override
  String get nextUpAndQueuing => '„Następne” i kolejka';

  @override
  String get nextUpDisplay => 'Wyświetlanie sekcji „Następne”';

  @override
  String get extended => 'Rozszerzony';

  @override
  String get minimal => 'Minimalny';

  @override
  String get nextUpTimeout => 'Limit czasu sekcji „Następne”';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Kolejkowanie treści';

  @override
  String get autoQueueNextEpisodes =>
      'Automatyczne kolejkowanie kolejnych odcinków';

  @override
  String get stillWatchingPrompt => 'Komunikat „Nadal oglądasz?”';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes odc. / $hours godz.';
  }

  @override
  String get resumeAndSkip => 'Kontynuuj i pomiń';

  @override
  String get resumeRewind => 'Cofnij przy kontynuowaniu';

  @override
  String get unpauseRewind => 'Cofnij po pauzie';

  @override
  String get fiveSeconds => '5 sekund';

  @override
  String get tenSeconds => '10 sekund';

  @override
  String get fifteenSeconds => '15 sekund';

  @override
  String get thirtySeconds => '30 sekund';

  @override
  String get skipBackLength => 'Czas cofnięcia';

  @override
  String get skipForwardLength => 'Czas przewinięcia do przodu';

  @override
  String get customMpvConfPath => 'Niestandardowa ścieżka do pliku mpv.conf';

  @override
  String get notSetMpvConf =>
      'Nie ustawiono. Moonfin spróbuje użyć domyślnego pliku mpv.conf z folderów aplikacji lub danych.';

  @override
  String get selectMpvConf => 'Wybierz plik mpv.conf';

  @override
  String get pathToMpvConf => '/ścieżka/do/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Ustawienia stylu (rozmiar, kolor, przesunięcie) dotyczą napisów tekstowych (SRT, VTT, TTML). Napisy ASS/SSA korzystają z własnego osadzonego stylu, chyba że funkcja „ASS/SSA Direct Play” jest wyłączona. Stylu napisów bitmapowych (PGS, DVB, VobSub) nie można zmienić.';

  @override
  String get defaultSubtitleLanguage => 'Domyślny język napisów';

  @override
  String get subtitleDownloadLanguages => 'Subtitle Download Languages';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Languages to search when downloading subtitles, up to 5. Auto searches one language picked from your default subtitle language or the video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Preferowany język dodatkowych napisów';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Show a second subtitle track at the same time. The subtitle menu then asks for the primary or secondary track first';

  @override
  String get defaultToNoSubtitles => 'Domyślnie brak napisów';

  @override
  String get turnOffSubtitlesByDefault => 'Domyślnie wyłącz napisy';

  @override
  String get subtitleSize => 'Rozmiar napisów';

  @override
  String get primarySubtitleSlot => 'Główne';

  @override
  String get secondarySubtitleSlot => 'Dodatkowe';

  @override
  String get secondarySubtitleTrack => 'Ścieżka dodatkowych napisów';

  @override
  String get secondaryDelayAdjustment => 'Secondary Delay Adjustment';

  @override
  String decreaseValue(String setting) {
    return 'Zmniejsz: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Zwiększ: $setting';
  }

  @override
  String get textFillColor => 'Kolor wypełnienia tekstu';

  @override
  String get backgroundColor => 'Kolor tła';

  @override
  String get textStrokeColor => 'Kolor obrysu tekstu';

  @override
  String get subtitleCustomization => 'Dostosowywanie napisów';

  @override
  String get subtitleCustomizationDescription => 'Dostosuj wygląd napisów';

  @override
  String get subtitleMode => 'Tryb napisów';

  @override
  String get subtitleModeFlagged => 'Oznaczone';

  @override
  String get subtitleModeAlways => 'Zawsze';

  @override
  String get subtitleModeForeign => 'W innym języku';

  @override
  String get subtitleModeForced => 'Wymuszone';

  @override
  String get subtitleModeFlaggedDescription =>
      'Odtwarza ścieżki oznaczone w metadanych pliku jako „domyślne” lub „wymuszone”.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatycznie wczytuj i wyświetlaj napisy przy każdym uruchomieniu wideo.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatycznie włącza napisy, jeśli domyślna ścieżka audio jest w języku innym niż wybrany.';

  @override
  String get subtitleModeForcedDescription =>
      'Wczytuje tylko napisy oznaczone jako wymuszone.';

  @override
  String get subtitleModeNoneDescription =>
      'Całkowicie wyłącza automatyczne wczytywanie napisów.';

  @override
  String get fallbackSubtitleLanguage => 'Zapasowy język napisów';

  @override
  String get subtitleStream => 'Strumień napisów';

  @override
  String get subtitlePreviewText =>
      'Szybki brązowy lis przeskakuje leniwego psa';

  @override
  String get verticalOffset => 'Przesunięcie pionowe';

  @override
  String get pgsDirectPlay => 'PGS Direct Play';

  @override
  String get directPlayPgsSubtitles =>
      'Odtwarzanie napisów PGS przez Direct Play';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles =>
      'Odtwarzanie napisów ASS/SSA przez Direct Play';

  @override
  String get white => 'Biały';

  @override
  String get black => 'Czarny';

  @override
  String get yellow => 'Żółty';

  @override
  String get green => 'Zielony';

  @override
  String get cyan => 'Cyjan';

  @override
  String get red => 'Czerwony';

  @override
  String get transparent => 'Przezroczysty';

  @override
  String get semiTransparentBlack => 'Półprzezroczysty czarny';

  @override
  String get semiTransparentWhite => 'Półprzezroczysty biały';

  @override
  String get lightGray => 'Jasnoszary';

  @override
  String get darkGray => 'Ciemnoszary';

  @override
  String get blue => 'Niebieski';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Globalny';

  @override
  String get desktop => 'Komputer';

  @override
  String get mobile => 'Mobilny';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Wczytano ustawienia profilu $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nie udało się wczytać ustawień profilu $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Zsynchronizowano ustawienia lokalne z profilem $profile.';
  }

  @override
  String get syncing => 'Synchronizacja...';

  @override
  String resetProfileTitle(String profile) {
    return 'Przywrócić domyślne ustawienia profilu $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Usuwa profil $profile z serwera i przywraca domyślne wartości wszystkich synchronizowanych ustawień na tym urządzeniu.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Usuwa wszystkie zapisane profile z serwera i przywraca domyślne wartości wszystkich synchronizowanych ustawień na tym urządzeniu.';

  @override
  String profileReset(String profile) {
    return 'Przywrócono domyślne ustawienia profilu $profile.';
  }

  @override
  String get resetRatingsTitle => 'Przywrócić domyślne oceny?';

  @override
  String get resetRatingsDescription =>
      'Przywraca domyślne ustawienia ocen, w tym widoczne źródła i kolejność ich wyświetlania.';

  @override
  String get ratingsReset => 'Przywrócono domyślne ustawienia ocen.';

  @override
  String failedToResetProfile(String profile) {
    return 'Nie udało się przywrócić domyślnych ustawień profilu $profile.';
  }

  @override
  String get profileSyncHidden => 'Synchronizacja profilu ukryta';

  @override
  String get enablePluginSyncDescription =>
      'Włącz synchronizację wtyczki serwera w ustawieniach wtyczki, aby wyświetlić tutaj opcje profilu.';

  @override
  String get quality => 'Jakość';

  @override
  String get defaultDownloadQuality => 'Domyślna jakość pobierania';

  @override
  String get network => 'Sieć';

  @override
  String get wifiOnlyDownloads => 'Pobieranie tylko przez Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Włącz pobieranie offline';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Pokazuj opcje pobierania na stronach materiałów';

  @override
  String get reportDownloadsActivity =>
      'Pokazuj aktywność pobierania na serwerze';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Pozwól administratorowi serwera wyświetlać transkodowane pobrania w panelu';

  @override
  String get onlyDownloadOnWifi => 'Pobieraj tylko po podłączeniu do Wi-Fi';

  @override
  String get storage => 'Pamięć';

  @override
  String get storageUsed => 'Zajęte miejsce';

  @override
  String get manage => 'Zarządzaj';

  @override
  String get calculating => 'Obliczanie...';

  @override
  String get downloadLocation => 'Lokalizacja pobierania';

  @override
  String get defaultLabel => 'Domyślny';

  @override
  String get sdCard => 'Karta SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android pozwala Moonfin zapisywać pliki tylko w folderach aplikacji, a to urządzenie nie ma wymiennej pamięci. Włącz powyżej opcję „Zapisuj w folderze Pobrane”, aby inne aplikacje miały dostęp do pobranych plików.';

  @override
  String get saveToDownloadsFolder => 'Zapisuj w folderze Pobrane';

  @override
  String get downloadsVisibleToOtherApps =>
      'Pobrane/Moonfin — widoczne dla innych aplikacji';

  @override
  String get dangerZone => 'Strefa zagrożenia';

  @override
  String get clearAllDownloads => 'Wyczyść wszystkie pobrane pliki';

  @override
  String get original => 'Oryginalny';

  @override
  String get changeDownloadLocation => 'Zmień lokalizację pobierania';

  @override
  String get changeDownloadLocationDescription =>
      'Nowe pliki do pobrania zostaną zapisane w wybranym folderze. Istniejącymi plikami można zarządzać w ustawieniach pamięci.';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get cannotWriteToFolder =>
      'Nie można zapisać w wybranym folderze. Wybierz inną lokalizację lub przyznaj uprawnienia do przechowywania.';

  @override
  String get saveToDownloadsFolderQuestion => 'Zapisać w folderze Pobrane?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Pobrane materiały zostaną zapisane w folderze Pobrane/Moonfin na Twoim urządzeniu. Pliki będą widoczne także w innych aplikacjach, np. galerii lub odtwarzaczu muzyki.\n\nIstniejące pobrania pozostaną w obecnej lokalizacji.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkodowanie: brak informacji o pozostałym czasie';

  @override
  String get enable => 'Włącz';

  @override
  String get clearAllDownloadsWarning =>
      'Usunie to wszystkie pobrane materiały. Tej operacji nie można cofnąć.';

  @override
  String get clearAll => 'Wyczyść wszystko';

  @override
  String get navigationStyle => 'Styl nawigacji';

  @override
  String get topBar => 'Górny pasek';

  @override
  String get leftSidebar => 'Lewy pasek boczny';

  @override
  String get showShuffleButton => 'Pokaż przycisk odtwarzania losowego';

  @override
  String get showGenresButton => 'Pokaż przycisk gatunków';

  @override
  String get showFavoritesButton => 'Pokaż przycisk Ulubione';

  @override
  String get showLiveTvButton => 'Pokaż przycisk Live TV';

  @override
  String get showDownloadsButton => 'Pokaż przycisk pobierania';

  @override
  String get showLibrariesInButton => 'Pokaż biblioteki na pasku narzędzi';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Zawsze rozwijaj etykiety paska nawigacji';

  @override
  String get showSeerrButton => 'Pokaż przycisk Seerr';

  @override
  String get navbarOpacity => 'Nieprzezroczystość paska nawigacyjnego';

  @override
  String get navbarColor => 'Kolor paska nawigacyjnego';

  @override
  String get mediaBarOverlayColor => 'Kolor nakładki';

  @override
  String get mediaBarOverlayOpacity => 'Krycie nakładki';

  @override
  String get gray => 'Szary';

  @override
  String get darkBlue => 'Ciemnoniebieski';

  @override
  String get purple => 'Fioletowy';

  @override
  String get teal => 'Morski';

  @override
  String get navy => 'Granatowy';

  @override
  String get charcoal => 'Grafitowy';

  @override
  String get brown => 'Brązowy';

  @override
  String get darkRed => 'Ciemnoczerwony';

  @override
  String get darkGreen => 'Ciemnozielony';

  @override
  String get slate => 'Łupkowy';

  @override
  String get indigo => 'Indygo';

  @override
  String get libraryDisplay => 'Wyświetlanie biblioteki';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get overridePerLibrarySettings =>
      'Zastąp ustawienia dla poszczególnych bibliotek';

  @override
  String get applyImageTypeToAllLibraries =>
      'Zastosuj typ obrazu do wszystkich bibliotek';

  @override
  String get multiServerLibraries => 'Biblioteki wieloserwerowe';

  @override
  String get showLibrariesFromAllServers =>
      'Pokaż biblioteki ze wszystkich podłączonych serwerów';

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
  String get mergeRecentRowsByType => 'Łącz ostatnie sekcje według typu';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Łącz biblioteki tego samego typu w sekcjach „Ostatnio dodane” i „Ostatnio wydane”.';

  @override
  String get libraryView => 'Widok biblioteki';

  @override
  String get libraryStyle => 'Video Library Style';

  @override
  String get libraryStyleDescription =>
      'Classic is the original header with icon buttons. Modern puts search and labeled sort, group and filter buttons in one bar. Docked moves the controls and the letters into a side panel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic is the original header with icon buttons. Modern adds labeled sort, group and filter chips under the search. Docked keeps the controls in a bar at the bottom of the screen.';

  @override
  String get libraryStyleClassic => 'Klasyczny';

  @override
  String get libraryStyleModern => 'Nowoczesny';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Klasyczny';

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
  String get musicLibraryStyleClassic => 'Klasyczny';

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
  String get libraryShowLabel => 'Pokaż';

  @override
  String get libraryAToZ => 'A to Z';

  @override
  String get libraryJumpToLetter => 'Jump to letter';

  @override
  String get groupItemsIntoCollections => 'Grupuj pozycje w kolekcje';

  @override
  String get hideCollectionAssociatedItems =>
      'Ukrywaj pozycje należące do kolekcji podczas przeglądania bibliotek';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Informacja o grupowaniu biblioteki';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Aby korzystać z tego ustawienia, upewnij się, że opcje „Grupuj filmy w kolekcje” i/lub „Grupuj seriale w kolekcje” są włączone w ustawieniach wyświetlania Twojej biblioteki na serwerze Jellyfin lub Emby.';

  @override
  String get libraryVisibility => 'Widoczność biblioteki';

  @override
  String get libraryVisibilityDescription =>
      'Ustaw widoczność każdej biblioteki na ekranie głównym. Uruchom ponownie Moonfin, aby zastosować zmiany.';

  @override
  String get showInNavigation => 'Pokaż w nawigacji';

  @override
  String get showInLatestMedia =>
      'Pokazuj w sekcjach „Ostatnio dodane” i „Ostatnio wydane”';

  @override
  String get libraryOrder => 'Kolejność biblioteki';

  @override
  String get libraryOrderSubtitle => 'Wybierz kolejność swoich bibliotek';

  @override
  String get libraryOrderDescription =>
      'Biblioteki będą wyświetlane w tej kolejności w sekcji Moje media, wierszach „Ostatnio dodane” oraz na pasku nawigacji. Kolejność jest zapisywana na koncie serwera, dzięki czemu inne aplikacje, do których się zalogujesz, również z niej skorzystają.';

  @override
  String get libraryOrderTvHint =>
      'Naciśnij w lewo lub w prawo, aby przesunąć zaznaczoną bibliotekę.';

  @override
  String get libraryOrderSaveFailed =>
      'Nie udało się zapisać kolejności bibliotek';

  @override
  String get sourceLibraries => 'Biblioteki źródłowe';

  @override
  String get sourceCollections => 'Kolekcje źródłowe';

  @override
  String get excludedGenres => 'Wykluczone gatunki';

  @override
  String get selectAll => 'Wybierz wszystko';

  @override
  String itemsSelected(int count) {
    return 'Wybrano: $count';
  }

  @override
  String get mediaBar => 'Pasek multimediów';

  @override
  String get mediaSources => 'Źródła mediów';

  @override
  String get behavior => 'Zachowanie';

  @override
  String get seconds => 'sekundy';

  @override
  String get mediaBarMode => 'Styl paska multimediów';

  @override
  String get mediaBarModeDescription =>
      'Wybierz jeden z różnych stylów paska multimediów lub wyłącz go';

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
  String get mediaBarModeOff => 'Wyłączony';

  @override
  String get mediaBarModeBookshelf => 'Półka';

  @override
  String get mediaBarModeGallery => 'Galeria';

  @override
  String get mediaBarModeBanner => 'Baner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Włącz pasek multimediów';

  @override
  String get showFeaturedContentSlideshow =>
      'Pokazuj polecane treści na ekranie głównym';

  @override
  String get contentType => 'Typ treści';

  @override
  String get mediaBarSourceType => 'Źródło';

  @override
  String get mediaBarSourceRandom => 'Losowo';

  @override
  String get mediaBarSortOrder => 'Kolejność sortowania';

  @override
  String get mediaBarSortOrderDescription =>
      'Order in which selected media bar slides are displayed';

  @override
  String get mediaBarSortDefault => 'Source Default';

  @override
  String get mediaBarSortRandom => 'Losowo';

  @override
  String get mediaBarSortDateAddedNewest => 'Data dodania (od najnowszych)';

  @override
  String get mediaBarSortDateAddedOldest => 'Data dodania (od najstarszych)';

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
  String get moviesAndTvShows => 'Filmy i seriale';

  @override
  String get moviesOnly => 'Tylko filmy';

  @override
  String get tvShowsOnly => 'Tylko seriale';

  @override
  String get itemCount => 'Liczba pozycji';

  @override
  String get noneSelected => 'Nie wybrano żadnego';

  @override
  String get noneExcluded => 'Brak wykluczonych';

  @override
  String get autoAdvance => 'Automatyczne przejście';

  @override
  String get autoAdvanceSlides =>
      'Automatycznie przechodź do następnego slajdu';

  @override
  String get autoAdvanceInterval => 'Czas między slajdami';

  @override
  String get trailerPreview => 'Podgląd zwiastuna';

  @override
  String get autoPlayTrailers =>
      'Automatycznie odtwarzaj zwiastuny na pasku multimediów po 3 sekundach';

  @override
  String get trailerAudio => 'Dźwięk zwiastunów';

  @override
  String get enableTrailerAudio =>
      'Włącz dźwięk w zwiastunach na pasku multimediów';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Napisy w zwiastunach';

  @override
  String get trailerCaptionsDescription =>
      'Pokazuj napisy w zwiastunach z YouTube na pasku multimediów';

  @override
  String get episodePreview => 'Podgląd odcinka';

  @override
  String get mediaPreview => 'Podgląd materiałów';

  @override
  String get episodePreviewDescription =>
      'Odtwarzaj 30-sekundowy podgląd na zaznaczonych, wskazanych kursorem lub długo naciśniętych kartach';

  @override
  String get mediaPreviewDescription =>
      'Odtwarzaj 30-sekundowy podgląd na zaznaczonych, wskazanych kursorem lub długo naciśniętych kartach';

  @override
  String get previewAudio => 'Podgląd dźwięku';

  @override
  String get enablePreviewAudio => 'Włącz dźwięk w podglądach materiałów';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Ostatnio dodane';

  @override
  String get recentlyReleased => 'Ostatnio wydane';

  @override
  String get recentlyReleasedSeriesType =>
      'Sortowanie ostatnio wydanych seriali';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sortuj sekcje ostatnio wydanych seriali według serialu, najnowszego sezonu lub daty emisji najnowszego odcinka';

  @override
  String get myMedia => 'Moje media';

  @override
  String get myMediaSmall => 'Moje media (małe)';

  @override
  String get continueWatching => 'Oglądaj dalej';

  @override
  String get resumeAudio => 'Kontynuuj słuchanie';

  @override
  String get resumeBooks => 'Kontynuuj czytanie';

  @override
  String get activeRecordings => 'Aktywne nagrania';

  @override
  String get playlists => 'Playlisty';

  @override
  String get liveTV => 'Telewizja na żywo';

  @override
  String get favoriteChannels => 'Ulubione kanały';

  @override
  String get resetToDefaults => 'Przywróć ustawienia domyślne';

  @override
  String get homeRowPosterSize => 'Rozmiar plakatów w sekcjach ekranu głównego';

  @override
  String get configureImageTypeForEachRow =>
      'Wybierz typ grafiki osobno dla każdej aktywnej sekcji';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Połącz „Oglądaj dalej” i „Następne”';

  @override
  String get combineBothRows =>
      'Połącz obie sekcje w jedną sekcję ekranu głównego';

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
  String get nextUpMaxDays => 'Maksymalna liczba dni w „Następne”';

  @override
  String get nextUpMaxDaysDescription =>
      'Jak długo serial pozostaje w sekcji „Następne” od ostatniego oglądania';

  @override
  String daysValue(int days) {
    return '$days dni';
  }

  @override
  String get fullScreenRows => 'Rozszerzone sekcje';

  @override
  String get fullScreenRowsDescription =>
      'Wyświetlaj tylko jedną sekcję na ekran';

  @override
  String get homeRowsPadding => 'Odstępy między sekcjami';

  @override
  String get homeRowsPaddingDescription =>
      'Dostosuj odstępy między sekcjami ekranu głównego';

  @override
  String get homeRowsPaddingClassic => 'Classic Row Padding';

  @override
  String get homeRowsPaddingModern => 'Modern Row Padding';

  @override
  String get homeRowsGenresAndStudios => 'Genres and Studios';

  @override
  String get homeRowsExternalLists => 'Listy zewnętrzne';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Ustawienia sekcji';

  @override
  String get autoLogin => 'Automatyczne logowanie';

  @override
  String get lastUser => 'Ostatni użytkownik';

  @override
  String get currentUser => 'Bieżący użytkownik';

  @override
  String get alwaysAuthenticate => 'Zawsze uwierzytelniaj';

  @override
  String get requirePasswordWithToken =>
      'Wymagaj hasła nawet przy przechowywanym tokenie';

  @override
  String get confirmExit => 'Potwierdź wyjście';

  @override
  String get showConfirmationBeforeExiting =>
      'Pokaż potwierdzenie przed wyjściem';

  @override
  String get blockContentWithRatings =>
      'Blokuj treści z następującymi klasyfikacjami wiekowymi:';

  @override
  String get noContentRatingsFound =>
      'Na tym serwerze nie znaleziono jeszcze żadnych klasyfikacji wiekowych.';

  @override
  String get couldNotLoadServerRatings =>
      'Nie udało się wczytać klasyfikacji wiekowych z serwera. Wyświetlane są tylko zapisane klasyfikacje.';

  @override
  String get couldNotRefreshRatings =>
      'Nie udało się odświeżyć klasyfikacji wiekowych z serwera. Wyświetlane są zapisane klasyfikacje.';

  @override
  String get enablePinCode => 'Włącz kod PIN';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'Wymagaj kodu PIN, aby uzyskać dostęp do konta';

  @override
  String get changePin => 'Zmień PIN';

  @override
  String get setNewPinCode => 'Ustaw nowy kod PIN';

  @override
  String get removePin => 'Usuń PIN';

  @override
  String get removePinProtection => 'Usuń ochronę kodem PIN';

  @override
  String get screensaver => 'Wygaszacz ekranu';

  @override
  String get inAppScreensaver => 'Wygaszacz ekranu w aplikacji';

  @override
  String get enableBuiltInScreensaver => 'Włącz wbudowany wygaszacz ekranu';

  @override
  String get mode => 'Tryb';

  @override
  String get libraryArt => 'Grafiki z biblioteki';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Zegar';

  @override
  String get timeout => 'Limit czasu';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Poziom ściemniania';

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
  String get maxAgeRating => 'Maksymalna klasyfikacja wiekowa';

  @override
  String get any => 'Dowolna';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Wymagaj klasyfikacji wiekowej';

  @override
  String get onlyShowRatedContent =>
      'Pokazuj tylko treści z klasyfikacją wiekową';

  @override
  String get displayClockDuringScreensaver =>
      'Wyświetl zegar podczas wygaszacza ekranu';

  @override
  String get clockModeStatic => 'Statyczny';

  @override
  String get clockModeBouncing => 'Odbijający się';

  @override
  String get screensaverGeneralSettings => 'Ustawienia ogólne';

  @override
  String get screensaverVisualComponents => 'Elementy wizualne';

  @override
  String get screensaverLibraryContent => 'Treści biblioteki';

  @override
  String get screensaverBackdrop => 'Tło';

  @override
  String get screensaverBackdropBlack => 'Czarne';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Spokój';

  @override
  String get screensaverBackdropNeonPulse => 'Neonowy puls';

  @override
  String get screensaverBackdropAurora => 'Zorza';

  @override
  String get screensaverAdditionalComponent => 'Dodatkowy element';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo Moonfin';

  @override
  String get screensaverComponentRunner => 'Biegacz';

  @override
  String get screensaverComponentMovement => 'Ruch elementu';

  @override
  String get screensaverComponentPosition => 'Położenie elementu';

  @override
  String get screensaverComponentSize => 'Rozmiar elementu';

  @override
  String get screensaverSourceLibrariesDefault => 'Wszystkie (domyślnie)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (krytycy)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (widzowie)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (użytkownik)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ocena społeczności';

  @override
  String get ratings => 'Oceny';

  @override
  String get additionalRatings => 'Dodatkowe oceny';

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
  String get showMdbListAndTmdbRatings => 'Pokaż oceny MDBList i TMDB';

  @override
  String get ratingLabels => 'Etykiety ocen';

  @override
  String get showLabelsNextToIcons => 'Pokaż etykiety obok ikon ocen';

  @override
  String get ratingBadges => 'Odznaki ocen';

  @override
  String get showDecorativeBadges => 'Pokaż ozdobne plakietki za ocenami';

  @override
  String get episodeRatings => 'Oceny odcinków';

  @override
  String get showRatingsOnEpisodes => 'Pokaż oceny poszczególnych odcinków';

  @override
  String get ratingSources => 'Źródła ocen';

  @override
  String get ratingSourcesDescription =>
      'Włącz i zmień kolejność źródeł ocen wyświetlanych w aplikacji';

  @override
  String get pluginDetected => 'Wykryto wtyczkę';

  @override
  String get pluginNotDetected => 'Nie wykryto wtyczki';

  @override
  String get pluginNotDetectedDescription =>
      'Wtyczka serwera nie jest obecnie wykrywana. Ustawienia lokalne nadal korzystają z zapisanych wartości lub ustawień domyślnych aplikacji.';

  @override
  String get moonbaseAddress => 'Moonbase Address';

  @override
  String get pluginConnected => 'Połączono';

  @override
  String pluginConnectedVersion(String version) {
    return 'Połączono, wersja $version';
  }

  @override
  String get pluginSyncOn => 'Synchronizacja włączona';

  @override
  String get pluginSyncOff => 'Synchronizacja wyłączona';

  @override
  String get syncProfileDescription =>
      'To urządzenie synchronizuje ustawienia z wybranym profilem, dopóki nie wybierzesz innego.';

  @override
  String get profileAppliesEverywhere => 'Obowiązuje wszędzie';

  @override
  String get profileOverridesGlobal => 'Zastępuje ustawienia globalne';

  @override
  String get profileThisDevice => 'To urządzenie';

  @override
  String get profileLoad => 'Wczytaj';

  @override
  String get profileLoadSubtitle => 'Z serwera na to urządzenie';

  @override
  String get profileSaveSubtitle => 'Z tego urządzenia na serwer';

  @override
  String resetNamedProfile(String profile) {
    return 'Zresetuj profil $profile';
  }

  @override
  String get recentRequests => 'Ostatnie prośby';

  @override
  String get recentlyAdded => 'Ostatnio dodane';

  @override
  String get trending => 'Na czasie';

  @override
  String get popularMovies => 'Popularne filmy';

  @override
  String get movieGenres => 'Gatunki filmów';

  @override
  String get upcomingMovies => 'Nadchodzące filmy';

  @override
  String get studios => 'Wytwórnie';

  @override
  String get popularSeries => 'Popularne seriale';

  @override
  String get seriesGenres => 'Gatunki seriali';

  @override
  String get upcomingSeries => 'Nadchodzące seriale';

  @override
  String get networks => 'Serwisy';

  @override
  String get tags => 'Tagi';

  @override
  String get genresAndTags => 'Gatunki i tagi';

  @override
  String get seerrDiscoveryRows => 'Sekcje odkrywania Seerr';

  @override
  String get seerrDiscoverSliders => 'Karuzele odkrywania Seerr';

  @override
  String get yourWatchlist => 'Do obejrzenia';

  @override
  String get resetRowsToDefaults => 'Przywróć domyślny układ sekcji';

  @override
  String get enableSeerr => 'Włącz Seerr';

  @override
  String get showSeerrInNavigation =>
      'Pokaż Seerr w nawigacji (wymaga wtyczki serwera)';

  @override
  String get seerrUnavailable =>
      'Niedostępne, ponieważ obsługa Seerr po stronie serwera jest wyłączona.';

  @override
  String get nsfwFilter => 'Filtr NSFW';

  @override
  String get hideAdultContent => 'Ukryj w wynikach treści dla dorosłych';

  @override
  String get showMissingCollectionItems => 'Pokaż brakujące pozycje kolekcji';

  @override
  String get showMissingCollectionItemsDesc =>
      'Uwzględniaj brakujące pozycje na stronach kolekcji';

  @override
  String get showSeerrAvailabilityBadges =>
      'Pokaż oznaczenia dostępności Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Pokazuj oznaczenia dostępności sezonów na stronach szczegółów materiałów';

  @override
  String get seerrBadgeStyle => 'Badge Style';

  @override
  String get seerrBadgeStyleDescription =>
      'Badge puts Seerr\'s dot in a corner. Banner runs the status across the top of the poster.';

  @override
  String get seerrBadgeStyleBadge => 'Badge';

  @override
  String get seerrNotificationsSection => 'Powiadomienia';

  @override
  String get seerrNotifyNewRequestsTitle => 'Powiadomienia o nowych prośbach';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Powiadamiaj mnie, gdy ktoś wyśle prośbę';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Aktualizacje próśb';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Zatwierdzenia, odrzucenia i dodanie do biblioteki';

  @override
  String get seerrNotifyIssuesTitle => 'Aktualizacje zgłoszeń';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Nowe zgłoszenia, odpowiedzi i rozwiązania';

  @override
  String get seerrNotifyNewMediaTitle => 'Dodano nowe treści';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Nowe pozycje w bibliotece';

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
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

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
  String get notificationsRecordings => 'Nagrania';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Inne';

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
  String get notificationChannelGeneral => 'Ogólne';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Zgłoszenia';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Nagrania';

  @override
  String loggedInAs(String username) {
    return 'Zalogowano jako: $username';
  }

  @override
  String get discoverRows => 'Odkryj w Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Wybierz sekcje widoczne na stronie głównej Seerr. Przeciągnij, aby zmienić kolejność. Własna kolejność synchronizuje się z Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Wybierz sekcje widoczne na stronie głównej Seerr. Przeciągnij, aby zmienić kolejność. Własna kolejność synchronizuje się z Moonbase.';

  @override
  String get enabled => 'Włączone';

  @override
  String get hidden => 'Ukryty';

  @override
  String get aboutTitle => 'O aplikacji';

  @override
  String versionValue(String version) {
    return 'Wersja $version';
  }

  @override
  String get openSourceLicenses => 'Licencje open source';

  @override
  String get sourceCode => 'Kod źródłowy';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Sprawdź teraz dostępność aktualizacji';

  @override
  String get checksLatestDesktopRelease =>
      'Sprawdza najnowszą wersję komputerową dla tej platformy';

  @override
  String get youAreUpToDate => 'Jesteś na bieżąco.';

  @override
  String get couldNotCheckForUpdates =>
      'Nie udało się teraz sprawdzić dostępności aktualizacji.';

  @override
  String get noCompatibleUpdate =>
      'Nie znaleziono kompatybilnego pakietu aktualizacji dla tej platformy.';

  @override
  String get updateChecksNotSupported =>
      'Sprawdzanie aktualizacji nie jest obsługiwane na tej platformie.';

  @override
  String get updateNotificationsDisabled =>
      'Powiadomienia o aktualizacjach są wyłączone.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Proszę poczekać przed ponownym sprawdzeniem.';

  @override
  String get latestUpdateAlreadyShown =>
      'Najnowsza aktualizacja została już wyświetlona.';

  @override
  String get updateAvailable => 'Dostępna aktualizacja.';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostępna aktualizacja: v$version';
  }

  @override
  String get updateNotifications => 'Powiadomienia o aktualizacjach';

  @override
  String get showWhenUpdatesAvailable =>
      'Pokaż, kiedy dostępne są aktualizacje';

  @override
  String updateAvailableTitle(String version) {
    return 'Dostępna wersja v$version';
  }

  @override
  String get readReleaseNotes => 'Przeczytaj informacje o wersji';

  @override
  String get downloadingUpdate => 'Pobieranie aktualizacji...';

  @override
  String get updateDownloadFailed =>
      'Pobieranie aktualizacji nie powiodło się. Spróbuj ponownie.';

  @override
  String get openReleasesPage => 'Otwórz stronę z wydaniami';

  @override
  String get navigation => 'Nawigacja';

  @override
  String get watchedIndicatorsBackdrops => 'Wskaźniki obejrzenia, grafiki tła';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Kolor zaznaczenia, wskaźniki obejrzenia, grafiki tła';

  @override
  String get navbarStyleToolbarAppearance =>
      'Styl paska nawigacyjnego, przyciski paska narzędzi, wygląd';

  @override
  String get featuredContentAppearance => 'Polecane treści, wygląd';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limit pamięci podręcznej obrazów';

  @override
  String get clearImageCache => 'Wyczyść pamięć podręczną obrazów';

  @override
  String get imageCacheCleared => 'Wyczyszczono pamięć podręczną obrazów';

  @override
  String get clear => 'Wyczyść';

  @override
  String get browse => 'Przeglądaj';

  @override
  String get noResults => 'Brak wyników';

  @override
  String get seerrAvailableStatus => 'Dostępne';

  @override
  String get seerrRequestedStatus => 'Prośba wysłana';

  @override
  String get seerrDownloading => 'Pobieranie';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Pobieranie · $done / $total';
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
    return 'Pobieranie · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importowanie';

  @override
  String get seerrWaitingForImport => 'Downloaded, waiting for import';

  @override
  String get seerrDownloadStalled => 'Stalled';

  @override
  String get seerrDownloadFailed => 'Pobieranie nie powiodło się';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
    );
    return '$_temp0';
  }

  @override
  String get seerrSettings => 'Ustawienia Seerr';

  @override
  String get requestMore => 'Poproś o więcej';

  @override
  String get requestMore4k => 'Poproś o więcej w 4K';

  @override
  String get request => 'Poproś';

  @override
  String get request4k => 'Poproś o 4K';

  @override
  String get requested4k => 'Poproszono o 4K';

  @override
  String get cancelRequest => 'Anuluj prośbę';

  @override
  String get cancelRequest4k => 'Anuluj prośbę o 4K';

  @override
  String get playInMoonfin => 'Odtwórz w Moonfin';

  @override
  String get requestedByLabel => 'Prośba od';

  @override
  String requestedByName(String name) {
    return 'Prośba od $name';
  }

  @override
  String get manageRequests => 'Zarządzaj prośbami';

  @override
  String get watchlist => 'Do obejrzenia';

  @override
  String get onWatchlist => 'Na liście „Do obejrzenia”';

  @override
  String get approve => 'Zatwierdź';

  @override
  String get declineAction => 'Odrzuć';

  @override
  String get similar => 'Podobne';

  @override
  String get recommendations => 'Polecane';

  @override
  String cancelRequestForTitle(String title) {
    return 'Anulować prośbę o „$title”?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prośby o „$title”',
      many: '$count próśb o „$title”',
      few: '$count prośby o „$title”',
      one: '$count prośbę o „$title”',
    );
    return 'Anulować $_temp0?';
  }

  @override
  String get keep => 'Zachowaj';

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
      'Nie znaleziono tego tytułu w bibliotece Moonfin';

  @override
  String get errorSearchingLibrary => 'Nie udało się przeszukać biblioteki';

  @override
  String budgetAmount(String amount) {
    return 'Budżet: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Przychód: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Poproś o $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Poproś o $type w 4K';
  }

  @override
  String get submitRequest => 'Poproś';

  @override
  String get allSeasons => 'Wszystkie sezony';

  @override
  String get seerrSeriesContinuing =>
      'Serial jest kontynuowany · O kolejne sezony będzie można poprosić';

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
  String get advancedOptions => 'Opcje zaawansowane';

  @override
  String get noServiceServersConfigured =>
      'Nie skonfigurowano żadnych serwerów usług';

  @override
  String get server => 'Serwer';

  @override
  String get qualityProfile => 'Profil jakości';

  @override
  String get rootFolder => 'Folder główny';

  @override
  String get showMore => 'Pokaż więcej';

  @override
  String get appearances => 'Role';

  @override
  String get crewSection => 'Twórcy';

  @override
  String get noRequests => 'Brak próśb';

  @override
  String get pendingStatus => 'Oczekujące';

  @override
  String get declinedStatus => 'Odrzucone';

  @override
  String get partiallyAvailable => 'Częściowo dostępne';

  @override
  String get downloadingStatus => 'Pobieranie';

  @override
  String get approvedStatus => 'Zatwierdzone';

  @override
  String get notRequestedStatus => 'Brak prośby';

  @override
  String get blocklistedStatus => 'Zablokowane';

  @override
  String get deletedStatus => 'Usunięte';

  @override
  String get failedStatus => 'Niepowodzenie';

  @override
  String get processingStatus => 'Przetwarzanie';

  @override
  String modifiedByName(String name) {
    return 'Zmienione przez $name';
  }

  @override
  String get completedStatus => 'Zakończone';

  @override
  String get requestErrorDuplicate => 'Prośba o ten tytuł została już wysłana';

  @override
  String get requestErrorQuota => 'Osiągnięto limit próśb';

  @override
  String get requestErrorBlocklisted =>
      'Ten tytuł jest na liście zablokowanych';

  @override
  String get requestErrorNoSeasons => 'Brak sezonów, o które można poprosić';

  @override
  String get requestErrorPermission =>
      'Nie masz uprawnień do wysłania tej prośby';

  @override
  String get seerrRequestsTitle => 'Prośby';

  @override
  String get seerrIssuesTitle => 'Zgłoszenia';

  @override
  String get sortNewest => 'Najnowsze';

  @override
  String get sortLastModified => 'Ostatnio zmodyfikowane';

  @override
  String get noIssues => 'Brak zgłoszeń';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Pozostało $remaining z $limit próśb o filmy';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Pozostało $remaining z $limit próśb o sezony';
  }

  @override
  String partOfCollectionName(String name) {
    return 'W kolekcji $name';
  }

  @override
  String get viewCollection => 'Zobacz kolekcję';

  @override
  String get requestCollection => 'Poproś o kolekcję';

  @override
  String requestMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmu',
      many: '$count filmów',
      few: '$count filmy',
      one: '$count film',
    );
    return 'Poproś o $_temp0';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Wysyłanie próśb: $current z $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prośby o $count filmu',
      many: 'próśb o $count filmów',
      few: 'prośby o $count filmy',
      one: 'prośbę o $count film',
    );
    return 'Wysłano $_temp0';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Wysłano prośby o $ok z $total filmów';
  }

  @override
  String get reportIssue => 'Zgłoś problem';

  @override
  String get issueTypeVideo => 'Wideo';

  @override
  String get issueTypeAudio => 'Audio';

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
  String get whatsWrong => 'Na czym polega problem?';

  @override
  String get allEpisodes => 'Wszystkie odcinki';

  @override
  String get episode => 'Odcinek';

  @override
  String get openStatus => 'Otwarte';

  @override
  String get resolvedStatus => 'Rozwiązane';

  @override
  String get resolveAction => 'Rozwiąż';

  @override
  String get reopenAction => 'Otwórz ponownie';

  @override
  String reportedByName(String name) {
    return 'Zgłoszone przez $name';
  }

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentarza',
      many: '$count komentarzy',
      few: '$count komentarze',
      one: '$count komentarz',
    );
    return '$_temp0';
  }

  @override
  String get addComment => 'Dodaj komentarz';

  @override
  String get deleteIssueConfirm => 'Usunąć to zgłoszenie?';

  @override
  String get submitReport => 'Wyślij zgłoszenie';

  @override
  String get tmdbScore => 'Wynik TMDB';

  @override
  String get releaseDateLabel => 'Data premiery';

  @override
  String get firstAirDateLabel => 'Data pierwszej emisji';

  @override
  String get revenueLabel => 'Przychód';

  @override
  String get runtimeLabel => 'Czas trwania';

  @override
  String get budgetLabel => 'Budżet';

  @override
  String get originalLanguageLabel => 'Język oryginalny';

  @override
  String get seasonsLabel => 'Sezony';

  @override
  String get episodesLabel => 'Odcinki';

  @override
  String get access => 'Dostęp';

  @override
  String get add => 'Dodaj';

  @override
  String get address => 'Adres';

  @override
  String get analytics => 'Analityka';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Treści';

  @override
  String get copy => 'Kopiuj';

  @override
  String get create => 'Utwórz';

  @override
  String get disable => 'Wyłącz';

  @override
  String get done => 'Gotowe';

  @override
  String get edit => 'Edytuj';

  @override
  String get encoding => 'Kodowanie';

  @override
  String get error => 'Błąd';

  @override
  String get forward => 'Do przodu';

  @override
  String get general => 'Ogólne';

  @override
  String get go => 'Przejdź';

  @override
  String get install => 'Zainstaluj';

  @override
  String get installed => 'Zainstalowany';

  @override
  String get interval => 'Interwał';

  @override
  String get name => 'Nazwa';

  @override
  String get networking => 'Sieć';

  @override
  String get next => 'Dalej';

  @override
  String get path => 'Ścieżka';

  @override
  String get paused => 'Wstrzymano';

  @override
  String get permissions => 'Uprawnienia';

  @override
  String get processing => 'Przetwarzanie';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Dostawca';

  @override
  String get refresh => 'Odśwież';

  @override
  String get remote => 'Pilot';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get revoke => 'Cofnij';

  @override
  String get role => 'Rola';

  @override
  String get root => 'Główny';

  @override
  String get run => 'Uruchom';

  @override
  String get search => 'Szukaj';

  @override
  String get select => 'Wybierz';

  @override
  String get send => 'Wyślij';

  @override
  String get sessions => 'Sesje';

  @override
  String get set => 'Ustaw';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Czas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Odinstaluj';

  @override
  String get up => 'W górę';

  @override
  String get update => 'Aktualizacja';

  @override
  String get upload => 'Prześlij';

  @override
  String get unmute => 'Wyłącz wyciszenie';

  @override
  String get mute => 'Wycisz';

  @override
  String get branding => 'Marka';

  @override
  String get adminDrawerDashboard => 'Panel';

  @override
  String get adminDrawerAnalytics => 'Analityka';

  @override
  String get adminDrawerSettings => 'Ustawienia';

  @override
  String get adminDrawerBranding => 'Marka';

  @override
  String get adminDrawerUsers => 'Użytkownicy';

  @override
  String get adminDrawerLibraries => 'Biblioteki';

  @override
  String get adminDrawerDisplay => 'Wyświetlanie';

  @override
  String get adminDrawerMetadata => 'Metadane';

  @override
  String get adminDrawerNfo => 'Ustawienia NFO';

  @override
  String get adminDrawerTranscoding => 'Transkodowanie';

  @override
  String get adminDrawerResume => 'Wznawianie';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Urządzenia';

  @override
  String get adminDrawerActivity => 'Aktywność';

  @override
  String get adminDrawerNetworking => 'Sieć';

  @override
  String get adminDrawerApiKeys => 'Klucze API';

  @override
  String get adminDrawerBackups => 'Kopie zapasowe';

  @override
  String get adminDrawerLogs => 'Dzienniki';

  @override
  String get adminDrawerScheduledTasks => 'Zaplanowane zadania';

  @override
  String get adminDrawerPlugins => 'Wtyczki';

  @override
  String get adminDrawerRepositories => 'Repozytoria';

  @override
  String get adminDrawerLiveTv => 'Telewizja na żywo';

  @override
  String get adminExitTooltip => 'Wyjdź z panelu administracyjnego';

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
  String get adminEmbyConnect => 'Emby Connect';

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
  String get adminTranscodingHwaAdvanced => 'Zaawansowane';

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
  String get adminExternalIdTypePerson => 'Osoba';

  @override
  String get adminExternalIdTypeArtist => 'Artysta';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Album Artist';

  @override
  String get adminExternalIdTypeOtherArtist => 'Other Artist';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Release Group';

  @override
  String get adminExternalIdTypeBook => 'Książka';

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
  String get adminImageTypeMenu => 'Menu';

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
  String get adminMetadataFieldArtists => 'Artyści';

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
  String get adminMetadataSectionRatings => 'Oceny';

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
  String get adminLiveTvTabRecordings => 'Nagrania';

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
  String get adminLogLevelNone => 'Brak';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Nieudane';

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
  String get adminLogWatch => 'Oglądaj';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Przegląd';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Odtwarzanie';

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
  String get adminDashboardLoadFailed => 'Nie udało się wczytać panelu';

  @override
  String get adminMediaOverview => 'Przegląd treści';

  @override
  String get adminMediaTotalsError =>
      'Nie udało się wczytać podsumowania treści na serwerze.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Szybki przegląd treści znajdujących się na tym serwerze.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Dostępne aktualizacje wtyczek: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Wtyczki wymagające ponownego uruchomienia: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Nieudane zaplanowane zadania: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Podział treści';

  @override
  String get analyticsVideoCodecs => 'Kodeki wideo';

  @override
  String get analyticsAudioCodecs => 'Kodeki audio';

  @override
  String get analyticsContainers => 'Kontenery';

  @override
  String get analyticsTopGenres => 'Najpopularniejsze gatunki';

  @override
  String get analyticsReleaseYears => 'Lata wydania';

  @override
  String get analyticsContentRatings => 'Klasyfikacje wiekowe';

  @override
  String get analyticsRuntimeBuckets => 'Przedziały czasu trwania';

  @override
  String get analyticsFileFormats => 'Formaty plików';

  @override
  String get analyticsNoData => 'Brak dostępnych danych.';

  @override
  String get adminServerInfo => 'Informacje o serwerze';

  @override
  String get adminRestartPending => 'Oczekuje na ponowne uruchomienie';

  @override
  String get adminServerPaths => 'Ścieżki serwera';

  @override
  String get adminServerActions => 'Działania serwera';

  @override
  String get adminRestartServer => 'Uruchom ponownie serwer';

  @override
  String get adminShutdownServer => 'Wyłącz serwer';

  @override
  String get adminLibraryScanStarted => 'Rozpoczęto skanowanie biblioteki';

  @override
  String errorGeneric(String error) {
    return 'Błąd: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Trwa ponowne uruchamianie serwera';

  @override
  String get adminServerRebootMessage =>
      'Trwa ponowne uruchamianie serwera. Uruchom ponownie Moonfin';

  @override
  String get adminActiveSessions => 'Aktywne sesje';

  @override
  String get adminSessionsLoadFailed => 'Nie udało się wczytać sesji';

  @override
  String get adminNoActiveSessions => 'Brak aktywnych sesji';

  @override
  String get adminRecentActivity => 'Ostatnia aktywność';

  @override
  String get adminNoRecentActivity => 'Brak ostatniej aktywności';

  @override
  String adminCommandFailed(String error) {
    return 'Polecenie nie powiodło się: $error';
  }

  @override
  String get adminSendMessage => 'Wyślij wiadomość';

  @override
  String get adminMessageTextHint => 'Tekst wiadomości';

  @override
  String get adminSetVolume => 'Ustaw głośność';

  @override
  String get sessionPrev => 'Poprzednia';

  @override
  String get sessionRewind => 'Przewiń do tyłu';

  @override
  String get sessionForward => 'Przewiń do przodu';

  @override
  String get sessionNext => 'Następny';

  @override
  String get sessionVolumeDown => 'Głośność −';

  @override
  String get sessionVolumeUp => 'Głośność +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Teraz odtwarzane';

  @override
  String get volume => 'Głośność';

  @override
  String get actions => 'Działania';

  @override
  String get videoCodec => 'Kodek wideo';

  @override
  String get audioCodec => 'Kodek audio';

  @override
  String get hwAccel => 'Przyspieszenie sprzętowe';

  @override
  String get completion => 'Ukończenie';

  @override
  String get adminClearDates => 'Wyczyść daty';

  @override
  String get adminActivitySeverityAll => 'Wszystkie poziomy ważności';

  @override
  String get adminActivityDateRange => 'Zakres dat';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nie udało się wczytać dziennika aktywności: $error';
  }

  @override
  String get adminNoActivityEntries => 'Brak wpisów aktywności';

  @override
  String get adminEditDeviceName => 'Edytuj nazwę urządzenia';

  @override
  String get adminCustomName => 'Nazwa niestandardowa';

  @override
  String get adminDeviceNameUpdated =>
      'Nazwa urządzenia została zaktualizowana';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nie udało się zaktualizować urządzenia: $error';
  }

  @override
  String get adminDeleteDevice => 'Usuń urządzenie';

  @override
  String get adminDeviceDeleted => 'Urządzenie usunięte';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nie udało się usunąć urządzenia: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Usunąć urządzenie \"$name\"? Użytkownik będzie musiał ponownie zalogować się na tym urządzeniu.';
  }

  @override
  String get adminDeleteAllDevices => 'Usuń wszystkie urządzenia';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count urządzenia? Objęci użytkownicy będą musieli zalogować się ponownie.',
      many:
          '$count urządzeń? Objęci użytkownicy będą musieli zalogować się ponownie.',
      few:
          '$count urządzenia? Objęci użytkownicy będą musieli zalogować się ponownie.',
      one:
          '$count urządzenie? Objęty użytkownik będzie musiał zalogować się ponownie.',
    );
    return 'Usunąć $_temp0 Nie dotyczy to Twojego bieżącego urządzenia.';
  }

  @override
  String get adminDevicesDeletedAll => 'Usunięto urządzenia';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Usunięto część urządzeń; nie udało się usunąć $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nie udało się wczytać urządzeń';

  @override
  String get adminSearchDevices => 'Wyszukaj urządzenia';

  @override
  String get adminThisDevice => 'To urządzenie';

  @override
  String get adminEditName => 'Edytuj nazwę';

  @override
  String get adminLibrariesLoadFailed => 'Nie udało się wczytać bibliotek';

  @override
  String get adminNoLibraries => 'Nie skonfigurowano żadnych bibliotek';

  @override
  String get adminScanAllLibraries => 'Przeskanuj wszystkie biblioteki';

  @override
  String get adminAddLibrary => 'Dodaj bibliotekę';

  @override
  String adminScanFailed(String error) {
    return 'Nie udało się rozpocząć skanowania: $error';
  }

  @override
  String get adminRenameLibrary => 'Zmień nazwę biblioteki';

  @override
  String get adminNewName => 'Nowa nazwa';

  @override
  String adminLibraryRenamed(String name) {
    return 'Zmieniono nazwę biblioteki na „$name”';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nie udało się zmienić nazwy: $error';
  }

  @override
  String get adminDeleteLibrary => 'Usuń bibliotekę';

  @override
  String adminLibraryDeleted(String name) {
    return 'Usunięto bibliotekę „$name”';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nie udało się usunąć biblioteki: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nie udało się dodać ścieżki: $error';
  }

  @override
  String get adminRemovePath => 'Usuń ścieżkę';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Usunąć „$path” z tej biblioteki?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nie udało się usunąć ścieżki: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nie udało się wczytać biblioteki';

  @override
  String get adminNoMediaPaths => 'Nie skonfigurowano ścieżek do multimediów';

  @override
  String get adminAddPath => 'Dodaj ścieżkę';

  @override
  String get adminBrowseFilesystem => 'Przeglądaj system plików serwera:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferowany język metadanych';

  @override
  String get adminMetadataLanguageHint => 'np. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kod kraju metadanych';

  @override
  String get adminMetadataCountryHint => 'np. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Ścieżki';

  @override
  String get adminLibraryTabOptions => 'Opcje';

  @override
  String get adminLibraryTabDownloaders => 'Narzędzia pobierania';

  @override
  String get adminLibMetadataSavers => 'Zapisywanie metadanych';

  @override
  String get adminLibSubtitleDownloaders => 'Pobieranie napisów';

  @override
  String get adminLibLyricDownloaders => 'Pobieranie tekstów utworów';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Pobieranie metadanych: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Pobieranie obrazów: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ten serwer nie udostępnia żadnych narzędzi pobierania dla tego typu biblioteki.';

  @override
  String get adminLibrarySectionGeneral => 'Ogólne';

  @override
  String get adminLibrarySectionMetadata => 'Metadane';

  @override
  String get adminLibrarySectionEmbedded => 'Informacje osadzone';

  @override
  String get adminLibrarySectionSubtitles => 'Napisy';

  @override
  String get adminLibrarySectionImages => 'Obrazy';

  @override
  String get adminLibrarySectionSeries => 'Seriale';

  @override
  String get adminLibrarySectionMusic => 'Muzyka';

  @override
  String get adminLibrarySectionMovies => 'Filmy';

  @override
  String get adminLibRealtimeMonitor =>
      'Włącz monitorowanie w czasie rzeczywistym';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Wykrywaj zmiany plików i przetwarzaj je automatycznie.';

  @override
  String get adminLibEnablePhotos => 'Wyświetlaj zdjęcia';

  @override
  String get adminLibSaveLocalMetadata =>
      'Zapisuj grafiki w folderach multimediów';

  @override
  String get adminLibRefreshInterval => 'Automatyczne odświeżanie metadanych';

  @override
  String get adminLibRefreshNever => 'Nigdy';

  @override
  String get adminLibDefault => 'Domyślnie';

  @override
  String get adminLibDisplayTitle => 'Wyświetlanie';

  @override
  String get adminLibDisplaySection => 'Wyświetlanie biblioteki';

  @override
  String get adminLibFolderView =>
      'Pokaż widok folderów dla zwykłych folderów multimedialnych';

  @override
  String get adminLibSpecialsInSeasons =>
      'Pokazuj odcinki specjalne w sezonach, w których zostały wyemitowane';

  @override
  String get adminLibGroupMovies => 'Grupuj filmy w kolekcje';

  @override
  String get adminLibGroupShows => 'Grupuj seriale w kolekcje';

  @override
  String get adminLibExternalSuggestions =>
      'Pokazuj zewnętrzne treści w propozycjach';

  @override
  String get adminLibDateAddedSection => 'Zachowanie daty dodania';

  @override
  String get adminLibDateAddedLabel => 'Źródło daty dodania';

  @override
  String get adminLibDateAddedImport => 'Data dodania do biblioteki';

  @override
  String get adminLibDateAddedFile => 'Data utworzenia pliku';

  @override
  String get adminLibMetadataTitle => 'Metadane i obrazy';

  @override
  String get adminLibMetadataLangSection => 'Preferowany język metadanych';

  @override
  String get adminLibChaptersSection => 'Rozdziały';

  @override
  String get adminLibDummyChapterDuration =>
      'Czas trwania zastępczych rozdziałów (sekundy)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Długość rozdziałów generowanych dla materiałów, które ich nie mają. Ustaw 0, aby wyłączyć.';

  @override
  String get adminLibChapterImageResolution =>
      'Rozdzielczość obrazów rozdziałów';

  @override
  String get adminLibNfoTitle => 'Ustawienia NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadane NFO są zgodne z Kodi i podobnymi klientami. Ustawienia dotyczą wszystkich bibliotek zapisujących metadane NFO.';

  @override
  String get adminLibKodiUser =>
      'Użytkownik, dla którego zapisywane są dane oglądania w plikach NFO';

  @override
  String get adminLibSaveImagePaths => 'Zapisuj ścieżki obrazów w plikach NFO';

  @override
  String get adminLibPathSubstitution =>
      'Włącz zamianę ścieżek obrazów w plikach NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopiuj obrazy extrafanart do folderu extrathumbs';

  @override
  String get adminLibNone => 'Brak';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dni';
  }

  @override
  String get adminLibEmbeddedTitles => 'Używaj osadzonych tytułów';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Używaj osadzonych tytułów dla dodatków';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Używaj osadzonych informacji o odcinkach';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Zezwalaj na osadzone napisy';

  @override
  String get adminLibEmbeddedAllowAll => 'Wszystkie';

  @override
  String get adminLibEmbeddedAllowText => 'Tylko tekstowe';

  @override
  String get adminLibEmbeddedAllowImage => 'Tylko graficzne';

  @override
  String get adminLibEmbeddedAllowNone => 'Brak';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Pomiń pobieranie, jeśli są osadzone napisy';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Pomiń pobieranie, jeśli ścieżka audio jest w wybranym języku';

  @override
  String get adminLibRequirePerfectMatch =>
      'Wymagaj idealnego dopasowania napisów';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Zapisuj napisy w folderach multimediów';

  @override
  String get adminLibChapterImageExtraction => 'Wyodrębniaj obrazy rozdziałów';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Wyodrębniaj obrazy rozdziałów podczas skanowania biblioteki';

  @override
  String get adminLibTrickplayExtraction =>
      'Włącz wyodrębnianie obrazów trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Wyodrębniaj obrazy trickplay podczas skanowania biblioteki';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Zapisuj obrazy trickplay w folderach multimediów';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automatycznie scalaj seriale rozproszone w wielu folderach';

  @override
  String get adminLibSeasonZeroName => 'Nazwa wyświetlana sezonu zerowego';

  @override
  String get adminLibLufsScan =>
      'Włącz skanowanie LUFS do normalizacji dźwięku';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferuj niestandardowy tag wykonawcy';

  @override
  String get adminLibAutoAddToCollection =>
      'Automatycznie dodawaj filmy do kolekcji';

  @override
  String get adminLibraryNameRequired => 'Nazwa biblioteki jest wymagana';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nie udało się utworzyć biblioteki: $error';
  }

  @override
  String get adminLibraryName => 'Nazwa biblioteki';

  @override
  String get adminSelectedPaths => 'Wybrane ścieżki:';

  @override
  String get adminCreateLibrary => 'Utwórz bibliotekę';

  @override
  String get paths => 'Ścieżki:';

  @override
  String get adminDisableUser => 'Wyłącz użytkownika';

  @override
  String get adminEnableUser => 'Włącz użytkownika';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Wyłączyć użytkownika $name? Nie będzie mógł się zalogować.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Włączyć użytkownika $name? Będzie mógł ponownie się zalogować.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Wyłączono użytkownika „$name”';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Włączono użytkownika „$name”';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nie udało się zaktualizować zasad użytkownika: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Nie udało się wczytać użytkowników';

  @override
  String get adminSearchUsers => 'Wyszukaj użytkowników';

  @override
  String get adminEditUser => 'Edytuj użytkownika';

  @override
  String get adminAddUser => 'Dodaj użytkownika';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nie udało się utworzyć użytkownika: $error';
  }

  @override
  String get adminCreateUser => 'Utwórz użytkownika';

  @override
  String get adminPasswordOptional => 'Hasło (opcjonalnie)';

  @override
  String get adminUsernameRequired => 'Nazwa użytkownika nie może być pusta';

  @override
  String adminSaveFailed(String error) {
    return 'Nie udało się zapisać: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Hasła nie pasują';

  @override
  String adminFailed(String error) {
    return 'Niepowodzenie: $error';
  }

  @override
  String get adminUserLoadFailed => 'Nie udało się wczytać użytkownika';

  @override
  String get adminDeleteUser => 'Usuń użytkownika';

  @override
  String get admin => 'Administrator';

  @override
  String get adminFullAccessWarning =>
      'Administratorzy mają pełny dostęp do serwera. Nadawaj te uprawnienia ostrożnie.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Ukryty użytkownik';

  @override
  String get adminAllowMediaPlayback => 'Zezwól na odtwarzanie treści';

  @override
  String get adminAllowAudioTranscoding => 'Zezwalaj na transkodowanie dźwięku';

  @override
  String get adminAllowVideoTranscoding => 'Zezwalaj na transkodowanie wideo';

  @override
  String get adminAllowRemuxing => 'Zezwalaj na remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Wymuś zdalne transkodowanie źródła';

  @override
  String get adminAllowContentDownloading => 'Zezwalaj na pobieranie treści';

  @override
  String get adminAllowPublicSharing => 'Zezwalaj na udostępnianie publiczne';

  @override
  String get adminAllowRemoteControl =>
      'Zezwalaj na zdalną kontrolę innych użytkowników';

  @override
  String get adminAllowSharedDeviceControl =>
      'Zezwól na kontrolę współdzielonego urządzenia';

  @override
  String get adminAllowRemoteAccess => 'Zezwól na dostęp zdalny';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Pozostaw puste, aby nie ustawiać limitu';

  @override
  String get adminMaxActiveSessions => 'Maksymalna liczba aktywnych sesji';

  @override
  String get adminAllowLiveTvAccess => 'Zezwól na dostęp do telewizji na żywo';

  @override
  String get adminAllowLiveTvManagement =>
      'Zezwalaj na zarządzanie telewizją na żywo';

  @override
  String get adminAllowCollectionManagement =>
      'Zezwalaj na zarządzanie kolekcjami';

  @override
  String get adminAllowSubtitleManagement => 'Zezwalaj na zarządzanie napisami';

  @override
  String get adminAllowLyricManagement =>
      'Zezwalaj na zarządzanie tekstami utworów';

  @override
  String get adminEnableAllLibraryAccess =>
      'Włącz dostęp do wszystkich bibliotek';

  @override
  String get adminChangePassword => 'Zmień hasło';

  @override
  String get adminNewPassword => 'Nowe hasło';

  @override
  String get adminConfirmPassword => 'Potwierdź hasło';

  @override
  String get adminSetPassword => 'Ustaw hasło';

  @override
  String get adminResetPassword => 'Zresetuj hasło';

  @override
  String get adminPasswordReset => 'Reset hasła';

  @override
  String get adminPasswordUpdated => 'Hasło zaktualizowane';

  @override
  String get adminUserSettings => 'Ustawienia użytkownika';

  @override
  String get adminLibraryAccess => 'Dostęp do biblioteki';

  @override
  String get adminEnableAllDevices => 'Włącz dostęp do wszystkich urządzeń';

  @override
  String get adminEnableAllChannels => 'Włącz dostęp do wszystkich kanałów';

  @override
  String get adminParentalControl => 'Kontrola rodzicielska';

  @override
  String get adminMaxParentalRating =>
      'Maksymalna dozwolona klasyfikacja wiekowa';

  @override
  String get adminMaxParentalRatingHint =>
      'Treści z wyższą klasyfikacją wiekową będą ukryte przed tym użytkownikiem.';

  @override
  String get adminParentalRatingNone => 'Brak';

  @override
  String get adminBlockUnratedItems =>
      'Blokuj treści bez klasyfikacji wiekowej lub z nierozpoznaną klasyfikacją';

  @override
  String get adminUnratedBook => 'Książki';

  @override
  String get adminUnratedChannelContent => 'Kanały';

  @override
  String get adminUnratedLiveTvChannel => 'Telewizja na żywo';

  @override
  String get adminUnratedMovie => 'Filmy';

  @override
  String get adminUnratedMusic => 'Muzyka';

  @override
  String get adminUnratedTrailer => 'Zwiastuny';

  @override
  String get adminUnratedSeries => 'Seriale';

  @override
  String get adminAccessSchedules => 'Harmonogramy dostępu';

  @override
  String get adminAccessSchedulesHint =>
      'Zezwalaj na dostęp tylko w godzinach określonych poniżej. Jeśli nie ustawiono harmonogramu, dostęp jest możliwy przez cały dzień.';

  @override
  String get adminAddSchedule => 'Dodaj harmonogram';

  @override
  String get adminScheduleDay => 'Dzień';

  @override
  String get adminScheduleStart => 'Początek';

  @override
  String get adminScheduleEnd => 'Koniec';

  @override
  String get adminDayEveryday => 'Codziennie';

  @override
  String get adminDayWeekday => 'Dni powszednie';

  @override
  String get adminDayWeekend => 'Weekend';

  @override
  String get adminDaySunday => 'Niedziela';

  @override
  String get adminDayMonday => 'Poniedziałek';

  @override
  String get adminDayTuesday => 'Wtorek';

  @override
  String get adminDayWednesday => 'Środa';

  @override
  String get adminDayThursday => 'Czwartek';

  @override
  String get adminDayFriday => 'Piątek';

  @override
  String get adminDaySaturday => 'Sobota';

  @override
  String get adminAllowedTags => 'Dozwolone tagi';

  @override
  String get adminAllowedTagsHint =>
      'Wyświetlane są tylko treści z tymi tagami. Pozostaw pole puste, aby zezwolić na wszystkie.';

  @override
  String get adminBlockedTags => 'Zablokowane tagi';

  @override
  String get adminBlockedTagsHint =>
      'Treści z tymi tagami będą ukryte przed tym użytkownikiem.';

  @override
  String get adminAddTag => 'Dodaj tag';

  @override
  String get adminAuthProvider => 'Dostawca uwierzytelniania';

  @override
  String get adminPasswordResetProvider => 'Dostawca resetowania hasła';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksymalna liczba nieudanych prób logowania przed zablokowaniem';

  @override
  String get adminLoginAttemptsHint =>
      'Ustaw 0, aby użyć wartości domyślnej, lub -1, aby wyłączyć blokadę.';

  @override
  String get adminSyncPlayAccess => 'Dostęp do SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Zezwalaj na tworzenie grup i dołączanie do nich';

  @override
  String get adminSyncPlayJoin => 'Zezwalaj na dołączanie do grup';

  @override
  String get adminSyncPlayNone => 'Brak dostępu';

  @override
  String get adminContentDeletionFolders => 'Zezwalaj na usuwanie treści z';

  @override
  String get adminResetPasswordWarning =>
      'Hasło zostanie usunięte. Użytkownik będzie mógł zalogować się bez hasła.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serwer zwrócił HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Czy na pewno chcesz usunąć użytkownika $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Usunięto użytkownika „$name”';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nie udało się usunąć użytkownika: $error';
  }

  @override
  String get adminCreateApiKey => 'Utwórz klucz API';

  @override
  String get adminAppName => 'Nazwa aplikacji';

  @override
  String get adminApiKeyCreated => 'Utworzono klucz API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Klucz został pomyślnie utworzony. Serwer nie zwrócił tokena. Sprawdź klucze API serwera.';

  @override
  String get adminKeyCopied => 'Klucz skopiowany do schowka';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nie udało się utworzyć klucza: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Brak tokena klucza w odpowiedzi serwera';

  @override
  String get adminRevokeApiKey => 'Unieważnij klucz API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Unieważnić klucz dla $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Klucz API unieważniony';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nie udało się unieważnić klucza: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Nie udało się wczytać kluczy API';

  @override
  String get adminApiKeysTitle => 'Klucze API';

  @override
  String get adminCreateKey => 'Utwórz klucz';

  @override
  String get adminNoApiKeys => 'Nie znaleziono kluczy API';

  @override
  String get adminUnknownApp => 'Nieznana aplikacja';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nUtworzono: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Utwórz kopię zapasową';

  @override
  String get adminBackupDatabase => 'Baza danych';

  @override
  String get adminBackupDatabaseAlways => 'Zawsze uwzględniana';

  @override
  String get adminBackupMetadata => 'Metadane';

  @override
  String get adminBackupSubtitles => 'Napisy';

  @override
  String get adminBackupTrickplay => 'Obrazy trickplay';

  @override
  String get adminCreatingBackup => 'Tworzenie kopii zapasowej...';

  @override
  String get adminBackupCreated => 'Kopia zapasowa została utworzona pomyślnie';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nie udało się utworzyć kopii zapasowej: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'W odpowiedzi serwera brakuje ścieżki kopii zapasowej';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nie udało się wczytać manifestu: $error';
  }

  @override
  String get adminConfirmRestore => 'Potwierdź przywrócenie';

  @override
  String get adminRestoringBackup => 'Przywracanie kopii zapasowej...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nie udało się przywrócić kopii zapasowej: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nie udało się wczytać kopii zapasowych';

  @override
  String get adminCreateBackup => 'Utwórz kopię zapasową';

  @override
  String get adminNoBackups => 'Nie znaleziono kopii zapasowych';

  @override
  String get adminViewDetails => 'Zobacz szczegóły';

  @override
  String get restore => 'Przywróć';

  @override
  String get adminLogsLoadFailed => 'Nie udało się wczytać logów serwera';

  @override
  String get adminNoLogFiles => 'Nie znaleziono plików dziennika';

  @override
  String get adminLogCopied => 'Log skopiowany do schowka';

  @override
  String get adminSaveLogFile => 'Zapisz plik dziennika';

  @override
  String adminSavedTo(String path) {
    return 'Zapisano w $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nie udało się zapisać pliku: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nie udało się wczytać $fileName';
  }

  @override
  String get adminSearchInLog => 'Szukaj w logu';

  @override
  String get adminNoMatchingLines => 'Brak pasujących wierszy';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nie udało się wczytać zadań: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nie znaleziono zaplanowanych zadań';

  @override
  String get adminNoTasksMatchFilter =>
      'Żadne zadania nie pasują do bieżącego filtra';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nie udało się uruchomić zadania: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nie udało się zatrzymać zadania: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nie udało się wczytać zadania: $error';
  }

  @override
  String get adminRunNow => 'Uruchom teraz';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nie udało się usunąć wyzwalacza: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nie udało się dodać wyzwalacza: $error';
  }

  @override
  String get adminLastExecution => 'Ostatnie uruchomienie';

  @override
  String get adminTriggers => 'Wyzwalacze';

  @override
  String get adminAddTrigger => 'Dodaj wyzwalacz';

  @override
  String get adminNoTriggers => 'Nie skonfigurowano żadnych wyzwalaczy';

  @override
  String get adminTriggerType => 'Typ wyzwalacza';

  @override
  String get adminNoLimit => 'Bez limitu';

  @override
  String adminHours(String hours) {
    return '$hours godz.';
  }

  @override
  String get adminDayOfWeek => 'Dzień tygodnia';

  @override
  String get adminSearchPlugins => 'Wyszukaj wtyczki...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nie udało się przełączyć wtyczki: $error';
  }

  @override
  String get adminUninstallPlugin => 'Odinstaluj wtyczkę';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Czy na pewno chcesz odinstalować „$name”?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nie udało się odinstalować wtyczki: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nie udało się zainstalować pakietu: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nie udało się zainstalować aktualizacji: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nie udało się wczytać wtyczek: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Żadna wtyczka nie pasuje do Twojego wyszukiwania';

  @override
  String get adminNoPluginsInstalled => 'Brak zainstalowanych wtyczek';

  @override
  String adminInstallUpdate(String version) {
    return 'Zainstaluj aktualizację (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nie udało się wczytać katalogu: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Żaden pakiet nie pasuje do Twojego wyszukiwania';

  @override
  String get adminNoPackagesAvailable => 'Brak dostępnych pakietów';

  @override
  String get adminExperimentalIntegration => 'Integracja eksperymentalna';

  @override
  String get adminExperimentalWarning =>
      'Integracja ustawień wtyczek jest wciąż w fazie eksperymentalnej. Niektóre strony ustawień mogą nie wyświetlać się poprawnie.';

  @override
  String get continueAction => 'Kontynuuj';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Wtyczka „$name” zostanie usunięta po ponownym uruchomieniu serwera';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nie udało się odinstalować: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Aktualizowanie „$name” do wersji $version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nie udało się wczytać wtyczki: $error';
  }

  @override
  String get adminPluginNotFound => 'Nie znaleziono wtyczki';

  @override
  String adminPluginVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String get adminEnablePlugin => 'Włącz wtyczkę';

  @override
  String get adminPluginSettingsPage => 'Strona ustawień wtyczki';

  @override
  String get adminRevisionHistory => 'Historia wersji';

  @override
  String get adminNoChangelog => 'Brak listy zmian.';

  @override
  String get adminRemoveRepository => 'Usuń repozytorium';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Czy na pewno chcesz usunąć „$name”?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nie udało się zapisać repozytoriów: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nie udało się wczytać repozytoriów: $error';
  }

  @override
  String get adminRepositoryNameHint => 'np. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Adres URL repozytorium';

  @override
  String get adminAddEntry => 'Dodaj wpis';

  @override
  String get adminInvalidUrl => 'Nieprawidłowy adres URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nie udało się wczytać ustawień wtyczki: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nie udało się otworzyć $uri';
  }

  @override
  String get adminOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String get adminOpenExternally => 'Otwórz poza aplikacją';

  @override
  String get adminGeneralSettings => 'Ustawienia ogólne';

  @override
  String get adminServerName => 'Nazwa serwera';

  @override
  String get adminPreferredMetadataCountry => 'Preferowany kraj dla metadanych';

  @override
  String get adminCachePath => 'Ścieżka pamięci podręcznej';

  @override
  String get adminMetadataPath => 'Ścieżka metadanych';

  @override
  String get adminLibraryScanConcurrency =>
      'Współbieżność skanowania biblioteki';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limit równoległego kodowania obrazów';

  @override
  String get adminSlowResponseThreshold => 'Próg wolnej odpowiedzi (ms)';

  @override
  String get adminBrandingLoadFailed => 'Nie udało się wczytać ustawień marki';

  @override
  String get adminLoginDisclaimer => 'Zastrzeżenie dotyczące logowania';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML wyświetlany pod formularzem logowania';

  @override
  String get adminCustomCss => 'Niestandardowy CSS';

  @override
  String get adminCustomCssHint =>
      'Niestandardowy CSS zastosowany w interfejsie internetowym';

  @override
  String get adminEnableSplashScreen => 'Włącz ekran powitalny';

  @override
  String get adminStreamingLoadFailed =>
      'Nie udało się wczytać ustawień streamingu';

  @override
  String get adminStreamingDescription =>
      'Ustaw globalne limity bitrate streamingu dla połączeń zdalnych.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Limit bitrate klienta zdalnego (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Pozostaw puste lub wpisz 0, aby nie ustawiać limitu';

  @override
  String get adminPlaybackLoadFailed =>
      'Nie udało się wczytać ustawień odtwarzania';

  @override
  String get adminHardwareAcceleration => 'Akceleracja sprzętowa';

  @override
  String get adminVaapiDevice => 'Urządzenie VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Włącz kodowanie sprzętowe';

  @override
  String get adminEnableHardwareDecoding => 'Włącz dekodowanie sprzętowe dla:';

  @override
  String get adminEncodingThreads => 'Wątki kodowania';

  @override
  String get adminAutomatic => '0 = automatycznie';

  @override
  String get adminTranscodingTempPath => 'Ścieżka tymczasowa transkodowania';

  @override
  String get adminEnableFallbackFont => 'Włącz czcionkę zastępczą';

  @override
  String get adminFallbackFontPath => 'Ścieżka czcionki zastępczej';

  @override
  String get adminAllowSegmentDeletion => 'Zezwalaj na usuwanie segmentów';

  @override
  String get adminSegmentKeepSeconds =>
      'Czas przechowywania segmentów (sekundy)';

  @override
  String get adminThrottleBuffering => 'Ogranicz buforowanie';

  @override
  String get adminTrickplayLoadFailed =>
      'Nie udało się wczytać ustawień Trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Włącz akcelerację sprzętową';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Wyodrębniaj tylko klatki kluczowe';

  @override
  String get adminKeyFrameSubtitle => 'Szybciej, ale z mniejszą dokładnością';

  @override
  String get adminScanBehavior => 'Sposób skanowania';

  @override
  String get adminProcessPriority => 'Priorytet procesu';

  @override
  String get adminImageSettings => 'Ustawienia obrazu';

  @override
  String get adminIntervalMs => 'Interwał (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Jak często przechwytywać klatki';

  @override
  String get adminWidthResolutions => 'Rozdzielczości według szerokości';

  @override
  String get adminTileWidth => 'Szerokość kafelka';

  @override
  String get adminTileHeight => 'Wysokość kafelka';

  @override
  String get adminQualitySubtitle =>
      'Niższe wartości = lepsza jakość, większe pliki';

  @override
  String get adminProcessThreads => 'Wątki procesu';

  @override
  String get adminResumeLoadFailed =>
      'Nie udało się wczytać ustawień wznawiania';

  @override
  String get adminResumeDescription =>
      'Określ, kiedy materiał ma być oznaczany jako częściowo lub w pełni odtworzony.';

  @override
  String get adminMinResumePercentage => 'Minimalny próg wznowienia';

  @override
  String get adminMinResumeSubtitle =>
      'Postęp zostanie zapisany po odtworzeniu materiału powyżej tego progu';

  @override
  String get adminMaxResumePercentage => 'Próg pełnego odtworzenia';

  @override
  String get adminMaxResumeSubtitle =>
      'Po przekroczeniu tego progu materiał jest uznawany za w pełni odtworzony';

  @override
  String get adminMinResumeDuration =>
      'Minimalny czas trwania materiału do wznowienia (sekundy)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Materiały krótsze niż ten czas nie będą wznawiane';

  @override
  String get adminMinAudiobookResume => 'Minimalny próg wznowienia audiobooka';

  @override
  String get adminMaxAudiobookResume => 'Próg pełnego odsłuchania audiobooka';

  @override
  String get adminNetworkingLoadFailed =>
      'Nie udało się wczytać ustawień sieciowych';

  @override
  String get adminNetworkingWarning =>
      'Zmiany w ustawieniach sieciowych mogą wymagać ponownego uruchomienia serwera.';

  @override
  String get adminEnableRemoteAccess => 'Włącz dostęp zdalny';

  @override
  String get ports => 'Porty';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Publiczny port HTTPS';

  @override
  String get adminBaseUrl => 'Bazowy adres URL';

  @override
  String get adminBaseUrlHint => 'np. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Włącz HTTPS';

  @override
  String get adminLocalNetwork => 'Sieć lokalna';

  @override
  String get adminLocalNetworkAddresses => 'Adresy sieci lokalnej';

  @override
  String get adminKnownProxies => 'Znane serwery proxy';

  @override
  String get adminRemoteIpFilter => 'Zdalny filtr IP';

  @override
  String get adminRemoteIpFilterEntries => 'Zdalny filtr IP';

  @override
  String get adminCertificatePath => 'Ścieżka certyfikatu';

  @override
  String get whitelist => 'Lista dozwolonych';

  @override
  String get blacklist => 'Lista blokowanych';

  @override
  String get notSet => 'Nie ustawiono';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nie udało się wczytać metadanych: $error';
  }

  @override
  String get adminRefreshMetadata => 'Odśwież metadane';

  @override
  String get recursive => 'Rekurencyjnie';

  @override
  String get adminReplaceAllMetadata => 'Zastąp wszystkie metadane';

  @override
  String get adminMetadataRefreshRequested => 'Zlecono odświeżenie metadanych';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nie udało się odświeżyć metadanych: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nie znaleziono zdalnych dopasowań';

  @override
  String get adminRemoteResults => 'Wyniki zdalne';

  @override
  String get adminRemoteMetadataApplied => 'Zastosowano zdalne metadane';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Wyszukiwanie zdalne nie powiodło się: $error';
  }

  @override
  String get adminUpdateContentType => 'Zaktualizuj typ treści';

  @override
  String get adminContentType => 'Typ treści';

  @override
  String get adminContentTypeUpdated => 'Zaktualizowano typ treści';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nie udało się zaktualizować typu treści: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nie udało się wczytać edytora metadanych';

  @override
  String get adminNoPeopleEntries => 'Brak osób';

  @override
  String get adminNoExternalIds =>
      'Brak dostępnych identyfikatorów zewnętrznych';

  @override
  String adminImageUpdated(String imageType) {
    return 'Zaktualizowano obraz $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nie udało się pobrać obrazu: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nieobsługiwany format obrazu';

  @override
  String get adminImageReadFailed => 'Nie udało się odczytać wybranego obrazu';

  @override
  String adminImageUploaded(String imageType) {
    return 'Przesłano obraz $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nie udało się przesłać obrazu: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Usuń obraz $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Usunięto obraz $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nie udało się usunąć obrazu: $error';
  }

  @override
  String get adminAllProviders => 'Wszyscy dostawcy';

  @override
  String get adminNoRemoteImages => 'Nie znaleziono zdalnych obrazów';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Wykrywanie tunerów nie powiodło się: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Plik lub URL';

  @override
  String get adminTunerIpAddress => 'Adres IP tunera';

  @override
  String get adminTunerFriendlyName => 'Nazwa wyświetlana';

  @override
  String get adminTunerUserAgent => 'User-Agent';

  @override
  String get adminTunerCount => 'Limit jednoczesnych połączeń';

  @override
  String get adminTunerCountHelp =>
      'Maksymalna liczba strumieni obsługiwanych jednocześnie przez tuner. Ustaw 0, aby znieść limit.';

  @override
  String get adminTunerFallbackBitrate => 'Zapasowy limit bitrate streamingu';

  @override
  String get adminTunerImportFavoritesOnly => 'Importuj tylko ulubione kanały';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Zezwalaj na transkodowanie sprzętowe';

  @override
  String get adminTunerAllowFmp4 =>
      'Zezwalaj na używanie kontenera fMP4 podczas transkodowania';

  @override
  String get adminTunerAllowStreamSharing =>
      'Zezwalaj na współdzielenie strumieni';

  @override
  String get adminTunerEnableStreamLooping => 'Włącz zapętlanie strumienia';

  @override
  String get adminTunerIgnoreDts => 'Ignoruj DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Odczytuj wejście z natywną liczbą klatek na sekundę';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Plik lub URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefiks filmów';

  @override
  String get adminXmltvMovieCategories => 'Kategorie filmów';

  @override
  String get adminXmltvCategoriesHelp =>
      'Oddziel wiele kategorii pionową kreską.';

  @override
  String get adminXmltvKidsCategories => 'Kategorie dla dzieci';

  @override
  String get adminXmltvNewsCategories => 'Kategorie wiadomości';

  @override
  String get adminXmltvSportsCategories => 'Kategorie sportowe';

  @override
  String get adminSdUsername => 'Nazwa użytkownika';

  @override
  String get adminSdPassword => 'Hasło';

  @override
  String get adminSdCountry => 'Kraj';

  @override
  String get adminSdCountrySelect => 'Wybierz kraj';

  @override
  String get adminSdPostalCode => 'Kod pocztowy';

  @override
  String get adminEnableAllTuners => 'Włącz wszystkie tunery';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nie udało się usunąć tunera: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nie udało się usunąć dostawcy: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Ścieżka nagrywania seriali';

  @override
  String get adminMovieRecordingPath => 'Ścieżka nagrań filmów';

  @override
  String get adminGuideDaysAuto => 'Automatycznie';

  @override
  String get adminRecordingPostProcessor =>
      'Ścieżka aplikacji do przetwarzania końcowego';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumenty aplikacji przetwarzania końcowego';

  @override
  String get adminSaveRecordingNfo => 'Zapisuj metadane NFO nagrań';

  @override
  String get adminSaveRecordingImages => 'Zapisuj obrazy nagrań';

  @override
  String get adminLiveTvSectionPaths => 'Ścieżki nagrań';

  @override
  String get adminLiveTvSectionPostProcessing => 'Przetwarzanie końcowe';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nie udało się zapisać ustawień: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nie udało się wczytać panelu administracyjnego telewizji na żywo';

  @override
  String get adminTunerDevices => 'Urządzenia tunerów';

  @override
  String get adminNoTunerHosts => 'Nie skonfigurowano żadnych tunerów';

  @override
  String get adminGuideProviders => 'Dostawcy programu TV';

  @override
  String get adminGuideRefreshStarted =>
      'Rozpoczęto odświeżanie danych programu';

  @override
  String get adminGuideRefreshUnavailable =>
      'Zadanie odświeżania programu jest niedostępne na tym serwerze.';

  @override
  String get adminNoListingProviders =>
      'Nie skonfigurowano żadnych dostawców list';

  @override
  String get adminSettingsSaved => 'Ustawienia zostały zapisane';

  @override
  String get adminBackupsNotAvailable =>
      'Kopie zapasowe nie są dostępne w tej wersji serwera.';

  @override
  String get adminRestoreWarning1 =>
      'Przywrócenie zastąpi WSZYSTKIE bieżące dane serwera danymi z kopii zapasowej.';

  @override
  String get adminRestoreWarning2 =>
      'Bieżące ustawienia serwera, użytkownicy i dane biblioteki zostaną nadpisane.';

  @override
  String get adminRestoreWarning3 =>
      'Serwer uruchomi się ponownie po przywróceniu.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Przywrócić kopię zapasową $name teraz?';
  }

  @override
  String get adminBackupsTitle => 'Kopie zapasowe';

  @override
  String get adminUnknownDate => 'Nieznana data';

  @override
  String get adminUnnamedBackup => 'Nienazwana kopia zapasowa';

  @override
  String get adminApply => 'Zastosuj';

  @override
  String get adminLogsTitle => 'Dzienniki serwera';

  @override
  String get adminLogsNewestFirst => 'Najpierw najnowsze';

  @override
  String get adminLogsOldestFirst => 'Najpierw najstarsze';

  @override
  String get adminLogsJustNow => 'Przed chwilą';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes min temu';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours godz. temu';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days dni temu';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nie udało się wczytać $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dopasowania',
      many: '$count dopasowań',
      few: '$count dopasowania',
      one: '$count dopasowanie',
    );
    return '$_temp0';
  }

  @override
  String get adminLogViewerNoMatches => 'Brak pasujących wierszy';

  @override
  String get adminMetadataEditorTitle => 'Edytor metadanych';

  @override
  String get adminMetadataIdentify => 'Zidentyfikuj';

  @override
  String get adminMetadataType => 'Typ';

  @override
  String get adminMetadataDetails => 'Szczegóły';

  @override
  String get adminMetadataExternalIds => 'Identyfikatory zewnętrzne';

  @override
  String get adminMetadataImages => 'Obrazy';

  @override
  String get adminMetadataFieldTitle => 'Tytuł';

  @override
  String get adminMetadataFieldSortTitle => 'Tytuł sortowania';

  @override
  String get adminMetadataFieldOriginalTitle => 'Tytuł oryginalny';

  @override
  String get adminMetadataFieldPremiereDate => 'Data premiery (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data zakończenia (RRRR-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Rok produkcji';

  @override
  String get adminMetadataFieldOfficialRating => 'Klasyfikacja wiekowa';

  @override
  String get adminMetadataFieldCommunityRating => 'Ocena społeczności';

  @override
  String get adminMetadataFieldCriticRating => 'Ocena krytyków';

  @override
  String get adminMetadataFieldCustomRating => 'Niestandardowa klasyfikacja';

  @override
  String get adminMetadataFieldTagline => 'Hasło';

  @override
  String get adminMetadataFieldOverview => 'Opis';

  @override
  String get adminMetadataFieldDisplayOrder => 'Kolejność wyświetlania';

  @override
  String get adminMetadataDisplayOrderAired => 'Emisja';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Oryginalna data emisji';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolutna';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Cyfrowa';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Wątek fabularny';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produkcja';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatywna';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionalna';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatywna DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Data modyfikacji';

  @override
  String get adminMetadataDisplayOrderSortName => 'Nazwa sortowania';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Data premiery';

  @override
  String get adminMetadataSettings => 'Ustawienia metadanych';

  @override
  String get adminMetadataDownloadLanguage => 'Preferowany język pobierania';

  @override
  String get adminMetadataCountryRegion => 'Kraj/region';

  @override
  String get adminMetadataInheritHelp =>
      'Pozostaw wartość „Domyślne”, aby odziedziczyć ustawienie z pozycji nadrzędnej lub domyślnych ustawień serwera.';

  @override
  String get adminMetadataField3DFormat => 'Format 3D';

  @override
  String get adminMetadataPersonKindActor => 'Aktor';

  @override
  String get adminMetadataPersonKindDirector => 'Reżyser';

  @override
  String get adminMetadataPersonKindComposer => 'Kompozytor';

  @override
  String get adminMetadataPersonKindWriter => 'Scenarzysta';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gościnnie';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dyrygent';

  @override
  String get adminMetadataPersonKindLyricist => 'Autor tekstów';

  @override
  String get adminMetadataPersonKindArranger => 'Aranżer';

  @override
  String get adminMetadataPersonKindEngineer => 'Inżynier dźwięku';

  @override
  String get adminMetadataPersonKindMixer => 'Realizator miksu';

  @override
  String get adminMetadataPersonKindRemixer => 'Remikser';

  @override
  String get adminMetadataPersonKindCreator => 'Twórca';

  @override
  String get adminMetadataPersonKindArtist => 'Artysta';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Wykonawca albumu';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Rysownik';

  @override
  String get adminMetadataPersonKindInker => 'Tuszownik';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorysta';

  @override
  String get adminMetadataPersonKindLetterer => 'Liternik';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Autor okładki';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktor';

  @override
  String get adminMetadataPersonKindTranslator => 'Tłumacz';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrator';

  @override
  String get adminMetadataAirDays => 'Dni emisji';

  @override
  String get adminMetadataLockItem =>
      'Zablokuj tę pozycję, aby zapobiec przyszłym zmianom metadanych';

  @override
  String get adminMetadataEnabledFields => 'Włączone pola';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Odznacz pole, aby je zablokować i zapobiec zmianom jego danych.';

  @override
  String get adminMetadataLockFieldName => 'Nazwa';

  @override
  String get adminMetadataLockFieldOverview => 'Opis';

  @override
  String get adminMetadataLockFieldGenres => 'Gatunki';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Klasyfikacja wiekowa';

  @override
  String get adminMetadataLockFieldCast => 'Osoby';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Miejsca produkcji';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Miejsce urodzenia';

  @override
  String get adminMetadataLockFieldRuntime => 'Czas trwania';

  @override
  String get adminMetadataLockFieldStudios => 'Wytwórnie';

  @override
  String get adminMetadataLockFieldTags => 'Tagi';

  @override
  String get adminMetadataGenres => 'Gatunki';

  @override
  String get adminMetadataTags => 'Tagi';

  @override
  String get adminMetadataStudios => 'Wytwórnie';

  @override
  String get adminMetadataPeople => 'Osoby';

  @override
  String get adminMetadataAddGenre => 'Dodaj gatunek';

  @override
  String get adminMetadataAddTag => 'Dodaj tag';

  @override
  String get adminMetadataAddStudio => 'Dodaj wytwórnię';

  @override
  String get adminMetadataAddPerson => 'Dodaj osobę';

  @override
  String get adminMetadataEditPerson => 'Edytuj osobę';

  @override
  String get adminMetadataRole => 'Rola';

  @override
  String get adminMetadataImagePrimary => 'Podstawowy';

  @override
  String get adminMetadataImageBackdrop => 'Tło';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Baner';

  @override
  String get adminMetadataImageThumb => 'Miniatura';

  @override
  String get adminMetadataProvider => 'Dostawca';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Zaktualizowano obraz $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Przesłano obraz $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Usunięto obraz $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nie udało się pobrać obrazu: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nie udało się odczytać wybranego obrazu';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nie udało się przesłać obrazu: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Usuń obraz $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Usuwa bieżącą grafikę z tej pozycji.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nie udało się usunąć obrazu: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Wybierz obraz $imageType';
  }

  @override
  String get adminMetadataUpload => 'Prześlij';

  @override
  String get adminMetadataUpdate => 'Aktualizuj';

  @override
  String get adminMetadataRemoteImage => 'Zdalny obraz';

  @override
  String get adminPluginsInstalled => 'Zainstalowane';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktywne';

  @override
  String get adminPluginsRestart => 'Uruchom ponownie';

  @override
  String get adminPluginsRestartRequired => 'Wymagane ponowne uruchomienie';

  @override
  String get adminPluginsNoSearchResults =>
      'Żadna wtyczka nie pasuje do Twojego wyszukiwania';

  @override
  String get adminPluginsNoneInstalled => 'Brak zainstalowanych wtyczek';

  @override
  String get adminPluginsNoneActive => 'Brak aktywnych wtyczek';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Żadna wtyczka nie wymaga ponownego uruchomienia serwera';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Dostępna aktualizacja: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Dostępna aktualizacja';

  @override
  String get adminPluginsPendingRemoval =>
      'Oczekuje na usunięcie po ponownym uruchomieniu';

  @override
  String get adminPluginsChangesPending =>
      'Zmiany oczekujące na ponowne uruchomienie';

  @override
  String get adminPluginsEnable => 'Włącz';

  @override
  String get adminPluginsDisable => 'Wyłącz';

  @override
  String get adminPluginsInstallUpdate => 'Zainstaluj aktualizację';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Zainstaluj aktualizację (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Żaden pakiet nie pasuje do Twojego wyszukiwania';

  @override
  String get adminPluginsCatalogEmpty => 'Brak dostępnych pakietów';

  @override
  String adminPluginsInstalling(String name) {
    return 'Instalowanie „$name”…';
  }

  @override
  String get adminPluginDetailExperimental => 'Integracja eksperymentalna';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integracja ustawień wtyczek jest nadal eksperymentalna. Niektóre pola lub układy mogą jeszcze nie wyświetlać się poprawnie.';

  @override
  String get adminPluginDetailToggle404 =>
      'Nie udało się przełączyć wtyczki. Serwer nie znalazł tej wersji wtyczki. Odśwież listę wtyczek i spróbuj ponownie.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Nie udało się przełączyć wtyczki. Aby uzyskać szczegółowe informacje, sprawdź logi serwera.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Ustawienia: $name';
  }

  @override
  String get adminPluginDetailDetails => 'Szczegóły';

  @override
  String get adminPluginDetailDeveloper => 'Deweloper';

  @override
  String get adminPluginDetailRepository => 'Repozytorium';

  @override
  String get adminPluginDetailBundled => 'Wbudowana';

  @override
  String get adminPluginDetailEnablePlugin => 'Włącz wtyczkę';

  @override
  String get adminPluginDetailRestartRequired =>
      'Aby zmiany zaczęły obowiązywać, wymagane jest ponowne uruchomienie serwera.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ta wtyczka zostanie usunięta po ponownym uruchomieniu serwera.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ta wtyczka uległa awarii i może nie działać poprawnie.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ta wtyczka nie jest obsługiwana przez obecną wersję serwera.';

  @override
  String get adminPluginDetailSuperseded =>
      'Wtyczka ta została zastąpiona nowszą wersją.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nie udało się wczytać repozytoriów: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Usuń repozytorium';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Czy na pewno chcesz usunąć „$name”?';
  }

  @override
  String get adminReposRemove => 'Usuń';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nie udało się zapisać repozytoriów: $error';
  }

  @override
  String get adminReposEmpty => 'Nie skonfigurowano żadnych repozytoriów';

  @override
  String get adminReposEmptySubtitle =>
      'Dodaj repozytorium, aby przeglądać dostępne wtyczki';

  @override
  String get adminReposUnnamed => '(bez nazwy)';

  @override
  String get adminReposEditTitle => 'Edytuj repozytorium';

  @override
  String get adminReposAddTitle => 'Dodaj repozytorium';

  @override
  String get adminReposUrl => 'Adres URL repozytorium';

  @override
  String get adminReposNameHint => 'np. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nieprawidłowy adres URL';

  @override
  String get adminGeneralSettingsTitle => 'Ustawienia ogólne';

  @override
  String get adminGeneralMetadataLanguage => 'Preferowany język metadanych';

  @override
  String get adminGeneralMetadataLanguageHint => 'np. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferowany kraj dla metadanych';

  @override
  String get adminGeneralMetadataCountryHint => 'np. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Współbieżność skanowania biblioteki';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limit równoległego kodowania obrazów';

  @override
  String get adminUnknownError => 'Nieznany błąd';

  @override
  String get adminBrowse => 'Przeglądaj';

  @override
  String get adminCloseBrowser => 'Zamknij przeglądarkę';

  @override
  String get adminNetworkingTitle => 'Sieć';

  @override
  String get adminNetworkingRestartWarning =>
      'Zmiany w ustawieniach sieciowych mogą wymagać ponownego uruchomienia serwera.';

  @override
  String get adminNetworkingEnableHttps => 'Włącz HTTPS';

  @override
  String get adminNetworkingAddressHint => 'np. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Znane serwery proxy';

  @override
  String get adminNetworkingProxyHint => 'np. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista dozwolonych';

  @override
  String get adminNetworkingBlacklist => 'Lista blokowanych';

  @override
  String get adminNetworkingAddEntry => 'Dodaj wpis';

  @override
  String get adminBrandingTitle => 'Marka';

  @override
  String get adminBrandingLoginDisclaimer => 'Zastrzeżenie dotyczące logowania';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML wyświetlany pod formularzem logowania';

  @override
  String get adminBrandingCustomCss => 'Niestandardowy CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Niestandardowy CSS zastosowany w interfejsie internetowym';

  @override
  String get adminBrandingEnableSplash => 'Włącz ekran powitalny';

  @override
  String get adminBrandingSplashUpload => 'Prześlij obraz';

  @override
  String get adminBrandingSplashUploaded => 'Zaktualizowano ekran powitalny';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nie udało się przesłać ekranu powitalnego';

  @override
  String get adminBrandingSplashDeleted => 'Usunięto ekran powitalny';

  @override
  String get adminBrandingNoSplash => 'Brak własnego ekranu powitalnego';

  @override
  String get adminPlaybackHwAccel => 'Akceleracja sprzętowa';

  @override
  String get adminPlaybackHwAccelLabel => 'Akceleracja sprzętowa';

  @override
  String get adminPlaybackEnableHwEncoding => 'Włącz kodowanie sprzętowe';

  @override
  String get adminPlaybackQsvDevice => 'Urządzenie QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Włącz ulepszony dekoder NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferuj natywny systemowy dekoder sprzętowy';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dekodowanie 10-bitowego HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dekodowanie 10-bitowego VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Dekodowanie HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Dekodowanie HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Kodowanie sprzętowe';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Zezwalaj na kodowanie HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Zezwalaj na kodowanie AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Włącz niskoenergetyczny koder Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Włącz niskoenergetyczny koder Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Mapowanie tonów';

  @override
  String get adminPlaybackEnableTonemapping => 'Włącz mapowanie tonów';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Włącz mapowanie tonów VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Włącz mapowanie tonów VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algorytm mapowania tonów';

  @override
  String get adminPlaybackTonemappingMode => 'Tryb mapowania tonów';

  @override
  String get adminPlaybackTonemappingRange => 'Zakres mapowania tonów';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturacja mapowania tonów';

  @override
  String get adminPlaybackTonemappingPeak => 'Szczyt mapowania tonów';

  @override
  String get adminPlaybackTonemappingParam => 'Parametr mapowania tonów';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Jasność mapowania tonów VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast mapowania tonów VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Preset kodera';

  @override
  String get adminPlaybackH264Crf => 'CRF kodowania H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF kodowania H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metoda usuwania przeplotu';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Podwajaj liczbę klatek na sekundę podczas usuwania przeplotu';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Włącz kodowanie audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Wzmocnienie miksowania do stereo';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algorytm miksowania do stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maksymalny rozmiar kolejki muksowania';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodowanie';

  @override
  String get adminPlaybackEncodingThreads => 'Wątki kodowania';

  @override
  String get adminPlaybackFallbackFont => 'Włącz czcionkę zastępczą';

  @override
  String get adminPlaybackFallbackFontPath => 'Ścieżka czcionki zastępczej';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Wideo';

  @override
  String get adminResumeAudiobooks => 'Audiobooki';

  @override
  String get adminStreamingBitrateLimit =>
      'Limit bitrate klienta zdalnego (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Pozostaw puste lub wpisz 0, aby nie ustawiać limitu';

  @override
  String get adminTrickplayHwAccel => 'Włącz akcelerację sprzętową';

  @override
  String get adminTrickplayHwEncoding => 'Włącz kodowanie sprzętowe';

  @override
  String get adminTrickplayKeyFrameOnly => 'Wyodrębniaj tylko klatki kluczowe';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Szybciej, ale z mniejszą dokładnością';

  @override
  String get adminTrickplayNonBlocking => 'Nieblokujący';

  @override
  String get adminTrickplayBlocking => 'Blokujący';

  @override
  String get adminTrickplayPriorityHigh => 'Wysoki';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Powyżej normalnego';

  @override
  String get adminTrickplayPriorityNormal => 'Normalna';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Poniżej normalnego';

  @override
  String get adminTrickplayPriorityIdle => 'Bezczynny';

  @override
  String get adminTrickplayImageSettings => 'Ustawienia obrazu';

  @override
  String get adminTrickplayInterval => 'Interwał (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Jak często przechwytywać klatki';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Szerokości w pikselach oddzielone przecinkami (np. 320)';

  @override
  String get adminTrickplayQuality => 'Jakość';

  @override
  String get adminTrickplayQScale => 'Skala jakości';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Niższe wartości = lepsza jakość, większe pliki';

  @override
  String get adminTrickplayJpegQuality => 'Jakość JPEG';

  @override
  String get adminTrickplayProcessing => 'Przetwarzanie';

  @override
  String get adminTasksEmpty => 'Nie znaleziono zaplanowanych zadań';

  @override
  String get adminTasksNoFilterMatch =>
      'Żadne zadania nie pasują do bieżącego filtra';

  @override
  String get adminTaskCancelling => 'Anulowanie...';

  @override
  String get adminTaskRunning => 'W toku...';

  @override
  String get adminTaskNeverRun => 'Nigdy nie uruchamiano';

  @override
  String get adminTaskStop => 'Zatrzymaj';

  @override
  String get adminRunningTasks => 'Zadania w toku';

  @override
  String get adminTaskRun => 'Uruchom';

  @override
  String get adminTaskDetailLastExecution => 'Ostatnie uruchomienie';

  @override
  String get adminTaskDetailStarted => 'Rozpoczęto';

  @override
  String get adminTaskDetailEnded => 'Zakończono';

  @override
  String get adminTaskDetailDuration => 'Czas trwania';

  @override
  String get adminTaskDetailErrorLabel => 'Błąd:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Codziennie o $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Co $day o $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Podczas uruchamiania aplikacji';

  @override
  String get adminTaskTriggerTypeDaily => 'Codziennie';

  @override
  String get adminTaskTriggerTypeWeekly => 'Co tydzień';

  @override
  String get adminTaskTriggerTypeInterval => 'Cyklicznie';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interwał';

  @override
  String get adminTaskTriggerEveryHour => 'Co godzinę';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godziny',
      many: '$count godzin',
      few: '$count godziny',
      one: '$count godzina',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Czas';

  @override
  String get adminActivityJustNow => 'Przed chwilą';

  @override
  String get adminActivityLastHour => 'Ostatnia godzina';

  @override
  String get adminActivityToday => 'Dzisiaj';

  @override
  String get adminActivityYesterday => 'Wczoraj';

  @override
  String get adminActivityOlder => 'Starsze';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days dni temu';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours godz. temu';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes min temu';
  }

  @override
  String get adminActivityNow => 'Teraz';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours godz.';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days dni';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Skonfiguruj generowanie obrazów Trickplay dla miniatur podglądu przewijania.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Publiczny port HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Bazowy adres URL';

  @override
  String get adminNetworkingBaseUrlHint => 'np. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Publiczny port HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Wymagaj HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Przekierowuj wszystkie zdalne połączenia do HTTPS. Nie zadziała, jeśli serwer nie ma ważnego certyfikatu.';

  @override
  String get adminNetworkingCertPassword => 'Hasło certyfikatu';

  @override
  String get adminNetworkingEnableIpv4 => 'Włącz IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Włącz IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Sieci LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtr zdalnych adresów IP';

  @override
  String get adminPlaybackVaapiDevice => 'Urządzenie VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automatycznie';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Ścieżka tymczasowa transkodowania';

  @override
  String get adminPlaybackSegmentDeletion => 'Zezwalaj na usuwanie segmentów';

  @override
  String get adminPlaybackSegmentKeep =>
      'Czas przechowywania segmentów (sekundy)';

  @override
  String get adminPlaybackThrottleBuffering => 'Ogranicz buforowanie';

  @override
  String get adminPlaybackThrottleDelay =>
      'Opóźnienie ograniczenia buforowania (sekundy)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Zezwalaj na wyodrębnianie napisów w locie';

  @override
  String get adminResumeMinPct => 'Minimalny próg wznowienia';

  @override
  String get adminResumeMinPctSubtitle =>
      'Postęp zostanie zapisany po odtworzeniu materiału powyżej tego progu';

  @override
  String get adminResumeMaxPct => 'Próg pełnego odtworzenia';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Po przekroczeniu tego progu materiał jest uznawany za w pełni odtworzony';

  @override
  String get adminResumeMinDuration =>
      'Minimalny czas trwania materiału do wznowienia (sekundy)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Materiały krótsze niż ten czas nie będą wznawiane';

  @override
  String get adminTrickplayScanBehavior => 'Sposób skanowania';

  @override
  String get adminTrickplayProcessPriority => 'Priorytet procesu';

  @override
  String get adminTrickplayTileWidth => 'Szerokość kafelka';

  @override
  String get adminTrickplayTileHeight => 'Wysokość kafelka';

  @override
  String get adminTrickplayProcessThreads => 'Wątki procesu';

  @override
  String get adminTrickplayWidthResolutions =>
      'Rozdzielczości według szerokości';

  @override
  String get adminMetadataDefault => 'Domyślny';

  @override
  String get adminMetadataContentTypeUpdated => 'Zaktualizowano typ treści';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nie udało się zaktualizować typu treści: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Próg wolnej odpowiedzi (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Włącz ostrzeżenia o wolnych odpowiedziach';

  @override
  String get adminGeneralQuickConnect => 'Włącz Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Serwer';

  @override
  String get adminGeneralSectionMetadata => 'Metadane';

  @override
  String get adminGeneralSectionPaths => 'Ścieżki';

  @override
  String get adminGeneralSectionPerformance => 'Wydajność';

  @override
  String get adminGeneralCachePath => 'Ścieżka pamięci podręcznej';

  @override
  String get adminGeneralMetadataPath => 'Ścieżka metadanych';

  @override
  String get adminGeneralServerName => 'Nazwa serwera';

  @override
  String get adminGeneralDisplayLanguage => 'Preferowany język wyświetlania';

  @override
  String get adminSettingsLoadFailed => 'Nie udało się wczytać ustawień';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nie udało się zaktualizować mapowań: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Limit czasu: $duration';
  }

  @override
  String get folders => 'Foldery';

  @override
  String get libraries => 'Biblioteki';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay wyłączony';

  @override
  String get syncPlayDisabledMessage =>
      'Włącz SyncPlay w Ustawieniach, aby korzystać z zsynchronizowanego odtwarzania.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serwer nieobsługiwany';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay wymaga serwera Jellyfin. Obecny serwer tego nie obsługuje.';

  @override
  String get syncPlayGroupFallbackName => 'Grupa SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grupa SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# uczestnika',
      many: '# uczestników',
      few: '# uczestników',
      one: '# uczestnik',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Pomiń oczekiwanie';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Nie wstrzymuj grupy podczas buforowania urządzenia';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Kontynuuj lokalnie bez czekania na wolniejszych uczestników';

  @override
  String get syncPlayRepeat => 'Powtarzaj';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Losowo';

  @override
  String get syncPlayShuffleModeSorted => 'Posortowane';

  @override
  String get syncPlayParticipantYou => 'Ty';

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
      'Synchronizuj bieżącą kolejkę odtwarzania';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zastąp kolejkę grupową tym, co jest odtwarzane lokalnie';

  @override
  String get syncPlayLeaveGroup => 'Opuść grupę';

  @override
  String get syncPlayGroupQueue => 'Kolejka grupowa';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Pozycja $index';
  }

  @override
  String get syncPlayPlayNow => 'Odtwórz teraz';

  @override
  String get syncPlayCreateNewGroup => 'Utwórz nową grupę';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Nazwa grupy';

  @override
  String get syncPlayDefaultGroupName => 'Moja grupa SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Utwórz grupę';

  @override
  String get syncPlayAvailableGroups => 'Dostępne grupy';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Brak dostępnych grup';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Dołącz do grupy SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Dołączenie do grupy SyncPlay może zastąpić bieżącą kolejkę odtwarzania. Kontynuować?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Dołącz';

  @override
  String get syncPlayStateIdle => 'Bezczynny';

  @override
  String get syncPlayStateWaiting => 'Oczekiwanie';

  @override
  String get syncPlayStatePaused => 'Wstrzymano';

  @override
  String get syncPlayStatePlaying => 'Odtwarzanie';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName dołączył do grupy SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName opuścił grupę SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Odmowa dostępu do SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nie masz dostępu do co najmniej jednej pozycji w tej grupie SyncPlay. Poproś właściciela grupy o sprawdzenie uprawnień biblioteki lub wybierz inną kolejkę.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synchronizowanie odtwarzania z grupą $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Wyszukiwanie głosowe jest niedostępne.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Nie udało się uruchomić Dolby Vision przez Direct Play';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Nie udało się uruchomić Direct Play dla tego strumienia Dolby Vision. Spróbować ponownie z transkodowaniem na serwerze?';

  @override
  String get retryWithTranscode => 'Spróbuj ponownie z transkodowaniem';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision nie jest obsługiwany';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'To urządzenie nie może bezpośrednio dekodować treści Dolby Vision. Użyj wersji HDR10 lub transkodowania na serwerze.';

  @override
  String get rememberMyChoice => 'Zapamiętaj mój wybór';

  @override
  String get playHdr10Fallback => 'Odtwórz wersję HDR10';

  @override
  String get requestTranscode => 'Poproś o transkodowanie';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# wykrytej sekcji',
      many: '# wykrytych sekcji',
      few: '# wykryte sekcje',
      one: '# wykryta sekcja',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Zobacz wszystko';

  @override
  String get noItems => 'Brak pozycji';

  @override
  String get switchUser => 'Zmień użytkownika';

  @override
  String get remoteControl => 'Zdalne sterowanie';

  @override
  String get mediaBarLoading => 'Wczytywanie paska multimediów...';

  @override
  String get mediaBarError => 'Nie udało się wczytać paska multimediów';

  @override
  String get offlineServerUnavailable =>
      'Połączono z Internetem, ale bieżący serwer jest niedostępny.';

  @override
  String get offlineNoInternet =>
      'Jesteś offline. Dostępne są tylko pobrane materiały.';

  @override
  String get offlineFileNotAvailable => 'Plik niedostępny';

  @override
  String get offlineSwitchServer => 'Przełącz serwer';

  @override
  String get offlineSavedMedia => 'Pobrane';

  @override
  String get offlineBannerTitle => 'Jesteś offline';

  @override
  String get offlineBannerSubtitle => 'Wyświetlane są pobrane materiały';

  @override
  String get serverUnreachableBannerTitle =>
      'Nie można połączyć się z serwerem';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Do czasu powrotu serwera odtwarzane będą pobrane materiały';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Zdalne odtwarzanie';

  @override
  String castControlFailed(String error) {
    return 'Sterowanie przesyłaniem nie powiodło się: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Sterowanie: $kind';
  }

  @override
  String get castDeviceVolume => 'Głośność urządzenia';

  @override
  String get castVolumeUnavailable => 'Niedostępna';

  @override
  String castStopKind(String kind) {
    return 'Zatrzymaj $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Napisy';

  @override
  String get pinConfirmTitle => 'Potwierdź PIN';

  @override
  String get pinSetTitle => 'Ustaw PIN';

  @override
  String get pinEnterTitle => 'Wprowadź PIN';

  @override
  String get pinReenterToConfirm =>
      'Wprowadź ponownie kod PIN, aby potwierdzić';

  @override
  String pinEnterNDigit(int length) {
    return 'Wprowadź $length-cyfrowy PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Wprowadź swój $length-cyfrowy PIN';
  }

  @override
  String get kidsMode => 'Tryb dziecięcy';

  @override
  String get kidsModeSubtitle =>
      'Uprość aplikację i zabezpiecz wyjście kodem PIN';

  @override
  String get kidsModeExit => 'Wyłącz tryb dziecięcy';

  @override
  String get kidsModeExitSubtitle =>
      'Wprowadź kod PIN, aby przywrócić pełną wersję aplikacji';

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
  String get pinIncorrect => 'Nieprawidłowy PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Zbyt wiele prób. Spróbuj ponownie za $wait.';
  }

  @override
  String get pinMismatch => 'Kody PIN nie są zgodne';

  @override
  String get pinForgot => 'Zapomniałeś kodu PIN?';

  @override
  String get pinClear => 'Wyczyść';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized =>
      'Prośba Quick Connect została zatwierdzona.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kod Quick Connect jest nieprawidłowy lub wygasł.';

  @override
  String get quickConnectNotSupported =>
      'Funkcja Quick Connect nie jest obsługiwana na tym serwerze.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Autoryzacja kodu Quick Connect nie powiodła się.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect jest wyłączony na tym serwerze.';

  @override
  String get quickConnectForbidden =>
      'To konto nie może zatwierdzać próśb Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Nie znaleziono kodu Quick Connect. Spróbuj użyć nowego kodu.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect nie powiodło się: $message';
  }

  @override
  String get quickConnectEnterCode => 'Wpisz kod';

  @override
  String get quickConnectAuthorize => 'Zatwierdź';

  @override
  String remoteCommandFailed(String error) {
    return 'Polecenie nie powiodło się: $error';
  }

  @override
  String get remoteControlTitle => 'Zdalne sterowanie';

  @override
  String get remoteFailedToLoadSessions => 'Nie udało się wczytać sesji';

  @override
  String get remoteNoSessions => 'Brak sesji do sterowania';

  @override
  String get remoteStartPlayback =>
      'Rozpocznij odtwarzanie na innym urządzeniu';

  @override
  String get unknownUser => 'Nieznany';

  @override
  String get unknownItem => 'Nieznany';

  @override
  String get remoteNothingPlaying => 'Nic nie jest odtwarzane w tej sesji';

  @override
  String get castingStarted =>
      'Rozpoczęło się przesyłanie na wybranym urządzeniu';

  @override
  String castingFailed(String error) {
    return 'Nie udało się rozpocząć przesyłania: $error';
  }

  @override
  String get noRemoteDevices =>
      'Brak dostępnych urządzeń do zdalnego odtwarzania.';

  @override
  String get noRemoteDevicesIos =>
      'Brak dostępnych urządzeń do zdalnego odtwarzania.\n\nW iOS urządzenia AirPlay mogą być niedostępne w symulatorze.';

  @override
  String get trackActionPlayNext => 'Odtwórz jako następne';

  @override
  String get trackActionViewDetails => 'Zobacz szczegóły';

  @override
  String get trackActionAddToQueue => 'Dodaj do kolejki';

  @override
  String get trackActionAddToPlaylist => 'Dodaj do playlisty';

  @override
  String get trackActionCancelDownload => 'Anuluj pobieranie';

  @override
  String get trackActionDeleteFromPlaylist => 'Usuń z playlisty';

  @override
  String get trackActionMoveUp => 'Przenieś wyżej';

  @override
  String get trackActionMoveDown => 'Przenieś niżej';

  @override
  String get trackActionRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get trackActionAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get trackActionGoToAlbum => 'Przejdź do albumu';

  @override
  String get trackActionGoToArtist => 'Przejdź do artysty';

  @override
  String trackActionDownloading(String name) {
    return 'Pobieranie „$name”...';
  }

  @override
  String get trackActionDeletedFile => 'Usunięto pobrany plik';

  @override
  String get trackActionDeleteFileFailed =>
      'Nie udało się usunąć pobranego pliku';

  @override
  String get shuffleBy => 'Przetasuj według';

  @override
  String get shuffleLibrary => 'Biblioteka';

  @override
  String get shuffleGenre => 'Gatunek';

  @override
  String get posterDisplayTitle => 'Wyświetlanie';

  @override
  String get posterImageType => 'Typ obrazu';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Zwięzły';

  @override
  String get imageTypeBanner => 'Baner';

  @override
  String get playlistAddFailed => 'Nie udało się dodać do playlisty';

  @override
  String get playlistCreateFailed => 'Nie udało się utworzyć playlisty';

  @override
  String get playlistNew => 'Nowa playlista';

  @override
  String get playlistCreate => 'Utwórz';

  @override
  String get playlistCreateNew => 'Utwórz nową playlistę';

  @override
  String get playlistNoneFound => 'Nie znaleziono playlist';

  @override
  String get addToPlaylist => 'Dodaj do playlisty';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Brak dostępnych tekstów';

  @override
  String get upNext => 'Następne';

  @override
  String get playNext => 'Odtwórz jako następne';

  @override
  String get stillWatchingContent =>
      'Odtwarzanie zostało wstrzymane. Czy nadal oglądasz?';

  @override
  String get stillWatchingStop => 'Zatrzymaj';

  @override
  String get stillWatchingContinue => 'Kontynuować';

  @override
  String skipSegment(String segment) {
    return 'Pomiń $segment';
  }

  @override
  String get liveTv => 'Telewizja na żywo';

  @override
  String get continueWatchingAndNextUp => 'Oglądaj dalej';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Pobieranie $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Pobieranie $fileName';
  }

  @override
  String get nextEpisode => 'Następny odcinek';

  @override
  String get moreFromThisSeason => 'Więcej z tego sezonu';

  @override
  String get playerTooltipPlaybackSpeed => 'Szybkość odtwarzania';

  @override
  String get playerTooltipCastControls => 'Sterowanie przesyłaniem';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Włącz pełny ekran';

  @override
  String get playerTooltipExitFullscreen => 'Wyłącz pełny ekran';

  @override
  String get playerTooltipFloatOnTop => 'Zawsze na wierzchu';

  @override
  String get playerTooltipExitFloatOnTop => 'Wyłącz tryb „Zawsze na wierzchu”';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Zablokuj orientację poziomą';

  @override
  String get playerTooltipUnlockOrientation => 'Zezwalaj na obrót';

  @override
  String get playerTooltipPrevious => 'Poprzedni';

  @override
  String get playerTooltipSeekBack => 'Przewiń do tyłu';

  @override
  String get playerTooltipSeekForward => 'Przewiń do przodu';

  @override
  String get playerTooltipMinimize => 'Zminimalizuj odtwarzacz';

  @override
  String get miniPlayerOpenPlayer => 'Otwórz odtwarzacz';

  @override
  String get contextMenuMarkWatched => 'Oznacz jako obejrzane';

  @override
  String get contextMenuMarkUnwatched => 'Oznacz jako nieobejrzane';

  @override
  String get contextMenuAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get contextMenuRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Otwórz serial';

  @override
  String get contextMenuHideFromContinueWatching => 'Ukryj z „Oglądaj dalej”';

  @override
  String get contextMenuHideFromNextUp => 'Ukryj z „Następne”';

  @override
  String get contextMenuAddToCollection => 'Dodaj do kolekcji';

  @override
  String get contextMenuRemoveFromCollection => 'Usuń z kolekcji';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Usunąć „$item” z kolekcji „$collection”? Pozycja pozostanie w bibliotece.';
  }

  @override
  String get removeFromCollectionFailed => 'Nie udało się usunąć z kolekcji';

  @override
  String get settingsAdministrationSubtitle =>
      'Otwórz panel administracyjny serwera';

  @override
  String get settingsDynamicContent => 'Treści dynamiczne';

  @override
  String get settingsDynamicContentSubtitle =>
      'Pasek multimediów i nakładki wizualne';

  @override
  String get settingsAboutSubtitle =>
      'Wersja aplikacji, informacje prawne i autorzy';

  @override
  String get settingsSortServersBy => 'Sortuj serwery według';

  @override
  String get settingsLastUsed => 'Ostatnio używane';

  @override
  String get settingsAlphabetical => 'Alfabetycznie';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Zezwalaj na certyfikaty samopodpisane';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Ufaj serwerom używającym samopodpisanych certyfikatów TLS lub certyfikatów z prywatnego CA. Włączaj tylko dla serwerów, które kontrolujesz. Ta opcja wyłącza weryfikację certyfikatów dla wszystkich połączeń.';

  @override
  String get untrustedServerCertificate =>
      'Certyfikat tego serwera nie jest zaufany. Jeśli to Twój własny serwer i korzysta z certyfikatu samopodpisanego lub prywatnego, możesz na niego zezwolić w tym miejscu.';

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
  String get itemBlockedByParentalControls => 'Ta treść jest niedostępna';

  @override
  String get blockedRatingsCeilingHint =>
      'Zablokowanie klasyfikacji blokuje również wszystkie wyższe klasyfikacje.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokuje tylko tę klasyfikację';

  @override
  String get settingsHomePage => 'Strona główna';

  @override
  String get settingsTwentyFourHourClock => 'Zegar 24-godzinny';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Używaj formatu 24-godzinnego wszędzie tam, gdzie wyświetlany jest zegar';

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
      'Pokaż przycisk odtwarzania losowego na pasku nawigacyjnym';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Pokaż przycisk gatunków na pasku nawigacyjnym';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Pokaż przycisk ulubionych na pasku nawigacyjnym';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Pokazuj przycisk Live TV na pasku nawigacji, gdy serwer ma bibliotekę Live TV';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Pokaż przycisk bibliotek na pasku nawigacyjnym';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Pokaż przycisk Seerr na pasku nawigacyjnym';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Zawsze pokazuj etykiety tekstowe na górnym pasku nawigacji';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Ustaw widoczność każdej biblioteki na ekranie głównym. Uruchom ponownie Moonfin, aby zastosować zmiany.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Pasek multimediów i lokalne podglądy';

  @override
  String get settingsVisualOverlays => 'Nakładki wizualne';

  @override
  String get settingsSeasonalSurprise => 'Sezonowa niespodzianka';

  @override
  String get useNativeEmulator => 'Natywna emulacja';

  @override
  String get useNativeEmulatorSubtitle =>
      'Uruchamiaj gry z użyciem natywnych rdzeni zamiast odtwarzacza EmulatorJS';

  @override
  String get emulatorCores => 'Rdzenie emulatora';

  @override
  String get emulatorCoresSubtitle =>
      'Pobierz systemy do natywnego uruchamiania gier';

  @override
  String get emulatorCoresDescription =>
      'Wybierz systemy do zainstalowania. Rdzenie libretro pozwalają uruchamiać gry natywnie, bez użycia odtwarzacza w przeglądarce.';

  @override
  String get emulatorCoreDownloading => 'Pobieranie';

  @override
  String get emulatorCoreUnavailable => 'Niedostępne dla tego urządzenia';

  @override
  String get emulatorCoreDownloadFailed =>
      'Nie udało się pobrać rdzenia. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Przywróć domyślne ustawienia $system';
  }

  @override
  String get emulatorCoreSettingsReset => 'Przywrócono ustawienia domyślne.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nie udało się przywrócić ustawień domyślnych. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get downloadedGames => 'Pobrane gry';

  @override
  String get downloadedGamesSubtitle => 'Zwolnij miejsce zajmowane przez gry';

  @override
  String get downloadedGamesDescription =>
      'Gry są kopiowane na to urządzenie przed uruchomieniem. Usuń te, których już nie potrzebujesz, aby zwolnić miejsce. Zapisy gier pozostają na serwerze i nie zostaną usunięte.';

  @override
  String get downloadedGamesEmpty =>
      'Na tym urządzeniu nie pobrano jeszcze żadnych gier.';

  @override
  String downloadedGamesTotal(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gry, $size',
      many: '$count gier, $size',
      few: '$count gry, $size',
      one: '$count gra, $size',
    );
    return '$_temp0';
  }

  @override
  String get removeAllDownloadedGames => 'Usuń wszystko';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Usunąć $title z tego urządzenia? Gra zostanie pobrana ponownie przy następnym uruchomieniu.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Usunąć wszystkie pobrane gry z tego urządzenia? Zostaną pobrane ponownie przy następnym uruchomieniu.';

  @override
  String get settingsHigh => 'Wysoki';

  @override
  String get settingsLow => 'Niska';

  @override
  String get settingsCustomPath => 'Niestandardowa ścieżka';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Wprowadź ścieżkę folderu pobierania';

  @override
  String get settingsConcurrentDownloads => 'Równoczesne pobieranie';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksymalna liczba jednocześnie pobieranych pozycji.';

  @override
  String get settingsAppInfo => 'INFORMACJE O APLIKACJI';

  @override
  String get settingsReportAnIssue => 'Zgłoś problem';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Otwórz stronę zgłaszania błędów w GitHubie';

  @override
  String get settingsJoinDiscord => 'Dołącz do Discorda';

  @override
  String get settingsJoinDiscordSubtitle => 'Czatuj ze społecznością';

  @override
  String get settingsJoinTheDiscord => 'Dołącz do Discorda';

  @override
  String get settingsSupportMoonfin => 'Wesprzyj Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Postaw kawę deweloperowi';

  @override
  String get settingsLegal => 'PRAWNE';

  @override
  String get settingsLicenses => 'Licencje';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Informacje o licencjach open source';

  @override
  String get settingsPrivacyPolicy => 'Polityka prywatności';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Jak Moonfin obchodzi się z Twoimi danymi';

  @override
  String get settingsCheckForUpdates => 'Sprawdź aktualizacje';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Sprawdź najnowszą wersję Moonfin';

  @override
  String get settingsBoth => 'Oba';

  @override
  String get settingsShuffleContentTypeFilter => 'Typ treści do losowania';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Ścieżki audio, opcje przetwarzania i przekazywania';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatyczne odtwarzanie i zarządzanie kolejką';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika synchronizacji sesji grupowych';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Pomijać czołówki i napisy końcowe?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmenty: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Odliczanie segmentu materiału';

  @override
  String get settingsProgressBar => 'Pasek postępu';

  @override
  String get settingsTimer => 'Licznik czasu';

  @override
  String get settingsNone => 'Brak';

  @override
  String get settingsSkipButtonAutoHide =>
      'Automatyczne ukrywanie przycisku pomijania';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatycznie ukrywaj przycisk pomijania czołówki i napisów końcowych po kilku sekundach.';

  @override
  String get settingsPromptUser => 'Pytaj użytkownika';

  @override
  String get settingsSkip => 'Pomiń';

  @override
  String get settingsDoNothing => 'Nie rób nic';

  @override
  String get settingsMaxBitrateDescription =>
      'Ogranicz bitrate streamingu. Treści powyżej tego progu zostaną transkodowane, aby zmieścić się w limicie.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ogranicz maksymalną rozdzielczość odtwarzania. Materiały w wyższej rozdzielczości zostaną przeskalowane podczas transkodowania.';

  @override
  String get settingsPlayerZoomDescription =>
      'Określa sposób skalowania wideo do rozmiaru ekranu. Opcja „Wypełnij ekran” powiększa obraz tak, aby wypełnił cały ekran, przycinając jego krawędzie. Nie wykrywa czarnych pasów.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Silnik odtwarzania (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Wybierz domyślny silnik odtwarzania na urządzeniach z Android TV. Zmiana zacznie obowiązywać przy następnym odtwarzaniu.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (zalecane)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (starsza wersja)';

  @override
  String get settingsPlaybackEngineLinux => 'Playback Engine';

  @override
  String get settingsPlaybackEnginePrismaticBeta => 'Prismatic Engine (Beta)';

  @override
  String get settingsPlaybackEnginePrismaticDescription =>
      'Play video with the Prismatic Engine, including HDR and Dolby Vision. Changes apply to the next playback session.';

  @override
  String get settingsRedetectDisplay => 'Ponownie wykryj wyświetlacz';

  @override
  String get settingsRedetectDisplayDescription =>
      'Ponownie sprawdź, jakie formaty HDR obsługuje telewizor. Użyj tej opcji, jeśli materiały Dolby Vision lub HDR10 są transkodowane po późnym włączeniu telewizora lub amplitunera.';

  @override
  String get settingsDisplayIsSdr => 'Mój telewizor nie obsługuje HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Przestań zgłaszać obsługę HDR dla tego wyświetlacza. Użyj tej opcji tylko wtedy, gdy wykrywanie nadal zgłasza HDR, którego telewizor faktycznie nie potrafi wyświetlić.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Ponownie wykryto wyświetlacz: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Nie wykryto formatów HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Wyświetlacz zapisano jako SDR';

  @override
  String get settingsDolbyVisionFallback => 'Tryb zastępczy Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Sposób odtwarzania materiałów Dolby Vision na urządzeniach bez obsługi dekodowania Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Zapytaj za każdym razem';

  @override
  String get settingsPreferHdr10Fallback => 'Preferuj zastępczą wersję HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Preferuj transkodowanie na serwerze';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Direct Play Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Określa, czy strumienie warstwy rozszerzającej Dolby Vision Profile 7 mają być odtwarzane przez Direct Play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Włączone';

  @override
  String get settingsDisabledPreferTranscode => 'Wyłączone';

  @override
  String get settingsResumeRewindDescription =>
      'Przy wznawianiu odtwarzania z sekcji „Oglądaj dalej” lub strony materiału określ, o ile sekund cofnąć odtwarzanie.';

  @override
  String get settingsUnpauseRewindDescription =>
      'Określ, o ile sekund cofnąć odtwarzanie po wznowieniu z pauzy.';

  @override
  String get settingsSkipBackLengthDescription =>
      'Określ, o ile sekund cofać odtwarzanie po naciśnięciu przycisku przewijania do tyłu.';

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
      'Określ, o ile sekund przewijać do przodu po naciśnięciu przycisku szybkiego przewijania.';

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
      'Bitstream AC3 do zewnętrznego dekodera';

  @override
  String get settingsCinemaMode => 'Tryb kinowy';

  @override
  String get settingsCinemaModeSubtitle =>
      'Odtwarzaj zwiastuny i materiały wstępne przed głównym materiałem';

  @override
  String get settingsCinemaModeEpisodes => 'Tryb kinowy dla odcinków';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Odtwarzaj materiały wstępne także przed odcinkami seriali';

  @override
  String get settingsNextUpDisplayDescription =>
      'Rozszerzony pokazuje pełną kartę z grafiką i opisem odcinka. Minimalny pokazuje kompaktowe odliczanie. Wyłączony całkowicie ukrywa komunikat.';

  @override
  String get settingsShort => 'Krótki';

  @override
  String get settingsLong => 'Długi';

  @override
  String get settingsVeryLong => 'Bardzo długi';

  @override
  String get settingsVideoStartDelay => 'Opóźnienie rozpoczęcia wideo';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direct Play dla telewizji na żywo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Włącz Direct Play dla telewizji na żywo';

  @override
  String get settingsOpenGroups => 'Grupy otwarte';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Twórz, dołączaj i zarządzaj grupami SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'Włącz SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Włącz funkcje oglądania grupowego';

  @override
  String get settingsSyncplayButton => 'Przycisk SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Pokaż przycisk SyncPlay na pasku nawigacyjnym';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Zaawansowana korekta';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Włącz precyzyjną logikę synchronizacji';

  @override
  String get settingsSyncplaySyncCorrection => 'Korekta synchronizacji';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automatycznie dostosowuj odtwarzanie, aby zachować synchronizację';

  @override
  String get settingsSyncplaySpeedToSync => 'Szybkość synchronizacji';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Do synchronizacji użyj regulacji szybkości odtwarzania';

  @override
  String get settingsSyncplaySkipToSync => 'Przewijaj, aby zsynchronizować';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Używaj przewijania do synchronizacji odtwarzania';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimalne opóźnienie korekty prędkości';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maksymalne opóźnienie korekty prędkości';

  @override
  String get settingsSyncplaySpeedDuration => 'Czas trwania korekty prędkości';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimalne opóźnienie korekty przez przewinięcie';

  @override
  String get settingsSyncplayExtraOffset => 'Dodatkowe przesunięcie SyncPlay';

  @override
  String get onNow => 'Teraz';

  @override
  String get collections => 'Kolekcje';

  @override
  String get lastPlayed => 'Ostatnio odtwarzane';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Ostatnio dodane — $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Ostatnio wydane: $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Automatyczne odtwarzanie następnego odcinka';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automatycznie odtwarzaj następny odcinek, gdy jest dostępny.';

  @override
  String get skipSilenceTitle => 'Pomijaj ciszę';

  @override
  String get skipSilenceSubtitle =>
      'Automatycznie pomijaj ciche fragmenty dźwięku, jeśli strumień to obsługuje.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Zezwalaj na zewnętrzne efekty audio';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Pozwól aplikacjom z korektorem i efektami (np. Wavelet) podłączać się do sesji odtwarzania Media3.';

  @override
  String get disableTunnelingTitle => 'Wyłącz tunelowanie';

  @override
  String get disableTunnelingSubtitle =>
      'Wymuś odtwarzanie bez tunelowania. Przydatne na urządzeniach, na których tunelowanie powoduje przerwy w obrazie lub dźwięku.';

  @override
  String get enableTunnelingTitle => 'Włącz tunelowanie';

  @override
  String get enableTunnelingSubtitle =>
      'Zaawansowane. Przesyła dźwięk i obraz wspólną ścieżką sprzętową. Domyślnie wyłączone, ponieważ na niektórych urządzeniach może powodować przerwy w obrazie i dźwięku.';

  @override
  String get mapDolbyVisionP7Title =>
      'Zawsze odtwarzaj Dolby Vision Profile 7 jako HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Pomiń konwersję do profilu 8 i odtwarzaj Dolby Vision Profile 7 jako HEVC zgodny z HDR10. Użyj tej opcji, jeśli obraz po konwersji wygląda nieprawidłowo.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Używaj osadzonych stylów napisów';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Stosuj kolory, czcionki i pozycjonowanie osadzone w ścieżce napisów. Wyłącz, aby korzystać z własnych preferencji stylu napisów.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Używaj osadzonych rozmiarów czcionek napisów';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Stosuj rozmiary czcionek zapisane w ścieżce napisów. Wyłącz, aby używać rozmiaru napisów z własnych ustawień stylu.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Pokaż szczegóły materiału';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Pokazuj szczegóły wybranej pozycji u góry stron biblioteki.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings =>
      'Używaj szczegółowych informacji pomocniczych';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Pokazuj szczegółowy lub uproszczony wiersz informacji na stronach biblioteki.';

  @override
  String get savedThemesDeleteDialogTitle => 'Usunąć zapisany motyw?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Usunąć „$themeName” z pamięci podręcznej tego urządzenia?';
  }

  @override
  String get themeStore => 'Sklep z motywami';

  @override
  String get themeStoreSubtitle => 'Przeglądaj i zapisuj motywy społeczności';

  @override
  String get themeStoreDescription =>
      'Zapisz motyw, aby używać go jak innych zapisanych motywów.';

  @override
  String get themeStoreEmpty => 'Obecnie nie ma dostępnych motywów.';

  @override
  String get themeStoreLoadFailed =>
      'Nie udało się wczytać sklepu z motywami. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get themeStoreSave => 'Zapisz';

  @override
  String get themeStoreSaveAndApply => 'Zapisz i zastosuj';

  @override
  String get themeStoreSaved => 'Zapisano';

  @override
  String get themeStoreInvalidMessage => 'Nie udało się wczytać tego motywu.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Zapisano „$themeName”.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Usunięto „$themeName” z tego urządzenia.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nie udało się usunąć „$themeName”.';
  }

  @override
  String get savedThemesTitle => 'Zapisane motywy';

  @override
  String get savedThemesEmpty =>
      'Nie znaleziono zapisanych motywów dla tego serwera.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Obecnie aktywny';
  }

  @override
  String get savedThemesDeleteTooltip => 'Usuń zapisany motyw';

  @override
  String get savedThemesManageSubtitle =>
      'Zarządzaj pobranymi motywami wtyczki na tym urządzeniu';

  @override
  String get themePreview => 'Podgląd';

  @override
  String get themePreviewKeep => 'Zachowaj';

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
  String get themeEditor => 'Edytor motywów';

  @override
  String get themeEditorSubtitle =>
      'Otwórz edytor motywów Moonfin w przeglądarce';

  @override
  String get homeScreen => 'Ekran główny';

  @override
  String get bottomBar => 'Dolny pasek';

  @override
  String get homeRowsStyleClassic => 'Klasyczny';

  @override
  String get homeRowsStyleModern => 'Nowoczesny';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Sekcje ekranu głównego';

  @override
  String get rowsType => 'Styl sekcji';

  @override
  String get rowsTypeDescription =>
      'Klasyczny zachowuje osobny typ grafiki i nakładkę informacyjną dla każdej sekcji. Nowoczesny używa sekcji z grafikami przechodzącymi od pionowych do grafik tła.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Nowoczesne karty w sekcji „Moje materiały”';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Wyświetlaj konfigurowalne plakaty, które powiększają się po zaznaczeniu. Wyłącz tę opcję, aby zawsze wyświetlać poziomą miniaturę.';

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
  String get homeRowOptions => 'Opcje';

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
  String get sortOrder => 'Kolejność sortowania';

  @override
  String get ascending => 'Rosnąco';

  @override
  String get descending => 'Malejąco';

  @override
  String get displayFavoritesRows => 'Pokaż sekcje ulubionych';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Pokazuj ulubione filmy, seriale i inne treści w sekcjach ekranu głównego.';

  @override
  String get favoritesRowSorting => 'Sortowanie ulubionych';

  @override
  String get favoritesRowSortingDescription =>
      'Sortuj ulubione według daty dodania, daty wydania, alfabetu i innych kryteriów.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sortuj sekcje ulubionych rosnąco lub malejąco.';

  @override
  String get displayCollectionsRows => 'Pokaż sekcje kolekcji';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Pokazuj kolekcje w sekcjach ekranu głównego.';

  @override
  String get collectionsRowSorting => 'Sortowanie kolekcji';

  @override
  String get collectionsRowSortingDescription =>
      'Sortuj kolekcje według daty dodania, daty wydania, alfabetycznie i nie tylko.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sortuj sekcje kolekcji rosnąco lub malejąco.';

  @override
  String get collectionsRowShowEpisodes => 'Pokaż poszczególne odcinki';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Rozwiń seriale, aby wyświetlać każdy odcinek osobno.';

  @override
  String get displayGenresRows => 'Pokaż sekcje gatunków';

  @override
  String get displayGenresRowsSubtitle =>
      'Pokazuj sekcje gatunków w sekcjach ekranu głównego.';

  @override
  String get genresRowSorting => 'Sortowanie gatunków';

  @override
  String get genresRowSortingDescription =>
      'Sortuj gatunki według daty dodania, daty wydania, alfabetycznie i nie tylko.';

  @override
  String get genresRowSortOrderDescription =>
      'Sortuj sekcje gatunków rosnąco lub malejąco.';

  @override
  String get genresRowItems => 'Treści w sekcjach gatunków';

  @override
  String get genresRowItemsDescription =>
      'Pokazuj filmy, seriale lub oba typy treści w sekcjach gatunków.';

  @override
  String get displayStudiosRows => 'Pokaż sekcję wytwórni';

  @override
  String get displayStudiosRowsSubtitle =>
      'Pokaż wytwórnie w sekcjach ekranu głównego.';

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
  String get sinceYouWatchedSource => 'Źródło rekomendacji';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Choose recommendation source (Moonfin Recommends custom local algorithm, Server Recommends from your media server, or TMDb\'s similarity metrics. Note: Online recommendations require Seerr integration).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin poleca';

  @override
  String get sinceYouWatchedSourceServer => 'Serwer poleca';

  @override
  String get sinceYouWatchedSourceOnline => 'Podobieństwo TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Typ źródła';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Choose type of items to recommend';

  @override
  String get sinceYouWatchedSourceItem => 'Pozycja źródłowa';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Choose which source item to base recommendations on';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Ostatnio oglądane';

  @override
  String get sinceYouWatchedNumRows => 'Number of Rows to Add';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Choose how many Since You Watched rows to display (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Uwzględnij wcześniej obejrzane';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Uwzględniaj obejrzane pozycje w rekomendacjach';

  @override
  String get studiosRowSorting => 'Sortowanie sekcji wytwórni';

  @override
  String get studiosRowSortingDescription =>
      'Sortuj wytwórnie według nazwy, daty dodania i innych kryteriów.';

  @override
  String get studiosRowSortOrderDescription =>
      'Wybierz sortowanie rosnące lub malejące.';

  @override
  String get selectStudiosToInclude => 'Wybierz wytwórnie do uwzględnienia';

  @override
  String get selectStudiosToIncludeDescription =>
      'Wybierz wytwórnie wyświetlane na ekranie głównym.';

  @override
  String get selectAllStudios => 'Wybierz wszystkie';

  @override
  String get deselectAllStudios => 'Odznacz wszystkie';

  @override
  String get tvStudiosFilter => 'Wytwórnie telewizyjne';

  @override
  String get movieStudiosFilter => 'Wytwórnie filmowe';

  @override
  String get selectedStudiosFilter => 'Wybrane wytwórnie';

  @override
  String get unselectedStudiosFilter => 'Niewybrane wytwórnie';

  @override
  String get filtersHeader => 'Filtry';

  @override
  String get showHeader => 'Pokaż';

  @override
  String get displayPlaylistsRows => 'Pokaż sekcje playlist';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Pokazuj sekcje playlist w sekcjach ekranu głównego.';

  @override
  String get playlistsRowSorting => 'Sortowanie playlist';

  @override
  String get playlistsRowSortingDescription =>
      'Sortuj playlisty według daty dodania, daty wydania, alfabetycznie i nie tylko.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sortuj sekcje playlist rosnąco lub malejąco.';

  @override
  String get playlistsRowShowEpisodes => 'Pokaż poszczególne odcinki';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Wyświetlaj każdy odcinek serialu osobno.';

  @override
  String get displayAudioRows => 'Pokaż sekcje audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Pokazuj sekcje audio w sekcjach ekranu głównego.';

  @override
  String get audioRowsSorting => 'Sortowanie audio';

  @override
  String get audioRowsSortingDescription =>
      'Sortuj audio według daty dodania, daty wydania, alfabetycznie i nie tylko.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sortuj sekcje audio rosnąco lub malejąco.';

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
  String get externalRowSortName => 'Nazwa';

  @override
  String get externalRowSortReleaseDate => 'Data premiery';

  @override
  String get externalRowSortRating => 'Ocena';

  @override
  String get externalRowSortPopularity => 'Popularność';

  @override
  String get externalRowSortShuffle => 'Losuj';

  @override
  String get audioPlaylists => 'Playlisty audio';

  @override
  String get appearance => 'Wygląd';

  @override
  String get layout => 'Układ';

  @override
  String get theme => 'Motyw';

  @override
  String get keyboard => 'Klawiatura';

  @override
  String get navButtons => 'Przyciski';

  @override
  String get rendering => 'Renderowanie';

  @override
  String get mpvConfiguration => 'Konfiguracja MPV';

  @override
  String get cardSize => 'Rozmiar kart';

  @override
  String get externalPlayerApp => 'Zewnętrzny odtwarzacz';

  @override
  String get externalPlayerAppDescription =>
      'Ustaw zewnętrzny odtwarzacz, aby umożliwić uruchamianie go przez długie naciśnięcie przycisku odtwarzania';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Pokazuj wybór aplikacji przy rozpoczęciu odtwarzania.';

  @override
  String get loadingInstalledPlayers =>
      'Wczytywanie zainstalowanych odtwarzaczy...';

  @override
  String get connection => 'Połączenie';

  @override
  String get locallyDecodedCodecs => 'Kodeki dekodowane lokalnie';

  @override
  String get transcodeTargetCodecs => 'Docelowe kodeki transkodowania';

  @override
  String get passthrough => 'Przekazywanie dźwięku';

  @override
  String get supportedOnThisDevice => 'Obsługiwane na tym urządzeniu';

  @override
  String get notSupportedOnThisDevice => 'Nieobsługiwane na tym urządzeniu';

  @override
  String get mediaPlayerBehavior => 'Zachowanie odtwarzacza';

  @override
  String get playbackEnhancements => 'Ulepszenia odtwarzania';

  @override
  String get alwaysOn => 'Zawsze włączone.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zastąp „Pomiń napisy końcowe” ekranem „Następne”';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Pokaż nakładkę „Następne” zamiast przycisku „Pomiń napisy końcowe”.';

  @override
  String get playerRouting => 'Routing odtwarzacza';

  @override
  String get preferSoftwareDecoders => 'Preferuj dekodery programowe';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Używaj FFmpeg (audio) i libgav1 (AV1) przed dekoderami sprzętowymi. Wyłącz, jeśli przekazywanie dźwięku przez HDMI przestaje działać.';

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
  String get useExternalPlayer => 'Zawsze używaj zewnętrznego odtwarzacza';

  @override
  String get useExternalPlayerSubtitle =>
      'Otwieraj odtwarzanie wideo w wybranej zewnętrznej aplikacji na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatyczne kolejkowanie';

  @override
  String get preferSdhSubtitles => 'Preferuj napisy SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Priorytetowo wybieraj ścieżki napisów SDH/CC przy automatycznym wyborze.';

  @override
  String get preferTextSubtitles => 'Preferuj napisy tekstowe';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Daj pierwszeństwo napisom tekstowym (SRT, VTT) przed formatami graficznymi (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Preferuj napisy zewnętrzne';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Daj pierwszeństwo zewnętrznym plikom napisów przed napisami osadzonymi w pliku.';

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
  String get webDiagnostics => 'Diagnostyka przeglądarki';

  @override
  String get webDiagnosticsTitle => 'Diagnostyka Moonfin w przeglądarce';

  @override
  String get webDiagnosticsIntro =>
      'Użyj tej strony, aby zdiagnozować problemy z połączeniem w przeglądarce, takie jak CORS, Mixed Content i ustawienia wykrywania.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Wykryto problem z Mixed Content';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Wykryto błąd CORS/preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin wykrył, że strona HTTPS próbuje połączyć się z serwerem przez HTTP. Przeglądarka blokuje takie połączenie, zanim dotrze ono do serwera.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin wykrył błąd żądania na poziomie przeglądarki, zwykle spowodowany brakiem wymaganych nagłówków CORS lub preflight na serwerze multimediów.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Docelowy URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Szczegóły: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Bieżący kontekst środowiska';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Schemat';

  @override
  String get webDiagnosticsPluginMode => 'Tryb wtyczki';

  @override
  String get webDiagnosticsWebRtcScan => 'Skanowanie WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Wymuszony URL serwera';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Domyślny URL serwera';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL proxy wykrywania';

  @override
  String get notConfigured => 'nie skonfigurowano';

  @override
  String get webDiagnosticsMixedContent => 'Mixed Content';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ta strona jest wczytana przez HTTPS, ale co najmniej jeden ze skonfigurowanych adresów URL używa HTTP. Przeglądarki blokują wywołania API po HTTP ze stron HTTPS.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Rozwiązanie: udostępnij serwer multimediów lub adres proxy przez HTTPS albo wczytuj Moonfin przez HTTP wyłącznie w zaufanych sieciach lokalnych.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Na podstawie bieżących ustawień nie wykryto oczywistej konfiguracji z mieszaną treścią.';

  @override
  String get webDiagnosticsCorsChecklist => 'Lista kontrolna CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Zezwól na origin przeglądarki w Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Uwzględnij Authorization, X-Emby-Authorization i X-Emby-Token w Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Udostępnij Content-Range i Accept-Ranges na potrzeby streamingu i przewijania.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Zwracaj 204 dla żądań preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Przykładowy fragment nagłówków (w stylu nginx)';

  @override
  String get note => 'Uwaga';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ta ścieżka diagnostyczna jest przeznaczona dla wersji webowych. Jeśli widzisz ją na innej platformie, te testy mogą nie mieć zastosowania.';

  @override
  String get backToServerSelect => 'Wróć do wyboru serwera';

  @override
  String get signOutAllUsers => 'Wyloguj wszystkich użytkowników';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Uprawnienie do mikrofonu zostało trwale odrzucone. Włącz je w ustawieniach systemu.';

  @override
  String get voiceSearchPermissionRequired =>
      'Wyszukiwanie głosowe wymaga uprawnienia do mikrofonu.';

  @override
  String get voiceSearchNoMatch =>
      'Nie udało się rozpoznać polecenia. Spróbuj ponownie.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nie wykryto mowy.';

  @override
  String get voiceSearchMicrophoneError => 'Błąd mikrofonu.';

  @override
  String get voiceSearchNeedsInternet =>
      'Wyszukiwanie głosowe wymaga internetu.';

  @override
  String get voiceSearchServiceBusy =>
      'Usługa rozpoznawania mowy jest zajęta. Spróbuj ponownie.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Uprawnienie do mikrofonu zostało trwale odrzucone.';

  @override
  String get microphonePermissionDenied =>
      'Uprawnienie do mikrofonu zostało odrzucone.';

  @override
  String get speechRecognitionUnavailable =>
      'Rozpoznawanie mowy jest niedostępne na tym urządzeniu.';

  @override
  String get openIosRoutePicker => 'Otwórz selektor wyjścia iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Wybór urządzenia AirPlay jest niedostępny na tym urządzeniu.';

  @override
  String get videos => 'Wideo';

  @override
  String get programs => 'Programy';

  @override
  String get songs => 'Utwory';

  @override
  String get photoAlbums => 'Albumy zdjęć';

  @override
  String get photos => 'Zdjęcia';

  @override
  String get people => 'Osoby';

  @override
  String get recentlyReleasedEpisodes => 'Ostatnio wyemitowane odcinki';

  @override
  String get watchAgain => 'Obejrzyj ponownie';

  @override
  String get guestAppearances => 'Występy gościnne';

  @override
  String get appearancesSeerr => 'Role (Seerr)';

  @override
  String get crewContributionsSeerr => 'Twórcy (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Oglądaj z grupą';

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
  String get disk => 'Dysk';

  @override
  String get openInBrowser => 'Otwórz w przeglądarce';

  @override
  String get achievementBadges => 'Odznaki osiągnięć';

  @override
  String get achievementBadgesSubtitle =>
      'Odznaki, rangi i zadania zdobywane za oglądane treści';

  @override
  String get achievementsBadges => 'Odznaki';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked z $total odznak';
  }

  @override
  String get achievementsUnlockToasts => 'Odblokuj powiadomienia';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Pokaż powiadomienie po odblokowaniu odznaki';

  @override
  String get achievementsUnlockedNotification => 'Osiągnięcie odblokowane';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odblokowano $count osiągnięć',
      many: 'Odblokowano $count osiągnięć',
      few: 'Odblokowano $count osiągnięcia',
      one: 'Odblokowano $count osiągnięcie',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count więcej';
  }

  @override
  String get achievementsQuests => 'Zadania';

  @override
  String achievementsQuestCount(int count) {
    return 'Ukończono: $count';
  }

  @override
  String get achievementsLeaderboard => 'Ranking';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Porównaj swoje wyniki z innymi użytkownikami tego serwera';

  @override
  String get achievementsRecap => 'Podsumowanie';

  @override
  String get achievementsRecapSubtitle => 'Co ostatnio oglądałeś';

  @override
  String get achievementsLibraryCompletion => 'Ukończenie biblioteki';

  @override
  String achievementsLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteki',
      many: '$count bibliotek',
      few: '$count biblioteki',
      one: '$count biblioteka',
    );
    return '$_temp0';
  }

  @override
  String achievementsScore(int score) {
    return '$score pkt';
  }

  @override
  String get achievementsScoreLabel => 'Wynik';

  @override
  String get achievementsTopRank => 'Osiągnięto najwyższą rangę';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points pkt do rangi $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Seria: $days dni';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Najlepsza: $days dni';
  }

  @override
  String get achievementsShowcase => 'Wyróżnione';

  @override
  String get achievementsUnlocked => 'Odblokowane';

  @override
  String get achievementsLocked => 'Zablokowane';

  @override
  String get achievementsNothingHere => 'Jeszcze nic tu nie ma.';

  @override
  String get achievementsHiddenBadge => 'Ukryte osiągnięcie';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Odblokowano $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pkt';
  }

  @override
  String get achievementsDailyQuests => 'Dzienne';

  @override
  String get achievementsWeeklyQuests => 'Tygodniowe';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Wylosuj ponownie zadania dzienne';

  @override
  String get achievementsRerollWeekly => 'Wylosuj ponownie zadania tygodniowe';

  @override
  String get achievementsRerollOffer => 'Zamień ten zestaw na inny';

  @override
  String get achievementsRerollSpentDaily =>
      'Wykorzystano dzisiaj, dostępne ponownie o północy UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Wykorzystano w tym tygodniu, dostępne ponownie w poniedziałek UTC';

  @override
  String get achievementsRerollConfirm => 'Wylosować te zadania ponownie?';

  @override
  String get achievementsRerollConfirmBody =>
      'Masz jedno ponowne losowanie dzienne i jedno tygodniowe. To wykorzysta dostępne losowanie.';

  @override
  String get achievementsRerollFailed =>
      'Nie udało się ponownie wylosować tych zadań.';

  @override
  String get achievementsSuggested => 'Polecane treści do obejrzenia';

  @override
  String get achievementsNoSuggestions => 'Brak propozycji dla tej odznaki.';

  @override
  String get achievementsProgressLabel => 'Postęp';

  @override
  String get achievementsLoadout => 'Wyposażenie';

  @override
  String get achievementsLoadoutSubtitle =>
      'Punkty do wydania i posiadane wzmocnienia';

  @override
  String get achievementsAppearance => 'Wygląd';

  @override
  String get achievementsAppearanceSubtitle =>
      'Awatar i tytuł na Twoim profilu';

  @override
  String get achievementsAvatars => 'Awatary';

  @override
  String get achievementsTitles => 'Tytuły';

  @override
  String get achievementsEquipped => 'Wybrane';

  @override
  String get achievementsOwned => 'Posiadane';

  @override
  String achievementsEarnedAt(int score) {
    return 'Odblokowywane po osiągnięciu $score punktów łącznie';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Ten serwer nie ma dostępnych awatarów ani tytułów.';

  @override
  String get achievementsAppearanceFailed =>
      'Nie udało się zmienić wyglądu profilu.';

  @override
  String get achievementsPowerUps => 'Wzmocnienia';

  @override
  String get achievementsStats => 'Statystyki';

  @override
  String get achievementsStatsSubtitle => 'Twoje rekordy i statystyki serwera';

  @override
  String get achievementsStatsWatched => 'Obejrzane';

  @override
  String get achievementsStatsBests => 'Rekordy';

  @override
  String get achievementsStatsHabits => 'Nawyki';

  @override
  String get achievementsStatsVariety => 'Różnorodność';

  @override
  String get achievementsStatsServer => 'Ten serwer';

  @override
  String get achievementsStatsClock => 'Kiedy oglądasz';

  @override
  String get achievementsStatItems => 'Obejrzane pozycje';

  @override
  String get achievementsStatMovies => 'Obejrzane filmy';

  @override
  String get achievementsStatSeries => 'Ukończone seriale';

  @override
  String get achievementsStatHours => 'Godziny oglądania';

  @override
  String get achievementsStatDays => 'Dni oglądania';

  @override
  String get achievementsStatRewatches => 'Ponowne odtworzenia';

  @override
  String get achievementsStatBestWatchStreak => 'Najlepsza seria oglądania';

  @override
  String get achievementsStatBestLoginStreak => 'Najlepsza seria logowań';

  @override
  String get achievementsStatMostEpisodes => 'Najwięcej odcinków w ciągu dnia';

  @override
  String get achievementsStatMostMovies => 'Najwięcej filmów w ciągu dnia';

  @override
  String get achievementsStatLongestItem => 'Najdłuższa pojedyncza pozycja';

  @override
  String get achievementsStatBestCombo => 'Najlepsze combo';

  @override
  String get achievementsStatLateNight => 'Sesje późną nocą';

  @override
  String get achievementsStatEarlyMorning => 'Sesje wcześnie rano';

  @override
  String get achievementsStatWeekend => 'Sesje weekendowe';

  @override
  String get achievementsStatDaysSignedIn => 'Dni z logowaniem';

  @override
  String get achievementsStatLibraries => 'Odwiedzone biblioteki';

  @override
  String get achievementsStatGenres => 'Obejrzane gatunki';

  @override
  String get achievementsStatDecades => 'Obejrzane dekady';

  @override
  String get achievementsStatCountries => 'Obejrzane kraje';

  @override
  String get achievementsStatLanguages => 'Obejrzane języki';

  @override
  String get achievementsStatUsers => 'Użytkownicy';

  @override
  String get achievementsStatBadgesUnlocked => 'Odblokowane odznaki';

  @override
  String get achievementsStatScoreEarned => 'Zdobyte punkty';

  @override
  String get achievementsStatCommonBadge => 'Najpopularniejsza odznaka';

  @override
  String get achievementsActivity => 'Aktywność';

  @override
  String get achievementsActivitySubtitle => 'Ostatnio odblokowane na serwerze';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user odblokował(a) $badge';
  }

  @override
  String get achievementsShop => 'Sklep';

  @override
  String get achievementsShopSubtitle =>
      'Wydawaj punkty na dodatkowe wzmocnienia';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty =>
      'Obecnie nic nie jest dostępne w sprzedaży.';

  @override
  String get achievementsBuyConfirm => 'Kupić?';

  @override
  String get achievementsBuyConfirmBody =>
      'Koszt zostanie odjęty bezpośrednio od dostępnych punktów.';

  @override
  String get achievementsBuyFailed => 'Nie udało się dokonać zakupu.';

  @override
  String get achievementsScoreBank => 'Dostępne punkty';

  @override
  String get achievementsBoost => 'Premia XP';

  @override
  String get achievementsBoostBody =>
      'Podwaja zdobywane punkty przez godzinę. Ponowne użycie uruchamia godzinę od początku.';

  @override
  String get achievementsDoubleCredit => 'Podwójne zaliczenie';

  @override
  String get achievementsDoubleCreditBody =>
      'Następna ukończona treść liczy się podwójnie do postępu odznak.';

  @override
  String get achievementsStreakFreeze => 'Ochrona serii';

  @override
  String get achievementsStreakFreezeBody =>
      'Chroni serię przez jeden pominięty dzień. Możesz przechowywać tylko jedną ochronę.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posiadasz $count',
      many: 'Posiadasz $count',
      few: 'Posiadasz $count',
      one: 'Posiadasz $count',
      zero: 'Brak',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Aktywne teraz';

  @override
  String get achievementsUsePowerUp => 'Użyć tego wzmocnienia?';

  @override
  String get achievementsUsePowerUpBody =>
      'Zostanie zużyte natychmiast po potwierdzeniu.';

  @override
  String get achievementsPowerUpFailed =>
      'Nie udało się użyć tego wzmocnienia.';

  @override
  String get achievementsHours => 'Godziny';

  @override
  String get achievementsStreak => 'Seria';

  @override
  String get achievementsPeriodWeek => 'Tydzień';

  @override
  String get achievementsPeriodMonth => 'Miesiąc';

  @override
  String get achievementsPeriodYear => 'Rok';

  @override
  String achievementsDaysWatched(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia oglądania',
      many: '$count dni oglądania',
      few: '$count dni oglądania',
      one: '$count dzień oglądania',
    );
    return '$_temp0';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Zdobyte odznaki: $count';
  }

  @override
  String get achievementsTopDirectors => 'Najczęściej oglądani reżyserzy';

  @override
  String get achievementsTopActors => 'Najczęściej oglądani aktorzy';

  @override
  String get achievementsLoadFailed =>
      'Nie udało się wczytać Twoich osiągnięć.';

  @override
  String get friends => 'Znajomi';

  @override
  String get friendsSubtitle =>
      'Zobacz kto jest dostępny i rozmawiaj z osobami na tym serwerze';

  @override
  String get friendsShowButton => 'Pokaż przycisk „Znajomi”';

  @override
  String get friendsShowButtonSubtitle =>
      'Znajomi i czat z wtyczki Odznaki osiągnięć';

  @override
  String get friendsMessages => 'Wiadomości';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanych wiadomości',
      many: '$count nieprzeczytanych wiadomości',
      few: '$count nieprzeczytane wiadomości',
      one: '$count nieprzeczytana wiadomość',
      zero: 'Brak nieprzeczytanych wiadomości',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Zaproszenia do znajomych';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count czeka na Ciebie',
      many: '$count czeka na Ciebie',
      few: '$count czekają na Ciebie',
      one: '$count czeka na Ciebie',
      zero: 'Brak oczekujących',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Dodaj znajomych';

  @override
  String get friendsAddSubtitle => 'Znajdź osoby na tym serwerze';

  @override
  String get friendsPrivacy => 'Prywatność';

  @override
  String get friendsPrivacySubtitle => 'Co mogą zobaczyć znajomi';

  @override
  String get friendsOnline => 'Dostępny';

  @override
  String get friendsOffline => 'Niedostępny';

  @override
  String get friendsNone =>
      'Nie masz jeszcze znajomych. Dodaj osoby z tego serwera, aby zobaczyć je w tym miejscu.';

  @override
  String friendsWatching(String title) {
    return 'Ogląda: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Ostatnio obejrzano $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Ostatnio widziano $time';
  }

  @override
  String get friendsLoadFailed =>
      'Nie udało się załadować zawartości. Sprawdź połączenie z siecią i spróbuj ponownie.';

  @override
  String get friendsActionFailed =>
      'Wystąpił błąd. Spróbuj ponownie za chwilę.';

  @override
  String get friendsIncoming => 'Czeka na Ciebie';

  @override
  String get friendsOutgoing => 'Wysłane przez Ciebie';

  @override
  String get friendsNoRequests => 'Brak zaproszeń do znajomych.';

  @override
  String get friendsAccept => 'Akceptuj';

  @override
  String get friendsDecline => 'Odrzuć';

  @override
  String get friendsCancelRequest => 'Anuluj prośbę';

  @override
  String friendsRequestFrom(String name) {
    return '$name chce dodać Cię do znajomych';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Cofnąć zaproszenie wysłane do $name?';
  }

  @override
  String get friendsSearchHint => 'Szukaj osób';

  @override
  String get friendsNoMatches => 'Nie znaleziono nikogo o tej nazwie.';

  @override
  String friendsRequestSent(String name) {
    return 'Wysłano zaproszenie do $name';
  }

  @override
  String get friendsSendRequest => 'Dodaj do znajomych';

  @override
  String get friendsSendMessage => 'Wyślij wiadomość';

  @override
  String friendsOpenItem(String title) {
    return 'Otwórz $title';
  }

  @override
  String get friendsRemove => 'Usuń znajomego';

  @override
  String friendsRemoveBody(String name) {
    return 'Usunąć $name ze znajomych? Możesz dodać tę osobę ponownie później.';
  }

  @override
  String get friendsBlock => 'Zablokuj';

  @override
  String get friendsUnblock => 'Odblokuj';

  @override
  String friendsBlockBody(String name) {
    return 'Zablokować $name? Żadne z was nie będzie mogło wysyłać do siebie bezpośrednich wiadomości. Wspólne czaty grupowe pozostaną otwarte.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Odblokować $name?';
  }

  @override
  String get friendsBlocked => 'Zablokowani użytkownicy';

  @override
  String friendsProfileHidden(String name) {
    return 'Profil użytkownika $name jest prywatny.';
  }

  @override
  String get friendsAppearOffline => 'Niewidoczny';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Znajomi zawsze widzą Twój status jako niedostępny';

  @override
  String get friendsHideNowPlaying => 'Ukryj to co oglądam';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Znajomi nadal widzą Twój status jako dostępny, ale nie widzą odtwarzanych treści';

  @override
  String get friendsHideLastWatched => 'Ukryj ostatnio oglądane';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Znajomi nie zobaczą ostatnio oglądanych treści gdy jesteś niedostępny';

  @override
  String get friendsMessageNotifications => 'Powiadomienia wiadomości';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Wyświetlaj baner gdy znajomy napisze wiadomość';

  @override
  String get friendsMuteDuringPlayback => 'Wycisz podczas odtwarzania';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Brak banerów z wiadomościami podczas odtwarzania wideo lub gry';

  @override
  String get friendsSaveFailed => 'Nie udało się zapisać ustawień.';

  @override
  String get chatNew => 'Nowa wiadomość';

  @override
  String get chatNewSubtitle => 'Rozpocznij czat ze znajomym';

  @override
  String get chatNewGroup => 'Nowa grupa';

  @override
  String get chatNewGroupSubtitle => 'Czatuj z kilkoma znajomymi jednocześnie';

  @override
  String get chatNone => 'Brak wiadomości.';

  @override
  String get chatYou => 'Ty';

  @override
  String chatYouSaid(String text) {
    return 'Ty: $text';
  }

  @override
  String get chatPhoto => 'Zdjęcie';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Szukaj emoji';

  @override
  String get chatNoRecentEmoji => 'Brak ostatnich emoji';

  @override
  String get chatViewPhoto => 'Wyświetl zdjęcie';

  @override
  String get chatHint => 'Napisz wiadomość';

  @override
  String get chatAttach => 'Wyślij zdjęcie';

  @override
  String get chatEdited => 'edytowano';

  @override
  String get chatSeen => 'Wyświetlono';

  @override
  String get chatSent => 'Wysłano';

  @override
  String get chatEditing => 'Edycja wiadomości';

  @override
  String get chatMessageOptions => 'Opcje wiadomości';

  @override
  String get chatDeleteBody => 'Usunąć tę wiadomość dla wszystkich?';

  @override
  String get chatClear => 'Wyczyść czat';

  @override
  String get chatClearBody =>
      'Usunąć wszystkie wiadomości z tego czatu dla wszystkich?';

  @override
  String get chatGroupInfo => 'Informacje o grupie';

  @override
  String get chatGroupName => 'Nazwa grupy';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członków',
      many: '$count członków',
      few: '$count członków',
      one: '1 członek',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Właściciel';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Zrób adminem';

  @override
  String get chatRemoveAdmin => 'Usuń admina';

  @override
  String get chatRemoveMember => 'Usuń z grupy';

  @override
  String get chatAddMember => 'Dodaj osoby';

  @override
  String get chatNobodyToAdd => 'Brak osób do dodania.';

  @override
  String get chatLeave => 'Wyjdź z grupy';

  @override
  String get chatLeaveBody =>
      'Opuścić tę grupę? Aby wrócić, ktoś musi dodać Cię ponownie.';

  @override
  String get chatCreate => 'Stwórz grupę';

  @override
  String get chatPickMembers => 'Wybierz co najmniej dwóch znajomych';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nowa wiadomość od $name';
  }

  @override
  String get chatImageTooLarge => 'Ten obraz ma ponad 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Można wysyłać obrazy tylko w formatach PNG, JPEG, GIF i WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Wbudowana przeglądarka jest niedostępna na tej platformie.';

  @override
  String get adminRestartServerConfirmation =>
      'Czy na pewno chcesz ponownie uruchomić serwer?';

  @override
  String get adminShutdownServerConfirmation =>
      'Czy na pewno chcesz wyłączyć serwer? Trzeba będzie uruchomić go ręcznie.';

  @override
  String get internal => 'Wewnętrzny';

  @override
  String get idle => 'Bezczynny';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nie znaleziono użytkowników';

  @override
  String get adminNoUsersMatchSearch =>
      'Żaden użytkownik nie pasuje do wyszukiwania';

  @override
  String get adminNoDevicesFound => 'Nie znaleziono urządzeń';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Żadne urządzenie nie pasuje do bieżących filtrów';

  @override
  String get remoteAccess => 'Dostęp zdalny';

  @override
  String get localOnly => 'Tylko lokalnie';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nie udało się wczytać statystyk materiałów';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Łączne statystyki ze wszystkich bibliotek.';

  @override
  String get analyticsTopArtists => 'Najpopularniejsi wykonawcy';

  @override
  String get analyticsTopAuthors => 'Najpopularniejsi autorzy';

  @override
  String get analyticsTopContributors => 'Główni współtwórcy';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteki',
      many: '$count bibliotek',
      few: '$count biblioteki',
      one: '$count biblioteka',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Brak zindeksowanych danych o materiałach dla tego wyboru.';

  @override
  String get analyticsLibraryDetails => 'Szczegóły biblioteki';

  @override
  String get analyticsLibraryBreakdown => 'Podział bibliotek';

  @override
  String get analyticsNoLibrariesAvailable => 'Brak dostępnych bibliotek.';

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
  String get adminServerAdministrationTitle => 'Administracja serwerem';

  @override
  String get adminServerPathData => 'Dane';

  @override
  String get adminServerPathImageCache => 'Pamięć podręczna obrazów';

  @override
  String get adminServerPathCache => 'Pamięć podręczna';

  @override
  String get adminServerPathLogs => 'Dzienniki';

  @override
  String get adminServerPathMetadata => 'Metadane';

  @override
  String get adminServerPathTranscode => 'Transkodowanie';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ten serwer nie zwrócił żadnych ścieżek.';

  @override
  String adminPercentUsed(int percent) {
    return 'Wykorzystano $percent%';
  }

  @override
  String get userActivity => 'Aktywność użytkowników';

  @override
  String get systemEvents => 'Zdarzenia systemowe';

  @override
  String get needsAttention => 'Wymaga uwagi';

  @override
  String get homeVideos => 'Filmy domowe';

  @override
  String get mixedContent => 'Treści mieszane';

  @override
  String get homeVideosAndPhotos => 'Filmy domowe i zdjęcia';

  @override
  String get mixedMoviesAndShows => 'Filmy i seriale (mieszane)';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nie znaleziono nagrań';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Nie znaleziono stron z obrazami w archiwum .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Błąd wbudowanego renderera ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Błąd renderera EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Brak lokalnego pliku do odczytu: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status podczas otwierania danych książki z $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Brak dostępnego źródła do odczytu książki';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nieobsługiwany format archiwum komiksu: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Wtyczka do wypakowywania CBR jest niedostępna na tej platformie.';

  @override
  String get failedToExtractCbrArchive =>
      'Nie udało się wypakować archiwum .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Wypakowywanie CB7 jest niedostępne na tej platformie.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Wtyczka do wypakowywania CB7 jest niedostępna na tej platformie.';

  @override
  String get autoHdrSwitching => 'Automatyczne przełączanie HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatycznie włączaj HDR przy odtwarzaniu wideo HDR i przywracaj tryb wyświetlania po wyjściu.';

  @override
  String get whenFullscreen => 'Na pełnym ekranie';

  @override
  String get changeArtwork => 'Zmień grafikę';

  @override
  String get missing => 'Brak';

  @override
  String get clearAllArtworkButton => 'Usunąć wszystkie grafiki?';

  @override
  String get clearAllArtworkWarning =>
      'Czy na pewno chcesz usunąć wszystkie pobrane grafiki?';

  @override
  String get confirmClear => 'Potwierdź usunięcie';

  @override
  String confirmClearMessage(String itemType) {
    return 'Czy na pewno chcesz usunąć $itemType?';
  }

  @override
  String get uploadButton => 'Prześlij';

  @override
  String get resolutionLabel => 'Rozdzielczość: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Pokazuj tylko grafikę w języku interfejsu';

  @override
  String get confirmClearAll => 'Potwierdź usunięcie wszystkich grafik';

  @override
  String get imageUploadSuccess => 'Pomyślnie przesłano obraz!';

  @override
  String imageUploadFailed(String error) {
    return 'Nie udało się przesłać obrazu: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nie udało się ustawić obrazu: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nie udało się usunąć obrazu: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nie udało się usunąć wszystkich grafik: $error';
  }

  @override
  String get yes => 'Tak';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Tła';

  @override
  String get bannerCategory => 'Baner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniatura';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika płyty';

  @override
  String get screenshotCategory => 'Zrzut ekranu';

  @override
  String get boxCoverCategory => 'Okładka pudełka';

  @override
  String get boxRearCoverCategory => 'Tylna okładka pudełka';

  @override
  String get menuArtCategory => 'Grafika menu';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'tło';

  @override
  String get confirmItemBanner => 'baner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniatura';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika płyty';

  @override
  String get confirmItemScreenshot => 'zrzut ekranu';

  @override
  String get confirmItemBoxCover => 'okładka pudełka';

  @override
  String get confirmItemBoxRearCover => 'tylna okładka pudełka';

  @override
  String get confirmItemMenuArt => 'grafika menu';

  @override
  String get resolutionAll => 'Wszystkie';

  @override
  String get resolutionHigh => 'Wysoka (1080p+)';

  @override
  String get resolutionMedium => 'Średnia (720p)';

  @override
  String get resolutionLow => 'Niska (<720p)';

  @override
  String get sources => 'Źródła';

  @override
  String get audiobookChapters => 'Rozdziały';

  @override
  String get audiobookBookmarks => 'Zakładki';

  @override
  String get audiobookNotes => 'Notatki';

  @override
  String get audiobookQueue => 'Kolejka';

  @override
  String get audiobookTimeline => 'Oś czasu';

  @override
  String get audiobookTimelineEmpty => 'Oś czasu jest pusta';

  @override
  String get audiobookFocusedTimeline => 'Aktywna oś czasu';

  @override
  String get audiobookFullTimeline => 'Pełna oś czasu';

  @override
  String get audiobookExportBookmarks => 'Eksportuj zakładki';

  @override
  String get audiobookExportNotes => 'Eksportuj notatki';

  @override
  String get audiobookExportAll => 'Eksportuj wszystko';

  @override
  String audiobookExportSuccess(String path) {
    return 'Wyeksportowano do $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksport nie powiódł się: $error';
  }

  @override
  String get audiobookLyrics => 'Tekst';

  @override
  String get audiobookAddBookmark => 'Dodaj zakładkę';

  @override
  String get audiobookAddNote => 'Dodaj notatkę';

  @override
  String get audiobookEditNote => 'Edytuj notatkę';

  @override
  String get audiobookNoteHint => 'Dodaj notatkę do tego miejsca';

  @override
  String get audiobookSleepTimer => 'Wyłącznik czasowy';

  @override
  String get audiobookSleepOff => 'Wyłączony';

  @override
  String get audiobookSleepEndOfChapter => 'Koniec rozdziału';

  @override
  String get audiobookSleepCustom => 'Własny';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Pozostało $remaining';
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
  String get audiobookPlaybackSpeed => 'Prędkość odtwarzania';

  @override
  String get audiobookRemainingTime => 'Pozostało';

  @override
  String get audiobookElapsedTime => 'Upłynęło';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Cofnij o $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Przewiń do przodu o $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Poprzedni rozdział';

  @override
  String get audiobookNextChapter => 'Następny rozdział';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Rozdział $current z $total';
  }

  @override
  String get audiobookNoChapters => 'Brak rozdziałów';

  @override
  String get audiobookNoBookmarks => 'Brak zakładek';

  @override
  String get audiobookNoNotes => 'Brak notatek';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Dodano zakładkę w $position';
  }

  @override
  String get audiobookSpeedReset => 'Przywróć 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Zapisz';

  @override
  String get audiobookCancel => 'Anuluj';

  @override
  String get audiobookDelete => 'Usuń';

  @override
  String get subtitlePreferencesDescription =>
      'Zmień tryby napisów, domyślne języki, wygląd i opcje renderowania.';

  @override
  String get subtitleRendering => 'Renderowanie napisów';

  @override
  String get displayOptions => 'Opcje wyświetlania';

  @override
  String get releaseDateAscending => 'Data premiery (rosnąco)';

  @override
  String get releaseDateDescending => 'Data premiery (malejąco)';

  @override
  String get groupContributions => 'Grupowanie udziałów';

  @override
  String get groupMultipleRoles => 'Grupuj wiele ról';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Ostrzeżenie dotyczące zapisu w bibliotece';

  @override
  String get libraryWriteAccessHowToFix => 'Jak to naprawić:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Nadaj użytkownikowi usługi Jellyfin (np. jellyfin lub PUID/PGID w Dockerze) uprawnienia do zapisu w folderach biblioteki multimediów na serwerze.\n\n2. Albo przejdź do panelu Jellyfin -> Biblioteki, edytuj tę bibliotekę i wyłącz opcję „Zapisuj grafiki w folderach multimediów”, aby przechowywać grafiki w wewnętrznej bazie danych Jellyfin.';

  @override
  String get dismiss => 'Zamknij';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Twoja biblioteka \"$libraryName\" jest skonfigurowana tak, aby zapisywać grafiki bezpośrednio w folderach multimediów (opcja „Zapisuj grafiki w folderach multimediów” jest włączona). Jellyfin sprawdził jednak dostęp do zapisu i nie ma uprawnień do zapisywania plików w tym katalogu:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Wygląda na to, że Jellyfin nie zdołał zaktualizować grafiki. Twoja biblioteka jest skonfigurowana tak, aby zapisywać grafiki bezpośrednio w folderach multimediów (opcja „Zapisuj grafiki w folderach multimediów” jest włączona). Ten błąd zwykle występuje, gdy proces serwera Jellyfin nie ma uprawnień do zapisu plików w Twoich katalogach multimediów.';

  @override
  String get replay => 'Odtwórz ponownie';

  @override
  String get fileInformation => 'Informacje o pliku';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Rozmiar: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Data dodania: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Pokaż wszystkie ścieżki audio ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Pokaż wszystkie ścieżki napisów ($count)';
  }

  @override
  String get checkingDirectPlay => 'Sprawdzanie obsługi Direct Play...';

  @override
  String get directPlayCapabilityLabel => 'Obsługa Direct Play: ';

  @override
  String get forced => 'Wymuszone';

  @override
  String get transcodeContainerNotSupported =>
      'Format kontenera nie jest obsługiwany przez odtwarzacz.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Kodek wideo nie jest obsługiwany.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Kodek audio nie jest obsługiwany.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Format napisów nie jest obsługiwany (wymaga wtopienia w obraz).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profil audio nie jest obsługiwany.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profil wideo nie jest obsługiwany.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Poziom wideo nie jest obsługiwany.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Rozdzielczość wideo nie jest obsługiwana przez to urządzenie.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Głębia bitowa wideo nie jest obsługiwana.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Liczba klatek na sekundę nie jest obsługiwana.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitrate pliku przekracza limit streamingu odtwarzacza.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitrate wideo przekracza limit streamingu.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitrate dźwięku przekracza limit streamingu.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Liczba kanałów audio nie jest obsługiwana.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Kodek audio ($codec) nie jest obsługiwany bezpośrednio.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Wskazówka: jeśli amplituner lub soundbar obsługuje $codec, włącz „Przekazywanie dźwięku” w ustawieniach dźwięku.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Liczba kanałów audio ($channels) przekracza limit odtwarzacza.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Wskazówka: dostosuj „Maksymalną liczbę kanałów audio” lub miksowanie dźwięku wielokanałowego do stereo w ustawieniach dźwięku.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Napisy ASS/SSA wymagają transkodowania, ponieważ Direct Play jest wyłączone.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Wskazówka: włącz „ASS/SSA Direct Play” w ustawieniach odtwarzania, aby odtwarzać bezpośrednio bez transkodowania.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Napisy PGS wymagają transkodowania, ponieważ Direct Play jest wyłączone.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Wskazówka: włącz „PGS Direct Play” w ustawieniach odtwarzania, aby odtwarzać bezpośrednio bez transkodowania.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Format napisów ($codec) nie jest obsługiwany bezpośrednio i napisy muszą zostać wtopione w obraz.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Bitrate pliku ($fileBitrate) przekracza skonfigurowany limit streamingu ($maxBitrate).';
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
      'Wskazówka: zwiększ „Maksymalny bitrate” w ustawieniach odtwarzania, aby umożliwić bezpośredni streaming.';

  @override
  String get transcodeResolutionHint =>
      'Wskazówka: zwiększ „Maksymalną rozdzielczość” w ustawieniach odtwarzania, aby umożliwić bezpośredni streaming.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Zakres dynamiczny wideo (np. Dolby Vision / HDR) nie jest obsługiwany przez ten wyświetlacz.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Direct Play warstwy rozszerzającej Dolby Vision Profile 7 jest wyłączone.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Wskazówka: włącz „Dolby Vision Profile 7 Direct Play” w ustawieniach odtwarzania, jeśli wyświetlacz je obsługuje.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Zgodnie z ustawieniami użytkownika dla trybu zapasowego Dolby Vision preferowane jest transkodowanie.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Wskazówka: ustaw „Tryb zapasowy Dolby Vision” na „Odtwarzaj jako HDR10” w ustawieniach odtwarzania, aby uniknąć transkodowania.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Podłączony wyświetlacz nie zgłasza obsługi HDR ani Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Podłączony wyświetlacz nie obsługuje HDR10 wymaganego dla trybu zapasowego Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Częstotliwość próbkowania dźwięku nie jest obsługiwana.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Głębia bitowa dźwięku nie jest obsługiwana.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Liczba klatek referencyjnych wideo przekracza limit odtwarzacza.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Wideo anamorficzne nie jest obsługiwane.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Wideo z przeplotem nie jest obsługiwane.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Dodatkowy strumień audio wymaga transkodowania.';

  @override
  String get transcodeDirectPlayError =>
      'Direct Play nie jest obsługiwane dla tego formatu materiału.';

  @override
  String get sortServerOrder => 'Server Order';

  @override
  String get sortAlphabetical => 'Alfabetycznie';

  @override
  String get sortReleaseAscending => 'Kolejność wydania (rosnąco)';

  @override
  String get sortReleaseDescending => 'Kolejność wydania (malejąco)';

  @override
  String get sortCustomDragDrop => 'Własna (przeciągnij i upuść)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Opcje sortowania playlisty';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Resetuj sortowanie';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Obejrzyj ponownie S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Obejrzyj ponownie playlistę';

  @override
  String get noSubtitlesFound => 'Nie znaleziono napisów.';

  @override
  String get adminControls => 'Ustawienia administratora';

  @override
  String get impellerRendering => 'Silnik renderowania (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller to nowoczesny renderer GPU we Flutterze, zapewniający płynniejsze animacje i mniej zacięć. Na niektórych przystawkach TV i starszych GPU może powodować błędy obrazu lub czarny ekran — wtedy wyłącz tę opcję. Tryb automatyczny wybiera najlepsze ustawienie dla Twojego urządzenia. Uruchom Moonfin ponownie, aby zastosować zmiany.';

  @override
  String get impellerAuto => 'Automatyczny';

  @override
  String get impellerOn => 'Włączony';

  @override
  String get impellerOff => 'Wyłączony';

  @override
  String get impellerRestartTitle => 'Wymagane ponowne uruchomienie';

  @override
  String get impellerRestartMessage =>
      'Moonfin musi zostać uruchomiony ponownie, aby zmienić silnik renderowania. Zamknij teraz aplikację, a następnie otwórz ją ponownie, aby zastosować zmiany.';

  @override
  String get impellerCloseNow => 'Zamknij aplikację teraz';

  @override
  String get adminRefreshLibrary => 'Odśwież bibliotekę';

  @override
  String get adminRefreshAllLibraries => 'Odśwież wszystkie biblioteki';

  @override
  String get adminRepoSortDateOldest => 'Data dodania (od najstarszych)';

  @override
  String get adminRepoSortDateNewest => 'Data dodania (od najnowszych)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetycznie (od A do Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetycznie (od Z do A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Wczytywanie statystyk serwera... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Jak w źródle';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmów';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 seriali';

  @override
  String get imdbMostPopularMovies => 'Najpopularniejsze filmy IMDb';

  @override
  String get imdbMostPopularTvShows => 'Najpopularniejsze seriale IMDb';

  @override
  String get imdbLowestRatedMovies => 'Najniżej oceniane filmy IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb Najwyżej oceniane filmy anglojęzyczne';

  @override
  String get addToWatchlist => 'Dodaj do „Do obejrzenia”';

  @override
  String get removeFromWatchlist => 'Usuń z „Do obejrzenia”';

  @override
  String get watchlistUpdateFailed =>
      'Nie udało się zaktualizować „Do obejrzenia”';

  @override
  String get adminSearchParameters => 'Parametry wyszukiwania';

  @override
  String get adminCurrentMetadata => 'Bieżące metadane';

  @override
  String get adminLabelYear => 'Rok';

  @override
  String get adminReplaceImages => 'Zastąp istniejące obrazy';

  @override
  String get adminBackToSearch => 'Wróć do kryteriów wyszukiwania';

  @override
  String get grouping => 'Grupowanie';

  @override
  String get groupByType => 'Grupuj według typu';

  @override
  String get playlistTypes => 'Typy playlist';

  @override
  String get playlistTypeVideo => 'Wideo';

  @override
  String get playlistTypeMusicVideo => 'Teledysk';

  @override
  String get playlistTypeAudio => 'Audio (muzyka)';

  @override
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Książka';

  @override
  String get playlistTypePhoto => 'Zdjęcie';

  @override
  String get playlistTypeMixed => 'Mieszane';

  @override
  String get videoPlaylistsSection => 'Playlisty wideo';

  @override
  String get musicVideoPlaylistsSection => 'Playlisty teledysków';

  @override
  String get audioPlaylistsSection => 'Playlisty audio';

  @override
  String get audiobookPlaylistsSection => 'Playlisty audiobooków';

  @override
  String get bookPlaylistsSection => 'Playlisty książek';

  @override
  String get photoPlaylistsSection => 'Playlisty zdjęć';

  @override
  String get mixedPlaylistsSection => 'Playlisty mieszane';

  @override
  String get currentTime => 'Aktualna godzina';

  @override
  String get playbackTimeDisplay => 'Czas przy pasku postępu';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Wybierz, jakie oznaczenia czasu mają być wyświetlane przy pasku postępu odtwarzania.';

  @override
  String get playbackTimeTotal => 'Całkowity czas trwania';

  @override
  String get playbackTimeRemaining => 'Pozostały czas';

  @override
  String get playbackTimeEndsAt => 'Koniec o';

  @override
  String get playbackTimeElapsed => 'Czas od początku';

  @override
  String get playbackTimeVideoSection => 'Odtwarzacz wideo';

  @override
  String get playbackTimeMusicSection => 'Odtwarzacz muzyki';

  @override
  String get playbackTimeSlotDescription =>
      'Wybierz, co ma być tutaj wyświetlane, lub ukryj tę pozycję.';

  @override
  String get playbackTimeAboveBarLeft => 'Nad paskiem, po lewej';

  @override
  String get playbackTimeAboveBarCenter => 'Nad paskiem, na środku';

  @override
  String get playbackTimeAboveBarRight => 'Nad paskiem, po prawej';

  @override
  String get playbackTimeBelowBarLeft => 'Pod paskiem, po lewej';

  @override
  String get playbackTimeBelowBarCenter => 'Pod paskiem, na środku';

  @override
  String get playbackTimeBelowBarRight => 'Pod paskiem, po prawej';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Wybierz, co ma być wyświetlane po prawej stronie paska postępu muzyki.';

  @override
  String get groupByTitle => 'Grupuj według';

  @override
  String get groupByDecade => 'Dekada (rok)';

  @override
  String get groupByParentalRating => 'Klasyfikacja wiekowa';

  @override
  String get groupByStudio => 'Wytwórnia';

  @override
  String get showAlphabeticalFilters => 'Pokaż alfabet';

  @override
  String get libraryFolderView => 'Folder View';

  @override
  String get personalRatingStyle => 'Styl ocen użytkownika';

  @override
  String get personalRatingThumbs => 'Lubię / Nie lubię';

  @override
  String get personalRatingStars => '5 gwiazdek';

  @override
  String get personalRatingNumeric => 'Skala 10-punktowa';

  @override
  String get personalRatingIntervals => 'Rating Intervals';

  @override
  String get personalRatingIntervalWhole => 'Whole (1)';

  @override
  String get personalRatingIntervalHalf => 'Half (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Quarter (0.25)';

  @override
  String get rate => 'Oceń';

  @override
  String get like => 'Lubię';

  @override
  String get dislike => 'Nie lubię';

  @override
  String get personalRatingClear => 'Usuń ocenę';

  @override
  String get personalRatingRated => 'Oceniono';

  @override
  String get personalRatingMine => 'Moja ocena';

  @override
  String get personalRatingSaveFailed => 'Nie udało się zapisać oceny';

  @override
  String get increase => 'Zwiększ';

  @override
  String get decrease => 'Zmniejsz';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'W trakcie';

  @override
  String get filterUnreleased => 'Przed premierą';

  @override
  String get filterTrailers => 'Zwiastuny';

  @override
  String get filterExtras => 'Materiały dodatkowe';

  @override
  String get filterThemeSongs => 'Utwory motywu';

  @override
  String get filterThemeVideos => 'Wideo motywu';

  @override
  String get source => 'Źródło';

  @override
  String get years => 'Lata';

  @override
  String get audioLanguage => 'Język audio';

  @override
  String get subtitleLanguage => 'Język napisów';

  @override
  String get clearFilters => 'Wyczyść filtry';

  @override
  String get seerrShortcutsRow => 'Przeglądaj Seerr';

  @override
  String get seerrReleased => 'Data premiery';

  @override
  String get seerrMinRating => 'Minimalna ocena';

  @override
  String get seerrMinVotes => 'Minimalna liczba głosów';

  @override
  String get seerrOriginalLanguage => 'Język oryginalny';

  @override
  String get seerrRuntime => 'Czas trwania';

  @override
  String get subtitleHdrSeparate => 'Osobny styl HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Biel jest w HDR znacznie jaśniejsza niż w SDR, dlatego ciemniejszy styl pomaga ograniczyć oślepiający efekt';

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
  String get scrollSensitivity => 'Czułość przewijania';

  @override
  String get scrollSensitivitySubtitle =>
      'Odległość przewijania jednym skokiem kółka myszy';

  @override
  String get mediaDetailsAndSpoilers => 'Szczegóły materiałów i spoilery';

  @override
  String get openTrailersExternally =>
      'Otwieraj zwiastuny w zewnętrznej aplikacji';

  @override
  String get openTrailersExternallySubtitle =>
      'Otwieraj zwiastuny w aplikacji YouTube lub przeglądarce zamiast we wbudowanym odtwarzaczu';

  @override
  String get hideDetailsMediaDescription => 'Ukryj opis';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Ukryj opis filmu lub odcinka.';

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
  String get detailUseSeriesThumbnails => 'Używaj miniatur serialu';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Zastąp wszystkie miniatury na klasycznym ekranie szczegółów miniaturą serialu';

  @override
  String get minimalistEpisodeDetails => 'Minimalist Episode Details';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Show each episode\'s description, runtime and progress on Minimalist\'s episode cards.';

  @override
  String get hideHomeMediaDescription => 'Ukryj opis';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Ukryj opis filmu lub odcinka.';

  @override
  String get hideHomeWatchProgress => 'Hide Watch Progress';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Hide the progress bar on posters you\'ve started watching.';

  @override
  String get hideHomeUnwatchedCount => 'Ukryj licznik nieobejrzanych';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Hide the badge showing how many episodes are left to watch.';

  @override
  String get continueWatchingAndNextUpHeader => 'Oglądaj dalej i Następne';

  @override
  String get setupSkip => 'Pomiń konfigurację';

  @override
  String get setupNavbarQuestion => 'Gdzie ma znajdować się nawigacja?';

  @override
  String get setupMediaBarQuestion =>
      'Jak ma wyglądać górna część ekranu głównego?';

  @override
  String get setupHomeRowsQuestion =>
      'Jak mają wyglądać sekcje ekranu głównego?';

  @override
  String get setupDetailQuestion =>
      'Jak ma wyglądać film lub serial po jego otwarciu?';

  @override
  String get setupTourQuestion =>
      'Gotowe. Zobacz, co jeszcze znajdziesz w Moonfin.';

  @override
  String get setupPlaybackLanguages => 'Języki odtwarzania';

  @override
  String get setupOptional => 'Opcjonalne';

  @override
  String get setupStyleClassic => 'Klasyczny';

  @override
  String get setupStyleModern => 'Nowoczesny';

  @override
  String get setupRowsClassicHint =>
      'Kompaktowy. Więcej sekcji widocznych jednocześnie.';

  @override
  String get setupRowsModernHint => 'Większe karty z tytułami pod spodem.';

  @override
  String get setupRowsCarouselHint =>
      'Posters with a large details panel underneath.';

  @override
  String get setupDetailClassicHint =>
      'Wszystko wyśrodkowane w jednej kolumnie.';

  @override
  String get setupDetailModernHint =>
      'Kinowy układ z zakładkami obsady i materiałów dodatkowych.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Układ z dużą grafiką na pierwszym planie i wyskakującymi kartami obsady oraz materiałów dodatkowych.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Pełny ekran z sekcjami ułożonymi jedna pod drugą zamiast zakładek.';

  @override
  String get setupStyleMinimalist => 'Minimalistyczny';

  @override
  String get setupDetailMinimalistHint =>
      'Grafika, jeden przycisk odtwarzania i odcinki.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'The poster up front, with play under it and the details beside it.';

  @override
  String get setupStylePremiere => 'Premiera';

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
  String get marqueePerson => 'Osoba';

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
  String get marqueeArtist => 'Artysta';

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
  String get setupNavbarStyleQuestion => 'Jak ma wyglądać dolny pasek?';

  @override
  String get setupTopNavbarStyleQuestion => 'How should the top bar look?';

  @override
  String get setupSidebarStyleQuestion => 'How should the sidebar look?';

  @override
  String get setupNavbarStyleDockHint =>
      'Pływający pasek z etykietami pod każdą kartą.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Wyszukiwanie ma osobny przycisk, a pasek zmniejsza się podczas przewijania.';

  @override
  String get setupNavbarStyleStripHint =>
      'Pasek na całą szerokość wzdłuż dolnej krawędzi.';

  @override
  String get setupPickALook => 'Wybierz wygląd';

  @override
  String get setupTourMoreHeader => 'Więcej znajdziesz w Ustawieniach';

  @override
  String get setupTourBulletRequests => 'Prośby Seerr';

  @override
  String get setupTourBulletThemes => 'Własne motywy';

  @override
  String get setupTourBulletDownloads => 'Pobieranie offline';

  @override
  String get setupTourBulletMore => 'I wiele więcej';

  @override
  String setupStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get setupCurrent => 'Aktualny';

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
  String get moonbaseFeatureCalendar => 'Kalendarz nadchodzących premier';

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
  String get runSetupAgain => 'Uruchom konfigurację ponownie';

  @override
  String get serverMessages => 'Wiadomości';

  @override
  String get serverMessagesEmpty => 'Brak wiadomości z serwera';

  @override
  String get serverMessagesMarkAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get serverMessagesShowButton => 'Pokaż przycisk wiadomości';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Dodaje do menu przycisk wiadomości wysyłanych przez administratora serwera';

  @override
  String get showBookDiscoverTab => 'Pokaż odkrywanie w bibliotece książek';

  @override
  String get showBookDiscoverTabDescription =>
      'Przeglądaj tytuły z Open Library i LibriVox w bibliotekach książek i audiobooków';

  @override
  String get bookFoldersAsSeries => 'Treat book folders as series';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Treat folders containing books as series instead of relying on the individual books\' metadata';

  @override
  String get autoDownloadNewEpisodes => 'Automatycznie pobieraj nowe odcinki';

  @override
  String get autoDownloadStop => 'Wyłącz automatyczne pobieranie';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pobiera nowe odcinki, maksymalnie $count nieobejrzanego naraz',
      many: 'Pobiera nowe odcinki, maksymalnie $count nieobejrzanych naraz',
      few: 'Pobiera nowe odcinki, maksymalnie $count nieobejrzane naraz',
      one: 'Pobiera nowe odcinki, maksymalnie 1 nieobejrzany naraz',
      zero: 'Pobiera każdy nowy odcinek',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Włączone • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Wersje transkodowane są pobierane tylko przy otwartej aplikacji Moonfin. Oryginalna jakość może być pobierana również w tle.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Pobierania transkodowanych wersji nie można wznowić po przerwaniu — rozpoczynają się od początku. Pobieranie w oryginalnej jakości można wznowić.';

  @override
  String get autoDownloadForegroundOnly =>
      'Pobieranie tylko przy otwartej aplikacji Moonfin';

  @override
  String get autoDownloadQualityTitle => 'Jakość automatycznego pobierania';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Włączono automatyczne pobieranie dla „$title”';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Wyłączono automatyczne pobieranie dla „$title”';
  }

  @override
  String get smartDownloadsSection => 'Inteligentne pobieranie';

  @override
  String get smartDownloadsEnable => 'Pobieraj kolejne odcinki';

  @override
  String get smartDownloadsEnableDescription =>
      'When you finish an episode on any device, Moonfin downloads the next ones. Episodes it downloads are deleted once watched.';

  @override
  String get smartDownloadsKeepReady => 'Liczba pobranych odcinków';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zachowuje pobrane kolejne $count odcinka',
      many: 'Zachowuje pobrane kolejne $count odcinków',
      few: 'Zachowuje pobrane kolejne $count odcinki',
      one: 'Zachowuje pobrany następny odcinek',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Już pobrane odcinki pozostaną na urządzeniu. Nowa liczba będzie obowiązywać przy kolejnych pobraniach.';

  @override
  String get autoDownloadSection => 'Automatyczne pobieranie';

  @override
  String get autoDownloadEnable => 'Włącz automatyczne pobieranie';

  @override
  String get autoDownloadEnableSubtitle =>
      'Pobiera nowe odcinki obserwowanych seriali. Istniejące odcinki nadal można pobierać ręcznie.';

  @override
  String get autoDownloadKeepUnwatched => 'Zachowuj nieobejrzane odcinki';

  @override
  String get autoDownloadKeepAll => 'Wszystkie';

  @override
  String get autoDownloadDelete => 'Usuwaj pobrane odcinki';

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
  String get autoDownloadDeleteNever => 'Nigdy';

  @override
  String get autoDownloadDeleteImmediately => 'Od razu po obejrzeniu';

  @override
  String get autoDownloadDeleteAfterDay => '1 dzień po obejrzeniu';

  @override
  String get autoDownloadDeleteAfterWeek => '1 tydzień po obejrzeniu';

  @override
  String get autoDownloadBackgroundRefresh => 'Sprawdzaj w tle';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Zezwalaj systemowi na okresowe sprawdzanie nowych odcinków, gdy aplikacja Moonfin jest zamknięta';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Odświeżanie aplikacji w tle jest wyłączone dla Moonfin. Włącz je w Ustawieniach iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Działanie Moonfin w tle jest ograniczone w ustawieniach Androida.';

  @override
  String get autoDownloadCheckNow => 'Sprawdź teraz';

  @override
  String get autoDownloadChecking => 'Sprawdzanie...';

  @override
  String get autoDownloadNeverChecked => 'Jeszcze nie sprawdzono';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued odcinka w kolejce',
      many: '$queued odcinków w kolejce',
      few: '$queued odcinki w kolejce',
      one: '1 odcinek w kolejce',
      zero: 'brak nowych odcinków',
    );
    return 'Ostatnie sprawdzenie $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Ostatnie sprawdzenie $when nie powiodło się: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Obserwowane seriale';

  @override
  String get autoDownloadNoSubscriptions =>
      'Otwórz serial i wybierz „Automatycznie pobieraj nowe odcinki” z menu pobierania';

  @override
  String get autoDownloadRemove => 'Przestań obserwować';

  @override
  String get autoDownloadStorageFull => 'Za mało wolnego miejsca';

  @override
  String get autoDownloadWaitingForWifi => 'Oczekiwanie na Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Pobieranie';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Pobieranie ($done/$total)';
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
      other: 'Pobieranie zakończone',
      one: 'Pobieranie zakończone',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name zapisano do użycia offline';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji zapisano do użycia offline',
      many: '$count pozycji zapisano do użycia offline',
      few: '$count pozycje zapisano do użycia offline',
      one: '$count pozycję zapisano do użycia offline',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odcinka',
      many: '$count odcinków',
      few: '$count odcinki',
      one: '$count odcinek',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Nie udało się pobrać';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Wiadomość z serwera';

  @override
  String get serverMessagesNotificationReceived => 'Odebrano wiadomość';

  @override
  String get downloadStorageLimitReached =>
      'Osiągnięto limit miejsca. Zwolnij miejsce lub zwiększ limit.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Za mało wolnego miejsca: wymagane $needed, dostępne $free';
  }

  @override
  String get autoDownloadStorageFullTitle => 'Za mało miejsca na nowe odcinki';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odcinka czeka na wolne miejsce.',
      many: '$count odcinków czeka na wolne miejsce.',
      few: '$count odcinki czekają na wolne miejsce.',
      one: '$name wymaga $size.',
    );
    return '$_temp0 Zwolnij miejsce lub zwiększ limit pobierania.';
  }

  @override
  String get pageTransitions => 'Przejścia między stronami';

  @override
  String get pageTransitionsSubtitle =>
      'Dostosowuje czas zanikania podczas przechodzenia między stronami';

  @override
  String get navigationSpeed => 'Prędkość nawigacji';

  @override
  String get navigationSpeedSubtitle =>
      'Dostosowuje szybkość przesuwania zaznaczenia między pozycjami i sekcjami';

  @override
  String get modernCardsTransitionSpeed =>
      'Prędkość animacji nowoczesnych kart';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Dostosowuje szybkość animacji rozwijania zaznaczonych nowoczesnych kart';

  @override
  String get animationSpeedExtraSlow => 'Bardzo wolna';

  @override
  String get animationSpeedSlow => 'Wolna';

  @override
  String get animationSpeedMedium => 'Średnia';

  @override
  String get animationSpeedFast => 'Szybka';

  @override
  String get animationSpeedOff => 'Wyłączona';

  @override
  String get pageTransitionFadeNone => 'Bez zanikania';

  @override
  String get pageTransitionFadeShort => 'Krótkie zanikanie';

  @override
  String get pageTransitionFadeMedium => 'Średnie zanikanie';

  @override
  String get pageTransitionFadeLong => 'Długie zanikanie';

  @override
  String get siriRemoteSwipeSensitivity => 'Czułość przesuwania po gładziku';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Określa, jak daleko przesuwa się zaznaczenie po każdym przesunięciu po gładziku Siri Remote';

  @override
  String get appleTvHomeScreen => 'Ekran główny Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Określa, co pojawia się nad ikoną Moonfin na ekranie głównym Apple TV po jej zaznaczeniu. To ustawienie dotyczy tylko tego urządzenia.';

  @override
  String get topShelfLatestMedia => 'Najnowsze multimedia';

  @override
  String get topShelfAppBanner => 'Baner Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Nie zasłaniaj wideo przez Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'W orientacji poziomej obudowa aparatu zasłania jedną krawędź ekranu. Ta opcja odsuwa od niej obraz i ma znaczenie tylko w przypadku materiałów wystarczająco szerokich, aby sięgały aż do tej krawędzi.';

  @override
  String get bottomNavbarStyle => 'Styl dolnego paska';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Split';

  @override
  String get bottomNavbarStyleStrip => 'Strip';

  @override
  String get bottomNavbarTabs => 'Karty dolnego paska';

  @override
  String get bottomNavbarTabsDescription =>
      'Przypnij do 3 kart między sekcjami „Główna” i „Ty”. Pozostałe znajdują się w dolnym menu nawigacji.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatycznie';

  @override
  String get bottomNavbarTabsPinned => 'Przypięte';

  @override
  String get bottomNavbarTabsAvailable => 'Dostępne';

  @override
  String get bottomNavbarTabsReset => 'Przywróć automatyczny wybór';

  @override
  String get bottomNavbarTabsLimit =>
      'Możesz przypiąć maksymalnie 3 karty. Usuń jedną, aby przypiąć inną.';

  @override
  String get bottomNavbarTabTurnedOff => 'Wyłączone w sekcji „Przyciski”';

  @override
  String get bottomNavbarSplitSearchNote =>
      'W stylu Split wyszukiwanie zawsze ma osobny przycisk.';

  @override
  String get bottomNavbarButtonsNote =>
      'Te opcje decydują o tym co pojawia się w centrum dolnego paska nawigacji oraz które karty można przypiąć do paska. Karty znajdujące się już na pasku nie są tutaj wyświetlane.';

  @override
  String get navYou => 'Ty';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode Skip Button';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Show a Skip button during Cinema Mode trailers, commercials, and other pre-rolls.';

  @override
  String get detailsPage => 'Strona szczegółów';

  @override
  String get storageAndDownloads => 'Pamięć i pobieranie';

  @override
  String get integrations => 'Integracje';

  @override
  String get settingsSync => 'Synchronizacja ustawień';

  @override
  String get settingsSyncSubtitle =>
      'Synchronizacja przez wtyczkę Moonbase i profile ustawień';

  @override
  String get navigationBar => 'Pasek nawigacji';

  @override
  String get homeRows => 'Wiersze';

  @override
  String get arrangeRows => 'Arrange Rows';

  @override
  String get arrangeRowsSubtitle =>
      'Turn rows on and off and move them with Left and Right';

  @override
  String get homeRowsSubtitle =>
      'Włączaj i wyłączaj wiersze oraz zmieniaj ich kolejność';

  @override
  String get rowOptions => 'Opcje wierszy';

  @override
  String get rowOptionsSubtitle =>
      'Sortowanie i zawartość poszczególnych wierszy';

  @override
  String get imageTypePerRow => 'Typ obrazu dla każdego wiersza';

  @override
  String get externalSources => 'Źródła zewnętrzne';

  @override
  String get qualityAndDecoding => 'Jakość i dekodowanie';

  @override
  String get qualityAndDecodingSubtitle =>
      'Przepływność, rozdzielczość, dekodowanie, HDR i Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Pomijanie i autoodtwarzanie';

  @override
  String get advancedPlayback => 'Zaawansowane odtwarzanie';

  @override
  String get advancedPlaybackSubtitle =>
      'Wybór odtwarzacza, odtwarzacze zewnętrzne i mpv';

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
      'Logowanie, kod PIN, tryb dziecięcy, kontrola rodzicielska i synchronizacja ustawień';

  @override
  String get settingsGeneralSubtitle => 'Język, zegar, sterowanie i wydajność';

  @override
  String get settingsAppearanceSubtitle =>
      'Nawigacja, ekran główny, biblioteki, strona szczegółów i motywy';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rzędy, pasek multimediów, wygląd i źródła zewnętrzne';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Widoczność i kolejność bibliotek oraz ich strony';

  @override
  String get settingsDetailsPageSubtitle =>
      'Układ, przyciski, sekcje, oceny i muzyka motywu';

  @override
  String get settingsPlaybackSubtitle =>
      'Odtwarzacz, jakość, dźwięk, napisy, pomijanie i SyncPlay';

  @override
  String get settingsStorageSubtitle =>
      'Pobieranie, lokalizacja zapisu i pamięć podręczna obrazów';

  @override
  String get settingsServicesSubtitle => 'Seerr i odznaki osiągnięć';

  @override
  String get settingsSignInSection => 'Logowanie';

  @override
  String get settingsFamilySection => 'Rodzina';

  @override
  String get settingsServersSection => 'Serwery';

  @override
  String get settingsLanguageSection => 'Język';

  @override
  String get settingsInputSection => 'Sterowanie';

  @override
  String get settingsMotionSection => 'Animacje';

  @override
  String get settingsContentsSection => 'Zawartość';

  @override
  String get settingsLooksSection => 'Wygląd';

  @override
  String get settingsAudioAndSubtitlesSection => 'Dźwięk i napisy';

  @override
  String get settingsSkippingAndQueueSection => 'Pomijanie i kolejka';

  @override
  String get settingsWatchTogetherSection => 'Oglądaj razem';

  @override
  String get settingsAdvancedSection => 'Zaawansowane';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Dekodowanie i renderowanie';

  @override
  String get settingsAudioStreamSection => 'Strumień audio';

  @override
  String get settingsAudioOutputSection => 'Wyjście audio';

  @override
  String get settingsPassthroughSettingsSection =>
      'Ustawienia przekazywania dźwięku';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr Home Page Rows';

  @override
  String get settingsSavedCustomHomeRowsSection => 'Saved Custom Home Rows';

  @override
  String get settingsRewatchSection => 'Obejrzyj ponownie';

  @override
  String get favoritesSwitchViewSection => 'Switch View';

  @override
  String get playerSettingsSubtitle =>
      'Sterowanie, przewijanie, przyciski odtwarzacza i podgląd podczas przewijania';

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
  String get playlistSortReleaseDate => 'Data premiery';

  @override
  String get playlistSortCriticRating => 'Ocena krytyków';

  @override
  String get playlistSortRuntime => 'Czas trwania';

  @override
  String get playlistSortLastPlayed => 'Ostatnio odtwarzane';

  @override
  String get playlistSortPlayCount => 'Liczba odtworzeń';

  @override
  String get playlistSortRandom => 'Losowo';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# aktywnego',
      many: '# aktywnych',
      few: '# aktywne',
      one: '# aktywny',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Żaden utwór nie pasuje do aktywnych filtrów';

  @override
  String get librarySortPlaylistOrder => 'Kolejność playlisty';

  @override
  String get librarySortDateAdded => 'Data dodania';

  @override
  String get librarySortDateEpisodeAdded => 'Data dodania odcinka';

  @override
  String get librarySortParentalRating => 'Ograniczenie wiekowe';

  @override
  String get librarySortMyRating => 'Moja ocena';

  @override
  String get librarySortAlbumArtist => 'Album Artist';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artysta';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Gatunek';

  @override
  String get librarySortFoldersFirst => 'Folders First';

  @override
  String get librarySortLength => 'Length';

  @override
  String get homeScreenBackdrop => 'Home Screen Backdrop';

  @override
  String get homeScreenBackdropFullScreen => 'Pełny ekran';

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
  String get detailsBackdropFullScreen => 'Pełny ekran';

  @override
  String get detailsBackdropFit => 'Dopasuj';

  @override
  String get libraryBackdrops => 'Library Backdrops';

  @override
  String get playbackInfoChannel => 'Kanał';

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
  String get playbackInfoDevice => 'Urządzenie';

  @override
  String get playbackInfoAudioRoute => 'Audio Route';

  @override
  String get playbackInfoSurround51 => 'Dźwięk przestrzenny 5.1';

  @override
  String get playbackInfoSurround71 => 'Dźwięk przestrzenny 7.1';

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
  String get recordPromptTomorrow => 'Jutro';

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
  String get siloApproveSignInApprove => 'Zatwierdź';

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
    return 'Zbyt wiele prób. Spróbuj ponownie za $wait.';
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
  String get siloPinUnlock => 'Odblokuj';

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
  String get musicSortYear => 'Rok';

  @override
  String get musicFilter => 'Filtr';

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
  String get calendarSettingsView => 'Wyświetl';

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
  String get calendarSettingsScope => 'Pokaż';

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
  String get calendarSettingsSpecials => 'Odcinki specjalne';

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
  String get calendarSettingsActions => 'Działania';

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
  String get afterHoursPlay => 'Odtwórz';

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
  String get afterHoursStart => 'Początek';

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
  String get afterHoursCastStatic => 'Statyczny';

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
  String get topNavbarStyleClassic => 'Klasyczny';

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
  String get sidebarStyleClassic => 'Klasyczny';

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
      'Sobotnie poranki z lat 90';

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
  String get siloSectionTopRatedMovies => 'Najwyżej oceniane filmy';

  @override
  String get siloSectionTopRatedTv => 'Najwyżej oceniane seriale';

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
  String get sharedKeep => 'Zachowaj';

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
  String get originalTitleModeOff => 'Wyłączone';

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
  String get readerLayoutVertical => 'Pionowy';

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
  String get readerContents => 'Zawartość';

  @override
  String get readerHighlights => 'Highlights';

  @override
  String get readerNoHighlights => 'No highlights yet';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get readerThemeOriginal => 'Oryginalny';

  @override
  String get readerThemePaper => 'Paper';

  @override
  String get readerThemeQuiet => 'Quiet';

  @override
  String get readerThemeCalm => 'Spokój';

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
  String get readerFontBook => 'Książka';

  @override
  String get readerLinkFailed => 'Couldn\'t open this link';

  @override
  String get readerFitPage => 'Fit page';

  @override
  String get readerFitWidth => 'Fit width';

  @override
  String get readerFitHeight => 'Fit height';

  @override
  String get readerZoom => 'Powiększenie';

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
  String get favoriteMoviesRow => 'Ulubione filmy';

  @override
  String get favoriteSeriesRow => 'Ulubione seriale';

  @override
  String get favoriteEpisodesRow => 'Ulubione odcinki';

  @override
  String get favoritePeopleRow => 'Ulubione osoby';

  @override
  String get favoriteArtistsRow => 'Ulubieni artyści';

  @override
  String get favoriteMusicVideosRow => 'Ulubione teledyski';

  @override
  String get favoriteAlbumsRow => 'Ulubione albumy';

  @override
  String get favoriteSongsRow => 'Ulubione utwory';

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
