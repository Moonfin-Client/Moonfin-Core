// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Täytejakso';

  @override
  String get animeMarkerMixed => 'Mixed';

  @override
  String get animeMarkerAnimeCanon => 'Animen Kaanon';

  @override
  String get animeMarkerMangaCanon => 'Manga Kaanon';

  @override
  String get animeMarkerSubbed => 'Tekstitetty';

  @override
  String get animeMarkerDubbed => 'Dubattu';

  @override
  String get animeMarkerSubbedAndDubbed => 'Tekstitetty/Dubattu';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Odottaa';

  @override
  String get animeMarkerRecap => 'Yhteenveto';

  @override
  String get interfaceLanguage => 'Käyttöliittymän Kieli';

  @override
  String get systemLanguageDefault => 'Järjestelmän Oletus';

  @override
  String get signIn => 'Kirjaudu Sisään';

  @override
  String get signingIn => 'Kirjaudutaan sisään...';

  @override
  String get empty => 'Tyhjä';

  @override
  String connectingToServer(String serverName) {
    return 'Yhdistetään palvelimeen $serverName';
  }

  @override
  String get quickConnect => 'Pikayhteys';

  @override
  String get password => 'Salasana';

  @override
  String get username => 'Käyttäjätunnus';

  @override
  String get email => 'Sähköposti';

  @override
  String get quickConnectInstruction =>
      'Syötä tämä koodi palvelimesi verkkokäyttöliittymään:';

  @override
  String get quickConnectScanHint =>
      'Tai skannaa tämä puhelimella, joka on kirjautunut palvelimellesi';

  @override
  String get quickConnectTapOrScanHint =>
      'Hyväksy napauttamalla selaimessasi tai skannaa tämä toisella laitteella';

  @override
  String get timesUpTitle => 'Aika loppui';

  @override
  String get timesUpMessage => 'Tämä tili ei ole juuri nyt käytettävissä.';

  @override
  String timesUpMessageNamed(String name) {
    return 'käyttäjän $name tili ei ole tällä hetkellä käytettävissä.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Takaisin $minutes minuutissa',
      one: 'Takaisin 1 minuutissa',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Voit käyttää sitä uudelleen tänään kello $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Voit käyttää sitä uudelleen huomenna klo $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Voit käyttää sitä uudelleen $day klo $time.';
  }

  @override
  String get waitingForAuthorization => 'Odotetaan valtuutusta…';

  @override
  String get back => 'Takaisin';

  @override
  String get serverUnavailable => 'Palvelin ei ole käytettävissä';

  @override
  String get loginFailed => 'Kirjautuminen epäonnistui';

  @override
  String get loginForbidden =>
      'Tämä tili ei voi kirjautua sisään juuri nyt. Se saattaa olla sallittujen tuntiensa ulkopuolella, lukittu tai poistettu käytöstä. Yritä myöhemmin uudelleen tai pyydä apua järjestelmänvalvojalta.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ei ole käytettävissä: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ei ole käytettävissä ($status): $detail';
  }

  @override
  String get whosWatching => 'Kuka katsoo?';

  @override
  String get signedInOnThisDevice => 'Kirjautunut tälle laitteelle';

  @override
  String get pinRequired => 'PIN-koodi vaaditaan';

  @override
  String get passwordRequired => 'Salasana vaaditaan';

  @override
  String continueAsUser(String name) {
    return 'Jatka nimellä $name';
  }

  @override
  String switchToUser(String name) {
    return 'Vaihda käyttäjään $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Kirjautuneena käyttäjänä $user palvelimella $server';
  }

  @override
  String get accountActive => 'Aktiivinen';

  @override
  String get profilePictureChange => 'Vaihda kuva';

  @override
  String get profilePictureRemove => 'Poista kuva';

  @override
  String get profilePictureEditHint => 'Vaihda profiilikuva';

  @override
  String profilePictureUnsupported(String server) {
    return 'Tätä kuvaa ei voi käyttää profiilikuvana palvelimella $server';
  }

  @override
  String get profilePictureFailed => 'Profiilikuvan päivitys epäonnistui';

  @override
  String get avatarPickerTitle => 'Valitse avatar';

  @override
  String get avatarPickerSubtitle =>
      'Tästä tulee profiilikuvasi tällä palvelimella.';

  @override
  String get avatarPickerPeople => 'Henkilöt';

  @override
  String get avatarPickerAnimals => 'Eläimet';

  @override
  String get avatarPickerUse => 'Käytä tätä avataria';

  @override
  String get avatarPickerUpdated => 'Profiilikuva päivitetty';

  @override
  String get avatarPickerUploadPhoto => 'Lataa kuva';

  @override
  String get avatarPickerNow => 'Nyt';

  @override
  String get avatarPickerNew => 'Uusi';

  @override
  String get avatarPickerYourPicture => 'Kuvasi nyt';

  @override
  String get avatarPickerKeepCurrent => 'Pidä nykyinen kuvasi';

  @override
  String get addUser => 'Lisää Käyttäjä';

  @override
  String get selectServer => 'Valitse Palvelin';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versio $version';
  }

  @override
  String get savedServers => 'Tallennetut Palvelimet';

  @override
  String get discoveredServers => 'Löydetyt Palvelimet';

  @override
  String get noneFound => 'Ei löytynyt';

  @override
  String get unableToConnectToServer => 'Palvelimeen ei voi muodostaa yhteyttä';

  @override
  String get addServer => 'Lisää palvelin';

  @override
  String get embyConnect => 'Emby Yhteys';

  @override
  String get removeServer => 'Poista Palvelin';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Poistetaanko \"$serverName\" palvelimistasi?';
  }

  @override
  String get cancel => 'Keskeytä';

  @override
  String get remove => 'Poista';

  @override
  String get connectToServer => 'Yhdistä Palvelimeen';

  @override
  String get serverAddress => 'Palvelimen Osoite';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Yhdistä';

  @override
  String get secureStorageUnavailable =>
      'Turvallinen Tallennustila Ei Saatavilla';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ei voinut käyttää järjestelmäsi avainnippua. Kirjautumista voidaan jatkaa, mutta turvallinen tunnisteiden tallennus ei ehkä ole käytettävissä ennen kuin avainnippu avataan.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Sovelluksen Teema';

  @override
  String get detailScreenStyle => 'Yksityiskohtanäytön Tyyli';

  @override
  String get detailScreenStyleSubtitle =>
      'Miltä elokuva tai ohjelma näyttää kun avaat sen.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Käytetään musiikille, kirjoille ja soittolistoille $themeName teeman asettelun ollessa päällä';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassinen';

  @override
  String get detailScreenStyleModern => 'Moderni';

  @override
  String get detailScreenStyleSpotlight => 'Esittelyssä';

  @override
  String get spotlightMoreActions => 'Lisää Toimintoja';

  @override
  String get spotlightCastCrewStudios =>
      'Näyttelijät, Tuotantoryhmä ja Studiot';

  @override
  String get spotlightChaptersExtras => 'Luvut ja Lisämateriaalit';

  @override
  String get spotlightFileDetails => 'Tiedoston Tiedot';

  @override
  String get spotlightSimilarRecommendations => 'Vastaavat ja Suositukset';

  @override
  String get spotlightSeasonsEpisodes => 'Kaudet ja Jaksot';

  @override
  String get spotlightMoreEpisodes => 'Lisää Jaksoja';

  @override
  String get spotlightFilmography => 'Filmografia';

  @override
  String get spotlightCollectionsCard => 'Kokoelmat';

  @override
  String get spotlightPlaylistOrder => 'Soittolistan Järjestys';

  @override
  String get spotlightMoviesAndShows => 'Elokuvat & Sarjat';

  @override
  String get spotlightSimilarSeerr => 'Samankaltaiset (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Suositukset (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count henkilöä',
      one: '1 henkilö',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faktaa',
      one: '1 fakta',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tunnistetta',
      one: '1 tunniste',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studiota',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukua',
      one: '1 luku',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisämateriaalia',
      one: '1 lisämateriaali',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuotantokautta',
      one: '1 tuotantokausi',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaksoa',
      one: '1 jakso',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elokuvaa',
      one: '1 elokuva',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sarjaa',
      one: '1 sarja',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kappaletta',
      one: '1 kappale',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta',
      one: '1 kohde',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumia',
      one: '1 albumi',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kokoelmaa',
      one: '1 kokoelma',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nimikettä',
      one: '1 nimike',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistinen';

  @override
  String get detailScreenStyleStage => 'Stage';

  @override
  String get detailScreenStylePremiere => 'Premiere';

  @override
  String get detailScreenStyleQuickLook => 'Pikakatsaus';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Avaa koko sivu';

  @override
  String get quickLookBackToClose => 'Takaisin suljettaessa';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played / $total';
  }

  @override
  String get expandedTabs => 'Laajennetut Välilehdet';

  @override
  String get expandedTabsSubtitle =>
      'Näytä välilehden sisältö automaattisesti välilehtiä selatessasi. Poista käytöstä, jos haluat avata ja sulkea jokaisen välilehden itse.';

  @override
  String get showTechnicalDetails => 'Näytä tekniset tiedot';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Näytä koodekki, resoluutio ja suoratoistotiedot banneriyhteenvedossa';

  @override
  String get detailShowFullDate => 'Näytä koko päivämäärä';

  @override
  String get detailShowFullDateSubtitle =>
      'Näytä koko julkaisu- tai esityspäivämäärä pelkän vuosiluvun sijaan tietosivuilla';

  @override
  String get recommendationSystem => 'Suositusjärjestelmä';

  @override
  String get recommendationSystemSubtitle =>
      'Käytä Moonfin Recommends paikalliskirjastoalgoritmia, mediapalvelimesi Server Recommends -toimintoa tai online TMDb:n samankaltaisuusmittareita. Huomautus: Online suositukset vaativat Seerr integraation.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Suosittelee';

  @override
  String get recommendationSystemJellyfin => 'Palvelin Suosittelee';

  @override
  String get recommendationSystemTmdb => 'TMDb Samankaltaisuus';

  @override
  String get recommendationSystemHybrid => 'Hybridi';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Käytä Ikärajoitusta Suosituksissa';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Rajaa Moonfin Recommends ehdotuksia kohdemedian ikärajoituksen mukaan';

  @override
  String get interfaceStyle => 'Käyttöliittymän tyyli';

  @override
  String get interfaceStyleSubtitle =>
      'Automaattinen sopii laitteellesi. Valitse Apple tai Material pakottaaksesi tietyn ulkoasun.';

  @override
  String get appIcon => 'Sovelluskuvake';

  @override
  String get appIconClassic => 'Klassinen';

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
      'Moonfin suljetaan kuvakkeen vaihtamiseksi. Avaa se uudelleen uudesta kuvakkeesta.';

  @override
  String get interfaceStyleAutomatic => 'Automaattinen';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Käyttöliittymän Ulkoasu';

  @override
  String get interfaceLayoutSubtitle =>
      'Ohita havaittu asettelu, jos laitteen tiedot on luettu virheellisesti. Käynnistä Moonfin uudelleen, jotta muutokset astuvat voimaan.';

  @override
  String get interfaceLayoutAutomatic => 'Automaattinen';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Työpöytä';

  @override
  String get interfaceLayoutPhone => 'Puhelin';

  @override
  String get glassQuality => 'Lasin Laatuasetus';

  @override
  String get oledMode => 'OLED Tila';

  @override
  String get oledModeSubtitle =>
      'Syvennä mustan sävyjä ja tee taiteesta elävämpää. Toimii parhaiten OLED-näytöillä.';

  @override
  String get oledModeSubtle => 'Hienovarainen';

  @override
  String get oledModeVivid => 'Elävä';

  @override
  String get glassQualitySubtitle =>
      'Automaattinen valitsee parhaan lasiefektin tälle laitteelle. Täysi pakottaa aidon sumennuksen; Vähennetty käyttää kevyttä lasia, joka säästää GPU tehoa.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Täysi';

  @override
  String get glassQualityReduced => 'Kevennetty';

  @override
  String get performanceMode => 'Suorituskyky';

  @override
  String get performanceModeSubtitle =>
      'Automaattisesti mittaa tämän laitteen ja pidättelee muistiltaan vähäisiä, mikä pitää vähemmän kuvia muistissa ja jättää trailerit still kuviksi. Tulee täysimääräisesti voimaan seuraavalla käynnistyksellä.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Vakio';

  @override
  String get performanceModeReduced => 'Rajoitettu';

  @override
  String get rendererMode => 'Renderöijä';

  @override
  String get rendererModeSubtitle =>
      'Auto käyttää Impelleriä laatikoissa, joiden grafiikka pyörii sillä sujuvasti, ja Skiaa kaikkialla muualla. Valitse Skia, jos animaatiot tai videot näyttävät virheellisiltä. Astuu voimaan seuraavalla käynnistyksellä.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Pois päältä, koska tämän laitteen suorituskykyasetuksena on Alennettu';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Ota käyttöön täysin mukautettu teema ja vaihda Apple- tai Material-tyylisen käyttöliittymän välillä.';

  @override
  String get customThemeTitle => 'Mukautettu Teema';

  @override
  String get customThemeSubtitle =>
      'Mukautetut teemat muuttavat Moonfinin visuaalisia elementtejä. Valitse tyyliisi sopiva vaihtoehto näistä.';

  @override
  String get keyboardStyle => 'Näppäimistötyyli';

  @override
  String get keyboardStyleDescription =>
      'Natiivi käyttää televisiosi omaa näppäimistöä. Klassinen on alkuperäinen Moonfin näppäimistö. Lasi on huurrettu paneeli suuremmilla näppäimillä. Telakoitu täyttää ruudun alaosan ja näyttää kirjoittamasi asian näppäimien yläpuolella.';

  @override
  String get keyboardStyleNative => 'Natiivi';

  @override
  String get keyboardStyleClassic => 'Klassinen';

  @override
  String get keyboardStyleGlass => 'Lasi';

  @override
  String get keyboardStyleDocked => 'Telakoituna';

  @override
  String get keyboardSpace => 'välilyönti';

  @override
  String get keyboardHoldForAccents => 'odota aksentteja';

  @override
  String get keyboardClose => 'sulje';

  @override
  String get controller => 'Ohjain';

  @override
  String get gamepadNavigation => 'Peliohjaimella liikkuminen';

  @override
  String get gamepadNavigationDescription =>
      'Anna liitetyn peliohjaimen siirtää kohdistusta ja valita kohteita';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Alkuperäinen puhdas Moonfin oletusasetus.';

  @override
  String get themeNeonPulse => 'Neon pulssi';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave tyyli magentahehkuulla, syaanilla tekstillä ja voimakkaammalla kromikontrastilla';

  @override
  String get themeGlass => 'Lasi';

  @override
  String get themeGlassSubtitle =>
      'Nestemäinen lasityyli ja liukuva liukuväritausta, huurretut pinnat ja Apple-sininen korostus';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retrohenkinen pikseligrafiikkatyyli, jossa on paksu väripaletti, rosoiset reunat, voimakkaat varjot ja pikselifontti';

  @override
  String get embyConnectSignInSubtitle =>
      'Kirjaudu sisään Emby Connect -tililläsi';

  @override
  String get emailOrUsername => 'Sähköposti tai Käyttäjätunnus';

  @override
  String get selectAServer => 'Valitse Palvelin';

  @override
  String get tryAgain => 'Yritä uudelleen';

  @override
  String get noLinkedServers =>
      'Tähän Emby Connect tiliin ei ole linkitetty palvelimia';

  @override
  String get invalidEmbyConnectCredentials =>
      'Virheelliset Emby Connect tiedot';

  @override
  String get invalidEmbyConnectLogin =>
      'Virheellinen Emby Connect käyttäjätunnus tai salasana';

  @override
  String get embyConnectExchangeNotSupported =>
      'Palvelin ei tue Emby Connect tiedonsiirtoa';

  @override
  String get embyConnectNetworkError =>
      'Verkkovirhe otettaessa yhteyttä Emby Connectiin tai valittuun palvelimeen';

  @override
  String get signInWithPlex => 'Kirjaudu sisään Plexillä';

  @override
  String get plexLinkInstructions =>
      'Mene millä tahansa laitteella osoitteeseen plex.tv/link ja syötä tämä koodi';

  @override
  String get plexOpenLink => 'Avaa plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Odotan, että hyväksyt koodin...';

  @override
  String get plexSignInWithPassword => 'Kirjaudu sisään salasanalla';

  @override
  String get plexVerificationCode => 'Vahvistuskoodi';

  @override
  String get plexNoServers => 'Tältä tililtä ei löytynyt Plex palvelimia';

  @override
  String get loadingLinkedServers => 'Ladataan linkitettyjä palvelimia...';

  @override
  String get connectingToServerEllipsis => 'Yhdistetään palvelimeen…';

  @override
  String get noReachableAddress =>
      'Käytettävissä olevaa osoitetta ei ole annettu';

  @override
  String get invalidServerExchangeResponse =>
      'Palvelimen vaihto-päätepisteeltä saatiin virheellinen vastaus';

  @override
  String unableToConnectTo(String target) {
    return 'Yhteyden muodostaminen kohteeseen $target epäonnistui';
  }

  @override
  String get exitApp => 'Poistutaanko Moonfinista?';

  @override
  String get exitAppConfirmation => 'Haluatko varmasti poistua?';

  @override
  String get exit => 'Poistu';

  @override
  String get gameMenu => 'Valikko';

  @override
  String get gamePaused => 'Tauolla';

  @override
  String get gameSaveState => 'Tallenna tila';

  @override
  String get games => 'Pelit';

  @override
  String get gameLoadState => 'Lataa tila';

  @override
  String get gameFastForward => 'Pikakelaus';

  @override
  String get gameOrientation => 'Pelien näytön suuntaus';

  @override
  String get gameOrientationSubtitle => 'Näytön suunta pelejä pelattaessa';

  @override
  String get landscape => 'Vaakakuva';

  @override
  String get portrait => 'Pystykuva';

  @override
  String get gameEmulatorSettings => 'Emulaattorin asetukset';

  @override
  String get gameNoCoreOptions =>
      'Tässä ytimessä ei ole säädettäviä asetuksia.';

  @override
  String get gameHoldToOpenMenu => 'Avaa valikko pitämällä painettuna';

  @override
  String get gameKeepPlaying => 'Jatka pelaamista';

  @override
  String get gameSaveAndExit => 'Tallenna & Poistu';

  @override
  String get gameExitGame => 'Poistu pelistä';

  @override
  String get gameSavingBeforeExit => 'Tallennetaan…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Tilan tallennus epäonnistui. Peli jatkuu.';

  @override
  String get gamePlaybackUnsupported =>
      'Pelin toistoa ei tueta tällä laitteella vielä.';

  @override
  String get noHomeRowsLoaded => 'Kotirivejä ei voitu ladata';

  @override
  String get noHomeRowsHint =>
      'Yritä päivittää tai vähentää aktiivisia kotisivun osioita.';

  @override
  String get retryHomeRows => 'Yritä Ladata Kotirivit Uudelleen';

  @override
  String get guide => 'Opas';

  @override
  String get recordings => 'Tallenteet';

  @override
  String get schedule => 'Ajastus';

  @override
  String get series => 'Sarjat';

  @override
  String get noItemsFound => 'Kohteita ei löytynyt';

  @override
  String get home => 'Koti';

  @override
  String get browseAll => 'Selaa kaikkia';

  @override
  String get genres => 'Genret';

  @override
  String get collectionPlaceholder => 'Kokoelman kohteet näkyvät täällä';

  @override
  String get browseByLetter => 'Selaa Aakkosjärjestyksessä';

  @override
  String get alphabeticalBrowsePlaceholder => 'Aakkosselaus ilmestyy tähän';

  @override
  String get suggestions => 'Ehdotuksia';

  @override
  String get suggestionsPlaceholder => 'Ehdotetut kohteet näkyvät täällä';

  @override
  String get failedToLoadLibraries => 'Kirjastojen lataaminen epäonnistui';

  @override
  String get noLibrariesFound => 'Kirjastoja ei löytynyt';

  @override
  String get library => 'Kirjasto';

  @override
  String get displaySettings => 'Näyttöasetukset';

  @override
  String get allGenres => 'Kaikki Genret';

  @override
  String get noGenresFound => 'Tyylilajeja ei löytynyt';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kansion lataaminen epäonnistui: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Tämä kansio on tyhjä';

  @override
  String itemCountLabel(int count) {
    return '$count kohteita';
  }

  @override
  String get failedToLoadFavorites => 'Suosikkien lataaminen epäonnistui';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get noFavoritesYet => 'Ei vielä suosikkeja';

  @override
  String get favorites => 'Suosikit';

  @override
  String totalCountItems(int count) {
    return '$count Kohteet';
  }

  @override
  String get continuing => 'Jatkuu';

  @override
  String get ended => 'Päättynyt';

  @override
  String get seriesStatusUnreleased => 'Julkaisematon';

  @override
  String get sortAndFilter => 'Lajittele & Suodata';

  @override
  String get type => 'Tyyppi';

  @override
  String get sortBy => 'Lajitteluperuste';

  @override
  String get display => 'Näyttö';

  @override
  String get imageType => 'Kuvatyyppi';

  @override
  String get posterSize => 'Julisteen koko';

  @override
  String get small => 'Pieni';

  @override
  String get medium => 'Keskikokoinen';

  @override
  String get large => 'Suuri';

  @override
  String get extraLarge => 'Erittäin Suuri';

  @override
  String get uiScaleGrandparents => 'Isovanhemmat';

  @override
  String get uiScaleGreatGrandparents => 'Isoisoisovanhemmat';

  @override
  String get scrollDirection => 'Vierityssuunta';

  @override
  String get scrollDirectionVertical => 'Pystysuora';

  @override
  String get scrollDirectionHorizontal => 'Vaakasuora';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genret';
  }

  @override
  String get views => 'Näkymät';

  @override
  String get albums => 'Albumit';

  @override
  String get albumArtists => 'Albumin artistit';

  @override
  String get artists => 'Artistit';

  @override
  String get bookmarks => 'Kirjanmerkit';

  @override
  String get noSavedBookmarks =>
      'Tälle nimikkeelle ei ole vielä tallennettu kirjanmerkkejä.';

  @override
  String get openBook => 'Avaa Kirja';

  @override
  String get chapter => 'Luku';

  @override
  String get page => 'Sivu';

  @override
  String get bookmark => 'Kirjanmerkki';

  @override
  String get justNow => 'Juuri nyt';

  @override
  String minutesAgo(int count) {
    return '${count}m sitten';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h sitten';
  }

  @override
  String daysAgo(int count) {
    return '$count pv sitten';
  }

  @override
  String get discoverySubjects => 'Löydön kohteet';

  @override
  String get apply => 'Käytä';

  @override
  String get openLink => 'Avaa linkki';

  @override
  String get scanWithYourPhone => 'Skannaa puhelimellasi';

  @override
  String get audiobookGenres => 'Äänikirjan Genret';

  @override
  String get scrollLeft => 'Vieritä vasen';

  @override
  String get scrollRight => 'Vieritä oikea';

  @override
  String get scrollToTop => 'Vieritä sivun alkuun';

  @override
  String get couldNotLoadGenre => 'Tätä genreä ei voitu ladata juuri nyt.';

  @override
  String get continueReading => 'Jatka lukemista';

  @override
  String get savedHighlights => 'Tallennetut kohokohdat';

  @override
  String get continueListening => 'Jatka kuuntelua';

  @override
  String get listen => 'Kuunnella';

  @override
  String get resume => 'Jatka';

  @override
  String get failedToLoadLibrary => 'Kirjaston lataaminen epäonnistui';

  @override
  String get popularNow => 'Suosittu nyt';

  @override
  String get savedForLater => 'Tallennettu Myöhemmäksi';

  @override
  String get topListens => 'Suosituimmat Kuuntelut';

  @override
  String get unreadDiscoveries => 'Lukemattomat Löydökset';

  @override
  String get pickUpAgain => 'Poimi uudelleen';

  @override
  String get bookHighlightsDescription =>
      'Kirjasi, joissa on korostuksia, suosikkeja tai lukuedistymistä.';

  @override
  String get handPickedFromLibrary => 'Valikoitu kirjastostasi.';

  @override
  String get handPickedFromListeningQueue => 'Poimittu kuuntelujonostasi.';

  @override
  String get booksWithHighlights =>
      'Kirjat, joissa on korostuksia, suosikkeja tai lukuedistymistä.';

  @override
  String get jumpBackNarration =>
      'Palaa takaisin kerrontaan etsimättä kohtaasi uudelleen.';

  @override
  String get unreadBooksReady =>
      'Lukemattomat kirjat valmiina seuraavaa hiljaista hetkeä varten.';

  @override
  String get quickAccessFavorites =>
      'Nopea pääsy kirjoihin, joiden luokse palaat yhä uudelleen.';

  @override
  String get searchAudiobooks => 'Etsi äänikirjoja';

  @override
  String get searchYourLibrary => 'Hae kirjastostasi';

  @override
  String get pickUpStory => 'Jatka tarinaa siitä, mihin jäit';

  @override
  String get savedPlacesChapters => 'Tallennetut paikat ja keskeneräiset luvut';

  @override
  String authorsCount(int count) {
    return '$count kirjoittajat';
  }

  @override
  String genresCount(int count) {
    return '$count genreä';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% valmis';
  }

  @override
  String get readyWhenYouAre => 'Valmis kun sinä olet';

  @override
  String get details => 'Tiedot';

  @override
  String get listeningRoom => 'Kuunteluhuone';

  @override
  String get bookmarksAndProgress => 'Kirjanmerkit & Edistyminen';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count nimikettä järjestetty lukeminen edellä tapahtuvaan selaamiseen.';
  }

  @override
  String get titles => 'Otsikot';

  @override
  String get allTitles => 'Kaikki Otsikot';

  @override
  String get authors => 'Kirjoittaja';

  @override
  String get browseByAuthor => 'Selaa Kirjoittajan Mukaan';

  @override
  String get browseByGenre => 'Selaa Tyylilajin Mukaan';

  @override
  String get discover => 'Tutustu';

  @override
  String get noBookmarkedItems => 'Ei kirjanmerkittyjä kohteita vielä';

  @override
  String get nothingMatchesSection =>
      'Tähän osioon ei löydy vielä mitään. Kokeile toista välilehteä tai palaa asiaan kirjaston synkronoinnin päätyttyä.';

  @override
  String get audiobooks => 'Äänikirjat';

  @override
  String noLabelFound(String label) {
    return 'Ei löytynyt kohdetta $label';
  }

  @override
  String get folder => 'Kansio';

  @override
  String get filters => 'Suodattimet';

  @override
  String get readingStatus => 'Lukutilanne';

  @override
  String get playedStatus => 'Pelitilanne';

  @override
  String get readStatus => 'Lue';

  @override
  String get watched => 'Katsotut';

  @override
  String get unread => 'Lukematon';

  @override
  String get unwatched => 'Katsomaton';

  @override
  String get seriesStatus => 'Sarjan tila';

  @override
  String get allLibraries => 'Kaikki kirjastot';

  @override
  String get books => 'Kirjat';

  @override
  String get latestBooks => 'Uusimmat kirjat';

  @override
  String get latestAudiobooks => 'Uusimmat Äänikirjat';

  @override
  String get latestComics => 'Viimeisimmät Sarjakuvat';

  @override
  String get comics => 'Sarjakuvat';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjaa',
      one: '1 kirja',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kirja';

  @override
  String get bookFormatAudiobook => 'Äänikirja';

  @override
  String get bookFormatComic => 'Sarjakuva';

  @override
  String get noBooksFound => 'Ei Kirjoja Löytynyt';

  @override
  String get noBooksFoundDescription =>
      'Tässä kirjastossa ei ole vielä yhtään kirjaa, äänikirjaa tai sarjakuvaa.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% luettu';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time jäljellä';
  }

  @override
  String get bookHeroRead => 'Lue';

  @override
  String get bookHeroListen => 'Kuuntele';

  @override
  String get author => 'Tekijä';

  @override
  String get unknownAuthor => 'Tuntematon tekijä';

  @override
  String get uncategorized => 'Luokittelematon';

  @override
  String get overview => 'Yleiskatsaus';

  @override
  String get noLibrivoxDescription =>
      'LibriVox ei ole vielä lisännyt kuvausta tälle teokselle.';

  @override
  String get readers => 'Lukijat';

  @override
  String get openLinks => 'Avaa Linkit';

  @override
  String get librivoxPage => 'LibriVox sivu';

  @override
  String get internetArchive => 'Internet Arkisto';

  @override
  String get rssFeed => 'RSS Syöte';

  @override
  String get downloadZip => 'Lataa Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count osiota';
  }

  @override
  String firstPublished(int year) {
    return 'Julkaistu ensimmäisen kerran $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Open Library ei ole vielä lisännyt yleiskatsausta tälle teokselle.';

  @override
  String get subjects => 'Aiheet';

  @override
  String get all => 'Kaikki';

  @override
  String booksCount(int count) {
    return '$count kirjat';
  }

  @override
  String get couldNotLoadSubject => 'Tätä aihetta ei voitu ladata juuri nyt.';

  @override
  String get audiobookDetails => 'Äänikirjan tiedot';

  @override
  String authorsCountTitle(int count) {
    return '$count Tekijät';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count äänikirjaa',
      one: '1 äänikirja',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Kappalelista';

  @override
  String get itemListPlaceholder => 'Kohdelista näkyy täällä';

  @override
  String get failedToLoad => 'Lataus epäonnistui';

  @override
  String get delete => 'Poista';

  @override
  String get save => 'Tallenna';

  @override
  String get moreLikeThis => 'Lisää tällaista';

  @override
  String get castAndCrew => 'Näyttelijät & Työryhmä';

  @override
  String get collection => 'Kokoelma';

  @override
  String get episodes => 'Jaksot';

  @override
  String get nextUp => 'Seuraavana';

  @override
  String get seasons => 'Kaudet';

  @override
  String get chapters => 'Luvut';

  @override
  String get features => 'Ominaisuudet';

  @override
  String get movies => 'Elokuvat';

  @override
  String get musicVideos => 'Musiikkivideot';

  @override
  String get other => 'Muut';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Samankaltaiset Artistit';

  @override
  String get tableOfContents => 'Sisällysluettelo';

  @override
  String get tracklist => 'Kappalelista';

  @override
  String discNumber(int number) {
    return 'Levy $number';
  }

  @override
  String get biography => 'Elämäkerta';

  @override
  String get authorDetails => 'Tekijän tiedot';

  @override
  String get noOverviewAvailable =>
      'Tälle nimikkeelle ei ole vielä saatavilla yleiskuvausta.';

  @override
  String get noBiographyAvailable => 'Tällä kirjailijalla ei ole elämäkertaa.';

  @override
  String get unableToLoadAuthorDetails =>
      'Tekijän tietoja ei voitu ladata juuri nyt.';

  @override
  String published(int year) {
    return 'Julkaistu $year';
  }

  @override
  String get publicationDateUnknown => 'Julkaisupäivä tuntematon';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tuotantokautta',
      one: '1 Tuotantokausi',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Päättyy klo $time';
  }

  @override
  String get items => 'Kohteet';

  @override
  String get extras => 'Ekstrat';

  @override
  String get additionalParts => 'Muut osat';

  @override
  String get behindTheScenes => 'Kulissien takana';

  @override
  String get deletedScenes => 'Poistetut kohtaukset';

  @override
  String get featurettes => 'Lisämateriaalit';

  @override
  String get interviews => 'Haastattelut';

  @override
  String get scenes => 'Tilanteet';

  @override
  String get shorts => 'Lyhyt elokuvat';

  @override
  String get trailers => 'Trailerit';

  @override
  String timeRemaining(String time) {
    return '$time jäljellä';
  }

  @override
  String endsIn(String time) {
    return 'Päättyy $time kuluttua';
  }

  @override
  String get view => 'Näkymä';

  @override
  String get resumeReading => 'Jatka lukemista';

  @override
  String get read => 'Lukea';

  @override
  String resumeFrom(String position) {
    return 'Jatka kohdasta $position';
  }

  @override
  String get play => 'Toista';

  @override
  String get startOver => 'Aloita alusta';

  @override
  String get restart => 'Aloita Alusta';

  @override
  String get readOffline => 'Lue offline';

  @override
  String get playOffline => 'Pelaa offline';

  @override
  String get audio => 'Ääni';

  @override
  String get subtitles => 'Tekstitykset';

  @override
  String get version => 'Versio';

  @override
  String get cast => 'Striimaus';

  @override
  String get castMembers => 'Näyttelijät';

  @override
  String get trailer => 'Traileri';

  @override
  String get finished => 'Valmis';

  @override
  String get favorited => 'Suosikit';

  @override
  String get favorite => 'Suosikki';

  @override
  String get playlist => 'Soittolista';

  @override
  String get downloaded => 'Ladattu';

  @override
  String get finalizingDownload => 'Viimeistellään…';

  @override
  String get queuedDownload => 'Jonossa';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jonossa enemmän',
      one: '1 jonossa enemmän',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Lataa kaikki';

  @override
  String get download => 'Lataa';

  @override
  String get deleteDownloaded => 'Poista ladatut';

  @override
  String get goToSeries => 'Avaa sarja';

  @override
  String get goToAlbum => 'Siirry albumiin';

  @override
  String get goToArtist => 'Siirry Artistiin';

  @override
  String get goToAlbumOrArtist => 'Siirry albumiin tai artistiin';

  @override
  String get editMetadata => 'Muokkaa metatietoja';

  @override
  String get less => 'Vähemmän';

  @override
  String get more => 'Lisää';

  @override
  String get deleteItem => 'Poista kohde';

  @override
  String get deletePlaylist => 'Poista soittolista';

  @override
  String get deletePlaylistMessage =>
      'Poistetaanko tämä soittolista palvelimelta?';

  @override
  String get deleteItemMessage => 'Poistetaanko tämä kohde palvelimelta?';

  @override
  String get failedToDeletePlaylist => 'Soittolistan poistaminen epäonnistui';

  @override
  String get failedToDeleteItem => 'Kohteen poistaminen epäonnistui';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Poisto epäonnistui seuraavalla virheellä: $error';
  }

  @override
  String get renamePlaylist => 'Nimeä soittolista uudelleen';

  @override
  String get playlistName => 'Soittolistan nimi';

  @override
  String get deleteDownloadedAlbum => 'Poista ladattu albumi';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Poistetaanko ladatut raidat kohteelle \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Ladatut kappaleet poistettu';

  @override
  String get downloadedTracksDeleteFailed =>
      'Joitakin ladattuja raitoja ei voitu poistaa';

  @override
  String get noTracksLoaded => 'Ei ladattuja raitoja';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ei ladattua $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Ladataan $title ($count kohteita)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Haluatko varmasti poistaa kohteen \"$name\" palvelimelta? Tätä toimintoa ei voi kumota.';
  }

  @override
  String get itemDeleted => 'Kohde poistettu';

  @override
  String get noPlayableTrailerFound => 'Toistettavaa traileria ei löytynyt.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Kirjamuotoa ei tueta: .$extension';
  }

  @override
  String get audioTrack => 'Ääniraita';

  @override
  String get noOtherAudioTracks => 'Ei muita ääniraitoja';

  @override
  String get subtitleTrack => 'Tekstitysraita';

  @override
  String get none => 'Ei mitään';

  @override
  String get downloadSubtitlesLabel => 'Lataa tekstitykset...';

  @override
  String get searchOpenSubtitlesPlugin => 'Hae OpenSubtitles palvelun avulla';

  @override
  String get downloadSubtitles => 'Lataa tekstitykset';

  @override
  String get searchingSubtitles => 'Etsitään tekstityksiä…';

  @override
  String get fetchingSubtitles => 'Ladataan tekstityksiä';

  @override
  String get downloadingSubtitle => 'Lataa tekstitys…';

  @override
  String get selectedSubtitleInvalid => 'Valittu tekstitys on virheellinen.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Tekstitys ladattu ja valittu: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Tekstitys ladattu. Sen näkymisessä saattaa kestää hetki, kun Jellyfin päivittää kohdetta.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Etätekstityksiä ei löytynyt kielelle $language.';
  }

  @override
  String get selectVersion => 'Valitse Versio';

  @override
  String versionNumber(int number) {
    return 'Versio $number';
  }

  @override
  String get downloadAllQuality => 'Lataa kaikki – Laatu';

  @override
  String get downloadQuality => 'Lataamisen Laatu';

  @override
  String get downloadQualityHigh => 'Korkea';

  @override
  String get downloadQualityMedium => 'Keskikokoinen';

  @override
  String get downloadQualityLow => 'Alhainen';

  @override
  String get downloadQualityMobile => 'mobiili';

  @override
  String get originalFileNoReencoding =>
      'Alkuperäinen tiedosto, ei uudelleenkoodausta';

  @override
  String get originalFilesNoReencoding =>
      'Alkuperäiset tiedostot, ei uudelleenkoodausta';

  @override
  String get noEpisodesLoaded => 'Ei ladattuja jaksoja';

  @override
  String get downloadScopeTitle => 'Mitä ladataan';

  @override
  String get downloadAllEpisodes => 'Kaikki jaksot';

  @override
  String get downloadUnwatchedEpisodes => 'Kaikki katsomattomat jaksot';

  @override
  String get downloadAllMovies => 'Kaikki elokuvat';

  @override
  String get downloadUnwatchedMovies => 'Kaikki katsomattomat elokuvat';

  @override
  String get downloadAllItems => 'Kaikki kohteet';

  @override
  String get downloadUnwatchedItems => 'Kaikki katsomattomat kohteet';

  @override
  String get downloadScopeLoading => 'Ladataan kohteita...';

  @override
  String get downloadScopeLoadFailed => 'Kohteita ei voitu ladata';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size yhteensä';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received / $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size yhteensä';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count tuntematon';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Ladataan $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Poista ladatut tiedostot';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Poistetaanko kohteen $typeLabel paikalliset tiedostot?\n\nTämä vapauttaa tallennustilaa. Voit ladata ne uudelleen myöhemmin.';
  }

  @override
  String get downloadedFilesDeleted => 'Ladatut tiedostot on poistettu';

  @override
  String get failedToDeleteFiles => 'Tiedostojen poistaminen epäonnistui';

  @override
  String get deleteFiles => 'Poista tiedostot';

  @override
  String get director => 'OHJAAJA';

  @override
  String get starring => 'PÄÄOSASSA';

  @override
  String get directors => 'OHJAUS';

  @override
  String get writer => 'KÄSIKIRJOITUS';

  @override
  String get writers => 'KÄSIKIRJOITTAJAT';

  @override
  String get episodeDirector => 'Jakson Ohjaaja';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Jakson ohjaaja)';
  }

  @override
  String get episodeWriter => 'Jakson Kirjoittaja';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Jakson Kirjoittaja)';
  }

  @override
  String get guestStar => 'Vieraileva Tähti';

  @override
  String guestStarWithRole(String role) {
    return '$role (Vierasnäyttelijä)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count lisää';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Jaksot';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Jakso $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Luku $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kappaletta',
      one: '1 kappale',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukua',
      one: '1 luku',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Syntynyt $date';
  }

  @override
  String died(String date) {
    return 'Kuollut $date';
  }

  @override
  String age(int age) {
    return 'Ikä $age';
  }

  @override
  String get showLess => 'Näytä vähemmän';

  @override
  String get readMore => 'Lue lisää';

  @override
  String get shuffle => 'Sekoita';

  @override
  String get shuffleAll => 'Sekoita kaikki';

  @override
  String get shuffleAllMusic => 'Sekoita kaikki musiikki';

  @override
  String get carSignInPrompt => 'Kirjaudu sisään Moonfiniin puhelimellasi';

  @override
  String get carServerUnreachable => 'Palvelimeen ei saada yhteyttä';

  @override
  String get carListenNow => 'Kuuntele Nyt';

  @override
  String get carRecentlyPlayed => 'Äskettäin Soitetut';

  @override
  String get carInstantMix => 'Välitön Sekoitus';

  @override
  String downloadsCount(int count) {
    return '$count lataukset';
  }

  @override
  String get perfectMatch => 'Täydellinen vastaavuus';

  @override
  String get aiTranslated => 'Tekoälyn Kääntämä';

  @override
  String get machineTranslated => 'Koneellisesti Käännetty';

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
    return 'Etätekstityksen $action edellyttää tämän käyttäjän Jellyfin-tekstityksen hallintaoikeutta.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Tätä kohdetta ei löytynyt etätekstityksen $action palvelimelta.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Etätekstityksen $action epäonnistui: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Etätekstityksen $action epäonnistui (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Etätekstitysten $action epäonnistui.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'kaikki ladatut jaksot nimelle \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'kaikki ladatut jaksot tällä tuotantokaudella';

  @override
  String get stillWatching => 'Vieläkö Katsot?';

  @override
  String get unableToLoadTrailerStream =>
      'Trailerin suoratoiston lataaminen epäonnistui.';

  @override
  String get trailerTimedOut => 'Trailerin lataaminen aikakatkaistiin.';

  @override
  String get playbackFailedForTrailer => 'Tämän trailerin toisto epäonnistui.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Suoratoisto ei ole käytettävissä offline-toiston aikana.';

  @override
  String castActionFailed(String label, String error) {
    return 'toiminto $label epäonnistui: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Lähetysäänen voimakkuuden asettaminen epäonnistui: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Ohjaimet';
  }

  @override
  String get deviceVolume => 'Laitteen Äänenvoimakkuus';

  @override
  String get unavailable => 'Ei saatavilla';

  @override
  String get pause => 'Keskeytä';

  @override
  String get syncPosition => 'Synkronointipaikka';

  @override
  String stopCast(String label) {
    return 'Pysäytä $label';
  }

  @override
  String get playerQueue => 'Toistojono';

  @override
  String get playerPreviousQueueItem => 'Edellinen jonokohde';

  @override
  String get playerNextQueueItem => 'Seuraava jonokohde';

  @override
  String get queueIsEmpty => 'Jonossa ei ole kohteita';

  @override
  String trackNumber(int number) {
    return 'Seuraa $number';
  }

  @override
  String get remotePlayback => 'Etätoisto';

  @override
  String get castingToGoogleCast => 'Lähetys Google Castiin';

  @override
  String get castingViaAirPlay => 'Air';

  @override
  String get castingViaDlna => 'Lähetys DLNA kautta';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekuntia';
  }

  @override
  String get longPressToUnlock => 'Paina pitkään avataksesi';

  @override
  String get off => 'Pois';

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
  String get audioDelay => 'Ääniviive';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Tekstityksen Viive';

  @override
  String get reset => 'Nollaa';

  @override
  String get unknown => 'Tuntematon';

  @override
  String get unknownSize => 'Tuntematon Koko';

  @override
  String get unknownCodec => 'Tuntematon Koodekki';

  @override
  String get playbackInformation => 'Toiston Tiedot';

  @override
  String get showMpvStats => 'Näytä mpv Tilastot (Shift+I)';

  @override
  String get hideMpvStats => 'Piilota mpv Tilastot (Shift+I)';

  @override
  String get showPlaybackStats => 'Näytä toistotilastot';

  @override
  String get hidePlaybackStats => 'Piilota toistotilastot';

  @override
  String get playbackStatsNetworkActivity => 'Verkkotoiminta';

  @override
  String get playbackStatsBufferHealth => 'Bufferin Kunto';

  @override
  String get playbackStatsBufferMemory => 'Puskurimuisti';

  @override
  String get playbackStatsRebuffers => 'Rebufferit';

  @override
  String get keyboardShortcutsTitle => 'Pikanäppäimet';

  @override
  String get keyboardShortcutsSubtitle =>
      'Pikanäppäimet sovellukselle, videosoittimelle ja lukijalle';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Paina? tai F1 videon toiston aikana nähdäksesi tämän listan poistumatta soittimesta.';

  @override
  String get keyboardShortcutsSectionApp => 'Kaikkialla';

  @override
  String get keyboardShortcutsSectionAppScope => 'Millä tahansa näytöllä';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videosoitin';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Kun video on auki, toistetaan tai pysäytettynä';

  @override
  String get keyboardShortcutsSectionReader => 'Kirja- ja sarjakuvalukija';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Kirjaa tai sarjakuvaa lukiessa';

  @override
  String get keyNameArrowKeys => 'Nuolinäppäimet';

  @override
  String get keyNameSpace => 'Väli';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Poista';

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
  String get keyNameScrollWheel => 'Vierityspyörä';

  @override
  String get shortcutMoveFocus => 'Siirry kohteiden välillä';

  @override
  String get shortcutActivate => 'Avaa valittu kohde';

  @override
  String get shortcutGoBack => 'Palaa takaisin';

  @override
  String get shortcutToggleFullscreen =>
      'Koko näytön tila päällä tai pois päältä';

  @override
  String get shortcutQuit => 'Poistu Moonfinistä';

  @override
  String get shortcutPlayPause => 'Toista tai keskeytä';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Näytä säätimet tai toista / keskeytä, jos ne näkyvät';

  @override
  String get shortcutSeekBack =>
      'Kelaa taaksepäin (pidä painettuna suurempia hyppyjä varten)';

  @override
  String get shortcutSeekForward =>
      'Kelaa eteenpäin (pidä painettuna suurempia hyppyjä varten)';

  @override
  String get shortcutVolumeUp => 'Äänenvoimakkuus ylös';

  @override
  String get shortcutVolumeDown => 'Äänenvoimakkuus alas';

  @override
  String get shortcutMute => 'Mykistä tai poista mykistys';

  @override
  String get shortcutToggleSubtitles => 'Tekstitys päällä tai pois';

  @override
  String get shortcutSlower => 'Hidasta';

  @override
  String get shortcutFaster => 'Nopeuta toistoa';

  @override
  String get shortcutPlaybackInfo => 'Näytä toistotiedot';

  @override
  String get shortcutMpvStats => 'mpv-tilastot päälle tai pois';

  @override
  String get shortcutRecropBlackBars => 'Rajaa mustat palkit uudelleen';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Poistu koko näytön tilasta tai pysäytä, jos se ei ole koko näytön tilassa';

  @override
  String get shortcutHideControls => 'Piilota säätimet';

  @override
  String get shortcutStopPlayback => 'Pysäytä toisto';

  @override
  String get shortcutNextItem => 'Seuraava kappale';

  @override
  String get shortcutPreviousItem => 'Edellinen kappale';

  @override
  String get shortcutSkipSegment =>
      'Ohita intro tai tekijätiedot kun niitä tarjotaan';

  @override
  String get shortcutShowShortcuts => 'Näytä tämä luettelo';

  @override
  String get shortcutNextPage => 'Seuraava sivu';

  @override
  String get shortcutPreviousPage => 'Edellinen sivu';

  @override
  String get shortcutScrollPage => 'Vieritä sivua (e-kirjat)';

  @override
  String get shortcutFirstPage => 'Ensimmäinen sivu tai luvun alku';

  @override
  String get shortcutLastPage => 'Viimeinen sivu tai luvun loppu';

  @override
  String get shortcutZoom => 'Lähennä tai loitonna (sarjakuvat)';

  @override
  String get shortcutResetZoom => 'Nollaa zoomaus (sarjakuvat)';

  @override
  String get playback => 'Toisto';

  @override
  String get playMethod => 'Toistotapa';

  @override
  String get directPlay => 'Suoratoisto';

  @override
  String get directStream => 'Suoratoisto';

  @override
  String get transcoding => 'Transkoodaus';

  @override
  String get transcodeReasons => 'Transkoodauksen Syyt';

  @override
  String get player => 'Soitin';

  @override
  String get container => 'Säiliö';

  @override
  String get bitrate => 'Bittinopeus';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resoluutio';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videon renderointi';

  @override
  String get videoRendererDescription =>
      'Natiivi ikkuna tarjoaa sulavimman liikkeen ja lähettää HDR:n näytölle koskemattomana. Kokeile toista vaihtoehtoa, jos video käyttäytyy huonosti.';

  @override
  String get videoRendererNativeWindow => 'Älykkäät ikkunat (suositeltava)';

  @override
  String get videoRendererNativeHdrOnly => 'Natiivi ikkuna vain HDR:lle';

  @override
  String get videoRendererInApp => 'Sovelluksen sisäinen (vanhentunut)';

  @override
  String get track => 'Raita';

  @override
  String get channels => 'Kanavat';

  @override
  String get format => 'Muoto';

  @override
  String get external => 'Ulkoinen';

  @override
  String get embedded => 'Upotettu';

  @override
  String castSessionError(String protocol) {
    return '$protocol istuntovirhe';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kirjan tietojen lataaminen epäonnistui: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB tiedostojen hahmennus sovelluksen sisällä ei ole vielä saatavilla tällä alustalla.';

  @override
  String get bookReadingUnavailableTitle => 'Kirjoja ei voi lukea Apple TV:ssä';

  @override
  String get bookReadingUnavailableMessage =>
      'Avaa se Moonfinissa puhelimella, tabletilla tai tietokoneella lukeaksesi sen. Äänikirjat soivat edelleen täällä.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Tätä muotoa (.$extension) ei voi vielä renderöidä sovelluksen sisällä.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Upotettujen asiakirjojen hahmennus ei ole käytettävissä tällä alustalla.';

  @override
  String get couldNotOpenExternalViewer =>
      'Ulkoista katseluohjelmaa ei voitu avata.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Sovelluksen sisäisen lukijan avaaminen epäonnistui: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Kirjanmerkki on jo tallennettu kohteeseen $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Kirjanmerkki lisätty: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ei kirjanmerkkejä vielä.\nNapauta kirjanmerkkikuvaketta lukiessasi tallentaaksesi sijaintisi.';

  @override
  String get noTableOfContentsAvailable =>
      'Sisällysluetteloa ei ole saatavilla';

  @override
  String pageLabel(int number) {
    return 'Sivu $number';
  }

  @override
  String get position => 'asema';

  @override
  String get bookReader => 'Kirjan lukija';

  @override
  String formatExtension(String extension) {
    return 'Muoto:.$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% luettu';
  }

  @override
  String get updating => 'Päivitetään...';

  @override
  String get markUnread => 'Merkitse lukemattomaksi';

  @override
  String get markAsRead => 'Merkitse luetuksi';

  @override
  String get reloadReader => 'Päivitä Lukija';

  @override
  String get noPagesFound => 'Sivuja ei löytynyt.';

  @override
  String get failedToDecodePageImage => 'Sivun kuvan purkaminen epäonnistui.';

  @override
  String resetZoom(String zoom) {
    return 'Palauta zoomaus (${zoom}x)';
  }

  @override
  String get singlePage => 'Yksi sivu';

  @override
  String get twoPageSpread => 'Auennut Aukeama';

  @override
  String get addBookmark => 'Lisää kirjanmerkki';

  @override
  String get bookmarksEllipsis => 'Kirjanmerkit...';

  @override
  String get markedAsRead => 'Merkitty luetuksi';

  @override
  String get markedAsUnread => 'Merkitty lukemattomaksi';

  @override
  String failedToUpdateReadState(String error) {
    return 'Luetun tilan päivitys epäonnistui: $error';
  }

  @override
  String get themeSystem => 'Teema: Järjestelmä';

  @override
  String get themeLight => 'Teema: Vaalea';

  @override
  String get themeDark => 'Teema: Tumma';

  @override
  String get themeSepia => 'Teema: Seepia';

  @override
  String get invertColorsFixedLayout => 'Käänteiset värit (kiinteä asettelu)';

  @override
  String get invertColorsPdf => 'Käänteiset värit (PDF)';

  @override
  String get preparingInAppReader =>
      'Valmistellaan sovelluksen sisäistä lukijaa...';

  @override
  String get pdfDataNotAvailable => 'PDF tietoja ei ole saatavilla.';

  @override
  String get readerFallbackModeActive => 'Lukijan varatila aktiivinen';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Tämä alusta ei voi isännöidä upotettua asiakirjamoottoria $extension tiedostoille.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Käytä Reload Reader sovellusta vaihdettuasi tuettuun alustakohteeseen (Android, iOS, macOS).';

  @override
  String get openExternally => 'Avaa ulkoisesti';

  @override
  String get noEpubChaptersFound => 'EPUB lukuja ei löytynyt.';

  @override
  String get readerNotReady => 'Lukija ei ole valmis.';

  @override
  String get seriesRecordings => 'Sarjan tallenteet';

  @override
  String get now => 'Nyt';

  @override
  String get sports => 'Urheilu';

  @override
  String get news => 'Uutiset';

  @override
  String get kids => 'Lapset';

  @override
  String get premiere => 'Ensiesitys';

  @override
  String get guideRepeatBadge => 'Jatkuva';

  @override
  String get guideTimeline => 'Oppaan Aikajana';

  @override
  String failedToLoadGuide(String error) {
    return 'Oppaan lataaminen epäonnistui: $error';
  }

  @override
  String get noChannelsFound => 'Kanavia ei löytynyt';

  @override
  String get noProgramData => 'Ohjelmatietoja ei ole';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Siirry Live-tilaan';

  @override
  String guideNextProgram(String time, String title) {
    return 'Seuraava: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min jäljellä';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t jäljellä';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min jäljellä';
  }

  @override
  String get movie => 'Elokuva';

  @override
  String get removedFromFavoriteChannels => 'Poistettu suosikkikanavilta';

  @override
  String get addedToFavoriteChannels => 'Lisätty suosikkikanaville';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Suosikkikanavan päivittäminen epäonnistui';

  @override
  String get unfavoriteChannel => 'Suosikki kanava';

  @override
  String get favoriteChannel => 'Suosikki kanava';

  @override
  String get record => 'Tallenna';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Seuraava sarjatallennus: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Tallennus on ajastettu, mutta ohjelmaoppaassa ei ole tulevia jaksoja';

  @override
  String get seriesRecordingSkipsShowing =>
      'Sarjatallennus ohittaa tämän esityksen';

  @override
  String get seriesRecordingEpisodesQuestion => 'Mitkä jaksot tulee tallentaa?';

  @override
  String get seriesRecordingAllEpisodes => 'Kaikki jaksot';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Jokainen esitys, myös uusinnat';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Jaksot, joita ei ole vielä tallennettu';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Ohittaa kirjastossasi jo olevat jaksot ja tallentaa jokaisen jakson kerran';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Vain uudet jaksot';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Vain ensiesitykset, ei uusintoja';

  @override
  String get seriesRecordingSettings => 'Sarjan asetukset';

  @override
  String get seriesRecordingUpdated => 'Sarjan tallennustiedot päivitetty';

  @override
  String get failedToUpdateSeriesRecording =>
      'Sarjan tallennusta ei voitu päivittää';

  @override
  String get recordCurrentEpisode => 'Tallenna tämä jakso';

  @override
  String get recordCurrentProgram => 'Tallenna tämä ohjelma';

  @override
  String get cancelCurrentRecording => 'Peruuta tämä tallennus';

  @override
  String get cancelRecordingAction => 'Keskeytä tallennus';

  @override
  String get programSetToRecord => 'Ohjelma asetettu tallentamaan';

  @override
  String get recordingCancelled => 'Tallennus peruutettu';

  @override
  String get unableToCreateRecording => 'Tallennusta ei voi luoda';

  @override
  String get recordSeries => 'Tallenna Sarja';

  @override
  String get seriesSetToRecord => 'Sarja on valmis tallennettavaksi';

  @override
  String get seriesRecordingCancelled => 'Sarjan tallennus peruutettu';

  @override
  String get unableToCreateSeriesRecording => 'Sarjatallennusta ei voitu luoda';

  @override
  String get watch => 'Katso';

  @override
  String get watchChannelLive => 'Katso kanavaa suorana';

  @override
  String get liveTvWatchFromStart => 'Katso alusta alkaen';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Tämä ohjelma nauhoitetaan, joten voit katsoa sen alusta alkaen.';

  @override
  String get close => 'Sulje';

  @override
  String failedToPlayChannel(String name) {
    return 'Toistaminen epäonnistui $name';
  }

  @override
  String get playbackStreamLost => 'Toisto keskeytyi, eikä sitä voitu jatkaa.';

  @override
  String get playbackVideoUnsupported =>
      'Tämä laite ei voi toistaa tämän videon muotoa. Kokeile ulkoista soitinta.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Yhdistetään uudelleen... ($attempt/$total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Sovitetaan näyttöä $fps fps -taajuuteen…';
  }

  @override
  String get playerLoadingStream => 'Lataa streamia...';

  @override
  String get playerStoppingPrevious => 'Pysäytetään edellistä toistoa...';

  @override
  String get playerRestoringPosition => 'Palautetaan sijaintia...';

  @override
  String get failedToLoadRecordings => 'Tallenteiden lataaminen epäonnistui';

  @override
  String get scheduledInNext24Hours => 'Seuraavan 24 Tunnin Aikana';

  @override
  String get recentRecordings => 'Viimeisimmät Tallenteet';

  @override
  String get tvSeries => 'TV-sarjat';

  @override
  String get failedToLoadSchedule => 'Aikataulun lataaminen epäonnistui';

  @override
  String get noScheduledRecordings => 'Ei ajoitettuja tallennuksia';

  @override
  String get cancelRecording => 'Peruuta Tallennus?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Peruutetaanko ohjelman \"$name\" ajastettu tallennus?';
  }

  @override
  String get no => 'Ei';

  @override
  String get yesCancel => 'Kyllä, Peruuta';

  @override
  String get failedToCancelRecording =>
      'Tallennuksen peruuttaminen epäonnistui';

  @override
  String get failedToLoadSeriesRecordings =>
      'Sarjatallennusten lataaminen epäonnistui';

  @override
  String get noSeriesRecordings => 'Ei sarjatallenteita';

  @override
  String get cancelSeriesRecording => 'Peruuta Sarjan Tallennus';

  @override
  String get cancelSeriesRecordingQuestion => 'Perutaanko sarjan tallennus?';

  @override
  String stopRecordingName(String name) {
    return 'Lopetetaanko $name tallennus?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Sarjan tallennuksen peruuttaminen epäonnistui';

  @override
  String get searchThisLibrary => 'Hae tästä kirjastosta...';

  @override
  String get searchEllipsis => 'Haku...';

  @override
  String noResultsForQuery(String query) {
    return 'Ei tuloksia haulle \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Haku epäonnistui: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Etsitään edelleen $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr tilin tyyppi';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Paikallinen';

  @override
  String get savedMedia => 'Lataukset';

  @override
  String get tvShows => 'TV ohjelmat';

  @override
  String get music => 'Musiikki';

  @override
  String get musicAlbums => 'Musiikki albumit';

  @override
  String get noMediaInFilter => 'Tässä suodattimessa ei ole mediaa';

  @override
  String get noDownloadedMediaYet => 'Ei vielä ladattua mediaa';

  @override
  String get browseLibrary => 'Selaa kirjastoa';

  @override
  String get deleteDownload => 'Poista lataus';

  @override
  String removeItemAndFiles(String name) {
    return 'Poistetaanko \"$name\" ja sen tiedostot?';
  }

  @override
  String tracksCount(int count) {
    return '$count kappaleita';
  }

  @override
  String get album => 'Albumi';

  @override
  String get playAlbum => 'Toista albumi';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albumin lataaminen epäonnistui: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Ei ladattuja raitoja haulle $name.';
  }

  @override
  String get season => 'Kausi';

  @override
  String get errorLoadingEpisodes => 'Virhe ladattaessa jaksoja';

  @override
  String get noDownloadedEpisodes => 'Ei ladattuja jaksoja';

  @override
  String get deleteEpisode => 'Poista jakso';

  @override
  String removeName(String name) {
    return 'Poistetaanko \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'K$season J$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'K$season J$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Jakso $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Jakso $first-$last';
  }

  @override
  String get seriesNotFound => 'Sarjaa ei löydy';

  @override
  String get errorLoadingSeries => 'Virhe ladattaessa sarjaa';

  @override
  String get downloadedEpisodes => 'Ladatut jaksot';

  @override
  String seasonNumber(int number) {
    return 'Kausi $number';
  }

  @override
  String seasonChip(int number) {
    return 'K$number';
  }

  @override
  String get specials => 'Erikoistarjoukset';

  @override
  String get deleteSeason => 'Poista kausi';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Poistetaanko kaikki ladatut jaksot $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaksoa',
      one: '1 jakso',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Tallennuksen hallinta';

  @override
  String get storageBreakdown => 'Tallennustilan Erittely';

  @override
  String get downloadedItems => 'Ladatut kohteet';

  @override
  String get activeDownloads => 'Aktiiviset Lataukset';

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
  String get savedMediaSelectItems => 'Valitse kohteet';

  @override
  String get savedMediaNoDownloads => 'Mitään ei ole vielä tallennettu';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Täältä näkyvät aloittamasi lataukset, ja niitä voi toistaa ilman verkkoyhteyttä.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Tällä hetkellä ei ole käynnissä yhtään latausta';

  @override
  String get savedMediaNoResults => 'Hakutuloksia ei löytynyt';

  @override
  String get savedMediaPlayFromStart => 'Toista alusta alkaen';

  @override
  String get savedMediaGoToDetails => 'Katso lisätietoja';

  @override
  String get savedMediaDeleteDownload => 'Poista lataus';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Poista $season';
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
  String get savedMediaOpenShow => 'Avaa esitys';

  @override
  String get savedMediaPlayNextUnwatched => 'Toista seuraava katsomaton';

  @override
  String get savedMediaRead => 'Lue';

  @override
  String get savedMediaCancelDownload => 'Peruuta lataus';

  @override
  String get sortBySize => 'Koko';

  @override
  String get sortByName => 'Nimi';

  @override
  String get sortByDateAdded => 'Lisäyspäivä';

  @override
  String get storageLimit => 'Tallennusrajoitus';

  @override
  String get noLimit => 'Ei rajaa';

  @override
  String get deleteAllDownloads => 'Poista kaikki lataukset';

  @override
  String get deleteAllDownloadsWarning =>
      'Tämä poistaa kaikki ladatut mediatiedostot, eikä sitä voi kumota.';

  @override
  String get deleteAll => 'Poista kaikki';

  @override
  String get deleteSelected => 'Poista valitut';

  @override
  String deleteSelectedCount(int count) {
    return 'Poistetaanko $count ladatut kohteet?';
  }

  @override
  String get musicAndAudiobooks => 'Musiikki ja äänikirjat';

  @override
  String get images => 'Kuvat';

  @override
  String get database => 'Tietokanta';

  @override
  String ofStorageLimit(String limit) {
    return '$limit rajoituksesta';
  }

  @override
  String get settings => 'Asetukset';

  @override
  String get settingsSearchHint => 'Hakuasetukset';

  @override
  String get authentication => 'Todennus';

  @override
  String get autoLoginServerManagement =>
      'Automaattinen sisäänkirjautuminen, palvelimen hallinta';

  @override
  String get pinCode => 'PIN koodi';

  @override
  String get setUpPinCodeProtection => 'Aseta PIN koodisuojaus';

  @override
  String get parentalControls => 'Lapsilukko';

  @override
  String get contentRatingRestrictions => 'Sisällön ikärajoitukset';

  @override
  String get bitRateResolutionBehavior =>
      'Bittinopeus, resoluutio, käyttäytyminen';

  @override
  String get languageSizeAppearance => 'Kieli, koko, ulkonäkö';

  @override
  String get qualityStorage => 'Laatu, tallennus';

  @override
  String get mediaRequestIntegration => 'Mediapyyntöjen integrointi';

  @override
  String get switchServer => 'Vaihda palvelinta';

  @override
  String get signOut => 'Kirjaudu ulos';

  @override
  String get versionLicenses => 'Versio, lisenssit';

  @override
  String get account => 'Tili';

  @override
  String get signInAndSecurity => 'Sisäänkirjautuminen ja suojaus';

  @override
  String get administration => 'Hallinta';

  @override
  String get serverSettingsUsersLibraries =>
      'Palvelinasetukset, käyttäjät, kirjastot';

  @override
  String get customization => 'Kustomointi';

  @override
  String get themeAndLayout => 'Teema ja asettelu';

  @override
  String get videoAndSubtitles => 'Video ja tekstitykset';

  @override
  String get pluginAndRequests => 'Plugin ja pyynnöt';

  @override
  String get customizeAccountPlaybackInterface =>
      'Mukauta tiliä, toistoa ja käyttöliittymän toimintaa';

  @override
  String optionsCount(int count) {
    return '$count vaihtoehdot';
  }

  @override
  String get themeAndAppearance => 'Teema ja ulkoasu';

  @override
  String get focusBorderColor => 'Kohdistuksen reunan väri';

  @override
  String get focusColorThemeDefault => 'Oletusteema';

  @override
  String get watchedIndicators => 'Katsotut indikaattorit';

  @override
  String get showPosterLabels => 'Julisteiden tunnisteet';

  @override
  String get showPosterLabelsSubtitle =>
      'Näytä julisteissa olevat merkinnät, kuten 4K tai HDR.';

  @override
  String get always => 'Aina';

  @override
  String get mixedRowsOnly => 'Vain sekarivit';

  @override
  String get hideUnwatched => 'Piilota katsomattomat';

  @override
  String get episodesOnly => 'Vain jaksot';

  @override
  String get never => 'Ei koskaan';

  @override
  String get focusExpansionAnimation => 'Focus Expansion Animaatio';

  @override
  String get desktopUiScale => 'Työpöytäkäyttöliittymän asteikko';

  @override
  String get scaleFocusedCards =>
      'Skaalaa kohdennettuja tai leijuvia kortteja ja laattoja';

  @override
  String get seriesThumbnails => 'Sarjan pikkukuvat';

  @override
  String get seriesThumbnailsDescription =>
      'Televisiosarjojen kohdalla käytä sarjan pääkuvaa jakson pikkukuvan sijaan.';

  @override
  String get homeRowInfoOverlay => 'Etusivu rivin info tietopaneeli';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Näytä otsikko ja metatiedot selatessa rivejä';

  @override
  String get clockDisplay => 'Kellon näyttö';

  @override
  String get inMenus => 'Valikoissa';

  @override
  String get inVideo => 'Videossa';

  @override
  String get seasonalEffects => 'Kausi Efektit';

  @override
  String get seasonalEffectsDescription =>
      'Visuaaliset tehosteet ja kausi koristeluelementit';

  @override
  String get loadingAnimation => 'Latausanimaatio';

  @override
  String get loadingAnimationDescription =>
      'Mukauta Moonfin sovelluksessa käytettyjä latausanimaatioita';

  @override
  String get loadingAnimationConfiguration => 'Ladataan Animaation Asetuksia';

  @override
  String get loadingAnimationImage => 'Kuva';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin Logo';

  @override
  String get loadingAnimationImageSpinner => 'Pyörivä';

  @override
  String get loadingAnimationImageRunner => 'Juokseva';

  @override
  String get loadingAnimationImageMoonPhases => 'Kuun Vaiheet';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Sykli';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Sykli';

  @override
  String get loadingAnimationSize => 'Animaation Koko';

  @override
  String get loadingAnimationSizeThumbnail => 'Pikkukuva';

  @override
  String get loadingAnimationSizeSmall => 'Pieni';

  @override
  String get loadingAnimationSizeMedium => 'Keskikokoinen';

  @override
  String get loadingAnimationSizeLarge => 'Suuri';

  @override
  String get loadingAnimationPosition => 'Animaation Sijainti';

  @override
  String get loadingAnimationPositionTopLeft => 'Ylä-Vasen';

  @override
  String get loadingAnimationPositionTopCenter => 'Yläosa keskellä';

  @override
  String get loadingAnimationPositionTopRight => 'Oikeassa Yläkulmassa';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Keskellä-Vasemmalla';

  @override
  String get loadingAnimationPositionMiddle => 'Keskellä';

  @override
  String get loadingAnimationPositionMiddleRight => 'Keskellä-Oikealla';

  @override
  String get loadingAnimationPositionBottomLeft => 'Vasemmassa Alakulmassa';

  @override
  String get loadingAnimationPositionBottomCenter => 'Alhaalla-Keskellä';

  @override
  String get loadingAnimationPositionBottomRight => 'Alhaalla-Oikealla';

  @override
  String get loadingAnimationPositionBouncing => 'Pomppivat';

  @override
  String get loadingAnimationSpeed => 'Animaation Nopeus';

  @override
  String get loadingAnimationSpeedSlow => 'Hidas';

  @override
  String get loadingAnimationSpeedModerate => 'Kohtalainen';

  @override
  String get loadingAnimationSpeedFast => 'Nopea';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Näytä teksti';

  @override
  String get loadingAnimationPreview => 'Esikatselu';

  @override
  String get snow => 'Lumi';

  @override
  String get fireworks => 'Ilotulitus';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Putoavia lehtiä';

  @override
  String get seasonalChristmas => 'Joulu';

  @override
  String get seasonalPetals => 'Kevään Versot';

  @override
  String get seasonalFireflies => 'Tulikärpäset';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Tiheys';

  @override
  String get seasonalDensityLight => 'Kevyt';

  @override
  String get seasonalDensityNormal => 'Normaali';

  @override
  String get seasonalDensityHeavy => 'Painava';

  @override
  String get seasonalFollower => 'Painopiste Seurantaan';

  @override
  String get seasonalFollowerDescription =>
      'Juhla-aiheinen esine, kuten Halloweenin planchette, noudattaa sitä, mitä valitset Koti-sivulla';

  @override
  String get seasonalFollowerPointerDescription =>
      'Juhlapäivän symboli, kuten Halloweenin planchette, korvaa hiiren osoittimen Home-sivulla';

  @override
  String get seasonalRow => 'Lomateema rivi';

  @override
  String get seasonalRowDescription =>
      'Näytä kirjastostasi lomateemaisia elokuvia, mukaan lukien Seerrin suositukset, jos niitä on saatavilla.';

  @override
  String get seasonalRowSubtitle => 'Kausiluonteinen';

  @override
  String get seasonalRowCountry => 'Maa';

  @override
  String get seasonalRowCountryAuto => 'Automaattinen';

  @override
  String get countryUnitedStates => 'Yhdysvallat';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Muu';

  @override
  String get seasonalRowHolidays => 'Lomat';

  @override
  String get seasonalRowHolidaysHint =>
      'Poista lomapäivän valinta, jotta sen rivi piilotetaan.';

  @override
  String get seasonalRowAllYear => 'Näytä koko vuosi';

  @override
  String get seasonalRowAllYearDescription =>
      'Näytä lomarivi myös lomapäivien ulkopuolella, jokaiselle päivälle eri merkitty lomapäivä.';

  @override
  String get holidayNewYear => 'Uusivuosi';

  @override
  String get holidayValentines => 'Ystävänpäivä';

  @override
  String get holidayEaster => 'Pääsiäinen';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Kiitospäivä';

  @override
  String get holidayChristmas => 'Jouluelokuvat';

  @override
  String get holidayLunarNewYear => 'Lunar Uusi Vuosi';

  @override
  String get holidayDiwali => 'Valofestivaali';

  @override
  String get themeMusic => 'Teema Musiikki';

  @override
  String get playThemeMusicOnDetailPages =>
      'Toista teemamusiikkia tietosivuilla';

  @override
  String get themeMusicVolume => 'Teema Musiikki Volume';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Tunnusmusiikki selatessa';

  @override
  String get playWhenBrowsingHomeScreen => 'Toista aloitusnäyttöä selatessasi';

  @override
  String get loopThemeMusic => 'Toista tunnusmusiikkia jatkuvasti';

  @override
  String get loopThemeMusicSubtitle =>
      'Toista kappaletta jatkuvasti kertatoiston sijaan';

  @override
  String get detailsBackgroundBlur => 'Taustan sumennus';

  @override
  String get detailsBackgroundOpacity => 'Taustan läpinäkyvyys';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Selailun taustan sumennus';

  @override
  String get maxStreamingBitrate => 'Suurin suoratoiston bittinopeus';

  @override
  String get maxResolution => 'Max resoluutio';

  @override
  String get playerZoomMode => 'Soittimen zoomaustila';

  @override
  String get settingsScrollWheelAction => 'Hiiren vierityspyörä';

  @override
  String get settingsScrollWheelActionDescription =>
      'Valitse, mitä hiiren rullan pyörittäminen videon päällä tekee toiston aikana.';

  @override
  String get scrollWheelActionOff => 'Pois';

  @override
  String get scrollWheelActionSeek => 'Kelaus (eteen / taakse)';

  @override
  String get scrollWheelActionVolume => 'Äänenvoimakkuus';

  @override
  String get playerTooltipVolume => 'Äänenvoimakkuus';

  @override
  String get fit => 'Sopiva';

  @override
  String get autoCrop => 'Zoomaa täyttämällä';

  @override
  String get cropBlackBars => 'Leikkaa mustat palkit pois';

  @override
  String get settingsCropBlackBarsDescription =>
      'Tunnista koodatut letterbox-palkit, rajaa ne pois ja täytä sitten näyttö.';

  @override
  String get cropBlackBarsRecropInterval => 'Uudelleen leikkaus väli';

  @override
  String get cropBlackBarsOnce => 'Kun olet aloittanut';

  @override
  String get cropBlackBarsEverySecond => 'Joka sekunti';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Seuraa kuvasuhteen muutoksia toiston aikana.';

  @override
  String get playerRecroppingBlackBars => 'Mustien palkkien uudelleenrajaus';

  @override
  String get playerBlackBarsCropped => 'Mustat palkit on rajattu pois';

  @override
  String get playerNoBlackBarsFound => 'Mustia palkkeja ei löytynyt';

  @override
  String get playerBlackBarsNotDetected =>
      'Mustia palkkeja ei havaittu. Yritä uudelleen kirkkaammassa kohtauksessa';

  @override
  String get stretch => 'Venytä';

  @override
  String get refreshRateSwitching => 'Virkistystaajuuden vaihto';

  @override
  String get disabled => 'Ei käytössä';

  @override
  String get manual => 'Käyttöopas';

  @override
  String get autoDetect => 'Automaattinen tunnistus';

  @override
  String get scaleOnTv => 'Skaalaa televisiossa';

  @override
  String get scaleOnDevice => 'Skaalaa laitteessa';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Näytä esikatselupikkukuvat etsiessäsi';

  @override
  String get trickplayDisplayStyleSingle => 'Yksi pikkukuva';

  @override
  String get trickplayDisplayStyleStrip => 'Filmikaistale';

  @override
  String get trickplayModeFull => 'Koko näyttö';

  @override
  String get trickplaySettingsPreviewHint =>
      'Vedä liukusäädintä nähdäksesi esikatselun';

  @override
  String get trickplayPreviewScale => 'Esikatselukoko';

  @override
  String get trickplayVerticalOffset => 'Etäisyys hakupalkista';

  @override
  String get trickplayFollowScrubPosition => 'Seuraa Scrub Kohtaa';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Esikatsele hakupalkilla, kun liu’utat, sen sijaan että ne pysyisivät keskellä';

  @override
  String get trickplayPauseWhileScrubbing => 'Tauko Skrubbauksen Ajaksi';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Toisto keskeytetään haettaessa ja sitä jatketaan, kun painat toistoa. Poista tämä käytöstä jatkaaksesi toistoa ja siirtyäksesi suoraan uuteen kohtaan';

  @override
  String get showDescriptionOnPause => 'Näytä kuvaus tauon aikana';

  @override
  String get dimVideoShowOverview =>
      'Himmennä video ja näytä yleiskatsausteksti tauon aikana';

  @override
  String get showChapterMarkers => 'Lukumerkit';

  @override
  String get showChapterMarkersDescription =>
      'Merkitse hakupalkkiin kunkin luvun alkupiste';

  @override
  String get osdLockButton => 'OSD lukituspainike';

  @override
  String get osdLockButtonDescription =>
      'Näytä lukituspainike, joka estää kosketussyötön, kunnes sitä painetaan pitkään';

  @override
  String get playerSwipeGestures =>
      'Äänenvoimakkuuden ja kirkkauden pyyhkäisyt';

  @override
  String get playerSwipeGesturesDescription =>
      'Liu’uta soittimen ylä- tai alaosaa säätääksesi kirkkautta vasemmalla ja äänenvoimakkuutta oikealla';

  @override
  String get playerSwipeSeek => 'Pyyhkäise etsiäksesi';

  @override
  String get playerSwipeSeekDescription =>
      'Kun ohjauspainikkeet ovat piilossa, pyyhkäise soittimessa vasemmalle tai oikealle siirtyäksesi edelliseen tai seuraavaan kappaleeseen';

  @override
  String get invertGestureIndicators => 'Käännä eleiden ilmaisimet';

  @override
  String get invertGestureIndicatorsDescription =>
      'Sijoita kirkkauden ja äänenvoimakkuuden visuaaliset ilmaisimet näytön samalle tai vastakkaiselle puolelle pyyhkäisyn suhteen';

  @override
  String get gestureIndicatorSame => 'Sama';

  @override
  String get gestureIndicatorInverted => 'Käänteinen';

  @override
  String get osdButtons => 'Soittimen painikkeet';

  @override
  String get osdButtonsDescription =>
      'Valitse, mitkä painikkeet soittimessa näytetään';

  @override
  String get osdButtonsSectionDescription =>
      'Toiston säätimet näytetään aina. Kaikki sen alapuolella on sinusta kiinni, ja jokainen laitelaji pitää yllä omaa luetteloaan.';

  @override
  String get detailButtons => 'Toimintopainikkeet';

  @override
  String get detailButtonsDescription =>
      'Valitse, mitkä painikkeet näkyvät tietonäytössä';

  @override
  String get detailButtonsSectionDescription =>
      'Toisto on aina ensin ja lukitut painikkeet näytetään aina. Kaikki muu on sinusta kiinni, ja jokainen laitelaji pitää yllä omaa luetteloaan.';

  @override
  String get actionButtonsOnScreen => 'Näytön Toimintopainikkeet';

  @override
  String get actionButtonsOnScreenDescription =>
      'Määritä, kuinka monta toimintopainiketta näkyy ennen kuin ne piilotetaan Lisää toimintoja -valikkoon.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage näyttää enintään 5 painiketta, Quick Look 6 ja Frost 5 tai 6 näytöstä riippuen. Loput ovat Lisää alta.';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (Oletusasetus)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Play only)';

  @override
  String get actionButtonsOnScreenAll => 'Kaikki (Vaakasuora Vieritys)';

  @override
  String get detailMetadata => 'Metatietorivi';

  @override
  String get detailMetadataDescription =>
      'Valitse ja järjestä uudelleen, mitä metatietoja tietonäkymässä näytetään';

  @override
  String get detailMetadataSectionDescription =>
      'Ota metatietoalkioita käyttöön tai pois päältä ja järjestä niiden näkymäjärjestys tieto näytöllä. Jokainen laitelaji pitää yllä omaa listaansa.';

  @override
  String get detailMetadataYear => 'Julkaisuvuosi';

  @override
  String get detailMetadataParentalRating => 'Ikäraja Luokitus';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Kesto ja Esityskaudet';

  @override
  String get detailMetadataStatus => 'Sarjan Tila';

  @override
  String get detailMetadataStatusSubtitle =>
      'Ilmaisee, onko sarja vielä tuotannossa, päättynyt vai palaako se ruutuun';

  @override
  String get detailMetadataGenres => 'Genret';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr Saatavuus';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Näyttää Seerr pyyntöjen ja median saatavuustilan';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Tulevat Jaksot';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Käyttää Sonarr- ja TMDB-palveluita tulevien julkaisupäivien näyttämiseen';

  @override
  String get detailSections => 'Osat';

  @override
  String get detailSectionsDescription =>
      'Valitse, mitkä osat Tiedot-näytöstä haluat näyttää';

  @override
  String get detailSectionsScreenDescription =>
      'Vain nykyisen Yksityiskohdat näytystyylin näyttämät osiot on lueteltu. Yhden piilottaminen piilottaa sen jokaisessa tyylissä, jossa se on.';

  @override
  String get detailSectionGroupHeader => 'Header';

  @override
  String get detailSectionGroupSections => 'Osat';

  @override
  String get detailSectionGroupPerson => 'Henkilösivut';

  @override
  String get detailSectionGroupCollection => 'Kokoelmasivut';

  @override
  String get detailSectionGroupOther => 'Muut';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Näyttää otsikon tekstinä, kun laite on pois päältä';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Juliste';

  @override
  String get detailSectionVersionBadge => 'Versiotunnus';

  @override
  String get detailSectionUpNext => 'Seuraavaksi';

  @override
  String get detailSectionLyrics => 'Sanoitukset';

  @override
  String get detailSectionCast => 'Näyttelijät';

  @override
  String get detailSectionCastSubtitle => 'Myös kokoelmasivuilla';

  @override
  String get detailSectionCrew => 'Ohjaajat & Käsikirjoittajat';

  @override
  String get detailSectionStudios => 'Studiot';

  @override
  String get detailSectionChapters => 'Luvut';

  @override
  String get detailSectionExtras => 'Extrat';

  @override
  String get detailSectionCollections => 'Kokoelmat';

  @override
  String get detailSectionMoreLikeThis => 'Lisää samanlaisia';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Myös vastaavia albumeita ja artisteja';

  @override
  String get detailSectionMoreEpisodes => 'Lisää jaksoja';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Jaksosivuilla';

  @override
  String get detailSectionMediaInfo => 'Media info';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Tiedostojen, suoratoistojen ja Direct Play -toiminnon tarkistus';

  @override
  String get detailSectionSeerrGenresTags => 'Genret & Tunnisteet';

  @override
  String get detailSectionSeerrStats => 'Tilastot';

  @override
  String get detailSectionSeerrStreaming => 'Streemaus palvelut';

  @override
  String get seerrStreamingOn => 'Striimataan';

  @override
  String get detailSectionSeerrRecommendations => 'Suositukset';

  @override
  String get detailSectionSeerrSimilar => 'Samankaltaisia nimikkeitä';

  @override
  String get detailSectionSeerrCollection => 'Kokoelman banneri';

  @override
  String get detailSectionSeerrPersonAppearances => 'Esiintymiset';

  @override
  String get detailSectionSeerrPersonCrew => 'Tuotantoryhmä';

  @override
  String get detailSectionPersonPagesSubtitle => 'Henkilösivuilla';

  @override
  String get detailSectionBiography => 'Elämäkerta';

  @override
  String get detailSectionBirthplace => 'Syntymäpaikka';

  @override
  String get detailSectionPersonLinks => 'Linkit';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB ja sosiaalinen media';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Näkyy sivuilla Minimalistisina osoittimina Kohokohtiin';

  @override
  String get detailSectionGuestAppearances => 'Vierailut';

  @override
  String get detailSectionMusicVideos => 'Musiikkivideot';

  @override
  String get detailSectionPlaylistOrder => 'Soittolistan järjestys';

  @override
  String get detailSectionBookGenres => 'Kirjagenret';

  @override
  String get detailSectionPhotoExif => 'Kuvan tiedot';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Seuraava: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Tänään';

  @override
  String get upcomingEpisodeTomorrow => 'Huomenna';

  @override
  String get radarrCalendarRow => 'Tulevat elokuvat (Radarr)';

  @override
  String get sonarrCalendarRow => 'Tulevat TV-ohjelmat (Sonarr)';

  @override
  String get mergedCalendarRow => 'Tulevat julkaisut';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr ja Sonarr kalenterit';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr kalenteri';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr kalenteri';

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
  String get calendarReleaseCinema => 'Elokuvateatteri';

  @override
  String get calendarReleaseDigital => 'Digitaalinen';

  @override
  String get calendarReleasePhysical => 'Fyysinen';

  @override
  String get upcomingCalendars => 'Tulevat tapahtumakalenteri';

  @override
  String get upcomingCalendarsDescription =>
      'Valitse, mitä Radarr- ja Sonarr-rivit näyttävät.';

  @override
  String get radarrCalendarShowCinema => 'Näytä tulevat elokuvajulkaisut';

  @override
  String get radarrCalendarShowDigital =>
      'Näytä tulevat digitaaliset julkaisut';

  @override
  String get radarrCalendarShowPhysical => 'Näytä tulevat fyysiset julkaisut';

  @override
  String get calendarShowReleaseDate => 'Näytä julkaisupäivä aloitusnäytössä';

  @override
  String get radarrCalendarHideDownloaded =>
      'Piilota palvelimella jo olevat elokuvat';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Näytä jakson tiedot';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Piilota palvelimella jo olevat jaksot';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Yhdistä Sonarr- ja Radarr-kalenterit';

  @override
  String get moveUp => 'Siirry ylöspäin';

  @override
  String get moveDown => 'Siirry alaspäin';

  @override
  String get buttonOrderHint =>
      'Käytä nuolia järjestyksen vaihtamiseen. Kaukosäätimellä vasen ja oikea siirtävät korostettua painiketta. Yhden poistaminen käytöstä siirtää sen muiden alapuolelle.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Näkyy vain, kun olet watch partyissä';

  @override
  String get orientationLock => 'Suuntalukitus';

  @override
  String get fullscreen => 'Koko näyttö';

  @override
  String get audioBehavior => 'Äänen käyttäytyminen';

  @override
  String get downmixToStereo => 'Alasmiksaus stereoihin';

  @override
  String get defaultAudioLanguage => 'Äänen oletuskieli';

  @override
  String get fallbackAudioLanguage => 'Varaäänen kieli';

  @override
  String get preferDefaultAudioTrack => 'Suosi oletusääniraitaa';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Valitse se raita, jonka tiedosto merkitsee oletukseksi ennen kielten täsmäyttämistä.';

  @override
  String get preferAudioDescription => 'Suosi kuvailutulkkausraitoja';

  @override
  String get preferAudioDescriptionDescription =>
      'Suosi kuvailutulkkausraitoja tavallisten raitojen sijaan.';

  @override
  String get autoServerDefault => 'Automaattinen (palvelinoletus)';

  @override
  String get english => 'englanti';

  @override
  String get spanish => 'espanja';

  @override
  String get french => 'ranskalainen';

  @override
  String get german => 'saksaksi';

  @override
  String get italian => 'italialainen';

  @override
  String get portuguese => 'portugali';

  @override
  String get japanese => 'japanilainen';

  @override
  String get korean => 'korealainen';

  @override
  String get chinese => 'kiinalainen';

  @override
  String get russian => 'venäjäksi';

  @override
  String get arabic => 'arabia';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'hollantilainen';

  @override
  String get swedish => 'ruotsinkielinen';

  @override
  String get norwegian => 'norjalainen';

  @override
  String get danish => 'tanskalainen';

  @override
  String get finnish => 'suomalainen';

  @override
  String get polish => 'Kiillottaa';

  @override
  String get ac3Passthrough => 'AC3 läpivienti';

  @override
  String get dtsPassthrough => 'DTS läpivienti';

  @override
  String get trueHdSupport => 'TrueHD tuki';

  @override
  String get enableDtsPassthrough =>
      'Bittivirta DTS ääni vain AVR:lle; vaatii vastaanottimen tuen ja DTS lähderaidan';

  @override
  String get settingsAudioFallbackCodec => 'Audion varakoodekki';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Valitse kohdemuoto, johon monikanavaääni transkoodataan, kun lähdevirtaa ei voi toistaa suoraan tai viedä läpi.';

  @override
  String get transcodeAudioCodecs => 'Audiokoodekkien transkoodaus';

  @override
  String get transcodeAudioCodecsDescription =>
      'Palvelin muuntaa näissä muodoissa olevan äänen sen sijaan, että lähettäisi sen sellaisenaan.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automaattinen tunnistus\n(suositus)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(oletus)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(vain stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(tehokas)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(häviötön)';

  @override
  String get settingsMaxAudioChannels => 'Äänikanavien enimmäismäärä';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Määritä äänilaitteistosi kanavien enimmäismäärä. Tämän rajan ylittävät monikanavavirrat alasmiksataan tai transkoodataan.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automaattinen tunnistus\n(laitteiston oletus)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 tilaääni';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 nelikanavaääni';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 tilaääni';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 tilaääni';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 tilaääni';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 tilaääni';

  @override
  String get settingsAudioPassthroughAdvanced => 'Läpivienti (edistynyt)';

  @override
  String get settingsAudioCodecPassthrough => 'Koodekin läpivienti';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Ota käyttöön vain muodot, joita AVR tai HDMI allas tukee.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 läpivienti';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core läpivienti';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS HD MA läpivienti';

  @override
  String get settingsAudioPassthroughMode => 'Läpivienti';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Miten pakattu surround-ääni välittyy televisioon tai vahvistimeen.';

  @override
  String get settingsAudioDelayDecoded => 'Äänen viive (dekoodattu)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Tätä sovelletaan jokaiseen videoon, kun tämä laite purkaa äänen. Negatiivinen arvo toistaa äänen aikaisemmin.';

  @override
  String get settingsAudioDelayPassthrough => 'Äänen viive (Passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Käytetään jokaiseen videoon, kun ääni siirretään televisioon tai vahvistimeen. Negatiivinen toistaa äänen aikaisemmin.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Pois käytöstä (dekoodaa aina tällä laitteella)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automaattinen (tunnistettujen laitteiden tuki)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Käyttöopas (valitse alla olevista tiedostomuodoista)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Apple laitteesi päättää itse, mikä ääni saapuu vastaanottimellesi koskemattomana. DTS ja TrueHD puretaan aina laitteessa ensin.';

  @override
  String get settingsAudioPassthroughOutput => 'Passthrough Output';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Pakkaa bittivirrat HDMI linkkiin. Kokeile sovelluspakkaajaa, jos siirtoääni on mykkä tai pätkii tällä laitteella.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automaattinen järjestelmäpakkaaja (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Sovelluspakkaaja (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Sovelluspakkaaja vain TrueHD:lle';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Sovellus (vain TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Toimii useimpien televisioiden ja digisovittimien kanssa. Aloita tästä.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Kokeile tätä, jos passthrough-toiminto ei toimi lainkaan tai toimii epävakaasti Automaattinen asetuksella.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Kokeile tätä, jos TrueHD toistuu ilman Atmosia Automatic -asetuksella, mutta muut formaatit eivät käynnisty sovelluksen pakkaajan avulla.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Silent Passthrough toiminnon dekoodaus';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Jos ulostulolaite ei pysty toistamaan passthrough-raitaa ja ääni pysyy mykkänä, dekoodaa se sen sijaan tällä laitteella.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Sekoita kaikki dekoodattu ääni kahdeksi kanavaksi.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, mukaan lukien Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, mukaan lukien DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, mukaan lukien Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD läpivienti';

  @override
  String get settingsDetectedAudioCapabilities => 'Havaitut ääniominaisuudet';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ajonaikaisten ominaisuuksien tilannekuvaa ei ole vielä saatavilla.';

  @override
  String get settingsAudioRouteLabel => 'Reitti';

  @override
  String get settingsAudioDecodeLabel => 'Dekoodaa';

  @override
  String get settingsAudioPassthroughLabel => 'Läpivienti';

  @override
  String get settingsAudioHdRoute => 'HD äänen reitti';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Kaiutin';

  @override
  String get settingsAudioRouteHeadphones => 'Kuulokkeet';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Yötila';

  @override
  String get compressDynamicRange => 'Pakkaa dynaaminen alue';

  @override
  String get advancedMpv => 'Kehittynyt mpv';

  @override
  String get enableCustomMpvConf => 'Ota mukautettu mpv.conf käyttöön';

  @override
  String get applyMpvConfBeforePlayback =>
      'Käytä käyttäjän määrittämää mpv.conf tiedostoa ennen toiston alkamista';

  @override
  String get unsafeAdvancedMpvOptions => 'Vaaralliset mpv lisäasetukset';

  @override
  String get unsafeMpvOptionsDescription =>
      'Salli laajempi joukko mpv vaihtoehtoja. Saattaa häiritä toistokäyttäytymistä.';

  @override
  String get hardwareDecoding => 'Laitteisto Dekoodaus';

  @override
  String get hardwareDecodingSubtitle =>
      'Saattaa parantaa suorituskykyä, mutta voi aiheuttaa toistoongelmia joissakin laitteissa.';

  @override
  String get nextUpAndQueuing => 'Seuraavana ja jonossa';

  @override
  String get nextUpDisplay => 'Seuraava näyttö';

  @override
  String get extended => 'Laajennettu';

  @override
  String get minimal => 'Minimaalinen';

  @override
  String get nextUpTimeout => 'Seuraava aikakatkaisu';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Median jonotus';

  @override
  String get autoQueueNextEpisodes =>
      'Aseta seuraavat jaksot automaattisesti jonoon';

  @override
  String get stillWatchingPrompt => 'Katsotaan edelleen kehotetta';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes jaksojen jälkeen / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Jatka & Ohita';

  @override
  String get resumeRewind => 'Jatka taaksepäinkelausta';

  @override
  String get unpauseRewind => 'Keskeytä kelaus taaksepäin';

  @override
  String get fiveSeconds => '5 sekuntia';

  @override
  String get tenSeconds => '10 sekuntia';

  @override
  String get fifteenSeconds => '15 sekuntia';

  @override
  String get thirtySeconds => '30 sekuntia';

  @override
  String get skipBackLength => 'Ohita takaosan pituus';

  @override
  String get skipForwardLength => 'Ohita pituus eteenpäin';

  @override
  String get customMpvConfPath => 'Mukautettu mpv.conf polku';

  @override
  String get notSetMpvConf =>
      'Ei asetettu. Moonfin yrittää oletusarvoista mpv.conf tiedostoa app/data kansioissa.';

  @override
  String get selectMpvConf => 'Valitse mpv.conf';

  @override
  String get pathToMpvConf => '/polku/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Tyyliasetukset (koko, väri, siirtymä) koskevat tekstipohjaisia tekstityksiä (SRT, VTT, TTML). ASS/SSA tekstitykset käyttävät omia upotettuja tyylejään, ellei \"ASS/SSA Suoratoisto\" ole kytketty pois päältä. Bittikarttatekstityksiä (PGS, DVB, VobSub) ei voi muotoilla uudelleen.';

  @override
  String get defaultSubtitleLanguage => 'Tekstityksen oletuskieli';

  @override
  String get subtitleDownloadLanguages => 'Tekstitysten latauskielet';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Kielet, joista etsitään tekstityksiä ladattaessa, enintään 5. Hakee automaattisesti yhtä kieltä, joka on valittu oletustekstityskielestä tai videosta.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Toissijainen tekstityskieli';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Näytä toinen tekstityskraita samanaikaisesti. Tekstityskorvake kysyy sen jälkeen ensisijaista tai toissijaista raitaa ensin';

  @override
  String get defaultToNoSubtitles => 'Oletuksena Ei tekstityksiä';

  @override
  String get turnOffSubtitlesByDefault =>
      'Poista tekstitykset oletusarvoisesti käytöstä';

  @override
  String get subtitleSize => 'Tekstityksen koko';

  @override
  String get primarySubtitleSlot => 'Ensisijainen raita';

  @override
  String get secondarySubtitleSlot => 'Toissijainen raita';

  @override
  String get secondarySubtitleTrack => 'Toissijainen tekstitys';

  @override
  String get secondaryDelayAdjustment => 'Toissijaisen viiveen säätö';

  @override
  String decreaseValue(String setting) {
    return 'Pienennä $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Suurenna $setting';
  }

  @override
  String get textFillColor => 'Tekstin täyttöväri';

  @override
  String get backgroundColor => 'Taustaväri';

  @override
  String get textStrokeColor => 'Tekstin viivan väri';

  @override
  String get subtitleCustomization => 'Tekstityksen mukauttaminen';

  @override
  String get subtitleCustomizationDescription =>
      'Mukauta tekstityksen ulkoasua';

  @override
  String get subtitleMode => 'Tekstitystila';

  @override
  String get subtitleModeFlagged => 'Merkityt';

  @override
  String get subtitleModeAlways => 'Aina';

  @override
  String get subtitleModeForeign => 'Vieraskieliset';

  @override
  String get subtitleModeForced => 'Pakotetut';

  @override
  String get subtitleModeFlaggedDescription =>
      'Toistaa raidat, jotka on merkitty mediatiedoston metatiedoissa \"oletukseksi\" tai \"pakotetuiksi\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Lataa ja näyttää tekstitykset automaattisesti aina, kun video alkaa.';

  @override
  String get subtitleModeForeignDescription =>
      'Ottaa tekstitykset käyttöön automaattisesti, jos oletusääniraita on vieraskielinen.';

  @override
  String get subtitleModeForcedDescription =>
      'Lataa vain ne tekstitykset, jotka on nimenomaisesti merkitty pakotetuiksi.';

  @override
  String get subtitleModeNoneDescription =>
      'Poistaa tekstitysten automaattisen lataamisen kokonaan käytöstä.';

  @override
  String get fallbackSubtitleLanguage => 'Varatekstityksen kieli';

  @override
  String get subtitleStream => 'Tekstitysvirta';

  @override
  String get subtitlePreviewText =>
      'Nopea ruskea kettu hyppää laiskan koiran yli';

  @override
  String get verticalOffset => 'Pystysuuntainen siirtymä';

  @override
  String get pgsDirectPlay => 'Suora PGS toisto';

  @override
  String get directPlayPgsSubtitles => 'Suoratoisto PGS tekstitykset';

  @override
  String get assSsaDirectPlay => 'Suora ASS/SSA toisto';

  @override
  String get directPlayAssSsaSubtitles => 'Suoratoisto ASS/SSA tekstityksellä';

  @override
  String get white => 'Valkoinen';

  @override
  String get black => 'Musta';

  @override
  String get yellow => 'Keltainen';

  @override
  String get green => 'Vihreä';

  @override
  String get cyan => 'Syaani';

  @override
  String get red => 'Punainen';

  @override
  String get transparent => 'Läpinäkyvä';

  @override
  String get semiTransparentBlack => 'Puoliksi läpinäkyvä musta';

  @override
  String get semiTransparentWhite => 'Semiläpinäkyvä valkoinen';

  @override
  String get lightGray => 'Vaaleanharmaa';

  @override
  String get darkGray => 'Tummanharmaa';

  @override
  String get blue => 'Sininen';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Globaali';

  @override
  String get desktop => 'Työpöytäversio';

  @override
  String get mobile => 'Mobiiliversio';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile profiiliasetukset ladattu.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile profiiliasetusten lataaminen epäonnistui.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Paikalliset asetukset synkronoitu $profile profiiliin.';
  }

  @override
  String get syncing => 'Synkronoidaan...';

  @override
  String resetProfileTitle(String profile) {
    return 'Nollataanko $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Tämä poistaa $profile profiilin palvelimelta ja palauttaa kaikki tämän laitteen synkronoidut asetukset takaisin oletuksiksi.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Tämä poistaa jokaisen tallennetun profiilin palvelimelta ja palauttaa jokaisen synkronoidun asetuksen tällä laitteella takaisin oletukseensa.';

  @override
  String profileReset(String profile) {
    return 'Palauta $profile profiili oletusasetuksiin.';
  }

  @override
  String get resetRatingsTitle => 'Nollata arviot?';

  @override
  String get resetRatingsDescription =>
      'Tämä palauttaa kaikki arvosteluasetukset oletusarvoihinsa, mukaan lukien sen, mitkä lähteet näkyvät ja missä järjestyksessä ne ilmestyvät.';

  @override
  String get ratingsReset => 'Palauta arviot oletusarvoihin.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile profiilin nollaaminen epäonnistui.';
  }

  @override
  String get profileSyncHidden => 'Profiilin synkronointi piilotettu';

  @override
  String get enablePluginSyncDescription =>
      'Ota Palvelinlaajennuksen synkronointi käyttöön Plugin asetuksissa, jotta profiiliohjaimet näkyvät tässä.';

  @override
  String get quality => 'Laatu';

  @override
  String get defaultDownloadQuality => 'Latauksen oletuslaatu';

  @override
  String get network => 'Verkko';

  @override
  String get wifiOnlyDownloads => 'Vain WiFi lataukset';

  @override
  String get tvOfflineDownloads => 'Ota offline lataukset käyttöön';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Näytä lataustoiminnot kohteiden sivuilla';

  @override
  String get reportDownloadsActivity => 'Näytä palvelimella olevat lataukset';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Anna palvelimen ylläpitäjän nähdä transkoodatut lataukset hallintapaneelissa';

  @override
  String get onlyDownloadOnWifi =>
      'Lataa vain WiFi yhteyden ollessa kytkettynä';

  @override
  String get storage => 'Tallennustila';

  @override
  String get storageUsed => 'Käytetty tallennustila';

  @override
  String get manage => 'Hallitse';

  @override
  String get calculating => 'Lasketaan...';

  @override
  String get downloadLocation => 'Latausten Sijainti';

  @override
  String get defaultLabel => 'Oletus';

  @override
  String get sdCard => 'SD-kortti';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android antaa Moonfinin kirjoittaa vain omiin kansioihinsa, eikä tällä laitteella ole irrotettavaa tallennustilaa. Ota käyttöön yllä oleva Tallenna Lataukset kansioon asetus, jotta lataukset tallentuvat paikkaan, johon muut sovellukset pääsevät.';

  @override
  String get saveToDownloadsFolder => 'Tallenna Lataukset Kansioon';

  @override
  String get downloadsVisibleToOtherApps =>
      'Lataukset/Moonfin – näkyy muille sovelluksille';

  @override
  String get dangerZone => 'Vaaravyöhyke';

  @override
  String get clearAllDownloads => 'Tyhjennä kaikki lataukset';

  @override
  String get original => 'Alkuperäinen';

  @override
  String get changeDownloadLocation => 'Muuta latauspaikkaa';

  @override
  String get changeDownloadLocationDescription =>
      'Uudet lataukset tallennetaan valittuun kansioonsa. Olemassa olevat lataukset pysyvät nykyisessä sijainnissaan ja niitä voidaan hallita Tallennustila asetuksista.';

  @override
  String get confirm => 'Vahvista';

  @override
  String get cannotWriteToFolder =>
      'Valittuun kansioon ei voi kirjoittaa. Valitse toinen sijainti tai myönnä tallennusoikeudet.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Tallennetaanko Lataukset kansioon?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Ladattu media tallennetaan laitteesi Downloads/Moonfin kansioon. Nämä tiedostot näkyvät muille sovelluksille, kuten gallerialle tai musiikkisoittimelle.\n\nOlemassa olevat lataukset säilyvät nykyisessä sijainnissaan.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkoodaus: Jäljellä oleva aika ei ole saatavilla';

  @override
  String get enable => 'Ota käyttöön';

  @override
  String get clearAllDownloadsWarning =>
      'Tämä poistaa kaiken ladatun median, eikä sitä voi kumota.';

  @override
  String get clearAll => 'Tyhjennä kaikki';

  @override
  String get navigationStyle => 'Navigointityyli';

  @override
  String get topBar => 'Yläpalkki';

  @override
  String get leftSidebar => 'Vasen sivupalkki';

  @override
  String get showShuffleButton => 'Näytä Yllätä minut painike';

  @override
  String get showGenresButton => 'Näytä Genret Painike';

  @override
  String get showFavoritesButton => 'Näytä Suosikit Painike';

  @override
  String get showLiveTvButton => 'Näytä Live TV Painike';

  @override
  String get showDownloadsButton => 'Näytä Latauspainike';

  @override
  String get showLibrariesInButton => 'Näytä kirjastot painike';

  @override
  String get showLibrariesIndividually => 'Näytä kirjastot erikseen';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Näytä kukin kirjasto omana painikkeenaan navigointipalkissa sen sijaan, että se näkyisi Kirjastot-valikossa';

  @override
  String get navbarAlwaysExpanded => 'Näytä Navigointipalkin tekstit aina';

  @override
  String get showSeerrButton => 'Näytä Seerr Painike';

  @override
  String get navbarOpacity => 'Navbarin Läpinäkyvyys';

  @override
  String get navbarColor => 'Navipalkin Väri';

  @override
  String get mediaBarOverlayColor => 'Peittoväri';

  @override
  String get mediaBarOverlayOpacity => 'Peittokuvan läpinäkyvyys';

  @override
  String get gray => 'Harmaa';

  @override
  String get darkBlue => 'Tummansininen';

  @override
  String get purple => 'Violetti';

  @override
  String get teal => 'Sinivihreä';

  @override
  String get navy => 'Laivasto';

  @override
  String get charcoal => 'Puuhiili';

  @override
  String get brown => 'Ruskea';

  @override
  String get darkRed => 'Tummanpunainen';

  @override
  String get darkGreen => 'Tummanvihreä';

  @override
  String get slate => 'Liuskekivi';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Kirjaston näyttö';

  @override
  String get posterLabel => 'Juliste';

  @override
  String get thumbnailLabel => 'Pikkukuva';

  @override
  String get bannerLabel => 'Banneri';

  @override
  String get overridePerLibrarySettings => 'Ohita kirjastokohtaiset asetukset';

  @override
  String get applyImageTypeToAllLibraries =>
      'Käytä kuvatyyppiä kaikissa kirjastoissa';

  @override
  String get multiServerLibraries => 'Usean palvelimen kirjastot';

  @override
  String get showLibrariesFromAllServers =>
      'Näytä kaikkien yhdistettyjen palvelimien kirjastot';

  @override
  String get mergeLibrariesByType => 'Yhdistä elokuva ja TV -sarjakirjastot';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kun monipalvelinkirjastot ovat päällä, näytä yksi Elokuvat kirjasto ja yksi TV Sarjat kirjasto kaikille palvelimille. Usean palvelimen hallussa oleva nimike luetellaan kerran.';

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
    return 'Ei muutettu $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Äskettäin lisättyjä ja julkaistuja';

  @override
  String get hideWatchedInRecentRows => 'Piilota katsotut';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Piilota katsotut sisällöt ”Äskettäin lisätty” ja ”Äskettäin julkaistu” -kotiriveiltä.';

  @override
  String get mergeRecentRowsByType =>
      'Yhdistä viimeisimmät rivit tyypin mukaan';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Yhdistä saman tyyppiset erilliset kirjastot ”Äskettäin lisätyt” ja ”Äskettäin julkaistut” -aloitussarjoihin.';

  @override
  String get libraryView => 'Kirjastonäkymä';

  @override
  String get libraryStyle => 'Videokirjaston tyyli';

  @override
  String get libraryStyleDescription =>
      'Klassinen on alkuperäinen ylätunniste kuvakepainikkeilla. Moderni sijoittaa haun sekä nimikoidut lajittelu-, ryhmittely- ja suodatinpainikkeet yhdelle riville. Kiinnitetty siirtää säätimet ja kirjaimet sivupaneeliin.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic on alkuperäinen ylätunniste kuvakepainikkeilla. Modern lisää nimikoidut lajittelu-, ryhmittely- ja suodatus sirut haun alle. Docked pitää säätimet näytön alareunassa olevassa palkissa.';

  @override
  String get libraryStyleClassic => 'Classic';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Telakoituna';

  @override
  String get bookLibraryStyle => 'Kirjahyllyn Tyyli';

  @override
  String get bookLibraryStyleDescription =>
      'Classic on alkuperäiset hyllyt esitellyn nimen alla. Reading Room johtaa sillä mitä luet suurilla korteilla. Bookstore selaa koko kirjastoa ruudukossa.';

  @override
  String get bookLibraryStyleClassic => 'Classic';

  @override
  String get bookLibraryStyleReadingRoom => 'Lukunurkka';

  @override
  String get bookLibraryStyleBookstore => 'Kirjakauppa';

  @override
  String get musicLibraryStyle => 'Musiikkikirjaston tyyli';

  @override
  String get musicLibraryStyleDescription =>
      'Classic on alkuperäiset rivit Hyppää takaisin kortin alla. Quick Access alkaa ruudukolla viimeaikaisista albumeistasi ja soittolistoistasi. Immersive johtaa albumilla jota kuuntelet.';

  @override
  String get musicLibraryStyleClassic => 'Classic';

  @override
  String get musicLibraryStyleQuickAccess => 'Pikavalikko';

  @override
  String get musicLibraryStyleImmersive => 'Immersiivinen';

  @override
  String get jumpBackIn => 'Palaa takaisin';

  @override
  String get yourPlaylists => 'Soittolistasi';

  @override
  String get fromThisAlbum => 'Tältä albumilta';

  @override
  String get searchMusic => 'Etsi musiikkia';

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
    return '$count käynnissä';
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
  String get searchBooks => 'Hae kirjoja';

  @override
  String get libraryShowLabel => 'Näytä';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Siirry kirjaimeen';

  @override
  String get groupItemsIntoCollections => 'Ryhmittele kohteet kokoelmiin';

  @override
  String get hideCollectionAssociatedItems =>
      'Piilota kokoelmiin kuuluvat kirjastokohteet kirjastoja selatessa';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Kirjaston ryhmittelyn huomautus';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Jotta tätä asetusta voidaan käyttää, varmista, että kirjaston Näyttöasetuksissa Jellyfin- tai Emby palvelimellasi on otettu käyttöön \"Ryhmittele elokuvat kokoelmiksi\" ja/tai \"Ryhmittele sarjat kokoelmiksi\" kirjastoasetukset.';

  @override
  String get libraryVisibility => 'Kirjaston näkyvyys';

  @override
  String get libraryVisibilityDescription =>
      'Vaihda etusivun näkyvyys kirjastoittain. Käynnistä Moonfin uudelleen, jotta muutokset tulevat voimaan.';

  @override
  String get showInNavigation => 'Näytä navigoinnissa';

  @override
  String get showInLatestMedia =>
      'Näytä äskettäin lisätyissä/julkaistuissa tiedostoissa';

  @override
  String get libraryOrder => 'Kirjasto Järjestys';

  @override
  String get libraryOrderSubtitle => 'Valitse kirjastojen järjestys';

  @override
  String get libraryOrderDescription =>
      'Kirjastosi näkyvät tässä järjestyksessä Oma Mediassa, äskettäin lisätyissä riveissä ja navigointipalkissa. Järjestys tallennetaan palvelintilillesi, joten muut sovellukset, joihin kirjaudut, käyttävät sitä myös.';

  @override
  String get libraryOrderTvHint =>
      'Paina vasenta tai oikeaa nuolinäppäintä siirtääksesi korostettua kirjastoa.';

  @override
  String get libraryOrderSaveFailed =>
      'Kirjaston järjestystä ei voitu tallentaa';

  @override
  String get sourceLibraries => 'Lähdekirjastot';

  @override
  String get sourceCollections => 'Lähdekokoelmat';

  @override
  String get excludedGenres => 'Poissuljetut Genret';

  @override
  String get selectAll => 'Valitse Kaikki';

  @override
  String itemsSelected(int count) {
    return '$count valittu';
  }

  @override
  String get mediaBar => 'Mediapalkki';

  @override
  String get mediaSources => 'Medialähteet';

  @override
  String get behavior => 'Käyttäytyminen';

  @override
  String get seconds => 'sekuntia';

  @override
  String get mediaBarMode => 'Mediapalkin tyyli';

  @override
  String get mediaBarModeDescription =>
      'Valitse eri mediapalkkityylien välillä tai poista mediapalkki käytöstä';

  @override
  String get peekHomeRows => 'Peek Kotirivit';

  @override
  String get peekHomeRowsDescription =>
      'Näytä ensimmäisen rivin yläpuoli mediapalkin alareunassa';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Pois';

  @override
  String get mediaBarModeBookshelf => 'Kirjahylly';

  @override
  String get mediaBarModeGallery => 'Galleria';

  @override
  String get mediaBarModeBanner => 'Banneri';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Ota Media Bar käyttöön';

  @override
  String get showFeaturedContentSlideshow =>
      'Näytä suositellun sisällön diaesitys kotona';

  @override
  String get contentType => 'Sisältötyyppi';

  @override
  String get mediaBarSourceType => 'Lähde';

  @override
  String get mediaBarSourceRandom => 'Satunnainen';

  @override
  String get mediaBarSortOrder => 'Lajittelujärjestys';

  @override
  String get mediaBarSortOrderDescription =>
      'Valittujen mediapalkin diojen näyttöjärjestys';

  @override
  String get mediaBarSortDefault => 'Lähde Oletus';

  @override
  String get mediaBarSortRandom => 'Satunnainen';

  @override
  String get mediaBarSortDateAddedNewest => 'Lisäyspäivä (uusimmat ensin)';

  @override
  String get mediaBarSortDateAddedOldest => 'Lisäyspäivä (vanhimmat ensin)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Julkaisupäivä (uusimmat ensin)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Julkaisupäivä (vanhimmasta alkaen)';

  @override
  String get mediaBarNewReleaseBanner => 'Uuden julkaisun banneri';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Kuinka kauan jakson esittämisen jälkeen sitä pidetään vielä uutena.';

  @override
  String get mediaBarNewSeries => 'Uusi sarja';

  @override
  String get mediaBarNewSeason => 'Uusi kausi';

  @override
  String get mediaBarNewEpisode => 'Uusi jakso';

  @override
  String get mediaBarNewEpisodes => 'Uudet jaksot';

  @override
  String get mediaBarNewMovie => 'Uusi elokuva';

  @override
  String get mediaBarNewReleasesSection => 'Uudet julkaisut';

  @override
  String get mediaBarSourceNewReleasesAll => 'Uudet julkaisut';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Merkitse uudet sarjat, kaudet, jaksot ja elokuvat.';

  @override
  String get mediaBarNewReleaseKinds => 'Etiketit';

  @override
  String get mediaBarNewEpisodeDays => 'Uuden jakson ikkuna';

  @override
  String get mediaBarNewMovieDays => 'Uuden elokuvan ikkuna';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Kuinka kauan elokuva pysyy uutena sen julkaisun jälkeen. Teatterielokuvat saapuvat usein palvelimille jonkin aikaa julkaisunsa jälkeen, joten anna sille enemmän aikaa kuin jaksoille.';

  @override
  String get mediaBarNewMovieDetail => 'Näytä Slogan';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Uuden elokuvan alla näytetään elokuvan slogan. Jos sloganeita ei ole, otsikko näkyy yksinään.';

  @override
  String get mediaBarFollowedFirst => 'Seuratut sarjat ensin';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Ensimmäisenä näkyvät sarjat, jotka olet aloittanut tai merkinnyt suosikeiksi.';

  @override
  String get moviesAndTvShows => 'Elokuvat ja TV ohjelmat';

  @override
  String get moviesOnly => 'Vain elokuvat';

  @override
  String get tvShowsOnly => 'Vain TV ohjelmat';

  @override
  String get itemCount => 'Tuotemäärä';

  @override
  String get noneSelected => 'Ei valittu';

  @override
  String get noneExcluded => 'Ei poissuljettu';

  @override
  String get autoAdvance => 'Automaattinen eteneminen';

  @override
  String get autoAdvanceSlides => 'Siirry automaattisesti seuraavaan diaan';

  @override
  String get autoAdvanceInterval => 'Automaattisen vaihdon väli';

  @override
  String get trailerPreview => 'Trailerin esikatselu';

  @override
  String get autoPlayTrailers =>
      'Toista trailerit automaattisesti mediapalkissa 3 sekunnin kuluttua';

  @override
  String get trailerAudio => 'Trailerin ääni';

  @override
  String get enableTrailerAudio => 'Ota trailerien ääni käyttöön mediapalkissa';

  @override
  String get trailerVolume => 'Trailerin äänenvoimakkuus';

  @override
  String get trailerVolumeDescription =>
      'Kuinka kovaa äänenvoimakkuudella media-baarin mainosvideot toistetaan';

  @override
  String get trailerCaptions => 'Trailerin tekstitykset';

  @override
  String get trailerCaptionsDescription =>
      'Näytä tekstitykset YouTube trailereissa';

  @override
  String get episodePreview => 'Jakson esikatselu';

  @override
  String get mediaPreview => 'Median esikatselu';

  @override
  String get episodePreviewDescription =>
      'Toista 30 sekunnin esikatselu kohdistetuilla, leijutetuilla tai pitkään painetuilla korteilla';

  @override
  String get mediaPreviewDescription =>
      'Toista 30 sekunnin esikatselu tarkennetuilla, kohdistetuilla tai pitkään painetuilla korteilla';

  @override
  String get previewAudio => 'Äänen esikatselu';

  @override
  String get enablePreviewAudio => 'Ota ääni käyttöön mediaesikatseluissa';

  @override
  String get previewVolume => 'Äänenvoimakkuuden esikatselu';

  @override
  String get previewVolumeDescription =>
      'Kuinka kovaa ääni kuuluu korttien esikatselussa';

  @override
  String get latestMedia => 'Äskettäin lisätty media';

  @override
  String get recentlyReleased => 'Äskettäin julkaistu';

  @override
  String get recentlyReleasedSeriesType =>
      'Äskettäin julkaistut sarjat, lajittele';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Lajittele äskettäin julkaistujen sarjojen rivi, uusimman kauden tai uusimman jakson esityspäivän mukaan';

  @override
  String get myMedia => 'Oma Media';

  @override
  String get myMediaSmall => 'Oma media (pieni)';

  @override
  String get continueWatching => 'Jatka katselua';

  @override
  String get resumeAudio => 'Jatka äänentoistoa';

  @override
  String get resumeBooks => 'Jatka Kirjat';

  @override
  String get activeRecordings => 'Aktiiviset tallenteet';

  @override
  String get playlists => 'Soittolistat';

  @override
  String get liveTV => 'Live TV';

  @override
  String get favoriteChannels => 'Suosikkikanavat';

  @override
  String get resetToDefaults => 'Palauta oletusasetukset';

  @override
  String get homeRowPosterSize => 'Etusivu Rivin julisteen koko';

  @override
  String get configureImageTypeForEachRow =>
      'Määritä kuvatyyppi kullekin käytössä olevalle etusivu riville';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Yhdistä Jatka katselua ja Seuraava';

  @override
  String get combineBothRows => 'Yhdistä molemmat rivit yhdeksi kotiosioon';

  @override
  String get continueWatchingDefaultAction => 'Oletustoiminto';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Mitä tapahtuu, kun valitset ”Jatka katsomista” tai ”Seuraavaksi” -kohdan';

  @override
  String get goToDetailsScreen => 'Siirry lisätietoihin';

  @override
  String get playImmediately => 'Toista heti';

  @override
  String get nextUpMaxDays => 'Enimmäispäivien määrä Next Up kohdassa';

  @override
  String get nextUpMaxDaysDescription =>
      'Kuinka kauan ohjelma pysyy Next Up osiossa sen jälkeen, kun olet katsonut sen viimeksi';

  @override
  String daysValue(int days) {
    return '$days päivää';
  }

  @override
  String get fullScreenRows => 'Laajennetut Rivit';

  @override
  String get fullScreenRowsDescription =>
      'Näytä vain yksi aloitusnäytön rivi kerrallaan';

  @override
  String get homeRowsPadding => 'Rivien Välit';

  @override
  String get homeRowsPaddingDescription =>
      'Mukauta etusivu rivien täytön välistä etäisyyttä';

  @override
  String get homeRowsPaddingClassic => 'Klassinen rivin täyttö';

  @override
  String get homeRowsPaddingModern => 'Moderni Rivi täyttö';

  @override
  String get homeRowsGenresAndStudios => 'Genret & Studiot';

  @override
  String get homeRowsExternalLists => 'Ulkoiset listat';

  @override
  String get homeRowsStreamingServices => 'Suoratoistopalvelut';

  @override
  String get perRowSettings => 'Rivikohtaiset asetukset';

  @override
  String get autoLogin => 'Automaattinen sisäänkirjautuminen';

  @override
  String get lastUser => 'Viimeisin käyttäjä';

  @override
  String get currentUser => 'Nykyinen käyttäjä';

  @override
  String get alwaysAuthenticate => 'Todenna aina';

  @override
  String get requirePasswordWithToken =>
      'Vaadi salasana jopa tallennetun tunnuksen kanssa';

  @override
  String get confirmExit => 'Vahvista poistuminen';

  @override
  String get showConfirmationBeforeExiting =>
      'Näytä vahvistus ennen poistumista';

  @override
  String get blockContentWithRatings =>
      'Estä sisältö seuraavilla luokituksilla:';

  @override
  String get noContentRatingsFound =>
      'Tältä palvelimelta ei ole vielä löytynyt sisällön luokituksia.';

  @override
  String get couldNotLoadServerRatings =>
      'Palvelimen arvioita ei voitu ladata. Näytetään vain tallennetut arviot.';

  @override
  String get couldNotRefreshRatings =>
      'Arvioita ei voitu päivittää palvelimelta. Näytetään tallennetut arviot.';

  @override
  String get enablePinCode => 'Ota PIN koodi käyttöön';

  @override
  String get pinSynced => 'PIN-koodi synkronoitu';

  @override
  String get pinResetFailed =>
      'Palvelimen PIN koodia ei voitu tyhjentää. Jos se on edelleen asetettu, pyydä palvelimen ylläpitöä poistamaan se.';

  @override
  String get requirePinToAccess => 'Vaadi PIN koodi päästäksesi tilillesi';

  @override
  String get changePin => 'Vaihda PIN';

  @override
  String get setNewPinCode => 'Aseta uusi PIN koodi';

  @override
  String get removePin => 'Poista PIN';

  @override
  String get removePinProtection => 'Poista PIN koodisuojaus';

  @override
  String get screensaver => 'Näytönsäästäjä';

  @override
  String get inAppScreensaver => 'Sovelluksen sisäinen näytönsäästäjä';

  @override
  String get enableBuiltInScreensaver =>
      'Ota sisäänrakennettu näytönsäästäjä käyttöön';

  @override
  String get mode => 'Tila';

  @override
  String get libraryArt => 'Kirjasto Art';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Kello';

  @override
  String get timeout => 'Aikakatkaisu';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Himmennystaso';

  @override
  String get screensaverDuringAudio => 'Näytä musiikin ja äänikirjojen aikana';

  @override
  String get screensaverDuringAudioDescription =>
      'Anna näytönsäästäjän käynnistyä äänen soidessa, jotta levyn kansikuva ei jää näkyviin ruudulle tuntikausiksi.';

  @override
  String get sleepAfterIdle => 'Anna television sammua itsestään';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Sulje Moonfin tämän pitkän ajan jälkeen ilman painikkeen painallusta, jotta television oma näytönsäästäjä ja uniajastin voivat käynnistyä. Kaikki keskeytetyt pysäytetään ensin, joten niiden jatkamiskohta säilyy.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Tämän pitkän napinpainalluksettoman ajan jälkeen palauta näyttö takaisin Apple TV:n omalle näytönsäästäjälle ja nukkumistoiminnolle. Moonfin pysyy avoimena, joten voit jatkaa suoraan siitä, mihin jäit.';

  @override
  String get maxAgeRating => 'Max ikäluokitus';

  @override
  String get any => 'Mikä tahansa';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Vaadi ikäluokitus';

  @override
  String get onlyShowRatedContent => 'Näytä vain arvioitu sisältö';

  @override
  String get displayClockDuringScreensaver =>
      'Näytä kello näytönsäästäjän aikana';

  @override
  String get clockModeStatic => 'Paikallaan';

  @override
  String get clockModeBouncing => 'Pomppiva';

  @override
  String get screensaverGeneralSettings => 'Yleiset Asetukset';

  @override
  String get screensaverVisualComponents => 'Visuaaliset Komponentit';

  @override
  String get screensaverLibraryContent => 'Kirjaston Sisältö';

  @override
  String get screensaverBackdrop => 'Tausta';

  @override
  String get screensaverBackdropBlack => 'Musta';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Rauhallinen';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulssi';

  @override
  String get screensaverBackdropAurora => 'Aamunkoitto';

  @override
  String get screensaverAdditionalComponent => 'Lisäkomponentti';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin Logo';

  @override
  String get screensaverComponentRunner => 'Juokseva';

  @override
  String get screensaverComponentMovement => 'Näytönsäästäjän liike';

  @override
  String get screensaverComponentPosition => 'Komponentin Sijainti';

  @override
  String get screensaverComponentSize => 'Komponentin Koko';

  @override
  String get screensaverSourceLibrariesDefault => 'Kaikki (Oletus)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (kriitikot)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (yleisö)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakriittinen';

  @override
  String get metacriticUser => 'Metacritic (käyttäjä)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Yhteisön luokitus';

  @override
  String get ratings => 'Arvostelut';

  @override
  String get additionalRatings => 'Lisäluokitukset';

  @override
  String get mdblistWatchingNow => 'Katsomassa MDBListissä';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count katselee';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users katsomassa juuri nyt · $movies elokuvaa · $shows sarjaa';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users katsoi tänään · $movies elokuvaa · $shows sarjaa';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Näytä MDBList ja TMDB luokitukset';

  @override
  String get ratingLabels => 'Luokitustarrat';

  @override
  String get showLabelsNextToIcons =>
      'Näytä tunnisteet luokituskuvakkeiden vieressä';

  @override
  String get ratingBadges => 'Arviointimerkit';

  @override
  String get showDecorativeBadges =>
      'Näytä koristeelliset merkit arvioiden takana';

  @override
  String get episodeRatings => 'Jaksojen arviot';

  @override
  String get showRatingsOnEpisodes => 'Näytä yksittäisten jaksojen arviot';

  @override
  String get ratingSources => 'Arviointilähteet';

  @override
  String get ratingSourcesDescription =>
      'Ota käyttöön ja järjestele uudelleen sovelluksessa näkyvät luokituslähteet';

  @override
  String get pluginDetected => 'Plugin havaittu';

  @override
  String get pluginNotDetected => 'Laajennusta ei havaittu';

  @override
  String get pluginNotDetectedDescription =>
      'Palvelinlaajennusta ei tällä hetkellä havaita. Paikalliset asetukset käyttävät edelleen tallennettuja arvojaan tai sisäänrakennettuja oletusasetuksia.';

  @override
  String get moonbaseAddress => 'Moonbase osoite';

  @override
  String get pluginConnected => 'Yhdistetty';

  @override
  String pluginConnectedVersion(String version) {
    return 'Yhdistetty, versio $version';
  }

  @override
  String get pluginSyncOn => 'Sync on';

  @override
  String get pluginSyncOff => 'Sync off';

  @override
  String get syncProfileDescription =>
      'Tämä laite synkronoituu valitsemasi profiilin kanssa, kunnes valitset toisen.';

  @override
  String get profileAppliesEverywhere => 'Koskee kaikkia paikkoja';

  @override
  String get profileOverridesGlobal => 'Ohittaa yleisen asetuksen';

  @override
  String get profileThisDevice => 'Tämä laite';

  @override
  String get profileLoad => 'Lataa';

  @override
  String get profileLoadSubtitle => 'Palvelin tälle laitteelle';

  @override
  String get profileSaveSubtitle => 'Tämä laite palvelimelle';

  @override
  String resetNamedProfile(String profile) {
    return 'Nollaa $profile profiili';
  }

  @override
  String get recentRequests => 'Viimeisimmät pyynnöt';

  @override
  String get recentlyAdded => 'Äskettäin lisätyt';

  @override
  String get trending => 'Trendaavat';

  @override
  String get popularMovies => 'Suosittuja elokuvia';

  @override
  String get movieGenres => 'Elokuvatyypit';

  @override
  String get upcomingMovies => 'Tulevia elokuvia';

  @override
  String get studios => 'Studiot';

  @override
  String get popularSeries => 'Suosittu sarja';

  @override
  String get seriesGenres => 'Sarjojen Genret';

  @override
  String get upcomingSeries => 'Tuleva sarja';

  @override
  String get networks => 'Sisältöverkostot';

  @override
  String get tags => 'Tunnisteet';

  @override
  String get genresAndTags => 'Genret ja Tunnisteet';

  @override
  String get seerrDiscoveryRows => 'Seerr Suositusrivit';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover liukusäätimet';

  @override
  String get yourWatchlist => 'Katselulistallasi';

  @override
  String get resetRowsToDefaults => 'Palauta rivit oletusarvoihin';

  @override
  String get enableSeerr => 'Ota Seerr käyttöön';

  @override
  String get showSeerrInNavigation =>
      'Näytä Seerr navigoinnissa (vaatii palvelinlaajennuksen)';

  @override
  String get seerrUnavailable =>
      'Ei saatavilla, koska palvelinlaajennuksen Seerr tuki on poistettu käytöstä.';

  @override
  String get nsfwFilter => 'NSFW suodatin';

  @override
  String get hideAdultContent =>
      'Piilota vain aikuisille suunnattu sisältö tuloksissa';

  @override
  String get showMissingCollectionItems => 'Näytä puuttuvat kokoelman kohteet';

  @override
  String get showMissingCollectionItemsDesc =>
      'Lisää puuttuvat kohteet Kokoelma-sivuille';

  @override
  String get showSeerrAvailabilityBadges => 'Näytä Seer:n saatavuusmerkit';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Näytä Seerr tila julisteissa ja kausissa kaikkialla sovelluksessa';

  @override
  String get seerrBadgeStyle => 'Merkkityyli';

  @override
  String get seerrBadgeStyleDescription =>
      'Merkki asettaa Seerr pisteen kulmaan. Banneri esittää tilan julisteen yläosassa.';

  @override
  String get seerrBadgeStyleBadge => 'Merkki';

  @override
  String get seerrNotificationsSection => 'Ilmoitukset';

  @override
  String get seerrNotifyNewRequestsTitle => 'Ilmoitukset uusista pyynnöistä';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Ilmoita minulle, kun joku lähettää pyynnön';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Pyydä päivityksiä';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Hyväksytty, hylätty ja lisätty kirjastoosi';

  @override
  String get seerrNotifyIssuesTitle => 'Ongelmien päivitykset';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Uudet ongelmat, vastaukset ja ratkaisut';

  @override
  String get seerrNotifyNewMediaTitle => 'Uutta Mediaa Lisätty';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Onko palvelimen kirjastoon lisätty mitään uutta';

  @override
  String get seerrTestNotification => 'Lähetä testiviesti';

  @override
  String get seerrTestNotificationDesc =>
      'Tarkista sovelluksen sisäisten ja taustalla tapahtuvien push-ilmoitusten toimitus';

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
      one: '1 laite',
    );
    return 'Toimitettu $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Sovelluksen sisäinen ilmoitus lähetetty. Palvelimen push-ilmoitukset eivät ole käytössä.';

  @override
  String get seerrTestNotificationFailed =>
      'Testiviestin lähettäminen epäonnistui';

  @override
  String get seerrPushServerStatus => 'Palvelimen lähetys';

  @override
  String get seerrPushDeviceStatus => 'Laitteen push-ilmoitus';

  @override
  String get seerrPushDeviceRegistered => 'Rekisteröity';

  @override
  String get seerrPushDeviceNotRegistered => 'Ei rekisteröity';

  @override
  String get notificationsTitle => 'Ilmoitukset';

  @override
  String get notificationsSettingsSubtitle =>
      'Palvelimelta tulevat ilmoitukset, hiljaiset ajat ja historia';

  @override
  String get notificationsSeerrLink =>
      'Valitse, mitä pyyntö, ongelma ja kirjastohälytyksiä haluat vastaanottaa';

  @override
  String get notificationsLibrarySection => 'Kirjasto';

  @override
  String get notificationsNewEpisodes => 'Uudet jaksot';

  @override
  String get notificationsNewEpisodesDescription =>
      'Elokuvat ilmoitetaan aina. Katsomasi sarjat ovat niitä, jotka olet merkinnyt suosikeiksi tai joiden katsomisen olet aloittanut.';

  @override
  String get notificationsNewEpisodesAll => 'Kaikki sarjat';

  @override
  String get notificationsNewEpisodesWatching =>
      'Ainoastaan ohjelmat, joita katson';

  @override
  String get notificationsRecordings => 'Tallenteet';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kun aikatauluttamasi tallennus päättyy tai epäonnistuu';

  @override
  String get notificationsOtherSection => 'Muut';

  @override
  String get quietHours => 'Hiljaiset tunnit';

  @override
  String get quietHoursSubtitle =>
      'Pidä puhelimen ilmoitukset odottamassa ja lähetä yksi yhteenveto, kun ne päättyvät';

  @override
  String get quietHoursStart => 'Alkaa';

  @override
  String get quietHoursEnd => 'Päättyy';

  @override
  String get notificationHistory => 'Ilmoitushistoria';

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
      one: '1 lukematon',
      zero: 'Ei lukemattomia viestejä',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Ilmoituksia ei ole vielä';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString laitteet',
      one: '1 laite',
    );
    return 'Lähetetty osoitteeseen $_temp0.';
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
          '$countString laitteita ei ole enää rekisteröity, ja ne on poistettu.',
      one: '1 laite ei ole enää rekisteröity ja se on poistettu.',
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
      other: '$countString laitteisiin ei saatu yhteyttä.',
      one: 'Yhteyttä yhteen laitteeseen ei saatu.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Sovelluksen sisäinen ilmoitus lähetetty. Push-ilmoituksia varten ei ole rekisteröityjä laitteita.';

  @override
  String get notificationChannelGeneral => 'Yleiset';

  @override
  String get notificationChannelRequests => 'Uudet pyynnöt';

  @override
  String get notificationChannelRequestUpdates => 'Pyydä päivityksiä';

  @override
  String get notificationChannelIssues => 'Ongelmat';

  @override
  String get notificationChannelNewMedia => 'Uusi media';

  @override
  String get notificationChannelReminders => 'Muistutukset';

  @override
  String get notificationChannelMessages => 'Palvelimen viestit';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Tallenteet';

  @override
  String loggedInAs(String username) {
    return 'Kirjautunut sisään nimellä: $username';
  }

  @override
  String get discoverRows => 'Seerrin Discover sivu';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Ota käyttöön rivit, jotka haluat nähdä Seerrin etusivulla. Järjestä uudelleen vetämällä. Mukautettu järjestys synkronoituu Moonbasen kanssa.';

  @override
  String get discoverRowsDescription =>
      'Ota käyttöön rivit, jotka haluat nähdä Seerrin etusivulla. Järjestä uudelleen vetämällä. Mukautettu järjestys synkronoituu Moonbasen kanssa.';

  @override
  String get enabled => 'Käytössä';

  @override
  String get hidden => 'Piilotettu';

  @override
  String get aboutTitle => 'Tietoja';

  @override
  String versionValue(String version) {
    return 'Versio $version';
  }

  @override
  String get openSourceLicenses => 'Avoimen lähdekoodin lisenssit';

  @override
  String get sourceCode => 'Lähdekoodi';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin Client/Moonfin Core';

  @override
  String get checkForUpdatesNow => 'Tarkista päivitykset nyt';

  @override
  String get checksLatestDesktopRelease =>
      'Tarkistaa tämän alustan uusimman työpöytäjulkaisun';

  @override
  String get youAreUpToDate => 'Olet ajan tasalla.';

  @override
  String get couldNotCheckForUpdates =>
      'Päivityksiä ei voitu tarkistaa juuri nyt.';

  @override
  String get noCompatibleUpdate =>
      'Tälle alustalle ei löytynyt yhteensopivaa päivityspakettia.';

  @override
  String get updateChecksNotSupported =>
      'Päivitystarkistuksia ei tueta tällä alustalla.';

  @override
  String get updateNotificationsDisabled =>
      'Päivitysilmoitukset on poistettu käytöstä.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Odota ennen kuin tarkistat uudelleen.';

  @override
  String get latestUpdateAlreadyShown => 'Viimeisin päivitys näytettiin jo.';

  @override
  String get updateAvailable => 'Päivitys saatavilla.';

  @override
  String updateAvailableVersion(String version) {
    return 'Päivitys saatavilla: v$version';
  }

  @override
  String get updateNotifications => 'Päivitä ilmoitukset';

  @override
  String get showWhenUpdatesAvailable => 'Näytä, kun päivityksiä on saatavilla';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Saatavilla';
  }

  @override
  String get readReleaseNotes => 'Lue julkaisutiedot';

  @override
  String get downloadingUpdate => 'Ladataan päivitystä...';

  @override
  String get updateDownloadFailed =>
      'Päivityksen lataus epäonnistui. Yritä uudelleen.';

  @override
  String get openReleasesPage => 'Avaa Julkaisusivu';

  @override
  String get navigation => 'Navigointi';

  @override
  String get watchedIndicatorsBackdrops => 'Katsotut indikaattorit, taustat';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Tarkennusväri, katsotut indikaattorit, taustat';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigointipalkin tyyli, työkalupalkin painikkeet, ulkonäkö';

  @override
  String get featuredContentAppearance => 'Suositeltu sisältö, ulkonäkö';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Kuvien välimuistin raja';

  @override
  String get clearImageCache => 'Tyhjennä kuvavälimuisti';

  @override
  String get imageCacheCleared => 'Kuvavälimuisti tyhjennetty';

  @override
  String get clear => 'Tyhjennä';

  @override
  String get browse => 'Selaa';

  @override
  String get noResults => 'Ei tuloksia';

  @override
  String get seerrAvailableStatus => 'Saatavilla';

  @override
  String get seerrRequestedStatus => 'Pyydetty';

  @override
  String get seerrDownloading => 'Ladataan';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Ladataan · $done / $total';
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
    return 'Ladataan · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Tuodaan';

  @override
  String get seerrWaitingForImport => 'Ladattu, odottaa tuontia';

  @override
  String get seerrDownloadStalled => 'Jumissa';

  @override
  String get seerrDownloadFailed => 'Lataaminen epäonnistui';

  @override
  String get seerrImportBlocked => 'Tuonti estetty';

  @override
  String get seerrNotFoundYet => 'Ei vielä löytynyt';

  @override
  String get seerrSearchingIndexers => 'Hakuhakemistot';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ei vielä löytynyt · haettu $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ei vielä saatavilla';

  @override
  String seerrAvailableOn(String date) {
    return 'Saatavilla $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Seuraava jakso $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Hanki eri julkaisu';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service poistaa julkaisun $release latausasiakkaasta, estää sen, ettei sitä haeta uudelleen, ja etsii toista julkaisua.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Poistettu. $service etsii toista julkaisua.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Latausta ei voitu poistaa';

  @override
  String itemsCount(int count) {
    return '$count Kohteet';
  }

  @override
  String get seerrSettings => 'Seerrin asetukset';

  @override
  String get requestMore => 'Pyydä lisää';

  @override
  String get requestMore4k => 'Pyydä lisää 4K-laadulla';

  @override
  String get request => 'Pyydä';

  @override
  String get request4k => 'Pyydä 4K';

  @override
  String get requested4k => 'Pyydetään 4K-tarkkuutta';

  @override
  String get cancelRequest => 'Peruuta Pyyntö';

  @override
  String get cancelRequest4k => 'Peruuta 4K-pyyntö';

  @override
  String get playInMoonfin => 'Toista Moonfinissä';

  @override
  String get requestedByLabel => 'Pyytäjän nimi';

  @override
  String requestedByName(String name) {
    return 'Pyytäjä $name';
  }

  @override
  String get manageRequests => 'Hallitse pyyntöjä';

  @override
  String get watchlist => 'Seuraa';

  @override
  String get onWatchlist => 'Seurannassa';

  @override
  String get approve => 'Hyväksyä';

  @override
  String get declineAction => 'Hylkää';

  @override
  String get similar => 'Samantyylinen';

  @override
  String get recommendations => 'Suositukset';

  @override
  String cancelRequestForTitle(String title) {
    return 'Perutaanko pyyntö \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Perutaanko $count pyynnöt \"$title\"?';
  }

  @override
  String get keep => 'Pitää';

  @override
  String get removeRequest => 'Poista pyyntö';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Epäonnistunut pyyntösi koskien ”$title” poistetaan. Voit pyytää sitä uudelleen myöhemmin.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Pyyntöä ei poistettu. Sitä yritettiin uudelleen, tai osa siitä saapui perille.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name:n epäonnistunut pyyntö koskien ”$title” poistetaan. Hän voi pyytää sitä uudelleen myöhemmin.';
  }

  @override
  String get removeFailedRequestError =>
      'Pyyntöä ei voitu poistaa. Yritä uudelleen.';

  @override
  String get itemNotFoundInLibrary => 'Kohdetta ei löydy Moonfin kirjastostasi';

  @override
  String get errorSearchingLibrary => 'Virhe haettaessa kirjastoa';

  @override
  String budgetAmount(String amount) {
    return 'Budjetti: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Tulot: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Pyydä $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Pyydä 4K $type';
  }

  @override
  String get submitRequest => 'Lähetä pyyntö';

  @override
  String get allSeasons => 'Kaikki kaudet';

  @override
  String get seerrSeriesContinuing =>
      'Sarja jatkuu · Tulevia kausia voi pyytää';

  @override
  String get seerrSeriesMatchDescription =>
      'Emme pystyneet tunnistamaan tätä sarjaa automaattisesti. Valitse oikea vaihtoehto alla olevista.';

  @override
  String get seerrSeriesNoMatch =>
      'Emme löytäneet tätä sarjaa, joten sitä ei voi pyytää.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr ei löytänyt osumaa tälle sarjalle tai sitä ei tavoitettu. Yritä uudelleen tai tarkista sarja Seerrissä.';

  @override
  String get advancedOptions => 'Lisäasetukset';

  @override
  String get noServiceServersConfigured =>
      'Palvelupalvelimia ei ole määritetty';

  @override
  String get server => 'Palvelin';

  @override
  String get qualityProfile => 'Laatuprofiili';

  @override
  String get rootFolder => 'Juurikansio';

  @override
  String get showMore => 'Näytä lisää';

  @override
  String get appearances => 'Esiintymiset';

  @override
  String get crewSection => 'Tuotantoryhmä';

  @override
  String get noRequests => 'Ei pyyntöjä';

  @override
  String get pendingStatus => 'Odottaa';

  @override
  String get declinedStatus => 'Hylätty';

  @override
  String get partiallyAvailable => 'Osittain Saatavilla';

  @override
  String get downloadingStatus => 'Ladataan';

  @override
  String get approvedStatus => 'Hyväksytty';

  @override
  String get notRequestedStatus => 'Ei Pyyntöjä';

  @override
  String get blocklistedStatus => 'Estolistalla';

  @override
  String get deletedStatus => 'Poistettu';

  @override
  String get failedStatus => 'Epäonnistui';

  @override
  String get processingStatus => 'Käsitellään';

  @override
  String modifiedByName(String name) {
    return 'Muokkaaja $name';
  }

  @override
  String get completedStatus => 'Käsitelty';

  @override
  String get requestErrorDuplicate => 'Nimikettä on jo pyydetty';

  @override
  String get requestErrorQuota => 'Kyselyjen enimmäismäärä on saavutettu';

  @override
  String get requestErrorBlocklisted => 'Tämä nimike on estolistalla';

  @override
  String get requestErrorNoSeasons => 'Ei jäljellä olevia kausia saatavilla';

  @override
  String get requestErrorPermission =>
      'Sinulla ei ole oikeutta tehdä tätä pyyntöä';

  @override
  String get seerrRequestsTitle => 'Pyynnöt';

  @override
  String get seerrIssuesTitle => 'Ongelmat';

  @override
  String get sortNewest => 'Uusimmat';

  @override
  String get sortLastModified => 'Viimeksi muokattu';

  @override
  String get noIssues => 'Ei ongelmia';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining/$limit elokuvapyyntöä jäljellä';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining/$limit kausipyyntöä jäljellä';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Osa kokoelmaa: $name';
  }

  @override
  String get viewCollection => 'Näytä kokoelma';

  @override
  String get requestCollection => 'Pyydä kokoelma';

  @override
  String requestMoviesCount(int count) {
    return 'Pyydä $count elokuvaa';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Pyydetään $current/$total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Pyydettiin $count elokuvaa';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Pyydettiin $ok/$total elokuvasta';
  }

  @override
  String get reportIssue => 'Raportoi';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Ääni';

  @override
  String get issueTypeMetadata => 'Tiedot tai kuvamateriaali';

  @override
  String get issueTypeVersion => 'Väärä versio tai painos';

  @override
  String get issueDetailsOptional => 'Tiedot (valinnainen)';

  @override
  String get issueDetailsRequiredHint =>
      'Kuvaile ongelma ja ilmoita siitä kohdassa Muu.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Käyttö $max merkkiä tai vähemmän.';
  }

  @override
  String get issueReportPrivate =>
      'Vain sinä ja järjestelmänvalvojat voivat nähdä raporttisi.';

  @override
  String get issueReportSharedWithTracker =>
      'Vain sinä ja ylläpitäjät näette raporttisi Silossa. Se lähetetään nimesi kanssa myös ylläpitäjien käyttämään seurantajärjestelmään.';

  @override
  String get issueReported => 'Ongelma ilmoitettu';

  @override
  String get issueStatusDismissed => 'Hylätty';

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
    return 'Raportoinut$name ja $count muuta';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Kommentit lähetetään myös ongelmanseurantajärjestelmään, jota palvelimesi järjestelmänvalvojat käyttävät.';

  @override
  String get withdrawIssueAction => 'Peruuta tapaus';

  @override
  String get withdrawIssueConfirm =>
      'Poistetaanko tämä asia? Ilmoituksesi ja kommenttisi poistetaan.';

  @override
  String get deleteSiloIssueConfirm =>
      'Poistetaanko tämä ongelma? Sen raportit ja aikajana poistetaan. Kaikki ongelmanseurantajärjestelmässä olevat kopiot säilyvät.';

  @override
  String get issueReportDisabled =>
      'Tällä palvelimella ongelmat on poistettu käytöstä.';

  @override
  String get issueReportUnavailable =>
      'Tätä teosta ei ole enää saatavilla sinulle.';

  @override
  String get issueReportQuota =>
      'Sinulla on liian monta avointa ongelmaa. Voit ilmoittaa lisää, kun osa niistä on ratkaistu.';

  @override
  String get issueReportLater =>
      'Et voi ilmoittaa lisää ongelmia juuri nyt. Yritä myöhemmin uudelleen.';

  @override
  String get issueReportFailed =>
      'Tätä ongelmaa ei voitu ilmoittaa. Yritä uudelleen.';

  @override
  String get issueActionFailed =>
      'Tätä ongelmaa ei voitu päivittää. Yritä uudelleen.';

  @override
  String get whatsWrong => 'Mikä on vialla?';

  @override
  String get allEpisodes => 'Kaikki Jaksot';

  @override
  String get episode => 'Jakso';

  @override
  String get openStatus => 'Avoin';

  @override
  String get resolvedStatus => 'Ratkaistu';

  @override
  String get resolveAction => 'Merkitse ratkaistuksi';

  @override
  String get reopenAction => 'Avaa uudelleen';

  @override
  String reportedByName(String name) {
    return 'Ilmoittaja: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommenttia';
  }

  @override
  String get addComment => 'Lisää kommentti';

  @override
  String get deleteIssueConfirm => 'Poistetaanko tämä ongelma?';

  @override
  String get submitReport => 'Lähetä ilmoitus';

  @override
  String get tmdbScore => 'TMDB pisteet';

  @override
  String get releaseDateLabel => 'Julkaisupäivä';

  @override
  String get firstAirDateLabel => 'Ensimmäinen lentopäivä';

  @override
  String get revenueLabel => 'Tulot';

  @override
  String get runtimeLabel => 'Kesto';

  @override
  String get budgetLabel => 'Budjetti';

  @override
  String get originalLanguageLabel => 'Alkuperäinen kieli';

  @override
  String get seasonsLabel => 'Kaudet';

  @override
  String get episodesLabel => 'Jaksot';

  @override
  String get access => 'Pääsy';

  @override
  String get add => 'Lisää';

  @override
  String get address => 'Osoite';

  @override
  String get analytics => 'Analytiikka';

  @override
  String get catalog => 'Luettelo';

  @override
  String get content => 'Sisältö';

  @override
  String get copy => 'Kopioida';

  @override
  String get create => 'Luoda';

  @override
  String get disable => 'Poista käytöstä';

  @override
  String get done => 'Valmista';

  @override
  String get edit => 'Muokkaa';

  @override
  String get encoding => 'Koodaus';

  @override
  String get error => 'Virhe';

  @override
  String get forward => 'Eteenpäin';

  @override
  String get general => 'Yleiset';

  @override
  String get go => 'Mennä';

  @override
  String get install => 'Asenna';

  @override
  String get installed => 'Asennettu';

  @override
  String get interval => 'Intervalli';

  @override
  String get name => 'Nimi';

  @override
  String get networking => 'Verkkoasetukset';

  @override
  String get next => 'Seuraava';

  @override
  String get path => 'Polku';

  @override
  String get paused => 'Keskeytetty';

  @override
  String get permissions => 'Käyttöoikeudet';

  @override
  String get processing => 'Käsitellään';

  @override
  String get profile => 'Profiili';

  @override
  String get provider => 'Palveluntarjoaja';

  @override
  String get refresh => 'Päivitä';

  @override
  String get remote => 'Kaukosäädin';

  @override
  String get rename => 'Nimeä uudelleen';

  @override
  String get revoke => 'Peruuta';

  @override
  String get role => 'Tehtävä';

  @override
  String get root => 'Root';

  @override
  String get run => 'Aja';

  @override
  String get search => 'Haku';

  @override
  String get select => 'Valitse';

  @override
  String get send => 'Lähetä';

  @override
  String get sessions => 'Istunnot';

  @override
  String get set => 'Aseta';

  @override
  String get status => 'Tila';

  @override
  String get stop => 'Pysäytä';

  @override
  String get streaming => 'Suoratoisto';

  @override
  String get time => 'Aika';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Poista asennus';

  @override
  String get up => 'Ylös';

  @override
  String get update => 'Päivittää';

  @override
  String get upload => 'Lähetä';

  @override
  String get unmute => 'Poista mykistys';

  @override
  String get mute => 'Mykistä';

  @override
  String get branding => 'Brändäys';

  @override
  String get adminDrawerDashboard => 'Hallintapaneeli';

  @override
  String get adminDrawerAnalytics => 'Analytiikka';

  @override
  String get adminDrawerSettings => 'Asetukset';

  @override
  String get adminDrawerBranding => 'Brändäys';

  @override
  String get adminDrawerUsers => 'Käyttäjät';

  @override
  String get adminDrawerLibraries => 'Kirjastot';

  @override
  String get adminDrawerDisplay => 'Näyttö';

  @override
  String get adminDrawerMetadata => 'Metatiedot';

  @override
  String get adminDrawerNfo => 'NFO asetukset';

  @override
  String get adminDrawerTranscoding => 'Transkoodaus';

  @override
  String get adminDrawerResume => 'Jatka';

  @override
  String get adminDrawerStreaming => 'Suoratoisto';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Laitteet';

  @override
  String get adminDrawerActivity => 'Toiminta';

  @override
  String get adminDrawerNetworking => 'Verkkoasetukset';

  @override
  String get adminDrawerApiKeys => 'API avaimet';

  @override
  String get adminDrawerBackups => 'Varmuuskopiot';

  @override
  String get adminDrawerLogs => 'Lokit';

  @override
  String get adminDrawerScheduledTasks => 'Ajastetut tehtävät';

  @override
  String get adminDrawerPlugins => 'Laajennukset';

  @override
  String get adminDrawerRepositories => 'Tietovarastot';

  @override
  String get adminDrawerLiveTv => 'Live TV';

  @override
  String get adminExitTooltip => 'Poistu';

  @override
  String get adminPremiereNoteLiveTv =>
      'Live TV vaatii Emby Premiere -tilauksen. Ilman sitä palvelin ei tuo kanavia eikä tallenna mitään.';

  @override
  String get adminPremiereNoteBackups =>
      'Varmuuskopiointi ja palautus vaatii Emby Premiere -tilauksen kokeilujakson päätyttyä.';

  @override
  String get adminGeneralRunAtStartup =>
      'Käynnistä palvelin käynnistyksen yhteydessä';

  @override
  String get adminGeneralLaunchWebApp =>
      'Avaa verkkosovellus selaimessa, kun palvelin käynnistyy';

  @override
  String get adminGeneralBannerText => 'Aloitusnäytön banneriteksti';

  @override
  String get adminGeneralBannerTextHelp =>
      'Näytetään jokaiselle käyttäjälle heidän kotinäytöllään';

  @override
  String get adminGeneralSectionMaintenance => 'Huoltotila';

  @override
  String get adminGeneralMaintenanceMode => 'Aseta palvelin huoltotilaan';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Käyttäjät näkevät vain huoltoviestin.';

  @override
  String get adminGeneralMaintenanceMessage => 'Huoltoviesti';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Jätä tyhjäksi yleistä viestiä varten jokaisen käyttäjän omalla kielellä.';

  @override
  String get adminGeneralSectionUpdates => 'Automaattiset päivitykset';

  @override
  String get adminGeneralAutoUpdate => 'Päivitä palvelin automaattisesti';

  @override
  String get adminGeneralAutoRestart =>
      'Käynnistä uudelleen automaattisesti päivitysten asentamiseksi';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Palvelin käynnistyy uudelleen vain silloin, kun käyttäjiä ei ole aktiivisena.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Järjestelmätapahtuman ($event) jälkeen';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Vaatii Emby Premiere -sovelluksen 14 päivän ilmaisen kokeilujakson jälkeen';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby varmuuskopioi tiedot Backup & Restore -laajennuksen avulla.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore -laajennusta ei ole asennettu. Asenna se laajennusvalikoimasta, jotta voit varmuuskopioida tämän palvelimen.';

  @override
  String get adminEmbyBackupNow => 'Tee varmuuskopio nyt';

  @override
  String get adminEmbyFullBackup => 'Täydellinen varmuuskopiointi';

  @override
  String get adminEmbyLightBackups => 'Tietokannan varmuuskopiot';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Palautetaanko $name? Se korvaa tämän palvelimen kirjastot, asetukset, käyttäjät ja salasanat, ja palvelin sammuu kun se on valmis. Saatat joutua käynnistämään sen uudelleen itse.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Palauta palvelintunnus';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Poista tämä valinta käytöstä, kun palautat saman varmuuskopion useammalle kuin yhdelle palvelimelle.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Palautus on valmis ja palvelin sammuu. Käynnistä se uudelleen, jos se ei käynnisty itsestään.';

  @override
  String get adminHiddenRemotely =>
      'Piilota kirjautumisnäytöiltä etäyhteydessä';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Piilota kirjautumisnäytöiltä laitteilla, joilla he eivät ole koskaan kirjautuneet sisään';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Rajoittaa, kuinka monta videota tämä käyttäjä voi toistaa kerralla.';

  @override
  String get adminUnlimited => 'Rajoittamaton';

  @override
  String get adminAutoRemoteQuality => 'Automaattisen etäyhteyden laatu (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Käytetään etäohjauksella, kun soittimen laatu on asetettu automaattiseksi. Jätä kenttä tyhjäksi, jotta se tunnistetaan.';

  @override
  String get adminAllowCameraUpload => 'Salli kuvien lataaminen kamerasta';

  @override
  String get adminAllowSubtitleDownloading => 'Salli tekstityksen lataaminen';

  @override
  String get adminAllowMediaConversion => 'Salli tiedostomuodon muuntaminen';

  @override
  String get adminAllowSyncTranscoding =>
      'Salli lataukset, jotka vaativat transkoodausta';

  @override
  String get adminAllowSharingPersonalItems =>
      'Salli soittolistojen jakaminen muiden käyttäjien kanssa';

  @override
  String get adminAllowPreferenceAccess =>
      'Anna käyttäjille mahdollisuus muuttaa omaa salasanaansa ja profiilikuvaansa';

  @override
  String get adminTagMode => 'Tunniste-tila';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connectin käyttäjätunnus tai sähköpostiosoite';

  @override
  String get adminEmbyConnectHelp =>
      'Anna tämän käyttäjän kirjautua sisään mistä tahansa Emby-sovelluksesta ilman palvelimen osoitetta.';

  @override
  String get adminEmbyConnectLink => 'Linkki';

  @override
  String get adminEmbyConnectUnlink => 'Poista linkki';

  @override
  String get adminEmbyConnectLinked => 'Yhdistetty Emby Connectiin';

  @override
  String get adminEmbyConnectPending =>
      'Kutsu on lähetetty. Yhteys muodostuu, kun he hyväksyvät kutsun.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect -linkki poistettu';

  @override
  String get adminEmbyConnectNotFound =>
      'Yhdelläkään Emby Connect -tilillä ei ole kyseistä käyttäjätunnusta tai sähköpostiosoitetta.';

  @override
  String get adminLibImportPlaylists => 'Tuo soittolistatiedostot';

  @override
  String get adminLibExcludeFromSearch => 'Jätä pois yleisestä hausta';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Lataa vain pakolliset tekstitykset';

  @override
  String get adminLibImportCollections =>
      'Tuo kokoelmia metatietojen latausohjelmista';

  @override
  String get adminLibThumbnailInterval => 'Esikatselupikkukuvan aikaväli';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Joka $count sekunti';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Lukuja merkitsevissä kohdissa';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Tallenna esikatselupikkukuvat mediakansioihin';

  @override
  String get adminLibrarySectionMarkers => 'Intromerkit';

  @override
  String get adminLibIntroDetection => 'Tunnista introt';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Tunnista intro-kohdat kirjaston skannauksen aikana';

  @override
  String get adminProviderEmbyGuide => 'Emby-oppaan tiedot';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Valitse ohjelmatarjonta. Jos luettelossa ei ole yhtään vaihtoehtoa, tarkista postinumero. Ohjelmatarjontaan tarvitaan Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Herätä palvelin tallennuksia varten';

  @override
  String get adminDrawerLiveTvChannels => 'Suorat TV-kanavat';

  @override
  String get adminPageDescLiveTvChannels =>
      'Kanavien kytkeminen päälle ja pois päältä sekä niiden järjestyksen määrittäminen';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Ei kanavia vielä. Ne näkyvät täällä heti, kun viritin on määritetty ja palvelin on tuonut sen kanavat.';

  @override
  String get adminTranscodingHwaAdvanced => 'Edistynyt';

  @override
  String get adminTranscodingHwaHelp =>
      '”Advanced”-asetuksissa voit valita ja järjestää laitteistokoodekit.';

  @override
  String get adminTranscodingHwDecoders =>
      'Suositellut laitteistopohjaiset dekooderit';

  @override
  String get adminTranscodingHwEncoders =>
      'Suositeltavat laitteistopohjaiset kooderit';

  @override
  String get adminTranscodingTempPathHelp =>
      'Paikka, johon transkooderi tallentaa työtiedostonsa. Jätä kenttä tyhjäksi, jos haluat käyttää palvelimen datakansiota.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Hidastaa transkoodausta, kun puskuriin on kertynyt riittävästi dataa, jotta prosessorin kuormitusta voidaan vähentää.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Nostaa äänenvoimakkuutta, kun ääni miksataan alaspäin. Arvo 1 säilyttää alkuperäisen äänenvoimakkuuden.';

  @override
  String get adminTranscodingFontExtraction =>
      'Salli fonttien poiminta lennossa';

  @override
  String get adminTranscodingMaxResolution =>
      'Transkoodauksen enimmäistarkkuus';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Jokaiselle transkoodaukselle asetetaan rajoitus riippumatta siitä, mitä laatua sovellus vaatii.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tone mapping ohjelmistopohjaisissa transkoodauksissa';

  @override
  String get adminTranscodingToneMapHardware =>
      'Sävykartoitus laitteistopohjaisissa transkoodauksissa';

  @override
  String get adminTranscodingToneMapHelp =>
      'Estää HDR-videon näyttämästä himmeältä ja haalistuneelta, kun se transkoodataan.';

  @override
  String get adminNetworkingLocalAddress => 'Paikallinen IP-osoite';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Paikallinen osoite, jonka palvelin antaa sovelluksille. Jätä kenttä tyhjäksi, jotta osoite tunnistetaan automaattisesti.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS-liikennettä hoitaa käänteisvälityspalvelin';

  @override
  String get adminNetworkingExternalDomain => 'Ulkoinen verkkotunnus';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Verkkotunnus tai dynaaminen DNS nimi etäyhteyksiä varten, ilman protokollaa tai porttia. Mukautettu varmenne tarvitsee sitä.';

  @override
  String get adminNetworkingUpnp =>
      'Ota automaattinen porttien kartoitus käyttöön';

  @override
  String get adminNetworkingUpnpHelp =>
      'Yrittää yhdistää julkisen portin paikalliseen porttiin UPnP:n avulla. Jotkut reitittimet eivät tue tätä ominaisuutta.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Lue välityspalvelimen otsikot asiakkaan osoitteiden selvittämiseksi';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Käyttää X-Forwarded-For-kaltaisia otsikoita kunkin asiakkaan osoitteen selvittämiseen. Ota tämä käyttöön vain käänteisen välityspalvelimen takana.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Vain silloin, kun niillä on etäosoitteita';

  @override
  String get adminNetworkingIpv4Only =>
      'Käytä IPv4-protokollaa lähtevissä pyynnöissä';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Silloin, kun metatietojen tarjoajia ja muita palveluita ei voida tavoittaa IPv6-verkossa.';

  @override
  String get adminOnePerLine => 'Yksi riviä kohden';

  @override
  String get adminStreamingStreamLimit =>
      'Samanaikaisten videovirtojen enimmäismäärä';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Kuinka monta videota voidaan toistaa samanaikaisesti palvelimella. Arvo 0 tarkoittaa, ettei rajoitusta ole.';

  @override
  String get adminSyncJobsConversions => 'Muuntotyöt';

  @override
  String get adminSyncJobsDownloads => 'Lataa tehtävät';

  @override
  String get adminSyncJobsEmpty => 'Ei tehtäviä';

  @override
  String get adminSyncJobCancel => 'Peruuta tehtävä';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Haluatko peruuttaa $name ja poistaa sen luettelosta?';
  }

  @override
  String get adminSyncJobConverting => 'Muuntaminen';

  @override
  String get adminSyncJobReady => 'Valmis siirrettäväksi';

  @override
  String get adminSyncJobTransferring => 'Siirtäminen';

  @override
  String get adminSyncJobCompletedWithError => 'Virheellisesti suoritettu';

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
  String get adminDrawerDatabase => 'Tietokanta';

  @override
  String get adminPageDescDatabase => 'Välimuistin koko ja ylläpito';

  @override
  String get adminDatabaseWarning =>
      'Nämä ovat lisäasetuksia. Jätä ne oletusasetuksiinsa, ellei sinulla ole syytä muuttaa niitä.';

  @override
  String get adminDatabaseCacheSize => 'Tietokannan välimuistin koko (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Paljonko palvelinpitää kutakin tietokantatiedostoa muistissa. Enemmän voi tehdä palvelimesta nopeamman. Tulee voimaan uudelleenkäynnistyksen jälkeen.';

  @override
  String get adminDatabaseOptimize =>
      'Optimoi tietokanta palvelimen sammuttaessa';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Yleensä tämä ei aiheuta mitään, mutta silloin tällöin se suorittaa analyysin, joka auttaa palvelimen kyselyjä. Sammuttaminen voi kestää kauemmin.';

  @override
  String get adminDatabaseAnalysisLimit => 'Analyysin riviraja';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Noin kuinka monta riviä kustakin indeksistä optimointivaihe lukee. Useammat rivit toimivat paremmin, mutta voivat hidastaa sammutuksia.';

  @override
  String get adminDatabaseVacuum =>
      'Tyhjennä tietokanta seuraavalla käynnistyksellä';

  @override
  String get adminDatabaseVacuumHelp =>
      'Rakentaa tietokantatiedoston uudelleen niin, että se vie mahdollisimman vähän tilaa, mikä voi auttaa suorituskyvyssä. Palvelinta ei voi käyttää sen suhteessa eikä se näytä edistymistä, joten älä pakota sitä sulkeutumaan. Se kytkeytyy itsestään takaisin pois päältä kyseisen käynnistyksen jälkeen.';

  @override
  String get adminDrawerCinemaIntros => 'Elokuvateatteri-introt';

  @override
  String get adminPageDescCinemaIntros =>
      'Trailerit ja johdanto-osuudet ennen toistoa';

  @override
  String get adminCinemaIntrosPlayBefore => 'Toista introt ennen';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Lisää uusien ja tulevien elokuvien traileri';

  @override
  String get adminCinemaIntrosOlder => 'Lisää vanhempien elokuvien traileri';

  @override
  String get adminCinemaIntrosLibrary =>
      'Lisää elokuvien traileri kirjastoihini';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Paikalliset trailerit on asetettava.';

  @override
  String get adminCinemaIntrosCount => 'Toistettavien trailerien lukumäärä';

  @override
  String get adminCinemaIntrosParental => 'Älykäs ikärajan valvonta';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Valitsee vain sellaisia trailereita, joiden luokitus on sama tai alempi kuin katsottavan elokuvan luokitus.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Toista introja vain ennen katsomattomia sisältöjä';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Näytä vain sellaisia trailereita, jotka ovat samantyyppisiä kuin parhaillaan katsottava video';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Perustuen yhteisiin genreihin, tunnisteisiin, tuotantoyhtiöihin ja niin edelleen..';

  @override
  String get adminCinemaIntrosCustom => 'Mukautetut introt';

  @override
  String get adminCinemaIntrosCustomPath =>
      'Mukautetut intro-tiedostot -kansio';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Kansio, jossa on videoita. Yksi niistä valitaan satunnaisesti ja se toistetaan mainosten jälkeen.';

  @override
  String get adminCinemaIntrosCodecPath => 'Codec intro kansio';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Videosisältöinen kansio. Sellainen, jonka tiedostonimi vastaa videokoodekkia, äänikoodekkia, ääniprofiilia tai tunnistetta, toistetaan ennen pääelokuvaa.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To ja DLNA-palvelin';

  @override
  String get adminDlnaPlayTo => 'Ota DLNA Play To käyttöön';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby pystyy tunnistamaan verkossasi olevat laitteet ja ohjaamaan niitä etäyhteyden kautta.';

  @override
  String get adminDlnaServer => 'Ota DLNA-palvelin käyttöön';

  @override
  String get adminDlnaServerHelp =>
      'Mahdollistaa palvelimen mediavirran lähettämisen DLNA-laitteisiin.';

  @override
  String get adminDlnaDefaultUser => 'Oletuskäyttäjä';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kenen kirjastot laitteiden näkymässä näkyvät. Laiteprofiili voi ohittaa tämän asetuksen.';

  @override
  String get adminDlnaDebugLog => 'Ota DLNA-virheenkorjauslokitus käyttöön';

  @override
  String get adminDlnaDebugLogHelp =>
      'Tuottaa suuria lokitiedostoja. Ota tämä käyttöön vain vianmäärityksen yhteydessä.';

  @override
  String get adminDrawerCameraUpload => 'Kameran lähetys';

  @override
  String get adminPageDescCameraUpload =>
      'Mihin puhelimista otetut valokuvat tallennetaan';

  @override
  String get adminCameraUploadPath => 'Kameran latauskansio';

  @override
  String get adminCameraUploadPathHelp =>
      'Jätä tyhjäksi käyttääksesi oletuskansiota. Mukautettu kansio on lisättävä myös kirjastoksi.';

  @override
  String get adminCameraUploadSubfolders =>
      'Luo jokaiselle laitteelle oma alikansio';

  @override
  String get adminDrawerConversions => 'Muunnokset';

  @override
  String get adminPageDescConversions =>
      'Muunnetut mediatiedostot ja lataukset';

  @override
  String get adminConversionsTempPath => 'Väliaikaisten tiedostojen kansio';

  @override
  String get adminConversionsTempPathHelp =>
      'Missä tallennusvälineet säilytetään muuntamisen aikana.';

  @override
  String get adminConversionsFullSpeed => 'Muunna täydellä nopeudella';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Muunnokset suoritetaan oletusarvoisesti hitaasti kuormituksen pitämiseksi alhaisena.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Lisenssin tila ja avain';

  @override
  String get adminPremiereActive => 'Premiere on käytössä tällä palvelimella.';

  @override
  String get adminPremiereInactive =>
      'Tällä palvelimella ei ole Premiere-avainta.';

  @override
  String get adminPremiereKeyInvalid =>
      'Avain on määritetty, mutta se ei ole käytössä. Se on ehkä kirjoitettu väärin tai sen voimassaoloaika on päättynyt.';

  @override
  String get adminPremiereCurrentKey => 'nykyinen avain';

  @override
  String get adminPremiereNewKey => 'Uusi avain';

  @override
  String get adminPremiereNewKeyHint =>
      'Liitä avain Emby Premiere -sähköpostistasi.';

  @override
  String get adminPremiereSaveKey => 'Tallenna-näppäin';

  @override
  String get adminPremiereRemoveKey => 'Poista avain';

  @override
  String get adminPremiereKeyRejected =>
      'Emby tallensi avaimen, mutta ei hyväksynyt sitä.';

  @override
  String get adminPremiereLoadFailed => 'Premiere-tilaa ei voitu ladata';

  @override
  String get embyPremiereRequiredTitle => 'Vaatii Emby Premieren';

  @override
  String get embyPremiereRequiredBody =>
      'Tämä edellyttää, että palvelimella on voimassa oleva Emby Premiere -tilaus.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Tämä edellyttää voimassa olevaa Emby Premiere -tilausta. Emby tallentaa asetuksen, mutta ei ota sitä käyttöön, ennen kuin Premiere-tilaus on voimassa.';

  @override
  String get embyPremiereLearnMore => 'Lue lisää';

  @override
  String get embyPremiereSaveAnyway => 'Tallenna silti';

  @override
  String get embyPremiereEnterKey => 'Enter-näppäin';

  @override
  String get adminPremiereNote =>
      'Vaatii Emby Premiere -sovelluksen. Palvelin tallentaa tämän asetuksen, mutta ei ota sitä käyttöön, ennen kuin Premiere on aktiivinen.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name Id';
  }

  @override
  String get adminExternalIdTypePerson => 'Henkilö';

  @override
  String get adminExternalIdTypeArtist => 'Artisti';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumin Artisti';

  @override
  String get adminExternalIdTypeOtherArtist => 'Muu Artisti';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Julkaisuryhmä';

  @override
  String get adminExternalIdTypeBook => 'Kirja';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Laitteistokiihdytys voi olla epävakaa joissakin järjestelmissä. Pidä käyttöjärjestelmä ja näytönohjaimen ajurit ajan tasalla, ja aseta tämä takaisin Ei mitään -asetukselle, jos videon toisto pysähtyy.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Metatietojen asetuksien muutokset koskevat uutta sisältöä. Päivittääksesi olemassa olevaa sisältöä, päivitä se sen tietosivulta tai päivitä kirjasto.';

  @override
  String get adminLibFetcherSettings => 'Fetcher-asetukset';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type:n kuvavaihtoehdot';
  }

  @override
  String get adminLibFetchImages => 'Hae kuvat';

  @override
  String get adminLibMaxBackdrops => 'Kohteen taustakuvien enimmäismäärä';

  @override
  String get adminLibMinBackdropWidth =>
      'Taustakuvan vähimmäisleveys latausta varten';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Box';

  @override
  String get adminImageTypeBoxRear => 'Box (takaisin)';

  @override
  String get adminImageTypeDisc => 'Levy';

  @override
  String get adminImageTypeMenu => 'Valikko';

  @override
  String get adminActivityMediaDetails => 'Median  yksityiskohdat';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'e.g. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Alkuperäinen kieli';

  @override
  String get adminMetadataFieldDateAdded => 'Lisäyspäivä';

  @override
  String get adminMetadataFieldArtists => 'Artisti';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumin esittäjät';

  @override
  String get adminMetadataFieldAlbum => 'Albumi';

  @override
  String get adminMetadataFieldSeriesName => 'Sarjan nimi';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Jakson numero';

  @override
  String get adminMetadataFieldSeasonNumber => 'Kausinumero';

  @override
  String get adminMetadataFieldTrackNumber => 'Kappaleen numero';

  @override
  String get adminMetadataFieldDiscNumber => 'Levyn numero';

  @override
  String get adminMetadataFieldAirTime => 'Air time';

  @override
  String get adminMetadataFieldRuntime => 'Kesto minuutteina';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Syntymäpaikka';

  @override
  String get adminMetadataFieldBirthDate => 'Syntymäpäivä';

  @override
  String get adminMetadataFieldBirthYear => 'Syntymävuosi';

  @override
  String get adminMetadataFieldDeathDate => 'Kuolinpäivä';

  @override
  String get adminMetadataFieldAspectRatio => 'Alkuperäinen kuvasuhde';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'Esitetään ennen kauden alkua';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Esitetään kauden jälkeen';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Esitetään ennen jaksoa';

  @override
  String get adminMetadataNamesHelp =>
      'Erota useat nimet toisistaan puolipisteellä.';

  @override
  String get adminMetadataSectionRatings => 'Arvostelut';

  @override
  String get adminMetadataItemLocked =>
      'Tämän kohteen metatiedot on lukittu. Avaa lukitus ennen kuin tunnistat kohteen.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Kirjoita nimi tai ulkoinen tunniste.';

  @override
  String get adminLibMetadataReaders => 'Metatietojen lukijat';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Vastaavien kohteiden tarjoajat: $type';
  }

  @override
  String get adminLibMediaSegmentProviders =>
      'Mediasegmentin palveluntarjoajat';

  @override
  String get adminLibEnableLibrary => 'Ota kirjasto käyttöön';

  @override
  String get adminLibEnableLibraryHelp =>
      'Kirjaston käytöstä poistaminen piilottaa sen kaikista käyttäjän näkymistä.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Tallenna sanoitukset mediakansioihin';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Käytä mukautettua tunnisteen erottinta';

  @override
  String get adminLibCustomTagDelimiters =>
      'Mukautettu tunnisteen erotinmerkki';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Merkit, joita käsitellään tunnisteita erottavina erottimina.';

  @override
  String get adminLibDelimiterWhitelist =>
      'Erotusmerkkien sallittujen luettelo';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Kohteet, joita ei oteta huomioon tunnisteiden jakamisessa; yksi kohde riviä kohden.';

  @override
  String get adminLibDownloadLanguages => 'Lataa kieliversiot';

  @override
  String get adminLibraryFolderRequired =>
      'Lisää tähän kirjastoon vähintään yksi kansio.';

  @override
  String get adminRenameLibraryWarning =>
      'Kirjaston nimen muuttaminen johtaa sen kaikkien metatietojen menettämiseen. Toimi varovasti.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Poistetaanko kirjasto ”$name”? Levyllä olevia tiedostoja ei poisteta.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Nämä mediatiedostot poistetaan kirjastosta:';

  @override
  String get adminRefreshMode => 'Päivitä-tila';

  @override
  String get adminRefreshModeScan => 'Etsi uusia ja päivitettyjä tiedostoja';

  @override
  String get adminRefreshModeMissing => 'Etsi puuttuvia metatietoja';

  @override
  String get adminReplaceTrickplayImages => 'Korvaa nykyiset trickplay-kuvat';

  @override
  String get adminRefreshDialogHelp =>
      'Metatiedot päivitetään hallintapaneelissa määritettyjen asetusten ja käytössä olevien verkkopalvelujen perusteella.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown ... $total';
  }

  @override
  String get adminLiveTvTabSources => 'Viritimet ja opas';

  @override
  String get adminLiveTvTabRecordings => 'Tallennukset';

  @override
  String get adminLiveTvAddTuner => 'Lisää viritinlaite';

  @override
  String get adminLiveTvEditTuner => 'Muokkaa virityslaitetta';

  @override
  String get adminLiveTvTunerType => 'Viritintyyppi';

  @override
  String get adminLiveTvDetectDevices => 'Tunnista laitteeni';

  @override
  String get adminLiveTvNoNewDevices => 'Uusia laitteita ei löytynyt';

  @override
  String get adminLiveTvDrmNote => 'DRM-suojattuja kanavia ei tuoda.';

  @override
  String get adminLiveTvTunerSaved => 'Viritin tallennettu';

  @override
  String get adminLiveTvDeleteTuner => 'Poista viritinlaite';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Haluatko varmasti poistaa tämän virittimen?';

  @override
  String get adminLiveTvDeleteProvider => 'Poista opaspalveluntarjoaja';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Haluatko varmasti poistaa tämän opaspalveluntarjoajan?';

  @override
  String get adminLiveTvProviderSaved => 'Opaspalvelun tarjoaja tallennettu';

  @override
  String get adminLiveTvAddProvider => 'Lisää palveluntarjoaja';

  @override
  String get adminLiveTvRefreshGuide => 'Päivitä oppaan tiedot';

  @override
  String get adminLiveTvMapChannels => 'Karttakanavat';

  @override
  String get adminLiveTvNoTunerChannels => 'Ei löytyneitä kanavia';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Polku tai URL osoite XMLTV tiedostoon. Palvelin lukee sen ja tarkistaa päivitykset. Olet vastuussa tiedoston luomisesta ja päivittämisestä.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Luo tili osoitteessa $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Kirjaudu sisään';

  @override
  String get adminLiveTvSdLineup => 'Kokoonpano';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Valitse ohjelmatarjonta. Jos luettelossa ei ole yhtään vaihtoehtoa, tarkista käyttäjätunnuksesi, salasanasi ja postinumerosi.';

  @override
  String get adminLiveTvGuideDays =>
      'Ladattavien opastietojen päivien lukumäärä';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Useammat päivät antavat sinun ajoittaa pidemmälle eteenpäin ja nähdä enemmän listauksia, mutta lataus kestää kauemmin. Automaattinen valitsee arvon kanavien määrästä.';

  @override
  String get adminLiveTvRecordingPath => 'Oletus tallennuspolku';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Tallenteiden tallennuspaikka. Jos kenttä on tyhjä, käytetään palvelimen ohjelmatietokansiota.';

  @override
  String get adminLiveTvStartWhenPossible =>
      'Aloita heti, kun se on mahdollista';

  @override
  String get adminLiveTvStopWhenPossible => 'Pysähdy, kun se on mahdollista';

  @override
  String get adminLiveTvMinutesBefore => 'muutama minuutti ennen';

  @override
  String get adminLiveTvMinutesAfter => 'muutaman minuutin kuluttua';

  @override
  String get adminLiveTvSectionGuide => 'Opas tiedot';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Oletustallennusasetukset';

  @override
  String get adminLiveTvSectionMetadata => 'Metatietojen tallentaminen';

  @override
  String adminUserLastActivity(String time) {
    return 'Viimeisin toiminta $time';
  }

  @override
  String get adminCurrentPassword => 'Nykyinen salasana';

  @override
  String get adminChannelAccess => 'Kanavan käyttöoikeus';

  @override
  String get adminDeviceAccess => 'Laitteiden käyttöoikeudet';

  @override
  String get adminDeleteFromAllLibraries => 'Kaikki kirjastot';

  @override
  String get adminUserDisabledBanner =>
      'Tämä käyttäjä on poistettu käytöstä. Poista ”Poistettu käytöstä” -valinta Oikeudet-kohdasta, jotta käyttäjä voi kirjautua sisään uudelleen.';

  @override
  String get adminNewPasswordEmpty => 'Uusi salasana ei saa olla tyhjä';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Aloitusaika on oltava ennen päättymisaikaa';

  @override
  String get adminDashboardAlerts => 'Hälytykset';

  @override
  String get adminSessionGoHome => 'Siirry aloitusnäyttöön';

  @override
  String get adminPlayMethodRemux => 'Uudelleenpakkaus';

  @override
  String get adminPlayMethodDirectStream => 'Suora streamaus';

  @override
  String get adminPlayMethodDirectPlay => 'Suora toisto';

  @override
  String get adminLogLevelTrace => 'Jälki';

  @override
  String get adminLogLevelDebug => 'Virheenkorjaus';

  @override
  String get adminLogLevelInformation => 'Tiedot';

  @override
  String get adminLogLevelWarning => 'Varoitus';

  @override
  String get adminLogLevelError => 'Virhe';

  @override
  String get adminLogLevelCritical => 'Kriittinen';

  @override
  String get adminLogLevelNone => 'Ei mitään';

  @override
  String get adminActivityAllUsers => 'Kaikki käyttäjät';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Viimeisin ajo $time, kesto $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Epäonnistui';

  @override
  String get adminTaskResultCancelled => 'Peruutettu';

  @override
  String get adminTaskResultAborted =>
      'Keskeytetty palvelimen sammutuksen vuoksi';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Poista tehtävän laukaisija';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Haluatko varmasti poistaa tämän tehtävän laukaisijan?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Joka $minutes minuuttia';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Joka $hours tunti';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuuttia';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours tuntia';
  }

  @override
  String get adminTimeLimitHours => 'Aikaraja (tuntia)';

  @override
  String get adminTranscodingDecodingFor =>
      'Ota laitteistopohjainen dekoodaus käyttöön seuraaville';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Suurin säikeiden määrä, jota transkoodaus voi käyttää. Vähemmän säikeitä vähentää prosessorin käyttöä, mutta saattaa olla liian hidas sujuvaan toistoon.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-polku';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg, jota palvelin käyttää. Se määritetään palvelimella, ei täällä.';

  @override
  String get adminTranscodingAudioSeek => 'Äänen hakustrategia';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Miten palvelin käsittelee ääntä, kun siirryt HLS-virrassa eteenpäin tai taaksepäin.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Leikkaa kopioitu äänitiedosto';

  @override
  String get adminTranscodingTranscodeAudio => 'Äänen transkoodaus';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Äänikirjan jatkamisen vähimmäiskesto (minuuttia)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Ennen tätä ajankohtaa keskeytetyt äänikirjat lasketaan kuuntelemattomiksi.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Äänikirjan jäljellä olevat minuutit jatkamista varten';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Äänikirjat, joiden kuuntelu keskeytetään, kun jäljellä on vähemmän kuin tämä määrä minuutteja, lasketaan kuunnelluiksi.';

  @override
  String get adminBrandingSplashSection => 'Alkukuva';

  @override
  String get adminBrandingSectionWebClient => 'Verkkosovellus';

  @override
  String get adminBrandingSplashSizeHint =>
      'Mukautettujen kuvien kuvasuhteen tulee olla 16x9 ja vähimmäiskoko 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Palvelimen osoiteasetukset';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-asetukset';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Etäkäyttöasetukset';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokollat';

  @override
  String get adminNetworkingSectionDiscovery => 'Verkon tunnistus';

  @override
  String get adminNetworkingSectionFirewall =>
      'Palomuurin ja välityspalvelimen asetukset';

  @override
  String get adminNetworkingLocalHttpPort => 'Paikallinen HTTP-portin numero';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP-palvelimen TCP-portin numero.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Kuuntele HTTPS-porttia. Jotta tämä tulisi voimaan, on myös määritettävä kelvollinen varmenne.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Paikallinen HTTPS-portin numero';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS-palvelimen TCP-portin numero.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Lisää alihakemiston palvelimen URL-osoitteeseen, esimerkiksi https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Liitä paikalliseen verkko-osoitteeseen';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Ylikirjoittaa HTTP palvelimen paikallisen IP osoitteen. Jätä tyhjäksi sitoaaksesi kaikkiin osoitteisiin. Muutos vaatii uudelleenkäynnistyksen.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP osoitteet tai IP/verkkopeite merkinnät verkoille, joita kohdellaan paikallisina kaistanleveyden ja etäkäytön rajoitusten osalta. Jätä tyhjäksi kohdellaksesi kaikkia RFC1918 osoitteita paikallisina.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP osoitteet tai välityspalvelimien isäntänimet tämän palvelimen edessä. Tarvitaan X-Forwarded-For otsikoiden lukemiseen. Muutos vaatii uudelleenkäynnistyksen.';

  @override
  String get adminNetworkingCustomCertPath => 'Mukautetun SSL-varmenteen polku';

  @override
  String get adminNetworkingCertPathHelp =>
      'Polku PKCS #12 -tiedostoon, joka sisältää varmenteen ja yksityisen avaimen, TLS:ää varten mukautetulla verkkotunnuksella.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Syötä salasana, jos varmenteesi sitä vaatii.';

  @override
  String get adminNetworkingAllowRemote =>
      'Salli etäyhteydet tähän palvelimeen';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kun toiminto on pois päältä, kaikki etäyhteydet estetään.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Etäverkkojen IP-osoitteet tai IP-osoite/verkon peite -merkinnät. Jätä kenttä tyhjäksi, jos haluat sallia kaikki etäosoitteet.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Etä-IP-osoitteen suodatustila';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Julkinen portti on liitetty paikalliseen HTTP-porttiin.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Julkinen portti on liitetty paikalliseen HTTPS-porttiin.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Ota automaattinen tunnistus käyttöön';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Sovellukset löytävät tämän palvelimen UDP-portista 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Käytä samaa julkaistua palvelimen URI-osoitetta sekä sisäisessä että ulkoisessa käytössä';

  @override
  String get adminNetworkingPublishedUri => 'Julkaistu palvelimen URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Korvaa palvelimen antaman URI-osoitteen käyttöliittymän tai asiakkaan IP-osoitteen perusteella.';

  @override
  String get adminNetworkingInternalUri => 'Sisäinen URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Julkaistu palvelimen URI sisäistä käyttöä varten.';

  @override
  String get adminNetworkingExternalUri => 'Ulkoinen URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Julkaistu palvelimen URI ulkoista käyttöä varten.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Muut julkaistut URI:t';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Yhden aliverkon tai rajapinnan URI-tunnisteet, jotka kirjoitetaan muodossa subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Luo ja palauta palvelimesi tilannekuvia. Niihin voi sisältyä tietokanta, metatiedot, tekstitykset ja trickplay-kuvat.';

  @override
  String get adminBackupDisclaimer =>
      'Kirjastosi koosta riippuen varmuuskopiointi voi kestää jonkin aikaa.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Aikataulun mukaiset tehtävät ovat käynnissä';

  @override
  String get adminBackupTasksWarning =>
      'Keskeytä nämä tehtävät tai odota, että ne päättyvät, ennen kuin luot varmuuskopion.';

  @override
  String get adminBackupArchiveNotFound =>
      'Palvelin ei löytänyt tätä varmuuskopioarkistoa';

  @override
  String get adminRestoreInProgress => 'Palautus on käynnissä';

  @override
  String get adminRestoreWaitingForServer =>
      'Odotetaan, että palvelin palaa käyttöön.';

  @override
  String get adminRestoreSucceeded => 'Palautus on valmis';

  @override
  String get adminLogWatch => 'Katso';

  @override
  String get adminLogStopWatching => 'Lopeta katsominen';

  @override
  String get adminPluginInstallConfirmTitle => 'Vahvista laajennuksen asennus';

  @override
  String get adminPluginInstallDisclaimer =>
      'Kolmannen osapuolen liitännäisen asentamiseen liittyy riskejä. Se saattaa sisältää epävakaa tai haitallista koodia, ja se voi muuttua milloin tahansa. Asenna liitännäisiä vain tekijöiltä, joihin luotat, ja tiedä mitä ne voivat tehdä, kuten kysellä ulkoisia palveluja, hidastaa kirjastojen tarkistuksia tai lisätä taustatyötä.';

  @override
  String get adminGroupOverview => 'Yleiskatsaus';

  @override
  String get adminGroupLibrary => 'Kirjasto';

  @override
  String get adminGroupPlayback => 'Toisto';

  @override
  String get adminGroupPeople => 'Ihmiset';

  @override
  String get adminGroupSystem => 'Järjestelmä';

  @override
  String get adminAreasLabel => 'Hallinta-alueet';

  @override
  String get adminPagesLabel => 'Sivut';

  @override
  String get adminPageDescDashboard =>
      'Palvelimen tila, istunnot ja viimeaikainen toiminta';

  @override
  String get adminPageDescAnalytics =>
      'Kirjastojen koot, koodekit ja tiedostomuodot';

  @override
  String get adminPageDescActivity => 'Kaikki, mitä palvelimella tapahtui';

  @override
  String get adminPageDescTasks =>
      'Skannaukset, puhdistukset ja niiden laukaisijat';

  @override
  String get adminPageDescLibraries =>
      'Kansiot, skannerit ja metatietojen hakutyökalut';

  @override
  String get adminPageDescDisplay => 'Miten kirjastot esittäytyvät käyttäjille';

  @override
  String get adminPageDescMetadata => 'Oletuskieli, maa ja kuvat';

  @override
  String get adminPageDescNfo =>
      'Kodi NFO-tiedostojen lukeminen ja tallentaminen';

  @override
  String get adminPageDescLiveTv => 'Viritimet, ohjelmatiedot ja tallenteet';

  @override
  String get adminPageDescTranscoding =>
      'Laitteistokiihdytys, kooderit, sävykartoitus';

  @override
  String get adminPageDescResume =>
      'Milloin kohteet katsotaan aloitetuiksi tai pelatuiksi';

  @override
  String get adminPageDescStreaming => 'Etäyhteyden bittinopeuden rajoitus';

  @override
  String get adminPageDescTrickplay => 'Hae esikatselupikkukuvia';

  @override
  String get adminPageDescUsers =>
      'Tilit, käyttöoikeudet ja vanhempien valvonta';

  @override
  String get adminPageDescDevices => 'Kirjautuneet laitteet ja niiden nimet';

  @override
  String get adminPageDescApiKeys => 'Sovellusten ja skriptien avaimet';

  @override
  String get adminPageDescSettings =>
      'Palvelimen nimi, kieli, polut, suorituskyky';

  @override
  String get adminPageDescBranding =>
      'Kirjautumisviesti, mukautettu CSS, aloitusnäyttö';

  @override
  String get adminPageDescNetworking =>
      'Portit, HTTPS, lähiverkko ja etäkäyttö';

  @override
  String get adminPageDescPlugins => 'Asennetut laajennukset ja luettelo';

  @override
  String get adminPageDescRepositories => 'Mistä laajennukset ovat peräisin';

  @override
  String get adminPageDescBackups =>
      'Palvelimen varmuuskopioiden luominen ja palauttaminen';

  @override
  String get adminPageDescLogs => 'Palvelimen lokitiedostot';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Hae $count asetusta';
  }

  @override
  String get adminSearchNoResults => 'Asetuksia ei löytynyt';

  @override
  String get adminSearchClear => 'Tyhjennä haku';

  @override
  String get adminUnsavedChanges => 'Tallentamattomat muutokset';

  @override
  String get adminDiscard => 'Hylkää';

  @override
  String get adminLeaveTitle => 'Hylätäänkö tallentamattomat muutokset?';

  @override
  String get adminLeaveMessage =>
      'Tämän sivun muutoksia ei ole vielä tallennettu.';

  @override
  String get adminKeepEditing => 'Jatka muokkaamista';

  @override
  String get adminDashboardLoadFailed => 'Koontinäyttöä ei voitu ladata';

  @override
  String get adminMediaOverview => 'Median yleiskatsaus';

  @override
  String get adminMediaTotalsError =>
      'Palvelimen mediakokonaisuuksia ei voitu ladata.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Katsaus, kuinka paljon sisältöä tällä palvelimella on.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Lisäosien päivitykset saatavilla: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Uudelleenkäynnistystä vaativat laajennukset: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Epäonnistuneet ajoitetut tehtävät: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Median jakelu';

  @override
  String get analyticsVideoCodecs => 'Videokoodekit';

  @override
  String get analyticsAudioCodecs => 'Äänikoodekit';

  @override
  String get analyticsContainers => 'Säiliöt';

  @override
  String get analyticsTopGenres => 'Suosituimmat Genret';

  @override
  String get analyticsReleaseYears => 'Julkaisuvuodet';

  @override
  String get analyticsContentRatings => 'Sisällön luokitukset';

  @override
  String get analyticsRuntimeBuckets => 'Ajonaikaiset kauhat';

  @override
  String get analyticsFileFormats => 'Tiedostomuodot';

  @override
  String get analyticsNoData => 'Tietoja ei ole saatavilla.';

  @override
  String get adminServerInfo => 'Palvelimen tiedot';

  @override
  String get adminRestartPending => 'Uudelleenkäynnistys Odottaa';

  @override
  String get adminServerPaths => 'Palvelinpolut';

  @override
  String get adminServerActions => 'Palvelimen toiminnot';

  @override
  String get adminRestartServer => 'Käynnistä palvelin uudelleen';

  @override
  String get adminShutdownServer => 'Sammuta palvelin';

  @override
  String get adminLibraryScanStarted => 'Kirjaston skannaus aloitettu';

  @override
  String errorGeneric(String error) {
    return 'Virhe: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Palvelimen uudelleenkäynnistys käynnissä';

  @override
  String get adminServerRebootMessage =>
      'Palvelimen uudelleenkäynnistys käynnissä, käynnistä Moonfin uudelleen';

  @override
  String get adminActiveSessions => 'Aktiiviset istunnot';

  @override
  String get adminSessionsLoadFailed => 'Istuntojen lataaminen epäonnistui';

  @override
  String get adminNoActiveSessions => 'Ei aktiivisia istuntoja';

  @override
  String get adminRecentActivity => 'Viimeaikainen toiminta';

  @override
  String get adminNoRecentActivity => 'Ei viimeaikaista toimintaa';

  @override
  String adminCommandFailed(String error) {
    return 'Komento epäonnistui: $error';
  }

  @override
  String get adminSendMessage => 'Lähetä Viesti';

  @override
  String get adminMessageTextHint => 'Viestin teksti';

  @override
  String get adminSetVolume => 'Aseta äänenvoimakkuus';

  @override
  String get sessionPrev => 'Ed';

  @override
  String get sessionRewind => 'Kelaa taaksepäin';

  @override
  String get sessionForward => 'Eteenpäin';

  @override
  String get sessionNext => 'Seuraava';

  @override
  String get sessionVolumeDown => 'Ääni –';

  @override
  String get sessionVolumeUp => 'Ääni +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Nyt esityksessä';

  @override
  String get volume => 'Äänenvoimakkuus';

  @override
  String get actions => 'Toiminnot';

  @override
  String get videoCodec => 'Videokoodekki';

  @override
  String get audioCodec => 'Äänikoodekki';

  @override
  String get hwAccel => 'Laitteistokiihdytys';

  @override
  String get completion => 'Valmistuminen';

  @override
  String get adminClearDates => 'Selkeät päivämäärät';

  @override
  String get adminActivitySeverityAll => 'Kaikki vakavuusasteet';

  @override
  String get adminActivityDateRange => 'Aikaväli';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Toimintalokin lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ei aktiviteettimerkintöjä';

  @override
  String get adminEditDeviceName => 'Muokkaa laitteen nimeä';

  @override
  String get adminCustomName => 'Mukautettu nimi';

  @override
  String get adminDeviceNameUpdated => 'Laitteen nimi päivitetty';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Laitteen päivittäminen epäonnistui: $error';
  }

  @override
  String get adminDeleteDevice => 'Poista laite';

  @override
  String get adminDeviceDeleted => 'Laite poistettu';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Laitteen poistaminen epäonnistui: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Poistetaanko laite \"$name\"? Käyttäjän on kirjauduttava tällä laitteella uudelleen sisään.';
  }

  @override
  String get adminDeleteAllDevices => 'Poista kaikki laitteet';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Poistetaanko $count laitetta? Kyseisten käyttäjien on kirjauduttava uudelleen sisään. Nykyinen laitteesi ei muutu.';
  }

  @override
  String get adminDevicesDeletedAll => 'Laitteet poistettu';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Osa laitteista poistettiin, $count laitetta ei voitu poistaa.';
  }

  @override
  String get adminDevicesLoadFailed => 'Laitteiden lataaminen epäonnistui';

  @override
  String get adminSearchDevices => 'Etsi laitteita';

  @override
  String get adminThisDevice => 'This Device';

  @override
  String get adminEditName => 'Muokkaa nimeä';

  @override
  String get adminLibrariesLoadFailed => 'Kirjastojen lataaminen epäonnistui';

  @override
  String get adminNoLibraries => 'Ei määritettyjä kirjastoja';

  @override
  String get adminScanAllLibraries => 'Skannaa kaikki kirjastot';

  @override
  String get adminAddLibrary => 'Lisää kirjasto';

  @override
  String adminScanFailed(String error) {
    return 'Skannauksen aloittaminen epäonnistui: $error';
  }

  @override
  String get adminRenameLibrary => 'Nimeä kirjasto uudelleen';

  @override
  String get adminNewName => 'Uusi nimi';

  @override
  String adminLibraryRenamed(String name) {
    return 'Kirjasto nimettiin uudelleen muotoon $name';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Uudelleennimeäminen epäonnistui: $error';
  }

  @override
  String get adminDeleteLibrary => 'Poista kirjasto';

  @override
  String adminLibraryDeleted(String name) {
    return 'Kirjasto \"$name\" poistettu';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kirjaston poistaminen epäonnistui: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Polun lisääminen epäonnistui: $error';
  }

  @override
  String get adminRemovePath => 'Poista polku';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Poistetaanko \"$path\" tästä kirjastosta?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Polun poistaminen epäonnistui: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kirjaston lataaminen epäonnistui';

  @override
  String get adminNoMediaPaths => 'Mediapolkuja ei ole määritetty';

  @override
  String get adminAddPath => 'Lisää polku';

  @override
  String get adminBrowseFilesystem => 'Selaa palvelimen tiedostojärjestelmää:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Ensisijainen metatietojen kieli';

  @override
  String get adminMetadataLanguageHint => 'esim. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metatietojen maakoodi';

  @override
  String get adminMetadataCountryHint => 'esim. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Polut';

  @override
  String get adminLibraryTabOptions => 'Asetukset';

  @override
  String get adminLibraryTabDownloaders => 'Lataajat';

  @override
  String get adminLibMetadataSavers => 'Metatietojen tallentajat';

  @override
  String get adminLibSubtitleDownloaders => 'Tekstitysten lataajat';

  @override
  String get adminLibLyricDownloaders => 'Sanoitusten lataajat';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metatietojen lataajat: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Kuvien hakijat: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Tämä palvelin ei tarjoa lataajia tälle kirjastotyypille.';

  @override
  String get adminLibrarySectionGeneral => 'Yleiset';

  @override
  String get adminLibrarySectionMetadata => 'Metatiedot';

  @override
  String get adminLibrarySectionEmbedded => 'Upotetut tiedot';

  @override
  String get adminLibrarySectionSubtitles => 'Tekstitykset';

  @override
  String get adminLibrarySectionImages => 'Kuvat';

  @override
  String get adminLibrarySectionSeries => 'Sarjat';

  @override
  String get adminLibrarySectionMusic => 'Musiikki';

  @override
  String get adminLibrarySectionMovies => 'Elokuvat';

  @override
  String get adminLibRealtimeMonitor => 'Ota reaaliaikainen valvonta käyttöön';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tunnista tiedostomuutokset ja käsittele ne automaattisesti.';

  @override
  String get adminLibEnablePhotos => 'Näytä valokuvat';

  @override
  String get adminLibSaveLocalMetadata => 'Tallenna kuvat mediakansioihin';

  @override
  String get adminLibRefreshInterval => 'Metatietojen automaattinen päivitys';

  @override
  String get adminLibRefreshNever => 'Ei koskaan';

  @override
  String get adminLibDefault => 'Oletus';

  @override
  String get adminLibDisplayTitle => 'Näyttö';

  @override
  String get adminLibDisplaySection => 'Kirjaston näyttö';

  @override
  String get adminLibFolderView =>
      'Näytä kansionäkymä tavallisille mediakansioille';

  @override
  String get adminLibSpecialsInSeasons =>
      'Näytä erikoisjaksot niiden esityskausien sisällä';

  @override
  String get adminLibGroupMovies => 'Ryhmittele elokuvat kokoelmiin';

  @override
  String get adminLibGroupShows => 'Ryhmittele sarjat kokoelmiin';

  @override
  String get adminLibExternalSuggestions =>
      'Näytä ulkoista sisältöä ehdotuksissa';

  @override
  String get adminLibDateAddedSection => 'Lisäyspäivän toiminta';

  @override
  String get adminLibDateAddedLabel => 'Käytä lisäyspäivänä';

  @override
  String get adminLibDateAddedImport => 'Kirjastoon skannauksen päivämäärä';

  @override
  String get adminLibDateAddedFile => 'Tiedoston luontipäivämäärä';

  @override
  String get adminLibMetadataTitle => 'Metatiedot ja kuvat';

  @override
  String get adminLibMetadataLangSection => 'Ensisijainen metatietojen kieli';

  @override
  String get adminLibChaptersSection => 'Luvut';

  @override
  String get adminLibDummyChapterDuration => 'Valeluvun kesto (sekunteina)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Lukujen pituus medialle, jolla ei ole omia lukuja. Poista käytöstä arvolla 0.';

  @override
  String get adminLibChapterImageResolution => 'Lukukuvien tarkkuus';

  @override
  String get adminLibNfoTitle => 'NFO asetukset';

  @override
  String get adminLibNfoHelp =>
      'NFO metatiedot ovat yhteensopivia Kodin ja vastaavien sovellusten kanssa. Asetukset koskevat kaikkia kirjastoja, jotka tallentavat NFO metatietoja.';

  @override
  String get adminLibKodiUser =>
      'Käyttäjä, jonka katselutiedot tallennetaan NFO tiedostoihin';

  @override
  String get adminLibSaveImagePaths => 'Tallenna kuvapolut NFO tiedostoihin';

  @override
  String get adminLibPathSubstitution =>
      'Ota polkujen korvaus käyttöön NFO kuvapoluille';

  @override
  String get adminLibExtraThumbs =>
      'Kopioi extrafanart kuvat extrathumbs kansioon';

  @override
  String get adminLibNone => 'Ei mitään';

  @override
  String adminLibRefreshDays(int days) {
    return '$days päivää';
  }

  @override
  String get adminLibEmbeddedTitles => 'Käytä upotettuja nimikkeitä';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Käytä upotettuja nimikkeitä lisämateriaalille';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Käytä upotettuja jaksotietoja';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Salli upotetut tekstitykset';

  @override
  String get adminLibEmbeddedAllowAll => 'Salli kaikki';

  @override
  String get adminLibEmbeddedAllowText => 'Vain teksti';

  @override
  String get adminLibEmbeddedAllowImage => 'Vain kuva';

  @override
  String get adminLibEmbeddedAllowNone => 'Ei mitään';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Ohita lataus, jos upotetut tekstitykset ovat olemassa';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Ohita lataus, jos ääniraita vastaa latauskieltä';

  @override
  String get adminLibRequirePerfectMatch => 'Vaadi täydellinen tekstitysosuma';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Tallenna tekstitykset mediakansioihin';

  @override
  String get adminLibChapterImageExtraction => 'Pura lukukuvat';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Pura lukukuvat kirjastoskannauksen aikana';

  @override
  String get adminLibTrickplayExtraction =>
      'Ota Trickplay kuvien purku käyttöön';

  @override
  String get adminLibTrickplayDuringScan =>
      'Pura Trickplay kuvat kirjastoskannauksen aikana';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Tallenna Trickplay kuvat mediakansioihin';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Yhdistä automaattisesti sarjat, jotka on jaettu useaan kansioon';

  @override
  String get adminLibSeasonZeroName => 'Kauden nolla näyttönimi';

  @override
  String get adminLibLufsScan =>
      'Ota LUFS skannaus käyttöön äänen normalisointia varten';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Suosi epästandardia artistitunnistetta';

  @override
  String get adminLibAutoAddToCollection =>
      'Lisää elokuvat kokoelmiin automaattisesti';

  @override
  String get adminLibraryNameRequired => 'Kirjaston nimi on pakollinen';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kirjaston luominen epäonnistui: $error';
  }

  @override
  String get adminLibraryName => 'Kirjaston nimi';

  @override
  String get adminSelectedPaths => 'Valitut polut:';

  @override
  String get adminCreateLibrary => 'Luo kirjasto';

  @override
  String get paths => 'Polut:';

  @override
  String get adminDisableUser => 'Poista käyttäjä käytöstä';

  @override
  String get adminEnableUser => 'Ota käyttäjä käyttöön';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Poistetaanko $name käytöstä? He eivät voi kirjautua sisään.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Otetaanko $name käyttöön? He voivat kirjautua sisään uudelleen.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Käyttäjä \"$name\" poistettu käytöstä';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Käyttäjä \"$name\" käytössä';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Käyttäjäkäytännön päivitys epäonnistui: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Käyttäjien lataaminen epäonnistui';

  @override
  String get adminSearchUsers => 'Etsi käyttäjiä';

  @override
  String get adminEditUser => 'Muokkaa käyttäjää';

  @override
  String get adminAddUser => 'Lisää käyttäjä';

  @override
  String adminUserCreateFailed(String error) {
    return 'Käyttäjän luominen epäonnistui: $error';
  }

  @override
  String get adminCreateUser => 'Luo käyttäjä';

  @override
  String get adminPasswordOptional => 'Salasana (valinnainen)';

  @override
  String get adminUsernameRequired => 'Käyttäjätunnus ei voi olla tyhjä';

  @override
  String adminSaveFailed(String error) {
    return 'Tallennus epäonnistui: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Salasanat eivät täsmää';

  @override
  String adminFailed(String error) {
    return 'Epäonnistui: $error';
  }

  @override
  String get adminUserLoadFailed => 'Käyttäjän lataaminen epäonnistui';

  @override
  String get adminDeleteUser => 'Poista käyttäjä';

  @override
  String get admin => 'Hallinta';

  @override
  String get adminFullAccessWarning =>
      'Järjestelmänvalvojilla on täydellinen pääsy palvelimeen. Myönnä varoen.';

  @override
  String get administrator => 'Järjestelmänvalvoja';

  @override
  String get adminHiddenUser => 'Piilotettu käyttäjä';

  @override
  String get adminAllowMediaPlayback => 'Salli median toisto';

  @override
  String get adminAllowAudioTranscoding => 'Salli äänen transkoodaus';

  @override
  String get adminAllowVideoTranscoding => 'Salli videon transkoodaus';

  @override
  String get adminAllowRemuxing => 'Salli sekoittaminen';

  @override
  String get adminForceRemoteTranscoding => 'Pakota etälähteen transkoodaus';

  @override
  String get adminAllowContentDownloading => 'Salli sisällön lataaminen';

  @override
  String get adminAllowPublicSharing => 'Salli julkinen jakaminen';

  @override
  String get adminAllowRemoteControl => 'Salli muiden käyttäjien kauko ohjaus';

  @override
  String get adminAllowSharedDeviceControl => 'Salli jaettu laitehallinta';

  @override
  String get adminAllowRemoteAccess => 'Salli etäkäyttö';

  @override
  String get adminLeaveEmptyNoLimit => 'Jätä tyhjäksi ilman rajoituksia';

  @override
  String get adminMaxActiveSessions => 'Aktiivisten istuntojen enimmäismäärä';

  @override
  String get adminAllowLiveTvAccess => 'Salli suoran television käyttö';

  @override
  String get adminAllowLiveTvManagement => 'Salli live TV:n hallinta';

  @override
  String get adminAllowCollectionManagement => 'Salli kokoelman hallinta';

  @override
  String get adminAllowSubtitleManagement => 'Salli tekstityksen hallinta';

  @override
  String get adminAllowLyricManagement => 'Salli sanoituksen hallinta';

  @override
  String get adminEnableAllLibraryAccess => 'Salli pääsy kaikkiin kirjastoihin';

  @override
  String get adminChangePassword => 'Vaihda salasana';

  @override
  String get adminNewPassword => 'Uusi salasana';

  @override
  String get adminConfirmPassword => 'Vahvista salasana';

  @override
  String get adminSetPassword => 'Aseta salasana';

  @override
  String get adminResetPassword => 'Palauta salasana';

  @override
  String get adminPasswordReset => 'Salasanan palautus';

  @override
  String get adminPasswordUpdated => 'Salasana päivitetty';

  @override
  String get adminUserSettings => 'Käyttäjäasetukset';

  @override
  String get adminLibraryAccess => 'Kirjaston pääsy';

  @override
  String get adminEnableAllDevices => 'Salli pääsy kaikkiin laitteisiin';

  @override
  String get adminEnableAllChannels => 'Salli pääsy kaikille kanaville';

  @override
  String get adminParentalControl => 'Lapsilukko';

  @override
  String get adminMaxParentalRating => 'Suurin sallittu ikäraja';

  @override
  String get adminMaxParentalRatingHint =>
      'Tätä korkeamman ikärajan sisältö piilotetaan tältä käyttäjältä.';

  @override
  String get adminParentalRatingNone => 'Ei mitään';

  @override
  String get adminBlockUnratedItems =>
      'Estä kohteet, joiden ikärajatieto puuttuu tai on tuntematon';

  @override
  String get adminUnratedBook => 'Kirjat';

  @override
  String get adminUnratedChannelContent => 'Kanavat';

  @override
  String get adminUnratedLiveTvChannel => 'Live TV';

  @override
  String get adminUnratedMovie => 'Elokuvat';

  @override
  String get adminUnratedMusic => 'Musiikki';

  @override
  String get adminUnratedTrailer => 'Trailerit';

  @override
  String get adminUnratedSeries => 'Sarjat';

  @override
  String get adminAccessSchedules => 'Käyttöaikataulut';

  @override
  String get adminAccessSchedulesHint =>
      'Salli käyttö vain alla määritettyinä aikoina. Ilman aikataulua käyttö on sallittu koko päivän.';

  @override
  String get adminAddSchedule => 'Lisää aikataulu';

  @override
  String get adminScheduleDay => 'Päivä';

  @override
  String get adminScheduleStart => 'Alkaa';

  @override
  String get adminScheduleEnd => 'Päättyy';

  @override
  String get adminDayEveryday => 'Joka päivä';

  @override
  String get adminDayWeekday => 'Arkipäivä';

  @override
  String get adminDayWeekend => 'Viikonloppu';

  @override
  String get adminDaySunday => 'Sunnuntai';

  @override
  String get adminDayMonday => 'Maanantai';

  @override
  String get adminDayTuesday => 'Tiistai';

  @override
  String get adminDayWednesday => 'Keskiviikko';

  @override
  String get adminDayThursday => 'Torstai';

  @override
  String get adminDayFriday => 'Perjantai';

  @override
  String get adminDaySaturday => 'Lauantai';

  @override
  String get adminAllowedTags => 'Sallitut tunnisteet';

  @override
  String get adminAllowedTagsHint =>
      'Vain näillä tunnisteilla merkitty sisältö näytetään. Jätä tyhjäksi salliaksesi kaiken.';

  @override
  String get adminBlockedTags => 'Estetyt tunnisteet';

  @override
  String get adminBlockedTagsHint =>
      'Näillä tunnisteilla merkitty sisältö piilotetaan tältä käyttäjältä.';

  @override
  String get adminAddTag => 'Lisää tunniste';

  @override
  String get adminAuthProvider => 'Todennuksen tarjoaja';

  @override
  String get adminPasswordResetProvider => 'Salasanan palautuksen tarjoaja';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Epäonnistuneiden kirjautumisyritysten enimmäismäärä ennen lukitusta';

  @override
  String get adminLoginAttemptsHint =>
      'Käytä oletusta arvolla 0 tai poista lukitus käytöstä arvolla -1.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay käyttöoikeus';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Salli ryhmien luominen ja niihin liittyminen';

  @override
  String get adminSyncPlayJoin => 'Salli ryhmiin liittyminen';

  @override
  String get adminSyncPlayNone => 'Ei käyttöoikeutta';

  @override
  String get adminContentDeletionFolders =>
      'Salli sisällön poistaminen kansioista';

  @override
  String get adminResetPasswordWarning =>
      'Tämä poistaa salasanan. Käyttäjä voi kirjautua sisään ilman salasanaa.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Palvelin palautti HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Haluatko varmasti poistaa $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Käyttäjä \"$name\" poistettu';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Käyttäjän poistaminen epäonnistui: $error';
  }

  @override
  String get adminCreateApiKey => 'Luo API avain';

  @override
  String get adminAppName => 'Sovelluksen nimi';

  @override
  String get adminApiKeyCreated => 'API avain luotu';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Avain luotu onnistuneesti. Palvelin ei palauttanut merkkiä. Tarkista palvelimen API avaimet.';

  @override
  String get adminKeyCopied => 'Avain kopioitu leikepöydälle';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Avaimen luominen epäonnistui: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Palvelimen vastauksesta puuttuu avaintunnus';

  @override
  String get adminRevokeApiKey => 'Peruuta API avain';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Perutaanko avain kohteelle $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API avain peruutettu';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Avaimen peruuttaminen epäonnistui: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API avaimien lataaminen epäonnistui';

  @override
  String get adminApiKeysTitle => 'API avaimet';

  @override
  String get adminCreateKey => 'Luo avain';

  @override
  String get adminNoApiKeys => 'API avaimia ei löytynyt';

  @override
  String get adminUnknownApp => 'Tuntematon sovellus';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tunnus: $token\\nLuotu: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Luo varmuuskopio';

  @override
  String get adminBackupDatabase => 'Tietokanta';

  @override
  String get adminBackupDatabaseAlways => 'Aina mukana';

  @override
  String get adminBackupMetadata => 'Metatiedot';

  @override
  String get adminBackupSubtitles => 'Tekstitykset';

  @override
  String get adminBackupTrickplay => 'Trickplay kuvat';

  @override
  String get adminCreatingBackup => 'Luodaan varmuuskopiota...';

  @override
  String get adminBackupCreated => 'Varmuuskopion luominen onnistui';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Varmuuskopion luominen epäonnistui: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Palvelimen vastauksesta puuttuu varmuuskopiopolku';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesti: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Luettelon lataaminen epäonnistui: $error';
  }

  @override
  String get adminConfirmRestore => 'Vahvista palautus';

  @override
  String get adminRestoringBackup => 'Palautetaan varmuuskopiota...';

  @override
  String adminRestoreFailed(String error) {
    return 'Varmuuskopion palauttaminen epäonnistui: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Varmuuskopioiden lataaminen epäonnistui';

  @override
  String get adminCreateBackup => 'Luo varmuuskopio';

  @override
  String get adminNoBackups => 'Varmuuskopioita ei löytynyt';

  @override
  String get adminViewDetails => 'Näytä tiedot';

  @override
  String get restore => 'Palauttaa';

  @override
  String get adminLogsLoadFailed => 'Palvelinlokien lataaminen epäonnistui';

  @override
  String get adminNoLogFiles => 'Lokitiedostoja ei löytynyt';

  @override
  String get adminLogCopied => 'Loki kopioitu leikepöydälle';

  @override
  String get adminSaveLogFile => 'Tallenna lokitiedosto';

  @override
  String adminSavedTo(String path) {
    return 'Tallennettu kohteeseen $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Tiedoston tallennus epäonnistui: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName lataus epäonnistui';
  }

  @override
  String get adminSearchInLog => 'Hae lokista';

  @override
  String get adminNoMatchingLines => 'Ei vastaavia rivejä';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Tehtävien lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ajastettuja tehtäviä ei löytynyt';

  @override
  String get adminNoTasksMatchFilter =>
      'Yksikään tehtävä ei vastaa nykyistä suodatinta';

  @override
  String adminTaskStartFailed(String error) {
    return 'Tehtävän aloitus epäonnistui: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Tehtävän pysäyttäminen epäonnistui: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Tehtävän lataaminen epäonnistui: $error';
  }

  @override
  String get adminRunNow => 'Suorita nyt';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Liipaisimen poistaminen epäonnistui: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Liipaisimen lisääminen epäonnistui: $error';
  }

  @override
  String get adminLastExecution => 'Viimeisin Suoritus';

  @override
  String get adminTriggers => 'Ajastimet';

  @override
  String get adminAddTrigger => 'Lisää triggeri';

  @override
  String get adminNoTriggers => 'Liipaimia ei ole määritetty';

  @override
  String get adminTriggerType => 'Liipaisimen tyyppi';

  @override
  String get adminNoLimit => 'Ei rajaa';

  @override
  String adminHours(String hours) {
    return '$hours tunti(a)';
  }

  @override
  String get adminDayOfWeek => 'Viikon päivä';

  @override
  String get adminSearchPlugins => 'Hae laajennuksia...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Liitännäisen vaihto epäonnistui: $error';
  }

  @override
  String get adminUninstallPlugin => 'Poista laajennus';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Haluatko varmasti poistaa \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Laajennuksen poistaminen epäonnistui: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paketin asennus epäonnistui: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Päivityksen asentaminen epäonnistui: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Laajennusten lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Mikään laajennus ei vastaa hakuasi';

  @override
  String get adminNoPluginsInstalled => 'Laajennuksia ei ole asennettu';

  @override
  String adminInstallUpdate(String version) {
    return 'Asenna päivitys (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Katalogin lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Ei hakuasi vastaavia paketteja';

  @override
  String get adminNoPackagesAvailable => 'Paketteja ei ole saatavilla';

  @override
  String get adminExperimentalIntegration =>
      'Kokeellinen tietojen yhdistäminen';

  @override
  String get adminExperimentalWarning =>
      'Plugin asetusten integrointi on vielä kokeellista. Jotkin asetussivut eivät välttämättä näy oikein.';

  @override
  String get continueAction => 'Jatka';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" poistetaan palvelimen uudelleenkäynnistyksen jälkeen';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Asennuksen poistaminen epäonnistui: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Päivitetään \"$name\" muotoon v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Liitännäisen lataaminen epäonnistui: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin ei löydy';

  @override
  String adminPluginVersion(String version) {
    return 'Versio $version';
  }

  @override
  String get adminEnablePlugin => 'Ota laajennus käyttöön';

  @override
  String get adminPluginSettingsPage => 'Plugin asetussivu';

  @override
  String get adminRevisionHistory => 'Versiohistoria';

  @override
  String get adminNoChangelog => 'Muutoslokia ei ole saatavilla.';

  @override
  String get adminRemoveRepository => 'Poista arkisto';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Haluatko varmasti poistaa \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Tietovarastojen tallentaminen epäonnistui: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Tietovarastojen lataaminen epäonnistui: $error';
  }

  @override
  String get adminRepositoryNameHint => 'esim. Jellyfin vakaa';

  @override
  String get adminRepositoryUrl => 'Tietovaraston URL osoite';

  @override
  String get adminAddEntry => 'Lisää merkintä';

  @override
  String get adminInvalidUrl => 'Virheellinen URL osoite';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Liitännäisen asetuksia ei voi ladata: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Ei voitu avata $uri';
  }

  @override
  String get adminOpenInBrowser => 'Avaa selaimessa';

  @override
  String get adminOpenExternally => 'Avaa ulkoisesti';

  @override
  String get adminGeneralSettings => 'Yleiset asetukset';

  @override
  String get adminServerName => 'Palvelimen nimi';

  @override
  String get adminPreferredMetadataCountry => 'Ensisijainen metatietojen maa';

  @override
  String get adminCachePath => 'Välimuistin polku';

  @override
  String get adminMetadataPath => 'Metatietojen polku';

  @override
  String get adminLibraryScanConcurrency =>
      'Kirjastoskannauksen samanaikaisuus';

  @override
  String get adminParallelImageEncodingLimit =>
      'Rinnakkaiskuvan koodausrajoitus';

  @override
  String get adminSlowResponseThreshold => 'Hitaan vasteen kynnys (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Brändäysasetusten lataaminen epäonnistui';

  @override
  String get adminLoginDisclaimer => 'Kirjautumisen vastuuvapauslauseke';

  @override
  String get adminLoginDisclaimerHint => 'HTML näkyy kirjautumislomakkeen alla';

  @override
  String get adminCustomCss => 'Mukautettu CSS';

  @override
  String get adminCustomCssHint =>
      'Verkkokäyttöliittymään sovellettu mukautettu CSS';

  @override
  String get adminEnableSplashScreen => 'Ota aloitusnäyttö käyttöön';

  @override
  String get adminStreamingLoadFailed =>
      'Suoratoistoasetusten lataaminen epäonnistui';

  @override
  String get adminStreamingDescription =>
      'Aseta globaalit suoratoiston bittinopeusrajoitukset etäyhteyksille.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Etäasiakkaan bittinopeusrajoitus (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Jätä tyhjäksi tai 0 rajattomasti';

  @override
  String get adminPlaybackLoadFailed =>
      'Toistoasetusten lataaminen epäonnistui';

  @override
  String get adminHardwareAcceleration => 'Laitteistokiihdytys';

  @override
  String get adminVaapiDevice => 'VA API laite';

  @override
  String get adminEnableHardwareEncoding => 'Ota käyttöön laitteistokoodaus';

  @override
  String get adminEnableHardwareDecoding =>
      'Ota laitteiston dekoodaus käyttöön:';

  @override
  String get adminEncodingThreads => 'Säikeiden koodaus';

  @override
  String get adminAutomatic => '0 = automaattinen';

  @override
  String get adminTranscodingTempPath => 'Transkoodaus lämpötilapolku';

  @override
  String get adminEnableFallbackFont => 'Ota varafontti käyttöön';

  @override
  String get adminFallbackFontPath => 'Varafontin polku';

  @override
  String get adminAllowSegmentDeletion => 'Salli segmentin poistaminen';

  @override
  String get adminSegmentKeepSeconds => 'Segmentin säilytys (sekuntia)';

  @override
  String get adminThrottleBuffering => 'Puskuroitu rajoitus';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay asetusten lataaminen epäonnistui';

  @override
  String get adminEnableHardwareAcceleration =>
      'Ota käyttöön laitteistokiihdytys';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Ota käyttöön vain avainkehysten purkaminen';

  @override
  String get adminKeyFrameSubtitle => 'Nopeampi mutta pienempi tarkkuus';

  @override
  String get adminScanBehavior => 'Skannauskäyttäytyminen';

  @override
  String get adminProcessPriority => 'Prosessin prioriteetti';

  @override
  String get adminImageSettings => 'Kuva asetukset';

  @override
  String get adminIntervalMs => 'Aikaväli (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kuinka usein ottaa kuvia';

  @override
  String get adminWidthResolutions => 'Leveyden resoluutiot';

  @override
  String get adminTileWidth => 'Laattojen leveys';

  @override
  String get adminTileHeight => 'Laattojen korkeus';

  @override
  String get adminQualitySubtitle =>
      'Pienemmät arvot = parempi laatu, suuremmat tiedostot';

  @override
  String get adminProcessThreads => 'Käsittele säikeitä';

  @override
  String get adminResumeLoadFailed =>
      'Jatkamisasetusten lataaminen epäonnistui';

  @override
  String get adminResumeDescription =>
      'Määritä, milloin sisältö merkitään osittain tai kokonaan toistetuksi.';

  @override
  String get adminMinResumePercentage => 'Pienin jatkamisprosentti';

  @override
  String get adminMinResumeSubtitle =>
      'Sisältöä on toistettava tämän prosenttiosuuden yli, jotta edistyminen tallentuu';

  @override
  String get adminMaxResumePercentage => 'Suurin jatkamisprosentti';

  @override
  String get adminMaxResumeSubtitle =>
      'Sisältö katsotaan kokonaan toistetuksi tämän prosenttiosuuden jälkeen';

  @override
  String get adminMinResumeDuration =>
      'Ansioluettelon vähimmäiskesto (sekuntia)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Tätä lyhyempiä tuotteita ei voida jatkaa';

  @override
  String get adminMinAudiobookResume =>
      'Äänikirjan jatkamisen vähimmäisprosenttiosuus';

  @override
  String get adminMaxAudiobookResume =>
      'Äänikirjan jatkamisen enimmäisprosenttiosuus';

  @override
  String get adminNetworkingLoadFailed =>
      'Verkkoasetusten lataaminen epäonnistui';

  @override
  String get adminNetworkingWarning =>
      'Verkkoasetusten muutokset voivat vaatia palvelimen uudelleenkäynnistyksen.';

  @override
  String get adminEnableRemoteAccess => 'Ota etäkäyttö käyttöön';

  @override
  String get ports => 'Portit';

  @override
  String get adminHttpPort => 'HTTP portti';

  @override
  String get adminHttpsPort => 'HTTPS portti';

  @override
  String get adminPublicHttpsPort => 'Julkinen HTTPS portti';

  @override
  String get adminBaseUrl => 'Perus URL';

  @override
  String get adminBaseUrlHint => 'esim. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Ota HTTPS käyttöön';

  @override
  String get adminLocalNetwork => 'Lähiverkko';

  @override
  String get adminLocalNetworkAddresses => 'Lähiverkko osoitteet';

  @override
  String get adminKnownProxies => 'Ehdotetut proxyt';

  @override
  String get adminRemoteIpFilter => 'Etä IP suodatin';

  @override
  String get adminRemoteIpFilterEntries => 'Etä IP suodatin';

  @override
  String get adminCertificatePath => 'Varmenteen polku';

  @override
  String get whitelist => 'Valkoinen lista';

  @override
  String get blacklist => 'Musta lista';

  @override
  String get notSet => 'Ei asetettu';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metatietojen lataus epäonnistui: $error';
  }

  @override
  String get adminRefreshMetadata => 'Päivitä metatiedot';

  @override
  String get recursive => 'Rekursiivinen';

  @override
  String get adminReplaceAllMetadata => 'Korvaa kaikki metatiedot';

  @override
  String get adminMetadataRefreshRequested =>
      'Metatietojen päivitystä pyydetty';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metatietojen päivittäminen epäonnistui: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Etäosumia ei löytynyt';

  @override
  String get adminRemoteResults => 'Etätulokset';

  @override
  String get adminRemoteMetadataApplied =>
      'Etäsisällönkuvaustiedot otettu käyttöön';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Etähaku epäonnistui: $error';
  }

  @override
  String get adminUpdateContentType => 'Päivitä sisältötyyppi';

  @override
  String get adminContentType => 'Sisällön tyyppi';

  @override
  String get adminContentTypeUpdated => 'Sisältötyyppi päivitetty';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Sisältötyypin päivittäminen epäonnistui: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Metatietoeditorin lataaminen epäonnistui';

  @override
  String get adminNoPeopleEntries => 'Ei henkilömerkintöjä';

  @override
  String get adminNoExternalIds => 'Ulkoisia tunnuksia ei ole saatavilla';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType kuva päivitetty';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Kuvamuotoa ei tueta';

  @override
  String get adminImageReadFailed => 'Valitun kuvan lukeminen epäonnistui';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType kuva ladattu';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Poista $imageType kuva';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType kuva poistettu';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kuvan poistaminen epäonnistui: $error';
  }

  @override
  String get adminAllProviders => 'Kaikki palveluntarjoajat';

  @override
  String get adminNoRemoteImages => 'Etäkuvia ei löytynyt';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Virittimen etsintä epäonnistui: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U viritin';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Tiedosto tai URL';

  @override
  String get adminTunerIpAddress => 'Virittimen IP osoite';

  @override
  String get adminTunerFriendlyName => 'Näyttönimi';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Samanaikaisten yhteyksien raja';

  @override
  String get adminTunerCountHelp =>
      'Virittimen kerralla sallimien lähetysvirtojen enimmäismäärä. Rajoittamaton arvolla 0.';

  @override
  String get adminTunerFallbackBitrate =>
      'Suoratoiston varabittinopeuden yläraja';

  @override
  String get adminTunerImportFavoritesOnly => 'Tuo vain suosikkikanavat';

  @override
  String get adminTunerAllowHwTranscoding => 'Salli laitteistotranskoodaus';

  @override
  String get adminTunerAllowFmp4 => 'Salli fMP4 transkoodaussäiliö';

  @override
  String get adminTunerAllowStreamSharing => 'Salli lähetysvirran jakaminen';

  @override
  String get adminTunerEnableStreamLooping =>
      'Ota lähetysvirran silmukointi käyttöön';

  @override
  String get adminTunerIgnoreDts => 'Ohita DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Lue syöte natiivilla kuvataajuudella';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Ohjelmatietopalvelu';

  @override
  String get adminXmltvPath => 'Tiedosto tai URL';

  @override
  String get adminXmltvMoviePrefix => 'Elokuvien etuliite';

  @override
  String get adminXmltvMovieCategories => 'Elokuvakategoriat';

  @override
  String get adminXmltvCategoriesHelp =>
      'Erota useat kategoriat pystyviivalla.';

  @override
  String get adminXmltvKidsCategories => 'Lastenohjelmien kategoriat';

  @override
  String get adminXmltvNewsCategories => 'Uutiskategoriat';

  @override
  String get adminXmltvSportsCategories => 'Urheilukategoriat';

  @override
  String get adminSdUsername => 'Käyttäjätunnus';

  @override
  String get adminSdPassword => 'Salasana';

  @override
  String get adminSdCountry => 'Maa';

  @override
  String get adminSdCountrySelect => 'Valitse maa';

  @override
  String get adminSdPostalCode => 'Postinumero';

  @override
  String get adminEnableAllTuners => 'Ota kaikki virittimet käyttöön';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Virittimen poistaminen epäonnistui: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Palveluntarjoajan poistaminen epäonnistui: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Sarjan tallennuspolku';

  @override
  String get adminMovieRecordingPath => 'Elokuvatallenteiden polku';

  @override
  String get adminGuideDaysAuto => 'Automaattinen';

  @override
  String get adminRecordingPostProcessor => 'Jälkikäsittelysovelluksen polku';

  @override
  String get adminRecordingPostProcessorArgs => 'Jälkikäsittelijän argumentit';

  @override
  String get adminSaveRecordingNfo => 'Tallenna tallenteen NFO metatiedot';

  @override
  String get adminSaveRecordingImages => 'Tallenna tallenteen kuvat';

  @override
  String get adminLiveTvSectionPaths => 'Tallennuspolut';

  @override
  String get adminLiveTvSectionPostProcessing => 'Jälkikäsittely';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Asetusten tallentaminen epäonnistui: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Live TV hallinnan lataaminen epäonnistui';

  @override
  String get adminTunerDevices => 'Viritinlaitteet';

  @override
  String get adminNoTunerHosts => 'Viritinisäntiä ei ole määritetty';

  @override
  String get adminGuideProviders => 'Opaspalveluntarjoajat';

  @override
  String get adminGuideRefreshStarted => 'Ohjelmaoppaan päivitys aloitettu';

  @override
  String get adminGuideRefreshUnavailable =>
      'Ohjelmaoppaan päivitystehtävä ei ole käytettävissä tällä palvelimella.';

  @override
  String get adminNoListingProviders => 'Tietojen tarjoajia ei ole määritetty';

  @override
  String get adminSettingsSaved => 'Asetukset tallennettu';

  @override
  String get adminBackupsNotAvailable =>
      'Varmuuskopiot eivät ole käytettävissä tässä palvelinversiossa.';

  @override
  String get adminRestoreWarning1 =>
      'Palauttaminen korvaa KAIKKI nykyiset palvelintiedot varmuuskopiotiedoilla.';

  @override
  String get adminRestoreWarning2 =>
      'Nykyiset palvelinasetukset, käyttäjät ja kirjastotiedot korvataan.';

  @override
  String get adminRestoreWarning3 =>
      'Palvelin käynnistyy uudelleen palautuksen jälkeen.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Palauta varmuuskopio $name nyt?';
  }

  @override
  String get adminBackupsTitle => 'Varmuuskopiot';

  @override
  String get adminUnknownDate => 'Tuntematon päivämäärä';

  @override
  String get adminUnnamedBackup => 'Nimetön varmuuskopio';

  @override
  String get adminApply => 'Käytä';

  @override
  String get adminLogsTitle => 'Palvelimen lokit';

  @override
  String get adminLogsNewestFirst => 'Uusin ensin';

  @override
  String get adminLogsOldestFirst => 'Vanhin ensin';

  @override
  String get adminLogsJustNow => 'Juuri nyt';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}min sitten';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h sitten';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d sitten';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName lataus epäonnistui';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count vastaa';
  }

  @override
  String get adminLogViewerNoMatches => 'Ei vastaavia rivejä';

  @override
  String get adminMetadataEditorTitle => 'Metatietoeditori';

  @override
  String get adminMetadataIdentify => 'Tunnista';

  @override
  String get adminMetadataType => 'Tyyppi';

  @override
  String get adminMetadataDetails => 'Yksityiskohdat';

  @override
  String get adminMetadataExternalIds => 'Ulkoiset tunnukset';

  @override
  String get adminMetadataImages => 'Kuvat';

  @override
  String get adminMetadataFieldTitle => 'Nimike';

  @override
  String get adminMetadataFieldSortTitle => 'Lajittele otsikko';

  @override
  String get adminMetadataFieldOriginalTitle => 'Alkuperäinen otsikko';

  @override
  String get adminMetadataFieldPremiereDate => 'Ensiesityspäivä (VVVV KK PP)';

  @override
  String get adminMetadataFieldEndDate => 'Päättymispäivä (VVVV KK PP)';

  @override
  String get adminMetadataFieldProductionYear => 'Tuotantovuosi';

  @override
  String get adminMetadataFieldOfficialRating => 'Virallinen luokitus';

  @override
  String get adminMetadataFieldCommunityRating => 'yhteisön luokitus';

  @override
  String get adminMetadataFieldCriticRating => 'Kriitikoiden luokitus';

  @override
  String get adminMetadataFieldCustomRating => 'Mukautettu arviointi';

  @override
  String get adminMetadataFieldTagline => 'Tunnuslause';

  @override
  String get adminMetadataFieldOverview => 'Yleiskatsaus';

  @override
  String get adminMetadataFieldDisplayOrder => 'Näyttöjärjestys';

  @override
  String get adminMetadataDisplayOrderAired => 'Esitetty';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Ensiesityspäivä';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluuttinen';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitaalinen';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Juonikaari';

  @override
  String get adminMetadataDisplayOrderProduction => 'Tuotanto';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Vaihtoehtoinen';

  @override
  String get adminMetadataDisplayOrderRegional => 'Alueellinen';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Vaihtoehtoinen DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Muokkauspäivämäärä';

  @override
  String get adminMetadataDisplayOrderSortName => 'Lajittele nimen mukaan';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Julkaisupäivä';

  @override
  String get adminMetadataSettings => 'Metatietojen asetukset';

  @override
  String get adminMetadataDownloadLanguage => 'Haluttu latauskieli';

  @override
  String get adminMetadataCountryRegion => 'Maa/alue';

  @override
  String get adminMetadataInheritHelp =>
      'Jätä tämä oletusasetukseksi, jolloin asetus periytyy yläkohteesta tai palvelimen oletusasetuksesta.';

  @override
  String get adminMetadataField3DFormat => '3D-muoto';

  @override
  String get adminMetadataPersonKindActor => 'Näyttelijä';

  @override
  String get adminMetadataPersonKindDirector => 'Ohjaaja';

  @override
  String get adminMetadataPersonKindComposer => 'Säveltäjä';

  @override
  String get adminMetadataPersonKindWriter => 'Kirjailija';

  @override
  String get adminMetadataPersonKindGuestStar => 'Vierasnäyttelijä';

  @override
  String get adminMetadataPersonKindProducer => 'Tuottaja';

  @override
  String get adminMetadataPersonKindConductor => 'Kapellimestari';

  @override
  String get adminMetadataPersonKindLyricist => 'Sanoittaja';

  @override
  String get adminMetadataPersonKindArranger => 'Järjestä';

  @override
  String get adminMetadataPersonKindEngineer => 'Insinööri';

  @override
  String get adminMetadataPersonKindMixer => 'Mixeri';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixaaja';

  @override
  String get adminMetadataPersonKindCreator => 'Luoja';

  @override
  String get adminMetadataPersonKindArtist => 'Artisti';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumin artisti';

  @override
  String get adminMetadataPersonKindAuthor => 'Tekijä';

  @override
  String get adminMetadataPersonKindIllustrator => 'Kuvittaja';

  @override
  String get adminMetadataPersonKindPenciller => 'Piirtäjä';

  @override
  String get adminMetadataPersonKindInker => 'Tussaaja';

  @override
  String get adminMetadataPersonKindColorist => 'Värimäärittelijä';

  @override
  String get adminMetadataPersonKindLetterer => 'Tekstaaja';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Kansitaiteilija';

  @override
  String get adminMetadataPersonKindEditor => 'Editori';

  @override
  String get adminMetadataPersonKindTranslator => 'Kääntäjä';

  @override
  String get adminMetadataPersonKindNarrator => 'Kertoja';

  @override
  String get adminMetadataAirDays => 'Lähetyspäivät';

  @override
  String get adminMetadataLockItem =>
      'Lukitse tämä kohde estääksesi tulevat metadatan muutokset';

  @override
  String get adminMetadataEnabledFields => 'Käytössä olevat kentät';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Poista valinta kentästä, jotta se lukitaan ja sen tietojen muuttaminen estetään.';

  @override
  String get adminMetadataLockFieldName => 'Nimi';

  @override
  String get adminMetadataLockFieldOverview => 'Yleiskatsaus';

  @override
  String get adminMetadataLockFieldGenres => 'Genret';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Ikäraja';

  @override
  String get adminMetadataLockFieldCast => 'Henkilöt';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Tuotantopaikat';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Syntymäpaikka';

  @override
  String get adminMetadataLockFieldRuntime => 'Kesto';

  @override
  String get adminMetadataLockFieldStudios => 'Studiot';

  @override
  String get adminMetadataLockFieldTags => 'Tagit';

  @override
  String get adminMetadataGenres => 'Genret';

  @override
  String get adminMetadataTags => 'Tunnisteet';

  @override
  String get adminMetadataStudios => 'Studiot';

  @override
  String get adminMetadataPeople => 'Ihmiset';

  @override
  String get adminMetadataAddGenre => 'Lisää genre';

  @override
  String get adminMetadataAddTag => 'Lisää tunniste';

  @override
  String get adminMetadataAddStudio => 'Lisää studio';

  @override
  String get adminMetadataAddPerson => 'Lisää henkilö';

  @override
  String get adminMetadataEditPerson => 'Muokkaa henkilöä';

  @override
  String get adminMetadataRole => 'Rooli';

  @override
  String get adminMetadataImagePrimary => 'Ensisijainen';

  @override
  String get adminMetadataImageBackdrop => 'Tausta';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banneri';

  @override
  String get adminMetadataImageThumb => 'Peukalo';

  @override
  String get adminMetadataProvider => 'Palveluntarjoaja';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType kuva päivitetty';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType kuva ladattu';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType kuva poistettu';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Valitun kuvan lukeminen epäonnistui';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Poista $imageType kuva';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Tämä poistaa nykyisen kuvan kohteesta.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kuvan poistaminen epäonnistui: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Valitse $imageType kuva';
  }

  @override
  String get adminMetadataUpload => 'Lähetä';

  @override
  String get adminMetadataUpdate => 'Päivittää';

  @override
  String get adminMetadataRemoteImage => 'Kaukokuva';

  @override
  String get adminPluginsInstalled => 'Asennettu';

  @override
  String get adminPluginsCatalog => 'Luettelo';

  @override
  String get adminPluginsActive => 'Aktiivinen';

  @override
  String get adminPluginsRestart => 'Käynnistä uudelleen';

  @override
  String get adminPluginsRestartRequired => 'Uudelleenkäynnistys vaaditaan';

  @override
  String get adminPluginsNoSearchResults =>
      'Mikään laajennus ei vastaa hakuasi';

  @override
  String get adminPluginsNoneInstalled => 'Laajennuksia ei ole asennettu';

  @override
  String get adminPluginsNoneActive => 'Ei aktiivisia laajennuksia';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Mikään laajennus ei vaadi palvelimen uudelleenkäynnistystä';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Päivitys saatavilla: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Päivitys saatavilla';

  @override
  String get adminPluginsPendingRemoval =>
      'Odottaa poistamista uudelleenkäynnistyksen jälkeen';

  @override
  String get adminPluginsChangesPending =>
      'Muutokset odottavat uudelleenkäynnistystä';

  @override
  String get adminPluginsEnable => 'Ota käyttöön';

  @override
  String get adminPluginsDisable => 'Poista käytöstä';

  @override
  String get adminPluginsInstallUpdate => 'Asenna päivitys';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Asenna päivitys (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ei hakuasi vastaavia paketteja';

  @override
  String get adminPluginsCatalogEmpty => 'Paketteja ei ole saatavilla';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" asennetaan...';
  }

  @override
  String get adminPluginDetailExperimental =>
      'Kokeellinen tietojen yhdistäminen';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Plugin asetusten integrointi on vielä kokeellista. Jotkin kentät tai asettelut eivät ehkä vielä näy oikein.';

  @override
  String get adminPluginDetailToggle404 =>
      'Plugin vaihto epäonnistui. Palvelin ei löytänyt tätä laajennusversiota. Yritä päivittää laajennukset ja yritä sitten uudelleen.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Plugin vaihto epäonnistui. Tarkista lisätietoja palvelimen lokeista.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Asetukset';
  }

  @override
  String get adminPluginDetailDetails => 'Yksityiskohdat';

  @override
  String get adminPluginDetailDeveloper => 'Kehittäjä';

  @override
  String get adminPluginDetailRepository => 'Arkisto';

  @override
  String get adminPluginDetailBundled => 'Mukana';

  @override
  String get adminPluginDetailEnablePlugin => 'Ota laajennus käyttöön';

  @override
  String get adminPluginDetailRestartRequired =>
      'Palvelin on käynnistettävä uudelleen, jotta muutokset tulevat voimaan.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Tämä laajennus poistetaan palvelimen uudelleenkäynnistyksen jälkeen.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Tämä laajennus on toiminut väärin, eikä se välttämättä toimi oikein.';

  @override
  String get adminPluginDetailNotSupported =>
      'Nykyinen palvelinversio ei tue tätä laajennusta.';

  @override
  String get adminPluginDetailSuperseded =>
      'Tämä laajennus on korvattu uudemmalla versiolla.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Tietovarastojen lataaminen epäonnistui: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Poista arkisto';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Haluatko varmasti poistaa \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Poista';

  @override
  String adminReposSaveFailed(String error) {
    return 'Tietovarastojen tallentaminen epäonnistui: $error';
  }

  @override
  String get adminReposEmpty => 'Tietovarastoja ei ole määritetty';

  @override
  String get adminReposEmptySubtitle =>
      'Lisää arkisto selataksesi saatavilla olevia laajennuksia';

  @override
  String get adminReposUnnamed => '(nimetön)';

  @override
  String get adminReposEditTitle => 'Muokkaa arkistoa';

  @override
  String get adminReposAddTitle => 'Lisää arkisto';

  @override
  String get adminReposUrl => 'Tietovaraston URL osoite';

  @override
  String get adminReposNameHint => 'esim. Jellyfin vakaa';

  @override
  String get adminPluginSettingsInvalidUrl => 'Virheellinen URL osoite';

  @override
  String get adminGeneralSettingsTitle => 'Yleiset asetukset';

  @override
  String get adminGeneralMetadataLanguage => 'Ensisijainen metatietojen kieli';

  @override
  String get adminGeneralMetadataLanguageHint => 'esim. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Ensisijainen metatietojen maa';

  @override
  String get adminGeneralMetadataCountryHint => 'esim. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Kirjastoskannauksen samanaikaisuus';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Rinnakkaiskuvan koodausrajoitus';

  @override
  String get adminUnknownError => 'Tuntematon virhe';

  @override
  String get adminBrowse => 'Selaa';

  @override
  String get adminCloseBrowser => 'Sulje selain';

  @override
  String get adminNetworkingTitle => 'Verkkoasetukset';

  @override
  String get adminNetworkingRestartWarning =>
      'Verkkoasetusten muutokset voivat vaatia palvelimen uudelleenkäynnistyksen.';

  @override
  String get adminNetworkingEnableHttps => 'Ota HTTPS käyttöön';

  @override
  String get adminNetworkingAddressHint => 'esim. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Tunnetut välityspalvelimet';

  @override
  String get adminNetworkingProxyHint => 'esim. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Valkoinen lista';

  @override
  String get adminNetworkingBlacklist => 'Musta lista';

  @override
  String get adminNetworkingAddEntry => 'Lisää merkintä';

  @override
  String get adminBrandingTitle => 'Brändäys';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Kirjautumisen vastuuvapauslauseke';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML näkyy kirjautumislomakkeen alla';

  @override
  String get adminBrandingCustomCss => 'Mukautettu CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Verkkokäyttöliittymään sovellettu mukautettu CSS';

  @override
  String get adminBrandingEnableSplash => 'Ota aloitusnäyttö käyttöön';

  @override
  String get adminBrandingSplashUpload => 'Lataa kuva';

  @override
  String get adminBrandingSplashUploaded => 'Aloitusruutu päivitetty';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Aloitusruudun lataaminen epäonnistui';

  @override
  String get adminBrandingSplashDeleted => 'Aloitusruutu poistettu';

  @override
  String get adminBrandingNoSplash => 'Ei mukautettua aloitusruutua';

  @override
  String get adminPlaybackHwAccel => 'Laitteistokiihdytys';

  @override
  String get adminPlaybackHwAccelLabel => 'Laitteistokiihdytys';

  @override
  String get adminPlaybackEnableHwEncoding => 'Ota käyttöön laitteistokoodaus';

  @override
  String get adminPlaybackQsvDevice => 'QSV laite';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Ota tehostettu NVDEC purkaja käyttöön';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Suosi järjestelmän natiivia laitteistopurkajaa';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 bittinen HEVC purku';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 bittinen VP9 purku';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 bittinen purku';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12 bittinen purku';

  @override
  String get adminPlaybackHwEncodingSection => 'Laitteistokoodaus';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Salli HEVC koodaus';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Salli AV1 koodaus';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Ota Intelin vähävirtainen H.264 koodain käyttöön';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Ota Intelin vähävirtainen HEVC koodain käyttöön';

  @override
  String get adminPlaybackToneMapping => 'Sävykartoitus';

  @override
  String get adminPlaybackEnableTonemapping => 'Ota sävykartoitus käyttöön';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Ota VPP sävykartoitus käyttöön';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Ota VideoToolbox sävykartoitus käyttöön';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Sävykartoituksen algoritmi';

  @override
  String get adminPlaybackTonemappingMode => 'Sävykartoituksen tila';

  @override
  String get adminPlaybackTonemappingRange => 'Sävykartoituksen alue';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Sävykartoituksen värikylläisyyden vähennys';

  @override
  String get adminPlaybackTonemappingPeak => 'Sävykartoituksen huippuarvo';

  @override
  String get adminPlaybackTonemappingParam => 'Sävykartoituksen parametri';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP sävykartoituksen kirkkaus';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP sävykartoituksen kontrasti';

  @override
  String get adminPlaybackEncoderPreset => 'Koodaimen esiasetus';

  @override
  String get adminPlaybackH264Crf => 'H.264 koodauksen CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) koodauksen CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Lomituksenpoiston menetelmä';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Kaksinkertaista kuvataajuus lomitusta poistettaessa';

  @override
  String get adminPlaybackAudioSection => 'Ääni';

  @override
  String get adminPlaybackEnableAudioVbr => 'Ota äänen VBR koodaus käyttöön';

  @override
  String get adminPlaybackDownmixBoost => 'Äänen alasmiksauksen korostus';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereoalasmiksauksen algoritmi';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Muksausjonon enimmäiskoko';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Koodaus';

  @override
  String get adminPlaybackEncodingThreads => 'Säikeiden koodaus';

  @override
  String get adminPlaybackFallbackFont => 'Ota varafontti käyttöön';

  @override
  String get adminPlaybackFallbackFontPath => 'Varafontin polku';

  @override
  String get adminPlaybackStreaming => 'Suoratoisto';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Äänikirjat';

  @override
  String get adminStreamingBitrateLimit =>
      'Etäasiakkaan bittinopeus rajoitin (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Jätä tyhjäksi tai 0 rajattomasti';

  @override
  String get adminTrickplayHwAccel => 'Ota käyttöön laitteistokiihdytys';

  @override
  String get adminTrickplayHwEncoding => 'Ota käyttöön laitteistokoodaus';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Ota käyttöön vain avainkehysten purkaminen';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Nopeampi mutta pienempi tarkkuus';

  @override
  String get adminTrickplayNonBlocking => 'Ei esto';

  @override
  String get adminTrickplayBlocking => 'Estäminen';

  @override
  String get adminTrickplayPriorityHigh => 'Korkea';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Normaalia korkeampi';

  @override
  String get adminTrickplayPriorityNormal => 'Normaali';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Normaalin alapuolella';

  @override
  String get adminTrickplayPriorityIdle => 'Taustalla';

  @override
  String get adminTrickplayImageSettings => 'Kuva asetukset';

  @override
  String get adminTrickplayInterval => 'Aikaväli (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kuinka usein ottaa kuvia';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Pilkuilla erotetut pikselien leveydet (esim. 320)';

  @override
  String get adminTrickplayQuality => 'Laatu';

  @override
  String get adminTrickplayQScale => 'Laatuasteikko';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Pienemmät arvot = parempi laatu, suuremmat tiedostot';

  @override
  String get adminTrickplayJpegQuality => 'JPEG laatu';

  @override
  String get adminTrickplayProcessing => 'Käsittely';

  @override
  String get adminTasksEmpty => 'Ajastettuja tehtäviä ei löytynyt';

  @override
  String get adminTasksNoFilterMatch =>
      'Yksikään tehtävä ei vastaa nykyistä suodatinta';

  @override
  String get adminTaskCancelling => 'Peruutetaan...';

  @override
  String get adminTaskRunning => 'Suoritetaan...';

  @override
  String get adminTaskNeverRun => 'Älä koskaan suorita';

  @override
  String get adminTaskStop => 'Pysäytä';

  @override
  String get adminRunningTasks => 'Käynnissä olevat tehtävät';

  @override
  String get adminTaskRun => 'Suorita';

  @override
  String get adminTaskDetailLastExecution => 'Viimeisin Suoritus';

  @override
  String get adminTaskDetailStarted => 'Aloitettu';

  @override
  String get adminTaskDetailEnded => 'Päättyi';

  @override
  String get adminTaskDetailDuration => 'Kesto';

  @override
  String get adminTaskDetailErrorLabel => 'Virhe:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Päivittäin klo $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Joka $day $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Sovelluksen käynnistyksen yhteydessä';

  @override
  String get adminTaskTriggerTypeDaily => 'Päivittäin';

  @override
  String get adminTaskTriggerTypeWeekly => 'Viikoittain';

  @override
  String get adminTaskTriggerTypeInterval => 'Välillä';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalli';

  @override
  String get adminTaskTriggerEveryHour => 'Joka tunti';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuntia',
      one: '1 tunti',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Aika';

  @override
  String get adminActivityJustNow => 'Juuri nyt';

  @override
  String get adminActivityLastHour => 'Viimeinen tunti';

  @override
  String get adminActivityToday => 'Tänään';

  @override
  String get adminActivityYesterday => 'Eilen';

  @override
  String get adminActivityOlder => 'Vanhempi';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d sitten';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h sitten';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}min sitten';
  }

  @override
  String get adminActivityNow => 'nyt';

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
    return '$days pv';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Määritä trickplay kuvien luominen esikatselun pikkukuvien etsimistä varten.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Julkinen HTTPS portti';

  @override
  String get adminNetworkingBaseUrl => 'Perus URL osoite';

  @override
  String get adminNetworkingBaseUrlHint => 'esim. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Julkinen HTTP portti';

  @override
  String get adminNetworkingRequireHttps => 'Vaadi HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ohjaa kaikki etäpyynnöt HTTPS:ään. Ei vaikutusta, jos palvelimella ei ole voimassa olevaa varmennetta.';

  @override
  String get adminNetworkingCertPassword => 'Varmenteen salasana';

  @override
  String get adminNetworkingEnableIpv4 => 'Ota IPv4 käyttöön';

  @override
  String get adminNetworkingEnableIpv6 => 'Ota IPv6 käyttöön';

  @override
  String get adminNetworkingLocalSubnets => 'Lähiverkot';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Etä IP suodatin';

  @override
  String get adminPlaybackVaapiDevice => 'VA API laite';

  @override
  String get adminPlaybackAutomatic => '0 = automaattinen';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkoodaus lämpötilapolku';

  @override
  String get adminPlaybackSegmentDeletion => 'Salli segmentin poistaminen';

  @override
  String get adminPlaybackSegmentKeep => 'Segmentin säilytys (sekuntia)';

  @override
  String get adminPlaybackThrottleBuffering => 'Puskuroinnin rajoitus';

  @override
  String get adminPlaybackThrottleDelay => 'Rajoituksen viive (sekuntia)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Salli tekstitysten purku lennossa';

  @override
  String get adminResumeMinPct => 'Minimi jatkamisprosentti';

  @override
  String get adminResumeMinPctSubtitle =>
      'Sisältöä on toistettava tämän prosenttiosuuden yli, jotta edistyminen tallentuu';

  @override
  String get adminResumeMaxPct => 'Maksimi jatkamisprosentti';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Sisältö katsotaan kokonaan toistetuksi tämän prosenttiosuuden jälkeen';

  @override
  String get adminResumeMinDuration =>
      'Ansioluettelon vähimmäiskesto (sekuntia)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Tätä lyhyempiä tuotteita ei voida jatkaa';

  @override
  String get adminTrickplayScanBehavior => 'Skannauskäyttäytyminen';

  @override
  String get adminTrickplayProcessPriority => 'Prosessin prioriteetti';

  @override
  String get adminTrickplayTileWidth => 'Laattojen leveys';

  @override
  String get adminTrickplayTileHeight => 'Laattojen korkeus';

  @override
  String get adminTrickplayProcessThreads => 'Käsittele säikeitä';

  @override
  String get adminTrickplayWidthResolutions => 'Leveyden resoluutiot';

  @override
  String get adminMetadataDefault => 'Oletus';

  @override
  String get adminMetadataContentTypeUpdated => 'Sisältötyyppi päivitetty';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Sisältötyypin päivittäminen epäonnistui: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Hitaan vasteen kynnys (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Ota hitaiden vastausten varoitukset käyttöön';

  @override
  String get adminGeneralQuickConnect => 'Ota Quick Connect käyttöön';

  @override
  String get adminGeneralSectionServer => 'Palvelin';

  @override
  String get adminGeneralSectionMetadata => 'Metatiedot';

  @override
  String get adminGeneralSectionPaths => 'Polut';

  @override
  String get adminGeneralSectionPerformance => 'Suorituskyky';

  @override
  String get adminGeneralCachePath => 'Välimuistin polku';

  @override
  String get adminGeneralMetadataPath => 'Metatietojen polku';

  @override
  String get adminGeneralServerName => 'Palvelimen nimi';

  @override
  String get adminGeneralDisplayLanguage => 'Ensisijainen näyttökieli';

  @override
  String get adminSettingsLoadFailed => 'Asetusten lataaminen epäonnistui';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kartoitusten päivittäminen epäonnistui: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Aikaraja: $duration';
  }

  @override
  String get folders => 'Kansiot';

  @override
  String get libraries => 'Kirjastot';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay pois käytöstä';

  @override
  String get syncPlayDisabledMessage =>
      'Ota SyncPlay käyttöön asetuksissa, jos haluat käyttää synkronoitua toistoa.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Palvelinta ei tueta';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay vaatii Jellyfin palvelimen. Nykyinen palvelin ei tue sitä.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Ryhmä';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay ryhmä';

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
  String get syncPlayIgnoreWait => 'Ohita odotus';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Älä pidä ryhmää pystyssä, kun tämä laite puskuroi';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Jatka paikallisesti odottamatta hitaita jäseniä';

  @override
  String get syncPlayRepeat => 'Toista uudestaan';

  @override
  String get syncPlayRepeatSubtitle => 'Toista yksi kohde tai koko jono';

  @override
  String get syncPlayRepeatOne => 'Yksi';

  @override
  String get syncPlayShuffleSubtitle =>
      'Toista kappaleet järjestyksessä tai satunnaisessa järjestyksessä';

  @override
  String get syncPlayShuffleModeShuffled => 'Sekoitettu';

  @override
  String get syncPlayShuffleModeSorted => 'Lajiteltu';

  @override
  String get syncPlayParticipantYou => 'Sinä';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'jonossa ei ole vielä mitään';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Muut voivat liittyä ryhmään SyncPlay-näytöltään niin kauan kuin tämä ryhmä on olemassa.';

  @override
  String get syncPlaySyncCurrentQueue => 'Synkronoi nykyinen toistojono';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Korvaa ryhmäjono sillä, mitä soitetaan paikallisesti';

  @override
  String get syncPlayLeaveGroup => 'Poistu ryhmästä';

  @override
  String get syncPlayGroupQueue => 'Ryhmän jono';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Kohde $index';
  }

  @override
  String get syncPlayPlayNow => 'Toista nyt';

  @override
  String get syncPlayCreateNewGroup => 'Luo uusi ryhmä';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Katsotaan yhdessä kaikkien osallistujien kanssa';

  @override
  String get syncPlayGroupName => 'Ryhmän nimi';

  @override
  String get syncPlayDefaultGroupName => 'Oma SyncPlay ryhmä';

  @override
  String get syncPlayCreateGroup => 'Luo ryhmä';

  @override
  String get syncPlayAvailableGroups => 'Saatavilla olevat ryhmät';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Saatavilla olevat ryhmät · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Ryhmiä ei ole saatavilla';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Tällä palvelimella muiden käyttäjien luomat ryhmät näkyvät tässä.';

  @override
  String get syncPlayJoinGroupQuestion => 'Liitytkö SyncPlay ryhmään?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay-ryhmään liittyminen voi korvata nykyisen toistojonosi. Jatketaanko?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Ryhmään liittyminen saattaa korvata nykyisen toistojonosi.';

  @override
  String get syncPlayJoin => 'Liity';

  @override
  String get syncPlayStateIdle => 'Toimeton';

  @override
  String get syncPlayStateWaiting => 'Odottaa';

  @override
  String get syncPlayStatePaused => 'Keskeytetty';

  @override
  String get syncPlayStatePlaying => 'Toistetaan';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName liittyi SyncPlay ryhmään';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName lähti SyncPlay ryhmästä';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay käyttö estetty';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Sinulla ei ole käyttöoikeutta yhteen tai useampaan kohteeseen tässä SyncPlay ryhmässä. Pyydä ryhmän omistajaa tarkistamaan kirjaston käyttöoikeudet tai valitsemaan toinen jono.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synkronoidaan toistoa $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Puhehaku ei ole käytettävissä.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play epäonnistui';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Tämän Dolby Vision virran suoratoisto epäonnistui. Yritetäänkö palvelimen transkoodaus uudelleen?';

  @override
  String get retryWithTranscode => 'Yritä uudelleen transkoodauksella';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Visionia ei tueta';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Tämä laite ei voi purkaa Dolby Vision sisältöä suoraan. Käytä HDR10 varaa tai pyydä palvelimen transkoodausta.';

  @override
  String get rememberMyChoice => 'Muista valintani';

  @override
  String get playHdr10Fallback => 'Toista vara HDR10';

  @override
  String get requestTranscode => 'Pyydä transkoodausta';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# riviä löytyi',
      one: '# rivi löytyi',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Katso kaikki';

  @override
  String get noItems => 'Ei kohteita';

  @override
  String get switchUser => 'Vaihda käyttäjää';

  @override
  String get remoteControl => 'Kaukosäädin';

  @override
  String get mediaBarLoading => 'Ladataan mediapalkkia...';

  @override
  String get mediaBarError => 'Mediapalkin lataaminen epäonnistui';

  @override
  String get offlineServerUnavailable =>
      'Yhteys Internetiin, mutta nykyinen palvelin ei ole käytettävissä.';

  @override
  String get offlineNoInternet =>
      'Olet offline tilassa. Vain ladattu sisältö on saatavilla.';

  @override
  String get offlineFileNotAvailable => 'Tiedosto ei ole käytettävissä';

  @override
  String get offlineSwitchServer => 'Vaihda palvelinta';

  @override
  String get offlineSavedMedia => 'Lataukset';

  @override
  String get offlineBannerTitle => 'Olet offline tilassa';

  @override
  String get offlineBannerSubtitle => 'Näytetään lataamasi sisältö';

  @override
  String get serverUnreachableBannerTitle => 'Palvelimeen ei saada yhteyttä';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Toistetaan latauksista, kunnes yhteys palaa';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Kaukotoisto';

  @override
  String castControlFailed(String error) {
    return 'Cast ohjaus epäonnistui: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Ohjaimet';
  }

  @override
  String get castDeviceVolume => 'Laitteen äänenvoimakkuus';

  @override
  String get castVolumeUnavailable => 'Ei saatavilla';

  @override
  String castStopKind(String kind) {
    return 'Pysäytä $kind';
  }

  @override
  String get audioLabel => 'Ääni';

  @override
  String get subtitlesLabel => 'Tekstitykset';

  @override
  String get pinConfirmTitle => 'Vahvista PIN';

  @override
  String get pinSetTitle => 'Aseta PIN';

  @override
  String get pinEnterTitle => 'Anna PIN koodi';

  @override
  String get pinReenterToConfirm => 'Vahvista syöttämällä PIN koodi uudelleen';

  @override
  String pinEnterNDigit(int length) {
    return 'Anna $length -numeroinen PIN koodi';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Anna $length -numeroinen PIN koodi';
  }

  @override
  String get kidsMode => 'Lastentila';

  @override
  String get kidsModeSubtitle =>
      'Yksinkertaista sovellusta ja suojaa uloskirjautuminen PIN-koodilla';

  @override
  String get kidsModeExit => 'Poistu Lastentilasta';

  @override
  String get kidsModeExitSubtitle =>
      'Syötä PIN-koodisi, jotta voit palauttaa sovelluksen täysversio';

  @override
  String get kidsModeNoPin =>
      'Tässä laitteessa ei ole Lasten tila PIN-koodia, joten Lasten tila pysyy päällä. Sovelluksen tietojen tyhjentäminen sammuttaa sen.';

  @override
  String get kidsShowsTitle => 'Omat ohjelmani';

  @override
  String get kidsShowsSayIt => 'Sano se';

  @override
  String get kidsShowsSpellIt => 'Tavaa se';

  @override
  String get kidsShowsEmpty => 'Täällä ei ole vielä esityksiä';

  @override
  String get kidsSpellPickLetter => 'Valitse kirjain';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Ei mitään nimeltä “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Kokeile toista kirjainta tai valitse jokin näistä';

  @override
  String get kidsMoviesTitle => 'Omat elokuvat';

  @override
  String get kidsMoviesEmpty => 'Täällä ei ole vielä elokuvia';

  @override
  String get kidsGamesTitle => 'Omat pelini';

  @override
  String get kidsGamesEmpty => 'Täällä ei ole vielä pelejä';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hei, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Kysy $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Lähettää heille viestin, jossa kehotetaan poistamaan lastentila käytöstä';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first tai $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Odotetaan $names:n vastausta';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title sanoi kyllä';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title sanoi: Ei nyt';
  }

  @override
  String get kidsModeAskEnded =>
      'Kukaan ei vastannut. Voit kysyä uudelleen myöhemmin.';

  @override
  String get kidsModeAskFailed => 'Viesti ei mennyt perille. Yritä uudelleen.';

  @override
  String kidsAskTitle(String name) {
    return '$name haluaa poistua lastentilasta';
  }

  @override
  String kidsAskBody(String name) {
    return 'Hyväksyminen poistaa lasten tilan käytöstä laitteessa, jota $name käyttää.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Lastentila kytkeytyy pois päältä käyttäjälle $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Lastentila pysyy päällä $name:n kohdalla';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title on jo vastattu';
  }

  @override
  String get kidsAskGone => 'Tämä pyyntö on päättynyt';

  @override
  String get kidsAskInKidsMode =>
      'Tämä laite on lasten tilassa, joten aikuisen on vastattava omalla laitteellaan.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Syötä lastentilan PIN-koodi siirtyäksesi $name:iin';
  }

  @override
  String get kidsPlayerWords => 'Näytöllä näkyvät sanat';

  @override
  String get kidsPlayerAlmostDone => 'Melkein valmis!';

  @override
  String get pinIncorrect => 'Väärä PIN koodi';

  @override
  String pinTryAgainIn(String wait) {
    return 'Yritit liian monta kertaa. Yritä uudelleen $wait.';
  }

  @override
  String get pinMismatch => 'PIN koodit eivät täsmää';

  @override
  String get pinForgot => 'Unohditko PIN koodin?';

  @override
  String get pinClear => 'Tyhjennä';

  @override
  String get pinBackspace => 'Askelpalautin';

  @override
  String get quickConnectAuthorized => 'Quick Connect pyyntö hyväksytty.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect koodi on virheellinen tai vanhentunut.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connectia ei tueta tällä palvelimella.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect koodin valtuuttaminen epäonnistui.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect on poistettu käytöstä tällä palvelimella.';

  @override
  String get quickConnectForbidden =>
      'Tilisi ei voi valtuuttaa tätä Quick Connect pyyntöä.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect koodia ei löytynyt. Kokeile uutta koodia.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect epäonnistui: $message';
  }

  @override
  String get quickConnectEnterCode => 'Syötä koodi';

  @override
  String get quickConnectAuthorize => 'Valtuuta';

  @override
  String remoteCommandFailed(String error) {
    return 'Komento epäonnistui: $error';
  }

  @override
  String get remoteControlTitle => 'Kaukosäädin';

  @override
  String get remoteFailedToLoadSessions => 'Istuntojen lataaminen epäonnistui';

  @override
  String get remoteNoSessions => 'Ei ohjattavia istuntoja';

  @override
  String get remoteStartPlayback => 'Aloita toisto toisella laitteella';

  @override
  String get unknownUser => 'Tuntematon';

  @override
  String get unknownItem => 'Tuntematon';

  @override
  String get remoteNothingPlaying => 'Tässä istunnossa ei toisteta mitään';

  @override
  String get castingStarted => 'Suoratoisto aloitettiin valitulla laitteella';

  @override
  String castingFailed(String error) {
    return 'Suoratoiston aloittaminen epäonnistui: $error';
  }

  @override
  String get noRemoteDevices => 'Etätoistolaitteita ei ole saatavilla.';

  @override
  String get noRemoteDevicesIos =>
      'Etätoistolaitteita ei ole saatavilla.\n\niOS:ssä AirPlay kohteet eivät ehkä ole käytettävissä simulaattorissa.';

  @override
  String get trackActionPlayNext => 'Toista seuraavaksi';

  @override
  String get trackActionViewDetails => 'Katso tiedot';

  @override
  String get trackActionAddToQueue => 'Lisää jonoon';

  @override
  String get trackActionAddToPlaylist => 'Lisää soittolistaan';

  @override
  String get trackActionCancelDownload => 'Keskeytä lataus';

  @override
  String get trackActionDeleteFromPlaylist => 'Poista soittolistalta';

  @override
  String get trackActionMoveUp => 'Siirrä ylös';

  @override
  String get trackActionMoveDown => 'Siirrä alas';

  @override
  String get trackActionRemoveFromFavorites => 'Poista suosikeista';

  @override
  String get trackActionAddToFavorites => 'Lisää suosikkeihin';

  @override
  String get trackActionGoToAlbum => 'Siirry albumiin';

  @override
  String get trackActionGoToArtist => 'Siirry Artistiin';

  @override
  String trackActionDownloading(String name) {
    return 'Ladataan $name...';
  }

  @override
  String get trackActionDeletedFile => 'Ladattu tiedosto poistettu';

  @override
  String get trackActionDeleteFileFailed =>
      'Ladattua tiedostoa ei voitu poistaa';

  @override
  String get shuffleBy => 'Satunnaistoiston peruste';

  @override
  String get shuffleLibrary => 'Kirjasto';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Näyttö';

  @override
  String get posterImageType => 'Kuvatyyppi';

  @override
  String get imageTypePoster => 'Juliste';

  @override
  String get imageTypeThumbnail => 'Pikkukuva';

  @override
  String get imageTypeBanner => 'Banneri';

  @override
  String get playlistAddFailed => 'Lisääminen soittolistaan epäonnistui';

  @override
  String get playlistCreateFailed => 'Soittolistan luominen epäonnistui';

  @override
  String get playlistNew => 'Uusi soittolista';

  @override
  String get playlistCreate => 'Luoda';

  @override
  String get playlistCreateNew => 'Luo uusi soittolista';

  @override
  String get playlistNoneFound => 'Soittolistoja ei löytynyt';

  @override
  String get addToPlaylist => 'Lisää soittolistaan';

  @override
  String get removeFromPlaylist => 'Poista soittolistalta';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Poistetaanko $item $playlist:sta?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Poistaminen soittolistasta epäonnistui';

  @override
  String get lyricsNotAvailable => 'Sanoja ei ole saatavilla';

  @override
  String get upNext => 'Seuraavaksi';

  @override
  String get playNext => 'Toista seuraavaksi';

  @override
  String get stillWatchingContent => 'Toisto on keskeytetty. Katsotko vielä?';

  @override
  String get stillWatchingStop => 'Pysäytä';

  @override
  String get stillWatchingContinue => 'Jatka';

  @override
  String skipSegment(String segment) {
    return 'Ohita $segment';
  }

  @override
  String get liveTv => 'Live TV';

  @override
  String get continueWatchingAndNextUp => 'Jatka katselua ja seuraavaksi';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Ladataan $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Ladataan $fileName';
  }

  @override
  String get nextEpisode => 'Seuraava jakso';

  @override
  String get moreFromThisSeason => 'Lisää tältä kaudelta';

  @override
  String get playerTooltipPlaybackSpeed => 'Toistonopeus';

  @override
  String get playerTooltipCastControls => 'Cast ohjaimet';

  @override
  String get playerTooltipPlaybackQuality => 'Bittinopeus';

  @override
  String get playerTooltipEnterFullscreen => 'Siirry koko näytön tilaan';

  @override
  String get playerTooltipExitFullscreen => 'Poistu koko näytöstä';

  @override
  String get playerTooltipFloatOnTop => 'Kellu päälle';

  @override
  String get playerTooltipExitFloatOnTop => 'Poista float päällä';

  @override
  String get playerTooltipPictureInPicture => 'Kuva kuvassa';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Poistu kuva kuvassa -tilasta';

  @override
  String get playerPlayingInPictureInPicture => 'Toisto kuva kuvassa -tilassa';

  @override
  String get playerTooltipLockLandscape => 'Lukko maisema';

  @override
  String get playerTooltipUnlockOrientation => 'Salli pyöritys';

  @override
  String get playerTooltipPrevious => 'Edellinen';

  @override
  String get playerTooltipSeekBack => 'Hyppää taaksepäin';

  @override
  String get playerTooltipSeekForward => 'Hyppää eteenpäin';

  @override
  String get playerTooltipMinimize => 'Pienennä soitin';

  @override
  String get miniPlayerOpenPlayer => 'Avaa soitin';

  @override
  String get contextMenuMarkWatched => 'Merkitse katsotuksi';

  @override
  String get contextMenuMarkUnwatched => 'Merkitse katsomattomaksi';

  @override
  String get contextMenuAddToFavorites => 'Lisää suosikkeihin';

  @override
  String get contextMenuRemoveFromFavorites => 'Poista suosikeista';

  @override
  String get contextMenuGoToSeason => 'Siirry kauteen';

  @override
  String get contextMenuGoToSeries => 'Siirry sarjaan';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Piilota Jatka katselua osiosta';

  @override
  String get contextMenuHideFromNextUp => 'Piilota Seuraavaksi osiosta';

  @override
  String get contextMenuAddToCollection => 'Lisää kokoelmaan';

  @override
  String get contextMenuRemoveFromCollection => 'Poista Kokoelmasta';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Poistatko $item kohteen $collection kokoelmasta? Kohde säilyy kirjastossasi.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Poistaminen kokoelmasta epäonnistui';

  @override
  String get settingsAdministrationSubtitle =>
      'Siirry palvelimen hallintapaneeliin';

  @override
  String get settingsDynamicContent => 'Dynaaminen sisältö';

  @override
  String get settingsDynamicContentSubtitle =>
      'Mediapalkki ja visuaaliset peittokuvat';

  @override
  String get settingsAboutSubtitle =>
      'Sovelluksen versio, lakitiedot ja krediitit';

  @override
  String get settingsSortServersBy => 'Lajittele palvelimet';

  @override
  String get settingsLastUsed => 'Viimeksi käytetty';

  @override
  String get settingsAlphabetical => 'Aakkosellinen';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Salli itse allekirjoitetut varmenteet';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Luota palvelimiin, jotka käyttävät itseallekirjoitettuja tai yksityisen varmentajan TLS-varmenteita. Ota käyttöön vain hallitsemillesi palvelimille. Tämä poistaa varmenteiden varmentamisen käytöstä kaikissa yhteyksissä.';

  @override
  String get untrustedServerCertificate =>
      'Tämän palvelimen varmenne ei ole luotettu. Jos se on oma palvelimesi ja käyttää itse allekirjoitettua tai yksityistä varmennetta, voit sallia sen täällä.';

  @override
  String get clientCertTitle => 'Asiakas varmenne';

  @override
  String clientCertHost(String host) {
    return 'Varmenne $host:lle';
  }

  @override
  String get clientCertChooseFile => 'Valitse tiedosto';

  @override
  String get clientCertPassword => 'Varmenteen salasana';

  @override
  String get clientCertStartUpload => 'Lähetä puhelimesta';

  @override
  String get clientCertUploadHint =>
      'Skannaa tämä koodi puhelimellasi tai avaa osoite puhelimesi selaimessa, valitse sitten tiedosto ja syötä sen salasana.';

  @override
  String get clientCertStopUpload => 'Älä odota';

  @override
  String get clientCertNoFileData =>
      'Tiedostoa ei voitu lukea. Yritä uudelleen.';

  @override
  String get clientCertPickFailed => 'Tiedostonvalintaikkunaa ei voitu avata.';

  @override
  String get clientCertUploadFailed =>
      'Lataussivua ei voitu avata. Yritä uudelleen.';

  @override
  String get clientCertNoSecureStorage =>
      'Tällä laitteella ei ole suojattua tallennustilaa, joten varmennetta ei voi tallentaa. Asenna Linuxissa libsecret ja yritä uudelleen.';

  @override
  String get clientCertDecodeFailed =>
      'Tiedostoa ei voitu lukea varmenteena. Varmista, että tiedostomuoto on .p12 tai .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Tuo salasana ei avaa tätä varmennetta.';

  @override
  String get clientCertRequired =>
      'Tämä palvelin vaatii sertifikaatin (mTLS). Lisää sellainen jotta voit jatkaa.';

  @override
  String clientCertExpired(String date) {
    return 'Tämän palvelimen varmenne vanhentui $date. Vaihda se, jotta voit jatkaa.';
  }

  @override
  String get clientCertAddButton => 'Lisää sertifikaatti';

  @override
  String get settingsClientCertificates => 'Asiakasvarmenteet';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikaatit, jotka tämä sovellus esittää niille palvelimille, jotka niitä vaativat (mTLS)';

  @override
  String get clientCertSubject => 'Aihe';

  @override
  String clientCertExpires(String date) {
    return 'Voimassaolo päättyy $date';
  }

  @override
  String get clientCertReplace => 'Korvaa';

  @override
  String get clientCertAdd => 'Lisää varmenne';

  @override
  String get clientCertAddHostPrompt =>
      'Mille palvelinpalvelimelle tarvitaan varmenne?';

  @override
  String get itemBlockedByParentalControls => 'Tätä ei ole saatavilla';

  @override
  String get blockedRatingsCeilingHint =>
      'Arvostelun estäminen estää myös kaikki sitä korkeammat arvostelut.';

  @override
  String get blockedRatingsUnrankedSection => 'Estää vain sen';

  @override
  String get settingsHomePage => 'Kotisivu';

  @override
  String get settingsTwentyFourHourClock => '24 tunnin kello';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Käytä 24 tunnin ajan muotoilua kaikkialla, missä kello näkyy';

  @override
  String get settingsDateFormat => 'Päivämäärämuoto';

  @override
  String get settingsDateFormatDescription =>
      'Valitse kalenterin ja julkaisupäivien osalta joko kuukausi-päivä-, päivä-kuukausi- tai paikallisen oletusasetuksen';

  @override
  String get dateFormatSystem => 'Kieliasetuksen oletusarvo';

  @override
  String get dateFormatMonthDay => 'Kuukausi / Päivä (10. marraskuuta)';

  @override
  String get dateFormatDayMonth => 'Päivä / Kuukausi (10. marraskuuta)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Näytä sekoituspainike navigointipalkissa';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Näytä genre painike navigointipalkissa';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Näytä suosikit painike navigointipalkissa';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Näytä ”Live TV” -painike navigointipalkissa, kun palvelimella on Live TV -kirjasto';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Näytä kirjastot painike navigointipalkissa';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Näytä Seerr painike navigointipalkissa';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Näytä tekstit aina ylänavigointipalkissa';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Vaihda etusivun näkyvyys kirjastoittain. Käynnistä Moonfin uudelleen, jotta muutokset tulevat voimaan.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediapalkki ja paikalliset esikatselut';

  @override
  String get settingsVisualOverlays => 'Visuaaliset peittokuvat';

  @override
  String get settingsSeasonalSurprise => 'Kauden yllätys';

  @override
  String get useNativeEmulator => 'Alkuperäinen emulointi';

  @override
  String get useNativeEmulatorSubtitle =>
      'Pelaa pelejä natiivi ytimillä EmulatorJS verkkosoittimen sijaan';

  @override
  String get emulatorCores => 'Emulaattoriytimet';

  @override
  String get emulatorCoresSubtitle =>
      'Lataa järjestelmät, joilla pelejä voi pelata suoraan';

  @override
  String get emulatorCoresDescription =>
      'Valitse asennettavat järjestelmät. Ytimet tarjoaa libretro projekti ja niiden avulla pelit toimivat natiivisti selaimessa katselun sijaan.';

  @override
  String get emulatorCoreDownloading => 'Lataaminen';

  @override
  String get emulatorCoreUnavailable => 'Ei saatavilla tälle laitteelle';

  @override
  String get emulatorCoreDownloadFailed =>
      'Ydintiedostoa ei voitu ladata. Tarkista verkkoyhteytesi ja yritä uudelleen.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Palauta $system asetukset oletusarvoihin';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Asetukset on palautettu oletusarvoihin.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Asetuksia ei voitu palauttaa. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get downloadedGames => 'Ladatut pelit';

  @override
  String get downloadedGamesSubtitle => 'Vapauta pelitiedostojen viemää tilaa';

  @override
  String get downloadedGamesDescription =>
      'Pelit kopioidaan tälle laitteelle ennen niiden pelaamista. Poista läpipelaamasi pelit vapauttaaksesi tilaa. Tallennukset säilytetään palvelimella eikä niitä poisteta.';

  @override
  String get downloadedGamesEmpty =>
      'Tähän laitteeseen ei ole vielä ladattu yhtään peliä.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count peliä, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Poista kaikki';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Haluatko poistaa $title tästä laitteesta? Se ladataan uudelleen, kun seuraavan kerran toistat sen.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Haluatko poistaa kaikki ladatut pelit tästä laitteesta? Ne ladataan uudelleen, kun pelaat niitä seuraavan kerran.';

  @override
  String get settingsHigh => 'Korkea';

  @override
  String get settingsLow => 'Matala';

  @override
  String get settingsCustomPath => 'Mukautettu polku';

  @override
  String get settingsEnterDownloadFolderPath => 'Anna latauskansion polku';

  @override
  String get settingsConcurrentDownloads => 'Samanaikaiset lataukset';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Enimmäismäärä kerralla ladattavia kohteita.';

  @override
  String get settingsAppInfo => 'SOVELLUSTIEDOT';

  @override
  String get settingsReportAnIssue => 'Ilmoita ongelmasta';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Avaa ongelmanseuranta GitHubissa';

  @override
  String get settingsJoinDiscord => 'Liity Discordiin';

  @override
  String get settingsJoinDiscordSubtitle => 'Keskustele yhteisön kanssa';

  @override
  String get settingsJoinTheDiscord => 'Liity Discordiin';

  @override
  String get settingsSupportMoonfin => 'Tue Moonfin:ä';

  @override
  String get settingsSupportMoonfinSubtitle => 'Tarjoa kahvi kehittäjälle';

  @override
  String get settingsLegal => 'OIKEUDELLISET JUTUT';

  @override
  String get settingsLicenses => 'Lisenssit';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avoimen lähdekoodin lisenssi ilmoitukset';

  @override
  String get settingsPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kuinka Moonfin käsittelee tietojasi';

  @override
  String get settingsCheckForUpdates => 'Tarkista päivitykset';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Tarkista viimeisin Moonfin julkaisu';

  @override
  String get settingsBoth => 'Molemmat';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Sekoita sisältötyyppisuodatin';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Ääniraidat, käsittely ja läpivientivaihtoehdot';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automaattinen toisto ja sekvenssi';

  @override
  String get settingsSyncplaySubtitle =>
      'Katso ystävien kanssa tällä palvelimella, kaikki samassa tahdissa';

  @override
  String get settingsSkipIntrosAndOutros => 'Ohitetaanko introt ja loppupalat?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segmentit';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Mediasegmentin ajastin';

  @override
  String get settingsProgressBar => 'Edistymispalkki';

  @override
  String get settingsTimer => 'Ajastin';

  @override
  String get settingsNone => 'Ei mitään';

  @override
  String get settingsSkipButtonAutoHide =>
      'Piilota Ohituspainike Automaattisesti';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Piilota ”Ohita intro ja outro” -painike automaattisesti muutaman sekunnin kuluttua.';

  @override
  String get settingsPromptUser => 'Kehota käyttäjää';

  @override
  String get settingsSkip => 'Ohita';

  @override
  String get settingsDoNothing => 'Älä tee mitään';

  @override
  String get settingsMaxBitrateDescription =>
      'Rajoita suoratoiston bittinopeus. Tämän kynnyksen ylittävä sisältö muunnetaan sopivaksi.';

  @override
  String get settingsMaxResolutionDescription =>
      'Rajoita soittimen pyytämää enimmäisresoluutiota. Korkeamman resoluution sisältö transkoodataan alaspäin.';

  @override
  String get settingsPlayerZoomDescription =>
      'Miten video skaalautuu ruudulle. Zoomaa täyttöön suurentaa kuvaa, kunnes se täyttää ruudun ja leikkaa reunat pois. Se ei tunnista mustia palkkeja.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Toistomoottori (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Valitse oletustoistomoottori Android TV laitteissa. Muutokset koskevat seuraavaa toistokertaa.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (suositus)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (perintö)';

  @override
  String get settingsRedetectDisplay => 'Näytä uudelleen-toiminto';

  @override
  String get settingsRedetectDisplayDescription =>
      'Kysy televisiolta uudelleen, mitä HDR muotoja se tukee. Käytä tätä, jos Dolby Vision tai HDR10 nimikkeitä transkoodataan sen jälkeen, kun televisio tai vahvistin kytkettiin päälle myöhässä.';

  @override
  String get settingsDisplayIsSdr => 'Televisiossani ei ole HDR-tukea';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Älä muistuta tämän näytön HDR-tukea.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Näyttö tunnistettu uudelleen: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR-muotoja ei havaittu';

  @override
  String get settingsDisplayMarkedSdr => 'Näytä tallennettuna SDR-muodossa';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Varavaihtoehto';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision nimikkeiden käyttäytyminen laitteissa, joissa ei ole Dolby Vision dekoodausta.';

  @override
  String get settingsAskEachTime => 'Kysy joka kerta';

  @override
  String get settingsPreferHdr10Fallback => 'Suosi HDR10 varausvaihtoehtoa';

  @override
  String get settingsPreferServerTranscode => 'Suosi palvelimen transkoodausta';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profiili 7 Suoratoisto';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Ohjaa, ohjataanko Dolby Vision profiili 7 parannuskerroksen streameja.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Käytössä';

  @override
  String get settingsDisabledPreferTranscode => 'Pois';

  @override
  String get settingsResumeRewindDescription =>
      'Kun toistoa jatketaan (Jatka katselua sivulta tai mediakohdesivulta), kuinka monta sekuntia tulee kelata taaksepäin?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kun toistoa jatketaan taukopainikkeen painamisen jälkeen, kuinka monta sekuntia tulee kelata taaksepäin?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Kuinka monta sekuntia palataan taaksepäin kelauspainikkeen painamisen jälkeen.';

  @override
  String get settingsOneSecond => '1 sekunti';

  @override
  String get settingsThreeSeconds => '3 sekuntia';

  @override
  String get settingsFortyFiveSeconds => '45 sekuntia';

  @override
  String get settingsSixtySeconds => '60 sekuntia';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Kuinka monta sekuntia hyppää eteenpäin eteenpäinkelauspainikkeen painamisen jälkeen.';

  @override
  String get settingsHideControlsAfter =>
      'Piilota hallintapainikkeet sen jälkeen, kun';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kuinka kauan ohjauselementit pysyvät ruudulla viimeisen painikkeen painalluksen, napautuksen tai hiiren liikkeen jälkeen.';

  @override
  String get settingsHdrControlsDimming => 'HDR tilan himmennysohjaimet';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Valkoinen näyttää huomattavasti kirkkaammalta HDR-videon vieressä, joten soittimen säätimet himmentävät kuvaa tämän verran videon toiston aikana.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bittivirta AC3 ulkoiseen dekooderiin';

  @override
  String get settingsCinemaMode => 'Elokuvatila';

  @override
  String get settingsCinemaModeSubtitle =>
      'Toista trailereita/esivideoita ennen pääominaisuutta';

  @override
  String get settingsCinemaModeEpisodes => 'Elokuvamoodi jaksoille';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Katso myös mainosvideot ennen TV-jaksoja';

  @override
  String get settingsNextUpDisplayDescription =>
      'Laajennettu näyttää täyden kortin jakson kuvituksella ja kuvauksella. Minimi näyttää kompaktin lähtölaskentapeittokuvan. Pois käytöstä piilottaa kehotteen kokonaan.';

  @override
  String get settingsShort => 'Lyhyt';

  @override
  String get settingsLong => 'Pitkä';

  @override
  String get settingsVeryLong => 'Erittäin pitkä';

  @override
  String get settingsVideoStartDelay => 'Videon aloitusviive';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Suora TV lähetys';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Ota suora toisto käyttöön live TV:ssä';

  @override
  String get settingsOpenGroups => 'Järjestä Watch Partyt';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Aloita uusi projekti tai liity jo käynnissä olevaan projektiin';

  @override
  String get settingsSyncplayEnabled => 'Watch Party';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Katso ystävien kanssa tällä palvelimella, kaikki samassa tahdissa';

  @override
  String get settingsSyncplayButton => 'Näytä Watch Parties painike';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Näytä Watch Party painike navigointipalkissa';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Edistynyt korjaus';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Viivästykset ja ylimääräinen siirtymä';

  @override
  String get settingsSyncplaySyncCorrection => 'Synkronointikorjaus';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Sopeuta tämän laitteen toiminta huoneen olosuhteisiin';

  @override
  String get settingsSyncplaySpeedToSync => 'Synkronoinnin nopeus';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Toista hieman nopeammin tai hitaammin, jotta pysyt mukana';

  @override
  String get settingsSyncplaySkipToSync => 'Ohita synkronointi';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Siirry eteenpäin, kun se on liian kaukana';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Miniminopeusviive';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Suurin nopeuden viive';

  @override
  String get settingsSyncplaySpeedDuration => 'Nopeuden kesto';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimiajastin Ohitukselle';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ylimääräinen offset';

  @override
  String get onNow => 'Käytössä Nyt';

  @override
  String get collections => 'Kokoelmat';

  @override
  String get lastPlayed => 'Viimeksi pelattu';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Äskettäin lisätty $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Äskettäin julkaistut: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Toista seuraava jakso automaattisesti';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Toista seuraava jakso automaattisesti, kun se on saatavilla.';

  @override
  String get skipSilenceTitle => 'Ohita hiljaisuus';

  @override
  String get skipSilenceSubtitle =>
      'Ohita automaattisesti äänettömät ääniosat, jos suoratoisto tukee sitä.';

  @override
  String get allowExternalAudioEffectsTitle => 'Salli ulkoiset äänitehosteet';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Salli taajuuskorjain ja tehostesovellusten (esim. Wavelet) liittää Media3 toistoistuntoihin.';

  @override
  String get disableTunnelingTitle => 'Poista tunnelointi käytöstä';

  @override
  String get disableTunnelingSubtitle =>
      'Pakota ei tunneloitu toisto. Hyödyllinen laitteissa, joissa tunneloidaan audio /videokatkoksia.';

  @override
  String get enableTunnelingTitle => 'Ota tunnelointi käyttöön';

  @override
  String get enableTunnelingSubtitle =>
      'Edistynyt. Reitittää äänen ja videon kytketyn laitteistopolun kautta. Pois päältä oletuksena, koska se aiheuttaa ääni- ja videokatkoksia joillakin laitteilla.';

  @override
  String get mapDolbyVisionP7Title =>
      'Toista Dolby Vision profiili 7 aina HDR10 muodossa';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Ohita profiilin 8 muuntaminen ja muunna Dolby Vision profiilin 7 virrat HDR10 yhteensopivaksi HEVC muodoksi. Käytä tätä, jos muunnettuja virtoja katsottaessa kuva näyttää virheelliseltä.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Toista Dolby Vision ja HDR10+ HDR10+ -muodossa';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Poista Dolby Vision -taso videoista, joissa on myös HDR10+. Ota tämä käyttöön, jos kyseiset videot toistuvat äänellä mutta mustalla ruudulla.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Käytä upotettuja tekstitystyyppejä';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Käytä tekstitysrataan upotettuja värejä, fontteja ja sijoittelua. Poista käytöstä tekstitystyyliasetusten käyttö sen sijaan.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Käytä upotettujen tekstitysten fonttikokoja';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Käytä tekstitysrataan upotettuja kirjasinkokoisia vihjeitä. Poista käytöstä tekstityskoon käyttö tyyliasetuksistasi.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Näytä median tiedot';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Näytä valitun kohteen tiedot kirjastosivujen yläosassa.';

  @override
  String get libraryCardTitles => 'Julisteiden alla olevat otsikot';

  @override
  String get libraryCardTitlesDescription =>
      'Näytä kunkin teoksen nimi ja tiedot kuvan alla kirjaston ruudukossa.';

  @override
  String get useDetailedSubHeadings => 'Käytä yksityiskohtaisia alaotsikoita';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Näytä yksityiskohtainen tai pieni alarivi kirjastosivuilla.';

  @override
  String get savedThemesDeleteDialogTitle => 'Poistetaanko tallennettu teema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Poistetaanko \"$themeName\" tämän laitteen välimuistista?';
  }

  @override
  String get themeStore => 'Teemakauppa';

  @override
  String get themeStoreSubtitle => 'Selaa ja tallenna yhteisön teemoja';

  @override
  String get themeStoreDescription =>
      'Tallenna teema, niin voit käyttää sitä muiden tallentamiesi teemojen tapaan.';

  @override
  String get themeStoreEmpty => 'Teemoja ei ole juuri nyt saatavilla.';

  @override
  String get themeStoreLoadFailed =>
      'Teemakauppaa ei voitu ladata. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get themeStoreSave => 'Tallenna';

  @override
  String get themeStoreSaveAndApply => 'Tallenna ja ota käyttöön';

  @override
  String get themeStoreSaved => 'Tallennettu';

  @override
  String get themeStoreInvalidMessage => 'Tätä teemaa ei voitu ladata.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Tätä teemaa ei voitu ladata. Tarkista verkkoyhteytesi ja yritä uudelleen.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Teema \"$themeName\" tallennettu.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" poistettiin tältä laitteelta.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Ei voitu poistaa \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Tallennetut Teemat';

  @override
  String get savedThemesEmpty =>
      'Tälle palvelimelle ei löytynyt tallennettuja teemoja.';

  @override
  String get savedThemesListDescription =>
      'Palvelimeltasi peräisin olevat teemat ja ne, jotka tallensit Teemakaupasta. Vain Teemakaupan teemia voidaan poistaa täällä.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Tällä hetkellä aktiivinen';
  }

  @override
  String get savedThemesDeleteTooltip => 'Poista tallennettu teema';

  @override
  String get savedThemesManageSubtitle =>
      'Hallinnoi ladattuja laajennusteemoja tällä laitteella';

  @override
  String get themePreview => 'Esikatselu';

  @override
  String get themePreviewKeep => 'Säilytä';

  @override
  String get themePreviewRevert => 'Palauta';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName sillä on oma ulkoasunsa';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Käytetäänkö samaa asettelua myös tällä laitteella? Se muuttuu: $settings.';
  }

  @override
  String get themeLayoutUse => 'Käytä sen asettelua';

  @override
  String get themeLayoutKeepMine => 'Pidä omani';

  @override
  String get themeLayoutRestore => 'Palauta edellinen asettelu';

  @override
  String get themeLayoutScreens => 'Tietosivun asettelu';

  @override
  String get themeLayoutMediaBar => 'Mediapalkin Asettelu';

  @override
  String get themeScreenLayouts => 'Käytä teeman asettelua';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName järjestää mediapalkin omalla tavallaan edellä olevan tilan sijaan';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName muotoilee tämän sivun omalla tavallaan edellä olevan tyylin sijaan';
  }

  @override
  String get themeEditor => 'Teeman editori';

  @override
  String get themeEditorSubtitle => 'Avaa Moonfin teemaeditori selaimessasi';

  @override
  String get homeScreen => 'Kotinäyttö';

  @override
  String get bottomBar => 'Alapalkki';

  @override
  String get homeRowsStyleClassic => 'Klassinen';

  @override
  String get homeRowsStyleModern => 'Moderni';

  @override
  String get homeRowsStyleCarousel => 'Karuselli';

  @override
  String get homeRowsSection => 'Kotirivit';

  @override
  String get rowsType => 'Rivien tyyppi';

  @override
  String get rowsTypeDescription =>
      'Klassinen säyttää rivikohtaisen kuvatyypin ja tietojen peittokuvan. Moderni käyttää pystytaustakuvapohjaisia rivejä. Karuselli lisää yksityiskohtapaneelin kunkin rivin alle.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Modernit kortit ”Omat mediat” -rivillä';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Näytä muokattavia julisteita, jotka syventävät aihepiiriä. Poista tämä asetus käytöstä, jos haluat, että pikkukuvat näytetään aina vaakasuunnassa.';

  @override
  String get homeRowsAllRows => 'Kaikki rivit';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Käytetään riveillä, joille olet valinnut vaihtoehdon Käytä tätä asetusta kaikille riveille';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kuva korteista riveittäin, kun olet valinnut Käytä tätä asetusta kaikkiin riveihin';

  @override
  String get homeRowTypeCarouselDescription => 'Tietopaneeli rivien alla';

  @override
  String get homeRowTypeModernDescription => 'Lyhyt seloste kortin alla';

  @override
  String get homeRowTypeClassicDescription =>
      'Valitse kuvatyyppi. Tiedot näkyvät aloitussivun yläosassa';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kortit säilyttävät muotonsa, ei yksityiskohtia';

  @override
  String get homeRowFollowAllRows => 'Seuraa kaikkia rivejä';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type juuri nyt';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Seuraa kaikkia rivejä ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Lisätietoja';

  @override
  String get homeRowDetailsOff => 'Tiedot pois';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Näytä valitun kohteen tiedot rivin alla olevassa paneelissa';

  @override
  String get homeRowDetailsModernDescription =>
      'Näytä valitun kohteen arviot ja yleiskatsaus sen kortin alla';

  @override
  String get homeRowDetailsClassicDescription =>
      'Näytä valitun kohteen tiedot Etusivun yläosassa';

  @override
  String get homeRowImageTypeDescription => 'Tämän rivin korttikuva';

  @override
  String get homeRowOptions => 'Vaihtoehdot';

  @override
  String get homeRowShowOnHome => 'Näytä etusivulla';

  @override
  String get homeRowMusicNote =>
      'Musiikkikokoelmien kansikuvat ovat aina neliönmuotoisia, eikä niissä näy yksityiskohtia. Siksi et voi valita tässä karusellia, kuvatyyppiä tai yksityiskohtia.';

  @override
  String get homeRowMyMediaNote =>
      'Oma Media pitää kirjastolaatikkonsa eikä näytä koskaan tietoja, joten Karusellia, Kuvatyyppiä ja Tietoja ei tarjota täällä.';

  @override
  String get homeRowMergedNextUpNote =>
      'Rivi on yhdistetty Jatka katsomista kohtaan ja sillä on sama ulkoasu.';

  @override
  String get sortOrder => 'Lajittelujärjestys';

  @override
  String get ascending => 'Nouseva';

  @override
  String get descending => 'Laskeutuva';

  @override
  String get displayFavoritesRows => 'Näytä suosikkirivit';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Näytä suosikkielokuvat, sarjat ja muut suosikkirivit Etusivu osioissa.';

  @override
  String get favoritesRowSorting => 'Suosikkirivien lajittelu';

  @override
  String get favoritesRowSortingDescription =>
      'Lajittele Suosikit rivit lisäyspäivän, julkaisupäivän, aakkosjärjestyksen ja muiden mukaan.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Lajittele Suosikit-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get displayCollectionsRows => 'Näytä kokoelmarivit';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Näytä kokoelmarivit aloitusnäytön osioissa.';

  @override
  String get collectionsRowSorting => 'Kokoelmat rivien lajittelu';

  @override
  String get collectionsRowSortingDescription =>
      'Lajittele kokoelmien rivit lisäyspäivän, julkaisupäivän, aakkosjärjestyksen ja muiden mukaan.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Lajittele Kokoelmat-taulukon rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get collectionsRowShowEpisodes => 'Näytä yksittäiset jaksot';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Laajenna TV-sarjoja, jotta jokainen jakso näkyy erikseen.';

  @override
  String get displayGenresRows => 'Näytä Genrerivit';

  @override
  String get displayGenresRowsSubtitle => 'Näytä Genrerivit Kotiosioissa.';

  @override
  String get genresRowSorting => 'Genret Rivilajittelu';

  @override
  String get genresRowSortingDescription =>
      'Lajittele Genres rivit lisäyspäivän, julkaisupäivän, aakkosjärjestyksen ja muiden mukaan.';

  @override
  String get genresRowSortOrderDescription =>
      'Lajittele Genre rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get genresRowItems => 'Kohteet Genre rivillä';

  @override
  String get genresRowItemsDescription =>
      'Näytä elokuvat, sarjat tai molemmat Genret riveillä.';

  @override
  String get displayStudiosRows => 'Display Studiorivi';

  @override
  String get displayStudiosRowsSubtitle => 'Näytä Studiorivi Kotiosiossa.';

  @override
  String get sinceYouWatched => 'Koska sinä Katsoit';

  @override
  String get sinceYouWatchedRowTitle => 'Koska katsoit';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Koska katsoit \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Koska katsoit rivi $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Näytä rivit, jotka olet katsonut';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Näytä ja muokkaa katsomiasi rivejä Etusivun osioissa.';

  @override
  String get sinceYouWatchedSource => 'Suosituksen lähde';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Valitse suosituslähde (Moonfin Recommends mukautettu paikallinen algoritmi, Palvelin Suosittelee medialaitteeltasi tai TMDb:n samankaltaisuusmittarit. Huomaa: Verkkosuositukset vaativat Seerr integraation).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin suosittelee';

  @override
  String get sinceYouWatchedSourceServer => 'Palvelin suosittelee';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb:n samankaltaisuus';

  @override
  String get sinceYouWatchedSourceType => 'Lähdetyyppi';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Valitse suositeltavien tuotteiden tyyppi';

  @override
  String get sinceYouWatchedSourceItem => 'Lähdekohde';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Valitse, mihin lähde-eriin suositukset perustuvat';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Viimeksi katsotut';

  @override
  String get sinceYouWatchedNumRows => 'Lisättävien rivien määrä';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Valitse, kuinka monta Siitä lähtien, kun katsoit -riviä haluat näyttää (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Sisällytä aiemmin katsotut';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Sisällytä katsotut kohteet suosituksiin';

  @override
  String get studiosRowSorting => 'Studiorivi -lajittelu';

  @override
  String get studiosRowSortingDescription =>
      '”Studiorivi” -nimiset, äskettäin lisätyt ja paljon muuta.';

  @override
  String get studiosRowSortOrderDescription =>
      'Valitse lajittelujärjestys: nouseva tai laskeva.';

  @override
  String get selectStudiosToInclude => 'Valitse sisällytettävät Studiot';

  @override
  String get selectStudiosToIncludeDescription =>
      'Valitse, mitkä studiot tulisi sisällyttää aloitusriville.';

  @override
  String get selectAllStudios => 'Valitse kaikki';

  @override
  String get deselectAllStudios => 'Poista kaikki valinnat';

  @override
  String get tvStudiosFilter => 'TV-studiot';

  @override
  String get movieStudiosFilter => 'Elokuvastudiot';

  @override
  String get selectedStudiosFilter => 'Valitut studiot';

  @override
  String get unselectedStudiosFilter => 'Valitsemattomat studiot';

  @override
  String get filtersHeader => 'Suodattimet';

  @override
  String get showHeader => 'Näytä';

  @override
  String get displayPlaylistsRows => 'Näytä soittolistarivit';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Näytä soittolistarivit aloitusnäytön osioissa.';

  @override
  String get playlistsRowSorting => 'Soittolistarivien järjestys';

  @override
  String get playlistsRowSortingDescription =>
      'Järjestä soittolistarivit lisäyspäivän, julkaisupäivän, aakkosten ja muiden perusteiden mukaan.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Lajittele soittolistan rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get playlistsRowShowEpisodes => 'Näytä yksittäiset jaksot';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Laajenna TV-sarjat, jotta jokainen jakso näkyy erikseen.';

  @override
  String get displayAudioRows => 'Näytä äänirivit';

  @override
  String get displayAudioRowsSubtitle =>
      'Näytä äänirivit aloitusnäytön osioissa.';

  @override
  String get audioRowsSorting => 'Äänirivien järjestys';

  @override
  String get audioRowsSortingDescription =>
      'Järjestä äänirivit lisäyspäivän, julkaisupäivän, aakkosten ja muiden perusteiden mukaan.';

  @override
  String get audioRowsSortOrderDescription =>
      'Lajittele ääni-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get sorting => 'Lajittelu';

  @override
  String get imdbRowsSorting => 'IMDb:n rivien lajittelu';

  @override
  String get imdbRowsSortingDescription =>
      'Lajittele IMDb-rivit nimen, julkaisupäivän, arvosanan ja muiden kriteerien mukaan.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Lajittele IMDb-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get tmdbRowsSorting => 'TMDB:n rivien lajittelu';

  @override
  String get tmdbRowsSortingDescription =>
      'Lajittele TMDB-rivit nimen, julkaisupäivän, arvosanan ja muiden kriteerien mukaan.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Lajittele TMDB-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get seerrRowsSorting => 'Seerr-rivilajittelu';

  @override
  String get seerrRowsSortingDescription =>
      'Lajittele Seerr-rivit nimen, julkaisupäivän, arvosanan ja muiden kriteerien mukaan.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Lajittele Seerr-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get externalRowSortDefault => 'Oletus (luettelon järjestys)';

  @override
  String get externalRowSortName => 'Nimi';

  @override
  String get externalRowSortReleaseDate => 'Julkaisupäivä';

  @override
  String get externalRowSortRating => 'Arvostelu';

  @override
  String get externalRowSortPopularity => 'Suosio';

  @override
  String get externalRowSortShuffle => 'Sekoita';

  @override
  String get audioPlaylists => 'Äänisoittolistat';

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get layout => 'Asettelu';

  @override
  String get theme => 'Teema';

  @override
  String get keyboard => 'Näppäimistö';

  @override
  String get navButtons => 'Painikkeet';

  @override
  String get rendering => 'Renderöinti';

  @override
  String get mpvConfiguration => 'MPV määritykset';

  @override
  String get cardSize => 'Kortin Koko';

  @override
  String get externalPlayerApp => 'Ulkoinen Toistosovellus';

  @override
  String get externalPlayerAppDescription =>
      'Määritä ulkoinen soitin, niin pitkä painallus tarjoaa toistovaihtoehdon';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Näytä sovelluksen valitsin, kun toisto alkaa.';

  @override
  String get loadingInstalledPlayers => 'Ladataan asennettuja soittimia...';

  @override
  String get connection => 'Yhteys';

  @override
  String get locallyDecodedCodecs => 'Paikallisesti dekoodatut koodekit';

  @override
  String get transcodeTargetCodecs => 'Transkoodauksen kohdekoodekit';

  @override
  String get passthrough => 'Läpivienti';

  @override
  String get supportedOnThisDevice => 'Tuettu tässä laitteessa';

  @override
  String get notSupportedOnThisDevice => 'Ei tueta tässä laitteessa';

  @override
  String get mediaPlayerBehavior => 'Mediasoittimen käyttäytyminen';

  @override
  String get playbackEnhancements => 'Toiston parannukset';

  @override
  String get alwaysOn => 'Aina päällä.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Korvaa Skip Outro Next Up näytöllä';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Näytä Next Up peittokuva Ohita Outro painikkeen sijaan.';

  @override
  String get playerRouting => 'Soittimen reititys';

  @override
  String get preferSoftwareDecoders =>
      'Suosittele ohjelmistopohjaisia dekoodereita';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Käytä FFmpeg (audio) ja libgav1 (AV1) ennen laitteistodekoodeja. Poista käytöstä, jos HDMI äänen läpivienti katkeaa.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC:n suora toisto (ohjelmistopohjainen dekoodaus)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Toista HEVC jopa 1080p alkuperäisestä tiedostosta sen sijaan, että pyytäisit palvelinta koodaamaan sen uudelleen. Tämä Apple TV purkaa sen ohjelmistolla, joten raskaat 10-bit tai korkean bittinopeuden tiedostot saattavat pätkiä.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Suora 4K AV1 -toisto (ohjelmistopohjainen dekoodaus)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Toista AV1 yli 1080p, mukaan lukien HDR10, alkuperäisestä tiedostosta sen sijaan, että pyydät palvelinta transkoodaamaan sen. Tämä laite purkaa AV1 koodauksen ohjelmistolla, joten raskaat 4K- tai korkean bittinopeuden tiedostot saattavat nykiä.';

  @override
  String get cadenceSlowdown => 'Tasainen 24 fps 60 Hz:n televisiossa';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kun Match Frame Rate on pois päältä, toista 24 fps videota 0,1% hitaammin, jotta se sopii televisioon ilman pudotettuja ruutuja. Ei käytetä, kun ääni siirretään vahvistimeen.';

  @override
  String get upscaleLowResolutionVideo =>
      'Paranna alla olevan videon tarkkuutta yli 1080p:n';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Terävöittää SD ja 720p videot sopivaksi näytöllesi. Vaatii iOS, tvOS tai macOS 26 käyttöjärjestelmän ja kuluttaa enemmän virtaa. HDR ja Dolby Vision toistetaan tavalliseen tapaan.';

  @override
  String get upscaleFullHdVideo => 'Paranna 1080p-videon laatua';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Terävöittää 1080p videota yli 1080p näytöillä, kuten 4K televisiossa. Vaatii iOS, tvOS tai macOS 26 käyttöjärjestelmän ja kuluttaa enemmän virtaa. Apple TV:ssä Dolby Atmos Dolby Digital Plus muodossa toistetaan tavallisena tilaäänenä.';

  @override
  String get upscaleAnimationLineArt =>
      'Korkeatasoinen anime, jossa on viivapiirroksia';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Käyttää piirrossaannoille piirretyissä sarjoissa ja kaikessa Anime genressä tehtyä skaalainta, jopa 1080p asti. Vaatii iOS, tvOS tai macOS 26 ja kuluttaa enemmän virtaa.';

  @override
  String get hdrToneMapping => 'HDR-sävyjen kartoitus';

  @override
  String get hdrToneMappingDescription =>
      'Aseta tämä näyttösi maksimikirkkaudelle, ja tätä kirkkaammin masteroidut HDR10 nimikkeet sävykartoitetaan siihen Moonfinissa näytön sijaan. Vaatii tvOS tai macOS 26 käyttöjärjestelmän. Dolby Vision ja HDR10+ toistuvat tavalliseen tapaan. Apple TV:ssä Dolby Atmos Dolby Digital Plus muodossa toistuu tavallisena tilaäänisenä.';

  @override
  String get binauralHeadphones => 'Binauraalinen ääni kuulokkeille';

  @override
  String get binauralHeadphonesSubtitle =>
      'Toistaa 5.1- ja 7.1 äänen 3D stereona, joten tilaääni kuuluu ympäriltäsi. Käytössä vain silloin, kun kuulokkeet on kytketty.';

  @override
  String get atmosSpeakerLayout => 'Atmos kaiuttimien sijoittelu';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Pitää Dolby Atmosin päällä videoissa, jotka Apple TV purkaa itse, kuten AV1. Valitse vahvistimesi tai soundbarisi kaiutinasettelu, tai jätä pois päältä, jos siinä ei ole Atmosia.';

  @override
  String get loudnessTarget => 'Äänenvoimakkuustavoite';

  @override
  String get loudnessTargetDescription =>
      'Nostaa hiljaisesti sekaisin elokuvat ja sarjat tasaiselle voimakkuudelle. Se ei koskaan hiljennä mitään. Kun se on päällä, Atmos toistetaan tavallisena tilaäänena ja siirto tilassa on pois päältä.';

  @override
  String get loudnessTargetStandard => 'Standard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Loud (-16 LUFS)';

  @override
  String get bufferAhead => 'Bufferin Pituus';

  @override
  String get bufferAheadDescription =>
      'Kuinka pitkälle video latautuu sen toiston aikana. Enemmän auttaa heikossa yhteydessä mutta käyttää enemmän tallennustilaa. Suora TV ja transkoodatut videota eivät vaikuta.';

  @override
  String get bufferAheadWholeVideo => 'Koko video';

  @override
  String get cadenceTipTitle => 'Ota käyttöön kuvataajuuden täsmäys';

  @override
  String get cadenceTipMessage =>
      'Tämä video ei toivu sujuvasti television nykyisellä virkistystaajuudella. Avaa Apple TV:ssä Asetukset > Video ja ääni > Sovita sisältö ja ota käyttöön Sovita kuvataajuus.';

  @override
  String get cadenceTipSlowdownHint =>
      'Tai ota käyttöön Tasainen 24 fps 60 Hz televisiossa Moonfin sovelluksessa kohdassa Toisto > Laatu & Purku.';

  @override
  String get useExternalPlayer => 'Käytä aina ulkoista soitinta';

  @override
  String get useExternalPlayerSubtitle =>
      'Avaa videon toisto valitsemallasi ulkoisella sovelluksella Android TV:ssä.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV ainoastaan';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Käytä ulkoista soittinta suorana lähetettävän television katseluun ja pidä kaikki muu sisäänrakennetussa soittimessa.';

  @override
  String get automaticQueuing => 'Automaattinen jonotus';

  @override
  String get preferSdhSubtitles => 'Suosi SDH tekstityksiä';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Priorisoi SDH/CC tekstitysraidat, kun valitset automaattisen valinnan.';

  @override
  String get preferTextSubtitles => 'Ensisijaiset tekstitykset';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Aseta tekstipohjaiset tekstitykset (SRT, VTT) etusijalle kuvapohjaisiin muotoihin (PGS, VobSub) nähden.';

  @override
  String get preferExternalSubtitles => 'Käytä ulkoisia tekstityksiä';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Aseta ulkoiset tekstitystiedostot etusijalle upotettuihin tekstitysraitoihin nähden.';

  @override
  String get rewindSubtitles => 'Tekstitykset Short Rewind -sovelluksessa';

  @override
  String get rewindSubtitlesDescription =>
      'Kun tekstitys on pois päältä, 30 sekuntia tai vähemmän taaksepäin kelattaessa tekstitys näkyy, kunnes toisto saavuttaa kyseisen kohdan.';

  @override
  String get quickSubtitleToggle => 'Tekstityksen nopea kytkeminen päälle/pois';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Paina Ylös ohjainten ollessa piilossa tai paina lyhyesti CC-kaukosäätimen painiketta ottaaksesi tekstitykset käyttöön ja pois päältä. Paina pitkään CC valitaksesi raidan.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Napauta tekstityspainiketta kytkeäksesi tekstityksen päälle tai pois päältä. Paina painiketta pitkään valitaksesi ääniraidan.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Paina C tai napsauta tekstityspainiketta ottaaksesi tekstitykset käyttöön tai pois päältä. Paina painiketta pitkään valitaksesi raidan.';

  @override
  String get quickSubtitleToggleToast =>
      'Ilmoitus tekstityksen näyttämisestä tai piilottamisesta';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Näytä lyhyt ilmoitus, kun tekstitystä kytketään nopeasti päälle tai pois päältä.';

  @override
  String get playerSubtitlesOff => 'Tekstitys: Pois päältä';

  @override
  String playerSubtitlesOn(String track) {
    return 'Tekstitykset: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Tekstityksiä ei ole saatavilla';

  @override
  String get webDiagnostics => 'Verkkodiagnostiikka';

  @override
  String get webDiagnosticsTitle => 'Moonfin Verkkodiagnostiikka';

  @override
  String get webDiagnosticsIntro =>
      'Tämän sivun avulla voit diagnosoida selaimen yhteysongelmia (CORS, sekasisältö ja etsintäasetukset).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Havaittu sekasisällön virhe';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Havaittu CORS/Preflight Failure';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin havaitsi HTTPS sivun, joka yrittää kutsua HTTP palvelimen URL osoitetta. Selaimet estävät tämän pyynnön ennen kuin se saavuttaa palvelintasi.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin havaisi selaintason pyyntövirheen, jonka syynä on yleensä puuttuvat CORS- tai preflight-otsikot mediapalvelimella.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Kohde URL osoite: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Yksityiskohta: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Nykyinen ajonaikainen konteksti';

  @override
  String get webDiagnosticsOrigin => 'Alkuperä';

  @override
  String get webDiagnosticsScheme => 'Kaavio';

  @override
  String get webDiagnosticsPluginMode => 'Plugin tila';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skannaus';

  @override
  String get webDiagnosticsForcedServerUrl => 'Pakotettu palvelimen URL osoite';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Oletuspalvelimen URL osoite';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Discovery välityspalvelimen URL osoite';

  @override
  String get notConfigured => 'ei ole määritetty';

  @override
  String get webDiagnosticsMixedContent => 'Sekoitettu sisältö';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Tämä sivu ladataan HTTPS:n kautta, mutta yksi tai useampi määritetty URL on HTTP. Selaimet estävät HTTPS sivuja kutsumasta HTTP rajapintoja.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Korjaus: välitä mediapalvelimesi tai välityspalvelinpäätepisteesi HTTPS:n kautta tai lataa Moonfin HTTP:n yli vain luotetuissa paikallisverkoissa.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Nykyisistä ajonaikaisista asetuksista ei havaittu ilmeisiä sekasisällön määrityksiä.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS tarkistuslista';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Salli selaimen alkuperä kohdassa Access Control Allow Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Sisällytä valtuutus, X Emby Authorization ja X Emby Token kohtaan Access Control Allow Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Näytä sisältöalue ja hyväksyntäalue suoratoistoa ja hakukäyttäytymistä varten.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Palauta numero 204 OPTIONS esitarkastuspyyntöihin.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Esimerkki otsikkokatkelmasta (nginx tyylinen)';

  @override
  String get note => 'Huom';

  @override
  String get webDiagnosticsNonWebNote =>
      'Tämä diagnostiikkareitti on tarkoitettu verkkorakennuksille. Jos näet tämän jollakin toisella alustalla, nämä tarkistukset eivät ehkä päde.';

  @override
  String get backToServerSelect => 'Takaisin palvelinvalintaan';

  @override
  String get signOutAllUsers => 'Kirjaa kaikki käyttäjät ulos';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofonin käyttöoikeus on kielletty pysyvästi. Ota se käyttöön järjestelmäasetuksissa.';

  @override
  String get voiceSearchPermissionRequired =>
      'Äänihaku edellyttää mikrofonin käyttöoikeutta.';

  @override
  String get voiceSearchNoMatch => 'En saanut selvää. Yritä uudestaan.';

  @override
  String get voiceSearchNoSpeechDetected => 'Puhetta ei havaittu.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonivika.';

  @override
  String get voiceSearchNeedsInternet =>
      'Äänihaku edellyttää internetyhteyttä.';

  @override
  String get voiceSearchServiceBusy =>
      'Puhepalvelu on varattu. Yritä uudelleen.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofonin käyttöoikeus on evätty pysyvästi.';

  @override
  String get microphonePermissionDenied => 'Mikrofonin käyttöoikeus on evätty.';

  @override
  String get speechRecognitionUnavailable =>
      'Puheentunnistus ei ole käytettävissä tällä laitteella.';

  @override
  String get openIosRoutePicker => 'Avaa iOS reitinvalitsin';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay reitinvalitsin ei ole käytettävissä tässä laitteessa.';

  @override
  String get videos => 'Videot';

  @override
  String get programs => 'Ohjelmat';

  @override
  String get songs => 'Kappaleet';

  @override
  String get photoAlbums => 'Valokuva albumit';

  @override
  String get photos => 'Valokuvat';

  @override
  String get people => 'Ihmiset';

  @override
  String get recentlyReleasedEpisodes => 'Äskettäin julkaistut jaksot';

  @override
  String get watchAgain => 'Katso uudelleen';

  @override
  String get guestAppearances => 'Vierasesityksiä';

  @override
  String get appearancesSeerr => 'Esiintymiset (Seerr)';

  @override
  String get crewContributionsSeerr => 'Työryhmän osuudet (Seerr)';

  @override
  String get personWebsite => 'Virallinen verkkosivusto';

  @override
  String get watchWithGroup => 'Katso ryhmässä';

  @override
  String get watchPartyGroupSubtitles => 'Tekstitys kaikille';

  @override
  String get watchPartyOwnSubtitles => 'Vapaa valinta';

  @override
  String get watchPartyLobby => 'Aulassa';

  @override
  String get watchPartyUpNextLabel => 'Seuraavaksi';

  @override
  String get watchPartyRoomSettings => 'Huoneen asetukset';

  @override
  String get watchPartyCodeOrLink => 'Huoneen koodi tai kutsulinkki';

  @override
  String get watchPartyCopyInvite => 'Kopioi kutsulinkki';

  @override
  String get watchPartyInviteCopied => 'Kutsulinkki kopioitu';

  @override
  String get watchPartyLetEveryoneVote =>
      'Annetaan kaikkien äänestää elokuvista';

  @override
  String get watchPartyVoteHelp =>
      'Lisää elokuvia, joista kaikki voivat äänestää, ja katso sitten se, jonka haluat. TV-jaksot valitset edelleen itse.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Äänestä sitä, mitä haluat katsoa. Järjestäjä toistaa yhden valinnan.';

  @override
  String get watchPartySearchMovies => 'Hae elokuvia';

  @override
  String get watchPartyNoSuggestions =>
      'Äänestettävissä olevia elokuvia ei ole vielä.';

  @override
  String get watchPartySuggested => 'Lisätty Watch Party äänestykseen';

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
  String get watchPartyUnavailable =>
      'Tämä palvelin ei tue Watch Party -toimintoa.';

  @override
  String get watchPartyRoomCode => 'Huoneen koodi';

  @override
  String get watchPartyStart => 'Aloita watch partyt';

  @override
  String get watchPartyPickTitle =>
      'Avaa jokin nimike ja katso ryhmän kanssa vaihtoehto jotta voit valita mitä kaikki katsovat.';

  @override
  String get watchPartyWaitingForHost =>
      'Odotan, että järjestäjä valitsee jotain.';

  @override
  String get watchPartyShareCode =>
      'Muut liittyvät mukaan tällä koodilla Watch Party -näytöltä.';

  @override
  String get watchPartyReconnecting => 'Yhdistetään uudelleen...';

  @override
  String get watchPartyOffline => 'offline-tilassa';

  @override
  String get watchPartyStartForEveryone => 'Aloitus kaikille';

  @override
  String watchPartyResumeAt(String time) {
    return 'Jatka $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Aloita alusta';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Siitä, mihin $name jäi, on pisimmälle päässyt kukaan täällä.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Aikaisin piste, johon kukaan täällä on päässyt.';

  @override
  String get watchPartyResumeYours =>
      'Siitä, mihin jäit. Kaikki aloittavat siitä.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ihmiset eivät ole vielä aloittaneet sitä.',
      one: '1 kukaan ei ole vielä aloittanut sitä.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Takaisin aulaan';

  @override
  String get watchPartyGuestsCanPause => 'Vieraat voivat toistaa ja keskeyttää';

  @override
  String get watchPartyEnd => 'Päätepiste kaikille';

  @override
  String get watchPartyEnded => 'Watch Party on päättynyt.';

  @override
  String get watchPartyStaged => 'Valittu Watch Partyyn';

  @override
  String watchPartyUpNext(String title) {
    return 'Seuraavaksi: $title';
  }

  @override
  String get watchParties => 'Watch Party';

  @override
  String get watchPartyStartWith => 'Aloita Watch Party';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reaktiot ja äänestys. Toimii Moonbase alustalla.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfinin oma. Muissa Jellyfin sovelluksissa olevat ystävät voivat liittyä mukaan.';

  @override
  String get watchPartyServiceNote =>
      'Voit liittyä molempiin huoneisiin. Tämä valitsee vain sen, jonka avaat.';

  @override
  String get watchPartyDuringParty => 'Watch Partyjen aikana';

  @override
  String get watchPartyChatOverlay => 'Näytä keskustelu videon päällä';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Uudet viestit näkyvät muutaman sekunnin ajan';

  @override
  String get watchPartyAlerts => 'Watch Party ilmoitukset';

  @override
  String get watchPartyAlertsSubtitle =>
      'Kerro minulle, kun joku tällä palvelimella aloittaa sellaisen';

  @override
  String get watchPartyJoinWithCode => 'Liity koodilla';

  @override
  String get watchPartyOnThisServer => 'Tällä palvelimella';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count tällä palvelimella';
  }

  @override
  String get watchPartyRoomsHint =>
      'Liittyäksesi sinun on oltava pääsy kyseiseen kohteeseen. Huone sulkeutuu, kun viimeinen henkilö poistuu sieltä.';

  @override
  String get watchPartyRoomsEmpty =>
      'Täällä näkyvät ne watch partyt , joita voit seurata. Saitko joltakulta koodin? Valitse ”Liity koodilla”.';

  @override
  String get watchPartyPasteHint =>
      'Kutsulinkin liittäminen tähän toimii myös. Puhelimella linkki avaa Moonfin-sovelluksen suoraan Watch Partyihin.';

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
    return '$name:n Watch Partyt';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Kaikki hallitsevat';

  @override
  String get watchPartyVotingNow => 'Äänestys siitä, mitä katsotaan';

  @override
  String get watchPartyNeedsMoonbase =>
      'Watch Party tarvitsee Moonbasen laajennuksen palvelimella';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Pyydä palvelimen ylläpitäjää asentamaan Moonbase laajennus. Jellyfinissä SyncPlay toimii edelleen ilman sitä.';

  @override
  String get watchPartyWrongPin =>
      'Tuo PIN-koodi ei toiminut. Yritä uudelleen.';

  @override
  String get watchPartyTooManyTries => 'Liian monta yritystä. Odota hetki.';

  @override
  String get watchPartyFull => 'Tämä Watch Party on täynnä.';

  @override
  String get watchPartyNoSuchCode =>
      'Missään huoneessa ei ole kyseistä koodia.';

  @override
  String get watchPartyNoAccess =>
      'Sinulla ei ole pääsyä siihen, mitä he katsovat.';

  @override
  String get watchPartyRemoved => 'Järjestäjä poisti sinut Watch Party:stä.';

  @override
  String get watchPartyYours => 'Watch Partysi';

  @override
  String get watchPartyInviteHint =>
      'Liitä se mihin tahansa keskusteluun. Se avaa tällä palvelimella sivun, jossa on ”Avaa Moonfinissä” painike.';

  @override
  String get watchPartySendInvite => 'Lähetä kutsu';

  @override
  String get watchPartyScanInvite =>
      'Skannaa puhelimellasi saadaksesi kutsulinkin, ja lähetä se sitten sieltä. Tai jaa vain koodi.';

  @override
  String get watchPartyStartsTogether =>
      'Odotetaan osallistujia enintään 10 sekuntia, minkä jälkeen se laskee alaspäin 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Synkronoituna';

  @override
  String get watchPartyStatusCatchingUp => 'Kuroa umpeen';

  @override
  String get watchPartyStatusBuffering => 'Puskurointi';

  @override
  String get watchPartyStatusNotWatching => 'En katso';

  @override
  String get watchPartyStatusReady => 'Valmis';

  @override
  String get watchPartyStatusJoining => 'Liittyminen';

  @override
  String get watchPartyHost => 'Järjestäjä';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Odotetaan $name:n liittymistä';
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
    return 'Aloitetaan joka tapauksessa $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Yhdessä aloittaminen';

  @override
  String watchPartyToastPaused(String name) {
    return '$name keskeyttänyt';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name jatkoi';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name siirtyi kohtaan $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name liittyi';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name vasen';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name vaihdettiin $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Sinä olet nyt järjestäjä';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name on nyt järjestäjä';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Kaikki voivat nyt hallita toistoa';

  @override
  String get watchPartyToastHostControls =>
      'Vain järjestäjä hallitsee toistoa nyt';

  @override
  String get watchPartyOnlyHostControls =>
      'Vain järjestäjä hallitsee toistoa nyt.';

  @override
  String get watchPartyToastReconnecting =>
      'Yhteyden palauttaminen partyihin...';

  @override
  String get watchPartyToastReconnected => 'Takaisin partyihin';

  @override
  String watchPartyToastEnded(String name) {
    return '$name lopetti partyn';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Lähetä Partyihin';

  @override
  String get watchPartyBackToClose => 'Sulkemaan';

  @override
  String get watchPartyType => 'Tyyppi';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Ei toivoakaan';

  @override
  String get watchPartyReplyPausePlease => 'Odota hetki';

  @override
  String get watchPartyReplyBrb => 'Brb';

  @override
  String get watchPartyReplyAgain => 'Taas!';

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
  String get watchPartyMakeHost => 'Nimitä järjestäjäksi';

  @override
  String get watchPartyEveryoneControls => 'Jokainen voi hallita toistoa';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Kuka tahansa voi toistaa, keskeyttää ja ohittaa';

  @override
  String get watchPartyRoomPin => 'Huoneen PIN';

  @override
  String get watchPartyRoomPinHint =>
      'Pyydä PIN koodia ennen kuin kukaan liittyy ryhmään';

  @override
  String get watchPartyPinDigits => '4–8 numeroa';

  @override
  String get watchPartyLeave => 'Lähde';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Poistu · $name palvelimelta';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name järjesti watch partyn';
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
  String get watchPartyFirstOnHome =>
      'Ensimmäinen sija Watch Parties osiossa Home sivustolla';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Tämä kutsu koskee palvelinta, jota et ole vielä lisännyt: $address. Lisää se ja kirjaudu sisään liittyäksesi.';
  }

  @override
  String get disk => 'Levy';

  @override
  String get openInBrowser => 'Avaa selaimessa';

  @override
  String get achievementBadges => 'Saavutusmerkit';

  @override
  String get achievementBadgesSubtitle =>
      'Katsomastasi sisällöstä ansaitut merkit, tasot ja tehtävät';

  @override
  String get achievementsBadges => 'Merkit';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked :n $total merkit';
  }

  @override
  String get achievementsUnlockToasts => 'Avaa ilmoitukset';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Näytä ilmoitus, kun avaat merkin';

  @override
  String get achievementsUnlockedNotification => 'Saavutus avattu';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saavutusta avattu',
      one: '$count saavutus avattu',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count lisää';
  }

  @override
  String get achievementsQuests => 'Vierailijat';

  @override
  String achievementsQuestCount(int count) {
    return '$count valmiina';
  }

  @override
  String get achievementsLeaderboard => 'Tulostaulukko';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Miten sijoitut muihin tämän palvelimen käyttäjiin verrattuna';

  @override
  String get achievementsRecap => 'Yhteenveto';

  @override
  String get achievementsRecapSubtitle => 'Mitä olet katsellut viime aikoina';

  @override
  String get achievementsLibraryCompletion => 'Kirjaston valmistuminen';

  @override
  String achievementsLibraryCount(int count) {
    return '$count kirjastot';
  }

  @override
  String achievementsScore(int score) {
    return '$score pisteet';
  }

  @override
  String get achievementsScoreLabel => 'Pistemäärä';

  @override
  String get achievementsTopRank => 'Saavutettu korkein sijoitus';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points viittaa $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days peräkkäisten päivien putki';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Parhaat: $days päivät';
  }

  @override
  String get achievementsShowcase => 'Esittely';

  @override
  String get achievementsUnlocked => 'Avattu';

  @override
  String get achievementsLocked => 'Lukittu';

  @override
  String get achievementsNothingHere => 'Täällä ei ole vielä mitään.';

  @override
  String get achievementsHiddenBadge => 'Piilotettu saavutus';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Avattu $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pisteet';
  }

  @override
  String get achievementsDailyQuests => 'Päivittäin';

  @override
  String get achievementsWeeklyQuests => 'Viikoittain';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Päivittäisten tehtävien uusiminen';

  @override
  String get achievementsRerollWeekly => 'Viikoittaisten tehtävien uusiminen';

  @override
  String get achievementsRerollOffer => 'Vaihda tämä sarja toiseen';

  @override
  String get achievementsRerollSpentDaily =>
      'Käytetään tänään, palautetaan keskiyöllä UTC-aikaa';

  @override
  String get achievementsRerollSpentWeekly =>
      'Käytetty tällä viikolla, palautetaan maanantaina (UTC)';

  @override
  String get achievementsRerollConfirm =>
      'Haluatko suorittaa nämä tehtävät uudelleen?';

  @override
  String get achievementsRerollConfirmBody =>
      'Saat yhden päivittäisen ja yhden viikoittaisen uudelleenkierroksen, ja tämä kuluttaa ne.';

  @override
  String get achievementsRerollFailed =>
      'Tehtäviä ei voitu suorittaa uudelleen.';

  @override
  String get achievementsSuggested => 'Suositeltavia katsottavia kohteita';

  @override
  String get achievementsNoSuggestions =>
      'Tähän merkkiin ei ole mitään ehdotuksia.';

  @override
  String get achievementsProgressLabel => 'Edistyminen';

  @override
  String get achievementsLoadout => 'Varustus';

  @override
  String get achievementsLoadoutSubtitle =>
      'Käytettävissä oleva pistemäärä ja hallussasi olevat tehostukset';

  @override
  String get achievementsAppearance => 'Ulkonäkö';

  @override
  String get achievementsAppearanceSubtitle => 'Profiilisi avatar ja otsikko';

  @override
  String get achievementsAvatars => 'Avatarit';

  @override
  String get achievementsTitles => 'Nimikkeet';

  @override
  String get achievementsEquipped => 'Varustettu';

  @override
  String get achievementsOwned => 'Omistettu';

  @override
  String achievementsEarnedAt(int score) {
    return 'Elinikäinen pistemäärä: $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Tällä palvelimella ei ole avatareita eikä titteleitä, joita voisi käyttää.';

  @override
  String get achievementsAppearanceFailed =>
      'Profiilin ulkoasua ei voitu muuttaa.';

  @override
  String get achievementsPowerUps => 'Teho-lisäykset';

  @override
  String get achievementsStats => 'Tilastot';

  @override
  String get achievementsStatsSubtitle => 'Tietosi ja palvelimen tilanne';

  @override
  String get achievementsStatsWatched => 'Katsottu';

  @override
  String get achievementsStatsBests => 'Parhaat';

  @override
  String get achievementsStatsHabits => 'Tottumukset';

  @override
  String get achievementsStatsVariety => 'Monipuolisuus';

  @override
  String get achievementsStatsServer => 'Tämä palvelin';

  @override
  String get achievementsStatsClock => 'Kun katsot';

  @override
  String get achievementsStatItems => 'Seuratut kohteet';

  @override
  String get achievementsStatMovies => 'Katsotut elokuvat';

  @override
  String get achievementsStatSeries => 'Sarja on päättynyt';

  @override
  String get achievementsStatHours => 'Katselutunnit';

  @override
  String get achievementsStatDays => 'Katsellut päivät';

  @override
  String get achievementsStatRewatches => 'Uudelleenkatselut';

  @override
  String get achievementsStatBestWatchStreak =>
      'Pisin peräkkäisten katselukertojen putki';

  @override
  String get achievementsStatBestLoginStreak => 'Pisin kirjautumisputki';

  @override
  String get achievementsStatMostEpisodes => 'Eniten jaksoja päivässä';

  @override
  String get achievementsStatMostMovies => 'Eniten elokuvia päivässä';

  @override
  String get achievementsStatLongestItem => 'Pisin yksittäinen kohde';

  @override
  String get achievementsStatBestCombo => 'Paras yhdistelmä';

  @override
  String get achievementsStatLateNight => 'Myöhäisillan sessiot';

  @override
  String get achievementsStatEarlyMorning => 'Aikaiset aamusessiot';

  @override
  String get achievementsStatWeekend => 'Viikonlopun sessiot';

  @override
  String get achievementsStatDaysSignedIn => 'Kirjautuneena sisään päivät';

  @override
  String get achievementsStatLibraries => 'Vieraillut kirjastot';

  @override
  String get achievementsStatGenres => 'Katsotut Genret';

  @override
  String get achievementsStatDecades => 'Vuosikymmen katsotut';

  @override
  String get achievementsStatCountries => 'Maat katsotut';

  @override
  String get achievementsStatLanguages => 'Kielet katsotut';

  @override
  String get achievementsStatUsers => 'Käyttäjät';

  @override
  String get achievementsStatBadgesUnlocked => 'Avatut merkit';

  @override
  String get achievementsStatScoreEarned => 'Saavutettu pistemäärä';

  @override
  String get achievementsStatCommonBadge => 'Yleisin merkki';

  @override
  String get achievementsActivity => 'Toiminta';

  @override
  String get achievementsActivitySubtitle =>
      'Mitä palvelin on avannut viime aikoina';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user avatut $badge';
  }

  @override
  String get achievementsShop => 'Kauppa';

  @override
  String get achievementsShopSubtitle =>
      'Käytä pisteitä lisävoimien hankkimiseen';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty =>
      'Tällä hetkellä ei ole mitään hankittavaa.';

  @override
  String get achievementsBuyConfirm => 'Hanki tämä?';

  @override
  String get achievementsBuyConfirmBody =>
      'Se vähennetään suoraan pistepankistasi.';

  @override
  String get achievementsBuyFailed => 'En voinut hankkia sitä.';

  @override
  String get achievementsScoreBank => 'Pistepankki';

  @override
  String get achievementsBoost => 'XP Boost';

  @override
  String get achievementsBoostBody =>
      'Tuplaa pistemäärän tunnin ajan. Kun käytät sitä uudelleen, tunti alkaa alusta.';

  @override
  String get achievementsDoubleCredit => 'Kaksinkertaiset Pisteet';

  @override
  String get achievementsDoubleCreditBody =>
      'Seuraava suorittamasi tehtävä lasketaan kaksinkertaisesti merkeissä.';

  @override
  String get achievementsStreakFreeze => 'Streak Freeze';

  @override
  String get achievementsStreakFreezeBody =>
      'Korvaa yhden poissaolopäivän. Vain yksi päivä voidaan siirtää myöhemmäksi.';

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
  String get achievementsPowerUpActive => 'Käynnissä nyt';

  @override
  String get achievementsUsePowerUp => 'Käytetäänkö tätä tehostetta?';

  @override
  String get achievementsUsePowerUpBody => 'Se käytetään heti, kun vahvistat.';

  @override
  String get achievementsPowerUpFailed => 'Tätä tehostetta ei voitu käyttää.';

  @override
  String get achievementsHours => 'Tunnit';

  @override
  String get achievementsStreak => 'Putki';

  @override
  String get achievementsPeriodWeek => 'Viikko';

  @override
  String get achievementsPeriodMonth => 'Kuukausi';

  @override
  String get achievementsPeriodYear => 'Vuosi';

  @override
  String achievementsDaysWatched(int count) {
    return '$count katsottujen päivien määrä';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count ansaitut merkit';
  }

  @override
  String get achievementsTopDirectors => 'Huippuohjaajat';

  @override
  String get achievementsTopActors => 'Huippunäyttelijät';

  @override
  String get achievementsLoadFailed => 'Saavutuksiasi ei voitu ladata.';

  @override
  String get friends => 'Ystävät';

  @override
  String get friendsSubtitle =>
      'Katso, ketkä ovat verkossa, ja keskustele tämän palvelimen käyttäjien kanssa';

  @override
  String get friendsShowButton => 'Näytä ystävät -painike';

  @override
  String get friendsShowButtonSubtitle =>
      'Ystävät ja chat Achievement Badges -laajennuksesta';

  @override
  String get friendsMessages => 'Viestit';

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
  String get friendsRequests => 'Kaveripyynnöt';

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
  String get friendsAdd => 'Lisää kavereita';

  @override
  String get friendsAddSubtitle => 'Etsi käyttäjiä tältä palvelimelta';

  @override
  String get friendsPrivacy => 'Tietosuoja';

  @override
  String get friendsPrivacySubtitle => 'Mitä ystäväsi voivat nähdä';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Ei vielä kavereita. Lisää ihmisiä tältä palvelimelta, jotta näet heidät täällä.';

  @override
  String friendsWatching(String title) {
    return 'Katselen $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Viimeksi katsottu $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Viimeksi nähty $time';
  }

  @override
  String get friendsLoadFailed =>
      'Tätä ei voitu ladata. Tarkista verkkoyhteytesi ja yritä uudelleen.';

  @override
  String get friendsActionFailed =>
      'Se ei onnistunut. Yritä uudelleen hetken kuluttua.';

  @override
  String get friendsIncoming => 'Odotan sinua';

  @override
  String get friendsOutgoing => 'Lähetetyt kaveripyynnöt';

  @override
  String get friendsNoRequests => 'Ei kaveripyyntöjä.';

  @override
  String get friendsAccept => 'Hyväksy';

  @override
  String get friendsDecline => 'Kieltäydy';

  @override
  String get friendsCancelRequest => 'Peruuta pyyntö';

  @override
  String friendsRequestFrom(String name) {
    return '$name lähetti kaveripyynnön';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Haluatko peruuttaa pyynnön, jonka lähetit $name:lle?';
  }

  @override
  String get friendsSearchHint => 'Hae henkilöitä';

  @override
  String get friendsNoMatches => 'Kukaan ei vastaa tuota nimeä.';

  @override
  String friendsRequestSent(String name) {
    return 'Pyyntö lähetetty $name:lle';
  }

  @override
  String get friendsSendRequest => 'Lisää kaveriksi';

  @override
  String get friendsSendMessage => 'Lähetä viesti';

  @override
  String friendsOpenItem(String title) {
    return 'Avaa $title';
  }

  @override
  String get friendsRemove => 'Poista kaveri';

  @override
  String friendsRemoveBody(String name) {
    return 'Haluatko poistaa $name kaveriluettelostasi? Voit lisätä hänet uudelleen myöhemmin.';
  }

  @override
  String get friendsBlock => 'Estä';

  @override
  String get friendsUnblock => 'Poista esto';

  @override
  String friendsBlockBody(String name) {
    return 'Estäkö $name? Kumpikaan teistä ei voi lähettää toisilleen viestejä suoraan. Yhteiset ryhmäkeskustelut pysyvät avoimina.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Poistetaanko $name:n esto?';
  }

  @override
  String get friendsBlocked => 'Estetyt käyttäjät';

  @override
  String friendsProfileHidden(String name) {
    return '$name on asettanut profiilinsa yksityiseksi.';
  }

  @override
  String get friendsAppearOffline => 'Näytä offline-tilassa';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Ystävät näkevät sinut aina offline-tilassa';

  @override
  String get friendsHideNowPlaying => 'Piilota katsomani sisältö';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Kaverit näkevät sinut edelleen verkossa, mutta eivät näe, mitä olet katsomassa';

  @override
  String get friendsHideLastWatched => 'Piilota viimeksi katsomani';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Kaverit eivät näe, mitä katsoit viimeksi, kun olet offline-tilassa';

  @override
  String get friendsMessageNotifications => 'Viestihälytykset';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Näytä banneri, kun kaverit lähettää sinulle viestin';

  @override
  String get friendsMuteDuringPlayback => 'Mykistä toiston aikana';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Videon tai pelin toiston aikana ei näytetä viestibannereita';

  @override
  String get friendsSaveFailed => 'Asetuksia ei voitu tallentaa.';

  @override
  String get chatNew => 'Uusi viesti';

  @override
  String get chatNewSubtitle => 'Aloita keskustelu kaverin kanssa';

  @override
  String get chatNewGroup => 'Uusi ryhmä';

  @override
  String get chatNewGroupSubtitle =>
      'Keskustele kavereiden kanssa samanaikaisesti';

  @override
  String get chatNone => 'Vielä ei ole viestejä.';

  @override
  String get chatYou => 'You';

  @override
  String chatYouSaid(String text) {
    return 'Sinä: $text';
  }

  @override
  String get chatPhoto => 'Kuva';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Hae emojeja';

  @override
  String get chatNoRecentEmoji => 'Ei tuoreita emojeja';

  @override
  String get chatViewPhoto => 'Katso kuva';

  @override
  String get chatHint => 'Kirjoita viesti';

  @override
  String get chatAttach => 'Lähetä kuva';

  @override
  String get chatEdited => 'muokattu';

  @override
  String get chatSeen => 'Nähty';

  @override
  String get chatSent => 'Lähetetty';

  @override
  String get chatEditing => 'Viestin muokkaaminen';

  @override
  String get chatMessageOptions => 'Viestin asetukset';

  @override
  String get chatDeleteBody => 'Poistetaanko tämä viesti kaikilta?';

  @override
  String get chatClear => 'Poista keskustelu';

  @override
  String get chatClearBody =>
      'Poistetaanko kaikki tämän keskustelun viestit kaikilta osallistujilta?';

  @override
  String get chatGroupInfo => 'Ryhmätiedot';

  @override
  String get chatGroupName => 'Ryhmän nimi';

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
  String get chatOwner => 'Omistaja';

  @override
  String get chatAdmin => 'Järjestelmänvalvoja';

  @override
  String get chatMakeAdmin => 'Määritä järjestelmänvalvoja';

  @override
  String get chatRemoveAdmin => 'Poista järjestelmänvalvoja';

  @override
  String get chatRemoveMember => 'Poista ryhmästä';

  @override
  String get chatAddMember => 'Lisää henkilöitä';

  @override
  String get chatNobodyToAdd => 'Lisättävää ei ole.';

  @override
  String get chatLeave => 'Poistu ryhmästä';

  @override
  String get chatLeaveBody =>
      'Haluatko poistua tästä ryhmästä? Joku joutuu lisäämään sinut takaisin, jotta voit liittyä ryhmään uudelleen.';

  @override
  String get chatCreate => 'Luo ryhmä';

  @override
  String get chatPickMembers => 'Valitse vähintään kaksi kaveria';

  @override
  String chatNewMessageFrom(String name) {
    return 'Uusi viesti lähettäjältä $name';
  }

  @override
  String get chatImageTooLarge => 'Kuvan koko on yli 8 Mt.';

  @override
  String get chatImageUnsupported =>
      'Vain PNG-, JPEG-, GIF- ja WebP-kuvia voidaan lähettää.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Sulautettu selain ei ole saatavilla tällä alustalla.';

  @override
  String get adminRestartServerConfirmation =>
      'Haluatko varmasti käynnistää palvelimen uudelleen?';

  @override
  String get adminShutdownServerConfirmation =>
      'Oletko varma, että haluat sulkea palvelimen? Sinun on käynnistettävä se manuaalisesti.';

  @override
  String get internal => 'Sisäinen';

  @override
  String get idle => 'Toimeton';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Käyttäjiä ei löytynyt';

  @override
  String get adminNoUsersMatchSearch => 'Yksikään käyttäjä ei vastaa hakuasi';

  @override
  String get adminNoDevicesFound => 'Laitteita ei löytynyt';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Yksikään laite ei vastaa nykyisiä suodattimia';

  @override
  String get remoteAccess => 'Etäkäyttö';

  @override
  String get localOnly => 'Vain paikallinen';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Media analyysin lataaminen epäonnistui';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Yhdistetty analytiikka kaikista mediakirjastoista.';

  @override
  String get analyticsTopArtists => 'Huippuartistit';

  @override
  String get analyticsTopAuthors => 'Huippukirjoittajat';

  @override
  String get analyticsTopContributors => 'Parhaat kirjoittajat';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjastoa',
      one: '1 kirjasto',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Tälle valinnalle ei ole vielä saatavilla indeksoituja mediakokonaisuuksia.';

  @override
  String get analyticsLibraryDetails => 'Kirjaston tiedot';

  @override
  String get analyticsLibraryBreakdown => 'Kirjaston erittely';

  @override
  String get analyticsNoLibrariesAvailable => 'Kirjastoja ei ole saatavilla.';

  @override
  String get analyticsLibraryShare => 'Kirjastokohtainen osuus aineistoista';

  @override
  String get analyticsTopRating => 'Yleisin arvio';

  @override
  String get analyticsTypicalRuntime => 'Tyypillinen kesto';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % kohteista';
  }

  @override
  String get adminServerAdministrationTitle => 'Palvelimen hallinta';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Kuvavälimuisti';

  @override
  String get adminServerPathCache => 'Välimuisti';

  @override
  String get adminServerPathLogs => 'Lokit';

  @override
  String get adminServerPathMetadata => 'Metatiedot';

  @override
  String get adminServerPathTranscode => 'Transkoodaus';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Tämä palvelin ei palauttanut palvelinpolkuja.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% käytetty';
  }

  @override
  String get userActivity => 'Käyttäjän toiminta';

  @override
  String get systemEvents => 'Järjestelmätapahtumat';

  @override
  String get needsAttention => 'Vaatii huomiota';

  @override
  String get homeVideos => 'Kotivideot';

  @override
  String get mixedContent => 'Sekoitettu sisältö';

  @override
  String get homeVideosAndPhotos => 'Kotivideot & Valokuvat';

  @override
  String get mixedMoviesAndShows => 'Sekalaiset elokuvat ja ohjelmat';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Tallenteita ei löytynyt';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Kuvasivuja ei löytynyt .$extension arkistosta.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Upotettu renderöijä epäonnistui ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB renderöijä epäonnistui ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Lukijalle puuttuu paikallinen tiedosto: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status avattaessa kirjatietoja osoitteesta $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Ei luettavissa olevan kirjan päätepistettä saatavilla';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Ei tuettu sarjakuva arkistomuoto: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR poistolaajennus ei ole saatavilla tällä alustalla.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr arkiston purkaminen epäonnistui.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 poisto ei ole käytettävissä tällä alustalla.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 poistolaajennus ei ole saatavilla tällä alustalla.';

  @override
  String get autoHdrSwitching => 'Automaattinen HDR Kytkentä';

  @override
  String get autoHdrSwitchingDescription =>
      'Ota HDR automaattisesti käyttöön HDR videon toistoa varten ja palauta näyttötila poistuessasi.';

  @override
  String get whenFullscreen => 'Kun koko näyttö';

  @override
  String get changeArtwork => 'Vaihda kansikuva';

  @override
  String get missing => 'Puuttuu';

  @override
  String get clearAllArtworkButton => 'Tyhjennetäänkö kaikki kuvitus?';

  @override
  String get clearAllArtworkWarning =>
      'Haluatko varmasti tyhjentää kaiken ladatun kuvituksen?';

  @override
  String get confirmClear => 'Vahvista tyhjennys';

  @override
  String confirmClearMessage(String itemType) {
    return 'Haluatko varmasti tyhjentää tämän: $itemType?';
  }

  @override
  String get uploadButton => 'Ladataanko?';

  @override
  String get resolutionLabel => 'Tarkkuus: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Näytä vain käyttöliittymän kielinen kuvitus';

  @override
  String get confirmClearAll => 'Vahvista kaikkien tyhjennys';

  @override
  String get imageUploadSuccess => 'Kuvan lataus onnistui!';

  @override
  String imageUploadFailed(String error) {
    return 'Kuvan lataus epäonnistui: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Kuvan asettaminen epäonnistui: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Kuvan poistaminen epäonnistui: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kaiken kuvituksen tyhjentäminen epäonnistui: $error';
  }

  @override
  String get yes => 'Kyllä';

  @override
  String get posterCategory => 'Juliste';

  @override
  String get backdropsCategory => 'Taustakuvat';

  @override
  String get bannerCategory => 'Banneri';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Pienoiskuva';

  @override
  String get artCategory => 'Kuvitus';

  @override
  String get discArtCategory => 'Levykuvitus';

  @override
  String get screenshotCategory => 'Kuvakaappaus';

  @override
  String get boxCoverCategory => 'Kotelon kansi';

  @override
  String get boxRearCoverCategory => 'Kotelon takakansi';

  @override
  String get menuArtCategory => 'Valikkokuvitus';

  @override
  String get confirmItemPoster => 'juliste';

  @override
  String get confirmItemBackdrop => 'taustakuva';

  @override
  String get confirmItemBanner => 'banneri';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'pienoiskuva';

  @override
  String get confirmItemArt => 'kuvitus';

  @override
  String get confirmItemDiscArt => 'levykuvitus';

  @override
  String get confirmItemScreenshot => 'kuvakaappaus';

  @override
  String get confirmItemBoxCover => 'kotelon kansi';

  @override
  String get confirmItemBoxRearCover => 'kotelon takakansi';

  @override
  String get confirmItemMenuArt => 'valikkokuvitus';

  @override
  String get resolutionAll => 'Kaikki';

  @override
  String get resolutionHigh => 'Korkea (1080p+)';

  @override
  String get resolutionMedium => 'Keskitaso (720p)';

  @override
  String get resolutionLow => 'Matala (<720p)';

  @override
  String get sources => 'Lähteet';

  @override
  String get audiobookChapters => 'Luvut';

  @override
  String get audiobookBookmarks => 'Kirjanmerkit';

  @override
  String get audiobookNotes => 'Muistiinpanot';

  @override
  String get audiobookQueue => 'Jono';

  @override
  String get audiobookTimeline => 'Aikajana';

  @override
  String get audiobookTimelineEmpty => 'Aikajana on tyhjä';

  @override
  String get audiobookFocusedTimeline => 'Rajattu aikajana';

  @override
  String get audiobookFullTimeline => 'Koko Aikajana';

  @override
  String get audiobookExportBookmarks => 'Vie kirjanmerkit';

  @override
  String get audiobookExportNotes => 'Vie muistiinpanot';

  @override
  String get audiobookExportAll => 'Vie kaikki';

  @override
  String audiobookExportSuccess(String path) {
    return 'Viety sijaintiin $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Vienti epäonnistui: $error';
  }

  @override
  String get audiobookLyrics => 'Sanoitukset';

  @override
  String get audiobookAddBookmark => 'Lisää kirjanmerkki';

  @override
  String get audiobookAddNote => 'Lisää muistiinpano';

  @override
  String get audiobookEditNote => 'Muokkaa muistiinpanoa';

  @override
  String get audiobookNoteHint => 'Kirjoita muistiinpano tähän kohtaan';

  @override
  String get audiobookSleepTimer => 'Uniajastin';

  @override
  String get audiobookSleepOff => 'Pois';

  @override
  String get audiobookSleepEndOfChapter => 'Luvun loppu';

  @override
  String get audiobookSleepCustom => 'Mukautettu';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining jäljellä';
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
  String get audiobookPlaybackSpeed => 'Toistonopeus';

  @override
  String get audiobookRemainingTime => 'Jäljellä';

  @override
  String get audiobookElapsedTime => 'Kulunut';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Taakse $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Eteen $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Edellinen luku';

  @override
  String get audiobookNextChapter => 'Seuraava luku';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Luku $current/$total';
  }

  @override
  String get audiobookNoChapters => 'Ei lukuja';

  @override
  String get audiobookNoBookmarks => 'Ei vielä kirjanmerkkejä';

  @override
  String get audiobookNoNotes => 'Ei vielä muistiinpanoja';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Kirjanmerkki lisätty kohtaan $position';
  }

  @override
  String get audiobookSpeedReset => 'Palauta nopeuteen 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Tallenna';

  @override
  String get audiobookCancel => 'Keskeytä';

  @override
  String get audiobookDelete => 'Poista';

  @override
  String get subtitlePreferencesDescription =>
      'Muuta tekstitystiloja, oletuskieliä, ulkoasua ja renderöintiasetuksia.';

  @override
  String get subtitleRendering => 'Tekstitysten renderöinti';

  @override
  String get displayOptions => 'Näyttöasetukset';

  @override
  String get releaseDateAscending => 'Julkaisupäivä (nouseva)';

  @override
  String get releaseDateDescending => 'Julkaisupäivä (laskeva)';

  @override
  String get groupContributions => 'Ryhmittele osuudet';

  @override
  String get groupMultipleRoles => 'Ryhmittele useat roolit';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Varoitus kirjaston kirjoitusoikeuksista';

  @override
  String get libraryWriteAccessHowToFix => 'Näin korjaat tämän:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Myönnä kirjoitusoikeudet Jellyfin palvelun käyttäjälle (esim. jellyfin tai Docker PUID/PGID) palvelimellasi oleville mediakirjastokansioille.\n\n2. Tai siirry Jellyfin Hallintapaneeli -> Kirjastot, muokkaa tätä kirjastoa ja poista käytöstä \'Tallenna kuvitukset mediakansioihin\' tallentaaksesi kuvitukset Jellyfin sisäiseen tietokantaan.';

  @override
  String get dismiss => 'Sulje';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '\"$libraryName\" Kirjastosi on määritetty tallentamaan kuvitus suoraan mediakansioihin (\"Tallenna kuvitus mediakansioihin\" on käytössä). Jellyfin on kuitenkin testannut kirjoitusoikeutta eikä sillä ole lupaa kirjoittaa tiedostoja tähän hakemistoon:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Näyttää siltä, että Jellyfin ei onnistunut päivittämään kuvitusta. Kirjastosi on määritetty tallentamaan kuvitus suoraan mediakansioihin (\'Save artwork into media folders\' on käytössä). Tämä virhe ilmenee tyypillisesti silloin, kun Jellyfin palvelinprosessilla ei ole käyttöoikeuksia kirjoittaa tiedostoja mediakansioihisi.';

  @override
  String get replay => 'Toista uudelleen';

  @override
  String get fileInformation => 'Tiedoston tiedot';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Koko: $size  •  Muoto: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Lisäyspäivä: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Näytä kaikki ($count) ääniraitaa';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Näytä kaikki ($count) tekstitysraitaa';
  }

  @override
  String get checkingDirectPlay => 'Tarkistetaan suoran toiston tukea...';

  @override
  String get directPlayCapabilityLabel => 'Suoran toiston tuki: ';

  @override
  String get forced => 'Pakotettu';

  @override
  String get transcodeContainerNotSupported => 'Soitin ei tue säiliömuotoa.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videokoodekkia ei tueta.';

  @override
  String get transcodeAudioCodecNotSupported => 'Äänikoodekkia ei tueta.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Tekstitysmuotoa ei tueta (vaatii polttamisen kuvaan).';

  @override
  String get transcodeAudioProfileNotSupported => 'Ääniprofiilia ei tueta.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofiilia ei tueta.';

  @override
  String get transcodeVideoLevelNotSupported => 'Videotasoa ei tueta.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Tämä laite ei tue videon tarkkuutta.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Videon bittisyvyyttä ei tueta.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Videon kuvataajuutta ei tueta.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Tiedoston bittinopeus ylittää suoratoistorajan.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Videon bittinopeus ylittää suoratoistorajan.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Äänen bittinopeus ylittää suoratoistorajan.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Äänikanavien määrää ei tueta.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Äänikoodekkia ($codec) ei tueta suoraan.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Vinkki: Jos äänivastaanotin tai soundbar tukee $codec-koodekkia, ota ”Audio Passthrough” käyttöön Ääniasetuksissa.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Äänikanavien määrä (${channels}ch) ylittää soittimen rajan.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Vinkki: Säädä ”Äänen kanavien enimmäismäärä” -asetusta tai monikanavaisen äänen alasekoitusta Ääni-asetuksissa.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA-tekstitykset vaativat transkoodausta, koska suora toisto on poistettu käytöstä.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Vinkki: Ota ”ASS/SSA Direct Play” käyttöön toistoasetuksissa, jotta voit toistaa tiedostoja suoraan ilman transkoodausta.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-tekstitykset vaativat transkoodausta, koska suora toisto on poistettu käytöstä.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Vinkki: Ota ”PGS Direct Play” käyttöön toistoasetuksissa, jotta voit toistaa tiedostoja suoraan ilman transkoodausta.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Tekstitysmuotoa ($codec) ei tueta suoraan, vaan se on poltettava osaksi videota.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Tiedoston bittinopeus ($fileBitrate) ylittää määritetyn suoratoistorajan ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Tiedoston bittinopeus ($fileBitrate) ylittää palvelimella asetetun suoratoistorajan ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Vinkki: Nosta ”Suurin suoratoistobittinopeus” arvoa Toisto-asetuksissa, jotta suoratoisto on mahdollista.';

  @override
  String get transcodeResolutionHint =>
      'Vinkki: Nosta toistomäärityksissä ”Maksimiresoluutio”-arvoa, jotta suoratoisto on mahdollista.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Tämä näyttö ei tue videon dynaamista aluetta (esim. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 - tehostuskerros suoratoistossa on pois käytöstä.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Vinkki: Ota ”Dolby Vision Profile 7 Direct Play” käyttöön toistoasetuksissa, jos näyttösi tukee tätä ominaisuutta.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkoodaus on suositeltava vaihtoehto Dolby Vision -varajärjestelmänä käyttäjän asetusten mukaisesti.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Vinkki: Aseta toistoasetuksissa ”Dolby Vision Fallback” -asetukseksi ”Toista HDR10-muodossa”, jotta vältät transkoodauksen.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Liitetty näyttö ei ilmoita tukevansa HDR:ää tai Dolby Visionia.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Yhdistetyssä näytössä ei ole HDR10-tukea, jota tarvitaan Dolby Visionin varajärjestelmänä.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Äänen näytetaajuutta ei tueta.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Äänen bittisyvyyttä ei tueta.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Videon viitekehysten määrä ylittää soittimen rajan.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfista videota ei tueta.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Lomitetun videon toistoa ei tueta.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Toissijainen äänikanava vaatii transkoodauksen.';

  @override
  String get transcodeDirectPlayError =>
      'Tämän mediaformaatin suoraa toistoa ei tueta.';

  @override
  String get sortServerOrder => 'Palvelimen järjestys';

  @override
  String get sortAlphabetical => 'Aakkosjärjestys';

  @override
  String get sortReleaseAscending => 'Julkaisujärjestys (nouseva)';

  @override
  String get sortReleaseDescending => 'Julkaisujärjestys (laskeva)';

  @override
  String get sortCustomDragDrop => 'Mukautettu (vedä ja pudota)';

  @override
  String sortCurrent(String option) {
    return 'Lajittele: $option';
  }

  @override
  String get playlistSortOptions => 'Soittolistan järjestysasetukset';

  @override
  String playlistSortPill(String sort) {
    return 'Järjestys: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Suodatin: $filter';
  }

  @override
  String get resetSort => 'Palauta järjestys';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Katso uudelleen K$season:J$episode';
  }

  @override
  String get rewatchPlaylist => 'Katso soittolista uudelleen';

  @override
  String get noSubtitlesFound => 'Tekstityksiä ei löytynyt.';

  @override
  String get adminControls => 'Järjestelmänvalvojan toiminnot';

  @override
  String get impellerRendering => 'Renderöintimoottori (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller on Flutterin moderni GPU renderöijä tasaisempiin animaatioihin ja vähäisempään nykimiseen. Joissakin TV boxeissa ja vanhemmissa GPU:issa se voi aiheuttaa virheitä tai mustaa videota; kytke se pois päältä, jos havaitset sellaisia. Automaattinen valitsee laitteellesi parhaan oletuksen. Käynnistä Moonfin uudelleen ottaaksesi käyttöön.';

  @override
  String get impellerAuto => 'Automaattinen';

  @override
  String get impellerOn => 'Käytössä';

  @override
  String get impellerOff => 'Ei käytössä';

  @override
  String get impellerRestartTitle => 'Uudelleenkäynnistys vaaditaan';

  @override
  String get impellerRestartMessage =>
      'Moonfin on käynnistettävä uudelleen renderöintimoottorin vaihtamiseksi. Sulje sovellus nyt ja avaa se uudelleen, niin muutos tulee voimaan.';

  @override
  String get impellerCloseNow => 'Sulje sovellus nyt';

  @override
  String get adminRefreshLibrary => 'Päivitä kirjasto';

  @override
  String get adminRefreshAllLibraries => 'Päivitä kaikki kirjastot';

  @override
  String get adminRepoSortDateOldest => 'Lisäyspäivä (vanhimmat ensin)';

  @override
  String get adminRepoSortDateNewest => 'Lisäyspäivä (uusimmat ensin)';

  @override
  String get adminRepoSortNameAsc => 'Aakkosjärjestys (A–Ö)';

  @override
  String get adminRepoSortNameDesc => 'Aakkosjärjestys (Ö–A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Ladataan palvelimen analytiikkaa... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Sama kuin lähteessä';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 elokuvat';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 sarjat';

  @override
  String get imdbMostPopularMovies => 'IMDb:n suosituimmat elokuvat';

  @override
  String get imdbMostPopularTvShows => 'IMDb:n suosituimmat sarjat';

  @override
  String get imdbLowestRatedMovies => 'IMDb:n huonoimmin arvostellut elokuvat';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb:n parhaat englanninkieliset elokuvat';

  @override
  String get addToWatchlist => 'Seurantalistalle';

  @override
  String get removeFromWatchlist => 'Poista Seurannasta';

  @override
  String get watchlistUpdateFailed => 'Seurantalistaa ei voitu päivittää';

  @override
  String get adminSearchParameters => 'Hakuparametrit';

  @override
  String get adminCurrentMetadata => 'Nykyiset metatiedot';

  @override
  String get adminLabelYear => 'Vuosi';

  @override
  String get adminReplaceImages => 'Korvaa nykyiset kuvat';

  @override
  String get adminBackToSearch => 'Takaisin hakuehtoihin';

  @override
  String get grouping => 'Ryhmittely';

  @override
  String get groupByType => 'Ryhmitä tyypin mukaan';

  @override
  String get playlistTypes => 'Soittolistatyypit';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Musiikkivideo';

  @override
  String get playlistTypeAudio => 'Ääni (musiikki)';

  @override
  String get playlistTypeAudiobook => 'Äänikirja';

  @override
  String get playlistTypeBook => 'Kirja';

  @override
  String get playlistTypePhoto => 'Valokuva';

  @override
  String get playlistTypeMixed => 'Sekalainen';

  @override
  String get videoPlaylistsSection => 'Videosoittolistat';

  @override
  String get musicVideoPlaylistsSection => 'Musiikkivideoiden soittolistat';

  @override
  String get audioPlaylistsSection => 'Äänisoittolistat';

  @override
  String get audiobookPlaylistsSection => 'Äänisoittolistat';

  @override
  String get bookPlaylistsSection => 'Kirjojen soittolistat';

  @override
  String get photoPlaylistsSection => 'Valokuvien soittolistat';

  @override
  String get mixedPlaylistsSection => 'Sekalaiset soittolistat';

  @override
  String get currentTime => 'Nykyinen kellonaika';

  @override
  String get playbackTimeDisplay => 'Edistymispalkin aika';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Valitse, mitkä aikamerkit näkyvät toiston etenemispalkin ympärillä.';

  @override
  String get playbackTimeTotal => 'Kokonaiskesto';

  @override
  String get playbackTimeRemaining => 'Jäljellä oleva aika';

  @override
  String get playbackTimeEndsAt => 'Päättyy klo';

  @override
  String get playbackTimeElapsed => 'Kulunut aika';

  @override
  String get playbackTimeVideoSection => 'Videosoitin';

  @override
  String get playbackTimeMusicSection => 'Musiikkisoitin';

  @override
  String get playbackTimeSlotDescription =>
      'Valitse, mitä tässä näytetään, tai piilota se.';

  @override
  String get playbackTimeAboveBarLeft => 'Palkin yläpuolella, vasemmalla';

  @override
  String get playbackTimeAboveBarCenter => 'Palkin yläpuolella, keskellä';

  @override
  String get playbackTimeAboveBarRight => 'Palkin yläpuolella, oikealla';

  @override
  String get playbackTimeBelowBarLeft => 'Palkin alapuolella, vasemmalla';

  @override
  String get playbackTimeBelowBarCenter => 'Palkin alapuolella, keskellä';

  @override
  String get playbackTimeBelowBarRight => 'Palkin alapuolella, oikealla';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Valitse, mitä musiikin etenemispalkin oikealla puolella näytetään.';

  @override
  String get groupByTitle => 'Ryhmittele';

  @override
  String get groupByDecade => 'Vuosikymmenittäin (vuosi)';

  @override
  String get groupByParentalRating => 'Ikäluokituksen mukaan';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Näytä aakkosittain';

  @override
  String get libraryFolderView => 'Kansionäkymä';

  @override
  String get personalRatingStyle => 'Oma arviointyyli';

  @override
  String get personalRatingThumbs => 'Pidän/ En Pidä';

  @override
  String get personalRatingStars => '5 tähteä';

  @override
  String get personalRatingNumeric => 'Pisteet asteikolla 1–10';

  @override
  String get personalRatingIntervals => 'Pisteytysvälit';

  @override
  String get personalRatingIntervalWhole => 'Kokonaisuus (1)';

  @override
  String get personalRatingIntervalHalf => 'Puolet (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Neljännes (0,25)';

  @override
  String get rate => 'Arvosana';

  @override
  String get like => 'Tykkää';

  @override
  String get dislike => 'En tykkää';

  @override
  String get personalRatingClear => 'Arvostelun tyhjentäminen';

  @override
  String get personalRatingRated => 'Arvostelu';

  @override
  String get personalRatingMine => 'Arvosteluni';

  @override
  String get personalRatingSaveFailed => 'Arvostelua ei voitu tallentaa';

  @override
  String get increase => 'Lisäys';

  @override
  String get decrease => 'Vähennä';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Käynnissä';

  @override
  String get filterUnreleased => 'Julkaisematon';

  @override
  String get filterTrailers => 'Trailerit';

  @override
  String get filterExtras => 'Extrat';

  @override
  String get filterThemeSongs => 'Tunnusmusiikit';

  @override
  String get filterThemeVideos => 'Teemavideot';

  @override
  String get source => 'Lähde';

  @override
  String get years => 'Vuodet';

  @override
  String get audioLanguage => 'Äänen kieli';

  @override
  String get subtitleLanguage => 'Tekstityskieli';

  @override
  String get clearFilters => 'Tyhjennä suodattimet';

  @override
  String get seerrShortcutsRow => 'Seerr Valitse';

  @override
  String get seerrReleased => 'Julkaistu';

  @override
  String get seerrMinRating => 'Vähimmäisarvosana';

  @override
  String get seerrMinVotes => 'Äänien vähimmäismäärä';

  @override
  String get seerrOriginalLanguage => 'Alkuperäinen kieli';

  @override
  String get seerrRuntime => 'Kesto';

  @override
  String get seerrStatusReturning => 'Paluu';

  @override
  String get seerrStatusPlanned => 'Suunniteltu';

  @override
  String get seerrStatusInProduction => 'Tuotannossa';

  @override
  String get seerrStatusCanceled => 'Peruutettu';

  @override
  String get seerrStatusPilot => 'Pilotti';

  @override
  String seerrReleasedDecade(int year) {
    return '$year t';
  }

  @override
  String seerrReleasedBefore(int year) {
    return 'Ennen $year';
  }

  @override
  String seerrMinimumValue(int value) {
    return '$value+';
  }

  @override
  String seerrRuntimeUnder(String duration) {
    return 'Alle $duration';
  }

  @override
  String seerrRuntimeBetween(String from, String to) {
    return '$from, $to';
  }

  @override
  String seerrRuntimeOver(String duration) {
    return 'Yli $duration';
  }

  @override
  String get subtitleHdrSeparate => 'Erillinen HDR-tyyli';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Valkoinen on HDR-tilassa huomattavasti kirkkaampi kuin SDR-tilassa, joten tässä tapauksessa himmeämpi tyyli estää häikäisyn';

  @override
  String get subtitleBold => 'Lihavoitu teksti';

  @override
  String get subtitleStrokeWidth => 'Tekstin viivan leveys';

  @override
  String get subtitleFont => 'Fontti';

  @override
  String get subtitleFontDescription =>
      'Fontit ladataan Google Fontsista, kun valitset ne ensimmäisen kerran';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font Lataaminen epäonnistui';
  }

  @override
  String get subtitleShadow => 'Tekstin varjo';

  @override
  String get subtitleShadowIntensity => 'Varjon voimakkuus';

  @override
  String get subtitleShadowOffset => 'Varjon siirtymä';

  @override
  String get subtitleShadowBlur => 'Varjon sumennus';

  @override
  String get scrollSensitivity => 'Vierityksen herkkyys';

  @override
  String get scrollSensitivitySubtitle =>
      'Kuinka pitkälle hiiren rullaa yksi askel';

  @override
  String get mediaDetailsAndSpoilers =>
      'Tiedot elokuvasta ja juonipaljastukset';

  @override
  String get openTrailersExternally =>
      'Avaa trailerit ulkoisessa sovelluksessa';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailerit avautuvat YouTube-sovelluksessa tai selaimessa sisäänrakennetun soittimen sijaan';

  @override
  String get hideDetailsMediaDescription => 'Piilota median kuvaus';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Piilota elokuvan tai jakson kuvausteksti.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Näytä tai piilota median kuvaus';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Piilota mediakuvaukset eri tietosivuilta.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Median kuvaus Näkyvyys';

  @override
  String get hideMediaDescriptionMovie => 'Elokuvasivut';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Piilota kuvaukset elokuvien tietosivuilta';

  @override
  String get hideMediaDescriptionShow => 'Näytä sivut';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Piilota kuvaukset TV-ohjelmien tietosivuilta';

  @override
  String get hideMediaDescriptionSeason => 'Kausisivut';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Piilota kuvaukset kauden tietosivuilta';

  @override
  String get hideMediaDescriptionEpisode => 'Jaksojen sivut';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Piilota kuvaukset jaksojen tietosivuilta, kausien jaksoluetteloista ja soittimen valikosta';

  @override
  String get hideMediaDescriptionBoxSet => 'Kokoelmasivut';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Piilota kuvaukset kokoelma- ja boksisarjasivuilta';

  @override
  String get detailUseSeriesThumbnails => 'Käytä sarjan pikkukuvia';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Korvaa kaikki Classic-tiedotussivun pikkukuvat sarjan pikkukuvalla';

  @override
  String get minimalistEpisodeDetails => 'Minimalistiset jakson tiedot';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Näytä kunkin jakson kuvaus, kesto ja katselun eteneminen Minimalistin jaksokorteissa.';

  @override
  String get hideHomeMediaDescription => 'Piilota median kuvaus';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Piilota elokuvan tai jakson kuvausteksti.';

  @override
  String get hideHomeWatchProgress => 'Piilota edistymisen seuranta';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Piilota edistymispalkki julisteista, joiden katsomisen olet jo aloittanut.';

  @override
  String get hideHomeUnwatchedCount => 'Piilota katsomattomien lukumäärä';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Piilota merkki, joka kertoo, kuinka monta jaksoa on vielä katsomatta.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Jatka katsomista ja seuraava jakso';

  @override
  String get setupSkip => 'Ohita asennus';

  @override
  String get setupNavbarQuestion => 'Mihin navigointi tulisi sijoittaa?';

  @override
  String get setupMediaBarQuestion =>
      'Miltä aloitusnäytön yläosan pitäisi näyttää?';

  @override
  String get setupHomeRowsQuestion => 'Miltä rivien tulisi näyttää?';

  @override
  String get setupDetailQuestion =>
      'Miltä elokuvan tai sarjan pitäisi näyttää, kun sen avaa?';

  @override
  String get setupTourQuestion => 'Valmis. Tässä on muutkin sisällön osat.';

  @override
  String get setupPlaybackLanguages => 'Toistokielet';

  @override
  String get setupOptional => 'Valinnainen';

  @override
  String get setupStyleClassic => 'Klassikko';

  @override
  String get setupStyleModern => 'Moderni';

  @override
  String get setupRowsClassicHint =>
      'Kompakti. Näytölle mahtuu kerralla enemmän rivejä.';

  @override
  String get setupRowsModernHint => 'Suuremmat kortit, joiden alla on otsikot.';

  @override
  String get setupRowsCarouselHint =>
      'Julisteet, joiden alla on suuri yksityiskohdapaneeli.';

  @override
  String get setupDetailClassicHint => 'Kaikki on koottu yhteen pinoon.';

  @override
  String get setupDetailModernHint =>
      'Elokuvamainen, ja siinä on välilehdet näyttelijöille ja avustajille.';

  @override
  String get setupStyleSpotlight => 'Kohokohta';

  @override
  String get setupDetailSpotlightHint =>
      'Pääosassa ja mukana ponnahduskortissa näyttelijät ja avustajat.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Koko näytön tila, jossa osiot on järjestetty päällekkäin välilehtien sijaan.';

  @override
  String get setupStyleMinimalist => 'Minimalistinen';

  @override
  String get setupDetailMinimalistHint =>
      'Kuvitus, yksi toistopainike ja jaksot.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'Edessä oleva juliste, jonka alla on ohjelma ja jonka vieressä on lisätietoja.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get setupDetailPremiereHint =>
      'Otsikko oli keskitetty koko näytön kokoisen taustakuvan päälle, ja kaikki muu oli sijoitettu sivun alaosaan.';

  @override
  String get setupStyleQuickLook => 'Pikakatsaus';

  @override
  String get setupDetailQuickLookHint =>
      'Laatikko aiemmin katsomasi näytön päällä, jossa on toisto ja perusasiat, ja koko sivu yhden painalluksen päässä.';

  @override
  String get setupStyleFrost => 'Pakkanen';

  @override
  String get setupDetailFrostHint =>
      'Lasiruudussa oleva otsikko sumennetun taiteen yläpuolella, ja painikkeiden alla olevat välilehdet.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Lit välilehdet otsikon yllä, lippu pelaamiseen, ja sivun jokainen osa oman välilehden taakse.';

  @override
  String get marqueeNowShowing => 'Nyt esityksessä';

  @override
  String get marqueeDirectorsWriters => 'Ohjaajat ja käsikirjoittajat';

  @override
  String get marqueePartOf => 'Osa';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Suora toisto tällä laitteella';

  @override
  String get marqueeEpisodeDetails => 'Jakson tiedot';

  @override
  String get marqueeOpenSeason => 'Kauden avaus';

  @override
  String get marqueeNowReading => 'Lukee parhaillaan';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, kirja $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Luku $number of $count';
  }

  @override
  String get marqueePerson => 'Henkilö';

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
  String get marqueeComingSoon => 'Tulossa pian';

  @override
  String get marqueeNotInLibrary => 'Ei kirjastossasi';

  @override
  String marqueeRequestedOn(String date) {
    return 'Pyydetty $date';
  }

  @override
  String get marqueeArtist => 'Artisti';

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
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count kirjastossasi';
  }

  @override
  String get marqueeDirectPlayNo => 'Tämän laitteen transkoodaus';

  @override
  String get setupNavbarStyleQuestion =>
      'Miltä alareunan palkin pitäisi näyttää?';

  @override
  String get setupTopNavbarStyleQuestion => 'Miltä yläpalkin pitäisi näyttää?';

  @override
  String get setupSidebarStyleQuestion => 'Miltä sivupalkin pitäisi näyttää?';

  @override
  String get setupNavbarStyleDockHint =>
      'Kelluva painike, jonka jokaisen välilehden alla on merkintöjä.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Hakutoiminnolle tulee oma painike, ja hakupalkki kutistuu, kun vierität sivua.';

  @override
  String get setupNavbarStyleStripHint =>
      'Alareunassa oleva koko sivun levyinen palkki.';

  @override
  String get setupPickALook => 'Valitse tyyli';

  @override
  String get setupTourMoreHeader => 'Asetuksissa on vielä lisää odotettavaa';

  @override
  String get setupTourBulletRequests => 'Seerr-pyynnöt';

  @override
  String get setupTourBulletThemes => 'Mukautetut teemat';

  @override
  String get setupTourBulletDownloads => 'Lataaminen offline-tilassa';

  @override
  String get setupTourBulletMore => 'Ja paljon muuta';

  @override
  String setupStepOf(int current, int total) {
    return 'Vaihe $current of $total';
  }

  @override
  String get setupCurrent => 'Nykyinen';

  @override
  String get setupMoonbaseTitle => 'Lisää Moonbase palvelimellesi';

  @override
  String get setupMoonbaseHint =>
      'Ilmainen palvelinlaajennus, joka avaa lisää Moonfinin ominaisuuksia';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase on ilmainen ja toimii omalla palvelimellasi. Sen avulla Moonfin saa:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Vain palvelimen järjestelmänvalvoja voi asentaa sen. Lähetä hänelle tämä linkki.';

  @override
  String get setupMoonbaseManualSteps =>
      'Asennus vaatii muutaman vaiheen palvelimellasi. Ne kaikki löytyvät tästä linkistä.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase asennetaan...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase on asennettu. Se käynnistyy palvelimen uudelleenkäynnistyksen yhteydessä, jolloin kaikki parhaillaan käynnissä olevat toistot keskeytyvät.';

  @override
  String get setupMoonbaseRestarting =>
      'Palvelin käynnistyy uudelleen. Moonbase käynnistyy, kun palvelin on jälleen toiminnassa.';

  @override
  String get moonbaseFeatureSync =>
      'Asetukset synkronoidaan laitteiden välillä';

  @override
  String get moonbaseFeatureRatings => 'Lisäarvostelut ja TMDB arvostelut';

  @override
  String get moonbaseFeatureRows => 'Mukautetut rivit suosikkilistoistasi';

  @override
  String get moonbaseFeatureGames =>
      'Retropelit, joissa tallennukset synkronoidaan';

  @override
  String get moonbaseFeatureCalendar => 'Tulevien tapahtumien kalenteri';

  @override
  String get moonbaseFeatureCollections =>
      'Oma tilauksesi kustakin kokoelmasta';

  @override
  String get moonbaseFeatureMessages =>
      'Viestit palvelimen järjestelmänvalvojalta';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase sovellusta ei voitu asentaa. $error';
  }

  @override
  String get setupTvHint =>
      'Ylös ja alas esikatselua varten · OK valintaan · Kaksi kertaa Takaisin ohittaaksesi';

  @override
  String get setupNavbarTopHint => 'Välilehdet näytön yläreunassa.';

  @override
  String get setupNavbarLeftHint =>
      'Vasemmalla puolella on kapea kuvakkeiden palkki.';

  @override
  String get setupNavbarBottomHint =>
      'Alareunassa olevat välilehdet, jotka ovat helposti peukalon ulottuvilla.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Suuri kuvitus sekä siihen lisättyjä tietoja ja yleiskatsaus.';

  @override
  String get setupMediaBarMakdHint =>
      'Suuri kuvitus, jota hallitsee iso otsikkologo.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Teokset on sijoitettu hyllylle selkämyksittäin, ja esillä oleva teos on käännetty etukannella ulospäin.';

  @override
  String get setupMediaBarGalleryHint =>
      'Esillä oleva teos avautui, ja seuraavat teokset asettuivat sen viereen.';

  @override
  String get setupMediaBarBannerHint =>
      'Lyhyempi otsikkopalkki rivien yläpuolella, jotta niitä mahtuu enemmän ruudulle.';

  @override
  String get setupMediaBarAyaHint =>
      'Kuva ensin kehystetyssä paneelissa, ja rivisi sen alla.';

  @override
  String get setupMediaBarOffHint =>
      'Ei esillä olevaa aluetta. Etusivu avautuu suoraan rivillesi.';

  @override
  String get runSetupAgain => 'Suorita asennus uudelleen';

  @override
  String get serverMessages => 'Viestit';

  @override
  String get serverMessagesEmpty => 'Palvelimeltasi ei ole vielä viestejä';

  @override
  String get serverMessagesMarkAllRead => 'Merkitse kaikki luetuiksi';

  @override
  String get serverMessagesShowButton => 'Näytä viestit -painike';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Lisää valikkoon painikkeen, joka koskee palvelimen järjestelmänvalvojan lähettämiä viestejä';

  @override
  String get showBookDiscoverTab => 'Näytä Kirjasto Kirjastohakutoiminto';

  @override
  String get showBookDiscoverTabDescription =>
      'Selaa Open Libraryn ja LibriVoxin teoksia kirja- ja äänikirjastoissasi';

  @override
  String get bookFoldersAsSeries => 'Käsittele kirjakansioita sarjoina';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Käsittele kirjoja sisältäviä kansioita sarjoina sen sijaan, että luottaisit yksittäisten kirjojen metatietoihin';

  @override
  String get autoDownloadNewEpisodes =>
      'Uusien jaksojen automaattinen lataaminen';

  @override
  String get autoDownloadStop => 'Pysäytä automaattinen lataus';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lataa uudet jaksot, enintään $count katsomatonta kerrallaan',
      one: 'Lataa uudet jaksot, enintään 1 katsomaton kerrallaan',
      zero: 'Lataa jokaisen uuden jakson',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'On • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transkoodatut versiot ladataan vain silloin, kun Moonfin on auki. Alkuperäinen versio ladataan myös taustalla.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transkoodattujen latauksia ei voi jatkaa keskeytyksen jälkeen, vaan ne alkavat alusta. Alkuperäisellä laadulla olevien lataamista voi jatkaa.';

  @override
  String get autoDownloadForegroundOnly =>
      'Lataaminen on mahdollista vain, kun Moonfin on auki';

  @override
  String get autoDownloadQualityTitle => 'Automaattisen latauksen laatu';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automaattinen lataus on käytössä teokselle $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automaattinen lataus keskeytettiin $title';
  }

  @override
  String get smartDownloadsSection => 'Älykkäät lataukset';

  @override
  String get smartDownloadsEnable => 'Lataa seuraavat jaksot';

  @override
  String get smartDownloadsEnableDescription =>
      'Kun päätät jakson millä tahansa laitteella, Moonfin lataa seuraavat. Sen lataamat jaksot poistetaan katselun jälkeen.';

  @override
  String get smartDownloadsKeepReady => 'Lataa tallennettavat jaksot';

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
      'Jo ladatut jaksot säilyvät laitteellasi. Uusi määrä koskee tulevia latauksia.';

  @override
  String get autoDownloadSection => 'Automaattiset lataukset';

  @override
  String get autoDownloadEnable => 'Ota automaattiset lataukset käyttöön';

  @override
  String get autoDownloadEnableSubtitle =>
      'Lataa seuraamasi sarjan uudet jaksot. Aiemmat jaksot voi edelleen ladata manuaalisesti.';

  @override
  String get autoDownloadKeepUnwatched => 'Säilytä katsomattomat jaksot';

  @override
  String get autoDownloadKeepAll => 'Kaikki';

  @override
  String get autoDownloadDelete => 'Poista ladatut jaksot';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Milloin kannattaa poistaa seuraamiesi sarjojen ladatut jaksot, kun olet katsonut ne';

  @override
  String get removeWatchedDownloads => 'Poista seurattavat lataukset';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Milloin poistaa itse lataamasi jaksot ja elokuvat. Vain ne, jotka katsot tämän ottamisen käyttöön jälkeen, poistetaan';

  @override
  String get removeWatchedAsk => 'Kysy minulta';

  @override
  String get deleteFinishedDownloadTitle => 'Haluatko poistaa tämän latauksen?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Olet suorittanut pelin $title. Poista sen lataustiedosto vapauttaaksesi tilaa, tai säilytä se ja lopeta kyselyt.';
  }

  @override
  String get notNow => 'Ei nyt';

  @override
  String get keepDownloaded => 'Tallenna ladatut tiedostot';

  @override
  String get keepDownloadedSubtitle =>
      'Älä koskaan poista tätä automaattisesti katsomisen jälkeen';

  @override
  String get autoDownloadDeleteNever => 'Ei koskaan';

  @override
  String get autoDownloadDeleteImmediately => 'Heti katsomisen jälkeen';

  @override
  String get autoDownloadDeleteAfterDay => '1 päivä katsomisen jälkeen';

  @override
  String get autoDownloadDeleteAfterWeek =>
      '1 viikko elokuvan katsomisen jälkeen';

  @override
  String get autoDownloadBackgroundRefresh => 'Tarkista taustalla';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Salli järjestelmän tarkistaa säännöllisesti uusien jaksojen saatavuuden, vaikka Moonfin-sovellus olisi suljettuna';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Sovelluksen taustapäivitys on poistettu käytöstä Moonfin-sovelluksessa. Ota se käyttöön iOS:n Asetuksissa.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Moonfinin taustakäyttö on rajoitettu Androidin asetuksissa.';

  @override
  String get autoDownloadCheckNow => 'Tarkista nyt';

  @override
  String get autoDownloadChecking => 'Tarkistetaan...';

  @override
  String get autoDownloadNeverChecked => 'Ei vielä tarkistettu';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodes queued',
      one: '1 episode queued',
      zero: 'nothing new',
    );
    return 'Viimeisin tarkistus $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Viimeisin tarkistus $when epäonnistui: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Seurattavat sarjat';

  @override
  String get autoDownloadNoSubscriptions =>
      'Avaa sarja ja valitse sen latausvalikosta vaihtoehto ”Lataa uudet jaksot automaattisesti”';

  @override
  String get autoDownloadRemove => 'Lopeta seuraaminen';

  @override
  String get autoDownloadStorageFull => 'Tallennustilaa ei ole tarpeeksi';

  @override
  String get autoDownloadWaitingForWifi => 'Odotetaan WiFi-yhteyttä';

  @override
  String get downloadNotificationRunning => 'Lataaminen';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Lataaminen ($done/$total)';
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
    return '$name tallennettu offline-käyttöä varten';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offline-käyttöä varten tallennetut kohteet',
      one: '1 kohde tallennettu offline-käyttöä varten',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaksot',
      one: '1 jakso',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Lataaminen epäonnistui';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Etäviesti';

  @override
  String get serverMessagesNotificationReceived => 'Viesti vastaanotettu';

  @override
  String get downloadStorageLimitReached =>
      'Tallennustilan raja on saavutettu. Vapauta tilaa tai lisää tallennustilan rajaa.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Tallennustilaa ei ole tarpeeksi: $needed tarvitaan, $free vapaana';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Uusille jaksoille ei ole tarpeeksi tallennustilaa';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaksoja odottaa tilaa.',
      one: '$name tarvitaan$size.',
    );
    return '$_temp0 Vapauta tilaa tai nosta latausrajaa.';
  }

  @override
  String get pageTransitions => 'Sivusiirtymät';

  @override
  String get pageTransitionsSubtitle =>
      'Säätää häivytysaikaa sivulta toiselle siirryttäessä';

  @override
  String get navigationSpeed => 'Navigointinopeus';

  @override
  String get navigationSpeedSubtitle =>
      'Säätää, kuinka nopeasti kohdistusilmaisin liikkuu kohteiden ja rivien välillä';

  @override
  String get modernCardsTransitionSpeed => 'Modernien korttien siirtymänopeus';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Säätää animaationopeutta, kun valittuna olevia moderneja kortteja avataan';

  @override
  String get animationSpeedExtraSlow => 'Erittäin Hidas';

  @override
  String get animationSpeedSlow => 'Hidas';

  @override
  String get animationSpeedMedium => 'Medium';

  @override
  String get animationSpeedFast => 'Nopea';

  @override
  String get animationSpeedOff => 'Pois';

  @override
  String get pageTransitionFadeNone => 'Ei Häivytystä';

  @override
  String get pageTransitionFadeShort => 'Nopea Häivytys';

  @override
  String get pageTransitionFadeMedium => 'Medium Häivytys';

  @override
  String get pageTransitionFadeLong => 'Hidas Häivytys';

  @override
  String get siriRemoteSwipeSensitivity => 'Kosketuslevyn pyyhkäisyn herkkyys';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Kuinka paljon tarkennus siirtyy jokaisen Siri Remote -kaukosäätimen kosketuslevyllä tehdyn pyyhkäisyn yhteydessä';

  @override
  String get appleTvHomeScreen => 'Apple TV:n aloitusnäyttö';

  @override
  String get topShelf => 'Ylähylly';

  @override
  String get topShelfDescription =>
      'Mitä Apple TV:n kotinäyttö näyttää Moonfin kuvakkeen yläpuolella, kun se on valittuna. Tämä asetus pysyy tällä laitteella.';

  @override
  String get topShelfLatestMedia => 'Uusimmat mediat';

  @override
  String get topShelfAppBanner => 'Moonfin-banneri';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Varmista että video ei peitä Dynamic Islandia';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Vaakitilassa kamerakotelo peittää ruudun toisen reunan. Tämä pitää kuvan loitolla siitä, mikä muuttaa asiaa vain videoissa, jotka ovat tarpeeksi leveitä yltääkseen niin pitkälle.';

  @override
  String get bottomNavbarStyle => 'Alaosan palkin tyyli';

  @override
  String get bottomNavbarStyleDock => 'Telakka';

  @override
  String get bottomNavbarStyleSplit => 'Jaettu';

  @override
  String get bottomNavbarStyleStrip => 'Nauha';

  @override
  String get bottomNavbarTabs => 'Alareunan välilehdet';

  @override
  String get bottomNavbarTabsDescription =>
      'Voit kiinnittää enintään 3 välilehteä Home ja You välilehtien väliin. Kaikki muu löytyy alareunan navigointipalkista.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automaattinen';

  @override
  String get bottomNavbarTabsPinned => 'Kiinnitetty';

  @override
  String get bottomNavbarTabsAvailable => 'Saatavilla';

  @override
  String get bottomNavbarTabsReset => 'Palauta automaattitilaan';

  @override
  String get bottomNavbarTabsLimit =>
      'Voit kiinnittää enintään 3 välilehteä. Poista yksi, jotta voit kiinnittää toisen.';

  @override
  String get bottomNavbarTabTurnedOff =>
      'Poistettu käytöstä Painikkeet kohdasta';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Split tyylissä Haku toiminnolla on aina oma painikkeensa.';

  @override
  String get bottomNavbarButtonsNote =>
      'Nämä päättävät mitä alaosion navigointikeskuksessa näkyy ja mitkä välilehdet voit kiinnittää alariville. Välilehdet jotka ovat jo rivillä eivät näy tässä.';

  @override
  String get navYou => 'You';

  @override
  String get cinemaSkipPrerolls => 'Elokuvatilan Ohituspainike';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Näytä Ohita-painike Cinema-tilan elokuvatrailereiden, mainosten ja muiden esittelyvideoiden aikana.';

  @override
  String get detailsPage => 'Tietosivu';

  @override
  String get storageAndDownloads => 'Tallennus & Lataukset';

  @override
  String get integrations => 'Tietojen yhdistäminen';

  @override
  String get settingsSync => 'Asetusten synkronointi';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase-laajennuksen synkronointi- ja mukautusprofiilit';

  @override
  String get navigationBar => 'Navigointipalkki';

  @override
  String get homeRows => 'Rivit';

  @override
  String get arrangeRows => 'Järjestä rivit';

  @override
  String get arrangeRowsSubtitle =>
      'Voit kytkeä rivit päälle ja pois päältä sekä siirtää niitä vasen- ja oikea-näppäimillä';

  @override
  String get homeRowsSubtitle =>
      'Ota rivit käyttöön tai poista ne käytöstä ja muuta niiden järjestystä';

  @override
  String get rowOptions => 'Riviasetukset';

  @override
  String get rowOptionsSubtitle => 'Kunkin rivin lajittelu ja sisältö';

  @override
  String get imageTypePerRow => 'Kuvatyyppi riviä kohden';

  @override
  String get externalSources => 'Ulkoiset lähteet';

  @override
  String get qualityAndDecoding => 'Laatu & Dekoodaus';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bittinopeus, resoluutio, dekoodaus, HDR ja Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Ohitus & Automaattinen Toisto';

  @override
  String get advancedPlayback => 'Edistynyt Toisto';

  @override
  String get advancedPlaybackSubtitle =>
      'Soittimen reititys, ulkoiset soittimet ja mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Avaa ulkoisessa soittimessa';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Muuntovirta: Korkea laatu (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Koodaa siirto uudelleen: Keskilaatu (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Muunnosvirta: Heikko laatu (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Kirjautuminen, PIN-koodi, Lasten tila, lapsilukko ja asetusten synkronointi';

  @override
  String get settingsGeneralSubtitle => 'Kieli, kello, syöttö ja suorituskyky';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigointi, aloitusnäyttö, kirjastot, tietosivu ja teemat';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rivit, mediapalkki, ulkoasut ja ulkoiset lähteet';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Kirjaston näkyvyys, järjestys ja kirjaston sivut';

  @override
  String get settingsDetailsPageSubtitle =>
      'Ulkoasu, painikkeet, osiot, arviot ja tunnusmusiikki';

  @override
  String get settingsPlaybackSubtitle =>
      'Toistolaite, laatu, ääni, tekstitys, kohtien ohittaminen ja katselutilaisuudet';

  @override
  String get settingsStorageSubtitle =>
      'Lataukset, tallennuspaikka ja kuvavälimuisti';

  @override
  String get settingsServicesSubtitle => 'Seerr ja saavutusmerkit';

  @override
  String get settingsSignInSection => 'Kirjaudu sisään';

  @override
  String get settingsFamilySection => 'Perhe';

  @override
  String get settingsServersSection => 'Palvelimet';

  @override
  String get settingsLanguageSection => 'Kieli';

  @override
  String get settingsInputSection => 'Syöte';

  @override
  String get settingsMotionSection => 'Liike';

  @override
  String get settingsContentsSection => 'Sisällysluettelo';

  @override
  String get settingsLooksSection => 'Ulkonäkö';

  @override
  String get settingsAudioAndSubtitlesSection => 'Ääni & Tekstitys';

  @override
  String get settingsSkippingAndQueueSection => 'Ohitus & Jono';

  @override
  String get settingsWatchTogetherSection => 'Watch Parties';

  @override
  String get settingsAdvancedSection => 'Edistynyt';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekoodaus & Renderointi';

  @override
  String get settingsAudioStreamSection => 'Audio Striimi';

  @override
  String get settingsAudioOutputSection => 'Audio Uloslähtö';

  @override
  String get settingsPassthroughSettingsSection => 'Passthrough asetukset';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr Rivi Kotisivulla';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Tallennetut mukautetut kotirivit';

  @override
  String get settingsRewatchSection => 'Katso uudelleen';

  @override
  String get favoritesSwitchViewSection => 'Vaihda näkymää';

  @override
  String get playerSettingsSubtitle =>
      'Ohjaus, kohteen etsiminen, pelaajan painikkeet ja temppupeli';

  @override
  String get siloPasswordChangeTitle => 'Valitse uusi salasana';

  @override
  String get siloPasswordChangeMessage =>
      'Tällä tilillä on väliaikainen salasana. Valitse uusi salasana, jotta voit kirjautua sisään.';

  @override
  String get siloPasswordChangeNew => 'Uusi salasana';

  @override
  String get siloPasswordChangeConfirm => 'Vahvista uusi salasana';

  @override
  String get siloPasswordChangeSubmit => 'Vaihda salasana';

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
  String get siloPasswordChangeTooLong => 'Tuo salasana on liian pitkä';

  @override
  String get siloPasswordChangeMismatch => 'Salasanat eivät täsmää';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Valitse salasana, joka eroaa väliaikaisesta salasanasta';

  @override
  String get siloPasswordChangeFailed =>
      'Salasanaa ei voitu vaihtaa. Yritä uudelleen.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Tällä tilillä on väliaikainen salasana, eikä tämä palvelin salli sen vaihtamista täällä. Vaihda se Silo verkkosovelluksessa ja kirjaudu sitten uudelleen sisään.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Salasanasi on vaihdettu. Kirjaudu sisään uudella salasanalla.';

  @override
  String get siloServerRowSubtitle => 'Palvelimeltasi';

  @override
  String get playlistSortReleaseDate => 'Julkaisupäivä';

  @override
  String get playlistSortCriticRating => 'Kriitikoiden arvio';

  @override
  String get playlistSortRuntime => 'Kesto';

  @override
  String get playlistSortLastPlayed => 'Viimeksi toistettu';

  @override
  String get playlistSortPlayCount => 'Toistojen määrä';

  @override
  String get playlistSortRandom => 'Satunnainen';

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
  String get playlistNoMatchingTracks =>
      'Aktiivisten suodattimien mukaisia kappaleita ei löytynyt';

  @override
  String get librarySortPlaylistOrder => 'Soittolistan järjestys';

  @override
  String get librarySortDateAdded => 'Lisäyspäivä';

  @override
  String get librarySortDateEpisodeAdded => 'Jakson lisäyspäivämäärä';

  @override
  String get librarySortParentalRating => 'Ikäraja luokitus';

  @override
  String get librarySortMyRating => 'Arvosteluni';

  @override
  String get librarySortAlbumArtist => 'Albumin Artisti';

  @override
  String get librarySortAlbum => 'Albumi';

  @override
  String get librarySortArtist => 'Artisti';

  @override
  String get librarySortTrackNumber => 'Kappaleen numero';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Kansiot ensin';

  @override
  String get librarySortLength => 'Pituus';

  @override
  String get homeScreenBackdrop => 'Aloitusnäytön taustakuva';

  @override
  String get homeScreenBackdropFullScreen => 'Koko näyttö';

  @override
  String get homeScreenBackdropCorner => 'Kulma';

  @override
  String get homeScreenBackdropTop => 'Yläosa';

  @override
  String get detailsScreenBackdrop => 'Tietonäytön taustakuva';

  @override
  String get shuffleBackdrops => 'Sekoita taustakuvia';

  @override
  String get shuffleBackdropsDescription =>
      'Näytä taustakuvia palvelimen järjestyksessä tai satunnaisessa järjestyksessä';

  @override
  String get backdropDuration => 'Taustan kesto';

  @override
  String get detailsBackdropSize => 'Taustakuvan koko';

  @override
  String get detailsBackdropFullScreen => 'Koko näyttö';

  @override
  String get detailsBackdropFit => 'Sovita';

  @override
  String get libraryBackdrops => 'Kirjaston taustakuvat';

  @override
  String get playbackInfoChannel => 'Kanava';

  @override
  String get playbackInfoProgram => 'Ohjelma';

  @override
  String get playbackInfoWhy => 'Miksi';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Palvelimen yhteensopivuustarkistus';

  @override
  String get playbackInfoBitrateUnavailable => 'Bittinopeutta ei saatavilla';

  @override
  String get playbackInfoQualityLimit => 'Laaturaja';

  @override
  String get playbackInfoFrameRate => 'Kuvataajuus';

  @override
  String get playbackInfoDelivery => 'Toimitus';

  @override
  String get playbackInfoFile => 'Tiedosto';

  @override
  String get playbackInfoTechnical => 'Tekninen';

  @override
  String get playbackInfoDevice => 'Laite';

  @override
  String get playbackInfoAudioRoute => 'Audioreitti';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanavat';
  }

  @override
  String get playbackInfoBurnedIn => 'Poltettu palvelimelta';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (alkuperäinen $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (muunnettu lähteestä $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, muunnettu lähteestä $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Alkuperäisen tiedoston toistaminen sellaisenaan.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Palvelin pakkaa tiedoston uudelleen muuntamatta sitä.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Palvelin välittää kanavan muuntamatta sitä.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'stream header';

  @override
  String get playbackInfoRateSourceMeasured => 'mitattu';

  @override
  String get playbackInfoRateSourceServer => 'palvelin';

  @override
  String get playbackInfoServerFrameRate => 'Palvelimen kuvanpäivitysnopeus';

  @override
  String get playbackInfoScan => 'Skannaa';

  @override
  String get playbackInfoProgressive => 'Progressiivinen';

  @override
  String get playbackInfoInterlaced => 'Lomitettu';

  @override
  String get playbackInfoRepeatedFields => 'Telecined (toistuvat kentät)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-lähtö';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Säätökorjaukset';

  @override
  String get playbackInfoAudioOutput => 'Lähtö';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Läpivienti ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Koodattu ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Palvelin muuntaa videon, jotta tämä laite voi toistaa sen.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Palvelin muuntaa äänen, jotta tämä laite voi toistaa sen.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Palvelin muuntaa videon ja äänen, jotta tämä laite voi toistaa ne.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Palvelin muuntaa tämän tiedoston, jotta tämä laite voi toistaa sen.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Palvelin muuntaa videon, jotta se pysyy suoratoistorajan alapuolella.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Palvelin muuntaa äänen, jotta se pysyy suoratoistorajan alapuolella.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Palvelin muuntaa videon ja äänen, jotta ne mahtuvat suoratoistorajaan.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Palvelin muuntaa tämän tiedoston, jotta se mahtuu suoratoistorajaan.';

  @override
  String get playbackInfoNoteOffline => 'Toistaa ladattua kopiota.';

  @override
  String get playbackInfoWhyForced => 'Transkoodaus pakotetaan asetuksissa';

  @override
  String get playbackInfoWhyBitrate => 'Bittinopeus ylittää suoratoistorajan';

  @override
  String get playbackInfoWhyContainer =>
      'Tämä laite ei voi toistaa tätä tiedostotyyppiä';

  @override
  String get playbackInfoWhyVideo => 'Tämä laite ei tue tätä videomuotoa';

  @override
  String get playbackInfoWhyHdr =>
      'Tämä laite ei tue tämän HDR-muodon näyttämistä';

  @override
  String get playbackInfoWhyAudio => 'Tämä laite ei tue tätä äänimuotoa';

  @override
  String get playbackInfoWhySubtitles => 'Tekstitykset poltetaan videoon';

  @override
  String get playbackInfoWhyOther => 'Tiedostoa ei voitu toistaa suoraan';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate ylittää $limit suoratoistorajan';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Tämä laite ei voi avata $container-tiedostoja';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Tämä laite ei voi toistaa $codec -muotoisia videoita';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Palvelin ei pystynyt vahvistamaan tämän lähetyksen $codec-profiilia.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Tämä laite ei voi toistaa $codec $profile -muotoista videota';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Tämä laite ei voi toistaa $codec -koodekilla tallennettua $level -tason videota';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Tämä laite ei voi toistaa $bits-bittistä videota';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Tämä laite ei voi toistaa $resolution -videota';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Tämä laite ei voi toistaa $fps fps:n videota';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Tämä laite ei tue lomitettua videota';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Tämä laite ei tue anamorfisen videon toistoa';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Tämä laite ei voi näyttää $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Tämä laite ei voi toistaa $format -muotoista ääntä';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Tämä laite ei voi toistaa $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Tämä laite ei voi toistaa $channels ääniä';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Tämä laite ei tue $rate kHz:n äänen toistoa';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Tämä laite ei tue $bits-bittistä ääntä';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Ääniraita on erillisessä tiedostossa';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Tämä laite voi toistaa vain ensimmäisen ääniraidan';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format tekstitykset poltetaan videoon';
  }

  @override
  String get playbackInfoDroppedFrames => 'Hylätyt kehykset';

  @override
  String get playFromServer => 'Toista palvelimelta';

  @override
  String get settingsApplePlayerUi => 'Videosoitin';

  @override
  String get settingsApplePlayerUiStandard => 'Standardi';

  @override
  String get settingsApplePlayerUiNative => 'Applen alkuperäinen tyyli';

  @override
  String get playerTransportPosition => 'Toistopainikkeet';

  @override
  String get playerTransportPositionDescription =>
      'Näytä toisto, ohitus ja kelaus videon keskellä tai kiinnitettynä alalaitaan';

  @override
  String get playerTransportOnScreen => 'Näytöllä';

  @override
  String get playerTransportDocked => 'Telakoituna';

  @override
  String get incompleteRecording => 'Keskeneräinen';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded of $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Esitys on ohjelmassa $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Kopio tallennettu kokonaisuudessaan $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Täydellisiä tuloksia ei löytynyt';

  @override
  String get keepAsComplete => 'Säilytä mahdollisimman täydellisenä';

  @override
  String get keptAsComplete => 'Merkitty valmiiksi';

  @override
  String get unableToKeepAsComplete => 'Ei voi merkitä valmiiksi';

  @override
  String recordPromptTitle(String name) {
    return 'Tallennus $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Tämä näytös alkoi $minutes minuuttia sitten, joten tallennus missaa alun.',
      one: 'Tämä näytös alkoi 1 minuutti sitten, joten tallennus missaa alun.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Tallennetaanko myös tuleva esitys, jotta tallenne olisi täydellinen?';

  @override
  String get recordPromptSearchLater =>
      'Kokoa myös tulevat esitykset automaattisesti, kun niitä löytyy, jotta tallenne olisi täydellinen?';

  @override
  String get recordPromptNow => 'Nyt';

  @override
  String get recordPromptLater => 'Tuleva esitys';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min on jo esitetty',
      one: '1 min already aired',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Hakutulokset perustuvat ainoastaan otsikkoon ja kuvaukseen. Tarkista, että kyseessä on sama ohjelma.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Kuvaukset eroavat toisistaan, joten kyseessä saattaa olla eri ohjelma.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Sama jakso (K$season:J$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'On jo asetettu tallennukseen';

  @override
  String get recordPromptTomorrow => 'Huomenna';

  @override
  String get recordNowOnly => 'Tallenna vain kerran';

  @override
  String recordNowAnd(String when) {
    return 'Tallenna nyt ja $when';
  }

  @override
  String get recordNowAndLater => 'Tallennus nyt ja tulevat esitykset';

  @override
  String recordOnlyLater(String when) {
    return 'Tallenna $when ainoastaan';
  }

  @override
  String get recordLaterShowingOnly => 'Näytä vain tulevat tallenteet';

  @override
  String get laterShowingOnlyRequested => 'Tuleva esitys tallennetaan.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Osoitusta ei voitu pyytää, joten mitään ei tallenneta.';

  @override
  String get laterShowingRequested =>
      'Tallennus on alkanut. Myöhempi esitys tallennetaan myös.';

  @override
  String get unableToRequestLaterShowing =>
      'Tallennus alkoi, mutta myöhempää esitysaikaa ei voitu pyytää.';

  @override
  String get siloCodeSignIn => 'Kirjaudu sisään koodilla';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skannaa QR koodi puhelimellasi tai siirry osoitteeseen $address millä tahansa kirjautuneella laitteella ja syötä tämä koodi:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Syötä tämä koodi Silo-sovellukseen laitteella, jolla olet kirjautunut sisään:';

  @override
  String get siloCodeSignInOpened =>
      'Koodi löytyi. Hyväksy kirjautuminen toisella laitteellasi.';

  @override
  String get siloCodeSignInDenied => 'Tätä kirjautumista ei hyväksytty.';

  @override
  String get siloCodeSignInNewCode => 'Hanki uusi koodi';

  @override
  String get siloCodeSignInOff =>
      'Koodilla kirjautuminen on poistettu käytöstä tällä palvelimella.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Tällä tilillä on väliaikainen salasana. Kirjaudu sisään tällä salasanalla kerran, jotta se vaihdetaan.';

  @override
  String get siloApproveSignIn => 'Hyväksy kirjautuminen';

  @override
  String get siloApproveSignInHint => 'Toisella laitteella näkyvä koodi';

  @override
  String get siloApproveSignInApprove => 'Hyväksy';

  @override
  String get siloApproveSignInDone =>
      'Hyväksytty. Toinen laite on kirjautumassa sisään.';

  @override
  String get siloApproveSignInNoRequest =>
      'Kyseisellä koodilla ei ole odottavaa kirjautumista. Tarkista asia tai hanki uusi koodi toisella laitteella.';

  @override
  String get siloNativeOfferTitle => 'Yhdistetäänkö suoraan Siloon?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Tämä osoite on $serverName Jellyfin yhteensopiva palvelu. Moonfin voi muodostaa yhteyden Siloon suoraan osoitteessa $address Silon omilla ominaisuuksilla.';
  }

  @override
  String get siloNativeOfferUse => 'Käytä Siloa';

  @override
  String get siloNativeOfferKeep => 'Pidä Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Tämä Silo-palvelin vaatii uudemman Moonfin-version. Päivitä Moonfin, jotta voit käyttää sitä.';

  @override
  String get siloServerUpdateRequired =>
      'Tämä Silo-palvelin on liian vanha tälle Moonfin-versiolle. Päivitä Silo, jotta voit käyttää sitä.';

  @override
  String get siloTooManyAttempts =>
      'Yritit liian monta kertaa. Yritä myöhemmin uudelleen.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Yritit liian monta kertaa. Yritä uudelleen $wait:n kuluttua.';
  }

  @override
  String get siloServerBusy =>
      'Palvelin on varattu tai käynnistymässä. Yritä myöhemmin uudelleen.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Palvelin on varattu tai käynnistymässä. Yritä uudelleen $wait minuutin kuluttua.';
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
      'Toistoa ei ole käytettävissä tällä Silo-palvelimella.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Tämän Silo-palvelimen käyttämiseen tarvitaan uudempi Moonfin-versio.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Toisto lopetettiin Silo-palvelimella.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Toisto keskeytettiin Silo-palvelimella.';

  @override
  String siloPinTitle(String name) {
    return '$name:n PIN-koodi';
  }

  @override
  String get siloPinHint => 'PIN-koodi';

  @override
  String get siloPinUnlock => 'Avaa';

  @override
  String get siloPinRemember => 'Tallenna PIN koodi tähän laitteeseen';

  @override
  String get siloPinWrong => 'Tuo PIN-koodi ei ole oikea.';

  @override
  String get siloPinLocked =>
      'Liian monta väärää PIN-koodia. Yritä myöhemmin uudelleen.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Liian monta väärää PIN-koodia. Yritä uudelleen $wait.';
  }

  @override
  String get siloPinFailed => 'PIN-koodia ei voitu tarkistaa. Yritä uudelleen.';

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
    return 'Traileri $number';
  }

  @override
  String get subtitled => 'Tekstitetty';

  @override
  String get rommAccount => 'RomM-tili';

  @override
  String get rommAccountIntro =>
      'Yhdistä RomM-tilisi, jotta voit pelata omasta RomM-kirjastostasi ja tallentaa pelitilanteesi RomM:ään.';

  @override
  String get rommLinkAccount => 'Yhdistä RomM-tili';

  @override
  String get rommLinkInstructions =>
      'Kirjaudu sisään RomM:ään ja syötä tämä koodi liittääksesi tilisi.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skannaa QR-koodi puhelimellasi tai siirry osoitteeseen $url';
  }

  @override
  String get rommOpen => 'Avaa RomM';

  @override
  String get rommWaitingForApproval =>
      'Odotan, että hyväksyt koodin RomM:ssä...';

  @override
  String rommLinkedAs(String username) {
    return 'Liitetty nimellä $username';
  }

  @override
  String get rommLinked => 'RomM-tilisi on linkitetty.';

  @override
  String get rommUnlinkNote =>
      'Linkityksen poistaminen estää Moonfinia käyttämästä RomM avaintasi. Avain pysyy RomM järjestelmässä, kunnes poistat sen sieltä API tunnuksistasi.';

  @override
  String get rommUnlink => 'Poista linkki';

  @override
  String get rommLinkExpired =>
      'Koodi vanhentui ennen kuin se ehdittiin hyväksyä. Napsauta linkkiä uudelleen saadaksesi uuden koodin.';

  @override
  String get rommLinkDenied => 'Linkki hylättiin RomM:ssä.';

  @override
  String get rommUnreachable =>
      'Moonfin ei saanut yhteyttä RomM:ään. Yritä uudelleen hetken kuluttua.';

  @override
  String get rommNotAvailable => 'Tällä palvelimella ei ole RomM-kirjastoa.';

  @override
  String get rommAccountLoadFailed => 'RomM-tiliäsi ei voitu ladata.';

  @override
  String get reviews => 'Arvostelut';

  @override
  String get detailSectionReviews => 'Arvostelut';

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
  String get readOnTmdb => 'Lue lisää TMDB:stä';

  @override
  String get addServerButtonSubtitle =>
      'Osoitteen perusteella tai Plex- tai Emby Connect -tilin avulla';

  @override
  String get addServerChooseHow => 'Valitse, miten haluat muodostaa yhteyden.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby tai Silo verkossasi tai verkossa';

  @override
  String get addServerPlexChoice => 'Etsi palvelimet Plex-tilisi avulla';

  @override
  String get addServerAddressHelp =>
      'Sama osoite, jonka avaisit selaimessa, portti mukaan lukien.';

  @override
  String get addServerDetectNote =>
      'Toimii Jellyfinin, Embyn ja Silon kanssa. Plex-osoite avaa Plexin kirjautumissivun.';

  @override
  String addServerChecking(String address) {
    return 'Tarkistaminen $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Tarkista osoite ja portti sekä se, että palvelin on käynnissä.';

  @override
  String get addServerFound => 'Palvelin löytyi';

  @override
  String get addServerFoundNote => 'Jatka valitsemalla, kuka kirjautuu sisään.';

  @override
  String get addServerUseDifferentAddress => 'Käytä toista osoitetta';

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
  String get allArtists => 'Kaikki Artistit';

  @override
  String get libraryZToA => 'Z:sta A:han';

  @override
  String get musicSortYear => 'Vuosi';

  @override
  String get musicFilter => 'Suodatin';

  @override
  String get musicGenreFilterTitle => 'Suodata genren mukaan';

  @override
  String get openAlbum => 'Avaa albumi';

  @override
  String get openPlaylist => 'Avaa soittolista';

  @override
  String get allSongsAToZ => 'Kaikki kappaleet A:sta Z:aan';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Kaikki';

  @override
  String get musicMixEverythingSubtitle =>
      '300 kappaletta satunnaisjärjestyksessä';

  @override
  String get mostPlayed => 'Eniten soitetut';

  @override
  String get musicMixMostPlayedSubtitle => 'Oma top 100';

  @override
  String get musicMixFreshArrivals => 'Uutuudet';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 uusinta kappaletta';

  @override
  String get musicMixRediscover => 'Löydä uudelleen';

  @override
  String get musicMixRediscoverSubtitle =>
      'Suosikit, joita et ole pelannut viime aikoina';

  @override
  String get musicSortMostAlbums => 'Eniten albumeita';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Kirja $index / $total';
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
  String get bookSortZToA => 'Z:sta A:han';

  @override
  String get bookSortMostTitles => 'Eniten nimikkeitä';

  @override
  String get bookSurpriseMe => 'Yllätä minut';

  @override
  String get bookShuffleAudiobooks => 'Äänikirjojen satunnainen toisto';

  @override
  String get bookStartReading => 'Aloita lukeminen';

  @override
  String get bookOtherBooks => 'Muita kirjoja';

  @override
  String get bookDiscoverSearchBooks => 'Hae Open Librarysta';

  @override
  String get bookDiscoverSearchAudiobooks => 'Hae LibriVoxista';

  @override
  String get bookDiscoverFeatured => 'Esittelyssä';

  @override
  String get bookReaderControlsAutoHide =>
      'Ohjaimet piiloutuvat automaattisesti';

  @override
  String get bookReaderControlsStayVisible => 'Ohjaimet pysyvät näkyvissä';

  @override
  String get settingsLivePreview => 'Reaaliaikainen esikatselu';

  @override
  String get settingsHide => 'Piilota asetukset';

  @override
  String get settingsShow => 'Näytä asetukset';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen näkyvät esikatselukuvat';
  }

  @override
  String get settingsPreviewNotShown => 'Ei näkyvissä esikatselussa';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumit, Artistit ja Äänisoittolistat on poistettu käytöstä. Jos haluat näyttää jonkin niistä, siirry kohtaan Rivit, avaa $group kohdasta $disabled ja ota se käyttöön.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Nähdäksesi Albumeja, Artisteja tai Äänisoittolistoja Etusivulla, kytke ensin päälle $setting. Mene sitten Riveille, avaa $group kohdasta $disabled ja kytke yksi päälle.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Kokoelmat rivi on poistettu käytöstä. Näyttääksesi sen siirry kohtaan Rivit, avaa $group kohdan $disabled alta ja ota se käyttöön.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Nähdäksesi Kokoelmat rivin Etusivulla, kytke ensin päälle $setting. Mene sitten Rivit kohtaan, avaa $group kohdasta $disabled, ja kytke se päälle.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Kids Mode nämä rivit eivät näy aloitussivulla, joten nämä asetukset eivät vaikuta siihen.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Valitse rivi kohdassa Rivit, osiossa $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Ota $setting käyttöön ja valitse sitten rivi kohdasta Rows';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Kids Mode pitää tämän pois päältä Etusivu';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Musiikkia ei ole näytettävissä, joten Home jättää nämä rivit pois.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Näissä riveissä ei ole mitään näytettävää, joten Home jättää ne pois.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Näytettäviä kokoelmia ei ole, joten Home jättää tämän rivin pois.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Tämä muuttaa vain niiden kokoelmien rivejä, jotka on lisätty Rows-kohtaan. Kokoelma rivi näyttää samalta.';

  @override
  String get settingsPreviewSaved => 'Tallennettu';

  @override
  String get smartSearch => 'Älykäs haku';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Älykäs haku päällä $seerr';
  }

  @override
  String get calendar => 'Kalenteri';

  @override
  String get showCalendarButton => 'Näytä kalenteri painike';

  @override
  String get showCalendarButtonSubtitle =>
      'Näytä tulevien jaksojen ja elokuvien kalenteri navigointipalkissa';

  @override
  String get calendarFullCalendar => 'Koko kalenteri';

  @override
  String get calendarUpcoming => 'Tulevat tapahtumat';

  @override
  String get calendarRecentlyAired => 'Äskettäin esitetty';

  @override
  String get calendarRemindMe => 'Muistuta minua';

  @override
  String get calendarReminderSet => 'Muistutus asetukset';

  @override
  String get calendarReminderFailed => 'Muistutusta ei voitu tallentaa';

  @override
  String get calendarReadyToWatch => 'Valmista katsottavaksi';

  @override
  String get calendarComingUpThisWeek => 'Tällä viikolla ohjelmassa';

  @override
  String get calendarNothingUpcoming => 'Ei tulossa mitään';

  @override
  String get calendarNothingRecent => 'Viime aikoina ei ole lähetetty mitään';

  @override
  String get calendarEmptyDay => 'Tänään ei ole mitään';

  @override
  String get calendarStartsIn => 'Aloittaa';

  @override
  String get calendarUnitDays => 'päivää';

  @override
  String get calendarUnitHours => 'hr';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day at $time';
  }

  @override
  String get calendarAllDay => 'Koko päivän';

  @override
  String get calendarBadgeSeriesPremiere => 'Sarjan ensiesitys';

  @override
  String get calendarBadgeSeasonPremiere => 'Uusi kausi';

  @override
  String get calendarBadgeSeasonFinale => 'Finaali';

  @override
  String get calendarBadgeMidseasonFinale => 'Kauden puolivälin finaali';

  @override
  String get calendarBadgeSeriesFinale => 'Sarjan finaali';

  @override
  String get calendarBadgeNew => 'UUTTA';

  @override
  String get calendarStatusInLibrary => 'Kirjastossa';

  @override
  String get calendarNotMonitored => 'Ei seurata';

  @override
  String get calendarMovieDetails => 'Elokuvan tiedot';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalenteri on rajoitettu tämän palvelimen järjestelmänvalvojille.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Järjestelmänvalvojan on kirjauduttava Seerr-palveluun Moonfinissä, ennen kuin kalenteri voidaan ladata.';

  @override
  String get calendarProblemNotConfigured =>
      'Sonarr- tai Radarr-palvelinta ei ole vielä liitetty.';

  @override
  String get calendarProblemFailed => 'Kalenteria ei voitu ladata.';

  @override
  String get calendarSettingsSubtitle =>
      'Kalenterin tyylit, suodattimet ja toiminnot';

  @override
  String get calendarSettingsView => 'Näkymä';

  @override
  String get calendarSettingsStyle => 'Kalenterin tyyli';

  @override
  String get calendarSettingsStyleDescription =>
      'Mitä ”Kalenteri”-painike avaa. Kummassakin koko kuukausi avautuu yhdellä painalluksella.';

  @override
  String get calendarSettingsStyleAgenda => 'Esityslista';

  @override
  String get calendarSettingsStyleCountdown => 'Lähtölaskenta';

  @override
  String get calendarSettingsWeekStart => 'Viikko alkaa';

  @override
  String get calendarSettingsWhatShows => 'Mitä ohjelmia';

  @override
  String get calendarSettingsScope => 'Sarja';

  @override
  String get calendarSettingsScopeDescription =>
      'My Shows palvelu tallentaa sarjat, jotka olet merkinnyt suosikeiksi tai joiden katsomisen olet aloittanut';

  @override
  String get calendarSettingsScopeEverything => 'Kaikki';

  @override
  String get calendarSettingsScopeMyShows => 'Minun sarjat';

  @override
  String get calendarSettingsUnmonitored => 'Sisällytä ei seuratut';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Luettele myös ne jaksot ja elokuvat, joita Sonarr ja Radarr eivät ole asetettuja lataamaan';

  @override
  String get calendarSettingsSpecials => 'Erikoisjaksot';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Kauden 0 jaksot, kuten lisämateriaalia ja juhlapyhäerikoisjaksot';

  @override
  String get calendarSettingsBadges => '”Premiere”- ja ”finale” tunnisteet';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Sarjojen ensiesitykset, finaalit ja uudet kaudet';

  @override
  String get calendarSettingsColorBy => 'Väritä';

  @override
  String get calendarSettingsColorByDescription =>
      'Tyyppi kertoo, ovatko kyseessä sarjan jaksot vai elokuvat. Tila kertoo, mitä kirjastossasi on, mitä on tulossa tai mitä puuttuu.';

  @override
  String get calendarSettingsColorByType => 'Tyyppi';

  @override
  String get calendarSettingsImageType => 'Kortin kuva';

  @override
  String get calendarSettingsImageTypeDescription => 'Countdown rivien kuvitus';

  @override
  String get calendarSettingsSpoilerSafe => 'Ei sisällä spoilereita';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Piilota niiden sarjojen jaksonimikkeet ja kuvat, joiden katsomisessa olet jäljessä';

  @override
  String get calendarSettingsActions => 'Toimenpiteet';

  @override
  String get calendarSettingsSelectAction => 'Kohteen valitseminen';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Mitä ”OK” painike tai napautus tekee kohteelle, joka on jo kirjastossasi';

  @override
  String get calendarSettingsSelectDetails => 'Avaa tiedot';

  @override
  String get calendarSettingsSelectPlay => 'Toista kirjastossa ollessa';

  @override
  String get calendarSettingsRequestButton => 'Pyydä painike';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Näytä ”Pyydä Seerriltä” painike puuttuvien elokuvien ja kausien kohdalla';

  @override
  String get calendarSettingsReminders => 'Muistutukset';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Näytä ”Muistuta minua” toiminto, joka lähettää ilmoituksen, kun teos lisätään kirjastoosi';

  @override
  String get calendarRowSeeAll => 'Katso kaikki kortti';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Lopeta seuraavat rivit kortilla, joka avaa kalenterin';

  @override
  String get showNextAirDate => 'Seuraava lähetyspäivä lopussa';

  @override
  String get showNextAirDateSubtitle =>
      'Jos seuraava jakso ei ole vielä kirjastossasi, jakson lopussa näkyvässä kortissa kerrotaan, milloin se lähetetään';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours avattu';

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
  String get afterHoursPlay => 'Toista';

  @override
  String get afterHoursLeaderboards => 'Tulostaulukot';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Tulokset palvelimelta $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Tämän laitteen tulokset';

  @override
  String get afterHoursGameOver => 'Game over';

  @override
  String afterHoursNewRank(int rank) {
    return 'Uusi #$rank tulostaululla';
  }

  @override
  String get afterHoursPlayAgain => 'Pelaa uudelleen';

  @override
  String get afterHoursBackToArcade => 'Takaisin pelihalliin';

  @override
  String get afterHoursArcade => 'Pelihalli';

  @override
  String get afterHoursLandscapeNote => 'Muuttuu vaakasuuntaiseksi pelatessasi';

  @override
  String get afterHoursTouch => 'Kosketus';

  @override
  String get afterHoursNewTag => 'UUSI';

  @override
  String get afterHoursNoScores => 'Tuloksia ei ole vielä';

  @override
  String get afterHoursPerfect => 'TÄYDELLINEN';

  @override
  String get afterHoursBoxSet => 'BOX SARJA';

  @override
  String get afterHoursBufferRun => 'Puskuri ajo';

  @override
  String get afterHoursBufferRunGenre =>
      'Loputon juoksupeli, jossa on painovoimakäännös';

  @override
  String get afterHoursBufferRunPitch =>
      'Latausnäytön juoksija pääsee vihdoin jonnekin. Kaksoishyppy ja painovoima kääntävät sen kattoon.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK, hyppää, taas ilmassa kääntyäksesi toiselle puolelle. Liukua alas. Katossa vaihda ylös ja alas.';

  @override
  String get afterHoursBufferRunTouch =>
      'Napauta hypätäksesi ja napauta uudelleen ilmassa tehdäksesi volttia. Pyyhkäise juoksusuuntaasi kohti liukua varten.';

  @override
  String get afterHoursFastForward => 'Nopea kelaus eteenpäin';

  @override
  String get afterHoursFastForwardGenre => 'Kolmiraita-juoksija';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprintti kolmen aulakäytävän läpi. Hyppää matalan tavaran yli, ja muista, että popcorniautot eivät väistä ketään.';

  @override
  String get afterHoursFastForwardRemote =>
      'Ylös ja alas vaihdetaan kaistaa. OK hyppää.';

  @override
  String get afterHoursFastForwardTouch =>
      'Vaihda kaistaa pyyhkäisemällä ylös tai alas. Napauta hypätäksesi.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Grid crawler';

  @override
  String get afterHoursCableCrawlPitch =>
      'Ohjaa HDMI kaapeli TV kaapin taakse ja kytke signaaliin. Jokainen palkki tekee siitä pidemmän.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Nuolet kääntyvät. Kaapeli ei pysähdy koskaan.';

  @override
  String get afterHoursCableCrawlTouch => 'Käännä pyyhkäisemällä.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'One-button stacker';

  @override
  String get afterHoursCaseStackPitch =>
      'Rakenna hyllyn korkuinen torni Blu-ray-koteloista, joista jokainen on nimike omasta kirjastostasi. Mikä tahansa reunojen yli roikkuva leikataan pois, joten tähtää ne keskelle.';

  @override
  String get afterHoursCaseStackRemote => 'OK keskeyttää tapahtuman.';

  @override
  String get afterHoursCaseStackTouch => 'Napauta missä tahansa pudottaaksesi.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Paddle breaker';

  @override
  String get afterHoursPixelPurgePitch =>
      'Huono enkoodaus jätti kuvaan runsaasti ruutumaisia artefakteja, ja ne valuvat alaspäin joka sekunti hieman. Pomppauta toistopainiketta hakupalkista poistaaksesi ne ennen kuin ne saavuttavat sen.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Vasemmalla ja oikealla liu’utat pesukoneen. Pallo lähtee liikkeelle itsestään.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Vedä hiirtä liu\'uttaaksesi liukusäädintä.';

  @override
  String get afterHoursHowToPlay => 'Kuinka pelata';

  @override
  String get afterHoursStart => 'Aloita';

  @override
  String get afterHoursBackToGame => 'Takaisin peliin';

  @override
  String get afterHoursEnemies => 'Viholliset';

  @override
  String get afterHoursObstacles => 'Esteet';

  @override
  String get afterHoursPowerups => 'Powerups';

  @override
  String get afterHoursCastShieldLine => 'Kilpi, joka kestää yhden iskun.';

  @override
  String get afterHoursCastPointsLine => '25 pistettä osalta.';

  @override
  String get afterHoursCastLagBat => 'Lag Bat';

  @override
  String get afterHoursCastLagBatLine =>
      'Se syöksyy kohti pään korkeudella. Liukahda sen alta.';

  @override
  String get afterHoursCastGremlin => 'Static Gremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Se hyppii lattiaa tai kattoa pitkin sinua kohti. Hyppää sen yli.';

  @override
  String get afterHoursCastCable => 'Cable Coil';

  @override
  String get afterHoursCastCableLine =>
      'Matalalla lattialla tai katossa. Hyppää sen yli.';

  @override
  String get afterHoursCastBanner => 'Buffering Banner';

  @override
  String get afterHoursCastBannerLine =>
      'Liukahda kyltin alle. Sen pylväs toimii seinänä toisella puolella.';

  @override
  String get afterHoursCastSkipIntro => 'Ohita johdanto';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Kolmen sekunnin vauhti, joka murskaa kaiken.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Loose Reel';

  @override
  String get afterHoursCastRollingReelLine =>
      'Se vyöryy kaistallasi nopeammin kuin sinä juokset. Hyppää sen yli.';

  @override
  String get afterHoursCastUsher => 'Usher';

  @override
  String get afterHoursCastUsherLine =>
      'Kävelee sinua kohti ja vaihtaa kaistaa kerran.';

  @override
  String get afterHoursCastVelvetRope => 'Velvet Rope';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Matala. Hyppää sen yli tai vaihda kaistaa.';

  @override
  String get afterHoursCastPopcornCart => 'Popcorn Cart';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Liian korkea hyppäämiseen. Vaihda kaistaa.';

  @override
  String get afterHoursCastFrontRowPass => 'Front Row Pass';

  @override
  String get afterHoursCastMagnet => 'Magneetti';

  @override
  String get afterHoursCastMagnetLine =>
      'Kerää lippuja jokaiselta kaistalta kahdeksan sekunnin ajan.';

  @override
  String get afterHoursCastTicket => 'Lippu';

  @override
  String get afterHoursCastBug => 'Interference Bug';

  @override
  String get afterHoursCastBugLine => 'Wanders at random.';

  @override
  String get afterHoursCastTangle => 'Tangle';

  @override
  String get afterHoursCastTangleLine => 'Se jahtaa hitaasti tulppaasi.';

  @override
  String get afterHoursCastStatic => 'Staattinen';

  @override
  String get afterHoursCastStaticLine =>
      'Kuollut solu. Yksi ilmestyy joka kolmas signaali.';

  @override
  String get afterHoursCastBrick => 'Power Brick';

  @override
  String get afterHoursCastBrickLine => 'A 2 by 2 block every fifth signal.';

  @override
  String get afterHoursCastGhost => 'Aave';

  @override
  String get afterHoursCastGhostLine =>
      'Viisi sekuntia, jonka aikana kuljetaan kaiken läpi paitsi reunan ohi.';

  @override
  String get afterHoursCastSnip => 'Snip';

  @override
  String get afterHoursCastSnipLine =>
      'Leikkaa kaapeli kahtia, niin saat lisäpisteitä.';

  @override
  String get afterHoursCastSignal => 'Signaali';

  @override
  String get afterHoursCastSignalLine => 'Pisteitä ja vielä kaksi osuutta.';

  @override
  String get afterHoursCastShelfCat => 'Shelf Cat';

  @override
  String get afterHoursCastShelfCatLine =>
      'Lyö palloa sitä mukaa kuin se tulee, jotta se liukuu nopeammin.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray kotelo';

  @override
  String get afterHoursCastBluCaseLine =>
      'Nimike kirjastostasi. Ylitys leikataan pois.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Joka kymmenes tapaus. Liukuu paljon nopeammin.';

  @override
  String get afterHoursCastPerfect => 'Täydellinen pudotus';

  @override
  String get afterHoursCastPerfectLine =>
      'Jos osut juuri oikeaan kohtaan, pino kasvaa hieman.';

  @override
  String get afterHoursCastBoxSet => 'Box Set';

  @override
  String get afterHoursCastBoxSetLine =>
      'Kolme täydellistä pudotusta peräkkäin laajentaa sitä huomattavasti.';

  @override
  String get afterHoursCastDeadPixel => 'Viallinen pikseli';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Putoaa puhdistetuista lohkoista. Kun sen nappaa kiinni, puhdistin kutistuu.';

  @override
  String get afterHoursCastMacroblock => 'Makrolohko';

  @override
  String get afterHoursCastMacroblockLine =>
      'Yksi osuma riittää sen tyhjentämiseen.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Se kestää kolme osumaa ja pudottaa tehostuksen.';

  @override
  String get afterHoursCastHdrLine =>
      'Kahdeksan sekunnin ajan kaksi kertaa niin leveä scrubber.';

  @override
  String get afterHoursCastBufferNet => 'Bufferi';

  @override
  String get afterHoursCastBufferNetLine =>
      'scrubberin alla oleva verkko, joka estää yhden ohi menneen pallon.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Napauta hypätäksesi ja napauta uudelleen ilmassa kääntyäksesi toiselle puolelle. Pyyhkäise omaa puoltasi kohti liu’uttaaksesi.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Vasemmalle ja oikealle liu’uta scrubberia.';

  @override
  String get remoteMediaNotificationTitle => 'Etätoiston ilmoitus';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Näytä järjestelmän mediaohjauspainikkeet, kun katsot sisältöä toisella laitteella';

  @override
  String get remoteActivityWatching => 'Katsomassa Moonfinissä';

  @override
  String get remoteActivityListening => 'Kuuntele Moonfinissä';

  @override
  String get clickpadSeeking => 'Salli Clickpad Etsintä';

  @override
  String get clickpadSeekingDescription =>
      'Sivuttaisliikkeet vasemmalle, oikealle kosketuslevyllä mahdollistavat kelauksen. Muussa tapauksessa ensimmäinen liike avaa ohjausvalikon.';

  @override
  String get clickpadSeekingControlsVisible => 'Kun ohjaimet ovat näkyvissä';

  @override
  String get clickpadSeekingPausedOnly => 'Vain tauolla';

  @override
  String get topNavbarStyle => 'Yläpalkin tyyli';

  @override
  String get topNavbarStyleClassic => 'Klassinen';

  @override
  String get topNavbarStyleTabline => 'Otsikkorivi';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Vakiopalkki';

  @override
  String get topNavbarStyleTablineHint =>
      'Alleviivatut tekstivälilehdet, ilman nappia';

  @override
  String get topNavbarStyleAtlasHint =>
      'Välilehdet avaavat paneelin, jossa on pikakuvakkeita ja kuvamateriaalia';

  @override
  String get sidebarStyle => 'Sivupalkin tyyli';

  @override
  String get sidebarStyleClassic => 'Klassinen';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'Vakiomuotoinen sivupalkki';

  @override
  String get sidebarStyleReelHint => 'Pyörä, joka pyörii määränpäiden läpi';

  @override
  String get sidebarStyleMosaicHint =>
      'Laattapaneeli, jossa on kirjaston taideteoksia';

  @override
  String navContinueIn(String section) {
    return 'Jatka $section';
  }

  @override
  String navFeatured(String title) {
    return 'Esittelyssä: $title';
  }

  @override
  String get navOpenMenu => 'Avaa valikko';

  @override
  String get navReelSwipeHint =>
      'Päivitä pyyhkäisemällä, napauta keskeltä siirtyäksesi eteenpäin';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Koska sinä nautit siitä $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Koska katsoit';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Koska katsoit $title';
  }

  @override
  String get siloSectionForYou => 'Sinulle';

  @override
  String get siloSectionHiddenGems => 'Piilotetut aarteet';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Korkeasti arvioitu kirjastossasi';

  @override
  String get siloSectionNextInYourSeries => 'Sarjan seuraava osa';

  @override
  String get siloSectionPickedFromYourHistory => 'Valittu selaushistoriastasi';

  @override
  String get siloSectionPopularOnServer => 'Suosittuja tällä palvelimella';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Profiilit, joista olet pitänyt';

  @override
  String get siloSectionRandomPicks => 'Satunnaiset valinnat';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Äskettäin lisätyt äänikirjat';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Äskettäin lisätyt e-kirjat';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Viime aikoina lisätty $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Äskettäin lisätyt mangat';

  @override
  String get siloSectionRecentlyAddedMovies => 'Äskettäin lisätyt elokuvat';

  @override
  String get siloSectionRecentlyAddedTv => 'Äskettäin lisätyt TV-ohjelmat';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Äskettäin julkaistut äänikirjat';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Äskettäin julkaistut e-kirjat';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Äskettäin julkaistut jaksot sarjassa $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Julkaistu äskettäin $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Äskettäin julkaistut mangat';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Äskettäin julkaistut elokuvat';

  @override
  String get siloSectionRecommendedForYou => 'Suosituksia sinulle';

  @override
  String get siloSectionReturningShows => 'Palaavat sarjat';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Joulun klassikot';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Joulukomediat';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Perheen joulu';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Joulun suosikit';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmarkin joulu';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Joulun romanttiset komediat';

  @override
  String get siloSectionSeasonalEasterFaith => 'Pääsiäistarinat';

  @override
  String get siloSectionSeasonalEasterFamily => 'Pääsiäiselokuvat';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Perheen suosikit';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Perheen elokuvailta';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animoitu Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Perheen halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloweenin suosikit';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween kauhu';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Uudenvuoden elokuvat';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Lauantaiaamun piirretyt';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Lauantaiaamun suosikit';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-luvun lauantaiaamut';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irlantilainen elokuva';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irlantilainen televisio';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Kesän suurhittielokuvat';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klassisia kesäelokuvia';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Kesän nostalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Kiitospäivän elokuvat';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Hyvää oloa tuovat suosikit';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Ystävänpäivän suosikit';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassisia rakkaustarinoita';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romanttiset draamat';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Ystävänpäivän romanttiset komediat';

  @override
  String get siloSectionSeasonalPicks => 'Kausisuositukset';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Top $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Päivän suosituimmat valinnat';

  @override
  String get siloSectionTopRated => 'Parhaiten arvioidut';

  @override
  String get siloSectionTopRatedMovies => 'Parhaiten arvioidut elokuvat';

  @override
  String get siloSectionTopRatedTv => 'Parhaiten arvioidut televisiot';

  @override
  String get siloSectionTrendingOnServer => 'Trendit palvelimella';

  @override
  String get siloSectionTrendingThisWeek => 'Tämän viikon trendit';

  @override
  String get recordingsScopeMine => 'Minun';

  @override
  String get recordingsScopeEveryone => 'Kaikkien';

  @override
  String get myRecordings => 'Omat Tallenteeni';

  @override
  String get myRecordingsEmpty =>
      'Tänne näkyvät tallennukset, jotka olet aikatauluttanut.';

  @override
  String get addToMyRecordings => 'Lisää omiin tallenteisiini';

  @override
  String get addedToMyRecordings => 'Lisätty Omiin tallenteisiini';

  @override
  String get addSeriesToMyRecordings => 'Lisää sarja Omiin tallenteisiini';

  @override
  String ownerRecordingOne(String name) {
    return '$name tallentaa tätä';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ja $second nauhoittavat tätä';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muut käyttäjät tallentavat tätä',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name odottaa myös tätä';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first and $second odottavat myös tätä';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count myös muut käyttäjät odottavat tätä',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name tämä näkyy myös kohdassa ”Omat tallenteet”. Peruuttaminen keskeyttää sen kaikille.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first and $second Tämä löytyy myös kohdasta ”Omat tallenteet”. Peruuttaminen keskeyttää sen kaikille.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Myös muilla käyttäjillä on tämä kohdassa ”Omat tallenteet”. Peruuttaminen lopettaa sen kaikille.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name Tämä näkyy myös kohdassa ”Omat tallenteet”. Poistamalla se poistetaan kaikilta.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first and $second Tämä näkyy myös kohdassa ”Omat tallenteet”. Poistamalla se poistetaan kaikilta.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Myös muilla käyttäjillä on tämä kohde Omat tallenteet -kohdassa. Poistaminen poistaa sen kaikilta.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Säilytä';

  @override
  String get sharedCancelForEveryone => 'Peruuta kaikille';

  @override
  String get sharedDeleteForEveryone => 'Poista kaikilta';

  @override
  String get sharedSeriesChange =>
      'Myös muut käyttäjät tallentavat tämän sarjan. Muutokset koskevat kaikkia.';

  @override
  String get sharedKeepAsIs => 'Säilytä ennallaan';

  @override
  String get sharedChangeForEveryone => 'Muutos kaikille';

  @override
  String get showOriginalTitle => 'Näytä alkuperäinen otsikko';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Näytä alkuperäinen otsikko yksityiskohtaisilla sivuilla, jos se eroaa lokalisoidusta otsikosta';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Näytä kirjaston aineistojen alkuperäinen nimi, jos se eroaa lokalisoidusta nimestä';

  @override
  String get originalTitleModeOff => 'Pois';

  @override
  String get originalTitleModeReplace => 'Näytä alkuperäinen otsikko';

  @override
  String get originalTitleModeSubtitle => 'Näytä alaotsikkona';

  @override
  String get originalTitleModeParentheses => 'Näytä suluissa';

  @override
  String get readerLayoutSingle => 'Yksittäinen';

  @override
  String get readerLayoutTwoPage => 'Kaksisivuinen';

  @override
  String get readerLayoutVertical => 'Pystysuora';

  @override
  String get readerRightToLeft => 'Oikealta vasemmalle (manga)';

  @override
  String get readerLeftToRight => 'Vasemmalta oikealle';

  @override
  String get readerThumbnails => 'Pikkukuvat';

  @override
  String get readerHighlight => 'Kohokohta';

  @override
  String get readerHighlightSaved => 'Kohokohta tallennettu';

  @override
  String get readerTextSelected => 'Valittu teksti';

  @override
  String get readerSearchInDocument => 'Aloita haku asiakirjasta';

  @override
  String get readerContents => 'Sisältö';

  @override
  String get readerHighlights => 'Kohokohdat';

  @override
  String get readerNoHighlights => 'Ei vielä kohokohtia';

  @override
  String get readerSettings => 'Lukuasetukset';

  @override
  String get readerThemeOriginal => 'Alkuperäinen';

  @override
  String get readerThemePaper => 'Paperi';

  @override
  String get readerThemeQuiet => 'Hiljainen';

  @override
  String get readerThemeCalm => 'Rauhallinen';

  @override
  String get readerThemeNight => 'Yö';

  @override
  String get readerFontSystem => 'Järjestelmä';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Tasaa';

  @override
  String get readerBold => 'Lihavoitu';

  @override
  String get readerScroll => 'Vieritä';

  @override
  String get readerInvertColors => 'Käännä värit';

  @override
  String get readerMarkRead => 'Merkitse luetuksi';

  @override
  String get readerReload => 'Lataa uudelleen';

  @override
  String get readerFontBook => 'Kirja';

  @override
  String get readerLinkFailed => 'Tätä linkkiä ei voitu avata';

  @override
  String get readerFitPage => 'Sovita sivu';

  @override
  String get readerFitWidth => 'Sovita leveys';

  @override
  String get readerFitHeight => 'Sovita korkeus';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Lue seuraava numero';

  @override
  String get readerPdfWrongPassword =>
      'Tuo salasana ei avaa tätä PDF tiedostoa';

  @override
  String get shufflePickBadge => 'AUTA MINUA VALITSEMAAN';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Kysymys $current / $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current / $total';
  }

  @override
  String get shufflePickYourAnswers => 'VASTAUKSESI';

  @override
  String get shufflePickChange => 'Muuta';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'KYSYMYS $number';
  }

  @override
  String get shufflePickTypeTitle => 'Elokuva vai sarja?';

  @override
  String get shufflePickTypeSub =>
      'Valitse yksi, tai anna sen olla kumpi tahansa.';

  @override
  String get shufflePickMovie => 'Elokuva';

  @override
  String get shufflePickShow => 'Sarja';

  @override
  String get shufflePickEither => 'Kumpi tahansa';

  @override
  String get shufflePickAnythingGoes => 'Kaikki käy';

  @override
  String get shufflePickMovieOrShow => 'Elokuva tai sarja';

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
  String get shufflePickLibraryTitle => 'Mikä kirjasto?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Luettelossa on vain kirjastot joissa on elokuvia.';

  @override
  String get shufflePickLibrarySubShows =>
      'Luettelossa on vain kirjastot joissa on sarjoja.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Luettelossa on vain kirjastot, joissa on elokuvia tai sarjoja.';

  @override
  String get shufflePickAllLibraries => 'Kaikki kirjastot';

  @override
  String get shufflePickGenreTitle =>
      'Onko sinulla jotain tiettyä genreä mielessä?';

  @override
  String get shufflePickGenreSub =>
      'Valitse yksi vaihtoehto tai jätä valinta avoimeksi.';

  @override
  String get shufflePickAnyGenre => 'Mikä tahansa genre';

  @override
  String get shufflePickTimeTitle => 'Kuinka paljon aikaa sinulla on?';

  @override
  String get shufflePickTimeSub =>
      'Valitsemme vain elokuvia, joita ehdit katsoa.';

  @override
  String get shufflePickTimeShort => 'Alle 90 minuuttia';

  @override
  String get shufflePickTimeShortHint => 'Jotain lyhyempää';

  @override
  String get shufflePickTimeNormal => 'Noin 2 tuntia';

  @override
  String get shufflePickTimeNormalHint => 'Tavallinen elokuvailta';

  @override
  String get shufflePickTimeLong => 'Eeppistä';

  @override
  String get shufflePickTimeLongHint => 'Pitkätkin ovat tervetulleita';

  @override
  String get shufflePickDoesntMatter => 'Ei sillä ole väliä';

  @override
  String get shufflePickAnyLength => 'Mikä tahansa pituus';

  @override
  String get shufflePickSeenTitle => 'Oletko nähnyt tämän aiemmin?';

  @override
  String get shufflePickSeenSub =>
      'Pysy uusissa vai palaa vanhaan suosikkiisi.';

  @override
  String get shufflePickSomethingNew => 'Jotain uutta';

  @override
  String get shufflePickSomethingNewHint => 'Jota en ole nähnyt';

  @override
  String get shufflePickRewatch => 'Uudelleenkatselu';

  @override
  String get shufflePickRewatchHint => 'Vanha suosikki';

  @override
  String get shufflePickSeenOrNot => 'Nähty vai ei';

  @override
  String get shufflePickProgressTitle =>
      'Jotain uutta vai jatketaanko katsomista?';

  @override
  String get shufflePickProgressSub =>
      'Aloita uusi sarja tai jatka jo aloittamaasi.';

  @override
  String get shufflePickStartNew => 'Aloita jotain uutta';

  @override
  String get shufflePickStartNewHint => 'Sarjat, joita et ole vielä aloittanut';

  @override
  String get shufflePickKeepWatching => 'Jatka katsomista';

  @override
  String get shufflePickKeepWatchingHint => 'Jatka siitä, mihin jäit';

  @override
  String get shufflePickNewOrStarted => 'Uusi tai aloitettu';

  @override
  String get shufflePickSurprise => 'Yllätä minut';

  @override
  String get shufflePickPicked => 'SINULLE VALITTU';

  @override
  String get shufflePickClosest => 'LÄHIN OSUMA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mikään ei vastannut jokaista vastausta, joten tämä valinta ohittaa $answers vastauksesi.',
      one:
          'Mikään ei vastannut jokaista vastausta, joten tämä valinta ohittaa $answers vastauksesi.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'nähnyt sen';

  @override
  String get shufflePickRelaxProgress => 'uusi tai aloitettu';

  @override
  String get shufflePickRelaxTime => 'aika';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'kirjasto';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ja $second';
  }

  @override
  String get shufflePickMoreInfo => 'Lisätietoja';

  @override
  String get shufflePickNotThisOne => 'Ei tämä';

  @override
  String get shufflePickShuffleAgain => 'Sekoita uudelleen';

  @override
  String get shufflePickStartOver => 'Aloita alusta';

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
  String get shufflePickAlsoFits => 'SOPII MYÖS';

  @override
  String get shufflePickInProgress => 'Käynnissä';

  @override
  String get shufflePickNothing => 'Ei mitään, mistä valita';

  @override
  String get shufflePickLoadFailed => 'Tiedostoa ei voitu ladata palvelimelta.';

  @override
  String get subtitleSyncTitle => 'Synkronoi äänen kanssa';

  @override
  String get subtitleSyncAction => 'Synkronointi';

  @override
  String get subtitleSyncReset => 'Nollaa ajastus';

  @override
  String get subtitleSyncOriginalTiming => 'Alkuperäinen ajoitus';

  @override
  String get subtitleSyncHint =>
      'Palvelin kuuntelee ääntä ja siirtää tekstityksiä vastaamaan sitä. Pitkässä videossa tämä voi viedä muutaman minuutin.';

  @override
  String get subtitleSyncQueued => 'Odotetaan palvelinta';

  @override
  String get subtitleSyncAnalyzing => 'Äänen kuuntelu';

  @override
  String get subtitleSyncMatching => 'Tekstitysten sovittaminen';

  @override
  String get subtitleSyncAlreadySynced =>
      'Tekstitykset ovat jo synkronoituna äänen kanssa.';

  @override
  String get subtitleSyncNoMatch =>
      'Nämä tekstitykset eivät täsmää äänen kanssa. Ne ovat luultavasti tarkoitettu toiselle julkaisulle.';

  @override
  String get subtitleSyncNoAudio =>
      'Palvelin ei pysty toistamaan tämän videon ääntä.';

  @override
  String get subtitleSyncUnavailable =>
      'Palvelin ei voi tällä hetkellä synkronoida tekstityksiä. Yritä myöhemmin uudelleen.';

  @override
  String get subtitleSyncChanged =>
      'Tekstitykset muuttuivat synkronoinnin aikana. Yritä uudelleen.';

  @override
  String get subtitleSyncFailed => 'Tekstityksiä ei saatu synkronoitua.';

  @override
  String get subtitleSyncResetDone => 'Alkuperäinen ajoitus on palautettu.';

  @override
  String get subtitleSyncError =>
      'Palvelimen tekstityksen synkronointia ei voitu toimittaa.';

  @override
  String get subtitleSyncForbidden =>
      'Tämä tili ei voi synkronoida tekstityksiä.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Synkronoitu ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Palvelin synkronoi edelleen. Uusi ajoitus osoittaa, milloin tekstitykset ladataan seuraavan kerran.';

  @override
  String get favoriteMoviesRow => 'Suosikkielokuvat';

  @override
  String get favoriteSeriesRow => 'Suosikkisarjat';

  @override
  String get favoriteEpisodesRow => 'Suosikkijaksoja';

  @override
  String get favoritePeopleRow => 'Suosikkini';

  @override
  String get favoriteArtistsRow => 'Suosikkiartistit';

  @override
  String get favoriteMusicVideosRow => 'Suosikkimusiikkivideot';

  @override
  String get favoriteAlbumsRow => 'Suosikkialbumit';

  @override
  String get favoriteSongsRow => 'Suosikkikappaleet';

  @override
  String get imdbListsTitle => 'IMDb-listat';

  @override
  String get imdbListsSubtitle => 'Lajittele IMDb-taulukon rivit.';

  @override
  String get tmdbListsTitle => 'TMDB Listat';

  @override
  String get tmdbListsSubtitle => 'Lajittele TMDB-taulukon rivit.';

  @override
  String get tmdbListsNeedsKey =>
      'TMDB API-avain täytyy määrittää Moonbase-asetuksissa tätä ominaisuutta varten.';

  @override
  String get seerrRowsTitle => 'Seerr Rivit';

  @override
  String get seerrRowsSubtitle => 'Määritä Seerr Discovery -rivit.';

  @override
  String get customRowsTitle => 'Mukautetut rivit';

  @override
  String get customRowsSubtitle =>
      'LISÄASETUKSET: Määritä mukautetut aloitusrivit useista eri lähteistä.';

  @override
  String get mediaTypeBadgesTitle => 'Mediatyypin merkit';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Näytä ELOKUVA / SARJA merkinnät ulkoisissa kotirivin korteissa';

  @override
  String get refreshCustomRowsTitle => 'Päivitä Mukautetut Rivit';

  @override
  String get refreshCustomRowsSubtitle =>
      'Pakota mukautettujen rivivälimuistien täysi päivitys.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Päivitetään Mukautettuja Rivejä';

  @override
  String get refreshCustomRowsProgressBody =>
      'Päivitetään mukautettuja rivejä ja niiden välimuisteja...';

  @override
  String get refreshCustomRowsDone => 'Mukautetut rivit on päivitetty.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Mukautettujen rivien päivitys epäonnistui: $detail';
  }

  @override
  String get rewatchRowTitle => 'Katso uudelleen';

  @override
  String get displayRewatchRow => 'Näytä ”Katso uudelleen” -rivi';

  @override
  String get displayRewatchRowSubtitle =>
      'Näytä Uudelleenkatselurivi Kotiosioissa.';

  @override
  String get rewatchSortDescription =>
      'Valitse valmiiden kohteiden lajittelutapa';

  @override
  String get rewatchSortRecentlyWatched => 'Viimeksi katsotut';

  @override
  String get rewatchSortRandom => 'Satunnainen';

  @override
  String get rewatchIncludeMovies => 'Sisällytä elokuvat';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Näytä katsotut elokuvat ”Katso uudelleen” -rivillä';

  @override
  String get rewatchIncludeShows => 'Lisää ohjelmat';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Näytä katsotut TV-ohjelmat ”Katso uudelleen” -rivillä';

  @override
  String get rewatchIncludeCollections => 'Sisällytä kokoelmat';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Näytä katsotut kokoelmat ”Katso uudelleen” -rivillä';

  @override
  String get homeRowKindCollections => 'Kokoelmien rivi';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Kokoelmien rivi palvelimelta $server';
  }

  @override
  String get homeRowKindGenres => 'Genret rivi';

  @override
  String get homeRowKindPlaylists => 'Soittolistojen rivi';

  @override
  String get homeRowKindAudio => 'Äänirivi';

  @override
  String get stillWatchingPromptDescription =>
      'Kehote jatkaa katsomista, kun X peräkkäistä jaksoa on katsottu.';

  @override
  String get audioRedetectTitle =>
      'Tunnista uudelleen ja ota suositellut käyttöön';

  @override
  String get audioRedetectSubtitle =>
      'Suorita äänentunnistus uudelleen ja palauta suositellut asetukset.';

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
