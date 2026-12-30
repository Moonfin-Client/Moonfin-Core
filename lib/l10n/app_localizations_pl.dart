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
  String get animeMarkerSubbedAndDubbed => 'Napisy/dubbing';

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
      'Kliknij, aby zatwierdzić w przeglądarce, lub zeskanuj ten kod innym urządzeniem';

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
    return 'Możesz korzystać dalej dzisiaj o $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Możesz korzystać dalej jutro o $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Możesz korzystać dalej $day o $time.';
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
  String get avatarPickerTitle => 'Wybierz awatar';

  @override
  String get avatarPickerSubtitle =>
      'To zostanie Twoim zdjęciem profilowym na tym serwerze.';

  @override
  String get avatarPickerPeople => 'Osoby';

  @override
  String get avatarPickerAnimals => 'Zwierzęta';

  @override
  String get avatarPickerUse => 'Użyj tego awatara';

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
  String get quickLookBackToClose => 'Cofnij, aby zamknąć';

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
  String get keyboardHoldForAccents => 'przytrzymaj: warianty liter';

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
      'Nie udało się zapisać stanu. Gra trwa dalej.';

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
  String get downloadAllItems => 'Wszystkie pozycje';

  @override
  String get downloadUnwatchedItems => 'Wszystkie nieobejrzane pozycje';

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
  String get episodeDirector => 'Reżyser odcinka';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (reżyser odcinka)';
  }

  @override
  String get episodeWriter => 'Scenarzysta odcinka';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (scenarzysta odcinka)';
  }

  @override
  String get guestStar => 'Występ gościnny';

  @override
  String guestStarWithRole(String role) {
    return '$role (gościnnie)';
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
  String get carListenNow => 'Słuchaj teraz';

  @override
  String get carRecentlyPlayed => 'Ostatnio odtwarzane';

  @override
  String get carInstantMix => 'Szybki miks';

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
  String get playerQueue => 'Kolejka odtwarzania';

  @override
  String get playerPreviousQueueItem => 'Poprzednia pozycja w kolejce';

  @override
  String get playerNextQueueItem => 'Następna pozycja w kolejce';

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
  String get unknownSize => 'Nieznany rozmiar';

  @override
  String get unknownCodec => 'Nieznany kodek';

  @override
  String get playbackInformation => 'Informacje o odtwarzaniu';

  @override
  String get showMpvStats => 'Pokaż statystyki mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Ukryj statystyki mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Pokaż statystyki odtwarzania';

  @override
  String get hidePlaybackStats => 'Ukryj statystyki odtwarzania';

  @override
  String get playbackStatsNetworkActivity => 'Aktywność sieci';

  @override
  String get playbackStatsBufferHealth => 'Stan bufora';

  @override
  String get playbackStatsBufferMemory => 'Pamięć bufora';

  @override
  String get playbackStatsRebuffers => 'Ponowne buforowania';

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
  String get shortcutHideControls => 'Ukryj sterowanie';

  @override
  String get shortcutStopPlayback => 'Zatrzymaj odtwarzanie';

  @override
  String get shortcutNextItem => 'Następna pozycja';

  @override
  String get shortcutPreviousItem => 'Poprzednia pozycja';

  @override
  String get shortcutSkipSegment =>
      'Pomiń czołówkę lub napisy końcowe, gdy są dostępne';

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
  String get bookReadingUnavailableTitle =>
      'Książek nie można czytać na Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Aby czytać, otwórz tę pozycję w aplikacji Moonfin na telefonie, tablecie lub komputerze. Audiobooki nadal można tu odtwarzać.';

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
  String get liveTvJumpToLive => 'Wróć na żywo';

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
      'Nagrywanie serialu pominie tę emisję';

  @override
  String get seriesRecordingEpisodesQuestion => 'Które odcinki nagrywać?';

  @override
  String get seriesRecordingAllEpisodes => 'Wszystkie odcinki';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Każda emisja, łącznie z powtórkami';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Odcinki jeszcze nienagrane';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Pomija odcinki, które są już w bibliotece, i nagrywa każdy tylko raz';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Tylko nowe odcinki';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Tylko premierowe emisje, bez powtórek';

  @override
  String get seriesRecordingSettings => 'Ustawienia serialu';

  @override
  String get seriesRecordingUpdated => 'Zaktualizowano nagrywanie serialu';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nie udało się zaktualizować nagrywania serialu';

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
  String get liveTvWatchFromStart => 'Oglądaj od początku';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ten program jest nagrywany, więc możesz obejrzeć go od początku.';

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
      'To urządzenie nie obsługuje formatu tego wideo. Wypróbuj odtwarzacz zewnętrzny.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Ponowne łączenie… ($attempt z $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Dopasowywanie ekranu do $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Ładowanie strumienia...';

  @override
  String get playerStoppingPrevious =>
      'Zatrzymywanie poprzedniego odtwarzania...';

  @override
  String get playerRestoringPosition => 'Przywracanie pozycji...';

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
    return 'Nadal trwa wyszukiwanie: $sources';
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
    return 'S$season:O$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Odcinek $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Odcinki $first-$last';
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
  String get showPosterLabels => 'Etykiety na plakatach';

  @override
  String get showPosterLabelsSubtitle =>
      'Pokazuj etykiety na plakatach, takie jak 4K lub HDR.';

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
  String get seasonalFollower => 'Podążający wskaźnik';

  @override
  String get seasonalFollowerDescription =>
      'Świąteczny element, np. planszeta na Halloween, podąża za tym, co zaznaczasz na stronie głównej';

  @override
  String get seasonalFollowerPointerDescription =>
      'Okolicznościowy element, np. wskaźnik ouija na Halloween, zastępuje kursor myszy na stronie głównej';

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
  String get seasonalRowAllYear => 'Pokazuj przez cały rok';

  @override
  String get seasonalRowAllYearDescription =>
      'Pokazuj wiersz świąteczny również poza terminem świąt — każdego dnia inne zaznaczone święto.';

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
  String get playerBlackBarsCropped => 'Przycięto czarne pasy';

  @override
  String get playerNoBlackBarsFound => 'Nie wykryto czarnych pasów';

  @override
  String get playerBlackBarsNotDetected =>
      'Nie udało się wykryć czarnych pasów. Spróbuj ponownie w jaśniejszej scenie';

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
  String get playerSwipeSeek => 'Przewijanie przesunięciem';

  @override
  String get playerSwipeSeekDescription =>
      'Przesuń palcem w lewo lub w prawo na odtwarzaczu, aby przewinąć wstecz lub do przodu, gdy sterowanie jest ukryte';

  @override
  String get invertGestureIndicators => 'Odwróć wskaźniki gestów';

  @override
  String get invertGestureIndicatorsDescription =>
      'Wyświetlaj wskaźniki jasności i głośności po tej samej lub przeciwnej stronie ekranu względem gestu';

  @override
  String get gestureIndicatorSame => 'Ta sama';

  @override
  String get gestureIndicatorInverted => 'Odwrócona';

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
      'Stage wyświetla maksymalnie 5 przycisków, Quick Look – 6, a Frost – 5 lub 6 w zależności od ekranu. Pozostałe znajdują się w sekcji Więcej.';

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
  String get detailSectionSeerrStreaming => 'Serwisy streamingowe';

  @override
  String get seerrStreamingOn => 'Dostępne w';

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
  String get detailSectionPersonLinks => 'Linki';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB i media społecznościowe';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Wyświetlane na stronach, które styl minimalistyczny przekazuje do Spotlight';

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
  String get radarrCalendarRow => 'Nadchodzące filmy (Radarr)';

  @override
  String get sonarrCalendarRow => 'Nadchodzące seriale (Sonarr)';

  @override
  String get mergedCalendarRow => 'Nadchodzące premiery';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendarze Radarr i Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendarz Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendarz Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Za $days dnia',
      many: 'Za $days dni',
      few: 'Za $days dni',
      one: 'Za $days dzień',
      zero: 'Dzisiaj',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Cyfrowa';

  @override
  String get calendarReleasePhysical => 'Wydanie fizyczne';

  @override
  String get upcomingCalendars => 'Kalendarze nadchodzących premier';

  @override
  String get upcomingCalendarsDescription =>
      'Wybierz, co mają pokazywać wiersze Radarr i Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Pokazuj nadchodzące premiery kinowe';

  @override
  String get radarrCalendarShowDigital =>
      'Pokazuj nadchodzące premiery cyfrowe';

  @override
  String get radarrCalendarShowPhysical =>
      'Pokazuj nadchodzące premiery na nośnikach fizycznych';

  @override
  String get calendarShowReleaseDate =>
      'Pokazuj datę premiery na ekranie głównym';

  @override
  String get radarrCalendarHideDownloaded =>
      'Ukryj filmy już dostępne na serwerze';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Wyświetlaj informacje o odcinku';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Ukryj odcinki już dostępne na serwerze';

  @override
  String get mergeRadarrSonarrCalendars => 'Połącz kalendarze Sonarr i Radarr';

  @override
  String get moveUp => 'Przesuń wyżej';

  @override
  String get moveDown => 'Przesuń niżej';

  @override
  String get buttonOrderHint =>
      'Użyj strzałek, aby zmienić kolejność. Na pilocie przyciski lewo / prawo przesuwają zaznaczony przycisk. Wyłączenie przycisku przeniesie go na koniec listy.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Widoczne tylko podczas wspólnego oglądania';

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
      'Wybieraj ścieżkę oznaczoną w pliku jako domyślną przed dopasowaniem języków.';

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
  String get transcodeAudioCodecs => 'Transkodowane kodeki dźwięku';

  @override
  String get transcodeAudioCodecsDescription =>
      'Serwer konwertuje dźwięk w tych formatach zamiast przesyłać go bez zmian.';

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
  String get settingsAudioDelayDecoded => 'Opóźnienie dźwięku (dekodowanego)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Stosowane do każdego wideo, gdy to urządzenie dekoduje dźwięk. Wartość ujemna odtwarza dźwięk wcześniej.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Opóźnienie dźwięku (przekazywanie)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Stosowane do każdego wideo, gdy dźwięk jest przekazywany do telewizora lub amplitunera. Wartość ujemna odtwarza dźwięk wcześniej.';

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
      'Twoje urządzenie Apple samo decyduje, które formaty dźwięku trafiają do amplitunera bez zmian. DTS i TrueHD są zawsze najpierw dekodowane na urządzeniu.';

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
      'Pakowanie przez aplikację tylko dla TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikacja (tylko TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Działa z większością telewizorów i amplitunerów. Zacznij od tej opcji.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Wypróbuj tę opcję, jeśli przekazywanie dźwięku jest ciche lub przerywa w trybie automatycznym.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Wypróbuj tę opcję, jeśli TrueHD odtwarza się bez Atmos w trybie automatycznym, ale inne formaty nie uruchamiają się przy pakowaniu przez aplikację.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekoduj ciche przekazywanie dźwięku';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Jeśli wyjście nie obsługuje przekazywanej ścieżki i nie ma dźwięku, dekoduj ją na tym urządzeniu.';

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
  String get subtitleDownloadLanguages => 'Języki pobieranych napisów';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Języki wyszukiwane podczas pobierania napisów, do 5. Opcja Auto wyszukuje jeden język na podstawie domyślnego języka napisów lub wideo.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Preferowany język dodatkowych napisów';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Pokazuj jednocześnie drugą ścieżkę napisów. Menu napisów zapyta wtedy najpierw o ścieżkę główną lub dodatkową';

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
  String get secondaryDelayAdjustment =>
      'Korekta opóźnienia dodatkowych napisów';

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
  String get showLibrariesIndividually => 'Pokazuj biblioteki osobno';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Wyświetlaj każdą bibliotekę jako osobny przycisk na pasku nawigacji zamiast w menu „Biblioteki”';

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
  String get mergeLibrariesByType => 'Połącz biblioteki filmów i seriali';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Gdy włączone są biblioteki z wielu serwerów, pokazuj jedną bibliotekę Filmy i jedną Seriale dla wszystkich serwerów. Tytuł dostępny na kilku serwerach pojawia się raz.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na $count serwera',
      many: 'Na $count serwerach',
      few: 'Na $count serwerach',
      one: 'Na $count serwerze',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nie zmieniono na: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Ostatnio dodane i wydane';

  @override
  String get hideWatchedInRecentRows => 'Ukryj obejrzane';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Ukryj obejrzane treści w wierszach „Ostatnio dodane” i „Ostatnio wydane” na stronie głównej.';

  @override
  String get mergeRecentRowsByType => 'Łącz ostatnie sekcje według typu';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Łącz biblioteki tego samego typu w sekcjach „Ostatnio dodane” i „Ostatnio wydane”.';

  @override
  String get libraryView => 'Widok biblioteki';

  @override
  String get libraryStyle => 'Styl biblioteki wideo';

  @override
  String get libraryStyleDescription =>
      'Klasyczny to oryginalny nagłówek z przyciskami z ikonami. Nowoczesny umieszcza wyszukiwarkę oraz opisane przyciski sortowania, grupowania i filtrowania na jednym pasku. Zadokowany przenosi elementy sterowania i litery do panelu bocznego.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasyczny to oryginalny nagłówek z przyciskami z ikonami. Nowoczesny dodaje opisane przyciski sortowania, grupowania i filtrowania pod wyszukiwarką. Zadokowany umieszcza elementy sterowania na pasku u dołu ekranu.';

  @override
  String get libraryStyleClassic => 'Klasyczny';

  @override
  String get libraryStyleModern => 'Nowoczesny';

  @override
  String get libraryStyleDocked => 'Zadokowana';

  @override
  String get bookLibraryStyle => 'Styl biblioteki książek';

  @override
  String get bookLibraryStyleDescription =>
      'Klasyczny to oryginalne półki pod wyróżnionym tytułem. Czytelnia pokazuje aktualnie czytane tytuły na dużych kartach. Księgarnia prezentuje całą bibliotekę w siatce.';

  @override
  String get bookLibraryStyleClassic => 'Klasyczny';

  @override
  String get bookLibraryStyleReadingRoom => 'Czytelnia';

  @override
  String get bookLibraryStyleBookstore => 'Księgarnia';

  @override
  String get musicLibraryStyle => 'Styl biblioteki muzycznej';

  @override
  String get musicLibraryStyleDescription =>
      'Klasyczny to oryginalne wiersze pod kartą „Wróć do słuchania”. Szybki dostęp zaczyna się od siatki ostatnich albumów i playlist. Immersyjny wysuwa na pierwszy plan album, którego słuchasz.';

  @override
  String get musicLibraryStyleClassic => 'Klasyczny';

  @override
  String get musicLibraryStyleQuickAccess => 'Szybki dostęp';

  @override
  String get musicLibraryStyleImmersive => 'Immersyjny';

  @override
  String get jumpBackIn => 'Wróć do słuchania';

  @override
  String get yourPlaylists => 'Twoje playlisty';

  @override
  String get fromThisAlbum => 'Z tego albumu';

  @override
  String get searchMusic => 'Szukaj muzyki';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serii',
      many: '$count serii',
      few: '$count serie',
      one: '$count seria',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'W trakcie: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeglądaj wszystkie tytuły ($count)',
      many: 'Przeglądaj wszystkie tytuły ($count)',
      few: 'Przeglądaj wszystkie tytuły ($count)',
      one: 'Przeglądaj $count tytuł',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Szukaj książek';

  @override
  String get libraryShowLabel => 'Pokaż';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Przejdź do litery';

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
  String get peekHomeRows => 'Podgląd rzędów na stronie głównej';

  @override
  String get peekHomeRowsDescription =>
      'Pokazuj górną połowę pierwszego wiersza przy dolnej krawędzi paska multimediów';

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
      'Kolejność wyświetlania wybranych slajdów paska multimediów';

  @override
  String get mediaBarSortDefault => 'Domyślna kolejność źródła';

  @override
  String get mediaBarSortRandom => 'Losowo';

  @override
  String get mediaBarSortDateAddedNewest => 'Data dodania (od najnowszych)';

  @override
  String get mediaBarSortDateAddedOldest => 'Data dodania (od najstarszych)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Data premiery (od najnowszych)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Data premiery (od najstarszych)';

  @override
  String get mediaBarNewReleaseBanner => 'Baner nowości';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Przez jaki czas po emisji odcinek jest oznaczany jako nowy.';

  @override
  String get mediaBarNewSeries => 'Nowy serial';

  @override
  String get mediaBarNewSeason => 'Nowy sezon';

  @override
  String get mediaBarNewEpisode => 'Nowy odcinek';

  @override
  String get mediaBarNewEpisodes => 'Nowe odcinki';

  @override
  String get mediaBarNewMovie => 'Nowy film';

  @override
  String get mediaBarNewReleasesSection => 'Nowe premiery';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nowe premiery';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Oznaczaj nowe seriale, sezony, odcinki i filmy.';

  @override
  String get mediaBarNewReleaseKinds => 'Etykiety';

  @override
  String get mediaBarNewEpisodeDays => 'Okres oznaczania nowych odcinków';

  @override
  String get mediaBarNewMovieDays => 'Okres oznaczania nowych filmów';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Jak długo film pozostaje oznaczony jako nowy po premierze. Produkcje kinowe często trafiają na serwery dopiero jakiś czas później, więc ustaw dłuższy okres niż dla odcinków.';

  @override
  String get mediaBarNewMovieDetail => 'Pokaż slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Pod etykietą „Nowy film” pokazuje slogan filmu. Jeśli go nie ma, wyświetla się sama etykieta.';

  @override
  String get mediaBarFollowedFirst => 'Najpierw obserwowane seriale';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Rozpoczęte lub oznaczone jako ulubione seriale pojawiają się jako pierwsze.';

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
  String get trailerVolume => 'Głośność zwiastunów';

  @override
  String get trailerVolumeDescription =>
      'Głośność odtwarzanych zwiastunów na pasku multimediów';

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
  String get previewVolume => 'Głośność podglądu';

  @override
  String get previewVolumeDescription => 'Poziom głośności podglądu na kartach';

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
  String get continueWatchingDefaultAction => 'Domyślna akcja';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Działanie po wybraniu pozycji w sekcji „Oglądaj dalej” lub „Następne”';

  @override
  String get goToDetailsScreen => 'Przejdź do szczegółów';

  @override
  String get playImmediately => 'Odtwórz od razu';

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
  String get homeRowsPaddingClassic => 'Odstęp rzędów klasycznych';

  @override
  String get homeRowsPaddingModern => 'Odstęp rzędów nowoczesnych';

  @override
  String get homeRowsGenresAndStudios => 'Gatunki i studia';

  @override
  String get homeRowsExternalLists => 'Listy zewnętrzne';

  @override
  String get homeRowsStreamingServices => 'Serwisy streamingowe';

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
  String get pinSynced => 'PIN zsynchronizowany';

  @override
  String get pinResetFailed =>
      'Nie udało się usunąć kodu PIN na serwerze. Jeśli nadal jest ustawiony, poproś administratora serwera o jego usunięcie.';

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
  String get screensaverDuringAudio =>
      'Pokazuj podczas odtwarzania muzyki i audiobooków';

  @override
  String get screensaverDuringAudioDescription =>
      'Pozwól wygaszaczowi ekranu uruchamiać się podczas odtwarzania dźwięku, aby okładka nie pozostawała na ekranie przez wiele godzin.';

  @override
  String get sleepAfterIdle => 'Pozwól na uśpienie telewizora po';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Zamknij aplikację Moonfin po tym czasie bez naciśnięcia przycisku, aby kontrolę mogły przejąć wygaszacz ekranu i wyłącznik czasowy telewizora. Wstrzymane materiały zostaną najpierw zatrzymane, aby zachować punkt wznowienia.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Po tym czasie bez naciśnięcia przycisku sterowanie ekranem przejmują wygaszacz i ustawienia uśpienia Apple TV. Moonfin pozostaje otwarty, więc wrócisz dokładnie w to samo miejsce.';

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
  String get mdblistWatchingNow => 'Oglądane w MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Ogląda: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Ogląda teraz: $users · Filmy: $movies · Seriale: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Oglądało dziś: $users · Filmy: $movies · Seriale: $shows';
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
  String get moonbaseAddress => 'Adres Moonbase';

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
  String get seerrBadgeStyle => 'Styl odznaki';

  @override
  String get seerrBadgeStyleDescription =>
      'Odznaka umieszcza kropkę Seerr w rogu plakatu. Baner wyświetla status wzdłuż jego górnej krawędzi.';

  @override
  String get seerrBadgeStyleBadge => 'Odznaka';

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
  String get seerrTestNotification => 'Wyślij powiadomienie testowe';

  @override
  String get seerrTestNotificationDesc =>
      'Sprawdź dostarczanie powiadomień push w aplikacji i w tle';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString urządzenia',
      many: '$countString urządzeń',
      few: '$countString urządzenia',
      one: '$countString urządzenie',
    );
    return 'Wysłano na $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Wysłano powiadomienie w aplikacji. Powiadomienia push na serwerze nie są włączone.';

  @override
  String get seerrTestNotificationFailed =>
      'Nie udało się wysłać powiadomienia testowego';

  @override
  String get seerrPushServerStatus => 'Push z serwera';

  @override
  String get seerrPushDeviceStatus => 'Push na urządzeniu';

  @override
  String get seerrPushDeviceRegistered => 'Zarejestrowane';

  @override
  String get seerrPushDeviceNotRegistered => 'Niezarejestrowane';

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get notificationsSettingsSubtitle =>
      'Powiadomienia z serwera, godziny ciszy i historia';

  @override
  String get notificationsSeerrLink =>
      'Wybierz, jakie powiadomienia o prośbach, zgłoszeniach i bibliotece chcesz otrzymywać';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

  @override
  String get notificationsNewEpisodes => 'Nowe odcinki';

  @override
  String get notificationsNewEpisodesDescription =>
      'Powiadomienia o filmach są zawsze wysyłane. Seriale, które oglądasz, to te dodane do ulubionych lub rozpoczęte.';

  @override
  String get notificationsNewEpisodesAll => 'Wszystkie seriale';

  @override
  String get notificationsNewEpisodesWatching => 'Tylko seriale, które oglądam';

  @override
  String get notificationsRecordings => 'Nagrania';

  @override
  String get notificationsRecordingsSubtitle =>
      'Gdy zaplanowane nagranie się zakończy lub nie powiedzie';

  @override
  String get notificationsOtherSection => 'Inne';

  @override
  String get quietHours => 'Godziny ciszy';

  @override
  String get quietHoursSubtitle =>
      'Wstrzymuj powiadomienia na telefonie i wysyłaj jedno podsumowanie po ich zakończeniu';

  @override
  String get quietHoursStart => 'Początek';

  @override
  String get quietHoursEnd => 'Koniec';

  @override
  String get notificationHistory => 'Historia powiadomień';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nieprzeczytanego',
      many: '$countString nieprzeczytanych',
      few: '$countString nieprzeczytane',
      one: '$countString nieprzeczytane',
      zero: 'Brak nieprzeczytanych',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Nie ma jeszcze powiadomień';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString urządzenia',
      many: '$countString urządzeń',
      few: '$countString urządzenia',
      one: '$countString urządzenie',
    );
    return 'Wysłano na $_temp0.';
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
          '$countString urządzenia nie jest już zarejestrowane i zostało usunięte.',
      many:
          '$countString urządzeń nie jest już zarejestrowanych i zostało usuniętych.',
      few:
          '$countString urządzenia nie są już zarejestrowane i zostały usunięte.',
      one:
          '$countString urządzenie nie jest już zarejestrowane i zostało usunięte.',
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
      other: 'Nie udało się dotrzeć do $countString urządzenia.',
      many: 'Nie udało się dotrzeć do $countString urządzeń.',
      few: 'Nie udało się dotrzeć do $countString urządzeń.',
      one: 'Nie udało się dotrzeć do $countString urządzenia.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Wysłano powiadomienie w aplikacji. Żadne urządzenia nie są zarejestrowane do powiadomień push.';

  @override
  String get notificationChannelGeneral => 'Ogólne';

  @override
  String get notificationChannelRequests => 'Nowe prośby';

  @override
  String get notificationChannelRequestUpdates => 'Aktualizacje próśb';

  @override
  String get notificationChannelIssues => 'Zgłoszenia';

  @override
  String get notificationChannelNewMedia => 'Nowe multimedia';

  @override
  String get notificationChannelReminders => 'Przypomnienia';

  @override
  String get notificationChannelMessages => 'Wiadomości z serwera';

  @override
  String get notificationChannelWatchParty => 'Wspólne oglądanie';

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
  String get seerrWaitingForImport => 'Pobrano, oczekuje na import';

  @override
  String get seerrDownloadStalled => 'Zatrzymane';

  @override
  String get seerrDownloadFailed => 'Pobieranie nie powiodło się';

  @override
  String get seerrImportBlocked => 'Import zablokowany';

  @override
  String get seerrNotFoundYet => 'Jeszcze nie znaleziono';

  @override
  String get seerrSearchingIndexers => 'Przeszukiwanie indekserów';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Jeszcze nie znaleziono · szukano $when';
  }

  @override
  String get seerrNotAvailableYet => 'Jeszcze niedostępne';

  @override
  String seerrAvailableOn(String date) {
    return 'Dostępne od $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Następny odcinek $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Pobierz inne wydanie';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service usunie wydanie $release z klienta pobierania, zablokuje je, aby nie zostało pobrane ponownie, i poszuka innego wydania.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Usunięto. $service szuka innego wydania.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Nie udało się usunąć pobrania';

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
  String get removeRequest => 'Usuń prośbę';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Twoja nieudana prośba o tytuł „$title” zostanie usunięta. Możesz wysłać ją ponownie później.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Nie usunięto prośby. Została ponowiona lub jej część już dotarła.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Nieudana prośba użytkownika $name o tytuł „$title” zostanie usunięta. Ta osoba będzie mogła wysłać ją ponownie później.';
  }

  @override
  String get removeFailedRequestError =>
      'Nie udało się usunąć prośby. Spróbuj ponownie.';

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
      'Nie udało się automatycznie dopasować tego serialu. Wybierz właściwy poniżej.';

  @override
  String get seerrSeriesNoMatch =>
      'Nie udało się znaleźć dopasowania dla tego serialu, dlatego nie można wysłać prośby.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nie znalazł dopasowania dla tego serialu albo nie udało się z nim połączyć. Spróbuj ponownie lub sprawdź ten serial w serwisie Seerr.';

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
  String get issueTypeMetadata => 'Szczegóły lub grafiki';

  @override
  String get issueTypeVersion => 'Błędna wersja lub wydanie';

  @override
  String get issueDetailsOptional => 'Szczegóły (opcjonalnie)';

  @override
  String get issueDetailsRequiredHint =>
      'Opisz problem, aby zgłosić go w kategorii „Inne”.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Użyj maksymalnie $max znaków.';
  }

  @override
  String get issueReportPrivate =>
      'Twoje zgłoszenie widzicie tylko ty i administratorzy.';

  @override
  String get issueReportSharedWithTracker =>
      'Twoje zgłoszenie w Silo widzicie tylko ty i administratorzy. Zostanie ono też wysłane wraz z twoją nazwą do systemu zgłoszeń używanego przez administratorów.';

  @override
  String get issueReported => 'Zgłoszono problem';

  @override
  String get issueStatusDismissed => 'Odrzucone';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zgłoszenia',
      many: '$count zgłoszeń',
      few: '$count zgłoszenia',
      one: '$count zgłoszenie',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Zgłoszone przez: $name (+$count)';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentarze trafiają też do systemu zgłoszeń używanego przez administratorów serwera.';

  @override
  String get withdrawIssueAction => 'Wycofaj zgłoszenie';

  @override
  String get withdrawIssueConfirm =>
      'Wycofać to zgłoszenie? Zostanie ono usunięte wraz z komentarzami.';

  @override
  String get deleteSiloIssueConfirm =>
      'Usunąć to zgłoszenie? Powiązane raporty i oś czasu zostaną usunięte. Ewentualna kopia w systemie zgłoszeń pozostanie.';

  @override
  String get issueReportDisabled =>
      'Zgłaszanie problemów jest wyłączone na tym serwerze.';

  @override
  String get issueReportUnavailable =>
      'Ten tytuł nie jest już dla ciebie dostępny.';

  @override
  String get issueReportQuota =>
      'Masz zbyt wiele otwartych zgłoszeń. Kolejne możesz wysłać po rozwiązaniu części z nich.';

  @override
  String get issueReportLater =>
      'Nie możesz teraz zgłaszać kolejnych problemów. Spróbuj ponownie później.';

  @override
  String get issueReportFailed =>
      'Nie udało się zgłosić problemu. Spróbuj ponownie.';

  @override
  String get issueActionFailed =>
      'Nie udało się zaktualizować zgłoszenia. Spróbuj ponownie.';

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
      'Telewizja na żywo wymaga Emby Premiere. Bez tego serwer nie importuje kanałów ani niczego nie nagrywa.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore wymaga Emby Premiere po zakończeniu okresu próbnego.';

  @override
  String get adminGeneralRunAtStartup =>
      'Uruchamiaj serwer przy starcie systemu';

  @override
  String get adminGeneralLaunchWebApp =>
      'Otwieraj aplikację internetową w przeglądarce po uruchomieniu serwera';

  @override
  String get adminGeneralBannerText => 'Tekst banera na stronie głównej';

  @override
  String get adminGeneralBannerTextHelp =>
      'Widoczny dla każdego użytkownika na stronie głównej';

  @override
  String get adminGeneralSectionMaintenance => 'Tryb konserwacji';

  @override
  String get adminGeneralMaintenanceMode =>
      'Przełącz serwer w tryb konserwacji';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Użytkownicy widzą tylko komunikat o konserwacji.';

  @override
  String get adminGeneralMaintenanceMessage => 'Komunikat o konserwacji';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Zostaw puste, aby pokazać ogólny komunikat w języku każdego użytkownika.';

  @override
  String get adminGeneralSectionUpdates => 'Automatyczne aktualizacje';

  @override
  String get adminGeneralAutoUpdate => 'Aktualizuj serwer automatycznie';

  @override
  String get adminGeneralAutoRestart =>
      'Uruchamiaj ponownie automatycznie, aby zastosować aktualizacje';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serwer uruchamia się ponownie tylko wtedy, gdy nie ma aktywnych użytkowników.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Po zdarzeniu systemowym ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Wymaga Emby Premiere po 14-dniowym bezpłatnym okresie próbnym';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby wykonuje kopie zapasowe przez wtyczkę Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Wtyczka Backup & Restore nie jest zainstalowana. Zainstaluj ją z katalogu wtyczek, aby tworzyć kopie zapasowe tego serwera.';

  @override
  String get adminEmbyBackupNow => 'Utwórz kopię teraz';

  @override
  String get adminEmbyFullBackup => 'Pełna kopia zapasowa';

  @override
  String get adminEmbyLightBackups => 'Kopie zapasowe bazy danych';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Przywrócić kopię $name? Zastąpi ona biblioteki, ustawienia, użytkowników i hasła tego serwera, a po zakończeniu serwer się wyłączy. Może być konieczne ponowne ręczne uruchomienie serwera.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Przywróć identyfikator serwera';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Wyłącz tę opcję, jeśli przywracasz tę samą kopię zapasową na więcej niż jednym serwerze.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Przywracanie zakończone, serwer się wyłącza. Uruchom go ponownie, jeśli nie zrestartuje się sam.';

  @override
  String get adminHiddenRemotely =>
      'Ukryj na ekranach logowania przy połączeniu zdalnym';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Ukryj na ekranach logowania urządzeń, na których użytkownik nigdy się nie logował';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ogranicza liczbę materiałów wideo, które użytkownik może odtwarzać jednocześnie.';

  @override
  String get adminUnlimited => 'Bez limitu';

  @override
  String get adminAutoRemoteQuality => 'Automatyczna jakość zdalna (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Używana zdalnie, gdy odtwarzacz ma ustawioną automatyczną jakość. Zostaw puste, aby wykryć ją automatycznie.';

  @override
  String get adminAllowCameraUpload => 'Zezwalaj na przesyłanie z aparatu';

  @override
  String get adminAllowSubtitleDownloading => 'Zezwalaj na pobieranie napisów';

  @override
  String get adminAllowMediaConversion => 'Zezwalaj na konwersję multimediów';

  @override
  String get adminAllowSyncTranscoding =>
      'Zezwalaj na pobieranie wymagające transkodowania';

  @override
  String get adminAllowSharingPersonalItems =>
      'Zezwalaj na udostępnianie playlist innym użytkownikom';

  @override
  String get adminAllowPreferenceAccess =>
      'Zezwalaj na zmianę własnego hasła i zdjęcia profilowego';

  @override
  String get adminTagMode => 'Tryb tagów';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Nazwa użytkownika lub e-mail Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Pozwala użytkownikowi logować się w dowolnej aplikacji Emby bez znajomości adresu serwera.';

  @override
  String get adminEmbyConnectLink => 'Powiąż';

  @override
  String get adminEmbyConnectUnlink => 'Odłącz';

  @override
  String get adminEmbyConnectLinked => 'Powiązane z Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Wysłano zaproszenie. Konta zostaną powiązane po jego zaakceptowaniu.';

  @override
  String get adminEmbyConnectUnlinked => 'Usunięto powiązanie z Emby Connect';

  @override
  String get adminEmbyConnectNotFound =>
      'Żadne konto Emby Connect nie ma takiej nazwy użytkownika ani adresu e-mail.';

  @override
  String get adminLibImportPlaylists => 'Importuj pliki playlist';

  @override
  String get adminLibExcludeFromSearch => 'Wyklucz z wyszukiwania globalnego';

  @override
  String get adminLibForcedSubtitlesOnly => 'Pobieraj tylko napisy wymuszone';

  @override
  String get adminLibImportCollections =>
      'Importuj kolekcje ze źródeł metadanych';

  @override
  String get adminLibThumbnailInterval => 'Interwał miniatur podglądu';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Co $count s';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Przy znacznikach rozdziałów';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Zapisuj miniatury podglądu w folderach multimediów';

  @override
  String get adminLibrarySectionMarkers => 'Znaczniki czołówki';

  @override
  String get adminLibIntroDetection => 'Wykrywaj czołówki';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Wykrywaj czołówki podczas skanowania biblioteki';

  @override
  String get adminProviderEmbyGuide => 'Dane przewodnika Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Wybierz pakiet kanałów. Jeśli lista jest pusta, sprawdź kod pocztowy. Pakiety kanałów wymagają Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Wybudzaj serwer na czas nagrań';

  @override
  String get adminDrawerLiveTvChannels => 'Kanały telewizji na żywo';

  @override
  String get adminPageDescLiveTvChannels =>
      'Włączaj i wyłączaj kanały oraz ustawiaj ich kolejność';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Brak kanałów. Pojawią się tutaj, gdy skonfigurujesz tuner, a serwer zaimportuje jego kanały.';

  @override
  String get adminTranscodingHwaAdvanced => 'Zaawansowane';

  @override
  String get adminTranscodingHwaHelp =>
      'Tryb zaawansowany pozwala wybrać i uporządkować kodeki sprzętowe.';

  @override
  String get adminTranscodingHwDecoders => 'Preferowane dekodery sprzętowe';

  @override
  String get adminTranscodingHwEncoders => 'Preferowane enkodery sprzętowe';

  @override
  String get adminTranscodingTempPathHelp =>
      'Miejsce przechowywania plików roboczych transkodera. Zostaw puste, aby użyć folderu danych serwera.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Spowalnia transkodowanie po zbuforowaniu wystarczającej ilości danych, aby zmniejszyć użycie CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Zwiększa głośność przy miksowaniu dźwięku do mniejszej liczby kanałów. Wartość 1 zachowuje oryginalną głośność.';

  @override
  String get adminTranscodingFontExtraction =>
      'Zezwalaj na wyodrębnianie czcionek w locie';

  @override
  String get adminTranscodingMaxResolution =>
      'Maksymalna rozdzielczość transkodowania';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Limit dla każdego transkodowania, niezależnie od jakości wybranej przez aplikację.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapowanie tonów przy transkodowaniu programowym';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapowanie tonów przy transkodowaniu sprzętowym';

  @override
  String get adminTranscodingToneMapHelp =>
      'Zapobiega ciemnemu i wyblakłemu obrazowi HDR podczas transkodowania.';

  @override
  String get adminNetworkingLocalAddress => 'Lokalny adres IP';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Lokalny adres przekazywany aplikacjom przez serwer. Zostaw puste, aby wykryć go automatycznie.';

  @override
  String get adminNetworkingBehindProxy =>
      'Połączenie HTTPS jest obsługiwane przez odwrotne proxy';

  @override
  String get adminNetworkingExternalDomain => 'Domena zewnętrzna';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domena lub dynamiczna nazwa DNS do połączeń zdalnych, bez protokołu ani portu. Jest wymagana w przypadku własnego certyfikatu.';

  @override
  String get adminNetworkingUpnp => 'Włącz automatyczne mapowanie portów';

  @override
  String get adminNetworkingUpnpHelp =>
      'Próbuje zmapować port publiczny na port lokalny za pomocą UPnP. Niektóre routery tego nie obsługują.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Odczytuj adresy klientów z nagłówków proxy';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Używa nagłówków takich jak X-Forwarded-For do ustalenia adresu każdego klienta. Włącz to tylko za odwrotnym serwerem proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Tylko gdy zawierają adresy zdalne';

  @override
  String get adminNetworkingIpv4Only => 'Używaj IPv4 dla żądań wychodzących';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Gdy dostawcy metadanych i inne usługi są niedostępne przez IPv6.';

  @override
  String get adminOnePerLine => 'Po jednym w wierszu';

  @override
  String get adminStreamingStreamLimit =>
      'Maks. liczba jednoczesnych strumieni wideo';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Ile materiałów wideo może być odtwarzanych jednocześnie na serwerze. 0 oznacza brak limitu.';

  @override
  String get adminSyncJobsConversions => 'Zadania konwersji';

  @override
  String get adminSyncJobsDownloads => 'Zadania pobierania';

  @override
  String get adminSyncJobsEmpty => 'Brak zadań';

  @override
  String get adminSyncJobCancel => 'Anuluj zadanie';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Anulować zadanie $name i usunąć je z listy?';
  }

  @override
  String get adminSyncJobConverting => 'Konwertowanie';

  @override
  String get adminSyncJobReady => 'Gotowe do przesłania';

  @override
  String get adminSyncJobTransferring => 'Przesyłanie';

  @override
  String get adminSyncJobCompletedWithError => 'Ukończone z błędami';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Baza danych';

  @override
  String get adminPageDescDatabase =>
      'Rozmiar i konserwacja pamięci podręcznej';

  @override
  String get adminDatabaseWarning =>
      'To opcje zaawansowane. Pozostaw wartości domyślne, jeśli nie masz powodu, by je zmieniać.';

  @override
  String get adminDatabaseCacheSize =>
      'Rozmiar pamięci podręcznej bazy danych (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Jaką część każdego pliku bazy danych serwer przechowuje w pamięci. Większa wartość może przyspieszyć działanie serwera. Zmiana zostanie zastosowana po ponownym uruchomieniu.';

  @override
  String get adminDatabaseOptimize =>
      'Optymalizuj bazę danych podczas zamykania serwera';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Zazwyczaj ta opcja nic nie robi, ale od czasu do czasu przeprowadza analizę usprawniającą zapytania serwera. Zamykanie serwera może trwać dłużej.';

  @override
  String get adminDatabaseAnalysisLimit => 'Limit wierszy analizy';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Przybliżona liczba wierszy każdego indeksu odczytywana podczas optymalizacji. Większa liczba daje lepsze efekty, ale może spowolnić zamykanie serwera.';

  @override
  String get adminDatabaseVacuum =>
      'Skompresuj bazę danych przy następnym uruchomieniu';

  @override
  String get adminDatabaseVacuumHelp =>
      'Przebudowuje plik bazy danych tak, aby zajmował jak najmniej miejsca, co może poprawić wydajność. W trakcie tej operacji serwer jest niedostępny i nie pokazuje postępu, więc nie wymuszaj jego zamknięcia. Opcja wyłączy się automatycznie po tym uruchomieniu.';

  @override
  String get adminDrawerCinemaIntros => 'Czołówki kinowe';

  @override
  String get adminPageDescCinemaIntros =>
      'Zwiastuny i czołówki przed odtwarzaniem';

  @override
  String get adminCinemaIntrosPlayBefore => 'Odtwarzaj czołówki przed';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Uwzględniaj zwiastuny nowych i nadchodzących filmów';

  @override
  String get adminCinemaIntrosOlder => 'Uwzględniaj zwiastuny starszych filmów';

  @override
  String get adminCinemaIntrosLibrary =>
      'Uwzględniaj zwiastuny filmów z moich bibliotek';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Wymaga skonfigurowania lokalnych zwiastunów.';

  @override
  String get adminCinemaIntrosCount => 'Liczba zwiastunów do odtworzenia';

  @override
  String get adminCinemaIntrosParental => 'Inteligentna kontrola rodzicielska';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Wybiera tylko zwiastuny o takiej samej lub niższej kategorii wiekowej niż oglądany materiał.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Odtwarzaj czołówki tylko przed nieobejrzanymi materiałami';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Odtwarzaj tylko zwiastuny podobne do oglądanego materiału';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Na podstawie wspólnych gatunków, tagów, studiów itd.';

  @override
  String get adminCinemaIntrosCustom => 'Własne czołówki';

  @override
  String get adminCinemaIntrosCustomPath => 'Folder własnych czołówek';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Folder z plikami wideo. Losowo wybrany plik zostanie odtworzony po zwiastunach.';

  @override
  String get adminCinemaIntrosCodecPath => 'Folder czołówek kodeków';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Folder z plikami wideo. Plik, którego nazwa odpowiada kodekowi wideo, kodekowi dźwięku, profilowi dźwięku lub tagowi, zostanie odtworzony przed głównym materiałem.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To i serwer DLNA';

  @override
  String get adminDlnaPlayTo => 'Włącz DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby może wykrywać urządzenia w sieci i sterować nimi zdalnie.';

  @override
  String get adminDlnaServer => 'Włącz serwer DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Pozwala serwerowi strumieniować multimedia do urządzeń DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Domyślny użytkownik';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Określa, czyje biblioteki widzą podłączone urządzenia. Profil urządzenia może to nadpisać.';

  @override
  String get adminDlnaDebugLog => 'Włącz rejestrowanie debugowania DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Tworzy duże pliki dziennika. Włączaj tę opcję tylko podczas rozwiązywania problemów.';

  @override
  String get adminDrawerCameraUpload => 'Przesyłanie z aparatu';

  @override
  String get adminPageDescCameraUpload =>
      'Miejsce zapisywania zdjęć z telefonów';

  @override
  String get adminCameraUploadPath => 'Folder przesyłania z aparatu';

  @override
  String get adminCameraUploadPathHelp =>
      'Pozostaw pole puste, aby użyć domyślnego folderu. Własny folder musisz również dodać jako bibliotekę.';

  @override
  String get adminCameraUploadSubfolders =>
      'Twórz podfolder dla każdego urządzenia';

  @override
  String get adminDrawerConversions => 'Konwersje';

  @override
  String get adminPageDescConversions =>
      'Przekonwertowane multimedia i pobrane pliki';

  @override
  String get adminConversionsTempPath => 'Folder plików tymczasowych';

  @override
  String get adminConversionsTempPathHelp =>
      'Miejsce przechowywania multimediów podczas konwersji.';

  @override
  String get adminConversionsFullSpeed => 'Konwertuj z pełną prędkością';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Domyślnie konwersje działają wolniej, aby nie obciążać serwera.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Stan licencji i klucz';

  @override
  String get adminPremiereActive =>
      'Subskrypcja Premiere jest aktywna na tym serwerze.';

  @override
  String get adminPremiereInactive => 'Ten serwer nie ma klucza Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Klucz jest ustawiony, ale nieaktywny. Mógł zostać wpisany z błędem lub wygasł.';

  @override
  String get adminPremiereCurrentKey => 'Obecny klucz';

  @override
  String get adminPremiereNewKey => 'Nowy klucz';

  @override
  String get adminPremiereNewKeyHint =>
      'Wklej klucz z wiadomości e-mail dotyczącej Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Zapisz klucz';

  @override
  String get adminPremiereRemoveKey => 'Usuń klucz';

  @override
  String get adminPremiereKeyRejected =>
      'Emby zapisał klucz, ale go nie zaakceptował.';

  @override
  String get adminPremiereLoadFailed =>
      'Nie udało się wczytać stanu subskrypcji Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Wymagana subskrypcja Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Ta funkcja wymaga aktywnej subskrypcji Emby Premiere na serwerze.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Ta funkcja wymaga aktywnej subskrypcji Emby Premiere. Emby zachowa to ustawienie, ale nie użyje go, dopóki subskrypcja Premiere nie będzie aktywna.';

  @override
  String get embyPremiereLearnMore => 'Dowiedz się więcej';

  @override
  String get embyPremiereSaveAnyway => 'Zapisz mimo to';

  @override
  String get embyPremiereEnterKey => 'Wpisz klucz';

  @override
  String get adminPremiereNote =>
      'Wymaga subskrypcji Emby Premiere. Serwer zachowa to ustawienie, ale nie użyje go, dopóki subskrypcja Premiere nie będzie aktywna.';

  @override
  String adminExternalIdLabel(String name) {
    return 'Identyfikator $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Osoba';

  @override
  String get adminExternalIdTypeArtist => 'Artysta';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Wykonawca albumu';

  @override
  String get adminExternalIdTypeOtherArtist => 'Inny wykonawca';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grupa wydań';

  @override
  String get adminExternalIdTypeBook => 'Książka';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Akceleracja sprzętowa może być niestabilna w niektórych systemach. Dbaj o aktualność systemu operacyjnego i sterowników graficznych, a jeśli wideo przestanie się odtwarzać, ustaw ponownie opcję „Brak”.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Zmiany w ustawieniach metadanych dotyczą nowych treści. Aby zaktualizować istniejące treści, odśwież je na stronie szczegółów lub odśwież bibliotekę.';

  @override
  String get adminLibFetcherSettings => 'Ustawienia pobierania';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Opcje obrazów dla: $type';
  }

  @override
  String get adminLibFetchImages => 'Pobieraj obrazy';

  @override
  String get adminLibMaxBackdrops => 'Maksymalna liczba obrazów tła na pozycję';

  @override
  String get adminLibMinBackdropWidth => 'Minimalna szerokość pobieranego tła';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Pudełko';

  @override
  String get adminImageTypeBoxRear => 'Pudełko (tył)';

  @override
  String get adminImageTypeDisc => 'Płyta';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Szczegóły multimediów';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'np. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Język oryginalny';

  @override
  String get adminMetadataFieldDateAdded => 'Data dodania';

  @override
  String get adminMetadataFieldArtists => 'Artyści';

  @override
  String get adminMetadataFieldAlbumArtists => 'Wykonawcy albumu';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Nazwa serialu';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Numer odcinka';

  @override
  String get adminMetadataFieldSeasonNumber => 'Numer sezonu';

  @override
  String get adminMetadataFieldTrackNumber => 'Numer utworu';

  @override
  String get adminMetadataFieldDiscNumber => 'Numer płyty';

  @override
  String get adminMetadataFieldAirTime => 'Godzina emisji';

  @override
  String get adminMetadataFieldRuntime => 'Czas trwania w minutach';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Miejsce urodzenia';

  @override
  String get adminMetadataFieldBirthDate => 'Data urodzenia';

  @override
  String get adminMetadataFieldBirthYear => 'Rok urodzenia';

  @override
  String get adminMetadataFieldDeathDate => 'Data śmierci';

  @override
  String get adminMetadataFieldAspectRatio => 'Oryginalne proporcje obrazu';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Emisja przed sezonem';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Emisja po sezonie';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Emisja przed odcinkiem';

  @override
  String get adminMetadataNamesHelp => 'Oddziel kilka nazw średnikiem.';

  @override
  String get adminMetadataSectionRatings => 'Oceny';

  @override
  String get adminMetadataItemLocked =>
      'Metadane tego elementu są zablokowane. Odblokuj je przed identyfikacją.';

  @override
  String get adminMetadataNameOrIdRequired => 'Wpisz nazwę lub zewnętrzne ID.';

  @override
  String get adminLibMetadataReaders => 'Czytniki metadanych';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Dostawcy podobnych elementów: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Dostawcy segmentów mediów';

  @override
  String get adminLibEnableLibrary => 'Włącz bibliotekę';

  @override
  String get adminLibEnableLibraryHelp =>
      'Wyłączenie biblioteki ukryje ją we wszystkich widokach użytkowników.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Zapisuj teksty utworów w folderach z mediami';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Użyj niestandardowego separatora tagów';

  @override
  String get adminLibCustomTagDelimiters => 'Niestandardowy separator tagów';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Znaki traktowane jako separatory oddzielające tagi.';

  @override
  String get adminLibDelimiterWhitelist => 'Wyjątki od podziału tagów';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elementy pomijane przy podziale tagów, po jednym w wierszu.';

  @override
  String get adminLibDownloadLanguages => 'Języki pobierania';

  @override
  String get adminLibraryFolderRequired =>
      'Dodaj co najmniej jeden folder do tej biblioteki.';

  @override
  String get adminRenameLibraryWarning =>
      'Zmiana nazwy biblioteki spowoduje utratę wszystkich jej metadanych. Zachowaj ostrożność.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Usunąć bibliotekę „$name”? Pliki na dysku nie zostaną usunięte.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Z biblioteki zostaną usunięte następujące lokalizacje mediów:';

  @override
  String get adminRefreshMode => 'Tryb odświeżania';

  @override
  String get adminRefreshModeScan =>
      'Skanuj w poszukiwaniu nowych i zaktualizowanych plików';

  @override
  String get adminRefreshModeMissing => 'Szukaj brakujących metadanych';

  @override
  String get adminReplaceTrickplayImages =>
      'Zastąp istniejące obrazy trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Metadane są odświeżane na podstawie ustawień i usług internetowych włączonych w panelu.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown z $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tunery i przewodnik';

  @override
  String get adminLiveTvTabRecordings => 'Nagrania';

  @override
  String get adminLiveTvAddTuner => 'Dodaj tuner';

  @override
  String get adminLiveTvEditTuner => 'Edytuj tuner';

  @override
  String get adminLiveTvTunerType => 'Typ tunera';

  @override
  String get adminLiveTvDetectDevices => 'Wykryj moje urządzenia';

  @override
  String get adminLiveTvNoNewDevices => 'Nie znaleziono nowych urządzeń';

  @override
  String get adminLiveTvDrmNote =>
      'Kanały zabezpieczone DRM nie zostaną zaimportowane.';

  @override
  String get adminLiveTvTunerSaved => 'Zapisano tuner';

  @override
  String get adminLiveTvDeleteTuner => 'Usuń tuner';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Czy na pewno chcesz usunąć ten tuner?';

  @override
  String get adminLiveTvDeleteProvider => 'Usuń dostawcę przewodnika';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Czy na pewno chcesz usunąć tego dostawcę przewodnika?';

  @override
  String get adminLiveTvProviderSaved => 'Zapisano dostawcę przewodnika';

  @override
  String get adminLiveTvAddProvider => 'Dodaj dostawcę';

  @override
  String get adminLiveTvRefreshGuide => 'Odśwież dane przewodnika';

  @override
  String get adminLiveTvMapChannels => 'Mapuj kanały';

  @override
  String get adminLiveTvNoTunerChannels => 'Nie znaleziono kanałów tunera';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Ścieżka lub adres URL pliku XMLTV. Serwer odczytuje go i sprawdza dostępność aktualizacji. Za tworzenie i aktualizowanie pliku odpowiadasz samodzielnie.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Utwórz konto na stronie $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Zaloguj się';

  @override
  String get adminLiveTvSdLineup => 'Lista kanałów';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Wybierz listę kanałów. Jeśli lista jest pusta, sprawdź nazwę użytkownika, hasło i kod pocztowy.';

  @override
  String get adminLiveTvGuideDays =>
      'Liczba dni z danymi przewodnika do pobrania';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Więcej dni pozwala planować nagrania z większym wyprzedzeniem i przeglądać dłuższy program, ale pobieranie trwa wtedy dłużej. Opcja automatyczna dobiera wartość na podstawie liczby kanałów.';

  @override
  String get adminLiveTvRecordingPath => 'Domyślna ścieżka nagrań';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Miejsce zapisywania nagrań. Jeśli pole jest puste, używany jest folder danych programu serwera.';

  @override
  String get adminLiveTvStartWhenPossible => 'Rozpoczynaj, gdy to możliwe';

  @override
  String get adminLiveTvStopWhenPossible => 'Zatrzymuj, gdy to możliwe';

  @override
  String get adminLiveTvMinutesBefore => 'min przed';

  @override
  String get adminLiveTvMinutesAfter => 'min po';

  @override
  String get adminLiveTvSectionGuide => 'Dane przewodnika';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Domyślne ustawienia nagrywania';

  @override
  String get adminLiveTvSectionMetadata => 'Metadane nagrań';

  @override
  String adminUserLastActivity(String time) {
    return 'Ostatnia aktywność: $time';
  }

  @override
  String get adminCurrentPassword => 'Obecne hasło';

  @override
  String get adminChannelAccess => 'Dostęp do kanałów';

  @override
  String get adminDeviceAccess => 'Dostęp do urządzeń';

  @override
  String get adminDeleteFromAllLibraries => 'Wszystkie biblioteki';

  @override
  String get adminUserDisabledBanner =>
      'To konto użytkownika jest wyłączone. Wyłącz opcję „Wyłączone” w sekcji Uprawnienia, aby umożliwić ponowne logowanie.';

  @override
  String get adminNewPasswordEmpty => 'Nowe hasło nie może być puste';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Czas rozpoczęcia musi być wcześniejszy niż czas zakończenia';

  @override
  String get adminDashboardAlerts => 'Alerty';

  @override
  String get adminSessionGoHome => 'Przejdź do ekranu głównego';

  @override
  String get adminPlayMethodRemux => 'Remuksowanie';

  @override
  String get adminPlayMethodDirectStream => 'Strumieniowanie bezpośrednie';

  @override
  String get adminPlayMethodDirectPlay => 'Odtwarzanie bezpośrednie';

  @override
  String get adminLogLevelTrace => 'Śledzenie';

  @override
  String get adminLogLevelDebug => 'Debugowanie';

  @override
  String get adminLogLevelInformation => 'Informacja';

  @override
  String get adminLogLevelWarning => 'Ostrzeżenie';

  @override
  String get adminLogLevelError => 'Błąd';

  @override
  String get adminLogLevelCritical => 'Krytyczne';

  @override
  String get adminLogLevelNone => 'Brak';

  @override
  String get adminActivityAllUsers => 'Wszyscy użytkownicy';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Ostatnie uruchomienie: $time (czas trwania: $duration).';
  }

  @override
  String get adminTaskResultFailed => 'Nieudane';

  @override
  String get adminTaskResultCancelled => 'Anulowano';

  @override
  String get adminTaskResultAborted => 'Przerwano przez wyłączenie serwera';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Usuń wyzwalacz zadania';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Czy na pewno chcesz usunąć ten wyzwalacz zadania?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Co $minutes min';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Co $hours h';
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
  String get adminTimeLimitHours => 'Limit czasu (godziny)';

  @override
  String get adminTranscodingDecodingFor => 'Włącz dekodowanie sprzętowe dla';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Maksymalna liczba wątków używanych do transkodowania. Mniejsza liczba wątków obniża obciążenie CPU, ale może nie wystarczyć do płynnego odtwarzania.';

  @override
  String get adminTranscodingThreadMax => 'Maksimum';

  @override
  String get adminTranscodingFfmpegPath => 'Ścieżka do FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Plik wykonywalny FFmpeg uruchamiany przez serwer. Jest ustawiany na serwerze, a nie tutaj.';

  @override
  String get adminTranscodingAudioSeek => 'Strategia przewijania dźwięku';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Sposób obsługi dźwięku przez serwer podczas przewijania strumienia HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Przytnij skopiowany dźwięk';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkoduj dźwięk';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimalny czas do wznowienia audiobooka (minuty)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audiobooki zatrzymane przed tym czasem są uznawane za nieodsłuchane.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Liczba pozostałych minut audiobooka do wznowienia';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Audiobooki zatrzymane, gdy zostanie mniej niż tyle minut, są uznawane za odsłuchane.';

  @override
  String get adminBrandingSplashSection => 'Ekran powitalny';

  @override
  String get adminBrandingSectionWebClient => 'Klient webowy';

  @override
  String get adminBrandingSplashSizeHint =>
      'Własne obrazy powinny mieć proporcje 16:9 i minimalną rozdzielczość 1920×1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Ustawienia adresu serwera';

  @override
  String get adminNetworkingSectionHttps => 'Ustawienia HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Ustawienia dostępu zdalnego';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protokoły IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Wykrywanie w sieci';

  @override
  String get adminNetworkingSectionFirewall =>
      'Ustawienia zapory sieciowej i proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Numer lokalnego portu HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Numer portu TCP serwera HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Nasłuchuj na porcie HTTPS. Wymaga to również ustawienia prawidłowego certyfikatu.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Numer lokalnego portu HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Numer portu TCP serwera HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Dodaje podkatalog do adresu URL serwera, na przykład https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Powiąż z lokalnym adresem sieciowym';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Nadpisuje lokalny adres IP serwera HTTP. Zostaw puste, aby powiązać ze wszystkimi adresami. Zmiana wymaga ponownego uruchomienia.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Adresy IP lub wpisy IP/maska sieci traktowane jako lokalne na potrzeby limitów przepustowości i dostępu zdalnego. Zostaw puste, aby traktować wszystkie adresy RFC1918 jako lokalne.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Adresy IP lub nazwy hostów serwerów proxy przed tym serwerem. Wymagane do odczytu nagłówków X-Forwarded-For. Zmiana wymaga ponownego uruchomienia.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Ścieżka do własnego certyfikatu SSL';

  @override
  String get adminNetworkingCertPathHelp =>
      'Ścieżka do pliku PKCS #12 z certyfikatem i kluczem prywatnym na potrzeby TLS we własnej domenie.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Wpisz hasło, jeśli certyfikat go wymaga.';

  @override
  String get adminNetworkingAllowRemote =>
      'Zezwalaj na połączenia zdalne z tym serwerem';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Po wyłączeniu wszystkie połączenia zdalne są blokowane.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Adresy IP lub wpisy IP/maska dla sieci zdalnych. Zostaw pole puste, aby zezwolić na wszystkie adresy zdalne.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Tryb filtra zdalnych adresów IP';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Port publiczny mapowany na lokalny port HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Port publiczny mapowany na lokalny port HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Włącz automatyczne wykrywanie';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Pozwala aplikacjom wykryć ten serwer na porcie UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Użyj tego samego opublikowanego adresu URI serwera dla dostępu wewnętrznego i zewnętrznego';

  @override
  String get adminNetworkingPublishedUri => 'Opublikowany adres URI serwera';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Zastępuje adres URI podawany przez serwer na podstawie interfejsu lub adresu IP klienta.';

  @override
  String get adminNetworkingInternalUri => 'Wewnętrzny adres URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Opublikowany adres URI serwera dla dostępu wewnętrznego.';

  @override
  String get adminNetworkingExternalUri => 'Zewnętrzny adres URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Opublikowany adres URI serwera dla dostępu zewnętrznego.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Inne opublikowane adresy URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Adresy URI dla jednej podsieci lub interfejsu, zapisane jako podsieć=URI.';

  @override
  String get adminBackupsHelp =>
      'Twórz i przywracaj migawki serwera. Mogą zawierać bazę danych, metadane, napisy i obrazy trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'W zależności od rozmiaru biblioteki tworzenie kopii zapasowej może chwilę potrwać.';

  @override
  String get adminBackupTasksWarningTitle => 'Trwają zaplanowane zadania';

  @override
  String get adminBackupTasksWarning =>
      'Zatrzymaj te zadania lub poczekaj na ich zakończenie, zanim utworzysz kopię zapasową.';

  @override
  String get adminBackupArchiveNotFound =>
      'Serwer nie znalazł tego archiwum kopii zapasowej.';

  @override
  String get adminRestoreInProgress => 'Trwa przywracanie';

  @override
  String get adminRestoreWaitingForServer =>
      'Oczekiwanie na ponowną dostępność serwera.';

  @override
  String get adminRestoreSucceeded => 'Przywracanie zakończone';

  @override
  String get adminLogWatch => 'Oglądaj';

  @override
  String get adminLogStopWatching => 'Przestań oglądać';

  @override
  String get adminPluginInstallConfirmTitle => 'Potwierdź instalację wtyczki';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instalacja zewnętrznej wtyczki wiąże się z ryzykiem. Może zawierać niestabilny lub złośliwy kod i zmienić się w dowolnym momencie. Instaluj wtyczki tylko od zaufanych autorów i miej świadomość, co mogą robić – na przykład odpytywać zewnętrzne usługi, spowalniać skanowanie biblioteki lub uruchamiać zadania w tle.';

  @override
  String get adminGroupOverview => 'Przegląd';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Odtwarzanie';

  @override
  String get adminGroupPeople => 'Osoby';

  @override
  String get adminGroupSystem => 'Systemowa';

  @override
  String get adminAreasLabel => 'Sekcje administratora';

  @override
  String get adminPagesLabel => 'Strony';

  @override
  String get adminPageDescDashboard =>
      'Stan serwera, sesje i ostatnia aktywność';

  @override
  String get adminPageDescAnalytics => 'Rozmiary bibliotek, kodeki i formaty';

  @override
  String get adminPageDescActivity => 'Wszystko, co działo się na serwerze';

  @override
  String get adminPageDescTasks => 'Skanowanie, czyszczenie i ich wyzwalacze';

  @override
  String get adminPageDescLibraries => 'Foldery, skanery i dostawcy metadanych';

  @override
  String get adminPageDescDisplay =>
      'Sposób wyświetlania bibliotek użytkownikom';

  @override
  String get adminPageDescMetadata => 'Domyślny język, kraj i obrazy';

  @override
  String get adminPageDescNfo => 'Odczyt i zapis plików NFO Kodi';

  @override
  String get adminPageDescLiveTv => 'Tunery, dane przewodnika i nagrania';

  @override
  String get adminPageDescTranscoding =>
      'Akceleracja sprzętowa, kodery, mapowanie tonów';

  @override
  String get adminPageDescResume =>
      'Kiedy pozycje są uznawane za rozpoczęte lub obejrzane';

  @override
  String get adminPageDescStreaming => 'Limit przepływności zdalnej';

  @override
  String get adminPageDescTrickplay => 'Miniatury podglądu przewijania';

  @override
  String get adminPageDescUsers => 'Konta, dostęp i kontrola rodzicielska';

  @override
  String get adminPageDescDevices => 'Zalogowane urządzenia i ich nazwy';

  @override
  String get adminPageDescApiKeys => 'Klucze dla aplikacji i skryptów';

  @override
  String get adminPageDescSettings =>
      'Nazwa serwera, język, ścieżki, wydajność';

  @override
  String get adminPageDescBranding =>
      'Komunikat logowania, własny CSS, ekran powitalny';

  @override
  String get adminPageDescNetworking => 'Porty, HTTPS, LAN i dostęp zdalny';

  @override
  String get adminPageDescPlugins => 'Zainstalowane wtyczki i katalog';

  @override
  String get adminPageDescRepositories => 'Skąd pochodzą wtyczki';

  @override
  String get adminPageDescBackups =>
      'Tworzenie i przywracanie kopii zapasowych serwera';

  @override
  String get adminPageDescLogs => 'Pliki dziennika serwera';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Szukaj w ustawieniach ($count)';
  }

  @override
  String get adminSearchNoResults => 'Brak pasujących ustawień';

  @override
  String get adminSearchClear => 'Wyczyść wyszukiwanie';

  @override
  String get adminUnsavedChanges => 'Niezapisane zmiany';

  @override
  String get adminDiscard => 'Odrzuć';

  @override
  String get adminLeaveTitle => 'Odrzucić niezapisane zmiany?';

  @override
  String get adminLeaveMessage =>
      'Zmiany na tej stronie nie zostały jeszcze zapisane.';

  @override
  String get adminKeepEditing => 'Kontynuuj edycję';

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
  String get syncPlayRepeatSubtitle =>
      'Powtarzaj jedną pozycję lub całą kolejkę';

  @override
  String get syncPlayRepeatOne => 'Jeden';

  @override
  String get syncPlayShuffleSubtitle => 'Odtwarzaj kolejkę po kolei lub losowo';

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
  String get syncPlayNothingQueued => 'brak pozycji w kolejce';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Inni mogą dołączyć z ekranu SyncPlay, dopóki ta grupa istnieje.';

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
      'Oglądaj wspólnie ze wszystkimi, którzy dołączą';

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
    return 'Dostępne grupy · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Brak dostępnych grup';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Tutaj pojawią się grupy utworzone przez inne osoby na tym serwerze.';

  @override
  String get syncPlayJoinGroupQuestion => 'Dołącz do grupy SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Dołączenie do grupy SyncPlay może zastąpić bieżącą kolejkę odtwarzania. Kontynuować?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Dołączenie do grupy może zastąpić bieżącą kolejkę odtwarzania.';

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
      'Na tym urządzeniu nie ustawiono kodu PIN dla trybu dziecięcego, więc tryb dziecięcy pozostaje włączony. Możesz go wyłączyć, czyszcząc dane aplikacji.';

  @override
  String get kidsShowsTitle => 'Moje seriale';

  @override
  String get kidsShowsSayIt => 'Powiedz';

  @override
  String get kidsShowsSpellIt => 'Przeliteruj';

  @override
  String get kidsShowsEmpty => 'Nie ma tu jeszcze seriali';

  @override
  String get kidsSpellPickLetter => 'Wybierz literę';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nie ma nic o nazwie „$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Spróbuj innej litery albo wybierz jedną z propozycji';

  @override
  String get kidsMoviesTitle => 'Moje filmy';

  @override
  String get kidsMoviesEmpty => 'Nie ma tu jeszcze filmów';

  @override
  String get kidsGamesTitle => 'Moje gry';

  @override
  String get kidsGamesEmpty => 'Nie ma tu jeszcze gier';

  @override
  String kidsHomeGreeting(String name) {
    return 'Cześć, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Zapytaj: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Wysyła wiadomość z prośbą o wyłączenie trybu dziecięcego';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first lub $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Czekamy na odpowiedź ($names)';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title mówi: tak';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title mówi: nie teraz';
  }

  @override
  String get kidsModeAskEnded =>
      'Nikt nie odpowiedział. Możesz zapytać ponownie później.';

  @override
  String get kidsModeAskFailed => 'Wiadomość nie dotarła. Spróbuj ponownie.';

  @override
  String kidsAskTitle(String name) {
    return '$name chce wyjść z trybu dla dzieci';
  }

  @override
  String kidsAskBody(String name) {
    return 'Zatwierdzenie wyłączy tryb dla dzieci na urządzeniu, z którego korzysta $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Tryb dla dzieci wyłącza się dla użytkownika $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Tryb dla dzieci pozostaje włączony dla użytkownika $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title: już odpowiedziano';
  }

  @override
  String get kidsAskGone => 'Ta prośba jest już nieaktualna';

  @override
  String get kidsAskInKidsMode =>
      'To urządzenie jest w trybie dla dzieci, więc dorosły musi odpowiedzieć na własnym urządzeniu.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Wpisz kod PIN trybu dla dzieci, aby przełączyć się na profil $name';
  }

  @override
  String get kidsPlayerWords => 'Napisy na ekranie';

  @override
  String get kidsPlayerAlmostDone => 'Już prawie koniec!';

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
  String get removeFromPlaylist => 'Usuń z playlisty';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Usunąć „$item” z playlisty „$playlist”?';
  }

  @override
  String get removeFromPlaylistFailed => 'Nie udało się usunąć z playlisty';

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
  String get playerTooltipPictureInPicture => 'Obraz w obrazie';

  @override
  String get playerTooltipExitPictureInPicture => 'Zamknij obraz w obrazie';

  @override
  String get playerPlayingInPictureInPicture =>
      'Odtwarzanie w trybie obrazu w obrazie';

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
  String get contextMenuGoToSeason => 'Przejdź do sezonu';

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
  String get clientCertTitle => 'Certyfikat klienta';

  @override
  String clientCertHost(String host) {
    return 'Certyfikat dla hosta $host';
  }

  @override
  String get clientCertChooseFile => 'Wybierz plik';

  @override
  String get clientCertPassword => 'Hasło certyfikatu';

  @override
  String get clientCertStartUpload => 'Wyślij z telefonu';

  @override
  String get clientCertUploadHint =>
      'Zeskanuj ten kod telefonem lub otwórz ten adres w przeglądarce, a następnie wybierz plik i wpisz jego hasło.';

  @override
  String get clientCertStopUpload => 'Przerwij oczekiwanie';

  @override
  String get clientCertNoFileData =>
      'Nie udało się odczytać pliku. Spróbuj ponownie.';

  @override
  String get clientCertPickFailed =>
      'Nie udało się otworzyć okna wyboru pliku.';

  @override
  String get clientCertUploadFailed =>
      'Nie udało się uruchomić strony przesyłania. Spróbuj ponownie.';

  @override
  String get clientCertNoSecureStorage =>
      'To urządzenie nie ma bezpiecznego magazynu, więc certyfikatu nie można zapisać. W systemie Linux zainstaluj pakiet libsecret i spróbuj ponownie.';

  @override
  String get clientCertDecodeFailed =>
      'Nie udało się odczytać tego pliku jako certyfikatu. Upewnij się, że to plik .p12 lub .pfx.';

  @override
  String get clientCertWrongPassword =>
      'To hasło nie odblokowuje tego certyfikatu.';

  @override
  String get clientCertRequired =>
      'Ten serwer wymaga certyfikatu klienta (mTLS). Dodaj go dla tego hosta, aby kontynuować.';

  @override
  String clientCertExpired(String date) {
    return 'Certyfikat dla tego serwera wygasł $date. Zastąp go, aby kontynuować.';
  }

  @override
  String get clientCertAddButton => 'Dodaj certyfikat klienta';

  @override
  String get settingsClientCertificates => 'Certyfikaty klienta';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certyfikaty przedstawiane przez aplikację serwerom, które ich wymagają (mTLS)';

  @override
  String get clientCertSubject => 'Podmiot';

  @override
  String clientCertExpires(String date) {
    return 'Wygasa $date';
  }

  @override
  String get clientCertReplace => 'Zastąp';

  @override
  String get clientCertAdd => 'Dodaj certyfikat';

  @override
  String get clientCertAddHostPrompt =>
      'Który host serwera wymaga certyfikatu?';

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
  String get settingsDateFormat => 'Format daty';

  @override
  String get settingsDateFormatDescription =>
      'Wybierz format miesiąc–dzień, dzień–miesiąc lub domyślny dla regionu w kalendarzu i datach premier';

  @override
  String get dateFormatSystem => 'Domyślny dla regionu';

  @override
  String get dateFormatMonthDay => 'Miesiąc / dzień (lis 10)';

  @override
  String get dateFormatDayMonth => 'Dzień / miesiąc (10 lis)';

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
  String get settingsHideControlsAfter => 'Ukryj elementy sterujące po';

  @override
  String get settingsHideControlsAfterDescription =>
      'Jak długo elementy sterujące odtwarzacza pozostają na ekranie po ostatnim naciśnięciu przycisku, dotknięciu lub ruchu myszy.';

  @override
  String get settingsHdrControlsDimming =>
      'Przyciemnienie elementów sterujących w HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Biel wydaje się znacznie jaśniejsza na tle obrazu HDR, dlatego podczas jego odtwarzania elementy sterujące odtwarzacza są przyciemniane o tę wartość.';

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
      'Odtwarzaj Dolby Vision z HDR10+ jako HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Pomija warstwę Dolby Vision w plikach wideo zawierających także HDR10+. Włącz tę opcję, jeśli takie pliki odtwarzają się z dźwiękiem, ale z czarnym ekranem.';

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
  String get libraryCardTitles => 'Tytuły pod plakatami';

  @override
  String get libraryCardTitlesDescription =>
      'Pokazuj tytuł i szczegóły każdego elementu pod jego grafiką w siatkach biblioteki.';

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
      'Nie udało się pobrać tego motywu. Sprawdź połączenie i spróbuj ponownie.';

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
      'Motywy z serwera i zapisane ze sklepu z motywami. Tutaj możesz usunąć tylko motywy z tego sklepu.';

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
  String get themePreviewRevert => 'Przywróć';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Motyw $themeName ma własny układ';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Użyć jego układu także na tym urządzeniu? Zmieni to: $settings.';
  }

  @override
  String get themeLayoutUse => 'Użyj tego układu';

  @override
  String get themeLayoutKeepMine => 'Zachowaj moje';

  @override
  String get themeLayoutRestore => 'Przywróć poprzedni układ';

  @override
  String get themeLayoutScreens => 'Układ strony szczegółów';

  @override
  String get themeLayoutMediaBar => 'Układ paska multimediów';

  @override
  String get themeScreenLayouts => 'Używaj układu motywu';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Motyw $themeName układa pasek multimediów po swojemu, zastępując powyższy tryb';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Motyw $themeName układa tę stronę po swojemu, zastępując powyższy styl';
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
  String get homeRowsStyleCarousel => 'Karuzela';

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
  String get homeRowsAllRows => 'Wszystkie wiersze';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Używane przez wiersze z opcją „Jak wszystkie wiersze”';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Obraz karty dla wierszy z opcją „Jak wszystkie wiersze”';

  @override
  String get homeRowTypeCarouselDescription => 'Panel szczegółów pod wierszem';

  @override
  String get homeRowTypeModernDescription =>
      'Krótka linia informacji pod kartą';

  @override
  String get homeRowTypeClassicDescription =>
      'Wybierz typ obrazu, szczegóły u góry strony głównej';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Karty zachowują proporcje, bez szczegółów';

  @override
  String get homeRowFollowAllRows => 'Jak wszystkie wiersze';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Obecnie: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Jak wszystkie wiersze ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Szczegóły włączone';

  @override
  String get homeRowDetailsOff => 'Szczegóły wyłączone';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Pokazuj szczegóły zaznaczonego elementu w panelu pod wierszem';

  @override
  String get homeRowDetailsModernDescription =>
      'Pokazuj oceny i opis zaznaczonego elementu pod jego kartą';

  @override
  String get homeRowDetailsClassicDescription =>
      'Pokazuj szczegóły zaznaczonego elementu u góry strony głównej';

  @override
  String get homeRowImageTypeDescription => 'Obraz karty dla tego wiersza';

  @override
  String get homeRowOptions => 'Opcje';

  @override
  String get homeRowShowOnHome => 'Pokaż na stronie głównej';

  @override
  String get homeRowMusicNote =>
      'Wiersze muzyczne mają kwadratowe okładki i nigdy nie pokazują szczegółów, dlatego opcje „Karuzela”, „Typ obrazu” i „Szczegóły” są tu niedostępne.';

  @override
  String get homeRowMyMediaNote =>
      'Sekcja „Moje media” zachowuje kafelki bibliotek i nigdy nie pokazuje szczegółów, dlatego opcje „Karuzela”, „Typ obrazu” i „Szczegóły” są tu niedostępne.';

  @override
  String get homeRowMergedNextUpNote =>
      'Połączono z wierszem „Oglądaj dalej”, który określa jego wygląd.';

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
  String get sinceYouWatched => 'Po obejrzeniu';

  @override
  String get sinceYouWatchedRowTitle => 'Ponieważ obejrzano';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Po obejrzeniu „$title”';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Wiersz „Po obejrzeniu” $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Wyświetlaj wiersze „Po obejrzeniu”';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Pokaż i dostosuj wiersze „Po obejrzeniu” w sekcjach strony głównej.';

  @override
  String get sinceYouWatchedSource => 'Źródło rekomendacji';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Wybierz źródło rekomendacji (własny algorytm lokalny Moonfin, rekomendacje z serwera multimediów lub wskaźniki podobieństwa TMDb. Uwaga: rekomendacje online wymagają integracji z Seerr).';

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
      'Wybierz typ polecanych treści';

  @override
  String get sinceYouWatchedSourceItem => 'Pozycja źródłowa';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Wybierz element źródłowy, na podstawie którego będą tworzone rekomendacje';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Ostatnio oglądane';

  @override
  String get sinceYouWatchedNumRows => 'Liczba wierszy do dodania';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Wybierz liczbę wyświetlanych wierszy „Ponieważ obejrzano” (1–5)';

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
  String get sorting => 'Sortowanie';

  @override
  String get imdbRowsSorting => 'Sortowanie wierszy IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Sortuj wiersze IMDb według nazwy, daty premiery, oceny i nie tylko.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sortuj wiersze IMDb rosnąco lub malejąco.';

  @override
  String get tmdbRowsSorting => 'Sortowanie wierszy TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Sortuj wiersze TMDB według nazwy, daty premiery, oceny i nie tylko.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sortuj wiersze TMDB rosnąco lub malejąco.';

  @override
  String get seerrRowsSorting => 'Sortowanie wierszy Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Sortuj wiersze Seerr według nazwy, daty premiery, oceny i nie tylko.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sortuj wiersze Seerr rosnąco lub malejąco.';

  @override
  String get externalRowSortDefault => 'Domyślne (kolejność na liście)';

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
  String get hevcSoftwareDirectPlay =>
      'Odtwarzanie bezpośrednie HEVC (dekodowanie programowe)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Odtwarzaj pliki HEVC do 1080p bezpośrednio z oryginału, zamiast zlecać serwerowi transkodowanie. Ten model Apple TV dekoduje je programowo, więc wymagające pliki 10-bitowe lub o wysokiej przepływności mogą się przycinać.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Odtwarzanie bezpośrednie 4K AV1 (dekodowanie programowe)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Odtwarzaj pliki AV1 powyżej 1080p, w tym HDR10, bezpośrednio z oryginału, zamiast zlecać serwerowi transkodowanie. To urządzenie dekoduje AV1 programowo, więc wymagające pliki 4K lub o wysokiej przepływności mogą się przycinać.';

  @override
  String get cadenceSlowdown => 'Płynne 24 fps na telewizorze 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Gdy opcja Dopasuj częstość klatek jest wyłączona, odtwarzaj wideo 24 fps o 0,1% wolniej, aby dopasować je do telewizora bez gubienia klatek. Nie działa, gdy dźwięk jest przekazywany do amplitunera.';

  @override
  String get upscaleLowResolutionVideo => 'Skalowanie wideo poniżej 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Wyostrza wideo SD i 720p, dopasowując je do ekranu. Wymaga iOS, tvOS lub macOS 26 i zużywa więcej energii. HDR i Dolby Vision są odtwarzane jak zwykle.';

  @override
  String get upscaleFullHdVideo => 'Skalowanie wideo 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Wyostrza wideo 1080p na ekranach o wyższej rozdzielczości, takich jak telewizory 4K. Wymaga iOS, tvOS lub macOS 26 i zużywa więcej energii. Na Apple TV dźwięk Dolby Atmos w Dolby Digital Plus jest odtwarzany jako zwykły dźwięk przestrzenny.';

  @override
  String get upscaleAnimationLineArt => 'Skalowanie konturowe anime';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Używa algorytmu skalowania przeznaczonego do animacji rysunkowej dla tytułów animowanych i wszystkich pozycji z gatunku „Anime” w rozdzielczości do 1080p. Wymaga iOS, tvOS lub macOS 26 i zużywa więcej energii.';

  @override
  String get hdrToneMapping => 'Mapowanie tonów HDR';

  @override
  String get hdrToneMappingDescription =>
      'Ustaw szczytową jasność ekranu, aby tytuły HDR10 o wyższej jasności były mapowane tonalnie przez Moonfin zamiast przez ekran. Wymaga tvOS lub macOS 26. Dolby Vision i HDR10+ są odtwarzane jak zwykle. Na Apple TV dźwięk Dolby Atmos w Dolby Digital Plus jest odtwarzany jako zwykły dźwięk przestrzenny.';

  @override
  String get binauralHeadphones => 'Dźwięk binauralny dla słuchawek';

  @override
  String get binauralHeadphonesSubtitle =>
      'Odtwarza dźwięk 5.1 i 7.1 jako stereo 3D, dzięki czemu dźwięk przestrzenny dobiega ze wszystkich stron. Działa tylko po podłączeniu słuchawek.';

  @override
  String get atmosSpeakerLayout => 'Układ głośników Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Zachowuje Dolby Atmos w materiałach dekodowanych bezpośrednio przez Apple TV, takich jak AV1. Wybierz układ głośników amplitunera lub soundbara albo pozostaw opcję wyłączoną, jeśli sprzęt nie obsługuje Atmos.';

  @override
  String get loudnessTarget => 'Docelowa głośność';

  @override
  String get loudnessTargetDescription =>
      'Podgłaśnia cicho zmiksowane filmy i seriale do równej głośności. Nigdy niczego nie ścisza. Gdy ta opcja jest włączona, Atmos odtwarza się jako zwykły dźwięk przestrzenny, a przekazywanie dźwięku zostaje wyłączone.';

  @override
  String get loudnessTargetStandard => 'Standardowa (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Głośna (-16 LUFS)';

  @override
  String get bufferAhead => 'Buforowanie z wyprzedzeniem';

  @override
  String get bufferAheadDescription =>
      'Określa, jaka część wideo jest wczytywana z wyprzedzeniem podczas odtwarzania. Większa wartość pomaga przy słabszym połączeniu, ale zajmuje więcej miejsca. Nie dotyczy telewizji na żywo ani transkodowanego wideo.';

  @override
  String get bufferAheadWholeVideo => 'Całe wideo';

  @override
  String get cadenceTipTitle => 'Włącz „Dopasuj częstość klatek”';

  @override
  String get cadenceTipMessage =>
      'To wideo nie może być odtwarzane płynnie przy bieżącym odświeżaniu telewizora. Na Apple TV otwórz Ustawienia > Wideo i dźwięk > Dopasuj zawartość i włącz „Dopasuj częstość klatek”.';

  @override
  String get cadenceTipSlowdownHint =>
      'Albo włącz opcję „Płynne 24 fps na telewizorze 60 Hz” w aplikacji Moonfin w sekcji Odtwarzanie > Jakość i dekodowanie.';

  @override
  String get useExternalPlayer => 'Zawsze używaj zewnętrznego odtwarzacza';

  @override
  String get useExternalPlayerSubtitle =>
      'Otwieraj odtwarzanie wideo w wybranej zewnętrznej aplikacji na Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Tylko telewizja na żywo';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Używaj odtwarzacza zewnętrznego do telewizji na żywo, a wszystko inne odtwarzaj w odtwarzaczu wbudowanym.';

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
  String get rewindSubtitles => 'Napisy przy krótkim przewinięciu wstecz';

  @override
  String get rewindSubtitlesDescription =>
      'Gdy napisy są wyłączone, cofnięcie o 30 sekund lub mniej pokaże je do czasu powrotu do wcześniejszego momentu.';

  @override
  String get quickSubtitleToggle => 'Szybkie przełączanie napisów';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Gdy elementy sterujące są ukryte, naciśnij strzałkę w górę lub krótko naciśnij przycisk CC na pilocie, aby włączyć lub wyłączyć napisy. Przytrzymaj CC, aby wybrać ścieżkę.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Stuknij przycisk napisów, aby włączyć lub wyłączyć napisy. Przytrzymaj go, aby wybrać ścieżkę.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Naciśnij klawisz C lub kliknij przycisk napisów, aby włączyć lub wyłączyć napisy. Przytrzymaj przycisk, aby wybrać ścieżkę.';

  @override
  String get quickSubtitleToggleToast => 'Powiadomienie o przełączeniu napisów';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Pokazuj krótkie powiadomienie podczas szybkiego przełączania napisów.';

  @override
  String get playerSubtitlesOff => 'Napisy: wyłączone';

  @override
  String playerSubtitlesOn(String track) {
    return 'Napisy: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Brak dostępnych napisów';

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
  String get personWebsite => 'Oficjalna strona';

  @override
  String get watchWithGroup => 'Oglądaj z grupą';

  @override
  String get watchPartyGroupSubtitles => 'Napisy dla wszystkich';

  @override
  String get watchPartyOwnSubtitles => 'Wybór każdego uczestnika';

  @override
  String get watchPartyLobby => 'W poczekalni';

  @override
  String get watchPartyUpNextLabel => 'Następne';

  @override
  String get watchPartyRoomSettings => 'Ustawienia pokoju';

  @override
  String get watchPartyCodeOrLink => 'Kod pokoju lub link z zaproszeniem';

  @override
  String get watchPartyCopyInvite => 'Skopiuj link zaproszenia';

  @override
  String get watchPartyInviteCopied => 'Skopiowano link zaproszenia';

  @override
  String get watchPartyLetEveryoneVote => 'Pozwól wszystkim głosować na filmy';

  @override
  String get watchPartyVoteHelp =>
      'Dodaj filmy do głosowania, a potem włącz wybrany. Odcinki seriali nadal wybierasz samodzielnie.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Zagłosuj na to, co chcesz obejrzeć. Gospodarz uruchomi jeden z tytułów.';

  @override
  String get watchPartySearchMovies => 'Szukaj filmów';

  @override
  String get watchPartyNoSuggestions => 'Nie ma jeszcze filmów do głosowania.';

  @override
  String get watchPartySuggested =>
      'Dodano do głosowania we wspólnym oglądaniu';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count głosu',
      many: '$count głosów',
      few: '$count głosy',
      one: '$count głos',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Wspólne oglądanie';

  @override
  String get watchPartyUnavailable =>
      'Ten serwer nie obsługuje funkcji „Wspólne oglądanie”.';

  @override
  String get watchPartyRoomCode => 'Kod pokoju';

  @override
  String get watchPartyStart => 'Rozpocznij wspólne oglądanie';

  @override
  String get watchPartyPickTitle =>
      'Otwórz tytuł i wybierz „Oglądaj w grupie”, aby zdecydować, co obejrzycie.';

  @override
  String get watchPartyWaitingForHost => 'Oczekiwanie na wybór gospodarza.';

  @override
  String get watchPartyShareCode =>
      'Inni mogą dołączyć za pomocą tego kodu na ekranie „Wspólne oglądanie”.';

  @override
  String get watchPartyReconnecting => 'Ponowne łączenie...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Uruchom dla wszystkich';

  @override
  String watchPartyResumeAt(String time) {
    return 'Wznów od $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Odtwórz od początku';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Moment zatrzymania użytkownika $name, czyli najwcześniejszy punkt w grupie.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Najwcześniejszy moment, do którego ktoś z obecnych dotarł.';

  @override
  String get watchPartyResumeYours =>
      'Moment, w którym przerwano. Wszyscy zaczną właśnie stąd.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoby jeszcze nie zaczęło oglądać.',
      many: '$count osób jeszcze nie zaczęło oglądać.',
      few: '$count osoby jeszcze nie zaczęły oglądać.',
      one: '$count osoba jeszcze nie zaczęła oglądać.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Wróć do poczekalni';

  @override
  String get watchPartyGuestsCanPause => 'Goście mogą odtwarzać i wstrzymywać';

  @override
  String get watchPartyEnd => 'Zakończ dla wszystkich';

  @override
  String get watchPartyEnded => 'Wspólne oglądanie zostało zakończone.';

  @override
  String get watchPartyStaged => 'Wybrano do wspólnego oglądania';

  @override
  String watchPartyUpNext(String title) {
    return 'Następne: $title';
  }

  @override
  String get watchParties => 'Włącz SyncPlay';

  @override
  String get watchPartyStartWith => 'Tryb wspólnego oglądania';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Czat, reakcje i głosowanie. Działa na Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Wbudowana funkcja Jellyfin. Znajomi w innych aplikacjach Jellyfin mogą dołączyć.';

  @override
  String get watchPartyServiceNote =>
      'Możesz dołączać do obu rodzajów pokojów. To ustawienie decyduje tylko o tym, jaki uruchamiasz.';

  @override
  String get watchPartyDuringParty => 'Podczas wspólnego oglądania';

  @override
  String get watchPartyChatOverlay => 'Pokazuj czat na wideo';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nowe wiadomości pojawiają się na kilka sekund';

  @override
  String get watchPartyAlerts => 'Powiadomienia o wspólnym oglądaniu';

  @override
  String get watchPartyAlertsSubtitle =>
      'Powiadamiaj, gdy ktoś na tym serwerze rozpocznie wspólne oglądanie';

  @override
  String get watchPartyJoinWithCode => 'Dołącz za pomocą kodu';

  @override
  String get watchPartyOnThisServer => 'Na tym serwerze';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Na tym serwerze: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Aby dołączyć, musisz mieć dostęp do tego tytułu. Pokój zamyka się, gdy opuści go ostatnia osoba.';

  @override
  String get watchPartyRoomsEmpty =>
      'Tutaj pojawią się wspólne seanse, do których możesz dołączyć. Masz od kogoś kod? Wybierz „Dołącz z kodem”.';

  @override
  String get watchPartyPasteHint =>
      'Możesz też wkleić tutaj link zaproszenia. Na telefonie link otworzy Moonfin bezpośrednio w sesji wspólnego oglądania.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoby ogląda',
      many: '$count osób ogląda',
      few: '$count osoby oglądają',
      one: '$count osoba ogląda',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Wspólne oglądanie: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Wspólne sterowanie';

  @override
  String get watchPartyVotingNow => 'Głosowanie nad wyborem tytułu';

  @override
  String get watchPartyNeedsMoonbase =>
      'Wspólne oglądanie wymaga wtyczki Moonbase na tym serwerze';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Poproś administratora serwera o zainstalowanie wtyczki Moonbase. W Jellyfin funkcja SyncPlay nadal działa bez niej.';

  @override
  String get watchPartyWrongPin => 'Nieprawidłowy kod PIN. Spróbuj ponownie.';

  @override
  String get watchPartyTooManyTries => 'Zbyt wiele prób. Poczekaj chwilę.';

  @override
  String get watchPartyFull => 'W tej grupie nie ma już wolnych miejsc.';

  @override
  String get watchPartyNoSuchCode => 'Nie ma pokoju o tym kodzie.';

  @override
  String get watchPartyNoAccess => 'Nie masz dostępu do tego, co oglądają.';

  @override
  String get watchPartyRemoved =>
      'Gospodarz usunął Cię ze wspólnego oglądania.';

  @override
  String get watchPartyYours => 'Twoje wspólne oglądanie';

  @override
  String get watchPartyInviteHint =>
      'Wklej go na dowolnym czacie. Otwiera stronę na tym serwerze z przyciskiem „Otwórz w Moonfin”.';

  @override
  String get watchPartySendInvite => 'Wyślij zaproszenie';

  @override
  String get watchPartyScanInvite =>
      'Zeskanuj kod telefonem, aby uzyskać link z zaproszeniem, i wyślij go dalej. Możesz też po prostu udostępnić sam kod.';

  @override
  String get watchPartyStartsTogether =>
      'Odtwarzanie czeka na każdego uczestnika, maksymalnie 10 sekund, a potem odlicza 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Zsynchronizowano';

  @override
  String get watchPartyStatusCatchingUp => 'Nadrabianie opóźnienia';

  @override
  String get watchPartyStatusBuffering => 'Buforowanie';

  @override
  String get watchPartyStatusNotWatching => 'Nie ogląda';

  @override
  String get watchPartyStatusReady => 'Gotowy';

  @override
  String get watchPartyStatusJoining => 'Dołączanie';

  @override
  String get watchPartyHost => 'Gospodarz';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Oczekiwanie na odtwarzacz użytkownika $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oczekiwanie na $count odtwarzacza',
      many: 'Oczekiwanie na $count odtwarzaczy',
      few: 'Oczekiwanie na $count odtwarzacze',
      one: 'Oczekiwanie na $count odtwarzacz',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Rozpoczynanie mimo to za $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Zaczynamy razem';

  @override
  String watchPartyToastPaused(String name) {
    return '$name wstrzymuje odtwarzanie';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name wznawia odtwarzanie';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name przewija do $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name dołącza';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name wychodzi';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name przełącza na: $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Jesteś teraz gospodarzem';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name jest teraz gospodarzem';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Wszyscy mogą teraz sterować odtwarzaniem';

  @override
  String get watchPartyToastHostControls =>
      'Odtwarzaniem steruje teraz tylko gospodarz';

  @override
  String get watchPartyOnlyHostControls =>
      'Tylko gospodarz może sterować odtwarzaniem.';

  @override
  String get watchPartyToastReconnecting => 'Ponowne łączenie z pokojem...';

  @override
  String get watchPartyToastReconnected => 'Z powrotem we wspólnym oglądaniu';

  @override
  String watchPartyToastEnded(String name) {
    return 'Wspólne oglądanie zakończone przez użytkownika $name';
  }

  @override
  String get watchPartyChat => 'Czat';

  @override
  String get watchPartySendToParty => 'Wyślij do grupy';

  @override
  String get watchPartyBackToClose => 'Cofnij, aby zamknąć';

  @override
  String get watchPartyType => 'Typ';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Nie ma mowy';

  @override
  String get watchPartyReplyPausePlease => 'Pauza, proszę';

  @override
  String get watchPartyReplyBrb => 'Zaraz wracam';

  @override
  String get watchPartyReplyAgain => 'Jeszcze raz!';

  @override
  String get watchPartyReactionLove => 'Uwielbiam';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Smutek';

  @override
  String get watchPartyReactionFire => 'Ogień';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Ustaw jako gospodarza';

  @override
  String get watchPartyEveryoneControls => 'Wszyscy mogą sterować odtwarzaniem';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Każdy może odtwarzać, wstrzymywać i przewijać';

  @override
  String get watchPartyRoomPin => 'PIN pokoju';

  @override
  String get watchPartyRoomPinHint => 'Wymagaj kodu PIN przed dołączeniem';

  @override
  String get watchPartyPinDigits => 'Od 4 do 8 cyfr';

  @override
  String get watchPartyLeave => 'Opuść';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Opuść · prowadzi: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name rozpoczyna wspólne oglądanie';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count osoby w poczekalni',
      many: '$title · $count osób w poczekalni',
      few: '$title · $count osoby w poczekalni',
      one: '$title · $count osoba w poczekalni',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Jest na pierwszym miejscu w sekcji Wspólne oglądanie na stronie głównej';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'To zaproszenie dotyczy serwera, którego jeszcze nie masz na liście: $address. Dodaj go i zaloguj się, aby dołączyć.';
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
  String get analyticsLibraryShare => 'Udział pozycji według biblioteki';

  @override
  String get analyticsTopRating => 'Najczęstsza ocena';

  @override
  String get analyticsTypicalRuntime => 'Typowy czas trwania';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% pozycji';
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
    return 'Przepływność pliku ($fileBitrate) przekracza limit strumieniowania ustawiony na serwerze ($maxBitrate).';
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
  String get sortServerOrder => 'Kolejność z serwera';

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
    return 'Sortowanie: $option';
  }

  @override
  String get playlistSortOptions => 'Opcje sortowania playlisty';

  @override
  String playlistSortPill(String sort) {
    return 'Sortowanie: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtr: $filter';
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
  String get libraryFolderView => 'Widok folderów';

  @override
  String get personalRatingStyle => 'Styl ocen użytkownika';

  @override
  String get personalRatingThumbs => 'Lubię / Nie lubię';

  @override
  String get personalRatingStars => '5 gwiazdek';

  @override
  String get personalRatingNumeric => 'Skala 10-punktowa';

  @override
  String get personalRatingIntervals => 'Stopniowanie ocen';

  @override
  String get personalRatingIntervalWhole => 'Całe (1)';

  @override
  String get personalRatingIntervalHalf => 'Połówki (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Ćwiartki (0,25)';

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
  String get seerrStatusReturning => 'Powrót';

  @override
  String get seerrStatusPlanned => 'Planowane';

  @override
  String get seerrStatusInProduction => 'W produkcji';

  @override
  String get seerrStatusCanceled => 'Anulowano';

  @override
  String get seerrStatusPilot => 'Pilot';

  @override
  String seerrReleasedDecade(int year) {
    return 'lata $year';
  }

  @override
  String seerrReleasedBefore(int year) {
    return 'Przed $year';
  }

  @override
  String seerrMinimumValue(int value) {
    return '$value+';
  }

  @override
  String seerrRuntimeUnder(String duration) {
    return 'Poniżej $duration';
  }

  @override
  String seerrRuntimeBetween(String from, String to) {
    return '$from do $to';
  }

  @override
  String seerrRuntimeOver(String duration) {
    return 'Powyżej $duration';
  }

  @override
  String get subtitleHdrSeparate => 'Osobny styl HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Biel jest w HDR znacznie jaśniejsza niż w SDR, dlatego ciemniejszy styl pomaga ograniczyć oślepiający efekt';

  @override
  String get subtitleBold => 'Pogrubiony tekst';

  @override
  String get subtitleStrokeWidth => 'Grubość obrysu tekstu';

  @override
  String get subtitleFont => 'Czcionka';

  @override
  String get subtitleFontDescription =>
      'Czcionki są pobierane z Google Fonts przy pierwszym wyborze';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Nie udało się pobrać czcionki $font';
  }

  @override
  String get subtitleShadow => 'Cień tekstu';

  @override
  String get subtitleShadowIntensity => 'Intensywność cienia';

  @override
  String get subtitleShadowOffset => 'Przesunięcie cienia';

  @override
  String get subtitleShadowBlur => 'Rozmycie cienia';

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
      'Przełącz widoczność opisów mediów';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Ukryj opisy mediów na wybranych stronach szczegółów.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Widoczność opisów mediów';

  @override
  String get hideMediaDescriptionMovie => 'Strony filmów';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Ukryj opisy na stronach szczegółów filmów';

  @override
  String get hideMediaDescriptionShow => 'Strony seriali';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Ukryj opisy na stronach szczegółów seriali';

  @override
  String get hideMediaDescriptionSeason => 'Strony sezonów';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Ukryj opisy na stronach szczegółów sezonów';

  @override
  String get hideMediaDescriptionEpisode => 'Strony odcinków';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Ukryj opisy na stronach szczegółów odcinków, listach odcinków sezonu i w panelu odtwarzacza';

  @override
  String get hideMediaDescriptionBoxSet => 'Strony kolekcji';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Ukryj opisy na stronach kolekcji i zestawów';

  @override
  String get detailUseSeriesThumbnails => 'Używaj miniatur serialu';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Zastąp wszystkie miniatury na klasycznym ekranie szczegółów miniaturą serialu';

  @override
  String get minimalistEpisodeDetails =>
      'Szczegóły odcinka w stylu minimalistycznym';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Pokazuj opis, czas trwania i postęp każdego odcinka na kartach odcinków w stylu minimalistycznym.';

  @override
  String get hideHomeMediaDescription => 'Ukryj opis';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Ukryj opis filmu lub odcinka.';

  @override
  String get hideHomeWatchProgress => 'Ukryj postęp oglądania';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Ukryj pasek postępu na plakatach rozpoczętych tytułów.';

  @override
  String get hideHomeUnwatchedCount => 'Ukryj licznik nieobejrzanych';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Ukryj plakietkę z liczbą odcinków pozostałych do obejrzenia.';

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
      'Plakaty z dużym panelem szczegółów poniżej.';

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
  String get setupStyleStage => 'Scena';

  @override
  String get setupDetailStageHint =>
      'Plakat na pierwszym planie, przycisk odtwarzania pod nim i szczegóły obok.';

  @override
  String get setupStylePremiere => 'Premiera';

  @override
  String get setupDetailPremiereHint =>
      'Tytuł wyśrodkowany na pełnoekranowym tle, a reszta treści poniżej.';

  @override
  String get setupStyleQuickLook => 'Szybki podgląd';

  @override
  String get setupDetailQuickLookHint =>
      'Wysuwany panel nad bieżącym ekranem z przyciskiem odtwarzania i podstawowymi informacjami — pełną stronę otworzysz jednym naciśnięciem.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Tytuł w półprzezroczystym oknie na rozmytej grafice, z kartami pod przyciskami.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Podświetlane zakładki nad tytułem, przycisk odtwarzania w kształcie biletu i każda sekcja strony w osobnej zakładce.';

  @override
  String get marqueeNowShowing => 'Teraz na ekranie';

  @override
  String get marqueeDirectorsWriters => 'Reżyserzy i scenarzyści';

  @override
  String get marqueePartOf => 'Część kolekcji';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Odc. $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'O$first-$last';
  }

  @override
  String get marqueeDirectPlayYes =>
      'Odtwarzanie bezpośrednie na tym urządzeniu';

  @override
  String get marqueeEpisodeDetails => 'Szczegóły odcinka';

  @override
  String get marqueeOpenSeason => 'Otwórz sezon';

  @override
  String get marqueeNowReading => 'Teraz czytane';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, tom $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Rozdział $number z $count';
  }

  @override
  String get marqueePerson => 'Osoba';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'W $count tytułu',
      many: 'W $count tytułach',
      few: 'W $count tytułach',
      one: 'W $count tytule',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Wkrótce';

  @override
  String get marqueeNotInLibrary => 'Brak w twojej bibliotece';

  @override
  String marqueeRequestedOn(String date) {
    return 'Wysłano prośbę: $date';
  }

  @override
  String get marqueeArtist => 'Artysta';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu',
      many: '$count elementów',
      few: '$count elementy',
      one: '$count element',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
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
  String marqueeFilmOf(int position, int count) {
    return '$position z $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count w twojej bibliotece';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodowane na tym urządzeniu';

  @override
  String get setupNavbarStyleQuestion => 'Jak ma wyglądać dolny pasek?';

  @override
  String get setupTopNavbarStyleQuestion => 'Jak ma wyglądać górny pasek?';

  @override
  String get setupSidebarStyleQuestion => 'Jak ma wyglądać pasek boczny?';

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
    return 'Krok $current z $total';
  }

  @override
  String get setupCurrent => 'Aktualny';

  @override
  String get setupMoonbaseTitle => 'Dodaj Moonbase do serwera';

  @override
  String get setupMoonbaseHint =>
      'Bezpłatna wtyczka serwerowa odblokowująca więcej możliwości Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase jest darmowy i działa na twoim serwerze. Dzięki niemu Moonfin zyskuje:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Tylko administrator serwera może to zainstalować. Wyślij mu ten link.';

  @override
  String get setupMoonbaseManualSteps =>
      'Instalacja na serwerze wymaga kilku kroków. Wszystkie znajdziesz pod tym linkiem.';

  @override
  String get setupMoonbaseInstalling => 'Instalowanie Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase został zainstalowany. Włączy się po ponownym uruchomieniu serwera, co przerwie obecnie odtwarzane treści.';

  @override
  String get setupMoonbaseRestarting =>
      'Serwer uruchamia się ponownie. Moonbase włączy się, gdy serwer będzie znów dostępny.';

  @override
  String get moonbaseFeatureSync =>
      'Ustawienia synchronizowane między urządzeniami';

  @override
  String get moonbaseFeatureRatings => 'Dodatkowe oceny i recenzje TMDB';

  @override
  String get moonbaseFeatureRows => 'Własne wiersze z ulubionych list';

  @override
  String get moonbaseFeatureGames => 'Gry retro z synchronizacją zapisów';

  @override
  String get moonbaseFeatureCalendar => 'Kalendarz nadchodzących premier';

  @override
  String get moonbaseFeatureCollections =>
      'Własna kolejność dla każdej kolekcji';

  @override
  String get moonbaseFeatureMessages => 'Wiadomości od administratora serwera';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Nie udało się zainstalować Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Góra i dół: podgląd · OK: wybór · Cofnij dwukrotnie: pominięcie';

  @override
  String get setupNavbarTopHint => 'Karty u góry ekranu.';

  @override
  String get setupNavbarLeftHint => 'Wąski pasek ikon wzdłuż lewej krawędzi.';

  @override
  String get setupNavbarBottomHint =>
      'Karty wzdłuż dolnej krawędzi, w zasięgu kciuka.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Duża grafika z tytułem, szczegółami i opisem nałożonymi na obraz.';

  @override
  String get setupMediaBarMakdHint =>
      'Duża grafika z wyeksponowanym logo tytułu.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Tytuły ustawione jak grzbiety książek na półce, z wyróżnionym tytułem zwróconym okładką do przodu.';

  @override
  String get setupMediaBarGalleryHint =>
      'Wyróżniony tytuł jest rozwinięty, a obok niego w szeregu widać kilka kolejnych.';

  @override
  String get setupMediaBarBannerHint =>
      'Niższy baner nad wierszami, dzięki czemu więcej z nich mieści się na ekranie.';

  @override
  String get setupMediaBarAyaHint =>
      'Grafika w obramowanym panelu na pierwszym planie, a Twoje wiersze tuż pod spodem.';

  @override
  String get setupMediaBarOffHint =>
      'Brak wyróżnionej sekcji. Strona główna otwiera się od razu na twoich rzędach.';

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
  String get bookFoldersAsSeries => 'Traktuj foldery z książkami jako serie';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Traktuj foldery z książkami jako serie, zamiast opierać się na metadanych poszczególnych książek';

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
      'Gdy obejrzysz odcinek na dowolnym urządzeniu, Moonfin pobierze kolejne. Pobrane w ten sposób odcinki są usuwane po obejrzeniu.';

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
      'Kiedy usuwać odcinki pobrane dla obserwowanych seriali po ich obejrzeniu';

  @override
  String get removeWatchedDownloads => 'Usuwanie obejrzanych pobrań';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kiedy usuwać ręcznie pobrane odcinki i filmy. Usuwane są tylko te obejrzane po włączeniu tej opcji';

  @override
  String get removeWatchedAsk => 'Pytaj mnie';

  @override
  String get deleteFinishedDownloadTitle => 'Usunąć to pobranie?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Obejrzano: $title. Możesz usunąć pobranie, aby zwolnić miejsce, albo zachować je i nie wyświetlać więcej tego pytania.';
  }

  @override
  String get notNow => 'Nie teraz';

  @override
  String get keepDownloaded => 'Zachowaj pobrane';

  @override
  String get keepDownloadedSubtitle =>
      'Nigdy nie usuwaj automatycznie po obejrzeniu';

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
  String get cinemaSkipPrerolls => 'Przycisk pomijania w trybie kinowym';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Pokazuj przycisk „Pomiń” podczas zwiastunów, reklam i innych materiałów przed seansem w trybie kinowym.';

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
  String get arrangeRows => 'Układanie wierszy';

  @override
  String get arrangeRowsSubtitle =>
      'Włączaj i wyłączaj wiersze oraz przesuwaj je strzałkami w lewo i w prawo';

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
  String get advancedPlaybackOpenInExternalPlayer =>
      'Otwórz w odtwarzaczu zewnętrznym';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodowanie strumienia: wysoka jakość (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkodowanie strumienia: średnia jakość (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodowanie strumienia: niska jakość (480p)';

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
  String get settingsSeerrHomePageRowsSection =>
      'Wiersze Seerr na stronie głównej';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Zapisane własne wiersze strony głównej';

  @override
  String get settingsRewatchSection => 'Obejrzyj ponownie';

  @override
  String get favoritesSwitchViewSection => 'Zmiana widoku';

  @override
  String get playerSettingsSubtitle =>
      'Sterowanie, przewijanie, przyciski odtwarzacza i podgląd podczas przewijania';

  @override
  String get siloPasswordChangeTitle => 'Ustaw nowe hasło';

  @override
  String get siloPasswordChangeMessage =>
      'To konto ma hasło tymczasowe. Ustaw nowe, aby dokończyć logowanie.';

  @override
  String get siloPasswordChangeNew => 'Nowe hasło';

  @override
  String get siloPasswordChangeConfirm => 'Potwierdź nowe hasło';

  @override
  String get siloPasswordChangeSubmit => 'Zmień hasło';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Użyj co najmniej $count znaku',
      many: 'Użyj co najmniej $count znaków',
      few: 'Użyj co najmniej $count znaków',
      one: 'Użyj co najmniej $count znaku',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'To hasło jest za długie';

  @override
  String get siloPasswordChangeMismatch => 'Hasła nie są takie same';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Wybierz hasło inne niż tymczasowe';

  @override
  String get siloPasswordChangeFailed =>
      'Nie udało się zmienić hasła. Spróbuj ponownie.';

  @override
  String get siloPasswordChangeUnavailable =>
      'To konto ma hasło tymczasowe, a ten serwer nie pozwala na jego zmianę tutaj. Zmień je w aplikacji internetowej Silo, a następnie zaloguj się ponownie.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Hasło zostało zmienione. Zaloguj się przy użyciu nowego hasła.';

  @override
  String get siloServerRowSubtitle => 'Z twojego serwera';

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
  String get librarySortAlbumArtist => 'Wykonawca albumu';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artysta';

  @override
  String get librarySortTrackNumber => 'Numer utworu';

  @override
  String get librarySortGenre => 'Gatunek';

  @override
  String get librarySortFoldersFirst => 'Najpierw foldery';

  @override
  String get librarySortLength => 'Czas trwania';

  @override
  String get homeScreenBackdrop => 'Tło ekranu głównego';

  @override
  String get homeScreenBackdropFullScreen => 'Pełny ekran';

  @override
  String get homeScreenBackdropCorner => 'Narożnik';

  @override
  String get homeScreenBackdropTop => 'Góra';

  @override
  String get detailsScreenBackdrop => 'Tło ekranu szczegółów';

  @override
  String get shuffleBackdrops => 'Losowa kolejność teł';

  @override
  String get shuffleBackdropsDescription =>
      'Wyświetlaj tła w kolejności z serwera lub losowej';

  @override
  String get backdropDuration => 'Czas wyświetlania tła';

  @override
  String get detailsBackdropSize => 'Rozmiar tła';

  @override
  String get detailsBackdropFullScreen => 'Pełny ekran';

  @override
  String get detailsBackdropFit => 'Dopasuj';

  @override
  String get libraryBackdrops => 'Tła w bibliotece';

  @override
  String get playbackInfoChannel => 'Kanał';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Powód';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Sprawdzanie zgodności serwera';

  @override
  String get playbackInfoBitrateUnavailable => 'Przepływność niedostępna';

  @override
  String get playbackInfoQualityLimit => 'Limit jakości';

  @override
  String get playbackInfoFrameRate => 'Liczba klatek na sekundę';

  @override
  String get playbackInfoDelivery => 'Dostarczanie';

  @override
  String get playbackInfoFile => 'Plik';

  @override
  String get playbackInfoTechnical => 'Techniczne';

  @override
  String get playbackInfoDevice => 'Urządzenie';

  @override
  String get playbackInfoAudioRoute => 'Wyjście dźwięku';

  @override
  String get playbackInfoSurround51 => 'Dźwięk przestrzenny 5.1';

  @override
  String get playbackInfoSurround71 => 'Dźwięk przestrzenny 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanałów';
  }

  @override
  String get playbackInfoBurnedIn => 'Wypalone przez serwer';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (oryginał: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (przekonwertowano z $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, przekonwertowano z $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Odtwarzanie oryginalnego pliku bez zmian.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Serwer przepakowuje plik bez jego konwersji.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Serwer przekazuje kanał bez jego konwertowania.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'nagłówek strumienia';

  @override
  String get playbackInfoRateSourceMeasured => 'zmierzone';

  @override
  String get playbackInfoRateSourceServer => 'serwer';

  @override
  String get playbackInfoServerFrameRate => 'Częstość klatek z serwera';

  @override
  String get playbackInfoScan => 'Skanowanie';

  @override
  String get playbackInfoProgressive => 'Progresywne';

  @override
  String get playbackInfoInterlaced => 'Z przeplotem';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (powtórzone półobrazy)';

  @override
  String get playbackInfoHdmiOutput => 'Wyjście HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Korekty odświeżania';

  @override
  String get playbackInfoAudioOutput => 'Wyjście';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Przekazywanie ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekodowanie ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Serwer konwertuje obraz, aby to urządzenie mogło go odtworzyć.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Serwer konwertuje dźwięk, aby to urządzenie mogło go odtworzyć.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Serwer konwertuje obraz i dźwięk, aby to urządzenie mogło je odtworzyć.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Serwer konwertuje ten plik, aby to urządzenie mogło go odtworzyć.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Serwer konwertuje obraz, aby nie przekroczyć limitu strumieniowania.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Serwer konwertuje dźwięk, aby nie przekroczyć limitu strumieniowania.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Serwer konwertuje obraz i dźwięk, aby nie przekroczyć limitu strumieniowania.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Serwer konwertuje ten plik, aby nie przekroczyć limitu strumieniowania.';

  @override
  String get playbackInfoNoteOffline => 'Odtwarzanie pobranej kopii.';

  @override
  String get playbackInfoWhyForced =>
      'Transkodowanie jest wymuszone w ustawieniach';

  @override
  String get playbackInfoWhyBitrate =>
      'Przepływność przekracza limit strumieniowania';

  @override
  String get playbackInfoWhyContainer =>
      'To urządzenie nie obsługuje tego typu plików';

  @override
  String get playbackInfoWhyVideo =>
      'To urządzenie nie obsługuje tego formatu wideo';

  @override
  String get playbackInfoWhyHdr =>
      'To urządzenie nie obsługuje tego formatu HDR';

  @override
  String get playbackInfoWhyAudio =>
      'To urządzenie nie obsługuje tego formatu dźwięku';

  @override
  String get playbackInfoWhySubtitles => 'Napisy są wtapiane w obraz';

  @override
  String get playbackInfoWhyOther =>
      'Nie udało się odtworzyć pliku bezpośrednio';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Przepływność $bitrate przekracza limit strumieniowania ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'To urządzenie nie obsługuje plików w formacie $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'To urządzenie nie obsługuje wideo $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Serwer nie mógł zweryfikować profilu $codec tego strumienia.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'To urządzenie nie obsługuje wideo $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'To urządzenie nie obsługuje wideo $codec (poziom $level)';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'To urządzenie nie obsługuje $bits-bitowego wideo';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'To urządzenie nie obsługuje wideo w rozdzielczości $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'To urządzenie nie obsługuje wideo $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'To urządzenie nie obsługuje wideo z przeplotem';

  @override
  String get playbackInfoWhyAnamorphic =>
      'To urządzenie nie obsługuje wideo anamorficznego';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'To urządzenie nie obsługuje formatu $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'To urządzenie nie obsługuje dźwięku $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'To urządzenie nie obsługuje formatu $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'To urządzenie nie obsługuje dźwięku w układzie $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'To urządzenie nie obsługuje dźwięku $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'To urządzenie nie obsługuje $bits-bitowego dźwięku';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Ścieżka dźwiękowa znajduje się w osobnym pliku';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'To urządzenie może odtwarzać tylko pierwszą ścieżkę dźwiękową';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Napisy $format są wtapiane w obraz';
  }

  @override
  String get playbackInfoDroppedFrames => 'Pominięte klatki';

  @override
  String get playFromServer => 'Odtwórz z serwera';

  @override
  String get settingsApplePlayerUi => 'Odtwarzacz wideo';

  @override
  String get settingsApplePlayerUiStandard => 'Standardowa';

  @override
  String get settingsApplePlayerUiNative => 'Natywny styl Apple';

  @override
  String get playerTransportPosition => 'Przyciski odtwarzania';

  @override
  String get playerTransportPositionDescription =>
      'Wyświetlaj przyciski odtwarzania, pomijania i przewijania na środku obrazu lub w dolnym pasku';

  @override
  String get playerTransportOnScreen => 'Na ekranie';

  @override
  String get playerTransportDocked => 'Zadokowana';

  @override
  String get incompleteRecording => 'Niepełne';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded z $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Zaplanowano pełną emisję: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Nagrano pełną kopię: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nie znaleziono pełnej emisji';

  @override
  String get keepAsComplete => 'Oznacz jako pełne';

  @override
  String get keptAsComplete => 'Oznaczono jako ukończone';

  @override
  String get unableToKeepAsComplete => 'Nie udało się oznaczyć jako ukończone';

  @override
  String recordPromptTitle(String name) {
    return 'Nagraj: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ten program zaczął się $minutes minuty temu, więc nagranie nie obejmie początku.',
      many:
          'Ten program zaczął się $minutes minut temu, więc nagranie nie obejmie początku.',
      few:
          'Ten program zaczął się $minutes minuty temu, więc nagranie nie obejmie początku.',
      one:
          'Ten program zaczął się $minutes minutę temu, więc nagranie nie obejmie początku.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Nagrać też kolejną emisję, aby uzyskać pełne nagranie?';

  @override
  String get recordPromptSearchLater =>
      'Nagrać też automatycznie kolejną emisję po jej znalezieniu, aby uzyskać pełne nagranie?';

  @override
  String get recordPromptNow => 'Teraz';

  @override
  String get recordPromptLater => 'Przyszła emisja';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Wyemitowano już $minutes min',
      many: 'Wyemitowano już $minutes min',
      few: 'Wyemitowano już $minutes min',
      one: 'Wyemitowano już $minutes min',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Dopasowano wyłącznie na podstawie tytułu i opisu. Sprawdź, czy to ten sam program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Opisy się różnią, więc to może być inny program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Ten sam odcinek (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Nagranie już zaplanowane';

  @override
  String get recordPromptTomorrow => 'Jutro';

  @override
  String get recordNowOnly => 'Nagraj tylko teraz';

  @override
  String recordNowAnd(String when) {
    return 'Nagraj teraz i emisję: $when';
  }

  @override
  String get recordNowAndLater => 'Nagraj teraz i przyszłą emisję';

  @override
  String recordOnlyLater(String when) {
    return 'Nagraj tylko emisję: $when';
  }

  @override
  String get recordLaterShowingOnly => 'Nagraj tylko przyszłą emisję';

  @override
  String get laterShowingOnlyRequested => 'Późniejsza emisja zostanie nagrana.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nie udało się zaplanować przyszłej emisji, więc nic nie zostanie nagrane.';

  @override
  String get laterShowingRequested =>
      'Rozpoczęto nagrywanie. Przyszła emisja też zostanie nagrana.';

  @override
  String get unableToRequestLaterShowing =>
      'Rozpoczęto nagrywanie, ale nie udało się zaplanować przyszłej emisji.';

  @override
  String get siloCodeSignIn => 'Zaloguj się kodem';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Zeskanuj kod QR telefonem lub przejdź pod adres $address na dowolnym zalogowanym urządzeniu i wpisz ten kod:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Wpisz ten kod w Silo na zalogowanym urządzeniu:';

  @override
  String get siloCodeSignInOpened =>
      'Znaleziono kod. Zatwierdź logowanie na drugim urządzeniu.';

  @override
  String get siloCodeSignInDenied => 'To logowanie zostało odrzucone.';

  @override
  String get siloCodeSignInNewCode => 'Wygeneruj nowy kod';

  @override
  String get siloCodeSignInOff =>
      'Logowanie kodem jest wyłączone na tym serwerze.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'To konto ma hasło tymczasowe. Zaloguj się raz hasłem, aby je zmienić.';

  @override
  String get siloApproveSignIn => 'Zatwierdź logowanie';

  @override
  String get siloApproveSignInHint => 'Kod wyświetlany na drugim urządzeniu';

  @override
  String get siloApproveSignInApprove => 'Zatwierdź';

  @override
  String get siloApproveSignInDone =>
      'Zatwierdzono. Trwa logowanie na drugim urządzeniu.';

  @override
  String get siloApproveSignInNoRequest =>
      'Żadne logowanie z tym kodem nie oczekuje. Sprawdź kod lub wygeneruj nowy na drugim urządzeniu.';

  @override
  String get siloNativeOfferTitle => 'Połączyć się bezpośrednio z Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ten adres prowadzi do usługi zgodnej z Jellyfin na serwerze $serverName. Moonfin może połączyć się z Silo bezpośrednio pod adresem $address, aby korzystać z własnych funkcji Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Użyj Silo';

  @override
  String get siloNativeOfferKeep => 'Zostaw Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Ten serwer Silo wymaga nowszej wersji Moonfin. Zaktualizuj Moonfin, aby z niego korzystać.';

  @override
  String get siloServerUpdateRequired =>
      'Ten serwer Silo jest zbyt stary dla tej wersji Moonfin. Zaktualizuj Silo, aby z niego korzystać.';

  @override
  String get siloTooManyAttempts =>
      'Zbyt wiele prób. Spróbuj ponownie później.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Zbyt wiele prób. Spróbuj ponownie za $wait.';
  }

  @override
  String get siloServerBusy =>
      'Serwer jest zajęty lub nadal się uruchamia. Spróbuj ponownie później.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Serwer jest zajęty lub nadal się uruchamia. Spróbuj ponownie za $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '$count sekundę',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '$count minutę',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Odtwarzanie nie jest dostępne na tym serwerze Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Ten serwer Silo wymaga nowszej wersji Moonfin do odtwarzania.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Odtwarzanie zostało zakończone na serwerze Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Odtwarzanie zostało zatrzymane na serwerze Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN dla profilu $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Odblokuj';

  @override
  String get siloPinRemember => 'Zapamiętaj PIN na tym urządzeniu';

  @override
  String get siloPinWrong => 'Nieprawidłowy PIN.';

  @override
  String get siloPinLocked =>
      'Zbyt wiele błędnych prób wpisania PIN-u. Spróbuj ponownie później.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Zbyt wiele błędnych prób wpisania PIN-u. Spróbuj ponownie za $wait.';
  }

  @override
  String get siloPinFailed =>
      'Nie udało się sprawdzić PIN-u. Spróbuj ponownie.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zwiastuna',
      many: '$count zwiastunów',
      few: '$count zwiastuny',
      one: '$count zwiastun',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Zwiastun $number';
  }

  @override
  String get subtitled => 'Z napisami';

  @override
  String get rommAccount => 'Konto RomM';

  @override
  String get rommAccountIntro =>
      'Połącz konto RomM, aby uruchamiać gry z własnej biblioteki RomM i przechowywać zapisy w RomM.';

  @override
  String get rommLinkAccount => 'Połącz konto RomM';

  @override
  String get rommLinkInstructions =>
      'Zaloguj się do RomM i wpisz ten kod, aby połączyć konto.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Zeskanuj kod QR telefonem lub przejdź pod adres $url';
  }

  @override
  String get rommOpen => 'Otwórz RomM';

  @override
  String get rommWaitingForApproval =>
      'Oczekiwanie na zatwierdzenie kodu w RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Połączono jako $username';
  }

  @override
  String get rommLinked => 'Twoje konto RomM jest połączone.';

  @override
  String get rommUnlinkNote =>
      'Odłączenie sprawi, że Moonfin przestanie używać klucza RomM. Klucz pozostanie w RomM, dopóki nie usuniesz go w sekcji tokenów API.';

  @override
  String get rommUnlink => 'Odłącz';

  @override
  String get rommLinkExpired =>
      'Kod wygasł przed zatwierdzeniem. Połącz konto ponownie, aby wygenerować nowy kod.';

  @override
  String get rommLinkDenied => 'Połączenie zostało odrzucone w RomM.';

  @override
  String get rommUnreachable =>
      'Aplikacja Moonfin nie mogła połączyć się z RomM. Spróbuj ponownie za chwilę.';

  @override
  String get rommNotAvailable => 'Ten serwer nie ma biblioteki RomM.';

  @override
  String get rommAccountLoadFailed => 'Nie udało się wczytać konta RomM.';

  @override
  String get reviews => 'Recenzje';

  @override
  String get detailSectionReviews => 'Recenzje';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzji',
      many: '$count recenzji',
      few: '$count recenzje',
      one: '$count recenzja',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Czytaj na TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Przez adres lub konto Plex albo Emby Connect';

  @override
  String get addServerChooseHow => 'Wybierz sposób połączenia.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby lub Silo w sieci albo online';

  @override
  String get addServerPlexChoice =>
      'Użyj konta Plex, aby wyszukać powiązane serwery';

  @override
  String get addServerAddressHelp =>
      'Ten sam adres, który otwierasz w przeglądarce, wraz z portem.';

  @override
  String get addServerDetectNote =>
      'Działa z Jellyfin, Emby i Silo. Adres Plex otwiera logowanie do Plex.';

  @override
  String addServerChecking(String address) {
    return 'Sprawdzanie adresu $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Sprawdź adres i port oraz upewnij się, że serwer działa.';

  @override
  String get addServerFound => 'Znaleziono serwer';

  @override
  String get addServerFoundNote => 'Kontynuuj, aby wybrać, kto się loguje.';

  @override
  String get addServerUseDifferentAddress => 'Użyj innego adresu';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wykonawcy',
      many: '$count wykonawców',
      few: '$count wykonawców',
      one: '$count wykonawca',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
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
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlisty',
      many: '$count playlist',
      few: '$count playlisty',
      one: '$count playlista',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odtworzenia',
      many: '$count odtworzeń',
      few: '$count odtworzenia',
      one: '$count odtworzenie',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Wszyscy wykonawcy';

  @override
  String get libraryZToA => 'Od Z do A';

  @override
  String get musicSortYear => 'Rok';

  @override
  String get musicFilter => 'Filtr';

  @override
  String get musicGenreFilterTitle => 'Filtruj według gatunku';

  @override
  String get openAlbum => 'Otwórz album';

  @override
  String get openPlaylist => 'Otwórz playlistę';

  @override
  String get allSongsAToZ => 'Wszystkie utwory A–Z';

  @override
  String get musicMix => 'Miks';

  @override
  String get musicMixEverything => 'Wszystko';

  @override
  String get musicMixEverythingSubtitle => '300 losowych utworów';

  @override
  String get mostPlayed => 'Najczęściej odtwarzane';

  @override
  String get musicMixMostPlayedSubtitle => 'Twoje top 100';

  @override
  String get musicMixFreshArrivals => 'Świeżo dodane';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 najnowszych utworów';

  @override
  String get musicMixRediscover => 'Odkryj na nowo';

  @override
  String get musicMixRediscoverSubtitle =>
      'Ulubione, których dawno nie odtwarzano';

  @override
  String get musicSortMostAlbums => 'Najwięcej albumów';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Książka $index z $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ulubionej pozycji',
      many: '$count ulubionych pozycji',
      few: '$count ulubione pozycje',
      one: '$count ulubiona pozycja',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Od Z do A';

  @override
  String get bookSortMostTitles => 'Najwięcej tytułów';

  @override
  String get bookSurpriseMe => 'Zaskocz mnie';

  @override
  String get bookShuffleAudiobooks => 'Odtwarzaj audiobooki losowo';

  @override
  String get bookStartReading => 'Zacznij czytać';

  @override
  String get bookOtherBooks => 'Inne książki';

  @override
  String get bookDiscoverSearchBooks => 'Szukaj w Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Szukaj w LibriVox';

  @override
  String get bookDiscoverFeatured => 'Wyróżnione';

  @override
  String get bookReaderControlsAutoHide =>
      'Elementy sterujące ukrywają się automatycznie';

  @override
  String get bookReaderControlsStayVisible =>
      'Elementy sterujące pozostają widoczne';

  @override
  String get settingsLivePreview => 'Podgląd na żywo';

  @override
  String get settingsHide => 'Ukryj ustawienia';

  @override
  String get settingsShow => 'Pokaż ustawienia';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Widoczne w podglądzie: $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Niewidoczne w podglądzie';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumy, Wykonawcy i Playlisty audio są wyłączone. Aby wyświetlić wybraną sekcję, przejdź do ekranu Wiersze, otwórz $group w sekcji $disabled i włącz ją.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Aby zobaczyć sekcje Albumy, Wykonawcy lub Playlisty audio na ekranie Strona główna, najpierw włącz opcję $setting. Następnie przejdź do ekranu Wiersze, otwórz $group w sekcji $disabled i włącz wybraną.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Wiersz „Kolekcje” jest wyłączony. Aby go wyświetlić, przejdź do sekcji „Wiersze”, otwórz $group w części $disabled i włącz ten wiersz.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Aby wyświetlić wiersz „Kolekcje” na stronie głównej, najpierw włącz opcję $setting. Następnie przejdź do sekcji „Wiersze”, otwórz $group w części $disabled i włącz ten wiersz.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Tryb dla dzieci ukrywa te wiersze na stronie głównej, więc te ustawienia jej nie zmienią.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Włącz wiersz w sekcji „Wiersze”, w części $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Włącz opcję $setting, a potem włącz wiersz w sekcji „Wiersze”';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Tryb dla dzieci ukrywa to na stronie głównej';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Brak muzyki do wyświetlenia, więc na stronie głównej te wiersze nie są pokazywane.';

  @override
  String get settingsPreviewRowsEmpty =>
      'W tych wierszach nie ma nic do wyświetlenia, więc Strona główna je pomija.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Brak kolekcji do wyświetlenia, więc na stronie głównej ten wiersz nie jest pokazywany.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'To ustawienie zmienia tylko wiersze pojedynczych kolekcji dodane w sekcji „Wiersze”. Wiersz „Kolekcje” pozostaje bez zmian.';

  @override
  String get settingsPreviewSaved => 'Zapisano';

  @override
  String get smartSearch => 'Inteligentne wyszukiwanie';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Inteligentne wyszukiwanie w $seerr';
  }

  @override
  String get calendar => 'Kalendarz';

  @override
  String get showCalendarButton => 'Pokazuj przycisk kalendarza';

  @override
  String get showCalendarButtonSubtitle =>
      'Pokazuj na pasku nawigacji kalendarz nadchodzących odcinków i filmów';

  @override
  String get calendarFullCalendar => 'Pełny kalendarz';

  @override
  String get calendarUpcoming => 'Nadchodzące';

  @override
  String get calendarRecentlyAired => 'Ostatnie emisje';

  @override
  String get calendarRemindMe => 'Przypomnij mi';

  @override
  String get calendarReminderSet => 'Przypomnienie ustawione';

  @override
  String get calendarReminderFailed => 'Nie udało się zapisać przypomnienia';

  @override
  String get calendarReadyToWatch => 'Gotowe do obejrzenia';

  @override
  String get calendarComingUpThisWeek => 'Nadchodzące w tym tygodniu';

  @override
  String get calendarNothingUpcoming => 'Brak nadchodzących tytułów';

  @override
  String get calendarNothingRecent => 'Brak ostatnich emisji';

  @override
  String get calendarEmptyDay => 'Nic tego dnia';

  @override
  String get calendarStartsIn => 'Start za';

  @override
  String get calendarUnitDays => 'dni';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day o $time';
  }

  @override
  String get calendarAllDay => 'Cały dzień';

  @override
  String get calendarBadgeSeriesPremiere => 'Premiera serialu';

  @override
  String get calendarBadgeSeasonPremiere => 'Nowy sezon';

  @override
  String get calendarBadgeSeasonFinale => 'Finał';

  @override
  String get calendarBadgeMidseasonFinale => 'Finał w połowie sezonu';

  @override
  String get calendarBadgeSeriesFinale => 'Finał serialu';

  @override
  String get calendarBadgeNew => 'NOWE';

  @override
  String get calendarStatusInLibrary => 'W bibliotece';

  @override
  String get calendarNotMonitored => 'Niemonitorowane';

  @override
  String get calendarMovieDetails => 'Szczegóły filmu';

  @override
  String get calendarProblemAdminsOnly =>
      'Na tym serwerze kalendarz jest dostępny tylko dla administratorów.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Aby wczytać kalendarz, administrator musi zalogować się do Seerr w aplikacji Moonfin.';

  @override
  String get calendarProblemNotConfigured =>
      'Nie połączono jeszcze żadnego serwera Sonarr ani Radarr.';

  @override
  String get calendarProblemFailed => 'Nie udało się wczytać kalendarza.';

  @override
  String get calendarSettingsSubtitle => 'Styl, filtry i akcje kalendarza';

  @override
  String get calendarSettingsView => 'Wyświetl';

  @override
  String get calendarSettingsStyle => 'Styl kalendarza';

  @override
  String get calendarSettingsStyleDescription =>
      'Co otwiera przycisk „Kalendarz”. Pełny widok miesiąca jest dostępny jednym przyciskiem w obu trybach.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Odliczanie';

  @override
  String get calendarSettingsWeekStart => 'Początek tygodnia';

  @override
  String get calendarSettingsWhatShows => 'Co wyświetlać';

  @override
  String get calendarSettingsScope => 'Pokaż';

  @override
  String get calendarSettingsScopeDescription =>
      'Opcja „Moje seriale” pokazuje tylko seriale dodane do ulubionych lub rozpoczęte';

  @override
  String get calendarSettingsScopeEverything => 'Wszystko';

  @override
  String get calendarSettingsScopeMyShows => 'Moje seriale';

  @override
  String get calendarSettingsUnmonitored => 'Uwzględnij niemonitorowane';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Pokazuj też odcinki i filmy nieoznaczone do pobrania w Sonarr i Radarr';

  @override
  String get calendarSettingsSpecials => 'Odcinki specjalne';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Odcinki z sezonu 0, takie jak dodatki i wydania świąteczne';

  @override
  String get calendarSettingsBadges => 'Oznaczenia premier i finałów';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Oznaczaj premiery, finały i nowe sezony';

  @override
  String get calendarSettingsColorBy => 'Koloruj według';

  @override
  String get calendarSettingsColorByDescription =>
      'Typ odróżnia odcinki od filmów. Status pokazuje, co jest w bibliotece, co nadchodzi lub czego brakuje.';

  @override
  String get calendarSettingsColorByType => 'Typ';

  @override
  String get calendarSettingsImageType => 'Grafika karty';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Grafika w wierszach odliczania';

  @override
  String get calendarSettingsSpoilerSafe => 'Bez spoilerów';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Ukrywaj tytuły i kadry odcinków z seriali, w których masz zaległości';

  @override
  String get calendarSettingsActions => 'Działania';

  @override
  String get calendarSettingsSelectAction => 'Wybór elementu';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Co robi naciśnięcie OK lub dotknięcie pozycji, która jest już w Twojej bibliotece';

  @override
  String get calendarSettingsSelectDetails => 'Otwórz szczegóły';

  @override
  String get calendarSettingsSelectPlay => 'Odtwarzaj, gdy jest w bibliotece';

  @override
  String get calendarSettingsRequestButton => 'Przycisk „Poproś”';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Wyświetlaj przycisk prośby w Seerr przy brakujących filmach i sezonach';

  @override
  String get calendarSettingsReminders => 'Przypomnienia';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Wyświetlaj przycisk Przypomnij mi, który wysyła powiadomienie, gdy tytuł pojawi się w bibliotece';

  @override
  String get calendarRowSeeAll => 'Karta „Zobacz wszystkie”';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Zakończ wiersze z nadchodzącymi tytułami kartą otwierającą kalendarz';

  @override
  String get showNextAirDate => 'Data następnej emisji na końcu';

  @override
  String get showNextAirDateSubtitle =>
      'Gdy następnego odcinka nie ma jeszcze w Twojej bibliotece, karta na końcu odcinka pokazuje datę jego emisji';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Odblokowano After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count naciśnięcia',
      many: 'Jeszcze $count naciśnięć',
      few: 'Jeszcze $count naciśnięcia',
      one: 'Jeszcze $count naciśnięcie',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count dotknięcia',
      many: 'Jeszcze $count dotknięć',
      few: 'Jeszcze $count dotknięcia',
      one: 'Jeszcze $count dotknięcie',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Odtwórz';

  @override
  String get afterHoursLeaderboards => 'Rankingi';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Wyniki z serwera $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Wyniki na tym urządzeniu';

  @override
  String get afterHoursGameOver => 'Koniec gry';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nowe $rank. miejsce w rankingu';
  }

  @override
  String get afterHoursPlayAgain => 'Zagraj ponownie';

  @override
  String get afterHoursBackToArcade => 'Wróć do salonu gier';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote => 'Obraca ekran do poziomu podczas gry';

  @override
  String get afterHoursTouch => 'Dotyk';

  @override
  String get afterHoursNewTag => 'NOWE';

  @override
  String get afterHoursNoScores => 'Jeszcze brak wyników';

  @override
  String get afterHoursPerfect => 'IDEALNIE';

  @override
  String get afterHoursBoxSet => 'BOX SET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre => 'Endless runner ze zmianą grawitacji';

  @override
  String get afterHoursBufferRunPitch =>
      'Biegacz z ekranu ładowania wreszcie ma dokąd biec. Podwójny skok i odwrócenie grawitacji przerzucają go na sufit.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: skok, w locie: zmiana strony. Dół: ślizg. Na suficie góra zamienia się z dołem.';

  @override
  String get afterHoursBufferRunTouch =>
      'Dotknij, by skoczyć; w locie — zmień stronę. Przesuń ku podłożu, by wykonać wślizg.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Trzypasmowy runner';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprint przez trzy alejki kinowego holu. Przeskakuj niskie przeszkody i pamiętaj — wózki z popcornem nikomu nie ustępują.';

  @override
  String get afterHoursFastForwardRemote =>
      'Góra i dół zmieniają pas. OK to skok.';

  @override
  String get afterHoursFastForwardTouch =>
      'Przesuń w górę lub w dół, aby zmienić pas. Dotknij, aby skoczyć.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Zręcznościówka na siatce';

  @override
  String get afterHoursCableCrawlPitch =>
      'Poprowadź kabel HDMI za szafką RTV i podepnij się do sygnału. Każda kreska zasięgu go wydłuża.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Strzałki skręcają. Kabel nigdy się nie zatrzymuje.';

  @override
  String get afterHoursCableCrawlTouch => 'Przesuń, aby skręcić.';

  @override
  String get afterHoursCaseStack => 'Stos pudełek';

  @override
  String get afterHoursCaseStackGenre => 'Układanka na jeden przycisk';

  @override
  String get afterHoursCaseStackPitch =>
      'Zbuduj wysoką aż po półkę wieżę z pudełek Blu-ray, z których każde to tytuł z własnej biblioteki. Wszystko, co wystaje za krawędź, zostaje przycięte — układaj je więc idealnie równo.';

  @override
  String get afterHoursCaseStackRemote => 'OK upuszcza pudełko.';

  @override
  String get afterHoursCaseStackTouch =>
      'Dotknij w dowolnym miejscu, aby upuścić.';

  @override
  String get afterHoursPixelPurge => 'Pogrom pikseli';

  @override
  String get afterHoursPixelPurgeGenre => 'Rozbijacz bloków z paletką';

  @override
  String get afterHoursPixelPurgePitch =>
      'Błędne kodowanie zostawiło w obrazie pikselowe artefakty, które z każdą sekundą schodzą niżej. Odbijaj przycisk odtwarzania od paska przewijania, aby je usunąć, zanim do niego dotrą.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Strzałki w lewo i w prawo przesuwają suwak. Piłka startuje sama.';

  @override
  String get afterHoursPixelPurgeTouch => 'Przeciągnij, aby przesunąć suwak.';

  @override
  String get afterHoursHowToPlay => 'Jak grać';

  @override
  String get afterHoursStart => 'Początek';

  @override
  String get afterHoursBackToGame => 'Wróć do gry';

  @override
  String get afterHoursEnemies => 'Wrogowie';

  @override
  String get afterHoursObstacles => 'Przeszkody';

  @override
  String get afterHoursPowerups => 'Wzmocnienia';

  @override
  String get afterHoursCastShieldLine =>
      'Tarcza, która pochłania jedno uderzenie.';

  @override
  String get afterHoursCastPointsLine => '25 punktów za sztukę.';

  @override
  String get afterHoursCastLagBat => 'Lagoperz';

  @override
  String get afterHoursCastLagBatLine =>
      'Nadlatuje na wysokości głowy. Prześlizgnij się pod nim.';

  @override
  String get afterHoursCastGremlin => 'Gremlin szumu';

  @override
  String get afterHoursCastGremlinLine =>
      'Skacze do ciebie po podłodze lub suficie. Przeskocz go.';

  @override
  String get afterHoursCastCable => 'Zwój kabla';

  @override
  String get afterHoursCastCableLine =>
      'Leży nisko na podłodze lub suficie. Przeskocz go.';

  @override
  String get afterHoursCastBanner => 'Baner buforowania';

  @override
  String get afterHoursCastBannerLine =>
      'Prześlizgnij się pod banerem. Słup z tyłu to ściana.';

  @override
  String get afterHoursCastSkipIntro => 'Pomiń czołówkę';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Trzy sekundy szarży, która niszczy wszystko.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Luźna szpula';

  @override
  String get afterHoursCastRollingReelLine =>
      'Pędzi twoim pasem szybciej, niż biegniesz. Przeskocz ją.';

  @override
  String get afterHoursCastUsher => 'Bileter';

  @override
  String get afterHoursCastUsherLine =>
      'Idzie w twoją stronę i raz zmienia pas.';

  @override
  String get afterHoursCastVelvetRope => 'Aksamitna lina';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Niska. Przeskocz ją lub zmień pas.';

  @override
  String get afterHoursCastPopcornCart => 'Wózek z popcornem';

  @override
  String get afterHoursCastPopcornCartLine => 'Za wysoki na skok. Zmień pas.';

  @override
  String get afterHoursCastFrontRowPass => 'Przepustka 1. rzędu';

  @override
  String get afterHoursCastMagnet => 'Magnes';

  @override
  String get afterHoursCastMagnetLine =>
      'Przez osiem sekund przyciąga bilety ze wszystkich pasów.';

  @override
  String get afterHoursCastTicket => 'Bilet';

  @override
  String get afterHoursCastBug => 'Robak zakłóceń';

  @override
  String get afterHoursCastBugLine => 'Błąka się losowo.';

  @override
  String get afterHoursCastTangle => 'Plątanina';

  @override
  String get afterHoursCastTangleLine => 'Powoli goni twoją wtyczkę.';

  @override
  String get afterHoursCastStatic => 'Statyczny';

  @override
  String get afterHoursCastStaticLine =>
      'Martwe pole. Pojawia się co trzeci sygnał.';

  @override
  String get afterHoursCastBrick => 'Zasilacz';

  @override
  String get afterHoursCastBrickLine => 'Blok 2 × 2 co piąty sygnał.';

  @override
  String get afterHoursCastGhost => 'Duch';

  @override
  String get afterHoursCastGhostLine =>
      'Pięć sekund przenikania przez wszystko oprócz krawędzi.';

  @override
  String get afterHoursCastSnip => 'Cięcie';

  @override
  String get afterHoursCastSnipLine =>
      'Przecina kabel na pół za dodatkowe punkty.';

  @override
  String get afterHoursCastSignal => 'Sygnał';

  @override
  String get afterHoursCastSignalLine => 'Punkty i dwa dodatkowe segmenty.';

  @override
  String get afterHoursCastShelfCat => 'Kot z półki';

  @override
  String get afterHoursCastShelfCatLine =>
      'Trąca wjeżdżające pudełko — wtedy pędzi szybciej.';

  @override
  String get afterHoursCastBluCase => 'Pudełko Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Tytuł z twojej biblioteki. Wystający brzeg zostaje ścięty.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Co dziesiąte pudełko. Przesuwa się znacznie szybciej.';

  @override
  String get afterHoursCastPerfect => 'Idealny zrzut';

  @override
  String get afterHoursCastPerfectLine =>
      'Traf idealnie, a stos trochę się poszerzy.';

  @override
  String get afterHoursCastBoxSet => 'Zestaw płyt';

  @override
  String get afterHoursCastBoxSetLine =>
      'Trzy idealne zrzuty z rzędu mocno poszerzają stos.';

  @override
  String get afterHoursCastDeadPixel => 'Martwy piksel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Spada z rozbitych bloków. Złapanie go zwęża suwak.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Znika po jednym uderzeniu.';

  @override
  String get afterHoursCastKeyframe => 'Klatka kluczowa';

  @override
  String get afterHoursCastKeyframeLine =>
      'Wymaga trzech trafień i upuszcza wzmocnienie.';

  @override
  String get afterHoursCastHdrLine =>
      'Suwak dwa razy szerszy przez osiem sekund.';

  @override
  String get afterHoursCastBufferNet => 'Bufor';

  @override
  String get afterHoursCastBufferNetLine =>
      'Siatka pod suwakiem chroni przed jednym pudłem.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Dotknij: skok, w locie: zmiana strony. Przesuń ku podłożu: wślizg.';

  @override
  String get afterHoursPixelPurgeCardRemote => 'Lewo i prawo przesuwają suwak.';

  @override
  String get remoteMediaNotificationTitle =>
      'Powiadomienie o zdalnym odtwarzaniu';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Wyświetlaj systemowe sterowanie mediami podczas oglądania na innym urządzeniu';

  @override
  String get remoteActivityWatching => 'Oglądasz w Moonfin';

  @override
  String get remoteActivityListening => 'Słuchasz w Moonfin';

  @override
  String get clickpadSeeking => 'Zezwalaj na przewijanie clickpadem';

  @override
  String get clickpadSeekingDescription =>
      'Określa, kiedy przyciski w lewo i w prawo oraz przesunięcia po panelu dotykowym przewijają wideo. W przeciwnym razie pierwszy gest lub przycisk wyświetla sterowanie.';

  @override
  String get clickpadSeekingControlsVisible => 'Gdy sterowanie jest widoczne';

  @override
  String get clickpadSeekingPausedOnly => 'Tylko podczas pauzy';

  @override
  String get topNavbarStyle => 'Styl górnego paska';

  @override
  String get topNavbarStyleClassic => 'Klasyczny';

  @override
  String get topNavbarStyleTabline => 'Linia zakładek';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standardowy pasek';

  @override
  String get topNavbarStyleTablineHint =>
      'Tekstowe zakładki z podkreśleniem, bez tła';

  @override
  String get topNavbarStyleAtlasHint =>
      'Zakładki otwierają panel ze skrótami i grafikami';

  @override
  String get sidebarStyle => 'Styl paska bocznego';

  @override
  String get sidebarStyleClassic => 'Klasyczny';

  @override
  String get sidebarStyleReel => 'Szpula';

  @override
  String get sidebarStyleMosaic => 'Mozaika';

  @override
  String get sidebarStyleClassicHint => 'Standardowy pasek boczny';

  @override
  String get sidebarStyleReelHint => 'Koło przewijające kolejne sekcje';

  @override
  String get sidebarStyleMosaicHint => 'Panel kafelków z grafikami bibliotek';

  @override
  String navContinueIn(String section) {
    return 'Kontynuuj w sekcji $section';
  }

  @override
  String navFeatured(String title) {
    return 'Polecane: $title';
  }

  @override
  String get navOpenMenu => 'Otwórz menu';

  @override
  String get navReelSwipeHint =>
      'Przesuń, by obrócić; dotknij środka, by przejść';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Ponieważ lubisz: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Ponieważ obejrzano';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Ponieważ obejrzano „$title”';
  }

  @override
  String get siloSectionForYou => 'Dla Ciebie';

  @override
  String get siloSectionHiddenGems => 'Ukryte perełki';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Wysoko oceniane w Twojej bibliotece';

  @override
  String get siloSectionNextInYourSeries => 'Kolejne z twoich seriali';

  @override
  String get siloSectionPickedFromYourHistory => 'Wybrane z twojej historii';

  @override
  String get siloSectionPopularOnServer => 'Popularne na tym serwerze';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Spodobało się podobnym profilom';

  @override
  String get siloSectionRandomPicks => 'Losowe propozycje';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Ostatnio dodane audiobooki';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Ostatnio dodane e-booki';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Ostatnio dodane w bibliotece $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Ostatnio dodana manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Ostatnio dodane filmy';

  @override
  String get siloSectionRecentlyAddedTv => 'Ostatnio dodane seriale';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Ostatnio wydane audiobooki';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Ostatnio wydane e-booki';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Ostatnio wydane odcinki w bibliotece $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Ostatnio wydane w bibliotece $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Ostatnio wydana manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Ostatnio wydane filmy';

  @override
  String get siloSectionRecommendedForYou => 'Polecane dla ciebie';

  @override
  String get siloSectionReturningShows => 'Powracające seriale';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Świąteczne klasyki';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Komedie świąteczne';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Rodzinne święta';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Ulubione na święta';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Święta w stylu Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Świąteczne komedie romantyczne';

  @override
  String get siloSectionSeasonalEasterFaith => 'Wielkanocne historie';

  @override
  String get siloSectionSeasonalEasterFamily => 'Filmy na Wielkanoc';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Ulubione dla całej rodziny';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Rodzinny wieczór filmowy';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animacje na Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Rodzinne Halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Ulubione na Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Horrory na Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Seriale na Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Filmy noworoczne';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Kreskówki na sobotni poranek';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Ulubione na sobotni poranek';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sobotnie poranki z lat 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Filmy irlandzkie';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Seriale irlandzkie';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Letnie hity kinowe';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klasyczne filmy na lato';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Letnia nostalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filmy na Święto Dziękczynienia';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Ulubione na poprawę nastroju';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Ulubione na walentynki';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasyczne historie miłosne';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Dramaty romantyczne';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Walentynkowe komedie romantyczne';

  @override
  String get siloSectionSeasonalPicks => 'Sezonowe propozycje';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Najlepsze z gatunku $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Polecane na dziś';

  @override
  String get siloSectionTopRated => 'Najwyżej oceniane';

  @override
  String get siloSectionTopRatedMovies => 'Najwyżej oceniane filmy';

  @override
  String get siloSectionTopRatedTv => 'Najwyżej oceniane seriale';

  @override
  String get siloSectionTrendingOnServer => 'Popularne na serwerze';

  @override
  String get siloSectionTrendingThisWeek => 'Popularne w tym tygodniu';

  @override
  String get recordingsScopeMine => 'Moje';

  @override
  String get recordingsScopeEveryone => 'Wszystkie';

  @override
  String get myRecordings => 'Moje nagrania';

  @override
  String get myRecordingsEmpty =>
      'Nagrania, które zaplanujesz, pojawią się tutaj.';

  @override
  String get addToMyRecordings => 'Dodaj do moich nagrań';

  @override
  String get addedToMyRecordings => 'Dodano do moich nagrań';

  @override
  String get addSeriesToMyRecordings => 'Dodaj serial do moich nagrań';

  @override
  String ownerRecordingOne(String name) {
    return '$name nagrywa tę pozycję';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first i $second nagrywają tę pozycję';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count innego użytkownika to nagrywa',
      many: '$count innych użytkowników to nagrywa',
      few: '$count innych użytkowników to nagrywa',
      one: '$count inny użytkownik to nagrywa',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name również na to czeka';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first i $second również na to czekają';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count innego użytkownika również na to czeka',
      many: '$count innych użytkowników również na to czeka',
      few: '$count innych użytkowników również na to czeka',
      one: '$count inny użytkownik również na to czeka',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name również ma to w sekcji „Moje nagrania”. Anulowanie zatrzyma nagrywanie dla wszystkich.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first i $second również mają to w sekcji „Moje nagrania”. Anulowanie zatrzyma nagrywanie dla wszystkich.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count innego użytkownika również ma to w sekcji „Moje nagrania”. Anulowanie zatrzyma nagrywanie dla wszystkich.',
      many:
          '$count innych użytkowników również ma to w sekcji „Moje nagrania”. Anulowanie zatrzyma nagrywanie dla wszystkich.',
      few:
          '$count innych użytkowników również ma to w sekcji „Moje nagrania”. Anulowanie zatrzyma nagrywanie dla wszystkich.',
      one:
          '$count inny użytkownik również ma to w sekcji „Moje nagrania”. Anulowanie zatrzyma nagrywanie dla wszystkich.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name również ma to nagranie w sekcji „Moje nagrania”. Jeśli je usuniesz, zniknie u wszystkich.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first i $second również mają to nagranie w sekcji „Moje nagrania”. Jeśli je usuniesz, zniknie u wszystkich.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count innego użytkownika również ma to w sekcji „Moje nagrania”. Po usunięciu nagranie zniknie u wszystkich.',
      many:
          '$count innych użytkowników również ma to w sekcji „Moje nagrania”. Po usunięciu nagranie zniknie u wszystkich.',
      few:
          '$count innych użytkowników również ma to w sekcji „Moje nagrania”. Po usunięciu nagranie zniknie u wszystkich.',
      one:
          '$count inny użytkownik również ma to w sekcji „Moje nagrania”. Po usunięciu nagranie zniknie u wszystkich.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Zachowaj';

  @override
  String get sharedCancelForEveryone => 'Anuluj dla wszystkich';

  @override
  String get sharedDeleteForEveryone => 'Usuń dla wszystkich';

  @override
  String get sharedSeriesChange =>
      'Inni użytkownicy też nagrywają ten serial. Zmiany dotyczą wszystkich.';

  @override
  String get sharedKeepAsIs => 'Zostaw bez zmian';

  @override
  String get sharedChangeForEveryone => 'Zmień dla wszystkich';

  @override
  String get showOriginalTitle => 'Pokazuj oryginalny tytuł';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Wyświetlaj oryginalny tytuł na stronach szczegółów, gdy różni się od zlokalizowanego';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Wyświetlaj oryginalny tytuł przy pozycjach w bibliotece, gdy różni się od zlokalizowanego';

  @override
  String get originalTitleModeOff => 'Wyłączone';

  @override
  String get originalTitleModeReplace => 'Pokazuj oryginalny tytuł';

  @override
  String get originalTitleModeSubtitle => 'Pokaż jako podtytuł';

  @override
  String get originalTitleModeParentheses => 'Pokaż w nawiasie';

  @override
  String get readerLayoutSingle => 'Pojedynczy';

  @override
  String get readerLayoutTwoPage => 'Dwustronicowy';

  @override
  String get readerLayoutVertical => 'Pionowy';

  @override
  String get readerRightToLeft => 'Od prawej do lewej (manga)';

  @override
  String get readerLeftToRight => 'Od lewej do prawej';

  @override
  String get readerThumbnails => 'Miniatury';

  @override
  String get readerHighlight => 'Wyróżnij';

  @override
  String get readerHighlightSaved => 'Zapisano wyróżnienie';

  @override
  String get readerTextSelected => 'Zaznaczono tekst';

  @override
  String get readerSearchInDocument => 'Szukaj w dokumencie';

  @override
  String get readerContents => 'Zawartość';

  @override
  String get readerHighlights => 'Wyróżnienia';

  @override
  String get readerNoHighlights => 'Brak wyróżnień';

  @override
  String get readerSettings => 'Ustawienia czytania';

  @override
  String get readerThemeOriginal => 'Oryginalny';

  @override
  String get readerThemePaper => 'Papier';

  @override
  String get readerThemeQuiet => 'Stonowany';

  @override
  String get readerThemeCalm => 'Spokój';

  @override
  String get readerThemeNight => 'Noc';

  @override
  String get readerFontSystem => 'Systemowa';

  @override
  String get readerFontSerif => 'Szeryfowa';

  @override
  String get readerFontSans => 'Bezszeryfowa';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Wyjustuj';

  @override
  String get readerBold => 'Pogrubienie';

  @override
  String get readerScroll => 'Przewijanie';

  @override
  String get readerInvertColors => 'Odwróć kolory';

  @override
  String get readerMarkRead => 'Oznacz jako przeczytane';

  @override
  String get readerReload => 'Wczytaj ponownie';

  @override
  String get readerFontBook => 'Książka';

  @override
  String get readerLinkFailed => 'Nie udało się otworzyć tego linku';

  @override
  String get readerFitPage => 'Dopasuj stronę';

  @override
  String get readerFitWidth => 'Dopasuj do szerokości';

  @override
  String get readerFitHeight => 'Dopasuj do wysokości';

  @override
  String get readerZoom => 'Powiększenie';

  @override
  String get readerReadNextIssue => 'Czytaj następny numer';

  @override
  String get readerPdfWrongPassword => 'To hasło nie otwiera tego pliku PDF';

  @override
  String get shufflePickBadge => 'POMÓŻ MI WYBRAĆ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Pytanie $current z $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current z $total';
  }

  @override
  String get shufflePickYourAnswers => 'TWOJE ODPOWIEDZI';

  @override
  String get shufflePickChange => 'Zmień';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'PYTANIE $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film czy serial?';

  @override
  String get shufflePickTypeSub => 'Wybierz jedną opcję albo obie.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Serial';

  @override
  String get shufflePickEither => 'Obojętnie';

  @override
  String get shufflePickAnythingGoes => 'Pełna dowolność';

  @override
  String get shufflePickMovieOrShow => 'Film lub serial';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmu',
      many: '$countString filmów',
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
      other: '$countString serialu',
      many: '$countString seriali',
      few: '$countString seriale',
      one: '$countString serial',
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
      other: '$countString tytułu',
      many: '$countString tytułów',
      few: '$countString tytuły',
      one: '$countString tytuł',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Która biblioteka?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Widoczne są tylko biblioteki z filmami.';

  @override
  String get shufflePickLibrarySubShows =>
      'Widoczne są tylko biblioteki z serialami.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Widoczne są tylko biblioteki z filmami lub serialami.';

  @override
  String get shufflePickAllLibraries => 'Wszystkie biblioteki';

  @override
  String get shufflePickGenreTitle => 'Masz na myśli konkretny gatunek?';

  @override
  String get shufflePickGenreSub => 'Wybierz jeden albo zostaw dowolny.';

  @override
  String get shufflePickAnyGenre => 'Dowolny gatunek';

  @override
  String get shufflePickTimeTitle => 'Ile masz czasu?';

  @override
  String get shufflePickTimeSub => 'Dobierzemy tylko pasujące filmy.';

  @override
  String get shufflePickTimeShort => 'Poniżej 90 minut';

  @override
  String get shufflePickTimeShortHint => 'Coś krótkiego';

  @override
  String get shufflePickTimeNormal => 'Około 2 godzin';

  @override
  String get shufflePickTimeNormalHint => 'Typowy wieczór filmowy';

  @override
  String get shufflePickTimeLong => 'Wielkie kino';

  @override
  String get shufflePickTimeLongHint => 'Długie filmy mile widziane';

  @override
  String get shufflePickDoesntMatter => 'Bez znaczenia';

  @override
  String get shufflePickAnyLength => 'Dowolna długość';

  @override
  String get shufflePickSeenTitle => 'Oglądane wcześniej?';

  @override
  String get shufflePickSeenSub =>
      'Postaw na coś nowego albo wróć do ulubionego tytułu.';

  @override
  String get shufflePickSomethingNew => 'Coś nowego';

  @override
  String get shufflePickSomethingNewHint => 'Jeszcze nieobejrzane';

  @override
  String get shufflePickRewatch => 'Powtórka';

  @override
  String get shufflePickRewatchHint => 'Ulubiony klasyk';

  @override
  String get shufflePickSeenOrNot => 'Obejrzane lub nie';

  @override
  String get shufflePickProgressTitle => 'Coś nowego czy dalsze oglądanie?';

  @override
  String get shufflePickProgressSub =>
      'Zacznij nowy serial albo wróć do rozpoczętego.';

  @override
  String get shufflePickStartNew => 'Zacznij coś nowego';

  @override
  String get shufflePickStartNewHint => 'Jeszcze nierozpoczęte seriale';

  @override
  String get shufflePickKeepWatching => 'Oglądaj dalej';

  @override
  String get shufflePickKeepWatchingHint => 'Wznów od momentu przerwania';

  @override
  String get shufflePickNewOrStarted => 'Nowe lub rozpoczęte';

  @override
  String get shufflePickSurprise => 'Zaskocz mnie';

  @override
  String get shufflePickPicked => 'WYBRANE DLA CIEBIE';

  @override
  String get shufflePickClosest => 'NAJBLIŻSZE DOPASOWANIE';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nic nie pasowało do wszystkich odpowiedzi, więc ta propozycja pomija kryteria: $answers.',
      many:
          'Nic nie pasowało do wszystkich odpowiedzi, więc ta propozycja pomija kryteria: $answers.',
      few:
          'Nic nie pasowało do wszystkich odpowiedzi, więc ta propozycja pomija kryteria: $answers.',
      one:
          'Nic nie pasowało do wszystkich odpowiedzi, więc ta propozycja pomija kryterium: $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'status obejrzenia';

  @override
  String get shufflePickRelaxProgress => 'nowe lub rozpoczęte';

  @override
  String get shufflePickRelaxTime => 'czas trwania';

  @override
  String get shufflePickRelaxGenre => 'gatunek';

  @override
  String get shufflePickRelaxLibrary => 'biblioteka';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first i $second';
  }

  @override
  String get shufflePickMoreInfo => 'Więcej informacji';

  @override
  String get shufflePickNotThisOne => 'Coś innego';

  @override
  String get shufflePickShuffleAgain => 'Wylosuj ponownie';

  @override
  String get shufflePickStartOver => 'Zacznij od nowa';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Propozycja $current z $totalString dopasowania',
      many: 'Propozycja $current z $totalString dopasowań',
      few: 'Propozycja $current z $totalString dopasowań',
      one: 'Propozycja $current z $totalString dopasowania',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'RÓWNIEŻ PASUJĄ';

  @override
  String get shufflePickInProgress => 'W trakcie';

  @override
  String get shufflePickNothing => 'Brak tytułów do wyboru';

  @override
  String get shufflePickLoadFailed => 'Nie udało się wczytać danych z serwera.';

  @override
  String get subtitleSyncTitle => 'Synchronizuj z dźwiękiem';

  @override
  String get subtitleSyncAction => 'Synchronizuj';

  @override
  String get subtitleSyncReset => 'Zresetuj synchronizację';

  @override
  String get subtitleSyncOriginalTiming => 'Oryginalna synchronizacja';

  @override
  String get subtitleSyncHint =>
      'Serwer analizuje dźwięk i dopasowuje do niego czas wyświetlania napisów. W przypadku długiego wideo może to potrwać kilka minut.';

  @override
  String get subtitleSyncQueued => 'Oczekiwanie na serwer';

  @override
  String get subtitleSyncAnalyzing => 'Odsłuchiwanie dźwięku';

  @override
  String get subtitleSyncMatching => 'Dopasowywanie napisów';

  @override
  String get subtitleSyncAlreadySynced =>
      'Napisy są już dopasowane do dźwięku.';

  @override
  String get subtitleSyncNoMatch =>
      'Te napisy nie pasują do dźwięku. Prawdopodobnie pochodzą z innego wydania.';

  @override
  String get subtitleSyncNoAudio =>
      'Serwer nie może odczytać dźwięku z tego wideo.';

  @override
  String get subtitleSyncUnavailable =>
      'Serwer nie może teraz zsynchronizować napisów. Spróbuj ponownie później.';

  @override
  String get subtitleSyncChanged =>
      'Napisy zmieniły się podczas synchronizacji. Spróbuj ponownie.';

  @override
  String get subtitleSyncFailed => 'Nie udało się zsynchronizować napisów.';

  @override
  String get subtitleSyncResetDone => 'Przywrócono oryginalną synchronizację.';

  @override
  String get subtitleSyncError =>
      'Nie udało się połączyć z synchronizacją napisów na serwerze.';

  @override
  String get subtitleSyncForbidden =>
      'To konto nie może synchronizować napisów.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Zsynchronizowano ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Serwer nadal synchronizuje napisy. Nowe czasy wyświetlania będą widoczne przy kolejnym wczytaniu napisów.';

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
  String get imdbListsTitle => 'Listy IMDb';

  @override
  String get imdbListsSubtitle => 'Sortuj wiersze rankingów IMDb.';

  @override
  String get tmdbListsTitle => 'Listy TMDB';

  @override
  String get tmdbListsSubtitle => 'Sortuj wiersze rankingów TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Aby korzystać z tej funkcji, skonfiguruj klucz API TMDB w ustawieniach Moonbase.';

  @override
  String get seerrRowsTitle => 'Wiersze Seerr';

  @override
  String get seerrRowsSubtitle =>
      'Skonfiguruj wiersze sekcji Odkrywaj z Seerr.';

  @override
  String get customRowsTitle => 'Własne wiersze';

  @override
  String get customRowsSubtitle =>
      'ZAAWANSOWANE: skonfiguruj własne wiersze na Stronie głównej z różnych źródeł.';

  @override
  String get mediaTypeBadgesTitle => 'Etykiety typu multimediów';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Wyświetlaj etykiety FILM / SERIAL na kartach zewnętrznych wierszy strony głównej';

  @override
  String get refreshCustomRowsTitle => 'Odśwież własne wiersze';

  @override
  String get refreshCustomRowsSubtitle =>
      'Wymuś pełną aktualizację pamięci podręcznej własnych wierszy.';

  @override
  String get refreshCustomRowsProgressTitle => 'Odświeżanie własnych wierszy';

  @override
  String get refreshCustomRowsProgressBody =>
      'Odświeżanie własnych wierszy i aktualizowanie ich pamięci podręcznej...';

  @override
  String get refreshCustomRowsDone => 'Odświeżono własne wiersze.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Nie udało się odświeżyć własnych wierszy: $detail';
  }

  @override
  String get rewatchRowTitle => 'Obejrzyj ponownie';

  @override
  String get displayRewatchRow => 'Pokaż sekcję „Obejrzyj ponownie”';

  @override
  String get displayRewatchRowSubtitle =>
      'Pokaż sekcję „Obejrzyj ponownie” na ekranie głównym.';

  @override
  String get rewatchSortDescription =>
      'Wybierz sposób sortowania ukończonych pozycji';

  @override
  String get rewatchSortRecentlyWatched => 'Ostatnio oglądane';

  @override
  String get rewatchSortRandom => 'Losowo';

  @override
  String get rewatchIncludeMovies => 'Uwzględnij filmy';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Pokazuj obejrzane filmy w sekcji „Obejrzyj ponownie”';

  @override
  String get rewatchIncludeShows => 'Uwzględnij seriale';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Pokazuj obejrzane seriale w sekcji „Obejrzyj ponownie”';

  @override
  String get rewatchIncludeCollections => 'Uwzględnij kolekcje';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Pokazuj obejrzane kolekcje w sekcji „Obejrzyj ponownie”';

  @override
  String get homeRowKindCollections => 'Wiersz kolekcji';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Wiersz kolekcji z serwera $server';
  }

  @override
  String get homeRowKindGenres => 'Wiersz gatunków';

  @override
  String get homeRowKindPlaylists => 'Wiersz playlist';

  @override
  String get homeRowKindAudio => 'Wiersz audio';

  @override
  String get stillWatchingPromptDescription =>
      'Pytaj, czy oglądać dalej po X odcinkach z rzędu.';

  @override
  String get audioRedetectTitle => 'Wykryj ponownie i zastosuj zalecane';

  @override
  String get audioRedetectSubtitle =>
      'Ponownie wykryj konfigurację dźwięku i przywróć zalecane ustawienia.';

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
