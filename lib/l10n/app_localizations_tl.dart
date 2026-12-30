// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tagalog (`tl`).
class AppLocalizationsTl extends AppLocalizations {
  AppLocalizationsTl([String locale = 'tl']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Halo';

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
  String get animeMarkerPending => 'Nakabinbin';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Wika ng Interface';

  @override
  String get systemLanguageDefault => 'Default ng System';

  @override
  String get signIn => 'Mag-sign In';

  @override
  String get signingIn => 'Nagsa-sign in...';

  @override
  String get empty => 'Walang laman';

  @override
  String connectingToServer(String serverName) {
    return 'Kumokonekta sa $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Password';

  @override
  String get username => 'Username';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Ilagay ang code na ito sa web dashboard ng iyong server:';

  @override
  String get quickConnectScanHint =>
      'O i-scan ito gamit ang phone na naka-sign in sa iyong server';

  @override
  String get quickConnectTapOrScanHint =>
      'I-tap para aprubahan sa iyong browser, o i-scan ito gamit ang ibang device';

  @override
  String get timesUpTitle => 'Tapos na ang oras';

  @override
  String get timesUpMessage => 'Hindi available ang account na ito ngayon.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Hindi available ang account ni $name sa ngayon.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Babalik sa loob ng $minutes minuto',
      one: 'Babalik sa loob ng $minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Puwede mo na ulit itong gamitin ngayong araw nang $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Puwede mo na ulit itong gamitin bukas nang $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Puwede mo na ulit itong gamitin sa $day nang $time.';
  }

  @override
  String get waitingForAuthorization => 'Naghihintay ng awtorisasyon...';

  @override
  String get back => 'Bumalik';

  @override
  String get serverUnavailable => 'Hindi available ang server';

  @override
  String get loginFailed => 'Nabigo ang pag-login';

  @override
  String get loginForbidden =>
      'Hindi maka-sign in ang account na ito ngayon. Maaaring wala ito sa pinapayagang oras, naka-lock o naka-disable. Subukan muli mamaya o magtanong sa administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Hindi available ang QuickConnect: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Hindi available ang QuickConnect ($status): $detail';
  }

  @override
  String get whosWatching => 'Sino nanonood?';

  @override
  String get signedInOnThisDevice => 'Naka-sign in sa device na ito';

  @override
  String get pinRequired => 'Kailangan ng PIN';

  @override
  String get passwordRequired => 'Kailangan ng password';

  @override
  String continueAsUser(String name) {
    return 'Magpatuloy bilang $name';
  }

  @override
  String switchToUser(String name) {
    return 'Lumipat kay $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Naka-sign in bilang $user sa $server';
  }

  @override
  String get accountActive => 'Aktibo';

  @override
  String get profilePictureChange => 'Palitan ang larawan';

  @override
  String get profilePictureRemove => 'Tanggalin ang larawan';

  @override
  String get profilePictureEditHint => 'Palitan ang larawan ng profile';

  @override
  String profilePictureUnsupported(String server) {
    return 'Hindi magagamit ang larawang ito bilang larawan ng profile sa $server';
  }

  @override
  String get profilePictureFailed => 'Hindi ma-update ang larawan ng profile';

  @override
  String get avatarPickerTitle => 'Pumili ng avatar';

  @override
  String get avatarPickerSubtitle =>
      'Ito ang magiging larawan ng profile mo sa server na ito.';

  @override
  String get avatarPickerPeople => 'Mga tao';

  @override
  String get avatarPickerAnimals => 'Mga Hayop';

  @override
  String get avatarPickerUse => 'Gamitin ang avatar na ito';

  @override
  String get avatarPickerUpdated => 'Na-update na ang larawan ng profile';

  @override
  String get avatarPickerUploadPhoto => 'Mag-upload ng litrato';

  @override
  String get avatarPickerNow => 'Ngayon';

  @override
  String get avatarPickerNew => 'Bago';

  @override
  String get avatarPickerYourPicture => 'Kasalukuyan mong larawan';

  @override
  String get avatarPickerKeepCurrent => 'Panatilihin ang kasalukuyang larawan';

  @override
  String get addUser => 'Magdagdag ng User';

  @override
  String get selectServer => 'Piliin ang Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin bersyon $version';
  }

  @override
  String get savedServers => 'Mga Naka-save na Server';

  @override
  String get discoveredServers => 'Mga Natuklasan na Server';

  @override
  String get noneFound => 'Walang nahanap';

  @override
  String get unableToConnectToServer => 'Hindi makakonekta sa server';

  @override
  String get addServer => 'Magdagdag ng Server';

  @override
  String get embyConnect => 'Emby Kumonekta';

  @override
  String get removeServer => 'Alisin ang Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Alisin ang \"$serverName\" sa iyong mga server?';
  }

  @override
  String get cancel => 'Kanselahin';

  @override
  String get remove => 'Alisin';

  @override
  String get connectToServer => 'Kumonekta sa Server';

  @override
  String get serverAddress => 'Address ng Server';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Kumonekta';

  @override
  String get secureStorageUnavailable =>
      'Hindi Available ang Ligtas na Imbakan';

  @override
  String get secureStorageUnavailableMessage =>
      'Hindi ma-access ng Moonfin ang keyring ng iyong system. Maaaring magpatuloy ang pag-log in, ngunit maaaring hindi available ang secure na imbakan ng token hanggang sa ma-unlock ang keyring.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema ng App';

  @override
  String get detailScreenStyle => 'Istilo ng detail screen';

  @override
  String get detailScreenStyleSubtitle =>
      'Ang Classic ay ang orihinal na nakasentrong layout ng Moonfin. Ang Modern ay isang responsive na cinematic na layout.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Ginagamit para sa musika, mga libro, at mga playlist habang naka-on ang layout ng $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Classic';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Higit pang Aksyon';

  @override
  String get spotlightCastCrewStudios => 'Cast, Crew, at Mga Studio';

  @override
  String get spotlightChaptersExtras => 'Mga Chapter at Extra';

  @override
  String get spotlightFileDetails => 'Mga Detalye ng File';

  @override
  String get spotlightSimilarRecommendations => 'Mga Katulad at Rekomendasyon';

  @override
  String get spotlightSeasonsEpisodes => 'Mga Season at Episode';

  @override
  String get spotlightMoreEpisodes => 'Higit pang mga Episode';

  @override
  String get spotlightFilmography => 'Filmography';

  @override
  String get spotlightCollectionsCard => 'Mga koleksyon';

  @override
  String get spotlightPlaylistOrder => 'Pagkakasunod-sunod ng Playlist';

  @override
  String get spotlightMoviesAndShows => 'Mga Pelikula at Serye';

  @override
  String get spotlightSimilarSeerr => 'Mga Katulad (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Mga Rekomendasyon (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tao',
      one: '$count tao',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count detalye',
      one: '$count detalye',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag',
      one: '$count tag',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studio',
      one: '$count studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapter',
      one: '$count chapter',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extra',
      one: '$count extra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count season',
      one: '$count season',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '$count episode',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelikula',
      one: '$count pelikula',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serye',
      one: '$count serye',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count track',
      one: '$count track',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count album',
      one: '$count album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koleksyon',
      one: '$count koleksyon',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pamagat',
      one: '$count pamagat',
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
  String get detailScreenStylePremiere => 'Premiere';

  @override
  String get detailScreenStyleQuickLook => 'Mabilis na Tingin';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Buksan ang buong pahina';

  @override
  String get quickLookBackToClose => 'Back para isara';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played sa $total';
  }

  @override
  String get expandedTabs => 'Mga Naka-expand na Tab';

  @override
  String get expandedTabsSubtitle =>
      'Awtomatikong ipakita ang nilalaman ng tab habang nagba-browse ng mga tab. I-off para manu-manong buksan at isara ang bawat tab.';

  @override
  String get showTechnicalDetails => 'Ipakita ang Mga Teknikal na Detalye?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Ipakita ang impormasyon ng codec, resolution, at stream sa buod ng banner';

  @override
  String get detailShowFullDate => 'Ipakita ang Buong Petsa';

  @override
  String get detailShowFullDateSubtitle =>
      'Ipakita ang buong petsa ng paglabas o pag-ere sa halip na ang taon lang sa mga pahina ng detalye';

  @override
  String get recommendationSystem => 'Sistema ng Rekomendasyon';

  @override
  String get recommendationSystemSubtitle =>
      'Gamitin ang local-library na algorithm ng Moonfin Recommends o ang online na Similarity Metrics ng TMDb. Tandaan: Kailangan ng Seerr integration para sa mga online na rekomendasyon.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Rekomendasyon ng Server';

  @override
  String get recommendationSystemTmdb => 'TMDb Similarity';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ilapat ang Limitasyon sa Parental Rating?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limitahan ang mga suhestiyon ng Moonfin Recommends ayon sa parental rating ng target na media';

  @override
  String get interfaceStyle => 'Istilo ng Interface';

  @override
  String get interfaceStyleSubtitle =>
      'Tumutugma ang Automatic sa iyong device. Pumili ng Apple o Material para piliting gamitin ang isang hitsura.';

  @override
  String get appIcon => 'Icon ng App';

  @override
  String get appIconClassic => 'Classic';

  @override
  String get appIconDeepSea => 'Malalim na Dagat';

  @override
  String get appIconPearl => 'Perlas';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Takipsilim';

  @override
  String get appIconEmber => 'Baga';

  @override
  String get appIconLagoon => 'Lagoon';

  @override
  String get appIconGilded => 'Ginintuan';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Graphite';

  @override
  String get appIconBlossom => 'Bulaklak';

  @override
  String get appIconStarlight => 'Liwanag ng Bituin';

  @override
  String get appIconAndroidCloses =>
      'Magsasara ang Moonfin para palitan ang icon nito. Buksan ito ulit mula sa bagong icon.';

  @override
  String get interfaceStyleAutomatic => 'Automatic';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Layout ng Interface';

  @override
  String get interfaceLayoutSubtitle =>
      'I-override ang natukoy na layout kapag mali ang pagkakatukoy sa device na ito. I-restart ang Moonfin para magkabisa ang mga pagbabago.';

  @override
  String get interfaceLayoutAutomatic => 'Automatic';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Kalidad ng Glass';

  @override
  String get oledMode => 'OLED Mode';

  @override
  String get oledModeSubtitle =>
      'Palalimin ang itim at patingkarin ang artwork. Pinakamaganda sa mga display na OLED.';

  @override
  String get oledModeSubtle => 'Banayad';

  @override
  String get oledModeVivid => 'Matingkad';

  @override
  String get glassQualitySubtitle =>
      'Pinipili ng Auto ang pinakamahusay na glass effect para sa device na ito. Pinipilit ng Full ang tunay na blur; gumagamit ang Reduced ng magaan na glass na nakakatipid ng GPU power.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Full';

  @override
  String get glassQualityReduced => 'Reduced';

  @override
  String get performanceMode => 'Performance';

  @override
  String get performanceModeSubtitle =>
      'Sinusuri ng Auto ang device na ito at nagtitipid sa mga kulang sa memory, kaya mas kaunting larawan ang itinatabi sa memory at ginagawang nakapirming larawan ang mga trailer. Magkakabisa nang buo sa susunod na pagbukas.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Karaniwan';

  @override
  String get performanceModeReduced => 'Reduced';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Ginagamit ng Auto ang Impeller sa mga device na maayos itong napapatakbo at Skia sa lahat ng iba pa. Piliin ang Skia kung kakaiba ang hitsura ng mga animation o video. Magkakabisa sa susunod na pagbukas.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Naka-off dahil nakatakda sa Reduced ang Performance para sa device na ito';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Lumipat sa pagitan ng Moonfin at Neon Pulse nang hindi nire-restart ang app';

  @override
  String get customThemeTitle => 'Custom na Theme';

  @override
  String get customThemeSubtitle =>
      'Binabago ng mga custom na theme ang mga visual na elemento sa buong Moonfin. Pumili ng isa sa mga opsyong ito para tumugma sa iyong istilo.';

  @override
  String get keyboardStyle => 'Istilo ng Keyboard';

  @override
  String get keyboardStyleDescription =>
      'Gumagamit ang Native ng sariling keyboard ng iyong TV. Ang Classic ang orihinal na keyboard ng Moonfin. Ang Glass ay isang frosted na panel na may mas malalaking key. Pinupuno ng Docked ang ibaba ng screen at ipinapakita ang tina-type mo sa itaas ng mga key.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Classic';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Naka-dock';

  @override
  String get keyboardSpace => 'space';

  @override
  String get keyboardHoldForAccents => 'i-hold para sa mga tuldik';

  @override
  String get keyboardClose => 'isara';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Nabigasyon ng Gamepad';

  @override
  String get gamepadNavigationDescription =>
      'Payagan ang nakakonektang game controller na maglipat ng focus at pumili ng mga item';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Kasalukuyang hitsura ng Moonfin na nagustuhan mo';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave styling na may magenta glow, cyan text, at mas malakas na chrome contrast';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass na istilo na may gumagalaw na gradient na backdrop, mga frosted na surface, at Apple-blue na accent';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro na pixel-art na istilo na may makapal na palette, blocky na mga border, matitinding drop-shadow, at pixel font';

  @override
  String get embyConnectSignInSubtitle =>
      'Mag-sign in gamit ang iyong Emby Connect account';

  @override
  String get emailOrUsername => 'Email o Username';

  @override
  String get selectAServer => 'Pumili ng Server';

  @override
  String get tryAgain => 'Subukan Muli';

  @override
  String get noLinkedServers =>
      'Walang naka-link na server sa Emby Connect account na ito';

  @override
  String get invalidEmbyConnectCredentials =>
      'Di-wastong mga kredensyal ng Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Di-wastong username o password ng Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Hindi sinusuportahan ng server ang palitan ng Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Error sa network habang nakikipag-ugnayan sa Emby Connect o sa napiling server';

  @override
  String get signInWithPlex => 'Mag-sign In gamit ang Plex';

  @override
  String get plexLinkInstructions =>
      'Pumunta sa plex.tv/link sa anumang device at ilagay ang code na ito';

  @override
  String get plexOpenLink => 'Buksan ang plex.tv/link';

  @override
  String get plexWaitingForApproval =>
      'Naghihintay na aprubahan mo ang code...';

  @override
  String get plexSignInWithPassword => 'Mag-sign In gamit ang password';

  @override
  String get plexVerificationCode => 'Code sa pag-verify';

  @override
  String get plexNoServers => 'Walang nahanap na Plex server sa account na ito';

  @override
  String get loadingLinkedServers => 'Nilo-load ang mga naka-link na server...';

  @override
  String get connectingToServerEllipsis => 'Kumokonekta sa server...';

  @override
  String get noReachableAddress => 'Walang ibinigay na maabot na address';

  @override
  String get invalidServerExchangeResponse =>
      'Di-wastong tugon mula sa server exchange endpoint';

  @override
  String unableToConnectTo(String target) {
    return 'Hindi makakonekta sa $target';
  }

  @override
  String get exitApp => 'Lumabas sa Moonfin?';

  @override
  String get exitAppConfirmation => 'Sigurado ka bang gusto mong lumabas?';

  @override
  String get exit => 'Lumabas';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Naka-pause';

  @override
  String get gameSaveState => 'I-save ang state';

  @override
  String get games => 'Mga Laro';

  @override
  String get gameLoadState => 'I-load ang state';

  @override
  String get gameFastForward => 'Fast-forward';

  @override
  String get gameOrientation => 'Oryentasyon ng laro';

  @override
  String get gameOrientationSubtitle =>
      'Oryentasyon ng screen habang naglalaro';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'Mga setting ng emulator';

  @override
  String get gameNoCoreOptions => 'Walang naaayos na opsyon ang core na ito.';

  @override
  String get gameHoldToOpenMenu => 'Pindutin nang matagal para buksan ang menu';

  @override
  String get gameKeepPlaying => 'Ituloy ang paglalaro';

  @override
  String get gameSaveAndExit => 'I-save at lumabas';

  @override
  String get gameExitGame => 'Lumabas sa laro';

  @override
  String get gameSavingBeforeExit => 'Nagse-save…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Hindi na-save ang estado. Naglalaro pa rin.';

  @override
  String get gamePlaybackUnsupported =>
      'Hindi pa suportado ang paglalaro sa device na ito.';

  @override
  String get noHomeRowsLoaded => 'Walang mga home row ang ma-load';

  @override
  String get noHomeRowsHint =>
      'Subukang i-refresh o bawasan ang mga aktibong seksyon ng tahanan.';

  @override
  String get retryHomeRows => 'Subukan muli ang Home Rows';

  @override
  String get guide => 'Patnubay';

  @override
  String get recordings => 'Mga recording';

  @override
  String get schedule => 'Iskedyul';

  @override
  String get series => 'Serye';

  @override
  String get noItemsFound => 'Walang nakitang mga item';

  @override
  String get home => 'Home';

  @override
  String get browseAll => 'I-browse Lahat';

  @override
  String get genres => 'Mga genre';

  @override
  String get collectionPlaceholder => 'Lalabas dito ang mga item sa koleksyon';

  @override
  String get browseByLetter => 'Mag-browse sa pamamagitan ng Liham';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Ang alphabetical browse ay lalabas dito';

  @override
  String get suggestions => 'Mga mungkahi';

  @override
  String get suggestionsPlaceholder =>
      'Lalabas dito ang mga iminungkahing item';

  @override
  String get failedToLoadLibraries => 'Nabigong i-load ang mga library';

  @override
  String get noLibrariesFound => 'Walang nakitang mga aklatan';

  @override
  String get library => 'Library';

  @override
  String get displaySettings => 'Mga Setting ng Display';

  @override
  String get allGenres => 'Lahat ng Genre';

  @override
  String get noGenresFound => 'Walang nakitang genre';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nabigong i-load ang folder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Walang laman ang folder na ito';

  @override
  String itemCountLabel(int count) {
    return '$count aytem';
  }

  @override
  String get failedToLoadFavorites => 'Nabigong i-load ang mga paborito';

  @override
  String get retry => 'Subukan muli';

  @override
  String get noFavoritesYet => 'Wala pang paborito';

  @override
  String get favorites => 'Mga paborito';

  @override
  String totalCountItems(int count) {
    return '$count Mga Item';
  }

  @override
  String get continuing => 'nagpapatuloy';

  @override
  String get ended => 'Natapos na';

  @override
  String get seriesStatusUnreleased => 'Hindi pa naipapalabas';

  @override
  String get sortAndFilter => 'Pagbukud-bukurin at Salain';

  @override
  String get type => 'Uri';

  @override
  String get sortBy => 'Pagbukud-bukurin Ayon';

  @override
  String get display => 'Pagpapakita';

  @override
  String get imageType => 'Uri ng Larawan';

  @override
  String get posterSize => 'Laki ng Poster';

  @override
  String get small => 'Maliit';

  @override
  String get medium => 'Katamtaman';

  @override
  String get large => 'Malaki';

  @override
  String get extraLarge => 'Napakalaki';

  @override
  String get uiScaleGrandparents => 'Lolo at Lola';

  @override
  String get uiScaleGreatGrandparents => 'Lolo\'t Lola sa Tuhod';

  @override
  String get scrollDirection => 'Direksyon ng Pag-scroll';

  @override
  String get scrollDirectionVertical => 'Patayo';

  @override
  String get scrollDirectionHorizontal => 'Pahalang';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Mga Genre';
  }

  @override
  String get views => 'Mga view';

  @override
  String get albums => 'Mga album';

  @override
  String get albumArtists => 'Mga Artist ng Album';

  @override
  String get artists => 'Mga artist';

  @override
  String get bookmarks => 'Mga bookmark';

  @override
  String get noSavedBookmarks =>
      'Wala pang naka-save na bookmark para sa pamagat na ito.';

  @override
  String get openBook => 'Buksan ang Aklat';

  @override
  String get chapter => 'Kabanata';

  @override
  String get page => 'Pahina';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get justNow => 'Ngayon lang';

  @override
  String minutesAgo(int count) {
    return '${count}m ang nakalipas';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ang nakalipas';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ang nakalipas';
  }

  @override
  String get discoverySubjects => 'Mga Paksa ng Pagtuklas';

  @override
  String get apply => 'Ilapat';

  @override
  String get openLink => 'Buksan ang Link';

  @override
  String get scanWithYourPhone => 'I-scan gamit ang iyong telepono';

  @override
  String get audiobookGenres => 'Mga Genre ng Audiobook';

  @override
  String get scrollLeft => 'Mag-scroll pakaliwa';

  @override
  String get scrollRight => 'Mag-scroll pakanan';

  @override
  String get scrollToTop => 'Mag-scroll sa itaas';

  @override
  String get couldNotLoadGenre => 'Hindi ma-load ang genre na ito sa ngayon.';

  @override
  String get continueReading => 'Magpatuloy sa Pagbabasa';

  @override
  String get savedHighlights => 'Naka-save na Highlight';

  @override
  String get continueListening => 'Ipagpatuloy ang Pakikinig';

  @override
  String get listen => 'Makinig ka';

  @override
  String get resume => 'Ituloy';

  @override
  String get failedToLoadLibrary => 'Nabigong i-load ang library';

  @override
  String get popularNow => 'Sikat Ngayon';

  @override
  String get savedForLater => 'Nai-save Para Sa Ibang Pagkakataon';

  @override
  String get topListens => 'Mga Nangungunang Pakikinig';

  @override
  String get unreadDiscoveries => 'Mga Hindi pa nababasang Discoveries';

  @override
  String get pickUpAgain => 'Pick Up Muli';

  @override
  String get bookHighlightsDescription =>
      'Ang iyong mga aklat na may mga highlight, paborito, o progreso sa pagbabasa.';

  @override
  String get handPickedFromLibrary => 'Pinili mula sa iyong library.';

  @override
  String get handPickedFromListeningQueue =>
      'Pinili mula sa iyong queue sa pakikinig.';

  @override
  String get booksWithHighlights =>
      'Mga aklat na may mga highlight, paborito, o progreso sa pagbabasa.';

  @override
  String get jumpBackNarration =>
      'Bumalik sa pagsasalaysay nang hindi hinahanap ang iyong lugar.';

  @override
  String get unreadBooksReady =>
      'Ang mga hindi pa nababasang libro ay handa na para sa susunod na tahimik na oras.';

  @override
  String get quickAccessFavorites =>
      'Mabilis na pag-access sa mga aklat na patuloy mong binabalikan.';

  @override
  String get searchAudiobooks => 'Maghanap ng mga audiobook';

  @override
  String get searchYourLibrary => 'Hanapin ang iyong library';

  @override
  String get pickUpStory => 'Kunin ang kuwento kung saan ka tumigil';

  @override
  String get savedPlacesChapters =>
      'Ang iyong mga na-save na lugar at hindi natapos na mga kabanata';

  @override
  String authorsCount(int count) {
    return '$count mga may-akda';
  }

  @override
  String genresCount(int count) {
    return '$count mga genre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% nakumpleto';
  }

  @override
  String get readyWhenYouAre => 'Handa kung kailan ka na';

  @override
  String get details => 'Mga Detalye';

  @override
  String get listeningRoom => 'Listening Room';

  @override
  String get bookmarksAndProgress => 'Mga Bookmark at Pag-unlad';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count mga pamagat na inayos para sa pagbabasa-unang pagba-browse.';
  }

  @override
  String get titles => 'Mga title';

  @override
  String get allTitles => 'Lahat ng Pamagat';

  @override
  String get authors => 'Mga may-akda';

  @override
  String get browseByAuthor => 'Mag-browse Ayon sa May-akda';

  @override
  String get browseByGenre => 'Mag-browse Ayon sa Genre';

  @override
  String get discover => 'Tuklasin';

  @override
  String get noBookmarkedItems => 'Wala pang naka-bookmark na item';

  @override
  String get nothingMatchesSection =>
      'Wala pang tumutugma sa seksyong ito. Subukan ang isa pang tab o bumalik pagkatapos ng pag-sync ng library.';

  @override
  String get audiobooks => 'Mga Audiobook';

  @override
  String noLabelFound(String label) {
    return 'Walang nakitang $label';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Mga filter';

  @override
  String get readingStatus => 'Katayuan sa Pagbabasa';

  @override
  String get playedStatus => 'Naglaro na Katayuan';

  @override
  String get readStatus => 'Basahin';

  @override
  String get watched => 'Napanood na';

  @override
  String get unread => 'Hindi pa nababasa';

  @override
  String get unwatched => 'Hindi pa napanood';

  @override
  String get seriesStatus => 'Katayuan ng Serye';

  @override
  String get allLibraries => 'Lahat ng Aklatan';

  @override
  String get books => 'Mga libro';

  @override
  String get latestBooks => 'Mga Pinakabagong Aklat';

  @override
  String get latestAudiobooks => 'Mga Pinakabagong Audiobook';

  @override
  String get latestComics => 'Mga Pinakabagong Komiks';

  @override
  String get comics => 'Komiks';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na aklat',
      one: '1 aklat',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Aklat';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String get bookFormatComic => 'Komiks';

  @override
  String get noBooksFound =>
      'Walang nakitang mga aklat para sa may-akda na ito.';

  @override
  String get noBooksFoundDescription =>
      'Wala pang libro, audiobook, o komiks sa library na ito.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% nabasa';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time na natitira';
  }

  @override
  String get bookHeroRead => 'Basahin';

  @override
  String get bookHeroListen => 'Pakinggan';

  @override
  String get author => 'May-akda';

  @override
  String get unknownAuthor => 'Hindi Kilalang May-akda';

  @override
  String get uncategorized => 'Hindi nakategorya';

  @override
  String get overview => 'Pangkalahatang-ideya';

  @override
  String get noLibrivoxDescription =>
      'Wala pang paglalarawan na ibinigay ng LibriVox para sa pamagat na ito.';

  @override
  String get readers => 'Mga mambabasa';

  @override
  String get openLinks => 'Buksan ang Mga Link';

  @override
  String get librivoxPage => 'Pahina ng LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS Feed';

  @override
  String get downloadZip => 'I-download ang Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count mga seksyon';
  }

  @override
  String firstPublished(int year) {
    return 'Unang na-publish $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Wala pang available na pangkalahatang-ideya mula sa Open Library para sa pamagat na ito.';

  @override
  String get subjects => 'Mga paksa';

  @override
  String get all => 'Lahat';

  @override
  String booksCount(int count) {
    return '$count mga aklat';
  }

  @override
  String get couldNotLoadSubject => 'Hindi ma-load ang paksang ito sa ngayon.';

  @override
  String get audiobookDetails => 'Mga Detalye ng Audiobook';

  @override
  String authorsCountTitle(int count) {
    return '$count Mga May-akda';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na audiobook',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Listahan ng Track';

  @override
  String get itemListPlaceholder => 'Lalabas dito ang listahan ng item';

  @override
  String get failedToLoad => 'Nabigong mag-load';

  @override
  String get delete => 'I-delete';

  @override
  String get save => 'I-save';

  @override
  String get moreLikeThis => 'Higit pang Tulad nito';

  @override
  String get castAndCrew => 'Cast at Crew';

  @override
  String get collection => 'Koleksyon';

  @override
  String get episodes => 'Mga episode';

  @override
  String get nextUp => 'Next Up';

  @override
  String get seasons => 'Mga season';

  @override
  String get chapters => 'Mga kabanata';

  @override
  String get features => 'Mga tampok';

  @override
  String get movies => 'Mga pelikula';

  @override
  String get musicVideos => 'Mga Music Video';

  @override
  String get other => 'Iba pa';

  @override
  String get discography => 'Discography';

  @override
  String get similarArtists => 'Mga Katulad na Artista';

  @override
  String get tableOfContents => 'Talaan ng mga Nilalaman';

  @override
  String get tracklist => 'Tracklist';

  @override
  String discNumber(int number) {
    return 'Disc $number';
  }

  @override
  String get biography => 'Talambuhay';

  @override
  String get authorDetails => 'Mga Detalye ng May-akda';

  @override
  String get noOverviewAvailable =>
      'Wala pang available na pangkalahatang-ideya para sa pamagat na ito.';

  @override
  String get noBiographyAvailable =>
      'Walang available na talambuhay para sa may-akda na ito.';

  @override
  String get unableToLoadAuthorDetails =>
      'Hindi ma-load ang mga detalye ng may-akda sa ngayon.';

  @override
  String published(int year) {
    return 'Nai-publish $year';
  }

  @override
  String get publicationDateUnknown => 'Hindi alam ang petsa ng publikasyon';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na Season',
      one: '1 Season',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Matatapos sa $time';
  }

  @override
  String get items => 'Mga Item';

  @override
  String get extras => 'Mga Extra';

  @override
  String get additionalParts => 'Mga Karagdagang Bahagi';

  @override
  String get behindTheScenes => 'Behind the Scenes';

  @override
  String get deletedScenes => 'Mga Deleted Scene';

  @override
  String get featurettes => 'Mga Featurette';

  @override
  String get interviews => 'Mga Panayam';

  @override
  String get scenes => 'Mga Eksena';

  @override
  String get shorts => 'Mga Short';

  @override
  String get trailers => 'Mga trailer';

  @override
  String timeRemaining(String time) {
    return '$time na natitira';
  }

  @override
  String endsIn(String time) {
    return 'Matatapos sa $time';
  }

  @override
  String get view => 'Tingnan';

  @override
  String get resumeReading => 'Ipagpatuloy ang Pagbabasa';

  @override
  String get read => 'Basahin';

  @override
  String resumeFrom(String position) {
    return 'Ipagpatuloy mula sa $position';
  }

  @override
  String get play => 'I-play';

  @override
  String get startOver => 'Magsimulang Muli';

  @override
  String get restart => 'I-restart';

  @override
  String get readOffline => 'Magbasa Offline';

  @override
  String get playOffline => 'Maglaro ng Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Mga subtitle';

  @override
  String get version => 'Bersyon';

  @override
  String get cast => 'I-cast';

  @override
  String get castMembers => 'I-cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Tapos na';

  @override
  String get favorited => 'Paborito';

  @override
  String get favorite => 'Paborito';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Na-download';

  @override
  String get finalizingDownload => 'Tinatapos…';

  @override
  String get queuedDownload => 'Nakapila';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pa sa pila',
      one: '$count pa sa pila',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'I-download Lahat';

  @override
  String get download => 'I-download';

  @override
  String get deleteDownloaded => 'Tanggalin ang Na-download';

  @override
  String get goToSeries => 'Pumunta sa Serye';

  @override
  String get goToAlbum => 'Pumunta sa Album';

  @override
  String get goToArtist => 'Pumunta sa Artist';

  @override
  String get goToAlbumOrArtist => 'Pumunta sa Album o Artist';

  @override
  String get editMetadata => 'I-edit ang Metadata';

  @override
  String get less => 'Mas kaunti';

  @override
  String get more => 'Higit pa';

  @override
  String get deleteItem => 'Tanggalin ang Item';

  @override
  String get deletePlaylist => 'Tanggalin ang Playlist';

  @override
  String get deletePlaylistMessage =>
      'Tanggalin ang playlist na ito mula sa server?';

  @override
  String get deleteItemMessage => 'Tanggalin ang item na ito mula sa server?';

  @override
  String get failedToDeletePlaylist => 'Nabigong tanggalin ang playlist';

  @override
  String get failedToDeleteItem => 'Nabigong tanggalin ang item';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Nabigo ang pagbura dahil sa sumusunod na error: $error';
  }

  @override
  String get renamePlaylist => 'Palitan ang pangalan ng Playlist';

  @override
  String get playlistName => 'Pangalan ng playlist';

  @override
  String get deleteDownloadedAlbum => 'Tanggalin ang Na-download na Album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Tanggalin ang mga na-download na track para sa \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted =>
      'Ang mga na-download na track ay tinanggal';

  @override
  String get downloadedTracksDeleteFailed =>
      'Hindi matanggal ang ilang na-download na track';

  @override
  String get noTracksLoaded => 'Walang na-load na mga track';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Walang na-load na $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Dina-download ang $title ($count aytem)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Sigurado ka bang gusto mong tanggalin ang \"$name\" mula sa server? Ang pagkilos na ito ay hindi maaaring i-undo.';
  }

  @override
  String get itemDeleted => 'Tinanggal ang item';

  @override
  String get noPlayableTrailerFound =>
      'Walang nahanap na puwedeng laruin na trailer.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Hindi sinusuportahang format ng aklat: .$extension';
  }

  @override
  String get audioTrack => 'Audio Track';

  @override
  String get noOtherAudioTracks => 'Walang ibang track ng audio';

  @override
  String get subtitleTrack => 'Subtitle na Track';

  @override
  String get none => 'Wala';

  @override
  String get downloadSubtitlesLabel => 'Mag-download ng mga subtitle...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Maghanap gamit ang OpenSubtitles plugin';

  @override
  String get downloadSubtitles => 'Mag-download ng Mga Subtitle';

  @override
  String get searchingSubtitles => 'Naghahanap ng mga subtitle…';

  @override
  String get fetchingSubtitles => 'Kinukuha ang mga subtitle';

  @override
  String get downloadingSubtitle => 'Dina-download ang subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Ang napiling subtitle ay hindi wasto.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Na-download at napili ang subtitle: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Na-download ang subtitle. Maaaring tumagal ng ilang sandali upang lumitaw habang nire-refresh ng Jellyfin ang item.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Walang nakitang malayuang subtitle para sa $language.';
  }

  @override
  String get selectVersion => 'Piliin ang Bersyon';

  @override
  String versionNumber(int number) {
    return 'Bersyon $number';
  }

  @override
  String get downloadAllQuality => 'I-download Lahat — Kalidad';

  @override
  String get downloadQuality => 'Kalidad ng Pag-download';

  @override
  String get downloadQualityHigh => 'Mataas';

  @override
  String get downloadQualityMedium => 'Katamtaman';

  @override
  String get downloadQualityLow => 'Mababa';

  @override
  String get downloadQualityMobile => 'Mobile';

  @override
  String get originalFileNoReencoding =>
      'Orihinal na file, walang muling pag-encode';

  @override
  String get originalFilesNoReencoding =>
      'Mga orihinal na file, walang muling pag-encode';

  @override
  String get noEpisodesLoaded => 'Walang na-load na mga episode';

  @override
  String get downloadScopeTitle => 'Ano ang ida-download';

  @override
  String get downloadAllEpisodes => 'Lahat ng episode';

  @override
  String get downloadUnwatchedEpisodes =>
      'Lahat ng episode na hindi pa napanood';

  @override
  String get downloadAllMovies => 'Lahat ng pelikula';

  @override
  String get downloadUnwatchedMovies => 'Lahat ng pelikulang hindi pa napanood';

  @override
  String get downloadAllItems => 'Lahat ng item';

  @override
  String get downloadUnwatchedItems => 'Lahat ng item na hindi pa napanood';

  @override
  String get downloadScopeLoading => 'Naglo-load ng mga item...';

  @override
  String get downloadScopeLoadFailed =>
      'Hindi ma-load ang mga item na ida-download';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size sa kabuuan';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received sa $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size sa kabuuan';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count hindi alam';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Dina-download ang $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Tanggalin ang mga Na-download na File';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Tanggalin ang mga lokal na file para sa $typeLabel?\n\nIto ay magpapalaya ng espasyo sa imbakan. Maaari mong muling i-download sa ibang pagkakataon.';
  }

  @override
  String get downloadedFilesDeleted =>
      'Ang mga na-download na file ay tinanggal';

  @override
  String get failedToDeleteFiles => 'Nabigong tanggalin ang mga file';

  @override
  String get deleteFiles => 'Tanggalin ang mga File';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'MGA BIDA';

  @override
  String get directors => 'MGA DIREKTOR';

  @override
  String get writer => 'MANUNULAT';

  @override
  String get writers => 'MGA MANUNULAT';

  @override
  String get episodeDirector => 'Direktor ng Episode';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Direktor ng Episode)';
  }

  @override
  String get episodeWriter => 'Manunulat ng Episode';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Manunulat ng Episode)';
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
    return '+$count higit pa';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Mga Episode';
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
    return 'Kabanata $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na track',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na kabanata',
      one: '1 kabanata',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Ipinanganak $date';
  }

  @override
  String died(String date) {
    return 'Namatay $date';
  }

  @override
  String age(int age) {
    return 'Edad $age';
  }

  @override
  String get showLess => 'Magpakita ng Mas Kaunti';

  @override
  String get readMore => 'Magbasa pa';

  @override
  String get shuffle => 'I-shuffle';

  @override
  String get shuffleAll => 'I-shuffle Lahat';

  @override
  String get shuffleAllMusic => 'I-shuffle ang lahat ng musika';

  @override
  String get carSignInPrompt => 'Mag-sign in sa Moonfin sa iyong telepono';

  @override
  String get carServerUnreachable => 'Hindi maabot ang iyong server';

  @override
  String get carListenNow => 'Makinig Ngayon';

  @override
  String get carRecentlyPlayed => 'Kamakailang Pinatugtog';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count mga pag-download';
  }

  @override
  String get perfectMatch => 'Perpektong tugma';

  @override
  String get aiTranslated => 'Isinalin ng AI';

  @override
  String get machineTranslated => 'Isinalin ng Makina';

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
    return 'Ang malayuang subtitle na $action ay nangangailangan ng Jellyfin pahintulot sa pamamahala ng subtitle para sa user na ito.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ang item na ito ay hindi mahanap sa server para sa malayuang subtitle $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Nabigo ang malayuang subtitle $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Nabigo ang remote subtitle $action (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nabigo sa $action mga malayuang subtitle.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'lahat ng na-download na episode para sa \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'lahat ng na-download na episode sa season na ito';

  @override
  String get stillWatching => 'Nanonood pa rin?';

  @override
  String get unableToLoadTrailerStream =>
      'Hindi ma-load ang stream ng trailer.';

  @override
  String get trailerTimedOut => 'Nag-time out ang trailer habang naglo-load.';

  @override
  String get playbackFailedForTrailer =>
      'Nabigo ang pag-playback para sa trailer na ito.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Hindi available ang pag-cast sa panahon ng offline na pag-playback.';

  @override
  String castActionFailed(String label, String error) {
    return '$label nabigo ang pagkilos: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nabigong itakda ang dami ng cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Mga kontrol';
  }

  @override
  String get deviceVolume => 'Dami ng Device';

  @override
  String get unavailable => 'Hindi magagamit';

  @override
  String get pause => 'I-pause';

  @override
  String get syncPosition => 'Posisyon ng Pag-sync';

  @override
  String stopCast(String label) {
    return 'Huminto $label';
  }

  @override
  String get playerQueue => 'Pila ng pag-play';

  @override
  String get playerPreviousQueueItem => 'Nakaraang item sa pila';

  @override
  String get playerNextQueueItem => 'Susunod na item sa pila';

  @override
  String get queueIsEmpty => 'Walang laman ang pila';

  @override
  String trackNumber(int number) {
    return 'Subaybayan ang $number';
  }

  @override
  String get remotePlayback => 'Remote Playback';

  @override
  String get castingToGoogleCast => 'Nag-cast sa Google Cast';

  @override
  String get castingViaAirPlay => 'Pag-cast sa pamamagitan ng AirPlay';

  @override
  String get castingViaDlna => 'Pag-cast sa pamamagitan ng DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundo';
  }

  @override
  String get longPressToUnlock => 'Pindutin nang matagal upang i-unlock';

  @override
  String get off => 'Naka-off';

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
  String get audioDelay => 'Pagkaantala ng Audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Pagkaantala ng Subtitle';

  @override
  String get reset => 'I-reset';

  @override
  String get unknown => 'Hindi kilala';

  @override
  String get unknownSize => 'Hindi Alam na Laki';

  @override
  String get unknownCodec => 'Hindi Kilalang Codec';

  @override
  String get playbackInformation => 'Impormasyon sa Pag-playback';

  @override
  String get showMpvStats => 'Ipakita ang Istatistika ng mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Itago ang Istatistika ng mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Ipakita ang Stats ng Pag-play';

  @override
  String get hidePlaybackStats => 'Itago ang Stats ng Pag-play';

  @override
  String get playbackStatsNetworkActivity => 'Aktibidad ng Network';

  @override
  String get playbackStatsBufferHealth => 'Kalagayan ng Buffer';

  @override
  String get playbackStatsBufferMemory => 'Memory ng Buffer';

  @override
  String get playbackStatsRebuffers => 'Mga Rebuffer';

  @override
  String get keyboardShortcutsTitle => 'Mga shortcut sa keyboard';

  @override
  String get keyboardShortcutsSubtitle =>
      'Mga key para sa app, video player, at reader';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Pindutin ang ? o F1 habang nagpe-play ang video para makita ang listahang ito nang hindi umaalis sa player.';

  @override
  String get keyboardShortcutsSectionApp => 'Kahit saan';

  @override
  String get keyboardShortcutsSectionAppScope => 'Sa anumang screen';

  @override
  String get keyboardShortcutsSectionPlayer => 'Video player';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Habang nakabukas, nagpe-play, o naka-pause ang video';

  @override
  String get keyboardShortcutsSectionReader => 'Reader ng libro at komiks';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Habang nagbabasa ng libro o komiks';

  @override
  String get keyNameArrowKeys => 'Mga arrow key';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'I-delete';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Home';

  @override
  String get keyNameEnd => 'Katapusan';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Scroll wheel';

  @override
  String get shortcutMoveFocus => 'Lumipat sa pagitan ng mga item';

  @override
  String get shortcutActivate => 'Buksan ang napiling item';

  @override
  String get shortcutGoBack => 'Bumalik';

  @override
  String get shortcutToggleFullscreen => 'I-on o i-off ang fullscreen';

  @override
  String get shortcutQuit => 'Isara ang Moonfin';

  @override
  String get shortcutPlayPause => 'I-play o i-pause';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Ipakita ang mga kontrol, o i-play/i-pause kung nakikita';

  @override
  String get shortcutSeekBack =>
      'Mag-seek pabalik (pindutin nang matagal para sa mas malaking laktaw)';

  @override
  String get shortcutSeekForward =>
      'Mag-seek pasulong (pindutin nang matagal para sa mas malaking laktaw)';

  @override
  String get shortcutVolumeUp => 'Lakasan ang volume';

  @override
  String get shortcutVolumeDown => 'Hinaan ang volume';

  @override
  String get shortcutMute => 'I-mute o i-unmute';

  @override
  String get shortcutToggleSubtitles => 'I-on o i-off ang mga subtitle';

  @override
  String get shortcutSlower => 'Bagalan';

  @override
  String get shortcutFaster => 'Bilisan';

  @override
  String get shortcutPlaybackInfo => 'Ipakita ang impormasyon ng pag-play';

  @override
  String get shortcutMpvStats => 'I-on o i-off ang mga istatistika ng mpv';

  @override
  String get shortcutRecropBlackBars => 'I-crop ulit ang mga itim na bar';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Lumabas sa fullscreen, o ihinto kung hindi naka-fullscreen';

  @override
  String get shortcutHideControls => 'Itago ang mga kontrol';

  @override
  String get shortcutStopPlayback => 'Ihinto ang pag-play';

  @override
  String get shortcutNextItem => 'Susunod na item';

  @override
  String get shortcutPreviousItem => 'Nakaraang item';

  @override
  String get shortcutSkipSegment =>
      'Laktawan ang intro o credits kapag lumabas';

  @override
  String get shortcutShowShortcuts => 'Ipakita ang listahang ito';

  @override
  String get shortcutNextPage => 'Susunod na pahina';

  @override
  String get shortcutPreviousPage => 'Nakaraang pahina';

  @override
  String get shortcutScrollPage => 'I-scroll ang pahina (mga ebook)';

  @override
  String get shortcutFirstPage => 'Unang pahina, o simula ng chapter';

  @override
  String get shortcutLastPage => 'Huling pahina, o dulo ng chapter';

  @override
  String get shortcutZoom => 'Mag-zoom in o out (komiks)';

  @override
  String get shortcutResetZoom => 'I-reset ang zoom (komiks)';

  @override
  String get playback => 'Pag-playback';

  @override
  String get playMethod => 'Paraan ng Paglalaro';

  @override
  String get directPlay => 'Direktang Paglalaro';

  @override
  String get directStream => 'Direktang Stream';

  @override
  String get transcoding => 'Transcoding';

  @override
  String get transcodeReasons => 'Mga Dahilan ng Transcode';

  @override
  String get player => 'Player';

  @override
  String get container => 'Lalagyan';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolusyon';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Renderer ng Video';

  @override
  String get videoRendererDescription =>
      'Nagbibigay ang native na window ng pinakamaayos na galaw at ipinapadala nito ang HDR sa display nang hindi binabago. Subukan ang ibang opsyon kung magkaproblema ang video.';

  @override
  String get videoRendererNativeWindow => 'Native na window (inirerekomenda)';

  @override
  String get videoRendererNativeHdrOnly => 'Native na window para sa HDR lang';

  @override
  String get videoRendererInApp => 'Sa loob ng app (legacy)';

  @override
  String get track => 'Track';

  @override
  String get channels => 'Mga channel';

  @override
  String get format => 'Format';

  @override
  String get external => 'Panlabas';

  @override
  String get embedded => 'Naka-embed';

  @override
  String castSessionError(String protocol) {
    return '$protocol error sa session';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nabigong i-load ang mga detalye ng libro: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Ang EPUB rendering in-app ay hindi pa available sa platform na ito.';

  @override
  String get bookReadingUnavailableTitle =>
      'Hindi mabasa ang mga libro sa Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Buksan ito sa Moonfin sa telepono, tablet o computer para basahin. Nape-play pa rin dito ang mga audiobook.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ang format na ito (.$extension) ay hindi pa maaaring i-render in-app.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Hindi available ang naka-embed na pag-render ng dokumento sa platform na ito.';

  @override
  String get couldNotOpenExternalViewer =>
      'Hindi mabuksan ang panlabas na viewer.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nabigong buksan ang in-app reader: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Nai-save na ang bookmark sa $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Idinagdag ang bookmark: $label';
  }

  @override
  String get noBookmarksYet =>
      'Wala pang bookmark.\nI-tap ang icon ng bookmark habang nagbabasa para i-save ang iyong posisyon.';

  @override
  String get noTableOfContentsAvailable =>
      'Walang available na talaan ng nilalaman';

  @override
  String pageLabel(int number) {
    return 'Pahina $number';
  }

  @override
  String get position => 'Posisyon';

  @override
  String get bookReader => 'Book Reader';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% nabasa';
  }

  @override
  String get updating => 'Ina-update...';

  @override
  String get markUnread => 'Markahan na Hindi Nabasa';

  @override
  String get markAsRead => 'Markahan bilang Nabasa';

  @override
  String get reloadReader => 'I-reload ang Reader';

  @override
  String get noPagesFound => 'Walang nakitang pahina.';

  @override
  String get failedToDecodePageImage =>
      'Nabigong i-decode ang larawan ng pahina.';

  @override
  String resetZoom(String zoom) {
    return 'I-reset ang Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Isang Pahina';

  @override
  String get twoPageSpread => 'Dalawang-Pahina Spread';

  @override
  String get addBookmark => 'Magdagdag ng Bookmark';

  @override
  String get bookmarksEllipsis => 'Mga bookmark...';

  @override
  String get markedAsRead => 'Minarkahan bilang nabasa';

  @override
  String get markedAsUnread => 'Minarkahan bilang hindi pa nababasa';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nabigong i-update ang read state: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Liwanag';

  @override
  String get themeDark => 'Tema: Madilim';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout =>
      'Baliktarin ang Mga Kulay (nakapirming layout)';

  @override
  String get invertColorsPdf => 'Baliktarin ang Mga Kulay (PDF)';

  @override
  String get preparingInAppReader => 'Inihahanda ang in-app reader...';

  @override
  String get pdfDataNotAvailable => 'Hindi available ang PDF data.';

  @override
  String get readerFallbackModeActive => 'Aktibo ang fallback mode ng reader';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Hindi maaaring i-host ng platform na ito ang naka-embed na document engine para sa $extension na mga file.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Gamitin ang Reload Reader pagkatapos lumipat sa isang sinusuportahang platform target (Android, iOS, macOS).';

  @override
  String get openExternally => 'Buksan ang Panlabas';

  @override
  String get noEpubChaptersFound => 'Walang nakitang mga kabanata sa EPUB.';

  @override
  String get readerNotReady => 'Hindi handa ang mambabasa.';

  @override
  String get seriesRecordings => 'Mga Pag-record ng Serye';

  @override
  String get now => 'Ngayon';

  @override
  String get sports => 'Palakasan';

  @override
  String get news => 'Balita';

  @override
  String get kids => 'Mga bata';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideRepeatBadge => 'Ulitin';

  @override
  String get guideTimeline => 'Gabay sa Timeline';

  @override
  String failedToLoadGuide(String error) {
    return 'Nabigong i-load ang gabay: $error';
  }

  @override
  String get noChannelsFound => 'Walang nakitang mga channel';

  @override
  String get noProgramData => 'Walang data ng programa';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Bumalik sa Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Susunod: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m na natitira';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h na natitira';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m na natitira';
  }

  @override
  String get movie => 'Pelikula';

  @override
  String get removedFromFavoriteChannels => 'Inalis sa mga paboritong channel';

  @override
  String get addedToFavoriteChannels => 'Idinagdag sa mga paboritong channel';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Nabigong i-update ang paboritong channel';

  @override
  String get unfavoriteChannel => 'Hindi paboritong Channel';

  @override
  String get favoriteChannel => 'Paboritong Channel';

  @override
  String get record => 'I-record';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Susunod na recording ng serye: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Naka-schedule ang pag-record ng serye, ngunit walang paparating na episode sa gabay';

  @override
  String get seriesRecordingSkipsShowing =>
      'Lalaktawan ng recording ng serye ang palabas na ito';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Aling mga episode ang dapat i-record?';

  @override
  String get seriesRecordingAllEpisodes => 'Lahat ng Episode';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Bawat palabas, kasama ang mga replay';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Mga Episode na Hindi pa Naka-record';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Nilalaktawan ang mga episode na nasa iyong library na at isang beses lang nire-record ang bawat episode';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Mga Bagong Episode Lang';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Unang palabas lang, walang replay';

  @override
  String get seriesRecordingSettings => 'Mga Setting ng Serye';

  @override
  String get seriesRecordingUpdated => 'Na-update ang pag-record ng serye';

  @override
  String get failedToUpdateSeriesRecording =>
      'Hindi ma-update ang recording ng serye';

  @override
  String get recordCurrentEpisode => 'I-record ang Episode na Ito';

  @override
  String get recordCurrentProgram => 'I-record ang Programang Ito';

  @override
  String get cancelCurrentRecording => 'Kanselahin ang Recording na Ito';

  @override
  String get cancelRecordingAction => 'Kanselahin ang Pagre-record';

  @override
  String get programSetToRecord => 'Nakatakdang i-record ang program';

  @override
  String get recordingCancelled => 'Kinansela ang pagre-record';

  @override
  String get unableToCreateRecording => 'Hindi makagawa ng recording';

  @override
  String get recordSeries => 'I-record ang Serye';

  @override
  String get seriesSetToRecord => 'Naka-schedule nang i-record ang serye';

  @override
  String get seriesRecordingCancelled => 'Kinansela ang pag-record ng serye';

  @override
  String get unableToCreateSeriesRecording =>
      'Hindi magawa ang recording ng serye';

  @override
  String get watch => 'Panoorin';

  @override
  String get watchChannelLive => 'Panoorin nang live ang channel';

  @override
  String get liveTvWatchFromStart => 'Panoorin mula sa simula';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Kasalukuyang nire-record ang programang ito, kaya mapapanood mo ito mula sa umpisa.';

  @override
  String get close => 'Isara';

  @override
  String failedToPlayChannel(String name) {
    return 'Nabigong laruin ang $name';
  }

  @override
  String get playbackStreamLost =>
      'Huminto ang pag-play at hindi na ma-recover.';

  @override
  String get playbackVideoUnsupported =>
      'Hindi ma-play sa device na ito ang format ng video. Subukan ang external na player.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Kumokonekta ulit… ($attempt sa $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Itinutugma ang display sa $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Naglo-load ng Stream...';

  @override
  String get playerStoppingPrevious => 'Inihihinto ang nakaraang pag-play...';

  @override
  String get playerRestoringPosition => 'Ibinabalik ang posisyon...';

  @override
  String get failedToLoadRecordings => 'Nabigong i-load ang mga recording';

  @override
  String get scheduledInNext24Hours => 'Naka-iskedyul sa Susunod na 24 Oras';

  @override
  String get recentRecordings => 'Mga Kamakailang Pag-record';

  @override
  String get tvSeries => 'Serye sa TV';

  @override
  String get failedToLoadSchedule => 'Nabigong i-load ang iskedyul';

  @override
  String get noScheduledRecordings => 'Walang nakaiskedyul na pag-record';

  @override
  String get cancelRecording => 'Kanselahin ang Pagre-record?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Kanselahin ang nakaiskedyul na pag-record ng \"$name\"?';
  }

  @override
  String get no => 'Hindi';

  @override
  String get yesCancel => 'Oo, Kanselahin';

  @override
  String get failedToCancelRecording => 'Nabigong kanselahin ang pag-record';

  @override
  String get failedToLoadSeriesRecordings =>
      'Nabigong i-load ang mga series recording';

  @override
  String get noSeriesRecordings => 'Walang mga pag-record ng serye';

  @override
  String get cancelSeriesRecording => 'Kanselahin ang Pagre-record ng Serye';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Kanselahin ang Pagre-record ng Serye?';

  @override
  String stopRecordingName(String name) {
    return 'Ihinto ang pagre-record ng \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nabigong kanselahin ang pag-record ng serye';

  @override
  String get searchThisLibrary => 'Hanapin ang library na ito...';

  @override
  String get searchEllipsis => 'Hanapin...';

  @override
  String noResultsForQuery(String query) {
    return 'Walang mga resulta para sa \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Nabigo ang paghahanap: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Naghahanap pa sa $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Uri ng Account ng Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Naka-save na Media';

  @override
  String get tvShows => 'Mga Palabas sa TV';

  @override
  String get music => 'Musika';

  @override
  String get musicAlbums => 'Mga Album ng Musika';

  @override
  String get noMediaInFilter => 'Walang media sa filter na ito';

  @override
  String get noDownloadedMediaYet => 'Wala pang na-download na media';

  @override
  String get browseLibrary => 'Mag-browse sa Library';

  @override
  String get deleteDownload => 'Tanggalin ang Download';

  @override
  String removeItemAndFiles(String name) {
    return 'Alisin ang \"$name\" at ang mga file nito?';
  }

  @override
  String tracksCount(int count) {
    return '$count mga track';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'I-play ang Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nabigong i-load ang album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Walang nakitang na-download na mga track para sa $name.';
  }

  @override
  String get season => 'Season';

  @override
  String get errorLoadingEpisodes => 'Error sa paglo-load ng mga episode';

  @override
  String get noDownloadedEpisodes => 'Walang na-download na mga episode';

  @override
  String get deleteEpisode => 'Tanggalin ang Episode';

  @override
  String removeName(String name) {
    return 'Alisin ang \"$name\"?';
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
  String get seriesNotFound => 'Hindi nakita ang serye';

  @override
  String get errorLoadingSeries => 'Error sa paglo-load ng serye';

  @override
  String get downloadedEpisodes => 'Mga Na-download na Episode';

  @override
  String seasonNumber(int number) {
    return 'Season $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Mga espesyal';

  @override
  String get deleteSeason => 'Tanggalin ang Season';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Tanggalin ang lahat ng na-download na episode sa $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na episode',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Pamamahala ng Imbakan';

  @override
  String get storageBreakdown => 'Breakdown ng Storage';

  @override
  String get downloadedItems => 'Mga Na-download na Item';

  @override
  String get activeDownloads => 'Mga Aktibong Download';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used sa $limit';
  }

  @override
  String get savedMediaSelectItems => 'Pumili ng mga item';

  @override
  String get savedMediaNoDownloads => 'Wala pang naka-save';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Lalabas dito ang mga sinimulan mong download at mape-play ang mga ito kahit walang koneksyon.';

  @override
  String get savedMediaNoActiveDownloads => 'Walang dina-download ngayon';

  @override
  String get savedMediaNoResults =>
      'Walang download na tugma sa paghahanap na iyon';

  @override
  String get savedMediaPlayFromStart => 'I-play mula sa simula';

  @override
  String get savedMediaGoToDetails => 'Pumunta sa mga detalye';

  @override
  String get savedMediaDeleteDownload => 'Burahin ang download';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Burahin ang $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Burahin ang $count episode',
      one: 'Burahin ang $count episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Buksan ang serye';

  @override
  String get savedMediaPlayNextUnwatched =>
      'I-play ang susunod na hindi pa napanood';

  @override
  String get savedMediaRead => 'Basahin';

  @override
  String get savedMediaCancelDownload => 'Kanselahin ang download';

  @override
  String get sortBySize => 'Laki';

  @override
  String get sortByName => 'Pangalan';

  @override
  String get sortByDateAdded => 'Petsa ng pagdagdag';

  @override
  String get storageLimit => 'Limitasyon sa Imbakan';

  @override
  String get noLimit => 'Walang limitasyon';

  @override
  String get deleteAllDownloads => 'Tanggalin ang Lahat ng Mga Download';

  @override
  String get deleteAllDownloadsWarning =>
      'Aalisin nito ang lahat ng na-download na media file at hindi na maa-undo.';

  @override
  String get deleteAll => 'Tanggalin Lahat';

  @override
  String get deleteSelected => 'Tanggalin ang Napili';

  @override
  String deleteSelectedCount(int count) {
    return 'Tanggalin ang $count na-download na mga item?';
  }

  @override
  String get musicAndAudiobooks => 'Musika at Audiobook';

  @override
  String get images => 'Mga imahe';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'ng $limit limitasyon';
  }

  @override
  String get settings => 'Mga setting';

  @override
  String get settingsSearchHint => 'Maghanap sa mga setting';

  @override
  String get authentication => 'Authentication';

  @override
  String get autoLoginServerManagement => 'Auto login, pamamahala ng server';

  @override
  String get pinCode => 'PIN Code';

  @override
  String get setUpPinCodeProtection => 'I-set up ang proteksyon ng PIN code';

  @override
  String get parentalControls => 'Mga Kontrol ng Magulang';

  @override
  String get contentRatingRestrictions =>
      'Mga paghihigpit sa rating ng nilalaman';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolusyon, pag-uugali';

  @override
  String get languageSizeAppearance => 'Wika, laki, anyo';

  @override
  String get qualityStorage => 'Kalidad, imbakan';

  @override
  String get mediaRequestIntegration => 'Pagsasama ng kahilingan sa media';

  @override
  String get switchServer => 'Lumipat ng Server';

  @override
  String get signOut => 'Mag-sign Out';

  @override
  String get versionLicenses => 'Bersyon, mga lisensya';

  @override
  String get account => 'Account';

  @override
  String get signInAndSecurity => 'Pag-sign-in at seguridad';

  @override
  String get administration => 'Pangangasiwa';

  @override
  String get serverSettingsUsersLibraries =>
      'Mga setting ng server, user, library';

  @override
  String get customization => 'Pagpapasadya';

  @override
  String get themeAndLayout => 'Tema at layout';

  @override
  String get videoAndSubtitles => 'Video at mga subtitle';

  @override
  String get pluginAndRequests => 'Plugin at mga kahilingan';

  @override
  String get customizeAccountPlaybackInterface =>
      'I-customize ang account, pag-playback, at gawi ng interface';

  @override
  String optionsCount(int count) {
    return '$count mga opsyon';
  }

  @override
  String get themeAndAppearance => 'Tema at Hitsura';

  @override
  String get focusBorderColor => 'Kulay ng Border ng Focus';

  @override
  String get focusColorThemeDefault => 'Default ng Tema';

  @override
  String get watchedIndicators => 'Mga Napanood na Indicator';

  @override
  String get showPosterLabels => 'Mga Label sa Poster';

  @override
  String get showPosterLabelsSubtitle =>
      'Ipakita ang mga label sa mga poster, tulad ng 4K o HDR.';

  @override
  String get always => 'Laging';

  @override
  String get mixedRowsOnly => 'Mga magkahalong row lang';

  @override
  String get hideUnwatched => 'Itago ang Hindi Napanood';

  @override
  String get episodesOnly => 'Mga Episode Lang';

  @override
  String get never => 'Hindi kailanman';

  @override
  String get focusExpansionAnimation => 'Focus Expansion Animation';

  @override
  String get desktopUiScale => 'Scale ng Desktop UI';

  @override
  String get scaleFocusedCards =>
      'I-scale ang nakatutok o naka-hover na mga card at tile';

  @override
  String get seriesThumbnails => 'Mga Thumbnail ng Serye';

  @override
  String get seriesThumbnailsDescription =>
      'Mga episode lang: gumamit ng serye ng artwork na tumutugma sa bawat uri ng larawan ng row';

  @override
  String get homeRowInfoOverlay => 'Overlay ng Impormasyon ng Home Row';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Ipakita ang pamagat at metadata kapag nagba-browse ng mga home row';

  @override
  String get clockDisplay => 'Display ng Orasan';

  @override
  String get inMenus => 'Sa Mga Menu';

  @override
  String get inVideo => 'Sa Video';

  @override
  String get seasonalEffects => 'Pana-panahong Epekto';

  @override
  String get seasonalEffectsDescription =>
      'Mga visual effect at pana-panahong dekorasyon';

  @override
  String get loadingAnimation => 'Animation ng Pag-load';

  @override
  String get loadingAnimationDescription =>
      'I-customize ang mga animation ng pag-load na ginagamit sa buong Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Configuration para sa Animation ng Pag-load';

  @override
  String get loadingAnimationImage => 'Larawan';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo ng Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Mananakbo';

  @override
  String get loadingAnimationImageMoonPhases => 'Mga Yugto ng Buwan';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'Laki ng Animation';

  @override
  String get loadingAnimationSizeThumbnail => 'Thumbnail';

  @override
  String get loadingAnimationSizeSmall => 'Maliit';

  @override
  String get loadingAnimationSizeMedium => 'Katamtaman';

  @override
  String get loadingAnimationSizeLarge => 'Malaki';

  @override
  String get loadingAnimationPosition => 'Posisyon ng Animation';

  @override
  String get loadingAnimationPositionTopLeft => 'Itaas-Kaliwa';

  @override
  String get loadingAnimationPositionTopCenter => 'Itaas-Gitna';

  @override
  String get loadingAnimationPositionTopRight => 'Itaas-Kanan';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Gitnang-Kaliwa';

  @override
  String get loadingAnimationPositionMiddle => 'Gitna';

  @override
  String get loadingAnimationPositionMiddleRight => 'Gitnang-Kanan';

  @override
  String get loadingAnimationPositionBottomLeft => 'Ibaba-Kaliwa';

  @override
  String get loadingAnimationPositionBottomCenter => 'Ibaba-Gitna';

  @override
  String get loadingAnimationPositionBottomRight => 'Ibaba-Kanan';

  @override
  String get loadingAnimationPositionBouncing => 'Bouncing';

  @override
  String get loadingAnimationSpeed => 'Bilis ng Animation';

  @override
  String get loadingAnimationSpeedSlow => 'Mabagal';

  @override
  String get loadingAnimationSpeedModerate => 'Katamtaman';

  @override
  String get loadingAnimationSpeedFast => 'Mabilis';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Ipakita ang Teksto';

  @override
  String get loadingAnimationPreview => 'Preview';

  @override
  String get snow => 'niyebe';

  @override
  String get fireworks => 'Mga paputok';

  @override
  String get confetti => 'Confetti';

  @override
  String get fallingLeaves => 'Nahuhulog na Dahon';

  @override
  String get seasonalChristmas => 'Pasko';

  @override
  String get seasonalPetals => 'Mga Talulot ng Tagsibol';

  @override
  String get seasonalFireflies => 'Mga Alitaptap';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Dami';

  @override
  String get seasonalDensityLight => 'Banayad';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Makapal';

  @override
  String get seasonalFollower => 'Tagasunod ng Focus';

  @override
  String get seasonalFollowerDescription =>
      'May dekorasyong pang-holiday, tulad ng planchette sa Halloween, na sumusunod sa pinipili mo sa Home';

  @override
  String get seasonalFollowerPointerDescription =>
      'Isang palamuting pang-holiday, tulad ng planchette ng Halloween, ang pumapalit sa mouse pointer sa Home';

  @override
  String get seasonalRow => 'Pana-panahong Row';

  @override
  String get seasonalRowDescription =>
      'Magpakita ng row ng mga pelikulang pang-holiday mula sa library mo, na may mga suhestiyon mula sa Seerr kapag available.';

  @override
  String get seasonalRowSubtitle => 'Pana-panahon';

  @override
  String get seasonalRowCountry => 'Bansa';

  @override
  String get seasonalRowCountryAuto => 'Automatic';

  @override
  String get countryUnitedStates => 'Estados Unidos';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Iba pa';

  @override
  String get seasonalRowHolidays => 'Mga Holiday';

  @override
  String get seasonalRowHolidaysHint =>
      'Alisin ang check sa isang holiday para itago ang row nito.';

  @override
  String get seasonalRowAllYear => 'Ipakita Buong Taon';

  @override
  String get seasonalRowAllYearDescription =>
      'Magpakita rin ng row ng holiday kahit lagpas sa mga petsa nito, na iba\'t ibang naka-check na holiday bawat araw.';

  @override
  String get holidayNewYear => 'Bagong Taon';

  @override
  String get holidayValentines => 'Araw ng mga Puso';

  @override
  String get holidayEaster => 'Pasko ng Pagkabuhay';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Mga Pelikulang Pampasko';

  @override
  String get holidayLunarNewYear => 'Lunar New Year';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Tema ng Musika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Magpatugtog ng theme music sa mga page ng detalye';

  @override
  String get themeMusicVolume => 'Dami ng Musika ng Tema';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Theme Music sa Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'I-play kapag nagba-browse sa home screen';

  @override
  String get loopThemeMusic => 'I-loop ang Theme Music';

  @override
  String get loopThemeMusicSubtitle =>
      'Ulitin ang track sa halip na patugtugin ito nang isang beses';

  @override
  String get detailsBackgroundBlur => 'Mga Detalye ng Background Blur';

  @override
  String get detailsBackgroundOpacity => 'Opacity ng Background';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Pag-browse sa Background Blur';

  @override
  String get maxStreamingBitrate => 'Max na Streaming Bitrate';

  @override
  String get maxResolution => 'Max na Resolusyon';

  @override
  String get playerZoomMode => 'Player Zoom Mode';

  @override
  String get settingsScrollWheelAction => 'Mouse scroll wheel';

  @override
  String get settingsScrollWheelActionDescription =>
      'Piliin kung ano ang ginagawa ng pag-scroll ng mouse wheel sa ibabaw ng video habang nagpe-playback.';

  @override
  String get scrollWheelActionOff => 'Naka-off';

  @override
  String get scrollWheelActionSeek => 'Seek (pasulong / paatras)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Angkop';

  @override
  String get autoCrop => 'Auto I-crop';

  @override
  String get cropBlackBars => 'I-crop ang mga Itim na Bar';

  @override
  String get settingsCropBlackBarsDescription =>
      'Tukuyin ang mga naka-encode na letterbox bar pagkatapos magsimula ang pag-play, i-crop ang mga ito, at punuin ang screen. I-crop ulit mula sa zoom button ng player.';

  @override
  String get cropBlackBarsRecropInterval => 'Agwat ng Pag-crop Ulit';

  @override
  String get cropBlackBarsOnce => 'Isang beses sa simula';

  @override
  String get cropBlackBarsEverySecond => 'Bawat segundo';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sundin ang mga pagbabago sa aspect ratio habang nagpe-play.';

  @override
  String get playerRecroppingBlackBars => 'Kino-crop ulit ang mga itim na bar';

  @override
  String get playerBlackBarsCropped => 'Na-crop na ang mga itim na bar';

  @override
  String get playerNoBlackBarsFound => 'Walang nakitang itim na bar';

  @override
  String get playerBlackBarsNotDetected =>
      'Hindi matukoy ang mga itim na bar. Subukan ulit sa mas maliwanag na eksena';

  @override
  String get stretch => 'Mag-stretch';

  @override
  String get refreshRateSwitching => 'Paglipat ng Rate ng Pag-refresh';

  @override
  String get disabled => 'Naka-disable';

  @override
  String get manual => 'Manwal';

  @override
  String get autoDetect => 'Awtomatikong Tukuyin';

  @override
  String get scaleOnTv => 'Scale sa TV';

  @override
  String get scaleOnDevice => 'Scale sa Device';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Ipakita ang mga thumbnail ng preview kapag naghahanap';

  @override
  String get trickplayDisplayStyleSingle => 'Isang Thumbnail';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrip';

  @override
  String get trickplayModeFull => 'Buong Screen';

  @override
  String get trickplaySettingsPreviewHint =>
      'I-drag ang slider para i-preview ang pag-scrub';

  @override
  String get trickplayPreviewScale => 'Laki ng Preview';

  @override
  String get trickplayVerticalOffset => 'Layo mula sa Seekbar';

  @override
  String get trickplayFollowScrubPosition => 'Sundin ang Posisyon ng Pag-scrub';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Gumagalaw ang preview sa kahabaan ng seekbar habang nag-i-scrub ka, sa halip na manatili sa gitna';

  @override
  String get trickplayPauseWhileScrubbing => 'I-pause Habang Nagsu-scrub';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Magpa-pause ang pag-play habang nagse-seek ka at magpapatuloy kapag pinindot mo ang play. I-off ito para tuloy-tuloy ang pag-play at dumiretso sa bagong bahagi';

  @override
  String get showDescriptionOnPause => 'Ipakita ang Paglalarawan sa I-pause';

  @override
  String get dimVideoShowOverview =>
      'I-dim ang video at ipakita ang pangkalahatang-ideya ng teksto habang naka-pause';

  @override
  String get showChapterMarkers => 'Mga Marka ng Chapter';

  @override
  String get showChapterMarkersDescription =>
      'Markahan sa seek bar kung saan nagsisimula ang bawat chapter';

  @override
  String get osdLockButton => 'OSD Lock Button';

  @override
  String get osdLockButtonDescription =>
      'Magpakita ng lock button na humaharang sa touch input hanggang sa matagal na pinindot';

  @override
  String get playerSwipeGestures => 'Pag-swipe para sa Volume at Liwanag';

  @override
  String get playerSwipeGesturesDescription =>
      'Mag-swipe pataas o pababa sa player para baguhin ang liwanag sa kaliwa at ang volume sa kanan';

  @override
  String get playerSwipeSeek => 'Mag-swipe para Mag-seek';

  @override
  String get playerSwipeSeekDescription =>
      'Mag-swipe pakaliwa o pakanan sa player para bumalik o sumulong habang nakatago ang mga kontrol';

  @override
  String get invertGestureIndicators =>
      'Baliktarin ang mga Indicator ng Gesture';

  @override
  String get invertGestureIndicatorsDescription =>
      'Ilagay ang mga visual indicator ng liwanag at volume sa pareho o kabilang gilid ng screen mula sa pag-swipe';

  @override
  String get gestureIndicatorSame => 'Pareho';

  @override
  String get gestureIndicatorInverted => 'Binaliktad';

  @override
  String get osdButtons => 'Mga Button ng Player';

  @override
  String get osdButtonsDescription =>
      'Piliin kung aling mga button ang ipinapakita sa player';

  @override
  String get osdButtonsSectionDescription =>
      'Palaging ipinapakita ang mga kontrol sa pag-play. Ikaw ang bahala sa lahat ng nasa ibaba, at may sariling listahan ang bawat uri ng device.';

  @override
  String get detailButtons => 'Mga Action Button';

  @override
  String get detailButtonsDescription =>
      'Piliin kung aling mga button ang ipinapakita sa screen ng mga detalye';

  @override
  String get detailButtonsSectionDescription =>
      'Palaging una ang I-play at palaging ipinapakita ang mga naka-lock na button. Ikaw ang bahala sa iba pa, at may sariling listahan ang bawat uri ng device.';

  @override
  String get actionButtonsOnScreen => 'Mga Action Button sa Screen';

  @override
  String get actionButtonsOnScreenDescription =>
      'I-customize kung ilang button ng aksyon ang lalabas bago ilagay sa menu na Higit pang Aksyon.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Hanggang 5 button ang ipinapakita sa Stage, 6 sa Quick Look, at 5 o 6 sa Frost depende sa screen. Nasa ilalim ng Higit pa ang iba.';

  @override
  String get actionButtonsOnScreenAuto => 'Awtomatiko (Default ng Tema)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (I-play lang)';

  @override
  String get actionButtonsOnScreenAll => 'Lahat (Pahalang na Scroll)';

  @override
  String get detailMetadata => 'Row ng Metadata';

  @override
  String get detailMetadataDescription =>
      'Piliin at ayusin ang pagkakasunod-sunod ng metadata na ipinapakita sa screen ng mga detalye';

  @override
  String get detailMetadataSectionDescription =>
      'I-on o i-off ang mga item ng metadata, at ayusin ang pagkakasunod-sunod ng paglabas ng mga ito sa screen ng mga detalye. May sariling listahan ang bawat uri ng device.';

  @override
  String get detailMetadataYear => 'Taon ng Paglabas';

  @override
  String get detailMetadataParentalRating => 'Rating ng Magulang';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Tagal at Mga Season';

  @override
  String get detailMetadataStatus => 'Katayuan ng Serye';

  @override
  String get detailMetadataStatusSubtitle =>
      'Ipinapakita kung nagpapatuloy, tapos na, o babalik pa ang serye';

  @override
  String get detailMetadataGenres => 'Mga genre';

  @override
  String get detailMetadataSeerrAvailability => 'Availability sa Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Ipinapakita ang status ng request at availability ng media mula sa Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Mga Paparating na Episode';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Gumagamit ng Sonarr at TMDB para ipakita ang mga paparating na petsa ng paglabas';

  @override
  String get detailSections => 'Mga Seksyon';

  @override
  String get detailSectionsDescription =>
      'Piliin kung aling mga bahagi ng screen ng Mga Detalye ang ipapakita';

  @override
  String get detailSectionsScreenDescription =>
      'Ang mga seksyon lang na maipapakita ng kasalukuyang estilo ng screen ng Mga Detalye ang nakalista. Kapag itinago ang isa, matatago ito sa lahat ng estilong mayroon nito.';

  @override
  String get detailSectionGroupHeader => 'Header';

  @override
  String get detailSectionGroupSections => 'Mga Seksyon';

  @override
  String get detailSectionGroupPerson => 'Mga pahina ng tao';

  @override
  String get detailSectionGroupCollection => 'Mga pahina ng koleksyon';

  @override
  String get detailSectionGroupOther => 'Iba pa';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Ipinapakita ang pamagat bilang teksto kapag naka-off';

  @override
  String get detailSectionTagline => 'Tagline';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Badge ng bersyon';

  @override
  String get detailSectionUpNext => 'Next Up';

  @override
  String get detailSectionLyrics => 'Lyrics';

  @override
  String get detailSectionCast => 'I-cast';

  @override
  String get detailSectionCastSubtitle => 'Pati sa mga pahina ng koleksyon';

  @override
  String get detailSectionCrew => 'Mga direktor at manunulat';

  @override
  String get detailSectionStudios => 'Mga studio';

  @override
  String get detailSectionChapters => 'Mga kabanata';

  @override
  String get detailSectionExtras => 'Mga Extra';

  @override
  String get detailSectionCollections => 'Mga koleksyon';

  @override
  String get detailSectionMoreLikeThis => 'Higit pang Tulad nito';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Kasama rin ang mga katulad na album at artist';

  @override
  String get detailSectionMoreEpisodes => 'Iba pang mga episode';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Sa mga pahina ng episode';

  @override
  String get detailSectionMediaInfo => 'Impormasyon ng media';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'File, mga stream at pagsusuri ng Direct Play';

  @override
  String get detailSectionSeerrGenresTags => 'Mga genre at tag';

  @override
  String get detailSectionSeerrStats => 'Istatistika';

  @override
  String get detailSectionSeerrStreaming => 'Mga serbisyo ng streaming';

  @override
  String get seerrStreamingOn => 'Mapapanood sa';

  @override
  String get detailSectionSeerrRecommendations => 'Mga rekomendasyon';

  @override
  String get detailSectionSeerrSimilar => 'Mga katulad na pamagat';

  @override
  String get detailSectionSeerrCollection => 'Banner ng koleksyon';

  @override
  String get detailSectionSeerrPersonAppearances => 'Mga appearance';

  @override
  String get detailSectionSeerrPersonCrew => 'Credits ng crew';

  @override
  String get detailSectionPersonPagesSubtitle => 'Sa mga pahina ng tao';

  @override
  String get detailSectionBiography => 'Talambuhay';

  @override
  String get detailSectionBirthplace => 'Lugar ng Kapanganakan';

  @override
  String get detailSectionPersonLinks => 'Mga Link';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB at social media';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Ipinapakita sa mga pahinang ipinapasa ng Minimalist sa Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Mga guest appearance';

  @override
  String get detailSectionMusicVideos => 'Mga music video';

  @override
  String get detailSectionPlaylistOrder => 'Pagkakasunod-sunod ng playlist';

  @override
  String get detailSectionBookGenres => 'Mga genre ng libro';

  @override
  String get detailSectionPhotoExif => 'Mga detalye ng larawan';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Susunod: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Ngayong araw';

  @override
  String get upcomingEpisodeTomorrow => 'Bukas';

  @override
  String get radarrCalendarRow => 'Mga Paparating na Pelikula (Radarr)';

  @override
  String get sonarrCalendarRow => 'Mga Paparating na Serye sa TV (Sonarr)';

  @override
  String get mergedCalendarRow => 'Mga Paparating na Release';

  @override
  String get arrCalendarsRowSubtitle => 'Mga Kalendaryo ng Radarr at Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendaryo ng Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendaryo ng Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sa loob ng $days araw',
      one: 'Sa loob ng $days araw',
      zero: 'Ngayon',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Sinehan';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get calendarReleasePhysical => 'Pisikal';

  @override
  String get upcomingCalendars => 'Mga Paparating na Kalendaryo';

  @override
  String get upcomingCalendarsDescription =>
      'Piliin kung ano ang ipinapakita ng mga row ng Radarr at Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Ipakita ang Mga Paparating na Paglabas sa Sinehan';

  @override
  String get radarrCalendarShowDigital =>
      'Ipakita ang Mga Paparating na Digital na Paglabas';

  @override
  String get radarrCalendarShowPhysical =>
      'Ipakita ang Mga Paparating na Pisikal na Paglabas';

  @override
  String get calendarShowReleaseDate =>
      'Ipakita ang Petsa ng Paglabas sa Home Screen';

  @override
  String get radarrCalendarHideDownloaded =>
      'Itago ang mga Pelikulang nasa Server na';

  @override
  String get sonarrCalendarShowEpisodeInfo =>
      'Ipakita ang Impormasyon ng Episode';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Itago ang mga Episode na nasa Server na';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Pagsamahin ang mga Kalendaryo ng Sonarr at Radarr';

  @override
  String get moveUp => 'Ilipat Pataas';

  @override
  String get moveDown => 'Ilipat Pababa';

  @override
  String get buttonOrderHint =>
      'Gamitin ang mga arrow para baguhin ang pagkakasunod-sunod. Sa remote, kaliwa at kanan ang naglilipat sa naka-highlight na button. Kapag in-off ang isa, mapupunta ito sa ibaba ng iba.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Lumalabas lang habang nasa watch party ka';

  @override
  String get orientationLock => 'Lock ng Oryentasyon';

  @override
  String get fullscreen => 'Fullscreen';

  @override
  String get audioBehavior => 'Gawi sa Audio';

  @override
  String get downmixToStereo => 'I-downmix sa Stereo';

  @override
  String get defaultAudioLanguage => 'Default na Wika ng Audio';

  @override
  String get fallbackAudioLanguage => 'Fallback na Wika ng Audio';

  @override
  String get preferDefaultAudioTrack => 'Piliin ang Default na Audio Track';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Piliin ang track na minarkahan ng file bilang default bago itugma ang mga wika.';

  @override
  String get preferAudioDescription => 'Piliin ang Mga Audio Description Track';

  @override
  String get preferAudioDescriptionDescription =>
      'Piliin ang mga audio description track kaysa sa mga normal na track.';

  @override
  String get autoServerDefault => 'Auto (Default ng Server)';

  @override
  String get english => 'Ingles';

  @override
  String get spanish => 'Espanyol';

  @override
  String get french => 'Pranses';

  @override
  String get german => 'Aleman';

  @override
  String get italian => 'Italyano';

  @override
  String get portuguese => 'Portuges';

  @override
  String get japanese => 'Hapon';

  @override
  String get korean => 'Koreano';

  @override
  String get chinese => 'Intsik';

  @override
  String get russian => 'Ruso';

  @override
  String get arabic => 'Arabe';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Olandes';

  @override
  String get swedish => 'Suweko';

  @override
  String get norwegian => 'Norwego';

  @override
  String get danish => 'Danes';

  @override
  String get finnish => 'Finlandes';

  @override
  String get polish => 'Polako';

  @override
  String get ac3Passthrough => 'AC3 Passthrough';

  @override
  String get dtsPassthrough => 'DTS Passthrough';

  @override
  String get trueHdSupport => 'Suporta sa TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio sa AVR lamang; nangangailangan ng suporta sa receiver at DTS source track';

  @override
  String get settingsAudioFallbackCodec => 'Fallback na Audio Codec';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Piliin ang target na format para i-transcode ang multi-channel na audio kapag hindi maaaring direct-play o mapasa ang source stream.';

  @override
  String get transcodeAudioCodecs => 'Mga Audio Codec na Ita-transcode';

  @override
  String get transcodeAudioCodecsDescription =>
      'Kino-convert ng server ang audio sa mga format na ito sa halip na ipadala ito nang walang pagbabago.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Auto Detect\n(Inirerekomenda)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Default)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo Lang)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Lossless)';

  @override
  String get settingsMaxAudioChannels => 'Max na Audio Channel';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'I-configure ang pinakamaraming channel ng iyong audio setup. Ang mga multichannel na stream na lumalampas sa limitasyong ito ay ida-downmix o ita-transcode.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Auto Detect\n(Default ng Hardware)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Advanced)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec Passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'I-enable lang ang mga format na sinusuportahan ng iyong AVR o HDMI sink.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Kung paano nakararating ang naka-compress na surround sound sa TV o receiver mo.';

  @override
  String get settingsAudioDelayDecoded => 'Delay ng Audio (Na-decode)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Inilalapat sa bawat video kapag ang device na ito ang nagde-decode ng audio. Mas maagang maririnig ang tunog kapag negatibo.';

  @override
  String get settingsAudioDelayPassthrough => 'Delay ng Audio (Passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Inilalapat sa bawat video kapag naka-passthrough ang audio sa iyong TV o receiver. Mas maagang maririnig ang tunog kapag negatibo.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Naka-disable (palaging i-decode sa device na ito)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Awtomatiko (itugma sa natukoy na suporta ng device)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (piliin ang mga format sa ibaba)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Ang Apple device mo mismo ang nagpapasya kung aling audio ang dumarating sa receiver mo nang hindi binabago. Laging dine-decode muna sa device ang DTS at TrueHD.';

  @override
  String get settingsAudioPassthroughOutput => 'Output ng Passthrough';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Kung ano ang nagpa-pack ng mga bitstream para sa koneksyon ng HDMI. Subukan ang packer ng app kung walang tunog o nagkaka-glitch ang passthrough sa device na ito.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Awtomatiko, packer ng system (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Packer ng app (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Packer ng app para sa TrueHD lang';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'App (TrueHD lang)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Gumagana sa karamihan ng mga TV at receiver. Magsimula rito.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Subukan ito kung walang tunog o nagkaka-glitch ang passthrough kapag Awtomatiko.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Subukan ito kung nagpe-play ang TrueHD nang walang Atmos kapag Awtomatiko, pero hindi nagsisimula ang ibang format gamit ang packer ng app.';

  @override
  String get settingsAudioPassthroughFallback =>
      'I-decode ang Walang Tunog na Passthrough';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Kung hindi ma-play ng output ang track ng passthrough at nananatiling walang tunog, i-decode na lang ito sa device na ito.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Pagsamahin sa dalawang channel ang lahat ng na-decode na audio.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'I-bitstream ang E-AC-3, kasama ang Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'I-bitstream ang DTS-HD, kasama ang DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'I-bitstream ang TrueHD, kasama ang Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Natukoy na Mga Kakayahang Audio';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Wala pang available na snapshot ng kakayahan sa runtime.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Mag-decode';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD audio ruta';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Tagapagsalita';

  @override
  String get settingsAudioRouteHeadphones => 'Headphones';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Night Mode';

  @override
  String get compressDynamicRange => 'I-compress ang dynamic na hanay';

  @override
  String get advancedMpv => 'Advanced na mpv';

  @override
  String get enableCustomMpvConf => 'Paganahin ang Custom na mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Maglapat ng mpv.conf na tinukoy ng user bago magsimula ang pag-playback';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Hindi Ligtas na Advanced na Mga Opsyon sa mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Payagan ang mas malawak na hanay ng mga opsyon sa mpv. Maaaring masira ang pag-uugali ng pag-playback.';

  @override
  String get hardwareDecoding => 'Pag-decode ng hardware';

  @override
  String get hardwareDecodingSubtitle =>
      'Maaaring mapabuti ang pagganap ngunit maaaring magdulot ng mga isyu sa pag-playback sa ilang device.';

  @override
  String get nextUpAndQueuing => 'Susunod at Pumila';

  @override
  String get nextUpDisplay => 'Susunod na Display';

  @override
  String get extended => 'Extended';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Next Up Timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Pagpila ng Media';

  @override
  String get autoQueueNextEpisodes => 'Auto-queue sa mga susunod na episode';

  @override
  String get stillWatchingPrompt => 'Nanonood pa rin ng Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pagkatapos ng $episodes mga episode / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Ipagpatuloy at Laktawan';

  @override
  String get resumeRewind => 'Ipagpatuloy ang Rewind';

  @override
  String get unpauseRewind => 'I-unpause ang Rewind';

  @override
  String get fiveSeconds => '5 segundo';

  @override
  String get tenSeconds => '10 segundo';

  @override
  String get fifteenSeconds => '15 segundo';

  @override
  String get thirtySeconds => '30 segundo';

  @override
  String get skipBackLength => 'Laktawan Pabalik na Haba';

  @override
  String get skipForwardLength => 'Laktawan ang Pasulong na Haba';

  @override
  String get customMpvConfPath => 'Custom na mpv.conf Path';

  @override
  String get notSetMpvConf =>
      'Hindi nakatakda. Susubukan ng Moonfin ang isang default na mpv.conf sa mga folder ng app/data.';

  @override
  String get selectMpvConf => 'Piliin ang mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nalalapat ang mga setting ng istilo (laki, kulay, offset) sa mga subtitle na nakabatay sa teksto (SRT, VTT, TTML). Gumagamit ang mga subtitle ng ASS/SSA ng sarili nilang naka-embed na istilo maliban kung naka-off ang \"ASS/SSA Direct Play.\" Ang mga subtitle ng bitmap (PGS, DVB, VobSub) ay hindi maaaring i-restyle.';

  @override
  String get defaultSubtitleLanguage => 'Default na Subtitle na Wika';

  @override
  String get subtitleDownloadLanguages =>
      'Mga Wika sa Pag-download ng Subtitle';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Mga wikang hahanapin kapag nagda-download ng mga subtitle, hanggang 5. Naghahanap ang Auto ng isang wikang pinili mula sa default mong wika ng subtitle o sa video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Gustong Pangalawang Wika ng Subtitle';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Magpakita ng pangalawang track ng subtitle nang sabay. Tatanungin ka muna ng menu ng subtitle kung pangunahin o pangalawang track ang pipiliin';

  @override
  String get defaultToNoSubtitles => 'Default sa Walang Subtitle';

  @override
  String get turnOffSubtitlesByDefault =>
      'I-off ang mga subtitle bilang default';

  @override
  String get subtitleSize => 'Laki ng Subtitle';

  @override
  String get primarySubtitleSlot => 'Pangunahing Track';

  @override
  String get secondarySubtitleSlot => 'Pangalawang Track';

  @override
  String get secondarySubtitleTrack => 'Mga Pangalawang Subtitle';

  @override
  String get secondaryDelayAdjustment => 'Pag-adjust ng Pangalawang Delay';

  @override
  String decreaseValue(String setting) {
    return 'Bawasan ang $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Dagdagan ang $setting';
  }

  @override
  String get textFillColor => 'Kulay ng Text Fill';

  @override
  String get backgroundColor => 'Kulay ng Background';

  @override
  String get textStrokeColor => 'Kulay ng Stroke ng Teksto';

  @override
  String get subtitleCustomization => 'Pag-customize ng Subtitle';

  @override
  String get subtitleCustomizationDescription =>
      'I-customize ang hitsura ng subtitle';

  @override
  String get subtitleMode => 'Subtitle Mode';

  @override
  String get subtitleModeFlagged => 'Flagged';

  @override
  String get subtitleModeAlways => 'Palagi';

  @override
  String get subtitleModeForeign => 'Dayuhan';

  @override
  String get subtitleModeForced => 'Forced';

  @override
  String get subtitleModeFlaggedDescription =>
      'Nagpe-play ng mga track na panloob na na-flag sa metadata ng media file bilang \"default\" o \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Awtomatikong nilo-load at ipinapakita ang mga subtitle sa tuwing magsisimula ang isang video.';

  @override
  String get subtitleModeForeignDescription =>
      'Awtomatikong ino-on ang mga subtitle kung ang default na audio track ay nasa wikang dayuhan.';

  @override
  String get subtitleModeForcedDescription =>
      'Nilo-load lang ang mga subtitle na tahasang na-tag ng forced na metadata flag.';

  @override
  String get subtitleModeNoneDescription =>
      'Ganap na hindi pinapagana ang awtomatikong pag-load ng subtitle.';

  @override
  String get fallbackSubtitleLanguage => 'Fallback na Wika ng Subtitle';

  @override
  String get subtitleStream => 'Subtitle Stream';

  @override
  String get subtitlePreviewText =>
      'Ang mabilis na brown fox ay tumalon sa ibabaw ng tamad na aso';

  @override
  String get verticalOffset => 'Vertical Offset';

  @override
  String get pgsDirectPlay => 'Direktang Paglalaro ng PGS';

  @override
  String get directPlayPgsSubtitles =>
      'Direktang paglalaro ng mga subtitle ng PGS';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles =>
      'Direktang paglalaro ng mga subtitle ng ASS/SSA';

  @override
  String get white => 'Puti';

  @override
  String get black => 'Itim';

  @override
  String get yellow => 'Dilaw';

  @override
  String get green => 'Berde';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Pula';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Itim na semi-transparent';

  @override
  String get semiTransparentWhite => 'Bahagyang Transparent na Puti';

  @override
  String get lightGray => 'Mapusyaw na Gray';

  @override
  String get darkGray => 'Madilim na Kulay-abo';

  @override
  String get blue => 'Asul';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Mobile';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Na-load ang $profile mga setting ng profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nabigong i-load ang $profile mga setting ng profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Naka-sync na mga lokal na setting sa $profile profile.';
  }

  @override
  String get syncing => 'Sini-sync...';

  @override
  String resetProfileTitle(String profile) {
    return 'I-reset ang $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Buburahin nito ang profile na $profile mula sa server at ibabalik sa default ang bawat naka-sync na setting sa device na ito.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Buburahin nito ang bawat naka-save na profile mula sa server at ibabalik sa default ang bawat naka-sync na setting sa device na ito.';

  @override
  String profileReset(String profile) {
    return 'Na-reset sa default ang profile na $profile.';
  }

  @override
  String get resetRatingsTitle => 'I-reset ang mga rating?';

  @override
  String get resetRatingsDescription =>
      'Ibabalik nito sa default ang bawat setting ng mga rating, kasama na kung aling mga source ang ipinapakita at ang pagkakasunod-sunod ng mga ito.';

  @override
  String get ratingsReset => 'Na-reset sa default ang mga rating.';

  @override
  String failedToResetProfile(String profile) {
    return 'Hindi na-reset ang profile na $profile.';
  }

  @override
  String get profileSyncHidden => 'Nakatago ang Profile Sync';

  @override
  String get enablePluginSyncDescription =>
      'Paganahin ang Server Plugin Sync sa mga setting ng Plugin upang ipakita ang mga kontrol sa profile dito.';

  @override
  String get quality => 'Kalidad';

  @override
  String get defaultDownloadQuality => 'Default na Kalidad ng Pag-download';

  @override
  String get network => 'Network';

  @override
  String get wifiOnlyDownloads => 'Mga Download sa WiFi Lang';

  @override
  String get tvOfflineDownloads => 'I-enable ang Mga Offline na Download';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Ipakita ang mga aksyon sa pag-download sa mga pahina ng item';

  @override
  String get reportDownloadsActivity => 'Ipakita ang mga download sa server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Hayaang makita ng admin ng server ang iyong mga transcoded na download sa dashboard';

  @override
  String get onlyDownloadOnWifi =>
      'I-download lamang kapag nakakonekta sa WiFi';

  @override
  String get storage => 'Imbakan';

  @override
  String get storageUsed => 'Imbakan na Ginamit';

  @override
  String get manage => 'Pamahalaan';

  @override
  String get calculating => 'Kinakalkula...';

  @override
  String get downloadLocation => 'I-download ang Lokasyon';

  @override
  String get defaultLabel => 'Default';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Pinapayagan lang ng Android ang Moonfin na magsulat sa mga folder na pag-aari nito, at walang naaalis na storage ang device na ito. I-on ang I-save sa folder ng Downloads sa itaas para mapanatili ang mga download sa lugar na maa-access ng ibang app.';

  @override
  String get saveToDownloadsFolder => 'I-save sa folder ng Mga Download';

  @override
  String get downloadsVisibleToOtherApps =>
      'Mga Download/Moonfin — nakikita ng ibang mga app';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get clearAllDownloads => 'I-clear ang Lahat ng Mga Download';

  @override
  String get original => 'Orihinal';

  @override
  String get changeDownloadLocation => 'Baguhin ang Lokasyon ng Pag-download';

  @override
  String get changeDownloadLocationDescription =>
      'Ang mga bagong download ay ise-save sa napiling folder. Ang mga kasalukuyang pag-download ay mananatili sa kanilang kasalukuyang lokasyon at maaaring pamahalaan mula sa mga setting ng Storage.';

  @override
  String get confirm => 'Kumpirmahin';

  @override
  String get cannotWriteToFolder =>
      'Hindi magsulat sa napiling folder. Mangyaring pumili ng ibang lokasyon o magbigay ng mga pahintulot sa storage.';

  @override
  String get saveToDownloadsFolderQuestion => 'I-save sa folder ng Downloads?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Ise-save ang na-download na media sa Downloads/Moonfin sa iyong device. Ang mga file na ito ay makikita ng ibang mga app gaya ng iyong gallery o music player.\n\nAng mga kasalukuyang pag-download ay mananatili sa kanilang kasalukuyang lokasyon.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Nagta-transcode: Hindi Available ang Natitirang Oras';

  @override
  String get enable => 'Paganahin';

  @override
  String get clearAllDownloadsWarning =>
      'Tatanggalin nito ang lahat ng na-download na media at hindi na maa-undo.';

  @override
  String get clearAll => 'I-clear ang Lahat';

  @override
  String get navigationStyle => 'Estilo ng Nabigasyon';

  @override
  String get topBar => 'Nangungunang Bar';

  @override
  String get leftSidebar => 'Kaliwang Sidebar';

  @override
  String get showShuffleButton => 'Ipakita ang Shuffle Button';

  @override
  String get showGenresButton => 'Button ng Ipakita ang Mga Genre';

  @override
  String get showFavoritesButton => 'Button ng Ipakita ang Mga Paborito';

  @override
  String get showLiveTvButton => 'Ipakita ang Button ng Live TV';

  @override
  String get showDownloadsButton => 'Ipakita ang Button ng Mga Download';

  @override
  String get showLibrariesInButton => 'Ipakita ang Mga Aklatan sa Toolbar';

  @override
  String get showLibrariesIndividually =>
      'Ipakita nang Isa-isa ang mga Library';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Ipakita ang bawat library bilang sarili nitong button sa navigation bar sa halip na sa menu ng Mga Library';

  @override
  String get navbarAlwaysExpanded =>
      'Palaging I-expand ang Mga Label ng Navbar';

  @override
  String get showSeerrButton => 'Ipakita ang Seerr Button';

  @override
  String get navbarOpacity => 'Opacity ng Navbar';

  @override
  String get navbarColor => 'Kulay ng Navbar';

  @override
  String get mediaBarOverlayColor => 'Kulay ng Overlay';

  @override
  String get mediaBarOverlayOpacity => 'Opacity ng Overlay';

  @override
  String get gray => 'Gray';

  @override
  String get darkBlue => 'Madilim na Asul';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Teal';

  @override
  String get navy => 'Navy';

  @override
  String get charcoal => 'Uling';

  @override
  String get brown => 'kayumanggi';

  @override
  String get darkRed => 'Madilim na Pula';

  @override
  String get darkGreen => 'Madilim na Berde';

  @override
  String get slate => 'slate';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Pagpapakita ng Aklatan';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Thumbnail';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'I-override ang Mga Setting ng Per-Library';

  @override
  String get applyImageTypeToAllLibraries =>
      'Ilapat ang uri ng larawan sa lahat ng library';

  @override
  String get multiServerLibraries => 'Mga Aklatan ng Multi-Server';

  @override
  String get showLibrariesFromAllServers =>
      'Ipakita ang mga aklatan mula sa lahat ng konektadong server';

  @override
  String get mergeLibrariesByType =>
      'Pagsamahin ang Mga Library ng Pelikula at Serye';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kapag naka-on ang mga multi-server library, magpakita ng isang library ng Mga Pelikula at isang library ng Mga Serye para sa lahat ng server. Isang beses lang ililista ang pamagat na nasa ilang server.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sa $count server',
      one: 'Sa $count server',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Hindi nabago sa $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Kamakailang Idinagdag at Inilabas';

  @override
  String get hideWatchedInRecentRows => 'Itago ang Napanood na';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Itago ang content na napanood na sa mga home row na Kamakailang Idinagdag at Kamakailang Inilabas.';

  @override
  String get mergeRecentRowsByType =>
      'Pagsamahin ang mga Kamakailang Row ayon sa Uri';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Pagsamahin ang magkakahiwalay na library na may parehong uri para sa mga row sa Home na Kamakailang Idinagdag at Kamakailang Inilabas.';

  @override
  String get libraryView => 'View ng Library';

  @override
  String get libraryStyle => 'Estilo ng Library ng Video';

  @override
  String get libraryStyleDescription =>
      'Ang Klasiko ang orihinal na header na may mga button ng icon. Inilalagay ng Moderno sa iisang bar ang paghahanap at ang mga button na may label para sa pag-ayos, pagpangkat, at pag-filter. Inililipat ng Naka-dock ang mga kontrol at mga letra sa isang panel sa gilid.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Ang Klasiko ang orihinal na header na may mga button ng icon. Nagdaragdag ang Moderno ng mga chip na may label para sa pag-ayos, pagpangkat, at pag-filter sa ilalim ng paghahanap. Pinapanatili ng Naka-dock ang mga kontrol sa isang bar sa ibaba ng screen.';

  @override
  String get libraryStyleClassic => 'Classic';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Naka-dock';

  @override
  String get bookLibraryStyle => 'Estilo ng Library ng Libro';

  @override
  String get bookLibraryStyleDescription =>
      'Ang Classic ang orihinal na mga shelf sa ilalim ng isang tampok na pamagat. Unang ipinapakita ng Reading Room ang binabasa mo sa malalaking card. Hinahayaan ka ng Bookstore na mag-browse sa buong library sa isang grid.';

  @override
  String get bookLibraryStyleClassic => 'Classic';

  @override
  String get bookLibraryStyleReadingRoom => 'Silid-Basahan';

  @override
  String get bookLibraryStyleBookstore => 'Bookstore';

  @override
  String get musicLibraryStyle => 'Estilo ng Library ng Musika';

  @override
  String get musicLibraryStyleDescription =>
      'Ang Classic ang orihinal na mga row sa ilalim ng card na Jump Back In. Nagsisimula ang Quick Access sa grid ng mga kamakailan mong album at playlist. Unang ipinapakita ng Immersive ang album na pinapakinggan mo.';

  @override
  String get musicLibraryStyleClassic => 'Classic';

  @override
  String get musicLibraryStyleQuickAccess => 'Mabilis na Access';

  @override
  String get musicLibraryStyleImmersive => 'Immersive';

  @override
  String get jumpBackIn => 'Balikan';

  @override
  String get yourPlaylists => 'Mga Playlist Mo';

  @override
  String get fromThisAlbum => 'Mula sa Album na Ito';

  @override
  String get searchMusic => 'Maghanap ng Musika';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serye',
      one: '$count serye',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count nagpapatuloy';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I-browse ang lahat ng $count pamagat',
      one: 'I-browse ang lahat ng $count pamagat',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Maghanap ng mga libro';

  @override
  String get libraryShowLabel => 'Ipakita';

  @override
  String get libraryAToZ => 'A hanggang Z';

  @override
  String get libraryJumpToLetter => 'Lumipat sa letra';

  @override
  String get groupItemsIntoCollections =>
      'Pagsama-samahin ang Mga Item sa Mga Collection';

  @override
  String get hideCollectionAssociatedItems =>
      'Itago ang mga library item na kaugnay ng Collection kapag nagba-browse ng mga library';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Paunawa sa Paggrupo ng Library';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Para gamitin ang setting na ito, pakisiguro na naka-enable ang mga Library setting na \"Group movies into collections\" at/o \"Group shows into collections\" sa ilalim ng Display setting ng iyong library sa iyong Jellyfin o Emby server.';

  @override
  String get libraryVisibility => 'Visibility ng Library';

  @override
  String get libraryVisibilityDescription =>
      'I-toggle ang visibility ng home page sa bawat library. I-restart ang Moonfin para magkabisa ang mga pagbabago.';

  @override
  String get showInNavigation => 'Ipakita sa nabigasyon';

  @override
  String get showInLatestMedia => 'Ipakita sa pinakabagong media';

  @override
  String get libraryOrder => 'Pagkakasunod-sunod ng Library';

  @override
  String get libraryOrderSubtitle =>
      'Piliin ang pagkakasunod-sunod ng iyong mga library';

  @override
  String get libraryOrderDescription =>
      'Ganito ang pagkakasunod-sunod ng mga library mo sa Aking Media, sa mga row ng kamakailang idinagdag, at sa navigation bar. Naka-save ang pagkakasunod-sunod na ito sa server account mo, kaya gagamitin din ito ng ibang app kung saan ka magsa-sign in.';

  @override
  String get libraryOrderTvHint =>
      'Pindutin ang kaliwa o kanan para ilipat ang naka-highlight na library.';

  @override
  String get libraryOrderSaveFailed =>
      'Hindi ma-save ang pagkakasunod-sunod ng library';

  @override
  String get sourceLibraries => 'Pinagmulan ng mga Aklatan';

  @override
  String get sourceCollections => 'Mga Source Collection';

  @override
  String get excludedGenres => 'Mga Ibinukod na Genre';

  @override
  String get selectAll => 'Piliin ang Lahat';

  @override
  String itemsSelected(int count) {
    return '$count napili';
  }

  @override
  String get mediaBar => 'Media Bar';

  @override
  String get mediaSources => 'Mga Pinagmumulan ng Media';

  @override
  String get behavior => 'Pag-uugali';

  @override
  String get seconds => 'segundo';

  @override
  String get mediaBarMode => 'Estilo ng Media Bar';

  @override
  String get mediaBarModeDescription =>
      'Pumili sa pagitan ng Moonfin, MakD, o i-off ang media bar';

  @override
  String get peekHomeRows => 'Silipin ang Mga Row sa Home';

  @override
  String get peekHomeRowsDescription =>
      'Ipakita ang itaas na kalahati ng unang row sa ibaba ng media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Naka-off';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Paganahin ang Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Ipakita ang itinatampok na slideshow ng nilalaman sa bahay';

  @override
  String get contentType => 'Uri ng Nilalaman';

  @override
  String get mediaBarSourceType => 'Pinagmulan';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get mediaBarSortOrder => 'Pagkakasunod-sunod';

  @override
  String get mediaBarSortOrderDescription =>
      'Pagkakasunod-sunod kung paano ipinapakita ang mga napiling slide sa media bar';

  @override
  String get mediaBarSortDefault => 'Default ng Pinagmulan';

  @override
  String get mediaBarSortRandom => 'Random';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Petsang Idinagdag (Pinakabago Muna)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Petsang Idinagdag (Pinakaluma Muna)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Petsa ng Paglabas (Pinakabago Muna)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Petsa ng Paglabas (Pinakaluma Muna)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner ng Bagong Labas';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Kung gaano katagal itinuturing na bago ang isang episode pagkatapos nitong umere.';

  @override
  String get mediaBarNewSeries => 'Bagong Serye';

  @override
  String get mediaBarNewSeason => 'Bagong Season';

  @override
  String get mediaBarNewEpisode => 'Bagong Episode';

  @override
  String get mediaBarNewEpisodes => 'Mga Bagong Episode';

  @override
  String get mediaBarNewMovie => 'Bagong Pelikula';

  @override
  String get mediaBarNewReleasesSection => 'Mga Bagong Labas';

  @override
  String get mediaBarSourceNewReleasesAll => 'Mga Bagong Labas';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Markahan ang mga bagong serye, season, episode, at pelikula.';

  @override
  String get mediaBarNewReleaseKinds => 'Mga Label';

  @override
  String get mediaBarNewEpisodeDays => 'Tagal ng Bagong Episode';

  @override
  String get mediaBarNewMovieDays => 'Tagal ng Bagong Pelikula';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Kung gaano katagal mananatiling bago ang isang pelikula pagkatapos ilabas. Madalas na ilang sandali pa pagkatapos ng paglabas bago dumating sa mga server ang mga pelikulang pang-sinehan, kaya gawin itong mas matagal kaysa para sa mga episode.';

  @override
  String get mediaBarNewMovieDetail => 'Ipakita ang Tagline';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Sa ilalim ng Bagong Pelikula, ipakita ang tagline ng pelikula. Kung wala, ang label lang ang mananatili.';

  @override
  String get mediaBarFollowedFirst => 'Una ang Mga Sinusubaybayang Serye';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Mauuna ang mga seryeng nasimulan mo na o minarkahan bilang paborito.';

  @override
  String get moviesAndTvShows => 'Mga Pelikula at Palabas sa TV';

  @override
  String get moviesOnly => 'Mga Pelikula Lamang';

  @override
  String get tvShowsOnly => 'Mga Palabas sa TV Lamang';

  @override
  String get itemCount => 'Bilang ng Item';

  @override
  String get noneSelected => 'Walang napili';

  @override
  String get noneExcluded => 'Walang ibinukod';

  @override
  String get autoAdvance => 'Auto Advance';

  @override
  String get autoAdvanceSlides => 'Awtomatikong sumulong sa susunod na slide';

  @override
  String get autoAdvanceInterval => 'Interval ng Auto Advance';

  @override
  String get trailerPreview => 'Preview ng Trailer';

  @override
  String get autoPlayTrailers =>
      'I-auto-play ang mga trailer sa media bar pagkatapos ng 3 segundo';

  @override
  String get trailerAudio => 'Audio ng Trailer';

  @override
  String get enableTrailerAudio =>
      'I-enable ang audio para sa mga trailer sa media bar';

  @override
  String get trailerVolume => 'Volume ng Trailer';

  @override
  String get trailerVolumeDescription =>
      'Gaano kalakas mag-play ang mga trailer sa media bar';

  @override
  String get trailerCaptions => 'Mga Caption ng Trailer';

  @override
  String get trailerCaptionsDescription =>
      'Ipakita ang mga caption sa mga trailer ng YouTube';

  @override
  String get episodePreview => 'Preview ng Episode';

  @override
  String get mediaPreview => 'Preview ng Media';

  @override
  String get episodePreviewDescription =>
      'Magpatugtog ng 30 segundong inline na preview sa mga nakatutok, naka-hover, o matagal na pinindot na mga card';

  @override
  String get mediaPreviewDescription =>
      'Magpatugtog ng 30 segundong inline na preview sa mga nakatutok, naka-hover, o matagal na pinindot na mga card';

  @override
  String get previewAudio => 'I-preview ang Audio';

  @override
  String get enablePreviewAudio =>
      'Paganahin ang audio para sa mga preview ng trailer at episode';

  @override
  String get previewVolume => 'Volume ng Preview';

  @override
  String get previewVolumeDescription =>
      'Kung gaano kalakas mag-play ang mga preview ng media sa mga card';

  @override
  String get latestMedia => 'Pinakabagong Media';

  @override
  String get recentlyReleased => 'Kamakailang Inilabas';

  @override
  String get recentlyReleasedSeriesType =>
      'Ayusin ang Mga Bagong Labas na Serye ayon sa';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ayusin ang mga row sa Home ng Mga Bagong Labas na Serye ayon sa serye, pinakabagong season, o petsa ng pagpapalabas ng pinakabagong episode';

  @override
  String get myMedia => 'Aking Media';

  @override
  String get myMediaSmall => 'Aking Media (Maliit)';

  @override
  String get continueWatching => 'Magpatuloy sa Panonood';

  @override
  String get resumeAudio => 'Ipagpatuloy ang Audio';

  @override
  String get resumeBooks => 'Ipagpatuloy ang Mga Aklat';

  @override
  String get activeRecordings => 'Mga Aktibong Recording';

  @override
  String get playlists => 'Mga playlist';

  @override
  String get liveTV => 'Live na TV';

  @override
  String get favoriteChannels => 'Mga Paboritong Channel';

  @override
  String get resetToDefaults => 'I-reset sa mga default';

  @override
  String get homeRowPosterSize => 'Laki ng Poster ng Home Row';

  @override
  String get configureImageTypeForEachRow =>
      'I-configure ang uri ng larawan para sa bawat pinaganang home row';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Pagsamahin ang Magpatuloy sa Panonood at Susunod';

  @override
  String get combineBothRows =>
      'Pagsamahin ang parehong mga hilera sa isang solong seksyon ng tahanan';

  @override
  String get continueWatchingDefaultAction => 'Default na Aksyon';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Ang gagawin kapag pumili ng item sa Ipagpatuloy ang Panonood o Susunod na Panonoorin';

  @override
  String get goToDetailsScreen => 'Pumunta sa mga Detalye';

  @override
  String get playImmediately => 'I-play agad';

  @override
  String get nextUpMaxDays => 'Pinakamaraming araw sa Susunod na Panonoorin';

  @override
  String get nextUpMaxDaysDescription =>
      'Kung gaano katagal mananatili ang isang serye sa Susunod na Panonoorin pagkatapos mo itong huling mapanood';

  @override
  String daysValue(int days) {
    return '$days na araw';
  }

  @override
  String get fullScreenRows => 'Mga Naka-expand na Home Row';

  @override
  String get fullScreenRowsDescription =>
      'Limitahan ang mga home row sa 1 row bawat screen';

  @override
  String get homeRowsPadding => 'Padding ng Row';

  @override
  String get homeRowsPaddingDescription =>
      'I-customize ang pagitan ng mga row sa Home';

  @override
  String get homeRowsPaddingClassic => 'Padding ng Classic na Row';

  @override
  String get homeRowsPaddingModern => 'Padding ng Modern na Row';

  @override
  String get homeRowsGenresAndStudios => 'Mga Genre at Studio';

  @override
  String get homeRowsExternalLists => 'Mga External na Listahan';

  @override
  String get homeRowsStreamingServices => 'Mga Serbisyo sa Streaming';

  @override
  String get perRowSettings => 'Mga Setting ng Bawat Hanay';

  @override
  String get autoLogin => 'Auto Login';

  @override
  String get lastUser => 'Huling Gumagamit';

  @override
  String get currentUser => 'Kasalukuyang User';

  @override
  String get alwaysAuthenticate => 'Palaging Authenticate';

  @override
  String get requirePasswordWithToken =>
      'Mangailangan ng password kahit na may nakaimbak na token';

  @override
  String get confirmExit => 'Kumpirmahin ang Paglabas';

  @override
  String get showConfirmationBeforeExiting =>
      'Ipakita ang kumpirmasyon bago lumabas';

  @override
  String get blockContentWithRatings =>
      'I-block ang content na may mga sumusunod na rating:';

  @override
  String get noContentRatingsFound =>
      'Wala pang nakitang content rating sa server na ito.';

  @override
  String get couldNotLoadServerRatings =>
      'Hindi ma-load ang mga rating ng server. Ipinapakita lamang ang mga naka-save na rating.';

  @override
  String get couldNotRefreshRatings =>
      'Hindi ma-refresh ang mga rating mula sa server. Ipinapakita ang mga naka-save na rating.';

  @override
  String get enablePinCode => 'Paganahin ang PIN Code';

  @override
  String get pinSynced => 'Naka-sync ang PIN';

  @override
  String get pinResetFailed =>
      'Hindi ma-clear ang PIN sa server. Kung nakatakda pa rin ito, hilingin sa administrator ng server na tanggalin ito.';

  @override
  String get requirePinToAccess =>
      'Nangangailangan ng PIN upang ma-access ang iyong account';

  @override
  String get changePin => 'Baguhin ang PIN';

  @override
  String get setNewPinCode => 'Magtakda ng bagong PIN code';

  @override
  String get removePin => 'Alisin ang PIN';

  @override
  String get removePinProtection => 'Alisin ang proteksyon ng PIN code';

  @override
  String get screensaver => 'Screensaver';

  @override
  String get inAppScreensaver => 'In-App na Screensaver';

  @override
  String get enableBuiltInScreensaver =>
      'Paganahin ang built-in na screensaver';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Sining sa Aklatan';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'orasan';

  @override
  String get timeout => 'Timeout';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Antas ng Pagdidilim';

  @override
  String get screensaverDuringAudio =>
      'Ipakita Habang may Musika at mga Audiobook';

  @override
  String get screensaverDuringAudioDescription =>
      'Hayaang magsimula ang screensaver habang nagpe-play ang audio, para hindi manatili nang ilang oras ang cover art sa screen.';

  @override
  String get sleepAfterIdle => 'Hayaang Matulog ang TV Pagkatapos ng';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Isara ang Moonfin pagkatapos ng ganito katagal na walang pagpindot para ang sariling screensaver at sleep timer na ng TV mo ang gumana. Ihihinto muna ang anumang naka-pause para mapanatili ang punto kung saan ito itinigil.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Pagkalipas ng ganito katagal na walang pinipindot na button, ibabalik ang screen sa sariling screensaver at setting ng sleep ng Apple TV mo. Mananatiling bukas ang Moonfin, kaya maipagpapatuloy mo agad kung saan ka huminto.';

  @override
  String get maxAgeRating => 'Max Rating ng Edad';

  @override
  String get any => 'Anuman';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Nangangailangan ng Edad Rating';

  @override
  String get onlyShowRatedContent => 'Ipakita lamang ang na-rate na nilalaman';

  @override
  String get displayClockDuringScreensaver =>
      'Ipakita ang orasan sa panahon ng screensaver';

  @override
  String get clockModeStatic => 'Static';

  @override
  String get clockModeBouncing => 'Bouncing';

  @override
  String get screensaverGeneralSettings => 'Mga Pangkalahatang Setting';

  @override
  String get screensaverVisualComponents => 'Mga Visual na Bahagi';

  @override
  String get screensaverLibraryContent => 'Nilalaman ng Library';

  @override
  String get screensaverBackdrop => 'Backdrop';

  @override
  String get screensaverBackdropBlack => 'Itim';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Kalmado';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Karagdagang Bahagi';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo ng Moonfin';

  @override
  String get screensaverComponentRunner => 'Mananakbo';

  @override
  String get screensaverComponentMovement => 'Paggalaw ng Component';

  @override
  String get screensaverComponentPosition => 'Posisyon ng Component';

  @override
  String get screensaverComponentSize => 'Laki ng Component';

  @override
  String get screensaverSourceLibrariesDefault => 'Lahat (Default)';

  @override
  String get rottenTomatoesCritics => 'Mga Bulok na Kamatis (Mga Kritiko)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Audience)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (User)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Rating ng Komunidad';

  @override
  String get ratings => 'Mga rating';

  @override
  String get additionalRatings => 'Mga Karagdagang Rating';

  @override
  String get mdblistWatchingNow => 'Pinapanood sa MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count nanonood';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users ang nanonood ngayon · $movies pelikula · $shows serye';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users ang nanood ngayong araw · $movies pelikula · $shows serye';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'Ipakita ang mga rating ng MDBList at TMDB';

  @override
  String get ratingLabels => 'Mga Label ng Rating';

  @override
  String get showLabelsNextToIcons =>
      'Ipakita ang mga label sa tabi ng mga icon ng rating';

  @override
  String get ratingBadges => 'Mga Badge ng Rating';

  @override
  String get showDecorativeBadges =>
      'Ipakita ang mga pandekorasyon na badge sa likod ng mga rating';

  @override
  String get episodeRatings => 'Mga Rating ng Episode';

  @override
  String get showRatingsOnEpisodes =>
      'Ipakita ang mga rating sa mga indibidwal na episode';

  @override
  String get ratingSources => 'Mga Pinagmumulan ng Rating';

  @override
  String get ratingSourcesDescription =>
      'I-enable at muling isaayos ang mga source ng rating na ipinapakita sa buong app';

  @override
  String get pluginDetected => 'Natukoy ang Plugin';

  @override
  String get pluginNotDetected => 'Hindi Natukoy ang Plugin';

  @override
  String get pluginNotDetectedDescription =>
      'Kasalukuyang hindi natukoy ang plugin ng server. Ginagamit pa rin ng mga lokal na setting ang kanilang mga naka-save na halaga o mga built-in na default.';

  @override
  String get moonbaseAddress => 'Address ng Moonbase';

  @override
  String get pluginConnected => 'Nakakonekta';

  @override
  String pluginConnectedVersion(String version) {
    return 'Nakakonekta, bersyon $version';
  }

  @override
  String get pluginSyncOn => 'Naka-on ang sync';

  @override
  String get pluginSyncOff => 'Naka-off ang sync';

  @override
  String get syncProfileDescription =>
      'Nagsi-sync ang device na ito sa napili mong profile hanggang sa pumili ka ng iba.';

  @override
  String get profileAppliesEverywhere => 'Nalalapat sa lahat';

  @override
  String get profileOverridesGlobal => 'Pinapalitan ang Global';

  @override
  String get profileThisDevice => 'Device na ito';

  @override
  String get profileLoad => 'I-load';

  @override
  String get profileLoadSubtitle => 'Server papunta sa device na ito';

  @override
  String get profileSaveSubtitle => 'Device na ito papuntang server';

  @override
  String resetNamedProfile(String profile) {
    return 'I-reset ang $profile Profile';
  }

  @override
  String get recentRequests => 'Mga Kamakailang Kahilingan';

  @override
  String get recentlyAdded => 'Kamakailang Idinagdag';

  @override
  String get trending => 'Trending';

  @override
  String get popularMovies => 'Mga Sikat na Pelikula';

  @override
  String get movieGenres => 'Mga Genre ng Pelikula';

  @override
  String get upcomingMovies => 'Mga Paparating na Pelikula';

  @override
  String get studios => 'Mga studio';

  @override
  String get popularSeries => 'Sikat na Serye';

  @override
  String get seriesGenres => 'Mga Genre ng Serye';

  @override
  String get upcomingSeries => 'Paparating na Serye';

  @override
  String get networks => 'Mga network';

  @override
  String get tags => 'Mga tag';

  @override
  String get genresAndTags => 'Mga Genre at Tag';

  @override
  String get seerrDiscoveryRows => 'Mga Seerr Discovery Row';

  @override
  String get seerrDiscoverSliders => 'Mga Slider ng Seerr Discover';

  @override
  String get yourWatchlist => 'Ang Iyong Listahan ng Panonoorin';

  @override
  String get resetRowsToDefaults => 'I-reset ang mga hilera sa mga default';

  @override
  String get enableSeerr => 'Paganahin ang Seerr';

  @override
  String get showSeerrInNavigation =>
      'Ipakita ang Seerr sa nabigasyon (nangangailangan ng plugin ng server)';

  @override
  String get seerrUnavailable =>
      'Hindi available dahil naka-disable ang server plugin Seerr support.';

  @override
  String get nsfwFilter => 'Filter ng NSFW';

  @override
  String get hideAdultContent =>
      'Itago ang nilalamang pang-adulto sa mga resulta';

  @override
  String get showMissingCollectionItems =>
      'Ipakita ang mga Nawawalang Item sa Koleksyon';

  @override
  String get showMissingCollectionItemsDesc =>
      'Isama ang mga nawawalang item sa mga pahina ng Koleksyon';

  @override
  String get showSeerrAvailabilityBadges =>
      'Ipakita ang mga Badge ng Availability sa Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Ipakita ang status sa Seerr sa mga poster at season sa buong app';

  @override
  String get seerrBadgeStyle => 'Estilo ng Badge';

  @override
  String get seerrBadgeStyleDescription =>
      'Inilalagay ng Badge ang tuldok ng Seerr sa sulok. Ipinapakita naman ng Banner ang status sa itaas ng poster.';

  @override
  String get seerrBadgeStyleBadge => 'Badge';

  @override
  String get seerrNotificationsSection => 'Mga Notification';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Mga notification ng bagong request';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Abisuhan ako kapag may nagsumite ng request';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Mga update sa request';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Naaprubahan, natanggihan, at naidagdag sa iyong library';

  @override
  String get seerrNotifyIssuesTitle => 'Mga update sa issue';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Mga bagong issue, tugon, at resolusyon';

  @override
  String get seerrNotifyNewMediaTitle => 'Bagong Media na Idinagdag';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Anumang bagong idinagdag sa library ng server';

  @override
  String get seerrTestNotification => 'Magpadala ng Test Notification';

  @override
  String get seerrTestNotificationDesc =>
      'I-verify ang paghatid ng push sa app at sa background';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString device',
      one: '$countString device',
    );
    return 'Naipadala sa $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Naipadala ang in-app notification. Hindi naka-enable ang server push.';

  @override
  String get seerrTestNotificationFailed =>
      'Hindi naipadala ang test notification';

  @override
  String get seerrPushServerStatus => 'Push ng Server';

  @override
  String get seerrPushDeviceStatus => 'Push ng Device';

  @override
  String get seerrPushDeviceRegistered => 'Nakarehistro';

  @override
  String get seerrPushDeviceNotRegistered => 'Hindi nakarehistro';

  @override
  String get notificationsTitle => 'Mga Notification';

  @override
  String get notificationsSettingsSubtitle =>
      'Mga alert mula sa server mo, oras ng katahimikan, at history';

  @override
  String get notificationsSeerrLink =>
      'Piliin kung aling mga alert sa request, issue, at library ang matatanggap mo';

  @override
  String get notificationsLibrarySection => 'Library';

  @override
  String get notificationsNewEpisodes => 'Mga Bagong Episode';

  @override
  String get notificationsNewEpisodesDescription =>
      'Palaging may notification para sa mga pelikula. Ang mga seryeng pinapanood mo ay iyong mga nasa paborito o nasimulan mo na.';

  @override
  String get notificationsNewEpisodesAll => 'Lahat ng serye';

  @override
  String get notificationsNewEpisodesWatching =>
      'Mga seryeng pinapanood ko lang';

  @override
  String get notificationsRecordings => 'Mga recording';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kapag natapos o nabigo ang isang nakaiskedyul mong recording';

  @override
  String get notificationsOtherSection => 'Iba pa';

  @override
  String get quietHours => 'Oras ng Katahimikan';

  @override
  String get quietHoursSubtitle =>
      'I-hold ang mga notification sa telepono at magpadala ng isang buod kapag natapos ito';

  @override
  String get quietHoursStart => 'Nagsisimula';

  @override
  String get quietHoursEnd => 'Natatapos';

  @override
  String get notificationHistory => 'Kasaysayan ng Notification';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ang hindi pa nababasa',
      one: '$countString ang hindi pa nababasa',
      zero: 'Walang hindi pa nababasa',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Wala pang notification';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString device',
      one: '$countString device',
    );
    return 'Naipadala sa $_temp0.';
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
          'Hindi na nakarehistro ang $countString device at tinanggal na ang mga ito.',
      one:
          'Hindi na nakarehistro ang $countString device at tinanggal na ang mga ito.',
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
      other: 'Hindi naabot ang $countString device.',
      one: 'Hindi naabot ang $countString device.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Naipadala ang in-app notification. Walang device na nakarehistro para sa push.';

  @override
  String get notificationChannelGeneral => 'Pangkalahatan';

  @override
  String get notificationChannelRequests => 'Mga bagong request';

  @override
  String get notificationChannelRequestUpdates => 'Mga update sa request';

  @override
  String get notificationChannelIssues => 'Mga Issue';

  @override
  String get notificationChannelNewMedia => 'Bagong media';

  @override
  String get notificationChannelReminders => 'Mga paalala';

  @override
  String get notificationChannelMessages => 'Mga mensahe ng server';

  @override
  String get notificationChannelWatchParty => 'Mga watch party';

  @override
  String get notificationChannelRecordings => 'Mga recording';

  @override
  String loggedInAs(String username) {
    return 'Naka-log in bilang: $username';
  }

  @override
  String get discoverRows => 'Seerr Discovery Page';

  @override
  String get discoverRowsDescriptionPlugin =>
      'I-enable ang mga row na makikita sa mainpage ng Seerr. I-drag para baguhin ang pagkakasunod-sunod. Nagsi-sync ang custom na order sa Moonbase.';

  @override
  String get discoverRowsDescription =>
      'I-enable ang mga row na makikita sa mainpage ng Seerr. I-drag para baguhin ang pagkakasunod-sunod. Nagsi-sync ang custom na order sa Moonbase.';

  @override
  String get enabled => 'Naka-enable';

  @override
  String get hidden => 'Nakatago';

  @override
  String get aboutTitle => 'Tungkol sa';

  @override
  String versionValue(String version) {
    return 'Bersyon $version';
  }

  @override
  String get openSourceLicenses => 'Mga Lisensya sa Open Source';

  @override
  String get sourceCode => 'Source Code';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Tingnan ang Mga Update Ngayon';

  @override
  String get checksLatestDesktopRelease =>
      'Sinusuri ang pinakabagong release sa desktop para sa platform na ito';

  @override
  String get youAreUpToDate => 'Ikaw ay napapanahon.';

  @override
  String get couldNotCheckForUpdates =>
      'Hindi masuri ang mga update sa ngayon.';

  @override
  String get noCompatibleUpdate =>
      'Walang nakitang compatible na update package para sa platform na ito.';

  @override
  String get updateChecksNotSupported =>
      'Ang mga pagsusuri sa pag-update ay hindi suportado sa platform na ito.';

  @override
  String get updateNotificationsDisabled =>
      'Naka-disable ang mga notification sa pag-update.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Mangyaring maghintay bago suriin muli.';

  @override
  String get latestUpdateAlreadyShown =>
      'Ang pinakabagong update ay naipakita na.';

  @override
  String get updateAvailable => 'Available ang update.';

  @override
  String updateAvailableVersion(String version) {
    return 'May available na update: v$version';
  }

  @override
  String get updateNotifications => 'I-update ang Mga Notification';

  @override
  String get showWhenUpdatesAvailable =>
      'Ipakita kapag available ang mga update';

  @override
  String updateAvailableTitle(String version) {
    return 'Available na ang v$version';
  }

  @override
  String get readReleaseNotes => 'Basahin ang Mga Tala sa Paglabas';

  @override
  String get downloadingUpdate => 'Dina-download ang update...';

  @override
  String get updateDownloadFailed =>
      'Nabigo ang pag-download sa pag-update. Pakisubukang muli.';

  @override
  String get openReleasesPage => 'Buksan ang Pahina ng Mga Pagpapalabas';

  @override
  String get navigation => 'Pag-navigate';

  @override
  String get watchedIndicatorsBackdrops =>
      'Mga napanood na indicator, backdrop';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Kulay ng focus, mga napanood na indicator, mga backdrop';

  @override
  String get navbarStyleToolbarAppearance =>
      'Estilo ng Navbar, mga pindutan ng toolbar, hitsura';

  @override
  String get featuredContentAppearance => 'Itinatampok na nilalaman, hitsura';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limitasyon ng image cache';

  @override
  String get clearImageCache => 'I-clear ang image cache';

  @override
  String get imageCacheCleared => 'Na-clear ang image cache';

  @override
  String get clear => 'I-clear';

  @override
  String get browse => 'Mag-browse';

  @override
  String get noResults => 'Walang resulta';

  @override
  String get seerrAvailableStatus => 'Available';

  @override
  String get seerrRequestedStatus => 'Hiniling';

  @override
  String get seerrDownloading => 'Nagda-download';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Nagda-download · $done / $total';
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
    return 'Nagda-download · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Nag-i-import';

  @override
  String get seerrWaitingForImport =>
      'Na-download na, naghihintay ng pag-import';

  @override
  String get seerrDownloadStalled => 'Natigil';

  @override
  String get seerrDownloadFailed => 'Nabigo ang pag-download';

  @override
  String get seerrImportBlocked => 'Hinarang ang pag-import';

  @override
  String get seerrNotFoundYet => 'Hindi pa mahanap';

  @override
  String get seerrSearchingIndexers => 'Naghahanap sa mga indexer';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Hindi pa nahanap · hinanap $when';
  }

  @override
  String get seerrNotAvailableYet => 'Hindi pa available';

  @override
  String seerrAvailableOn(String date) {
    return 'Available sa $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Susunod na episode sa $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Kumuha ng ibang release';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return 'Tatanggalin ng $service ang $release sa download client, iba-block ito para hindi na ulit makuha, at maghahanap ng ibang release.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Tinanggal na. Naghahanap na ang $service ng ibang release.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Hindi matanggal ang download';

  @override
  String itemsCount(int count) {
    return '$count na Item';
  }

  @override
  String get seerrSettings => 'Mga Setting ng Seerr';

  @override
  String get requestMore => 'Humiling ng Higit Pa';

  @override
  String get requestMore4k => 'Mag-request pa ng 4K';

  @override
  String get request => 'Kahilingan';

  @override
  String get request4k => 'Mag-request ng 4K';

  @override
  String get requested4k => 'Nai-request na ang 4K';

  @override
  String get cancelRequest => 'Kanselahin ang Kahilingan';

  @override
  String get cancelRequest4k => 'Kanselahin ang 4K Request';

  @override
  String get playInMoonfin => 'Maglaro sa Moonfin';

  @override
  String get requestedByLabel => 'Ni-request ni';

  @override
  String requestedByName(String name) {
    return 'Hiniling ni $name';
  }

  @override
  String get manageRequests => 'Pamahalaan ang mga Request';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'Nasa Listahan ng Panonoorin';

  @override
  String get approve => 'Aprubahan';

  @override
  String get declineAction => 'Tanggihan';

  @override
  String get similar => 'Katulad';

  @override
  String get recommendations => 'Mga rekomendasyon';

  @override
  String cancelRequestForTitle(String title) {
    return 'Kanselahin ang request para sa \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Kanselahin ang $count na request para sa \"$title\"?';
  }

  @override
  String get keep => 'Panatilihin';

  @override
  String get removeRequest => 'Tanggalin ang Request';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Buburahin ang nabigo mong request para sa \"$title\". Maaari mo itong i-request ulit mamaya.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Hindi natanggal ang request. Sinubukan itong muli, o dumating na ang bahagi nito.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Buburahin ang nabigong request para sa \"$title\" ni $name. Maaari nila itong i-request ulit mamaya.';
  }

  @override
  String get removeFailedRequestError =>
      'Hindi matanggal ang request. Subukan muli.';

  @override
  String get itemNotFoundInLibrary =>
      'Hindi nakita ang item sa iyong Moonfin library';

  @override
  String get errorSearchingLibrary => 'Error sa paghahanap sa library';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Kita: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Mag-request ng $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Mag-request ng 4K na $type';
  }

  @override
  String get submitRequest => 'Isumite ang Kahilingan';

  @override
  String get allSeasons => 'Lahat ng Panahon';

  @override
  String get seerrSeriesContinuing =>
      'Nagpapatuloy ang Serye · Puwedeng I-request ang mga Susunod na Season';

  @override
  String get seerrSeriesMatchDescription =>
      'Hindi namin awtomatikong naitugma ang seryeng ito. Piliin ang tama sa ibaba.';

  @override
  String get seerrSeriesNoMatch =>
      'Hindi kami nakahanap ng tugma para sa seryeng ito, kaya hindi ito maaaring i-request.';

  @override
  String get seerrSeriesMatchFailed =>
      'Hindi nakahanap ng tugma ang Sonarr para sa seryeng ito, o hindi ito maabot. Subukan muli, o tingnan ang serye sa Seerr.';

  @override
  String get advancedOptions => 'Mga Advanced na Opsyon';

  @override
  String get noServiceServersConfigured =>
      'Walang mga server ng serbisyo na na-configure';

  @override
  String get server => 'server';

  @override
  String get qualityProfile => 'Profile ng Kalidad';

  @override
  String get rootFolder => 'Root Folder';

  @override
  String get showMore => 'Ipakita ang Higit Pa';

  @override
  String get appearances => 'Mga appearance';

  @override
  String get crewSection => 'Crew';

  @override
  String get noRequests => 'Walang mga kahilingan';

  @override
  String get pendingStatus => 'Nakabinbin';

  @override
  String get declinedStatus => 'Tinanggihan';

  @override
  String get partiallyAvailable => 'Bahagyang Magagamit';

  @override
  String get downloadingStatus => 'Nagda-download';

  @override
  String get approvedStatus => 'Naaprubahan';

  @override
  String get notRequestedStatus => 'Hindi Hiniling';

  @override
  String get blocklistedStatus => 'Naka-blocklist';

  @override
  String get deletedStatus => 'Tinanggal';

  @override
  String get failedStatus => 'Nabigo';

  @override
  String get processingStatus => 'Pinoproseso';

  @override
  String modifiedByName(String name) {
    return 'Binago ni $name';
  }

  @override
  String get completedStatus => 'Nakumpleto';

  @override
  String get requestErrorDuplicate => 'Na-request na ang title na ito';

  @override
  String get requestErrorQuota => 'Naabot na ang limitasyon ng request';

  @override
  String get requestErrorBlocklisted => 'Naka-blocklist ang title na ito';

  @override
  String get requestErrorNoSeasons =>
      'Wala nang natitirang season na i-request';

  @override
  String get requestErrorPermission =>
      'Wala kang pahintulot na gawin ang request na ito';

  @override
  String get seerrRequestsTitle => 'Mga Request';

  @override
  String get seerrIssuesTitle => 'Mga Issue';

  @override
  String get sortNewest => 'Pinakabago';

  @override
  String get sortLastModified => 'Huling Binago';

  @override
  String get noIssues => 'Walang issue';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining sa $limit na movie request ang natitira';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining sa $limit na season request ang natitira';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Bahagi ng $name';
  }

  @override
  String get viewCollection => 'Tingnan ang Collection';

  @override
  String get requestCollection => 'I-request ang Collection';

  @override
  String requestMoviesCount(int count) {
    return 'Mag-request ng $count na pelikula';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Nire-request ang $current sa $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Na-request ang $count na pelikula';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Na-request ang $ok sa $total na pelikula';
  }

  @override
  String get reportIssue => 'Mag-ulat ng Issue';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get issueTypeMetadata => 'Mga detalye o artwork';

  @override
  String get issueTypeVersion => 'Maling bersyon o edisyon';

  @override
  String get issueDetailsOptional => 'Mga detalye (opsyonal)';

  @override
  String get issueDetailsRequiredHint =>
      'Ilarawan ang isyu para iulat ito sa ilalim ng Iba pa.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Gumamit ng $max character o mas kaunti.';
  }

  @override
  String get issueReportPrivate =>
      'Ikaw at ang mga admin lang ang makakakita ng ulat mo.';

  @override
  String get issueReportSharedWithTracker =>
      'Ikaw at ang mga admin lang ang makakakita ng ulat mo sa Silo. Ipinapadala rin ito, kasama ang pangalan mo, sa issue tracker na ginagamit ng mga admin.';

  @override
  String get issueReported => 'Naiulat na ang isyu';

  @override
  String get issueStatusDismissed => 'Isinantabi';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ulat',
      one: '$count ulat',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Iniulat ni $name at ng $count pa';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Ipinapadala rin ang mga komento sa issue tracker na ginagamit ng mga admin ng server mo.';

  @override
  String get withdrawIssueAction => 'Bawiin ang issue';

  @override
  String get withdrawIssueConfirm =>
      'Bawiin ang issue na ito? Buburahin ang iyong report at mga komento.';

  @override
  String get deleteSiloIssueConfirm =>
      'Burahin ang issue na ito? Buburahin ang mga report at timeline nito. Mananatili ang anumang kopya sa issue tracker.';

  @override
  String get issueReportDisabled => 'Naka-off ang mga isyu sa server na ito.';

  @override
  String get issueReportUnavailable =>
      'Hindi na available sa iyo ang pamagat na ito.';

  @override
  String get issueReportQuota =>
      'Masyado nang marami ang mga bukas mong isyu. Makakapag-ulat ka ulit kapag naayos na ang iba.';

  @override
  String get issueReportLater =>
      'Hindi ka na makapag-uulat ng mga isyu sa ngayon. Subukan ulit mamaya.';

  @override
  String get issueReportFailed => 'Hindi maiulat ang isyung ito. Subukan ulit.';

  @override
  String get issueActionFailed =>
      'Hindi ma-update ang isyung ito. Subukan ulit.';

  @override
  String get whatsWrong => 'Ano ang mali?';

  @override
  String get allEpisodes => 'Lahat ng Episode';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Bukas';

  @override
  String get resolvedStatus => 'Naresolba';

  @override
  String get resolveAction => 'Iresolba';

  @override
  String get reopenAction => 'Buksang muli';

  @override
  String reportedByName(String name) {
    return 'Iniulat ni $name';
  }

  @override
  String commentsCount(int count) {
    return '$count na komento';
  }

  @override
  String get addComment => 'Magdagdag ng komento';

  @override
  String get deleteIssueConfirm => 'Tanggalin ang issue na ito?';

  @override
  String get submitReport => 'Isumite ang Ulat';

  @override
  String get tmdbScore => 'TMDB Score';

  @override
  String get releaseDateLabel => 'Petsa ng Paglabas';

  @override
  String get firstAirDateLabel => 'Unang Air Date';

  @override
  String get revenueLabel => 'Kita';

  @override
  String get runtimeLabel => 'Runtime';

  @override
  String get budgetLabel => 'Badyet';

  @override
  String get originalLanguageLabel => 'Orihinal na Wika';

  @override
  String get seasonsLabel => 'Mga season';

  @override
  String get episodesLabel => 'Mga episode';

  @override
  String get access => 'Access';

  @override
  String get add => 'Idagdag';

  @override
  String get address => 'Address';

  @override
  String get analytics => 'Analytics';

  @override
  String get catalog => 'Catalog';

  @override
  String get content => 'Nilalaman';

  @override
  String get copy => 'Kopyahin';

  @override
  String get create => 'Lumikha';

  @override
  String get disable => 'Huwag paganahin';

  @override
  String get done => 'Tapos na';

  @override
  String get edit => 'I-edit';

  @override
  String get encoding => 'Encoding';

  @override
  String get error => 'Error';

  @override
  String get forward => 'I-forward';

  @override
  String get general => 'Pangkalahatan';

  @override
  String get go => 'Pumunta ka';

  @override
  String get install => 'I-install';

  @override
  String get installed => 'Naka-install';

  @override
  String get interval => 'Pagitan';

  @override
  String get name => 'Pangalan';

  @override
  String get networking => 'Networking';

  @override
  String get next => 'Susunod';

  @override
  String get path => 'Daan';

  @override
  String get paused => 'Naka-pause';

  @override
  String get permissions => 'Mga Pahintulot';

  @override
  String get processing => 'Pinoproseso';

  @override
  String get profile => 'Profile';

  @override
  String get provider => 'Provider';

  @override
  String get refresh => 'I-refresh';

  @override
  String get remote => 'Remote';

  @override
  String get rename => 'Palitan ang pangalan';

  @override
  String get revoke => 'Bawiin';

  @override
  String get role => 'Tungkulin';

  @override
  String get root => 'ugat';

  @override
  String get run => 'Takbo';

  @override
  String get search => 'Maghanap';

  @override
  String get select => 'Pumili';

  @override
  String get send => 'Ipadala';

  @override
  String get sessions => 'Mga session';

  @override
  String get set => 'Itakda';

  @override
  String get status => 'Katayuan';

  @override
  String get stop => 'Ihinto';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Oras';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'I-uninstall';

  @override
  String get up => 'pataas';

  @override
  String get update => 'Update';

  @override
  String get upload => 'Mag-upload';

  @override
  String get unmute => 'I-unmute';

  @override
  String get mute => 'I-mute';

  @override
  String get branding => 'Pagba-brand';

  @override
  String get adminDrawerDashboard => 'Dashboard';

  @override
  String get adminDrawerAnalytics => 'Analytics';

  @override
  String get adminDrawerSettings => 'Mga setting';

  @override
  String get adminDrawerBranding => 'Pagba-brand';

  @override
  String get adminDrawerUsers => 'Mga gumagamit';

  @override
  String get adminDrawerLibraries => 'Mga library';

  @override
  String get adminDrawerDisplay => 'Display';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Mga Setting ng NFO';

  @override
  String get adminDrawerTranscoding => 'Transcoding';

  @override
  String get adminDrawerResume => 'Resume';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Mga device';

  @override
  String get adminDrawerActivity => 'Aktibidad';

  @override
  String get adminDrawerNetworking => 'Networking';

  @override
  String get adminDrawerApiKeys => 'Mga API Key';

  @override
  String get adminDrawerBackups => 'Mga backup';

  @override
  String get adminDrawerLogs => 'Mga log';

  @override
  String get adminDrawerScheduledTasks => 'Mga Naka-iskedyul na Gawain';

  @override
  String get adminDrawerPlugins => 'Mga Plugin';

  @override
  String get adminDrawerRepositories => 'Mga repositoryo';

  @override
  String get adminDrawerLiveTv => 'Live na TV';

  @override
  String get adminExitTooltip => 'Lumabas sa Admin';

  @override
  String get adminPremiereNoteLiveTv =>
      'Kailangan ng Live TV ang Emby Premiere. Kung wala ito, hindi mag-i-import ng mga channel o magre-record ng anuman ang server.';

  @override
  String get adminPremiereNoteBackups =>
      'Kailangan ng Backup & Restore ang Emby Premiere kapag natapos na ang trial nito.';

  @override
  String get adminGeneralRunAtStartup => 'Patakbuhin ang server sa pagsisimula';

  @override
  String get adminGeneralLaunchWebApp =>
      'Buksan ang web app sa browser kapag nagsimula ang server';

  @override
  String get adminGeneralBannerText => 'Text ng banner sa Home screen';

  @override
  String get adminGeneralBannerTextHelp =>
      'Ipinapakita sa bawat user sa kanilang home screen';

  @override
  String get adminGeneralSectionMaintenance => 'Maintenance mode';

  @override
  String get adminGeneralMaintenanceMode =>
      'Ilagay ang server sa maintenance mode';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Makikita lang ng mga user ang mensahe ng maintenance.';

  @override
  String get adminGeneralMaintenanceMessage => 'Mensahe ng maintenance';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Iwanang blangko para sa pangkalahatang mensahe sa wika ng bawat user.';

  @override
  String get adminGeneralSectionUpdates => 'Mga awtomatikong update';

  @override
  String get adminGeneralAutoUpdate => 'Awtomatikong i-update ang server';

  @override
  String get adminGeneralAutoRestart =>
      'Awtomatikong mag-restart para ilapat ang mga update';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Magre-restart lang ang server kapag walang aktibong user.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Pagkatapos ng event ng system ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Kailangan ng Emby Premiere pagkatapos ng 14 araw na libreng trial';

  @override
  String get adminEmbyBackupsHelp =>
      'Nagba-back up ang Emby gamit ang plugin nitong Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Hindi naka-install ang plugin na Backup & Restore. I-install ito mula sa catalog ng plugin para mai-back up ang server na ito.';

  @override
  String get adminEmbyBackupNow => 'Mag-back up ngayon';

  @override
  String get adminEmbyFullBackup => 'Buong backup';

  @override
  String get adminEmbyLightBackups => 'Mga backup ng database';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'I-restore ang $name? Papalitan nito ang mga library, setting, user, at password ng server na ito, at magsa-shut down ang server kapag tapos na. Maaaring kailanganin mong simulan itong muli nang mag-isa.';
  }

  @override
  String get adminEmbyRestoreServerId => 'I-restore ang ID ng server';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'I-off ito kapag ni-restore mo ang parehong backup sa higit sa isang server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Tapos na ang pag-restore at nagsa-shut down na ang server. Simulan itong muli kung hindi ito mag-restart nang kusa.';

  @override
  String get adminHiddenRemotely =>
      'Itago sa mga screen ng pag-login kapag nakakonekta nang malayuan';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Itago sa mga screen ng pag-login sa mga device kung saan hindi pa sila nakapag-sign in';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Nililimitahan kung ilang video ang puwedeng i-play ng user na ito nang sabay-sabay.';

  @override
  String get adminUnlimited => 'Walang limitasyon';

  @override
  String get adminAutoRemoteQuality => 'Awtomatikong Kalidad sa Remote (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Ginagamit sa remote kapag naka-Auto ang kalidad ng player. Iwang blangko para matukoy ito.';

  @override
  String get adminAllowCameraUpload => 'Payagan ang Pag-upload mula sa Camera';

  @override
  String get adminAllowSubtitleDownloading =>
      'Payagan ang Pag-download ng Subtitle';

  @override
  String get adminAllowMediaConversion => 'Payagan ang Pag-convert ng Media';

  @override
  String get adminAllowSyncTranscoding =>
      'Payagan ang mga Download na Kailangan ng Transcode';

  @override
  String get adminAllowSharingPersonalItems =>
      'Payagan ang Pagbabahagi ng mga Playlist sa Ibang User';

  @override
  String get adminAllowPreferenceAccess =>
      'Payagan ang Pagpapalit ng Sariling Password at Larawan ng Profile';

  @override
  String get adminTagMode => 'Mode ng Tag';

  @override
  String get adminEmbyConnect => 'Emby Kumonekta';

  @override
  String get adminEmbyConnectUser => 'Username o Email sa Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Nagbibigay-daan sa user na ito na mag-sign in mula sa anumang Emby app nang hindi alam ang address ng server.';

  @override
  String get adminEmbyConnectLink => 'I-link';

  @override
  String get adminEmbyConnectUnlink => 'I-unlink';

  @override
  String get adminEmbyConnectLinked => 'Naka-link sa Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Naipadala na ang imbitasyon. Mali-link ito kapag tinanggap na nila.';

  @override
  String get adminEmbyConnectUnlinked => 'Tinanggal ang link sa Emby Connect';

  @override
  String get adminEmbyConnectNotFound =>
      'Walang account sa Emby Connect na may ganyang username o email.';

  @override
  String get adminLibImportPlaylists => 'I-import ang mga File ng Playlist';

  @override
  String get adminLibExcludeFromSearch => 'Ibukod sa Pangkalahatang Paghahanap';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'I-download lang ang mga Forced Subtitle';

  @override
  String get adminLibImportCollections =>
      'I-import ang mga Koleksyon mula sa mga Metadata Downloader';

  @override
  String get adminLibThumbnailInterval => 'Agwat ng Preview Thumbnail';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Bawat $count segundo';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Sa mga Marker ng Chapter';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'I-save ang mga Preview Thumbnail sa mga Folder ng Media';

  @override
  String get adminLibrarySectionMarkers => 'Mga Marker ng Intro';

  @override
  String get adminLibIntroDetection => 'Tukuyin ang mga Intro';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Tukuyin ang mga Intro habang Ini-scan ang Library';

  @override
  String get adminProviderEmbyGuide => 'Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Pumili ng lineup. Kung walang nakalista, suriin ang postal code. Kailangan ng Emby Premiere para sa mga lineup.';

  @override
  String get adminLiveTvWakeServer =>
      'Gisingin ang Server para sa mga Recording';

  @override
  String get adminDrawerLiveTvChannels => 'Mga Channel ng Live TV';

  @override
  String get adminPageDescLiveTvChannels =>
      'I-on at i-off ang mga channel at itakda ang pagkakasunod-sunod ng mga ito';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Wala pang mga channel. Lalabas ang mga ito rito kapag naka-set up na ang tuner at na-import na ng server ang mga channel nito.';

  @override
  String get adminTranscodingHwaAdvanced => 'Advanced';

  @override
  String get adminTranscodingHwaHelp =>
      'Sa Advanced, puwede kang pumili at mag-ayos ng pagkakasunod-sunod ng mga hardware codec.';

  @override
  String get adminTranscodingHwDecoders => 'Mga Gustong Hardware Decoder';

  @override
  String get adminTranscodingHwEncoders => 'Mga Gustong Hardware Encoder';

  @override
  String get adminTranscodingTempPathHelp =>
      'Kung saan iniimbak ng transcoder ang mga pansamantalang file nito. Iwang blangko para gamitin ang data folder ng server.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Pinababagal ang pag-transcode kapag sapat na ang naka-buffer para mabawasan ang paggamit ng CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Pinatataas ang volume kapag naka-downmix ang audio. Pinananatili ng 1 ang orihinal na volume.';

  @override
  String get adminTranscodingFontExtraction =>
      'Payagan ang Pagkuha ng Font habang Nagpe-play';

  @override
  String get adminTranscodingMaxResolution =>
      'Pinakamataas na Resolusyon ng Transcode';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Limitasyon sa bawat transcode, anuman ang kalidad na hilingin ng app.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tone Mapping sa mga Software Transcode';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tone Mapping sa mga Hardware Transcode';

  @override
  String get adminTranscodingToneMapHelp =>
      'Pinipigilang maging madilim at maputla ang HDR video kapag tina-transcode.';

  @override
  String get adminNetworkingLocalAddress => 'Lokal na IP Address';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Lokal na address na ibinibigay ng server sa mga app. Iwang blangko para awtomatiko itong matukoy.';

  @override
  String get adminNetworkingBehindProxy =>
      'Pinamamahalaan ng reverse proxy ang HTTPS';

  @override
  String get adminNetworkingExternalDomain => 'Panlabas na Domain';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domain o pangalan ng dynamic DNS para sa mga remote na koneksyon, nang walang protocol o port. Kailangan ito para sa custom na certificate.';

  @override
  String get adminNetworkingUpnp => 'Paganahin ang Awtomatikong Port Mapping';

  @override
  String get adminNetworkingUpnpHelp =>
      'Sinusubukang i-map ang pampublikong port sa lokal na port gamit ang UPnP. Hindi ito sinusuportahan ng ilang router.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Basahin ang mga Proxy Header para sa mga Address ng Client';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Gumagamit ng mga header tulad ng X-Forwarded-For para mahanap ang address ng bawat client. I-on lang ito kung nasa likod ng reverse proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Kapag mga remote na address lang ang laman';

  @override
  String get adminNetworkingIpv4Only =>
      'Gamitin ang IPv4 para sa mga Papalabas na Request';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Para kapag hindi maabot ang mga metadata provider at iba pang serbisyo sa IPv6.';

  @override
  String get adminOnePerLine => 'Isa bawat linya';

  @override
  String get adminStreamingStreamLimit =>
      'Pinakamaraming Sabay-sabay na Video Stream';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Kung ilang video ang puwedeng mag-play nang sabay-sabay sa buong server. Walang limitasyon kapag 0.';

  @override
  String get adminSyncJobsConversions => 'Mga Gawain sa Pag-convert';

  @override
  String get adminSyncJobsDownloads => 'Mga Gawain sa Pag-download';

  @override
  String get adminSyncJobsEmpty => 'Walang gawain';

  @override
  String get adminSyncJobCancel => 'Kanselahin ang Gawain';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Kanselahin ang $name at tanggalin ito sa listahan?';
  }

  @override
  String get adminSyncJobConverting => 'Nagko-convert';

  @override
  String get adminSyncJobReady => 'Handa nang ilipat';

  @override
  String get adminSyncJobTransferring => 'Inililipat';

  @override
  String get adminSyncJobCompletedWithError => 'Nakumpleto na may mga error';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Database';

  @override
  String get adminPageDescDatabase => 'Laki at Pagpapanatili ng Cache';

  @override
  String get adminDatabaseWarning =>
      'Mga advanced na opsyon ito. Iwan sa default maliban kung may dahilan kang baguhin.';

  @override
  String get adminDatabaseCacheSize => 'Laki ng Cache ng Database (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Kung gaano kalaking bahagi ng bawat database file ang pinananatili ng server sa memory. Maaaring bumilis ang server kung mas malaki ito. Magkakabisa pagkatapos mag-restart.';

  @override
  String get adminDatabaseOptimize =>
      'I-optimize ang Database kapag Nag-shut Down ang Server';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Karaniwang wala itong ginagawa, pero paminsan-minsan ay nagsasagawa ito ng pagsusuri na nakatutulong sa mga query ng server. Puwedeng mas tumagal ang pag-shut down.';

  @override
  String get adminDatabaseAnalysisLimit => 'Limitasyon ng Row sa Pagsusuri';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Tinatayang bilang ng mga row ng bawat index na binabasa ng hakbang sa pag-optimize. Mas epektibo ang mas maraming row pero puwedeng pabagalin nito ang pag-shut down.';

  @override
  String get adminDatabaseVacuum =>
      'I-vacuum ang Database sa Susunod na Pag-start';

  @override
  String get adminDatabaseVacuumHelp =>
      'Binubuong muli ang database file para pinakamaliit na espasyo lang ang sakupin nito, na nakatutulong sa performance. Hindi magagamit ang server habang tumatakbo ito at walang ipinapakitang progreso, kaya huwag itong sapilitang isara. Kusa itong mag-o-off pagkatapos ng pag-start na iyon.';

  @override
  String get adminDrawerCinemaIntros => 'Cinema Intros';

  @override
  String get adminPageDescCinemaIntros => 'Mga trailer at intro bago mag-play';

  @override
  String get adminCinemaIntrosPlayBefore => 'I-play ang mga Intro bago ang';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Isama ang mga Trailer mula sa mga Bago at Paparating na Pelikula';

  @override
  String get adminCinemaIntrosOlder =>
      'Isama ang mga Trailer mula sa mga Lumang Pelikula';

  @override
  String get adminCinemaIntrosLibrary =>
      'Isama ang mga Trailer mula sa mga Pelikula sa mga Library Ko';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Kailangang may naka-set up na lokal na trailer.';

  @override
  String get adminCinemaIntrosCount => 'Bilang ng mga Trailer na Ipe-play';

  @override
  String get adminCinemaIntrosParental => 'Smart na Kontrol ng Magulang';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Mga trailer lang na may kapareho o mas mababang rating kaysa sa pinanonood ang pipiliin.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'I-play lang ang mga Intro bago ang Hindi pa Napanood na Content';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'I-play lang ang mga Trailer na Katulad ng Pinanonood';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Batay sa magkaparehong genre, tag, studio at iba pa.';

  @override
  String get adminCinemaIntrosCustom => 'Mga Custom na Intro';

  @override
  String get adminCinemaIntrosCustomPath => 'Folder ng mga Custom na Intro';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Folder ng mga video. Isa ang pipiliin nang random at ipe-play pagkatapos ng mga trailer.';

  @override
  String get adminCinemaIntrosCodecPath => 'Folder ng mga Codec Intro';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Folder ng mga video. Kapag tumutugma ang pangalan ng file ng isang video sa video codec, audio codec, audio profile o tag, ipe-play ito bago ang pangunahing palabas.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To at ang DLNA Server';

  @override
  String get adminDlnaPlayTo => 'Paganahin ang DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Mahahanap ng Emby ang mga device sa network mo at makokontrol ang mga ito nang malayuan.';

  @override
  String get adminDlnaServer => 'Paganahin ang DLNA Server';

  @override
  String get adminDlnaServerHelp =>
      'Nagbibigay-daan sa server na mag-stream ng media sa mga DLNA device.';

  @override
  String get adminDlnaDefaultUser => 'Default na User';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kung kaninong mga library ang makikita ng mga nakakonektang device. Puwede itong i-override ng profile ng device.';

  @override
  String get adminDlnaDebugLog => 'Paganahin ang DLNA Debug Logging';

  @override
  String get adminDlnaDebugLogHelp =>
      'Gumagawa ng malalaking log file. I-on lang ito habang nagto-troubleshoot.';

  @override
  String get adminDrawerCameraUpload => 'Pag-upload mula sa Camera';

  @override
  String get adminPageDescCameraUpload =>
      'Kung saan sine-save ang mga larawan mula sa mga telepono';

  @override
  String get adminCameraUploadPath => 'Folder ng Pag-upload mula sa Camera';

  @override
  String get adminCameraUploadPathHelp =>
      'Iwang blangko para gamitin ang default na folder. Kailangan ding idagdag bilang library ang custom na folder.';

  @override
  String get adminCameraUploadSubfolders =>
      'Gumawa ng Subfolder para sa Bawat Device';

  @override
  String get adminDrawerConversions => 'Mga Conversion';

  @override
  String get adminPageDescConversions => 'Na-convert na media at mga download';

  @override
  String get adminConversionsTempPath => 'Folder ng Pansamantalang File';

  @override
  String get adminConversionsTempPathHelp =>
      'Kung saan itinatabi ang media habang kino-convert.';

  @override
  String get adminConversionsFullSpeed => 'Mag-convert sa Buong Bilis';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Mabagal na pinatatakbo ang mga conversion bilang default para mapanatiling mababa ang load.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Status ng lisensya at key';

  @override
  String get adminPremiereActive => 'Aktibo ang Premiere sa server na ito.';

  @override
  String get adminPremiereInactive => 'Walang Premiere key ang server na ito.';

  @override
  String get adminPremiereKeyInvalid =>
      'May nakatakdang key pero hindi ito aktibo. Maaaring mali ang pagka-type o nag-expire na ito.';

  @override
  String get adminPremiereCurrentKey => 'Kasalukuyang key';

  @override
  String get adminPremiereNewKey => 'Bagong key';

  @override
  String get adminPremiereNewKeyHint =>
      'I-paste ang key mula sa iyong email ng Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'I-save ang key';

  @override
  String get adminPremiereRemoveKey => 'Tanggalin ang key';

  @override
  String get adminPremiereKeyRejected =>
      'Na-save ng Emby ang key pero hindi ito tinanggap.';

  @override
  String get adminPremiereLoadFailed => 'Hindi ma-load ang status ng Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Kailangan ng Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Kailangan nito ng aktibong subscription sa Emby Premiere sa server.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Kailangan nito ng aktibong subscription sa Emby Premiere. Pinapanatili ng Emby ang setting pero hindi ito gagamitin hanggang sa maging aktibo ang Premiere.';

  @override
  String get embyPremiereLearnMore => 'Alamin pa';

  @override
  String get embyPremiereSaveAnyway => 'I-save pa rin';

  @override
  String get embyPremiereEnterKey => 'Ilagay ang key';

  @override
  String get adminPremiereNote =>
      'Kailangan ng Emby Premiere. Pinapanatili ng server ang setting na ito pero hindi ito gagamitin hanggang sa maging aktibo ang Premiere.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID ng $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Tao';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Artist ng Album';

  @override
  String get adminExternalIdTypeOtherArtist => 'Ibang Artist';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Release Group';

  @override
  String get adminExternalIdTypeBook => 'Aklat';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Maaaring hindi maging stable ang hardware acceleration sa ilang system. Panatilihing updated ang operating system at mga video driver, at ibalik ito sa Wala kung huminto sa pag-play ang video.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Nalalapat sa bagong nilalaman ang mga pagbabago sa mga setting ng metadata. Para i-update ang kasalukuyang nilalaman, i-refresh ito mula sa page ng detalye nito o i-refresh ang library.';

  @override
  String get adminLibFetcherSettings => 'Mga setting ng fetcher';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Mga opsyon sa larawan para sa $type';
  }

  @override
  String get adminLibFetchImages => 'Kumuha ng mga larawan';

  @override
  String get adminLibMaxBackdrops =>
      'Pinakamataas na bilang ng mga backdrop bawat item';

  @override
  String get adminLibMinBackdropWidth =>
      'Pinakamababang lapad ng pag-download ng backdrop';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Box';

  @override
  String get adminImageTypeBoxRear => 'Box (likod)';

  @override
  String get adminImageTypeDisc => 'Disc';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Mga detalye ng media';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'hal. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Orihinal na wika';

  @override
  String get adminMetadataFieldDateAdded => 'Petsa ng pagdagdag';

  @override
  String get adminMetadataFieldArtists => 'Mga artist';

  @override
  String get adminMetadataFieldAlbumArtists => 'Mga artist ng album';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Pangalan ng serye';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Numero ng episode';

  @override
  String get adminMetadataFieldSeasonNumber => 'Numero ng season';

  @override
  String get adminMetadataFieldTrackNumber => 'Numero ng track';

  @override
  String get adminMetadataFieldDiscNumber => 'Numero ng disc';

  @override
  String get adminMetadataFieldAirTime => 'Oras ng pagpapalabas';

  @override
  String get adminMetadataFieldRuntime => 'Tagal sa minuto';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Lugar ng kapanganakan';

  @override
  String get adminMetadataFieldBirthDate => 'Petsa ng kapanganakan';

  @override
  String get adminMetadataFieldBirthYear => 'Taon ng kapanganakan';

  @override
  String get adminMetadataFieldDeathDate => 'Petsa ng pagpanaw';

  @override
  String get adminMetadataFieldAspectRatio => 'Orihinal na aspect ratio';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Ipapalabas bago ang season';

  @override
  String get adminMetadataFieldAirsAfterSeason =>
      'Ipapalabas pagkatapos ng season';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Ipapalabas bago ang episode';

  @override
  String get adminMetadataNamesHelp =>
      'Paghiwalayin ng semicolon ang maraming pangalan.';

  @override
  String get adminMetadataSectionRatings => 'Mga rating';

  @override
  String get adminMetadataItemLocked =>
      'Naka-lock ang metadata ng item na ito. I-unlock ito bago mo ito tukuyin.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Maglagay ng pangalan o panlabas na ID.';

  @override
  String get adminLibMetadataReaders => 'Mga reader ng metadata';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Mga provider ng katulad na item: $type';
  }

  @override
  String get adminLibMediaSegmentProviders =>
      'Mga provider ng segment ng media';

  @override
  String get adminLibEnableLibrary => 'I-enable ang library';

  @override
  String get adminLibEnableLibraryHelp =>
      'Kapag na-disable ang library, itatago ito sa lahat ng view ng user.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'I-save ang lyrics sa mga folder ng media';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Gumamit ng custom na tag delimiter';

  @override
  String get adminLibCustomTagDelimiters => 'Custom na tag delimiter';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Mga karakter na ituturing na delimiter para paghiwalayin ang mga tag.';

  @override
  String get adminLibDelimiterWhitelist => 'Whitelist ng delimiter';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Mga item na hindi isasama sa paghahati ng tag, isa bawat linya.';

  @override
  String get adminLibDownloadLanguages => 'Mga wikang ida-download';

  @override
  String get adminLibraryFolderRequired =>
      'Magdagdag ng kahit isang folder sa library na ito.';

  @override
  String get adminRenameLibraryWarning =>
      'Mawawala ang lahat ng metadata kapag pinalitan ang pangalan ng library. Magpatuloy nang may pag-iingat.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Tanggalin ang library na \"$name\"? Hindi buburahin ang mga file sa disk.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Tatanggalin sa library ang mga lokasyon ng media na ito:';

  @override
  String get adminRefreshMode => 'Mode ng pag-refresh';

  @override
  String get adminRefreshModeScan =>
      'Mag-scan ng mga bago at na-update na file';

  @override
  String get adminRefreshModeMissing => 'Maghanap ng nawawalang metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Palitan ang mga kasalukuyang larawan ng trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Nire-refresh ang metadata batay sa mga setting at serbisyo sa internet na naka-enable sa dashboard.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown sa $total';
  }

  @override
  String get adminLiveTvTabSources => 'Mga tuner at gabay';

  @override
  String get adminLiveTvTabRecordings => 'Mga recording';

  @override
  String get adminLiveTvAddTuner => 'Magdagdag ng tuner device';

  @override
  String get adminLiveTvEditTuner => 'I-edit ang tuner device';

  @override
  String get adminLiveTvTunerType => 'Uri ng tuner';

  @override
  String get adminLiveTvDetectDevices => 'I-detect ang aking mga device';

  @override
  String get adminLiveTvNoNewDevices => 'Walang nakitang bagong device';

  @override
  String get adminLiveTvDrmNote =>
      'Hindi ii-import ang mga channel na may DRM.';

  @override
  String get adminLiveTvTunerSaved => 'Na-save na ang tuner';

  @override
  String get adminLiveTvDeleteTuner => 'Burahin ang tuner device';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Sigurado ka bang gusto mong burahin ang tuner device na ito?';

  @override
  String get adminLiveTvDeleteProvider => 'Burahin ang provider ng gabay';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Sigurado ka bang gusto mong burahin ang provider ng gabay na ito?';

  @override
  String get adminLiveTvProviderSaved => 'Na-save na ang provider ng gabay';

  @override
  String get adminLiveTvAddProvider => 'Magdagdag ng provider';

  @override
  String get adminLiveTvRefreshGuide => 'I-refresh ang data ng gabay';

  @override
  String get adminLiveTvMapChannels => 'I-map ang mga channel';

  @override
  String get adminLiveTvNoTunerChannels => 'Walang nakitang channel ng tuner';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Isang path o URL patungo sa isang XMLTV file. Binabasa ito ng server at sinusuri para sa mga update. Ikaw ang may pananagutan sa paggawa at pag-update ng file.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Gumawa ng account sa $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Mag-sign In';

  @override
  String get adminLiveTvSdLineup => 'Lineup';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Pumili ng lineup. Kung walang nakalista, suriin ang iyong username, password, at postal code.';

  @override
  String get adminLiveTvGuideDays =>
      'Bilang ng araw ng data ng gabay na ida-download';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Sa mas maraming araw, makakapag-iskedyul ka para sa mas malalayong petsa at mas maraming listing ang makikita mo, pero mas matagal ang pag-download. Pumipili ng halaga ang Awtomatiko batay sa bilang ng mga channel.';

  @override
  String get adminLiveTvRecordingPath => 'Default na path ng recording';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Kung saan ise-save ang mga recording. Kung walang laman, gagamitin ang folder ng program data ng server.';

  @override
  String get adminLiveTvStartWhenPossible => 'Magsimula kapag posible';

  @override
  String get adminLiveTvStopWhenPossible => 'Huminto kapag posible';

  @override
  String get adminLiveTvMinutesBefore => 'minuto bago magsimula';

  @override
  String get adminLiveTvMinutesAfter => 'minuto pagkatapos';

  @override
  String get adminLiveTvSectionGuide => 'Data ng gabay';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Mga default na setting ng recording';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata ng recording';

  @override
  String adminUserLastActivity(String time) {
    return 'Huling aktibidad $time';
  }

  @override
  String get adminCurrentPassword => 'Kasalukuyang password';

  @override
  String get adminChannelAccess => 'Access sa channel';

  @override
  String get adminDeviceAccess => 'Access sa device';

  @override
  String get adminDeleteFromAllLibraries => 'Lahat ng library';

  @override
  String get adminUserDisabledBanner =>
      'Naka-disable ang user na ito. I-off ang Naka-disable sa ilalim ng Mga Pahintulot para makapag-sign in ulit siya.';

  @override
  String get adminNewPasswordEmpty =>
      'Hindi puwedeng walang laman ang bagong password';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Dapat mas maaga ang oras ng pagsisimula kaysa sa oras ng pagtatapos';

  @override
  String get adminDashboardAlerts => 'Mga Alerto';

  @override
  String get adminSessionGoHome => 'Pumunta sa home screen';

  @override
  String get adminPlayMethodRemux => 'Nagre-remux';

  @override
  String get adminPlayMethodDirectStream => 'Naka-direct stream';

  @override
  String get adminPlayMethodDirectPlay => 'Naka-direct play';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'Debug';

  @override
  String get adminLogLevelInformation => 'Impormasyon';

  @override
  String get adminLogLevelWarning => 'Babala';

  @override
  String get adminLogLevelError => 'Error';

  @override
  String get adminLogLevelCritical => 'Kritikal';

  @override
  String get adminLogLevelNone => 'Wala';

  @override
  String get adminActivityAllUsers => 'Lahat ng user';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Huling tumakbo $time, tumagal nang $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Nabigo';

  @override
  String get adminTaskResultCancelled => 'Nakansela';

  @override
  String get adminTaskResultAborted => 'Natigil dahil sa pagsara ng server';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Burahin ang trigger ng gawain';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Sigurado ka bang gusto mong burahin ang trigger ng gawaing ito?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Tuwing $minutes minuto';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Tuwing $hours oras';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuto';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours oras';
  }

  @override
  String get adminTimeLimitHours => 'Limitasyon sa tagal (oras)';

  @override
  String get adminTranscodingDecodingFor =>
      'Paganahin ang hardware decoding para sa';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Pinakamaraming thread na puwedeng gamitin ng isang transcode. Ang mas kaunting thread ay nakakabawas sa paggamit ng CPU pero maaaring maging masyadong mabagal para sa maayos na pag-play.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'Path ng FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Ang FFmpeg na ginagamit ng server. Nakatakda ito sa server, hindi rito.';

  @override
  String get adminTranscodingAudioSeek => 'Paraan ng pag-seek ng audio';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kung paano pinangangasiwaan ng server ang audio kapag nag-seek ka sa isang HLS stream.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'I-trim ang kinopyang audio';

  @override
  String get adminTranscodingTranscodeAudio => 'I-transcode ang audio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimum sa pagpapatuloy ng audiobook (minuto)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Ang mga audiobook na itinigil bago ang oras na ito ay ituturing na hindi pa napakinggan.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Natitirang minuto ng audiobook para ipagpatuloy';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Ituturing na napakinggan na ang mga audiobook na itinigil nang mas kaunti rito ang natitirang minuto.';

  @override
  String get adminBrandingSplashSection => 'Splash screen';

  @override
  String get adminBrandingSectionWebClient => 'Web client';

  @override
  String get adminBrandingSplashSizeHint =>
      'Dapat nasa 16x9 na aspect ratio ang mga custom na larawan at may minimum na sukat na 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Mga setting ng address ng server';

  @override
  String get adminNetworkingSectionHttps => 'Mga setting ng HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Mga setting ng remote access';

  @override
  String get adminNetworkingSectionIpProtocols => 'Mga protocol ng IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Pagtuklas ng network';

  @override
  String get adminNetworkingSectionFirewall =>
      'Mga setting ng firewall at proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Numero ng lokal na HTTP port';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Ang numero ng TCP port para sa HTTP server.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Tumanggap ng koneksyon sa HTTPS port. Kailangan ding magtakda ng wastong certificate para gumana ito.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Numero ng lokal na HTTPS port';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Ang numero ng TCP port para sa HTTPS server.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Nagdaragdag ng subdirectory sa URL ng server, halimbawa https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'I-bind sa lokal na network address';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Pinapalitan ang lokal na IP address ng HTTP server. Iwanang blangko para i-bind sa lahat ng address. Kailangang mag-restart kapag binago.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Mga IP address o entry na IP/netmask ng mga network na ituturing na lokal para sa limitasyon sa bandwidth at remote access. Iwanang blangko para ituring na lokal ang lahat ng RFC1918 address.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Mga IP address o host name ng mga proxy sa harap ng server na ito. Kailangan para mabasa ang mga X-Forwarded-For header. Kailangang mag-restart kapag binago.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Path ng custom na SSL certificate';

  @override
  String get adminNetworkingCertPathHelp =>
      'Path ng PKCS #12 file na may certificate at private key, para sa TLS sa custom na domain.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Ilagay ang password kung kailangan ito ng iyong certificate.';

  @override
  String get adminNetworkingAllowRemote =>
      'Payagan ang mga remote na koneksyon sa server na ito';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kapag naka-off, naka-block ang lahat ng remote na koneksyon.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Mga IP address o entry na IP/netmask ng mga remote na network. Iwanang blangko para payagan ang bawat remote na address.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Mode ng filter para sa remote na IP address';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Ang pampublikong port na naka-map sa lokal na HTTP port.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Ang pampublikong port na naka-map sa lokal na HTTPS port.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Paganahin ang awtomatikong pagtuklas';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Pinapayagan ang mga app na mahanap ang server na ito sa UDP port 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Gamitin ang parehong naka-publish na URI ng server para sa internal at external na access';

  @override
  String get adminNetworkingPublishedUri => 'Naka-publish na URI ng server';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Pinapalitan ang URI na ibinibigay ng server, batay sa interface o IP address ng client.';

  @override
  String get adminNetworkingInternalUri => 'Internal na URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Naka-publish na URI ng server para sa internal na access.';

  @override
  String get adminNetworkingExternalUri => 'External na URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Naka-publish na URI ng server para sa external na access.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Iba pang naka-publish na URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Mga URI para sa isang subnet o interface, na nakasulat bilang subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Gumawa at mag-restore ng mga snapshot ng iyong server. Puwedeng kasama rito ang database, metadata, mga subtitle, at mga larawan ng trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Depende sa laki ng iyong library, maaaring matagalan ang backup.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Tumatakbo ang mga nakaiskedyul na gawain';

  @override
  String get adminBackupTasksWarning =>
      'Itigil ang mga gawaing ito o hintaying matapos ang mga ito bago gumawa ng backup.';

  @override
  String get adminBackupArchiveNotFound =>
      'Hindi mahanap ng server ang backup archive na ito.';

  @override
  String get adminRestoreInProgress => 'Kasalukuyang nagre-restore';

  @override
  String get adminRestoreWaitingForServer =>
      'Naghihintay na bumalik ang server.';

  @override
  String get adminRestoreSucceeded => 'Tapos na ang pag-restore';

  @override
  String get adminLogWatch => 'Panoorin';

  @override
  String get adminLogStopWatching => 'Itigil ang panonood';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Kumpirmahin ang pag-install ng plugin';

  @override
  String get adminPluginInstallDisclaimer =>
      'May panganib ang pag-install ng third-party na plugin. Maaari itong maglaman ng hindi matatag o mapaminsalang code, at puwedeng magbago anumang oras. Mag-install lang ng mga plugin mula sa mga may-akda na pinagkakatiwalaan mo, at alamin ang kaya nilang gawin, tulad ng pag-query sa mga panlabas na serbisyo, pagpapabagal ng mga scan ng library, o pagdaragdag ng gawain sa background.';

  @override
  String get adminGroupOverview => 'Pangkalahatang-ideya';

  @override
  String get adminGroupLibrary => 'Library';

  @override
  String get adminGroupPlayback => 'Pag-playback';

  @override
  String get adminGroupPeople => 'Mga tao';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Mga seksyon ng admin';

  @override
  String get adminPagesLabel => 'Mga Pahina';

  @override
  String get adminPageDescDashboard =>
      'Kalagayan ng server, mga session, at kamakailang aktibidad';

  @override
  String get adminPageDescAnalytics =>
      'Laki ng mga library, mga codec, at mga format';

  @override
  String get adminPageDescActivity => 'Lahat ng nangyari sa server';

  @override
  String get adminPageDescTasks => 'Mga scan, paglilinis, at mga trigger nito';

  @override
  String get adminPageDescLibraries =>
      'Mga folder, scanner, at tagakuha ng metadata';

  @override
  String get adminPageDescDisplay =>
      'Kung paano ipinapakita ang mga library sa mga user';

  @override
  String get adminPageDescMetadata => 'Default na wika, bansa, at mga larawan';

  @override
  String get adminPageDescNfo => 'Pagbasa at pag-save ng Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Mga tuner, data ng gabay, at mga recording';

  @override
  String get adminPageDescTranscoding =>
      'Hardware acceleration, mga encoder, tone mapping';

  @override
  String get adminPageDescResume =>
      'Kung kailan ituturing na nasimulan o na-play na ang mga item';

  @override
  String get adminPageDescStreaming => 'Limitasyon sa remote na bitrate';

  @override
  String get adminPageDescTrickplay => 'Mga thumbnail ng preview sa pag-seek';

  @override
  String get adminPageDescUsers =>
      'Mga account, access, at kontrol ng magulang';

  @override
  String get adminPageDescDevices =>
      'Mga naka-sign in na device at mga pangalan nito';

  @override
  String get adminPageDescApiKeys => 'Mga key para sa mga app at script';

  @override
  String get adminPageDescSettings =>
      'Pangalan ng server, wika, mga path, performance';

  @override
  String get adminPageDescBranding =>
      'Mensahe sa pag-login, custom na CSS, splash screen';

  @override
  String get adminPageDescNetworking =>
      'Mga port, HTTPS, LAN, at remote access';

  @override
  String get adminPageDescPlugins =>
      'Mga naka-install na plugin at ang catalog';

  @override
  String get adminPageDescRepositories => 'Kung saan nagmumula ang mga plugin';

  @override
  String get adminPageDescBackups =>
      'Gumawa at mag-restore ng mga backup ng server';

  @override
  String get adminPageDescLogs => 'Mga log file ng server';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Maghanap sa $count setting';
  }

  @override
  String get adminSearchNoResults => 'Walang tumugmang setting';

  @override
  String get adminSearchClear => 'I-clear ang paghahanap';

  @override
  String get adminUnsavedChanges => 'Mga hindi na-save na pagbabago';

  @override
  String get adminDiscard => 'Balewalain';

  @override
  String get adminLeaveTitle =>
      'Balewalain ang mga hindi na-save na pagbabago?';

  @override
  String get adminLeaveMessage =>
      'Hindi pa na-save ang mga pagbabago sa pahinang ito.';

  @override
  String get adminKeepEditing => 'Ipagpatuloy ang pag-edit';

  @override
  String get adminDashboardLoadFailed => 'Nabigong i-load ang dashboard';

  @override
  String get adminMediaOverview => 'Pangkalahatang-ideya ng Media';

  @override
  String get adminMediaTotalsError =>
      'Hindi ma-load ang mga kabuuan ng media ng server.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Isang mabilis na pagbabasa sa kung gaano karaming nilalaman ang nasa server na ito.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Mga available na update ng plugin: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Mga plugin na kailangang i-restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mga nabigong scheduled task: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Pamamahagi ng Media';

  @override
  String get analyticsVideoCodecs => 'Mga Video Codec';

  @override
  String get analyticsAudioCodecs => 'Mga Audio Codec';

  @override
  String get analyticsContainers => 'Mga lalagyan';

  @override
  String get analyticsTopGenres => 'Mga Nangungunang Genre';

  @override
  String get analyticsReleaseYears => 'Mga Taon ng Paglabas';

  @override
  String get analyticsContentRatings => 'Mga Rating ng Nilalaman';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Bucket';

  @override
  String get analyticsFileFormats => 'Mga Format ng File';

  @override
  String get analyticsNoData => 'Walang Magagamit na Data.';

  @override
  String get adminServerInfo => 'Impormasyon ng Server';

  @override
  String get adminRestartPending => 'I-restart ang Nakabinbin';

  @override
  String get adminServerPaths => 'Mga Landas ng Server';

  @override
  String get adminServerActions => 'Mga Pagkilos ng Server';

  @override
  String get adminRestartServer => 'I-restart ang Server';

  @override
  String get adminShutdownServer => 'I-shutdown ang Server';

  @override
  String get adminLibraryScanStarted => 'Nagsimula ang pag-scan sa library';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Kasalukuyang nag-reboot ang server';

  @override
  String get adminServerRebootMessage =>
      'Kasalukuyang nag-reboot ang server, mangyaring i-restart ang Moonfin';

  @override
  String get adminActiveSessions => 'Mga Aktibong Sesyon';

  @override
  String get adminSessionsLoadFailed => 'Nabigong i-load ang mga session';

  @override
  String get adminNoActiveSessions => 'Walang aktibong session';

  @override
  String get adminRecentActivity => 'Kamakailang Aktibidad';

  @override
  String get adminNoRecentActivity => 'Walang kamakailang aktibidad';

  @override
  String adminCommandFailed(String error) {
    return 'Nabigo ang command: $error';
  }

  @override
  String get adminSendMessage => 'Magpadala ng Mensahe';

  @override
  String get adminMessageTextHint => 'Text ng mensahe';

  @override
  String get adminSetVolume => 'Itakda ang Volume';

  @override
  String get sessionPrev => 'Nakaraan';

  @override
  String get sessionRewind => 'I-rewind';

  @override
  String get sessionForward => 'I-forward';

  @override
  String get sessionNext => 'Susunod';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Naglalaro Ngayon';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Mga aksyon';

  @override
  String get videoCodec => 'Video Codec';

  @override
  String get audioCodec => 'Audio Codec';

  @override
  String get hwAccel => 'HW Accel';

  @override
  String get completion => 'Pagkumpleto';

  @override
  String get adminClearDates => 'I-clear ang mga petsa';

  @override
  String get adminActivitySeverityAll => 'Lahat ng severity';

  @override
  String get adminActivityDateRange => 'Saklaw ng petsa';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nabigong i-load ang activity log: $error';
  }

  @override
  String get adminNoActivityEntries => 'Walang mga entry sa aktibidad';

  @override
  String get adminEditDeviceName => 'I-edit ang Pangalan ng Device';

  @override
  String get adminCustomName => 'Custom na Pangalan';

  @override
  String get adminDeviceNameUpdated => 'Na-update ang pangalan ng device';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nabigong i-update ang device: $error';
  }

  @override
  String get adminDeleteDevice => 'Tanggalin ang Device';

  @override
  String get adminDeviceDeleted => 'Na-delete ang device';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nabigong tanggalin ang device: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Alisin ang device na \"$name\"? Kakailanganin ng user na mag-sign in muli sa device na ito.';
  }

  @override
  String get adminDeleteAllDevices => 'Tanggalin ang lahat ng device';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Alisin ang $count na device? Kakailanganin ng mga apektadong user na mag-sign in muli. Hindi apektado ang iyong kasalukuyang device.';
  }

  @override
  String get adminDevicesDeletedAll => 'Naalis ang mga device';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Naalis ang ilang device; $count ang hindi maalis.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nabigong i-load ang mga device';

  @override
  String get adminSearchDevices => 'Maghanap ng mga device';

  @override
  String get adminThisDevice => 'Ang Device na ito';

  @override
  String get adminEditName => 'I-edit ang Pangalan';

  @override
  String get adminLibrariesLoadFailed => 'Nabigong i-load ang mga library';

  @override
  String get adminNoLibraries => 'Walang mga library na na-configure';

  @override
  String get adminScanAllLibraries => 'I-scan ang Lahat ng Aklatan';

  @override
  String get adminAddLibrary => 'Magdagdag ng Library';

  @override
  String adminScanFailed(String error) {
    return 'Nabigong simulan ang scan: $error';
  }

  @override
  String get adminRenameLibrary => 'Palitan ang pangalan ng Library';

  @override
  String get adminNewName => 'Bagong pangalan';

  @override
  String adminLibraryRenamed(String name) {
    return 'Pinalitan ang pangalan ng library sa \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nabigong palitan ang pangalan: $error';
  }

  @override
  String get adminDeleteLibrary => 'Tanggalin ang Library';

  @override
  String adminLibraryDeleted(String name) {
    return 'Tinanggal ang library na \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nabigong tanggalin ang library: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nabigong magdagdag ng path: $error';
  }

  @override
  String get adminRemovePath => 'Alisin ang Landas';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Alisin ang \"$path\" mula sa library na ito?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nabigong alisin ang path: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nabigong i-load ang library';

  @override
  String get adminNoMediaPaths => 'Walang media path na na-configure';

  @override
  String get adminAddPath => 'Magdagdag ng Path';

  @override
  String get adminBrowseFilesystem => 'I-browse ang server filesystem:';

  @override
  String get adminPreferredMetadataLanguage => 'Ginustong wika ng metadata';

  @override
  String get adminMetadataLanguageHint => 'hal. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Code ng bansa ng metadata';

  @override
  String get adminMetadataCountryHint => 'hal. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Mga Path';

  @override
  String get adminLibraryTabOptions => 'Mga Opsyon';

  @override
  String get adminLibraryTabDownloaders => 'Mga Downloader';

  @override
  String get adminLibMetadataSavers => 'Mga metadata saver';

  @override
  String get adminLibSubtitleDownloaders => 'Mga subtitle downloader';

  @override
  String get adminLibLyricDownloaders => 'Mga lyric downloader';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Mga metadata downloader: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Mga image fetcher: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Walang inilalantad na downloader ang server na ito para sa uri ng library na ito.';

  @override
  String get adminLibrarySectionGeneral => 'Pangkalahatan';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Embedded na Impormasyon';

  @override
  String get adminLibrarySectionSubtitles => 'Mga Subtitle';

  @override
  String get adminLibrarySectionImages => 'Mga Larawan';

  @override
  String get adminLibrarySectionSeries => 'Serye';

  @override
  String get adminLibrarySectionMusic => 'Musika';

  @override
  String get adminLibrarySectionMovies => 'Mga Pelikula';

  @override
  String get adminLibRealtimeMonitor => 'I-enable ang real-time na pagsubaybay';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tuklasin ang mga pagbabago sa file at awtomatikong iproseso ang mga ito.';

  @override
  String get adminLibEnablePhotos => 'Ipakita ang mga larawan';

  @override
  String get adminLibSaveLocalMetadata =>
      'I-save ang artwork sa mga media folder';

  @override
  String get adminLibRefreshInterval => 'Awtomatikong pag-refresh ng metadata';

  @override
  String get adminLibRefreshNever => 'Hindi kailanman';

  @override
  String get adminLibDefault => 'Default';

  @override
  String get adminLibDisplayTitle => 'Display';

  @override
  String get adminLibDisplaySection => 'Display ng library';

  @override
  String get adminLibFolderView =>
      'Magpakita ng folder view para ipakita ang mga plain na media folder';

  @override
  String get adminLibSpecialsInSeasons =>
      'Ipakita ang mga special sa loob ng mga season kung saan sila unang ipinalabas';

  @override
  String get adminLibGroupMovies =>
      'Pagsama-samahin ang mga pelikula sa mga collection';

  @override
  String get adminLibGroupShows =>
      'Pagsama-samahin ang mga palabas sa mga collection';

  @override
  String get adminLibExternalSuggestions =>
      'Ipakita ang external na nilalaman sa mga suhestiyon';

  @override
  String get adminLibDateAddedSection => 'Kilos ng petsang idinagdag';

  @override
  String get adminLibDateAddedLabel => 'Gamitin ang petsang idinagdag mula sa';

  @override
  String get adminLibDateAddedImport => 'Petsang na-scan sa library';

  @override
  String get adminLibDateAddedFile => 'Petsang ginawa ang file';

  @override
  String get adminLibMetadataTitle => 'Metadata at Mga Larawan';

  @override
  String get adminLibMetadataLangSection => 'Gustong wika ng metadata';

  @override
  String get adminLibChaptersSection => 'Mga Kabanata';

  @override
  String get adminLibDummyChapterDuration => 'Tagal ng dummy chapter (segundo)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Haba ng mga kabanatang binuo para sa media na walang kabanata. Itakda sa 0 para i-disable.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolution ng larawan ng kabanata';

  @override
  String get adminLibNfoTitle => 'Mga Setting ng NFO';

  @override
  String get adminLibNfoHelp =>
      'Ang NFO metadata ay compatible sa Kodi at mga katulad na client. Nalalapat ang mga setting sa lahat ng library na nagse-save ng NFO metadata.';

  @override
  String get adminLibKodiUser =>
      'User na pagta-store-an ng watch data sa mga NFO file';

  @override
  String get adminLibSaveImagePaths =>
      'I-save ang mga image path sa loob ng mga NFO file';

  @override
  String get adminLibPathSubstitution =>
      'I-enable ang path substitution para sa mga NFO image path';

  @override
  String get adminLibExtraThumbs =>
      'Kopyahin ang mga extrafanart na larawan sa isang extrathumbs folder';

  @override
  String get adminLibNone => 'Wala';

  @override
  String adminLibRefreshDays(int days) {
    return '$days na araw';
  }

  @override
  String get adminLibEmbeddedTitles => 'Gamitin ang mga embedded na title';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Gamitin ang mga embedded na title para sa mga extra';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Gamitin ang embedded na impormasyon ng episode';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Payagan ang mga embedded na subtitle';

  @override
  String get adminLibEmbeddedAllowAll => 'Payagan lahat';

  @override
  String get adminLibEmbeddedAllowText => 'Text lang';

  @override
  String get adminLibEmbeddedAllowImage => 'Larawan lang';

  @override
  String get adminLibEmbeddedAllowNone => 'Wala';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Laktawan ang download kung may mga embedded na subtitle';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Laktawan ang download kung tumutugma ang audio track sa wika ng download';

  @override
  String get adminLibRequirePerfectMatch =>
      'Mangailangan ng perpektong tugma ng subtitle';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'I-save ang mga subtitle sa mga media folder';

  @override
  String get adminLibChapterImageExtraction =>
      'I-extract ang mga larawan ng kabanata';

  @override
  String get adminLibChapterImagesDuringScan =>
      'I-extract ang mga larawan ng kabanata habang nagsa-scan ng library';

  @override
  String get adminLibTrickplayExtraction =>
      'I-enable ang pag-extract ng larawan ng Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'I-extract ang mga larawan ng Trickplay habang nagsa-scan ng library';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'I-save ang mga larawan ng Trickplay sa mga media folder';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Awtomatikong pagsamahin ang mga seryeng nakakalat sa maraming folder';

  @override
  String get adminLibSeasonZeroName => 'Display name ng season zero';

  @override
  String get adminLibLufsScan =>
      'I-enable ang LUFS scan para sa audio normalization';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Piliin ang non-standard na artists tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Awtomatikong idagdag ang mga pelikula sa mga collection';

  @override
  String get adminLibraryNameRequired =>
      'Kinakailangan ang pangalan ng library';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nabigong gumawa ng library: $error';
  }

  @override
  String get adminLibraryName => 'Pangalan ng Aklatan';

  @override
  String get adminSelectedPaths => 'Mga Piniling Path:';

  @override
  String get adminCreateLibrary => 'Gumawa ng Library';

  @override
  String get paths => 'Mga landas:';

  @override
  String get adminDisableUser => 'Huwag paganahin ang User';

  @override
  String get adminEnableUser => 'Paganahin ang User';

  @override
  String adminDisableUserConfirm(String name) {
    return 'I-disable si $name? Hindi na siya makakapag-sign in.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'I-enable si $name? Makakapag-sign in na siya muli.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Na-disable ang user na \"$name\"';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Na-enable ang user na \"$name\"';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nabigong i-update ang user policy: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Nabigong i-load ang mga user';

  @override
  String get adminSearchUsers => 'Maghanap ng mga gumagamit';

  @override
  String get adminEditUser => 'I-edit ang User';

  @override
  String get adminAddUser => 'Magdagdag ng User';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nabigong gumawa ng user: $error';
  }

  @override
  String get adminCreateUser => 'Lumikha ng User';

  @override
  String get adminPasswordOptional => 'Password (opsyonal)';

  @override
  String get adminUsernameRequired =>
      'Hindi maaaring walang laman ang username';

  @override
  String adminSaveFailed(String error) {
    return 'Nabigong i-save: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Hindi tugma ang mga password';

  @override
  String adminFailed(String error) {
    return 'Nabigo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Nabigong i-load ang user';

  @override
  String get adminDeleteUser => 'Tanggalin ang User';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Ang mga administrator ay may kumpletong access sa server. Ibigay nang may pag-iingat.';

  @override
  String get administrator => 'Tagapangasiwa';

  @override
  String get adminHiddenUser => 'Nakatagong user';

  @override
  String get adminAllowMediaPlayback => 'Payagan ang pag-playback ng media';

  @override
  String get adminAllowAudioTranscoding => 'Payagan ang audio transcoding';

  @override
  String get adminAllowVideoTranscoding => 'Payagan ang transcoding ng video';

  @override
  String get adminAllowRemuxing => 'Payagan ang remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Pilitin ang remote source transcoding';

  @override
  String get adminAllowContentDownloading =>
      'Payagan ang pag-download ng nilalaman';

  @override
  String get adminAllowPublicSharing => 'Payagan ang pampublikong pagbabahagi';

  @override
  String get adminAllowRemoteControl =>
      'Payagan ang remote control ng ibang mga user';

  @override
  String get adminAllowSharedDeviceControl =>
      'Payagan ang nakabahaging kontrol ng device';

  @override
  String get adminAllowRemoteAccess => 'Payagan ang malayuang pag-access';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Iwanang walang laman nang walang limitasyon';

  @override
  String get adminMaxActiveSessions => 'Max aktibong session';

  @override
  String get adminAllowLiveTvAccess => 'Payagan ang Live TV access';

  @override
  String get adminAllowLiveTvManagement => 'Payagan ang pamamahala ng Live TV';

  @override
  String get adminAllowCollectionManagement =>
      'Payagan ang pamamahala ng koleksyon';

  @override
  String get adminAllowSubtitleManagement =>
      'Payagan ang pamamahala ng subtitle';

  @override
  String get adminAllowLyricManagement => 'Payagan ang pamamahala ng liriko';

  @override
  String get adminEnableAllLibraryAccess =>
      'Paganahin ang pag-access sa lahat ng mga aklatan';

  @override
  String get adminChangePassword => 'Baguhin ang Password';

  @override
  String get adminNewPassword => 'Bagong Password';

  @override
  String get adminConfirmPassword => 'Kumpirmahin ang Password';

  @override
  String get adminSetPassword => 'Itakda ang Password';

  @override
  String get adminResetPassword => 'I-reset ang Password';

  @override
  String get adminPasswordReset => 'Pag-reset ng password';

  @override
  String get adminPasswordUpdated => 'Na-update ang password';

  @override
  String get adminUserSettings => 'Mga Setting ng User';

  @override
  String get adminLibraryAccess => 'Access sa Aklatan';

  @override
  String get adminEnableAllDevices => 'Paganahin ang access sa lahat ng device';

  @override
  String get adminEnableAllChannels =>
      'Paganahin ang access sa lahat ng channel';

  @override
  String get adminParentalControl => 'Parental Control';

  @override
  String get adminMaxParentalRating =>
      'Pinakamataas na pinapayagang parental rating';

  @override
  String get adminMaxParentalRatingHint =>
      'Itatago sa user na ito ang nilalamang may mas mataas na rating.';

  @override
  String get adminParentalRatingNone => 'Wala';

  @override
  String get adminBlockUnratedItems =>
      'I-block ang mga item na walang o hindi kilalang impormasyon ng rating';

  @override
  String get adminUnratedBook => 'Mga Aklat';

  @override
  String get adminUnratedChannelContent => 'Mga Channel';

  @override
  String get adminUnratedLiveTvChannel => 'Live na TV';

  @override
  String get adminUnratedMovie => 'Mga Pelikula';

  @override
  String get adminUnratedMusic => 'Musika';

  @override
  String get adminUnratedTrailer => 'Mga trailer';

  @override
  String get adminUnratedSeries => 'Mga Palabas';

  @override
  String get adminAccessSchedules => 'Mga Schedule ng Access';

  @override
  String get adminAccessSchedulesHint =>
      'Payagan ang access lamang sa mga nakatakdang oras sa ibaba. Pinapayagan ang access buong araw kapag walang nakatakdang schedule.';

  @override
  String get adminAddSchedule => 'Magdagdag ng Schedule';

  @override
  String get adminScheduleDay => 'Araw';

  @override
  String get adminScheduleStart => 'Simula';

  @override
  String get adminScheduleEnd => 'Katapusan';

  @override
  String get adminDayEveryday => 'Araw-araw';

  @override
  String get adminDayWeekday => 'Araw ng pasukan';

  @override
  String get adminDayWeekend => 'Katapusan ng linggo';

  @override
  String get adminDaySunday => 'Linggo';

  @override
  String get adminDayMonday => 'Lunes';

  @override
  String get adminDayTuesday => 'Martes';

  @override
  String get adminDayWednesday => 'Miyerkules';

  @override
  String get adminDayThursday => 'Huwebes';

  @override
  String get adminDayFriday => 'Biyernes';

  @override
  String get adminDaySaturday => 'Sabado';

  @override
  String get adminAllowedTags => 'Mga pinapayagang tag';

  @override
  String get adminAllowedTagsHint =>
      'Nilalamang may mga tag na ito lang ang ipinapakita. Iwanang blangko para payagan lahat.';

  @override
  String get adminBlockedTags => 'Mga naka-block na tag';

  @override
  String get adminBlockedTagsHint =>
      'Itinatago sa user na ito ang nilalamang may mga tag na ito.';

  @override
  String get adminAddTag => 'Magdagdag ng tag';

  @override
  String get adminAuthProvider => 'Authentication provider';

  @override
  String get adminPasswordResetProvider => 'Password reset provider';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Pinakamaraming nabigong login attempt bago mag-lockout';

  @override
  String get adminLoginAttemptsHint =>
      'Itakda sa 0 para sa default, o -1 para i-disable ang lockout.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay access';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Payagan ang paggawa at pagsali sa mga grupo';

  @override
  String get adminSyncPlayJoin => 'Payagan ang pagsali sa mga grupo';

  @override
  String get adminSyncPlayNone => 'Walang access';

  @override
  String get adminContentDeletionFolders =>
      'Payagan ang pagtanggal ng nilalaman mula sa';

  @override
  String get adminResetPasswordWarning =>
      'Aalisin nito ang password. Ang user ay makakapag-log in nang walang password.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Nagbalik ang server ng HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Sigurado ka bang gusto mong tanggalin si $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Tinanggal ang user na \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nabigong tanggalin ang user: $error';
  }

  @override
  String get adminCreateApiKey => 'Lumikha ng API Key';

  @override
  String get adminAppName => 'Pangalan ng app';

  @override
  String get adminApiKeyCreated => 'Nagawa ang API Key';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Matagumpay na nagawa ang susi. Hindi ibinalik ng server ang token. Suriin ang mga server API key.';

  @override
  String get adminKeyCopied => 'Nakopya ang key sa clipboard';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nabigong gumawa ng key: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Nawawala ang key token sa tugon ng server';

  @override
  String get adminRevokeApiKey => 'Bawiin ang API Key';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Bawiin ang key para kay $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Binawi ang API key';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nabigong bawiin ang key: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Nabigong i-load ang mga API key';

  @override
  String get adminApiKeysTitle => 'Mga API Key';

  @override
  String get adminCreateKey => 'Lumikha ng Key';

  @override
  String get adminNoApiKeys => 'Walang nakitang mga API key';

  @override
  String get adminUnknownApp => 'Hindi kilalang App';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nGinawa: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Gumawa ng Backup';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Palaging kasama';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Mga Subtitle';

  @override
  String get adminBackupTrickplay => 'Mga larawan ng Trickplay';

  @override
  String get adminCreatingBackup => 'Gumagawa ng backup...';

  @override
  String get adminBackupCreated => 'Matagumpay na nagawa ang backup';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nabigong gumawa ng backup: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Nawawala ang backup na landas sa tugon ng server';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nabigong i-load ang manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Kumpirmahin ang Pagpapanumbalik';

  @override
  String get adminRestoringBackup => 'Nire-restore ang backup...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nabigong ibalik ang backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nabigong i-load ang mga backup';

  @override
  String get adminCreateBackup => 'Gumawa ng Backup';

  @override
  String get adminNoBackups => 'Walang nakitang backup';

  @override
  String get adminViewDetails => 'Tingnan ang mga Detalye';

  @override
  String get restore => 'Ibalik';

  @override
  String get adminLogsLoadFailed => 'Nabigong i-load ang mga log ng server';

  @override
  String get adminNoLogFiles => 'Walang nakitang log file';

  @override
  String get adminLogCopied => 'Nakopya ang log sa clipboard';

  @override
  String get adminSaveLogFile => 'I-save ang log file';

  @override
  String adminSavedTo(String path) {
    return 'Na-save sa $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nabigong i-save ang file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nabigong i-load ang $fileName';
  }

  @override
  String get adminSearchInLog => 'Maghanap sa log';

  @override
  String get adminNoMatchingLines => 'Walang tugmang linya';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nabigong i-load ang mga task: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Walang nakitang nakaiskedyul na gawain';

  @override
  String get adminNoTasksMatchFilter =>
      'Walang mga gawain na tumutugma sa kasalukuyang filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nabigong simulan ang task: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nabigong ihinto ang task: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nabigong i-load ang task: $error';
  }

  @override
  String get adminRunNow => 'Tumakbo Ngayon';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nabigong alisin ang trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nabigong magdagdag ng trigger: $error';
  }

  @override
  String get adminLastExecution => 'Huling Pagbitay';

  @override
  String get adminTriggers => 'Mga nag-trigger';

  @override
  String get adminAddTrigger => 'Magdagdag ng Trigger';

  @override
  String get adminNoTriggers => 'Walang naka-configure na trigger';

  @override
  String get adminTriggerType => 'Uri ng Trigger';

  @override
  String get adminNoLimit => 'Walang limitasyon';

  @override
  String adminHours(String hours) {
    return '$hours (na) oras';
  }

  @override
  String get adminDayOfWeek => 'Araw ng linggo';

  @override
  String get adminSearchPlugins => 'Maghanap ng mga plugin...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nabigong i-toggle ang plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'I-uninstall ang Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Sigurado ka bang gusto mong i-uninstall ang \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nabigong i-uninstall ang plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nabigong i-install ang package: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nabigong i-install ang update: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nabigong i-load ang mga plugin: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Walang mga plugin na tumutugma sa iyong paghahanap';

  @override
  String get adminNoPluginsInstalled => 'Walang naka-install na plugin';

  @override
  String adminInstallUpdate(String version) {
    return 'I-install ang update (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nabigong i-load ang catalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Walang mga pakete na tumutugma sa iyong paghahanap';

  @override
  String get adminNoPackagesAvailable => 'Walang available na package';

  @override
  String get adminExperimentalIntegration => 'Eksperimental na Pagsasama';

  @override
  String get adminExperimentalWarning =>
      'Eksperimento pa rin ang pagsasama ng mga setting ng plugin. Maaaring hindi mai-render nang tama ang ilang page ng mga setting.';

  @override
  String get continueAction => 'Magpatuloy';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Aalisin ang \"$name\" pagkatapos i-restart ang server';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nabigong i-uninstall: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ina-update ang \"$name\" sa v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nabigong i-load ang plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Hindi nahanap ang plugin';

  @override
  String adminPluginVersion(String version) {
    return 'Bersyon $version';
  }

  @override
  String get adminEnablePlugin => 'Paganahin ang Plugin';

  @override
  String get adminPluginSettingsPage => 'Pahina ng mga setting ng plugin';

  @override
  String get adminRevisionHistory => 'Kasaysayan ng Pagbabago';

  @override
  String get adminNoChangelog => 'Walang available na changelog.';

  @override
  String get adminRemoveRepository => 'Alisin ang Repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Sigurado ka bang gusto mong alisin ang \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nabigong i-save ang mga repository: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nabigong i-load ang mga repository: $error';
  }

  @override
  String get adminRepositoryNameHint => 'hal. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL ng imbakan';

  @override
  String get adminAddEntry => 'Magdagdag ng entry';

  @override
  String get adminInvalidUrl => 'Di-wastong URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Hindi ma-load ang mga setting ng plugin: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Hindi mabuksan ang $uri';
  }

  @override
  String get adminOpenInBrowser => 'Buksan sa Browser';

  @override
  String get adminOpenExternally => 'Buksan sa labas';

  @override
  String get adminGeneralSettings => 'Mga Pangkalahatang Setting';

  @override
  String get adminServerName => 'Pangalan ng server';

  @override
  String get adminPreferredMetadataCountry => 'Ginustong metadata na bansa';

  @override
  String get adminCachePath => 'Cache path';

  @override
  String get adminMetadataPath => 'path ng metadata';

  @override
  String get adminLibraryScanConcurrency => 'Concurrency ng library scan';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limitasyon ng parallel image encoding';

  @override
  String get adminSlowResponseThreshold =>
      'Mabagal na threshold ng pagtugon (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nabigong i-load ang mga setting ng pagba-brand';

  @override
  String get adminLoginDisclaimer => 'Disclaimer sa pag-login';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML na ipinapakita sa ibaba ng login form';

  @override
  String get adminCustomCss => 'Custom na CSS';

  @override
  String get adminCustomCssHint =>
      'Inilapat ang custom na CSS sa web interface';

  @override
  String get adminEnableSplashScreen => 'Paganahin ang splash screen';

  @override
  String get adminStreamingLoadFailed =>
      'Nabigong i-load ang mga setting ng streaming';

  @override
  String get adminStreamingDescription =>
      'Magtakda ng mga limitasyon sa bitrate ng global streaming para sa mga malalayong koneksyon.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Malayong limitasyon sa bitrate ng kliyente (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Mag-iwan ng walang laman o 0 para sa walang limitasyon';

  @override
  String get adminPlaybackLoadFailed =>
      'Nabigong i-load ang mga setting ng playback';

  @override
  String get adminHardwareAcceleration => 'Pagpapabilis ng hardware';

  @override
  String get adminVaapiDevice => 'VA-API device';

  @override
  String get adminEnableHardwareEncoding =>
      'Paganahin ang pag-encode ng hardware';

  @override
  String get adminEnableHardwareDecoding =>
      'Paganahin ang hardware decoding para sa:';

  @override
  String get adminEncodingThreads => 'Pag-encode ng mga thread';

  @override
  String get adminAutomatic => '0 = awtomatiko';

  @override
  String get adminTranscodingTempPath => 'Transcoding temp path';

  @override
  String get adminEnableFallbackFont => 'Paganahin ang fallback na font';

  @override
  String get adminFallbackFontPath => 'Fallback font path';

  @override
  String get adminAllowSegmentDeletion => 'Payagan ang pagtanggal ng segment';

  @override
  String get adminSegmentKeepSeconds => 'Panatilihin ang segment (segundo)';

  @override
  String get adminThrottleBuffering => 'Pag-buffer ng throttle';

  @override
  String get adminTrickplayLoadFailed =>
      'Nabigong i-load ang mga setting ng trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Paganahin ang hardware acceleration';

  @override
  String get adminEnableKeyFrameExtraction =>
      'I-enable ang key frame only extraction';

  @override
  String get adminKeyFrameSubtitle =>
      'Mas mabilis ngunit mas mababang katumpakan';

  @override
  String get adminScanBehavior => 'Pag-uugali ng pag-scan';

  @override
  String get adminProcessPriority => 'Priyoridad sa proseso';

  @override
  String get adminImageSettings => 'Mga Setting ng Larawan';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Gaano kadalas kumuha ng mga frame';

  @override
  String get adminWidthResolutions => 'Mga resolusyon ng lapad';

  @override
  String get adminTileWidth => 'Lapad ng tile';

  @override
  String get adminTileHeight => 'Taas ng tile';

  @override
  String get adminQualitySubtitle =>
      'Mas mababang halaga = mas mahusay na kalidad, mas malalaking file';

  @override
  String get adminProcessThreads => 'Iproseso ang mga thread';

  @override
  String get adminResumeLoadFailed =>
      'Nabigong i-load ang mga setting ng resume';

  @override
  String get adminResumeDescription =>
      'I-configure kung kailan dapat markahan ang nilalaman bilang bahagyang na-play o ganap na na-play.';

  @override
  String get adminMinResumePercentage => 'Minimum na porsyento ng resume';

  @override
  String get adminMinResumeSubtitle =>
      'Ang nilalaman ay dapat i-play na lampas sa porsyentong ito upang i-save ang pag-unlad';

  @override
  String get adminMaxResumePercentage => 'Pinakamataas na porsyento ng resume';

  @override
  String get adminMaxResumeSubtitle =>
      'Ang nilalaman ay itinuturing na ganap na nilalaro pagkatapos ng porsyentong ito';

  @override
  String get adminMinResumeDuration => 'Minimum na tagal ng resume (segundo)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Ang mga item na mas maikli kaysa dito ay hindi na maibabalik';

  @override
  String get adminMinAudiobookResume =>
      'Minimum na porsyento ng resume ng audiobook';

  @override
  String get adminMaxAudiobookResume =>
      'Pinakamataas na porsyento ng resume ng audiobook';

  @override
  String get adminNetworkingLoadFailed =>
      'Nabigong i-load ang mga setting ng networking';

  @override
  String get adminNetworkingWarning =>
      'Ang mga pagbabago sa mga setting ng networking ay maaaring mangailangan ng pag-restart ng server.';

  @override
  String get adminEnableRemoteAccess => 'Paganahin ang malayuang pag-access';

  @override
  String get ports => 'Mga daungan';

  @override
  String get adminHttpPort => 'HTTP port';

  @override
  String get adminHttpsPort => 'HTTPS port';

  @override
  String get adminPublicHttpsPort => 'Pampublikong HTTPS port';

  @override
  String get adminBaseUrl => 'Base URL';

  @override
  String get adminBaseUrlHint => 'hal. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Paganahin ang HTTPS';

  @override
  String get adminLocalNetwork => 'Lokal na Network';

  @override
  String get adminLocalNetworkAddresses => 'Mga address ng lokal na network';

  @override
  String get adminKnownProxies => 'Mga kilalang proxy';

  @override
  String get adminRemoteIpFilter => 'Remote IP Filter';

  @override
  String get adminRemoteIpFilterEntries => 'Remote IP filter';

  @override
  String get adminCertificatePath => 'Landas ng sertipiko';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get blacklist => 'Blacklist';

  @override
  String get notSet => 'Hindi nakatakda';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nabigong i-load ang metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'I-refresh ang Metadata';

  @override
  String get recursive => 'Recursive';

  @override
  String get adminReplaceAllMetadata => 'Palitan ang lahat ng metadata';

  @override
  String get adminMetadataRefreshRequested =>
      'Hiniling ang pag-refresh ng metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nabigong i-refresh ang metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Walang nakitang malalayong tugma';

  @override
  String get adminRemoteResults => 'Malayong Resulta';

  @override
  String get adminRemoteMetadataApplied => 'Inilapat ang malayuang metadata';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Nabigo ang remote search: $error';
  }

  @override
  String get adminUpdateContentType => 'I-update ang Uri ng Nilalaman';

  @override
  String get adminContentType => 'Uri ng nilalaman';

  @override
  String get adminContentTypeUpdated => 'Na-update ang uri ng nilalaman';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nabigong i-update ang content type: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nabigong i-load ang metadata editor';

  @override
  String get adminNoPeopleEntries => 'Walang entry ng mga tao';

  @override
  String get adminNoExternalIds => 'Walang available na external na ID';

  @override
  String adminImageUpdated(String imageType) {
    return 'Na-update ang larawang $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nabigong i-download ang larawan: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Hindi sinusuportahang format ng larawan';

  @override
  String get adminImageReadFailed => 'Nabigong basahin ang napiling larawan';

  @override
  String adminImageUploaded(String imageType) {
    return 'Na-upload ang larawang $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nabigong i-upload ang larawan: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Tanggalin ang larawang $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Tinanggal ang larawang $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nabigong tanggalin ang larawan: $error';
  }

  @override
  String get adminAllProviders => 'Lahat ng provider';

  @override
  String get adminNoRemoteImages => 'Walang nakitang malayuang larawan';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Nabigo ang tuner discovery: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U Tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'File o URL';

  @override
  String get adminTunerIpAddress => 'IP address ng tuner';

  @override
  String get adminTunerFriendlyName => 'Friendly na pangalan';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limitasyon ng sabayang koneksyon';

  @override
  String get adminTunerCountHelp =>
      'Ang pinakamaraming stream na pinapayagan ng tuner nang sabay-sabay. Itakda sa 0 para sa walang limitasyon.';

  @override
  String get adminTunerFallbackBitrate => 'Fallback na max streaming bitrate';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Mag-import lang ng mga paboritong channel';

  @override
  String get adminTunerAllowHwTranscoding => 'Payagan ang hardware transcoding';

  @override
  String get adminTunerAllowFmp4 => 'Payagan ang fMP4 transcoding container';

  @override
  String get adminTunerAllowStreamSharing => 'Payagan ang stream sharing';

  @override
  String get adminTunerEnableStreamLooping => 'I-enable ang stream looping';

  @override
  String get adminTunerIgnoreDts => 'Balewalain ang DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Basahin ang input sa native frame rate';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'File o URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefix ng pelikula';

  @override
  String get adminXmltvMovieCategories => 'Mga kategorya ng pelikula';

  @override
  String get adminXmltvCategoriesHelp =>
      'Paghiwalayin ang maraming kategorya gamit ang vertical bar.';

  @override
  String get adminXmltvKidsCategories => 'Mga kategorya ng bata';

  @override
  String get adminXmltvNewsCategories => 'Mga kategorya ng balita';

  @override
  String get adminXmltvSportsCategories => 'Mga kategorya ng sports';

  @override
  String get adminSdUsername => 'Username';

  @override
  String get adminSdPassword => 'Password';

  @override
  String get adminSdCountry => 'Bansa';

  @override
  String get adminSdCountrySelect => 'Pumili ng bansa';

  @override
  String get adminSdPostalCode => 'Postal code';

  @override
  String get adminEnableAllTuners => 'I-enable ang lahat ng tuner';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nabigong alisin ang tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nabigong alisin ang provider: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Landas ng pag-record ng serye';

  @override
  String get adminMovieRecordingPath => 'Path ng recording ng pelikula';

  @override
  String get adminGuideDaysAuto => 'Automatic';

  @override
  String get adminRecordingPostProcessor =>
      'Path ng post-processing application';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Mga argumento ng post-processor';

  @override
  String get adminSaveRecordingNfo => 'I-save ang NFO metadata ng recording';

  @override
  String get adminSaveRecordingImages => 'I-save ang mga larawan ng recording';

  @override
  String get adminLiveTvSectionPaths => 'Mga path ng recording';

  @override
  String get adminLiveTvSectionPostProcessing => 'Post-processing';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nabigong i-save ang mga setting: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nabigong i-load ang Live TV administration';

  @override
  String get adminTunerDevices => 'Mga Aparatong Tuner';

  @override
  String get adminNoTunerHosts => 'Walang tuner host na na-configure';

  @override
  String get adminGuideProviders => 'Mga Tagabigay ng Gabay';

  @override
  String get adminGuideRefreshStarted =>
      'Nagsimula ang pag-refresh ng guide data';

  @override
  String get adminGuideRefreshUnavailable =>
      'Hindi available ang guide refresh task sa server na ito.';

  @override
  String get adminNoListingProviders =>
      'Walang naka-configure na provider ng listahan';

  @override
  String get adminSettingsSaved => 'Na-save ang mga setting';

  @override
  String get adminBackupsNotAvailable =>
      'Hindi available ang mga backup sa build ng server na ito.';

  @override
  String get adminRestoreWarning1 =>
      'Papalitan ng pagpapanumbalik ang LAHAT ng kasalukuyang data ng server ng backup na data.';

  @override
  String get adminRestoreWarning2 =>
      'Ang mga kasalukuyang setting ng server, mga user, at data ng library ay mapapatungan.';

  @override
  String get adminRestoreWarning3 =>
      'Ang server ay magre-restart pagkatapos ng pagpapanumbalik.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ibalik ang backup na $name ngayon?';
  }

  @override
  String get adminBackupsTitle => 'Mga backup';

  @override
  String get adminUnknownDate => 'Hindi alam na petsa';

  @override
  String get adminUnnamedBackup => 'Walang Pangalan na Backup';

  @override
  String get adminApply => 'Ilapat';

  @override
  String get adminLogsTitle => 'Mga Log ng Server';

  @override
  String get adminLogsNewestFirst => 'Pinakabago Una';

  @override
  String get adminLogsOldestFirst => 'Pinakamatanda Una';

  @override
  String get adminLogsJustNow => 'Ngayon lang';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m ang nakalipas';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h ang nakalipas';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d ang nakalipas';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nabigong i-load ang $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count na tugma';
  }

  @override
  String get adminLogViewerNoMatches => 'Walang tugmang linya';

  @override
  String get adminMetadataEditorTitle => 'Metadata Editor';

  @override
  String get adminMetadataIdentify => 'Tukuyin';

  @override
  String get adminMetadataType => 'Uri';

  @override
  String get adminMetadataDetails => 'Mga Detalye';

  @override
  String get adminMetadataExternalIds => 'Mga panlabas na ID';

  @override
  String get adminMetadataImages => 'Mga imahe';

  @override
  String get adminMetadataFieldTitle => 'Title';

  @override
  String get adminMetadataFieldSortTitle => 'Pagbukud-bukurin ang pamagat';

  @override
  String get adminMetadataFieldOriginalTitle => 'Orihinal na pamagat';

  @override
  String get adminMetadataFieldPremiereDate => 'Petsa ng premiere (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Petsa ng pagtatapos (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Taon ng produksyon';

  @override
  String get adminMetadataFieldOfficialRating => 'Opisyal na rating';

  @override
  String get adminMetadataFieldCommunityRating => 'Rating ng komunidad';

  @override
  String get adminMetadataFieldCriticRating => 'Rating ng kritiko';

  @override
  String get adminMetadataFieldCustomRating => 'Custom na rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Pangkalahatang-ideya';

  @override
  String get adminMetadataFieldDisplayOrder => 'Ayos ng pagpapakita';

  @override
  String get adminMetadataDisplayOrderAired => 'Ipinalabas';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Orihinal na petsa ng pagpapalabas';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolute';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Story arc';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produksyon';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatibo';

  @override
  String get adminMetadataDisplayOrderRegional => 'Rehiyonal';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatibong DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Petsa ng pagbabago';

  @override
  String get adminMetadataDisplayOrderSortName => 'Pangalan sa pag-aayos';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Petsa ng paglabas';

  @override
  String get adminMetadataSettings => 'Mga Setting ng Metadata';

  @override
  String get adminMetadataDownloadLanguage =>
      'Mas gustong wika sa pag-download';

  @override
  String get adminMetadataCountryRegion => 'Bansa/Rehiyon';

  @override
  String get adminMetadataInheritHelp =>
      'Iwanan ito sa Default upang manahin ang setting mula sa parent item, o mula sa default ng server.';

  @override
  String get adminMetadataField3DFormat => 'Format ng 3D';

  @override
  String get adminMetadataPersonKindActor => 'Aktor';

  @override
  String get adminMetadataPersonKindDirector => 'Direktor';

  @override
  String get adminMetadataPersonKindComposer => 'Kompositor';

  @override
  String get adminMetadataPersonKindWriter => 'Manunulat';

  @override
  String get adminMetadataPersonKindGuestStar => 'Guest star';

  @override
  String get adminMetadataPersonKindProducer => 'Prodyuser';

  @override
  String get adminMetadataPersonKindConductor => 'Conductor';

  @override
  String get adminMetadataPersonKindLyricist => 'Manunulat ng liriko';

  @override
  String get adminMetadataPersonKindArranger => 'Arranger';

  @override
  String get adminMetadataPersonKindEngineer => 'Engineer';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Lumikha';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artist ng album';

  @override
  String get adminMetadataPersonKindAuthor => 'May-akda';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrador';

  @override
  String get adminMetadataPersonKindPenciller => 'Penciller';

  @override
  String get adminMetadataPersonKindInker => 'Inker';

  @override
  String get adminMetadataPersonKindColorist => 'Colorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Letterer';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Artist ng pabalat';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Tagapagsalin';

  @override
  String get adminMetadataPersonKindNarrator => 'Tagapagsalaysay';

  @override
  String get adminMetadataAirDays => 'Mga araw ng pagpapalabas';

  @override
  String get adminMetadataLockItem =>
      'I-lock ang item na ito upang maiwasan ang mga pagbabago sa metadata sa hinaharap';

  @override
  String get adminMetadataEnabledFields => 'Mga Naka-enable na Field';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'I-uncheck ang isang field upang i-lock ito at maiwasan ang pagbabago ng data nito.';

  @override
  String get adminMetadataLockFieldName => 'Pangalan';

  @override
  String get adminMetadataLockFieldOverview => 'Pangkalahatang-ideya';

  @override
  String get adminMetadataLockFieldGenres => 'Mga genre';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Rating ng magulang';

  @override
  String get adminMetadataLockFieldCast => 'Mga tao';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Mga lokasyon ng produksyon';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Lugar ng kapanganakan';

  @override
  String get adminMetadataLockFieldRuntime => 'Runtime';

  @override
  String get adminMetadataLockFieldStudios => 'Mga studio';

  @override
  String get adminMetadataLockFieldTags => 'Mga tag';

  @override
  String get adminMetadataGenres => 'Mga genre';

  @override
  String get adminMetadataTags => 'Mga tag';

  @override
  String get adminMetadataStudios => 'Mga studio';

  @override
  String get adminMetadataPeople => 'Mga tao';

  @override
  String get adminMetadataAddGenre => 'Magdagdag ng genre';

  @override
  String get adminMetadataAddTag => 'Magdagdag ng tag';

  @override
  String get adminMetadataAddStudio => 'Magdagdag ng studio';

  @override
  String get adminMetadataAddPerson => 'Magdagdag ng Tao';

  @override
  String get adminMetadataEditPerson => 'I-edit ang Tao';

  @override
  String get adminMetadataRole => 'Tungkulin';

  @override
  String get adminMetadataImagePrimary => 'Pangunahin';

  @override
  String get adminMetadataImageBackdrop => 'Backdrop';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'hinlalaki';

  @override
  String get adminMetadataProvider => 'Provider';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Na-update ang larawang $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Na-upload ang larawang $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Tinanggal ang larawang $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nabigong i-download ang larawan: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nabigong basahin ang napiling larawan';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nabigong i-upload ang larawan: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Tanggalin ang larawang $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Inaalis nito ang kasalukuyang larawan mula sa item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nabigong tanggalin ang larawan: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Pumili ng larawang $imageType';
  }

  @override
  String get adminMetadataUpload => 'Mag-upload';

  @override
  String get adminMetadataUpdate => 'I-update';

  @override
  String get adminMetadataRemoteImage => 'Malayong larawan';

  @override
  String get adminPluginsInstalled => 'Naka-install';

  @override
  String get adminPluginsCatalog => 'Catalog';

  @override
  String get adminPluginsActive => 'Aktibo';

  @override
  String get adminPluginsRestart => 'I-restart';

  @override
  String get adminPluginsRestartRequired => 'Kailangan ng restart';

  @override
  String get adminPluginsNoSearchResults =>
      'Walang mga plugin na tumutugma sa iyong paghahanap';

  @override
  String get adminPluginsNoneInstalled => 'Walang naka-install na plugin';

  @override
  String get adminPluginsNoneActive => 'Walang aktibong plugin';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Walang plugin na nangangailangan ng pag-restart ng server';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'May available na update: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Available ang update';

  @override
  String get adminPluginsPendingRemoval =>
      'Nakabinbing pag-alis pagkatapos ng pag-restart';

  @override
  String get adminPluginsChangesPending =>
      'Nakabinbing pag-restart ang mga pagbabago';

  @override
  String get adminPluginsEnable => 'Paganahin';

  @override
  String get adminPluginsDisable => 'Huwag paganahin';

  @override
  String get adminPluginsInstallUpdate => 'I-install ang update';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'I-install ang update (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Walang mga pakete na tumutugma sa iyong paghahanap';

  @override
  String get adminPluginsCatalogEmpty => 'Walang available na package';

  @override
  String adminPluginsInstalling(String name) {
    return 'Ini-install ang \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimental na Pagsasama';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Eksperimento pa rin ang pagsasama ng mga setting ng plugin. Ang ilang mga field o layout ay maaaring hindi pa mag-render nang tama.';

  @override
  String get adminPluginDetailToggle404 =>
      'Nabigong i-toggle ang plugin. Hindi mahanap ng server ang bersyon ng plugin na ito. Subukan ang pag-refresh ng mga plugin, pagkatapos ay subukang muli.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Nabigong i-toggle ang plugin. Pakisuri ang mga log ng server para sa mga detalye.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Mga Setting ng $name';
  }

  @override
  String get adminPluginDetailDetails => 'Mga Detalye';

  @override
  String get adminPluginDetailDeveloper => 'Developer';

  @override
  String get adminPluginDetailRepository => 'Imbakan';

  @override
  String get adminPluginDetailBundled => 'Naka-bundle';

  @override
  String get adminPluginDetailEnablePlugin => 'Paganahin ang Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kinakailangan ang pag-restart ng server para magkabisa ang mga pagbabago.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Aalisin ang plugin na ito pagkatapos mag-restart ang server.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ang plugin na ito ay hindi gumagana at maaaring hindi gumana nang tama.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ang plugin na ito ay hindi sinusuportahan ng kasalukuyang bersyon ng server.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ang plugin na ito ay pinalitan ng isang mas bagong bersyon.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nabigong i-load ang mga repository: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Alisin ang Repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Sigurado ka bang gusto mong alisin ang \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Alisin';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nabigong i-save ang mga repository: $error';
  }

  @override
  String get adminReposEmpty => 'Walang na-configure na mga repository';

  @override
  String get adminReposEmptySubtitle =>
      'Magdagdag ng repository upang mag-browse ng mga magagamit na plugin';

  @override
  String get adminReposUnnamed => '(walang pangalan)';

  @override
  String get adminReposEditTitle => 'I-edit ang Repository';

  @override
  String get adminReposAddTitle => 'Magdagdag ng Repository';

  @override
  String get adminReposUrl => 'URL ng imbakan';

  @override
  String get adminReposNameHint => 'hal. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Di-wastong URL';

  @override
  String get adminGeneralSettingsTitle => 'Mga Pangkalahatang Setting';

  @override
  String get adminGeneralMetadataLanguage => 'Ginustong wika ng metadata';

  @override
  String get adminGeneralMetadataLanguageHint => 'hal. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Ginustong metadata na bansa';

  @override
  String get adminGeneralMetadataCountryHint => 'hal. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Concurrency ng library scan';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limitasyon ng parallel image encoding';

  @override
  String get adminUnknownError => 'Hindi kilalang error';

  @override
  String get adminBrowse => 'Mag-browse';

  @override
  String get adminCloseBrowser => 'Isara ang browser';

  @override
  String get adminNetworkingTitle => 'Networking';

  @override
  String get adminNetworkingRestartWarning =>
      'Ang mga pagbabago sa mga setting ng networking ay maaaring mangailangan ng pag-restart ng server.';

  @override
  String get adminNetworkingEnableHttps => 'Paganahin ang HTTPS';

  @override
  String get adminNetworkingAddressHint => 'hal. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Mga kilalang proxy';

  @override
  String get adminNetworkingProxyHint => 'hal. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Whitelist';

  @override
  String get adminNetworkingBlacklist => 'Blacklist';

  @override
  String get adminNetworkingAddEntry => 'Magdagdag ng entry';

  @override
  String get adminBrandingTitle => 'Pagba-brand';

  @override
  String get adminBrandingLoginDisclaimer => 'Disclaimer sa pag-login';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML na ipinapakita sa ibaba ng login form';

  @override
  String get adminBrandingCustomCss => 'Custom na CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Inilapat ang custom na CSS sa web interface';

  @override
  String get adminBrandingEnableSplash => 'Paganahin ang splash screen';

  @override
  String get adminBrandingSplashUpload => 'Mag-upload ng larawan';

  @override
  String get adminBrandingSplashUploaded => 'Na-update ang splashscreen';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nabigong i-upload ang splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Naalis ang splashscreen';

  @override
  String get adminBrandingNoSplash => 'Walang custom na splashscreen';

  @override
  String get adminPlaybackHwAccel => 'Pagpapabilis ng Hardware';

  @override
  String get adminPlaybackHwAccelLabel => 'Pagpapabilis ng hardware';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Paganahin ang pag-encode ng hardware';

  @override
  String get adminPlaybackQsvDevice => 'QSV device';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'I-enable ang enhanced NVDEC decoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Piliin ang system native hardware decoder';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC decoding';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 decoding';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-bit decoding';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit decoding';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardware encoding';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Payagan ang HEVC encoding';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Payagan ang AV1 encoding';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'I-enable ang Intel low-power H.264 encoder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'I-enable ang Intel low-power HEVC encoder';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'I-enable ang tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'I-enable ang VPP tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'I-enable ang VideoToolbox tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algorithm ng tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Mode ng tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Range ng tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturation ng tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Peak ng tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter ng tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Brightness ng VPP tone mapping';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contrast ng VPP tone mapping';

  @override
  String get adminPlaybackEncoderPreset => 'Encoder preset';

  @override
  String get adminPlaybackH264Crf => 'H.264 encoding CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) encoding CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Paraan ng deinterlace';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Doblehin ang frame rate kapag nagde-deinterlace';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'I-enable ang audio VBR encoding';

  @override
  String get adminPlaybackDownmixBoost => 'Audio downmix boost';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo downmix algorithm';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Max na laki ng muxing queue';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Encoding';

  @override
  String get adminPlaybackEncodingThreads => 'Pag-encode ng mga thread';

  @override
  String get adminPlaybackFallbackFont => 'Paganahin ang fallback na font';

  @override
  String get adminPlaybackFallbackFontPath => 'Fallback font path';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Mga Audiobook';

  @override
  String get adminStreamingBitrateLimit =>
      'Malayong limitasyon sa bitrate ng kliyente (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Mag-iwan ng walang laman o 0 para sa walang limitasyon';

  @override
  String get adminTrickplayHwAccel => 'Paganahin ang hardware acceleration';

  @override
  String get adminTrickplayHwEncoding => 'Paganahin ang pag-encode ng hardware';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'I-enable ang key frame only extraction';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Mas mabilis ngunit mas mababang katumpakan';

  @override
  String get adminTrickplayNonBlocking => 'Hindi Pagba-block';

  @override
  String get adminTrickplayBlocking => 'Hinaharang';

  @override
  String get adminTrickplayPriorityHigh => 'Mataas';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Higit sa Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Mas mababa sa Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Idle';

  @override
  String get adminTrickplayImageSettings => 'Mga Setting ng Larawan';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Gaano kadalas kumuha ng mga frame';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Mga lapad ng pixel na pinaghihiwalay ng kuwit (hal. 320)';

  @override
  String get adminTrickplayQuality => 'Kalidad';

  @override
  String get adminTrickplayQScale => 'Sukat ng kalidad';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Mas mababang halaga = mas mahusay na kalidad, mas malalaking file';

  @override
  String get adminTrickplayJpegQuality => 'kalidad ng JPEG';

  @override
  String get adminTrickplayProcessing => 'Pinoproseso';

  @override
  String get adminTasksEmpty => 'Walang nakitang nakaiskedyul na gawain';

  @override
  String get adminTasksNoFilterMatch =>
      'Walang mga gawain na tumutugma sa kasalukuyang filter';

  @override
  String get adminTaskCancelling => 'Kinakansela...';

  @override
  String get adminTaskRunning => 'Tumatakbo...';

  @override
  String get adminTaskNeverRun => 'Huwag tumakbo';

  @override
  String get adminTaskStop => 'Ihinto';

  @override
  String get adminRunningTasks => 'Mga Tumatakbong Task';

  @override
  String get adminTaskRun => 'Takbo';

  @override
  String get adminTaskDetailLastExecution => 'Huling Pagbitay';

  @override
  String get adminTaskDetailStarted => 'Nagsimula';

  @override
  String get adminTaskDetailEnded => 'Natapos na';

  @override
  String get adminTaskDetailDuration => 'Tagal';

  @override
  String get adminTaskDetailErrorLabel => 'Error:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Araw-araw nang $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Tuwing $day nang $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Sa pagsisimula ng application';

  @override
  String get adminTaskTriggerTypeDaily => 'Araw-araw';

  @override
  String get adminTaskTriggerTypeWeekly => 'Linggu-linggo';

  @override
  String get adminTaskTriggerTypeInterval => 'Sa isang pagitan';

  @override
  String get adminTaskTriggerIntervalLabel => 'Pagitan';

  @override
  String get adminTaskTriggerEveryHour => 'Bawat oras';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na oras',
      one: '1 oras',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Oras';

  @override
  String get adminActivityJustNow => 'Ngayon lang';

  @override
  String get adminActivityLastHour => 'Huling oras';

  @override
  String get adminActivityToday => 'Ngayong araw';

  @override
  String get adminActivityYesterday => 'Kahapon';

  @override
  String get adminActivityOlder => 'Mas matanda';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d ang nakalipas';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h ang nakalipas';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m ang nakalipas';
  }

  @override
  String get adminActivityNow => 'ngayon';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'I-configure ang pagbuo ng trickplay na larawan para sa mga thumbnail ng preview ng paghahanap.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Pampublikong HTTPS port';

  @override
  String get adminNetworkingBaseUrl => 'Base URL';

  @override
  String get adminNetworkingBaseUrlHint => 'hal. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Public HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Mangailangan ng HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'I-redirect ang lahat ng remote request sa HTTPS. Walang epekto kung walang valid na certificate ang server.';

  @override
  String get adminNetworkingCertPassword => 'Password ng certificate';

  @override
  String get adminNetworkingEnableIpv4 => 'I-enable ang IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'I-enable ang IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Mga LAN network';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Remote IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API device';

  @override
  String get adminPlaybackAutomatic => '0 = awtomatiko';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transcoding temp path';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Payagan ang pagtanggal ng segment';

  @override
  String get adminPlaybackSegmentKeep => 'Panatilihin ang segment (segundo)';

  @override
  String get adminPlaybackThrottleBuffering => 'Pag-buffer ng throttle';

  @override
  String get adminPlaybackThrottleDelay => 'Throttle delay (segundo)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Payagan ang subtitle extraction on the fly';

  @override
  String get adminResumeMinPct => 'Minimum na porsyento ng resume';

  @override
  String get adminResumeMinPctSubtitle =>
      'Ang nilalaman ay dapat i-play na lampas sa porsyentong ito upang i-save ang pag-unlad';

  @override
  String get adminResumeMaxPct => 'Pinakamataas na porsyento ng resume';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Ang nilalaman ay itinuturing na ganap na nilalaro pagkatapos ng porsyentong ito';

  @override
  String get adminResumeMinDuration => 'Minimum na tagal ng resume (segundo)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Ang mga item na mas maikli kaysa dito ay hindi na maibabalik';

  @override
  String get adminTrickplayScanBehavior => 'Pag-uugali ng pag-scan';

  @override
  String get adminTrickplayProcessPriority => 'Priyoridad sa proseso';

  @override
  String get adminTrickplayTileWidth => 'Lapad ng tile';

  @override
  String get adminTrickplayTileHeight => 'Taas ng tile';

  @override
  String get adminTrickplayProcessThreads => 'Iproseso ang mga thread';

  @override
  String get adminTrickplayWidthResolutions => 'Mga resolusyon ng lapad';

  @override
  String get adminMetadataDefault => 'Default';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Na-update ang uri ng nilalaman';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nabigong i-update ang content type: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Mabagal na threshold ng pagtugon (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'I-enable ang mga babala sa mabagal na tugon';

  @override
  String get adminGeneralQuickConnect => 'I-enable ang Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Mga Path';

  @override
  String get adminGeneralSectionPerformance => 'Performance';

  @override
  String get adminGeneralCachePath => 'Cache path';

  @override
  String get adminGeneralMetadataPath => 'path ng metadata';

  @override
  String get adminGeneralServerName => 'Pangalan ng server';

  @override
  String get adminGeneralDisplayLanguage => 'Gustong wika ng display';

  @override
  String get adminSettingsLoadFailed => 'Nabigong i-load ang mga setting';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nabigong i-update ang mga mapping: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Limitasyon sa oras: $duration';
  }

  @override
  String get folders => 'Mga folder';

  @override
  String get libraries => 'Mga library';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Hindi pinagana ang SyncPlay';

  @override
  String get syncPlayDisabledMessage =>
      'Paganahin ang SyncPlay sa Mga Setting upang magamit ang naka-synchronize na pag-playback.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Hindi suportado ang server';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Ang SyncPlay ay nangangailangan ng isang Jellyfin server. Hindi ito sinusuportahan ng kasalukuyang server.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Pangkat';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay pangkat';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# na kalahok',
      one: '# kalahok',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Huwag pansinin ang paghihintay';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Huwag hawakan ang grupo habang buffer ang device na ito';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Magpatuloy nang lokal nang hindi naghihintay ng mabagal na miyembro';

  @override
  String get syncPlayRepeat => 'Ulitin';

  @override
  String get syncPlayRepeatSubtitle =>
      'I-replay ang isang item o ang buong pila';

  @override
  String get syncPlayRepeatOne => 'Isa';

  @override
  String get syncPlayShuffleSubtitle =>
      'I-play ang pila nang sunod-sunod o naka-shuffle';

  @override
  String get syncPlayShuffleModeShuffled => 'Binasa';

  @override
  String get syncPlayShuffleModeSorted => 'Inayos';

  @override
  String get syncPlayParticipantYou => 'Ikaw';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'wala pang nakapila';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Maaaring sumali ang iba mula sa kanilang screen ng SyncPlay habang umiiral ang grupong ito.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'I-sync ang kasalukuyang queue ng playback';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Palitan ang pila ng pangkat ng kung ano ang lokal na naglalaro';

  @override
  String get syncPlayLeaveGroup => 'Umalis sa grupo';

  @override
  String get syncPlayGroupQueue => 'Pila ng grupo';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Maglaro ngayon';

  @override
  String get syncPlayCreateNewGroup => 'Gumawa ng bagong grupo';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Manood nang sabay kasama ang lahat ng sasali';

  @override
  String get syncPlayGroupName => 'Pangalan ng grupo';

  @override
  String get syncPlayDefaultGroupName => 'Aking SyncPlay Group';

  @override
  String get syncPlayCreateGroup => 'Lumikha ng pangkat';

  @override
  String get syncPlayAvailableGroups => 'Magagamit na mga grupo';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Mga available na grupo · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Walang available na grupo';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Lalabas dito ang mga grupong gagawin ng ibang tao sa server na ito.';

  @override
  String get syncPlayJoinGroupQuestion => 'Sumali sa SyncPlay group?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Maaaring palitan ng pagsali sa isang pangkat ng SyncPlay ang iyong kasalukuyang pila sa pag-playback. Magpatuloy?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Maaaring mapalitan ng pagsali sa grupo ang kasalukuyan mong pila ng pag-play.';

  @override
  String get syncPlayJoin => 'Sumali';

  @override
  String get syncPlayStateIdle => 'Idle';

  @override
  String get syncPlayStateWaiting => 'Naghihintay';

  @override
  String get syncPlayStatePaused => 'Naka-pause';

  @override
  String get syncPlayStatePlaying => 'Naglalaro';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'Sumali si $userName sa SyncPlay group';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return 'Umalis si $userName sa SyncPlay group';
  }

  @override
  String get syncPlayAccessDeniedTitle =>
      'Tinanggihan ang pag-access sa SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Wala kang access sa isa o higit pang mga item sa pangkat ng SyncPlay na ito. Hilingin sa may-ari ng grupo na i-verify ang mga pahintulot sa library o pumili ng ibang queue.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Nagsi-sync ng playback sa $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Hindi available ang paghahanap gamit ang boses.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Nabigo ang Dolby Vision Direct Play';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Nabigong magsimula ang direktang pag-play para sa Dolby Vision stream na ito. Subukang muli gamit ang transcode ng server?';

  @override
  String get retryWithTranscode => 'Subukang muli gamit ang transcode';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Hindi Sinusuportahan ang Dolby Vision';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Hindi ma-decode ng device na ito nang direkta ang nilalaman ng Dolby Vision. Gumamit ng HDR10 fallback o humiling ng server transcoding.';

  @override
  String get rememberMyChoice => 'Tandaan ang aking pinili';

  @override
  String get playHdr10Fallback => 'Maglaro ng HDR10 fallback';

  @override
  String get requestTranscode => 'Humiling ng transcode';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# na row ang natuklasan',
      one: '# row ang natuklasan',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tingnan Lahat';

  @override
  String get noItems => 'Walang item';

  @override
  String get switchUser => 'Lumipat ng User';

  @override
  String get remoteControl => 'Remote Control';

  @override
  String get mediaBarLoading => 'Nilo-load ang media bar...';

  @override
  String get mediaBarError => 'Nabigong mag-load ang media bar';

  @override
  String get offlineServerUnavailable =>
      'Nakakonekta sa internet, ngunit hindi available ang kasalukuyang server.';

  @override
  String get offlineNoInternet =>
      'Offline ka. Tanging na-download na nilalaman ang available.';

  @override
  String get offlineFileNotAvailable => 'Hindi available ang file';

  @override
  String get offlineSwitchServer => 'Lumipat ng Server';

  @override
  String get offlineSavedMedia => 'Naka-save na Media';

  @override
  String get offlineBannerTitle => 'Offline ka';

  @override
  String get offlineBannerSubtitle => 'Ipinapakita ang iyong mga download';

  @override
  String get serverUnreachableBannerTitle => 'Hindi maabot ang iyong server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Nagpe-play mula sa mga download hanggang sa bumalik ito';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Remote Playback';

  @override
  String castControlFailed(String error) {
    return 'Nabigo ang kontrol ng cast: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Mga Kontrol ng $kind';
  }

  @override
  String get castDeviceVolume => 'Dami ng Device';

  @override
  String get castVolumeUnavailable => 'Hindi magagamit';

  @override
  String castStopKind(String kind) {
    return 'Ihinto ang $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Mga subtitle';

  @override
  String get pinConfirmTitle => 'Kumpirmahin ang PIN';

  @override
  String get pinSetTitle => 'Itakda ang PIN';

  @override
  String get pinEnterTitle => 'Ilagay ang PIN';

  @override
  String get pinReenterToConfirm =>
      'Ipasok muli ang iyong PIN upang kumpirmahin';

  @override
  String pinEnterNDigit(int length) {
    return 'Maglagay ng $length-digit na PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Ilagay ang iyong $length-digit na PIN';
  }

  @override
  String get kidsMode => 'Pambatang Mode';

  @override
  String get kidsModeSubtitle =>
      'Pasimplehin ang app at i-lock ang paglabas gamit ang PIN';

  @override
  String get kidsModeExit => 'Lumabas sa Kids Mode';

  @override
  String get kidsModeExitSubtitle =>
      'Ilagay ang iyong PIN para ibalik ang buong app';

  @override
  String get kidsModeNoPin =>
      'Walang Kids Mode PIN sa device na ito, kaya mananatiling naka-on ang Kids Mode. I-clear ang data ng app para i-off ito.';

  @override
  String get kidsShowsTitle => 'Mga Palabas Ko';

  @override
  String get kidsShowsSayIt => 'Sabihin mo';

  @override
  String get kidsShowsSpellIt => 'I-spell mo';

  @override
  String get kidsShowsEmpty => 'Wala pang palabas dito';

  @override
  String get kidsSpellPickLetter => 'Pumili ng letra';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Walang may pangalang “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Subukan ang ibang letra, o pumili sa mga ito';

  @override
  String get kidsMoviesTitle => 'Mga Pelikula Ko';

  @override
  String get kidsMoviesEmpty => 'Wala pang pelikula dito';

  @override
  String get kidsGamesTitle => 'Mga Laro Ko';

  @override
  String get kidsGamesEmpty => 'Wala pang laro dito';

  @override
  String kidsHomeGreeting(String name) {
    return 'Kumusta, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Tanungin si $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Nagpapadala ng mensahe sa kanila para i-off ang Kids Mode';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first o $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Hinihintay ang sagot ni $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return 'Pumayag si $title';
  }

  @override
  String kidsModeAskNo(String title) {
    return 'Hindi muna, sabi ni $title';
  }

  @override
  String get kidsModeAskEnded =>
      'Walang sumagot. Puwede kang magtanong ulit mamaya.';

  @override
  String get kidsModeAskFailed => 'Hindi naipadala ang mensahe. Subukan ulit.';

  @override
  String kidsAskTitle(String name) {
    return 'Gusto ni $name na umalis sa Kids Mode';
  }

  @override
  String kidsAskBody(String name) {
    return 'Kapag inaprubahan, mag-o-off ang Kids Mode sa device na ginagamit ni $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Nag-o-off na ang Kids Mode para kay $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Nananatiling naka-on ang Kids Mode para kay $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'Sumagot na si $title';
  }

  @override
  String get kidsAskGone => 'Tapos na ang kahilingang ito';

  @override
  String get kidsAskInKidsMode =>
      'Nasa Kids Mode ang device na ito, kaya kailangang sumagot ang isang nakatatanda sa sarili niyang device.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Ilagay ang Kids Mode PIN upang lumipat kay $name';
  }

  @override
  String get kidsPlayerWords => 'Mga salita sa screen';

  @override
  String get kidsPlayerAlmostDone => 'Malapit nang matapos!';

  @override
  String get pinIncorrect => 'Maling PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Masyadong maraming pagsubok. Subukan muli sa loob ng $wait.';
  }

  @override
  String get pinMismatch => 'Hindi tugma ang mga PIN';

  @override
  String get pinForgot => 'Nakalimutan ang PIN?';

  @override
  String get pinClear => 'I-clear';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized =>
      'Pinahintulutan ang kahilingan sa Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Ang Quick Connect code ay hindi wasto o nag-expire.';

  @override
  String get quickConnectNotSupported =>
      'Ang Quick Connect ay hindi suportado sa server na ito.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nabigong pahintulutan ang Quick Connect code.';

  @override
  String get quickConnectDisabled =>
      'Naka-disable ang Quick Connect sa server na ito.';

  @override
  String get quickConnectForbidden =>
      'Hindi maaaring pahintulutan ng iyong account ang kahilingan sa Quick Connect na ito.';

  @override
  String get quickConnectNotFound =>
      'Hindi nahanap ang Quick Connect code. Subukan ang isang bagong code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Nabigo ang Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Ipasok ang code';

  @override
  String get quickConnectAuthorize => 'Pahintulutan';

  @override
  String remoteCommandFailed(String error) {
    return 'Nabigo ang command: $error';
  }

  @override
  String get remoteControlTitle => 'Remote Control';

  @override
  String get remoteFailedToLoadSessions => 'Nabigong i-load ang mga session';

  @override
  String get remoteNoSessions => 'Walang nakokontrol na mga session';

  @override
  String get remoteStartPlayback => 'Simulan ang pag-playback sa ibang device';

  @override
  String get unknownUser => 'Hindi kilala';

  @override
  String get unknownItem => 'Hindi kilala';

  @override
  String get remoteNothingPlaying => 'Walang naglalaro sa session na ito';

  @override
  String get castingStarted => 'Nagsimula ang pag-cast sa napiling device';

  @override
  String castingFailed(String error) {
    return 'Nabigong simulan ang casting: $error';
  }

  @override
  String get noRemoteDevices => 'Walang available na remote playback device.';

  @override
  String get noRemoteDevicesIos =>
      'Walang available na remote playback device.\n\nSa iOS, maaaring hindi available ang mga target ng AirPlay sa simulator.';

  @override
  String get trackActionPlayNext => 'I-play Susunod';

  @override
  String get trackActionViewDetails => 'Tingnan ang mga Detalye';

  @override
  String get trackActionAddToQueue => 'Idagdag sa Queue';

  @override
  String get trackActionAddToPlaylist => 'Idagdag sa Playlist';

  @override
  String get trackActionCancelDownload => 'Kanselahin ang Pag-download';

  @override
  String get trackActionDeleteFromPlaylist => 'Tanggalin sa Playlist';

  @override
  String get trackActionMoveUp => 'Ilipat Pataas';

  @override
  String get trackActionMoveDown => 'Ilipat Pababa';

  @override
  String get trackActionRemoveFromFavorites => 'Alisin sa Mga Paborito';

  @override
  String get trackActionAddToFavorites => 'Idagdag sa Mga Paborito';

  @override
  String get trackActionGoToAlbum => 'Pumunta sa Album';

  @override
  String get trackActionGoToArtist => 'Pumunta sa Artist';

  @override
  String trackActionDownloading(String name) {
    return 'Nagda-download ng $name...';
  }

  @override
  String get trackActionDeletedFile => 'Tinanggal ang na-download na file';

  @override
  String get trackActionDeleteFileFailed =>
      'Hindi matanggal ang na-download na file';

  @override
  String get shuffleBy => 'Balasahin Ni';

  @override
  String get shuffleLibrary => 'Library';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Pagpapakita';

  @override
  String get posterImageType => 'Uri ng Larawan';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Thumbnail';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Nabigong idagdag sa playlist';

  @override
  String get playlistCreateFailed => 'Nabigong gumawa ng playlist';

  @override
  String get playlistNew => 'Bagong Playlist';

  @override
  String get playlistCreate => 'Lumikha';

  @override
  String get playlistCreateNew => 'Gumawa ng Bagong Playlist';

  @override
  String get playlistNoneFound => 'Walang nakitang mga playlist';

  @override
  String get addToPlaylist => 'Idagdag sa Playlist';

  @override
  String get removeFromPlaylist => 'Tanggalin sa Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Tanggalin ang $item mula sa $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Nabigong tanggalin sa playlist';

  @override
  String get lyricsNotAvailable => 'Walang available na lyrics';

  @override
  String get upNext => 'Susunod';

  @override
  String get playNext => 'I-play Susunod';

  @override
  String get stillWatchingContent =>
      'Na-pause ang pag-playback. Nanonood ka pa ba?';

  @override
  String get stillWatchingStop => 'Ihinto';

  @override
  String get stillWatchingContinue => 'Magpatuloy';

  @override
  String skipSegment(String segment) {
    return 'Laktawan ang $segment';
  }

  @override
  String get liveTv => 'Live na TV';

  @override
  String get continueWatchingAndNextUp => 'Magpatuloy sa Panonood at Susunod';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Nagda-download ng $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Nagda-download ng $fileName';
  }

  @override
  String get nextEpisode => 'Susunod na Episode';

  @override
  String get moreFromThisSeason => 'Higit Pa Mula sa Season na Ito';

  @override
  String get playerTooltipPlaybackSpeed => 'Bilis ng playback';

  @override
  String get playerTooltipCastControls => 'Mga kontrol sa cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Ipasok ang fullscreen';

  @override
  String get playerTooltipExitFullscreen => 'Lumabas sa fullscreen';

  @override
  String get playerTooltipFloatOnTop => 'Lutang sa itaas';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Huwag paganahin ang float sa itaas';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Lumabas sa picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture =>
      'Nagpe-play sa picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'I-lock ang landscape';

  @override
  String get playerTooltipUnlockOrientation => 'Payagan ang pag-ikot';

  @override
  String get playerTooltipPrevious => 'Nakaraan';

  @override
  String get playerTooltipSeekBack => 'Balikan';

  @override
  String get playerTooltipSeekForward => 'Humanap ng pasulong';

  @override
  String get playerTooltipMinimize => 'I-minimize ang player';

  @override
  String get miniPlayerOpenPlayer => 'Buksan ang player';

  @override
  String get contextMenuMarkWatched => 'Markahan bilang Napanood';

  @override
  String get contextMenuMarkUnwatched => 'Markahan bilang Hindi Napanood';

  @override
  String get contextMenuAddToFavorites => 'Idagdag sa Mga Paborito';

  @override
  String get contextMenuRemoveFromFavorites => 'Alisin sa Mga Paborito';

  @override
  String get contextMenuGoToSeason => 'Pumunta sa Season';

  @override
  String get contextMenuGoToSeries => 'Pumunta sa Serye';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Itago mula sa Continue Watching';

  @override
  String get contextMenuHideFromNextUp => 'Itago mula sa Next Up';

  @override
  String get contextMenuAddToCollection => 'Idagdag sa Collection';

  @override
  String get contextMenuRemoveFromCollection => 'Tanggalin sa Koleksyon';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Tanggalin ang $item sa $collection? Mananatili ito sa library mo.';
  }

  @override
  String get removeFromCollectionFailed => 'Nabigong tanggalin sa koleksyon';

  @override
  String get settingsAdministrationSubtitle =>
      'I-access ang panel ng pangangasiwa ng server';

  @override
  String get settingsDynamicContent => 'Dynamic na Nilalaman';

  @override
  String get settingsDynamicContentSubtitle =>
      'Media Bar at mga visual na overlay';

  @override
  String get settingsAboutSubtitle =>
      'Bersyon ng app, legal na impormasyon, at mga kredito';

  @override
  String get settingsSortServersBy => 'Pagbukud-bukurin ang mga Server Ayon sa';

  @override
  String get settingsLastUsed => 'Huling Ginamit';

  @override
  String get settingsAlphabetical => 'Alpabetiko';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Payagan ang mga self-signed na certificate';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Pagkatiwalaan ang mga server na gumagamit ng self-signed o private-CA na TLS certificate. I-enable lang para sa mga server na kontrolado mo. Ide-disable nito ang certificate validation para sa lahat ng koneksyon.';

  @override
  String get untrustedServerCertificate =>
      'Hindi pinagkakatiwalaan ang certificate ng server na ito. Kung sarili mo itong server at gumagamit ng self-signed o pribadong certificate, maaari mo itong payagan dito.';

  @override
  String get clientCertTitle => 'Client certificate';

  @override
  String clientCertHost(String host) {
    return 'Certificate para sa $host';
  }

  @override
  String get clientCertChooseFile => 'Pumili ng file';

  @override
  String get clientCertPassword => 'Password ng certificate';

  @override
  String get clientCertStartUpload => 'Ipadala mula sa telepono';

  @override
  String get clientCertUploadHint =>
      'I-scan ang code na ito gamit ang iyong telepono, o buksan ang address sa browser nito, pagkatapos ay piliin ang file at ilagay ang password nito.';

  @override
  String get clientCertStopUpload => 'Ihinto ang paghihintay';

  @override
  String get clientCertNoFileData => 'Hindi mabasa ang file. Subukan muli.';

  @override
  String get clientCertPickFailed => 'Hindi mabuksan ang tagapili ng file.';

  @override
  String get clientCertUploadFailed =>
      'Hindi masimulan ang page sa pag-upload. Subukan muli.';

  @override
  String get clientCertNoSecureStorage =>
      'Walang ligtas na storage ang device na ito, kaya hindi mai-save ang certificate. Sa Linux, i-install ang libsecret at subukan muli.';

  @override
  String get clientCertDecodeFailed =>
      'Hindi mabasa ang file na iyon bilang certificate. Tiyaking .p12 o .pfx ito.';

  @override
  String get clientCertWrongPassword =>
      'Hindi nabubuksan ng password na iyon ang certificate na ito.';

  @override
  String get clientCertRequired =>
      'Kailangan ng server na ito ng client certificate (mTLS). Magdagdag ng isa para sa host na ito upang magpatuloy.';

  @override
  String clientCertExpired(String date) {
    return 'Nag-expire ang certificate para sa server na ito noong $date. Palitan ito upang magpatuloy.';
  }

  @override
  String get clientCertAddButton => 'Magdagdag ng client certificate';

  @override
  String get settingsClientCertificates => 'Mga client certificate';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Mga certificate na ipinapakita ng app na ito sa mga server na nangangailangan nito (mTLS)';

  @override
  String get clientCertSubject => 'Subject';

  @override
  String clientCertExpires(String date) {
    return 'Mag-e-expire sa $date';
  }

  @override
  String get clientCertReplace => 'Palitan';

  @override
  String get clientCertAdd => 'Magdagdag ng certificate';

  @override
  String get clientCertAddHostPrompt =>
      'Aling server host ang nangangailangan ng certificate?';

  @override
  String get itemBlockedByParentalControls => 'Hindi ito available';

  @override
  String get blockedRatingsCeilingHint =>
      'Kapag nag-block ng rating, maba-block din ang lahat ng mas matindi rito.';

  @override
  String get blockedRatingsUnrankedSection => 'Ito lang mismo ang hinaharangan';

  @override
  String get settingsHomePage => 'Home Page';

  @override
  String get settingsTwentyFourHourClock => '24-Oras na Orasan';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gumamit ng 24 na oras na pag-format ng oras saanman ipinapakita ang orasan';

  @override
  String get settingsDateFormat => 'Format ng Petsa';

  @override
  String get settingsDateFormatDescription =>
      'Pumili sa pagitan ng buwan-araw, araw-buwan, o default ng locale para sa kalendaryo at mga petsa ng paglabas';

  @override
  String get dateFormatSystem => 'Default ng Locale';

  @override
  String get dateFormatMonthDay => 'Buwan / Araw (Nob 10)';

  @override
  String get dateFormatDayMonth => 'Araw / Buwan (10 Nob)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Ipakita ang shuffle button sa navigation bar';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Ipakita ang pindutan ng genre sa navigation bar';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Ipakita ang pindutan ng mga paborito sa navigation bar';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Ipakita ang button ng Live TV sa navigation bar kapag may library ng Live TV ang server';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Ipakita ang pindutan ng mga aklatan sa navigation bar';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Ipakita ang Seerr button sa navigation bar';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Palaging ipakita ang mga text label sa itaas na navigation bar';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'I-toggle ang visibility ng home page sa bawat library. I-restart ang Moonfin para magkabisa ang mga pagbabago.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Media Bar at Local Previews';

  @override
  String get settingsVisualOverlays => 'Mga Visual na Overlay';

  @override
  String get settingsSeasonalSurprise => 'Pana-panahong Sorpresa';

  @override
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Maglaro gamit ang mga native core sa halip na web player ng EmulatorJS';

  @override
  String get emulatorCores => 'Mga Core ng Emulator';

  @override
  String get emulatorCoresSubtitle =>
      'Mag-download ng mga system upang maglaro nang native';

  @override
  String get emulatorCoresDescription =>
      'Piliin kung aling mga system ang ii-install. Ibinibigay ng proyektong libretro ang mga core upang tumakbo nang native ang mga laro sa halip na sa view ng browser.';

  @override
  String get emulatorCoreDownloading => 'Nagda-download';

  @override
  String get emulatorCoreUnavailable => 'Hindi available para sa device na ito';

  @override
  String get emulatorCoreDownloadFailed =>
      'Hindi ma-download ang core. Suriin ang iyong koneksyon at subukan muli.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'I-reset ang mga setting ng $system sa mga default';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Na-reset na ang mga setting sa mga default.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Hindi ma-reset ang mga setting. Suriin ang iyong koneksyon at subukan muli.';

  @override
  String get downloadedGames => 'Mga Na-download na Laro';

  @override
  String get downloadedGamesSubtitle =>
      'Magbakante ng espasyong ginagamit ng mga file ng laro';

  @override
  String get downloadedGamesDescription =>
      'Kinokopya ang mga laro sa device na ito bago i-play ang mga ito. Tanggalin ang mga natapos mo na upang magbakante ng espasyo. Nananatili sa server ang mga save at hindi binubura.';

  @override
  String get downloadedGamesEmpty =>
      'Wala pang na-download na laro sa device na ito.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count laro, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Tanggalin Lahat';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Tanggalin ang $title sa device na ito? Ida-download muli ito sa susunod na laruin mo ito.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Tanggalin ang lahat ng na-download na laro sa device na ito? Ida-download muli ang mga ito sa susunod na laruin mo.';

  @override
  String get settingsHigh => 'Mataas';

  @override
  String get settingsLow => 'Mababa';

  @override
  String get settingsCustomPath => 'Custom na Path';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ipasok ang landas ng pag-download ng folder';

  @override
  String get settingsConcurrentDownloads => 'Mga Kasabay na Pag-download';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Pinakamataas na bilang ng mga item na ida-download nang sabay-sabay.';

  @override
  String get settingsAppInfo => 'IMPORMASYON NG APP';

  @override
  String get settingsReportAnIssue => 'Mag-ulat ng Isyu';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Buksan ang tracker ng isyu sa GitHub';

  @override
  String get settingsJoinDiscord => 'Sumali sa Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Makipag-chat sa komunidad';

  @override
  String get settingsJoinTheDiscord => 'Sumali sa Discord';

  @override
  String get settingsSupportMoonfin => 'Suportahan ang Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Mag-donate ng kape sa developer';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Mga lisensya';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Open-source na mga paunawa sa lisensya';

  @override
  String get settingsPrivacyPolicy => 'Patakaran sa Privacy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Paano pinangangasiwaan ng Moonfin ang iyong data';

  @override
  String get settingsCheckForUpdates => 'Tingnan ang Mga Update';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Tingnan ang pinakabagong release ng Moonfin';

  @override
  String get settingsBoth => 'pareho';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Balasahin ang Filter ng Uri ng Nilalaman';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Mga pagpipilian sa audio track, pagproseso, at passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automated playback at sequencing';

  @override
  String get settingsSyncplaySubtitle =>
      'Logic ng pag-synchronize para sa mga session ng grupo';

  @override
  String get settingsSkipIntrosAndOutros => 'Laktawan ang Intro at Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Mga Segment ng $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Media Segment Countdown';

  @override
  String get settingsProgressBar => 'Progress Bar';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsNone => 'Wala';

  @override
  String get settingsSkipButtonAutoHide =>
      'Awtomatikong Itago ang Button na Laktawan';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Awtomatikong itago ang button na Laktawan ang Intro at Outro pagkatapos ng ilang segundo.';

  @override
  String get settingsPromptUser => 'Itanong sa User';

  @override
  String get settingsSkip => 'Laktawan';

  @override
  String get settingsDoNothing => 'Walang Gawin';

  @override
  String get settingsMaxBitrateDescription =>
      'Takpan ang streaming bitrate. Ang nilalaman sa itaas ng threshold na ito ay ita-transcode upang magkasya.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limitahan ang maximum na resolution na hihilingin ng player. Ita-transcode pababa ang content na mas mataas ang resolution.';

  @override
  String get settingsPlayerZoomDescription =>
      'Paano dapat i-scale ang video upang magkasya sa screen.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Playback Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Piliin ang default na playback engine sa mga Android TV device. Nalalapat ang mga pagbabago sa susunod na session ng pag-playback.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (inirerekomenda)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (legacy)';

  @override
  String get settingsRedetectDisplay => 'Tukuyin muli ang display';

  @override
  String get settingsRedetectDisplayDescription =>
      'Tanungin muli ang TV kung aling mga format ng HDR ang sinusuportahan nito. Gamitin ito kung tina-transcode ang mga pamagat na Dolby Vision o HDR10 kung nahuling i-on ang TV o receiver.';

  @override
  String get settingsDisplayIsSdr => 'Hindi HDR ang TV ko';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Ihinto ang pagpapahayag ng suporta sa HDR para sa display na ito. Gamitin lang ito kung patuloy na nag-uulat ng HDR ang pagtukoy na hindi naman talaga maipakita ng iyong TV.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Muling natukoy ang display: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Walang natukoy na format ng HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Nai-save ang display bilang SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Fallback';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Gawi para sa mga pamagat ng Dolby Vision sa mga device na walang Dolby Vision decoding.';

  @override
  String get settingsAskEachTime => 'Magtanong sa bawat oras';

  @override
  String get settingsPreferHdr10Fallback => 'Mas gusto ang HDR10 fallback';

  @override
  String get settingsPreferServerTranscode =>
      'Mas gusto ang transcode ng server';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Direct Play';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kinokontrol kung ang Dolby Vision profile 7 na mga stream ng enhancement-layer ay dapat magdirekta ng pag-play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Naka-enable';

  @override
  String get settingsDisabledPreferTranscode => 'Naka-off';

  @override
  String get settingsResumeRewindDescription =>
      'Kapag ipinagpatuloy ang pag-playback (mula sa Magpatuloy sa Panonood o isang pahina ng item sa media), ilang segundo ang dapat i-rewound?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kapag ipinagpatuloy ang pag-playback pagkatapos pindutin ang pindutan ng pause, ilang segundo ang dapat i-rewound?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Ilang segundo upang tumalon pabalik pagkatapos pindutin ang rewind button.';

  @override
  String get settingsOneSecond => '1 segundo';

  @override
  String get settingsThreeSeconds => '3 segundo';

  @override
  String get settingsFortyFiveSeconds => '45 segundo';

  @override
  String get settingsSixtySeconds => '60 segundo';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Ilang segundo upang tumalon pasulong pagkatapos pindutin ang pindutan ng fast forward.';

  @override
  String get settingsHideControlsAfter => 'Itago ang mga Kontrol Pagkatapos ng';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kung gaano katagal mananatili sa screen ang mga kontrol ng player pagkatapos ng iyong huling pagpindot sa button, pag-tap o paggalaw ng mouse.';

  @override
  String get settingsHdrControlsDimming => 'Padilimin ang mga Kontrol sa HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Mas mukhang maliwanag ang puti kapag katabi ng HDR video, kaya didilim nang ganito ang mga kontrol ng player habang nagpe-play ito.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 sa panlabas na decoder';

  @override
  String get settingsCinemaMode => 'Cinema Mode';

  @override
  String get settingsCinemaModeSubtitle =>
      'Maglaro ng mga trailer/preroll bago ang isang pangunahing tampok';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode para sa mga episode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'I-play din ang mga preroll bago ang mga episode sa TV';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended ay nagpapakita ng isang buong card na may episode artwork at paglalarawan. Minimal ay nagpapakita ng isang compact countdown overlay. Ang hindi pinagana ay ganap na nagtatago ng prompt.';

  @override
  String get settingsShort => 'Maikli';

  @override
  String get settingsLong => 'Mahaba';

  @override
  String get settingsVeryLong => 'Napakahaba';

  @override
  String get settingsVideoStartDelay => 'Pagkaantala ng Pagsisimula ng Video';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Live na TV Direct';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Paganahin ang direktang pag-play para sa Live TV';

  @override
  String get settingsOpenGroups => 'Buksan ang Mga Grupo';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Lumikha, sumali, o pamahalaan ang mga pangkat ng SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'Naka-enable ang SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Paganahin ang mga feature sa panonood ng grupo';

  @override
  String get settingsSyncplayButton => 'Pindutan ng SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Ipakita ang SyncPlay button sa navigation bar';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Advanced na Pagwawasto';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'I-enable ang fine-grained sync logic';

  @override
  String get settingsSyncplaySyncCorrection => 'Pagwawasto ng Sync';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Awtomatikong isaayos ang pag-playback upang manatiling naka-sync';

  @override
  String get settingsSyncplaySpeedToSync => 'Bilis sa Pag-sync';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Gamitin ang pagsasaayos ng bilis ng pag-playback upang mag-sync';

  @override
  String get settingsSyncplaySkipToSync => 'Lumaktaw sa Sync';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Gamitin ang paghahanap upang mag-sync';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimum na Bilis ng Pagkaantala';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Pinakamataas na Bilis ng Pagkaantala';

  @override
  String get settingsSyncplaySpeedDuration => 'Bilis ng Tagal';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Pinakamababang Pagkaantala sa Paglaktaw';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Dagdag na Offset';

  @override
  String get onNow => 'Sa Ngayon';

  @override
  String get collections => 'Mga koleksyon';

  @override
  String get lastPlayed => 'Huling Naglaro';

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
    return 'Kamakailang Inilabas na $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Awtomatikong I-play ang Susunod na Episode';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Awtomatikong i-play ang susunod na episode kapag available.';

  @override
  String get skipSilenceTitle => 'Laktawan ang katahimikan';

  @override
  String get skipSilenceSubtitle =>
      'Awtomatikong laktawan ang mga tahimik na audio segment kapag sinusuportahan ng stream.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Payagan ang mga external na audio effect';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Payagan ang mga equalizer at effects app (hal. Wavelet) na kumabit sa mga Media3 playback session.';

  @override
  String get disableTunnelingTitle => 'I-disable ang tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Piliting non-tunneled ang playback. Kapaki-pakinabang sa mga device na may audio/video discontinuity sa tunneling.';

  @override
  String get enableTunnelingTitle => 'I-enable ang tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Advanced. Idinadaan ang audio at video sa isang coupled na hardware path. Naka-off bilang default dahil nagdudulot ito ng audio/video dropout sa ilang device.';

  @override
  String get mapDolbyVisionP7Title =>
      'I-map ang Dolby Vision profile 7 sa HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'I-play ang mga Dolby Vision profile 7 stream bilang HDR10-compatible na HEVC sa mga non-DV device.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'I-play ang Dolby Vision na may HDR10+ bilang HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Alisin ang layer ng Dolby Vision sa mga video na mayroon ding HDR10+. I-on ito kung nagpe-play ang mga video na iyon nang may tunog ngunit itim ang screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Gamitin ang mga embedded na estilo ng subtitle';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Ilapat ang mga kulay, font, at posisyon na naka-embed sa subtitle track. I-disable para gamitin ang iyong mga kagustuhan sa estilo ng caption.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Gamitin ang mga embedded na laki ng font ng subtitle';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Ilapat ang mga font-size hint na naka-embed sa subtitle track. I-disable para gamitin ang laki ng subtitle mula sa iyong mga kagustuhan sa estilo.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Ipakita ang Mga Detalye ng Media';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Ipakita ang mga detalye ng napiling item sa itaas ng mga Library page.';

  @override
  String get libraryCardTitles => 'Mga Pamagat sa Ilalim ng Poster';

  @override
  String get libraryCardTitlesDescription =>
      'Ipakita ang pamagat at mga detalye ng bawat item sa ilalim ng artwork nito sa mga grid ng library.';

  @override
  String get useDetailedSubHeadings =>
      'Gamitin ang Mga Detalyadong Sub-Heading';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Ipakita ang detalyado o minimal na subrow sa mga Library page.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Tanggalin ang naka-save na theme?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Alisin ang \"$themeName\" mula sa cache ng device na ito?';
  }

  @override
  String get themeStore => 'Theme Store';

  @override
  String get themeStoreSubtitle =>
      'Mag-browse at mag-save ng mga community theme';

  @override
  String get themeStoreDescription =>
      'Mag-save ng theme para magamit ito tulad ng iyong ibang naka-save na theme.';

  @override
  String get themeStoreEmpty => 'Walang available na theme sa ngayon.';

  @override
  String get themeStoreLoadFailed =>
      'Hindi ma-load ang Theme Store. Suriin ang iyong koneksyon at subukan muli.';

  @override
  String get themeStoreSave => 'I-save';

  @override
  String get themeStoreSaveAndApply => 'I-save at ilapat';

  @override
  String get themeStoreSaved => 'Na-save';

  @override
  String get themeStoreInvalidMessage => 'Hindi ma-load ang theme na ito.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Hindi ma-download ang temang ito. Suriin ang iyong koneksyon at subukan muli.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Na-save ang \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Tinanggal ang \"$themeName\" mula sa device na ito.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Hindi matanggal ang \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Mga naka-save na theme';

  @override
  String get savedThemesEmpty =>
      'Walang nakitang naka-save na theme para sa server na ito.';

  @override
  String get savedThemesListDescription =>
      'Mga tema mula sa iyong server at ang mga nai-save mo mula sa Theme Store. Mga tema lang mula sa Theme Store ang maaaring burahin dito.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Kasalukuyang aktibo';
  }

  @override
  String get savedThemesDeleteTooltip => 'Tanggalin ang naka-save na theme';

  @override
  String get savedThemesManageSubtitle =>
      'Pamahalaan ang mga na-download na plugin theme sa device na ito';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Panatilihin';

  @override
  String get themePreviewRevert => 'Ibalik';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'May sariling layout ang $themeName';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Gamitin din ang layout nito sa device na ito? Mga babaguhin nito: $settings.';
  }

  @override
  String get themeLayoutUse => 'Gamitin ang layout nito';

  @override
  String get themeLayoutKeepMine => 'Panatilihin ang akin';

  @override
  String get themeLayoutRestore => 'Ibalik ang dati kong layout';

  @override
  String get themeLayoutScreens => 'Layout ng Pahina ng Detalye';

  @override
  String get themeLayoutMediaBar => 'Layout ng Media Bar';

  @override
  String get themeScreenLayouts => 'Gamitin ang Layout ng Tema';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Isinasaayos ng $themeName ang media bar sa sarili nitong paraan, kapalit ng mode sa itaas';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Isinasaayos ng $themeName ang page na ito sa sarili nitong paraan, kapalit ng istilo sa itaas';
  }

  @override
  String get themeEditor => 'Theme Editor';

  @override
  String get themeEditorSubtitle =>
      'Buksan ang Moonfin Theme Editor sa iyong browser';

  @override
  String get homeScreen => 'Home Screen';

  @override
  String get bottomBar => 'Bottom Bar';

  @override
  String get homeRowsStyleClassic => 'Classic';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Mga Home Row';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Pinapanatili ng Classic ang per-row na uri ng larawan at info overlay. Gumagamit ang Modern ng mga portrait-to-backdrop na row.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Mga modernong card sa row ng Aking Media';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Magpakita ng mga nako-customize na poster na lumalaki kapag naka-focus. I-disable para palaging magpakita ng landscape na thumbnail.';

  @override
  String get homeRowsAllRows => 'Lahat ng row';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Ginagamit ito ng mga row na nakatakda sa Sundin ang Lahat ng row';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Larawan ng card para sa mga row na nakatakda sa Sundin ang Lahat ng row';

  @override
  String get homeRowTypeCarouselDescription =>
      'Panel ng mga detalye sa ilalim ng row';

  @override
  String get homeRowTypeModernDescription =>
      'Maikling linya ng impormasyon sa ilalim ng card';

  @override
  String get homeRowTypeClassicDescription =>
      'Pumili ng uri ng larawan, mga detalye sa itaas ng Home';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Nananatili ang hugis ng mga card, walang detalye';

  @override
  String get homeRowFollowAllRows => 'Sundin ang Lahat ng row';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type sa ngayon';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Sundin ang Lahat ng row ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Naka-on ang mga detalye';

  @override
  String get homeRowDetailsOff => 'Naka-off ang mga detalye';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Ipakita ang mga detalye ng naka-focus na item sa panel sa ilalim ng row';

  @override
  String get homeRowDetailsModernDescription =>
      'Ipakita ang mga rating at buod ng naka-focus na item sa ilalim ng card nito';

  @override
  String get homeRowDetailsClassicDescription =>
      'Ipakita ang mga detalye ng naka-focus na item sa itaas ng Home';

  @override
  String get homeRowImageTypeDescription =>
      'Larawan ng card para sa row na ito';

  @override
  String get homeRowOptions => 'Mga Opsyon';

  @override
  String get homeRowShowOnHome => 'Ipakita sa Home';

  @override
  String get homeRowMusicNote =>
      'Pinapanatili ng mga row ng musika ang parisukat na cover at hindi nagpapakita ng mga detalye, kaya hindi available dito ang Carousel, Uri ng Larawan, at Mga Detalye.';

  @override
  String get homeRowMyMediaNote =>
      'Pinapanatili ng My Media ang mga library tile nito at hindi nagpapakita ng mga detalye, kaya hindi available dito ang Carousel, Uri ng Larawan, at Mga Detalye.';

  @override
  String get homeRowMergedNextUpNote =>
      'Pinagsama sa Ipagpatuloy ang Panonood, na nagtatakda ng hitsura ng row na ito.';

  @override
  String get sortOrder => 'Pagkakasunod-sunod';

  @override
  String get ascending => 'Pataas';

  @override
  String get descending => 'Pababa';

  @override
  String get displayFavoritesRows => 'Ipakita ang Mga Favorites Row';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Ipakita ang Mga Paboritong Pelikula, Serye, at iba pang paboritong row sa Mga Home Section.';

  @override
  String get favoritesRowSorting => 'Pag-sort ng Favorites Row';

  @override
  String get favoritesRowSortingDescription =>
      'I-sort ang mga Favorites row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Ayusin ang mga row ng Paborito nang pataas o pababa.';

  @override
  String get displayCollectionsRows => 'Ipakita ang Mga Collections Row';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Ipakita ang mga Collections row sa Mga Home Section.';

  @override
  String get collectionsRowSorting => 'Pag-sort ng Collections Row';

  @override
  String get collectionsRowSortingDescription =>
      'I-sort ang mga Collections row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Ayusin ang mga row ng Koleksyon nang pataas o pababa.';

  @override
  String get collectionsRowShowEpisodes => 'Ipakita ang Bawat Episode';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'I-expand ang mga serye sa TV para hiwalay na ipakita ang bawat episode.';

  @override
  String get displayGenresRows => 'Ipakita ang Mga Genres Row';

  @override
  String get displayGenresRowsSubtitle =>
      'Ipakita ang mga Genres row sa Mga Home Section.';

  @override
  String get genresRowSorting => 'Pag-sort ng Genres Row';

  @override
  String get genresRowSortingDescription =>
      'I-sort ang mga Genres row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get genresRowSortOrderDescription =>
      'Ayusin ang mga row ng Genre nang pataas o pababa.';

  @override
  String get genresRowItems => 'Mga Item ng Genres Row';

  @override
  String get genresRowItemsDescription =>
      'Ipakita ang Mga Pelikula, Serye, o pareho sa mga Genres row.';

  @override
  String get displayStudiosRows => 'Ipakita ang Row ng Studio';

  @override
  String get displayStudiosRowsSubtitle =>
      'Ipakita ang hanay ng Studio sa mga Seksyon ng Home.';

  @override
  String get sinceYouWatched => 'Dahil Napanood Mo';

  @override
  String get sinceYouWatchedRowTitle => 'Dahil pinanood mo';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Dahil napanood mo ang \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Row $number ng Dahil Napanood Mo';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Ipakita ang Mga Row ng Dahil Napanood Mo';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Ipakita at i-customize ang mga row ng Dahil Napanood Mo sa Mga Seksyon ng Home.';

  @override
  String get sinceYouWatchedSource => 'Pinagmulan ng Rekomendasyon';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Pumili ng pinagmulan ng rekomendasyon (custom na lokal na algorithm ng Moonfin Recommends, Server Recommends mula sa iyong media server, o mga sukatan ng pagkakatulad ng TMDb. Tandaan: Kailangan ng integrasyon ng Seerr para sa mga online na rekomendasyon).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Rekomendasyon ng Server';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb Similarity';

  @override
  String get sinceYouWatchedSourceType => 'Uri ng Pinagmulan';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Piliin ang uri ng mga item na irerekomenda';

  @override
  String get sinceYouWatchedSourceItem => 'Pinagmulang Item';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Piliin kung aling item ang pagbabatayan ng mga rekomendasyon';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Kamakailang Napanood';

  @override
  String get sinceYouWatchedNumRows => 'Bilang ng Mga Row na Idaragdag';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Piliin kung ilang row ng Dahil Napanood Mo ang ipapakita (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'Isama ang mga Dati nang Napanood';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Isama ang mga napanood na item sa mga rekomendasyon';

  @override
  String get studiosRowSorting => 'Pag-aayos ng Row ng Studio';

  @override
  String get studiosRowSortingDescription =>
      'Row ng studio ayon sa pangalan, kamakailang idinagdag, at iba pa.';

  @override
  String get studiosRowSortOrderDescription =>
      'Pumili ng pagkakasunod-sunod na Pataas o Pababa.';

  @override
  String get selectStudiosToInclude => 'Pumili ng Mga Studio na Isasama';

  @override
  String get selectStudiosToIncludeDescription =>
      'Piliin kung aling mga studio ang isasama sa row sa Home.';

  @override
  String get selectAllStudios => 'Piliin ang Lahat';

  @override
  String get deselectAllStudios => 'I-deselect Lahat';

  @override
  String get tvStudiosFilter => 'Mga Studio sa TV';

  @override
  String get movieStudiosFilter => 'Mga Studio ng Pelikula';

  @override
  String get selectedStudiosFilter => 'Mga Napiling Studio';

  @override
  String get unselectedStudiosFilter => 'Mga Hindi Napiling Studio';

  @override
  String get filtersHeader => 'Mga filter';

  @override
  String get showHeader => 'Ipakita';

  @override
  String get displayPlaylistsRows => 'Ipakita ang Mga Playlist Row';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Ipakita ang mga Playlist row sa Mga Home Section.';

  @override
  String get playlistsRowSorting => 'Pag-sort ng Playlist Row';

  @override
  String get playlistsRowSortingDescription =>
      'I-sort ang mga Playlist row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ayusin ang mga row ng Playlist nang pataas o pababa.';

  @override
  String get playlistsRowShowEpisodes => 'Ipakita ang Bawat Episode';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'I-expand ang mga serye sa TV para hiwalay na ipakita ang bawat episode.';

  @override
  String get displayAudioRows => 'Ipakita ang Mga Audio Row';

  @override
  String get displayAudioRowsSubtitle =>
      'Ipakita ang mga Audio row sa Mga Home Section.';

  @override
  String get audioRowsSorting => 'Pag-sort ng Audio Row';

  @override
  String get audioRowsSortingDescription =>
      'I-sort ang mga Audio row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ayusin ang mga row ng Audio nang pataas o pababa.';

  @override
  String get sorting => 'Pag-aayos';

  @override
  String get imdbRowsSorting => 'Pag-aayos ng Row sa IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Ayusin ang mga row sa IMDb ayon sa pangalan, petsa ng paglabas, rating, at iba pa.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Ayusin ang mga row sa IMDb sa pataas o pababang ayos.';

  @override
  String get tmdbRowsSorting => 'Pag-aayos ng Row ng TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Ayusin ang mga row ng TMDB ayon sa pangalan, petsa ng paglabas, rating, at iba pa.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Ayusin ang mga row ng TMDB nang pataas o pababa.';

  @override
  String get seerrRowsSorting => 'Pag-aayos ng Row sa Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Ayusin ang mga row ng Seerr ayon sa pangalan, petsa ng paglabas, rating, at iba pa.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Ayusin ang mga row ng Seerr nang pataas o pababa.';

  @override
  String get externalRowSortDefault => 'Default (Ayos ng Listahan)';

  @override
  String get externalRowSortName => 'Pangalan';

  @override
  String get externalRowSortReleaseDate => 'Petsa ng Paglabas';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Kasikatan';

  @override
  String get externalRowSortShuffle => 'I-shuffle';

  @override
  String get audioPlaylists => 'Mga Audio Playlist';

  @override
  String get appearance => 'Hitsura';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Theme';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get navButtons => 'Mga Button';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV configuration';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'External player app';

  @override
  String get externalPlayerAppDescription =>
      'Magtakda ng external player para i-enable ang long-press play na opsyon';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Ipakita ang app chooser kapag nagsimula ang playback.';

  @override
  String get loadingInstalledPlayers =>
      'Nilo-load ang mga naka-install na player...';

  @override
  String get connection => 'Koneksyon';

  @override
  String get locallyDecodedCodecs => 'Mga Codec na Lokal na Dine-decode';

  @override
  String get transcodeTargetCodecs => 'Mga Target na Codec ng Transcode';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Suportado sa device na ito';

  @override
  String get notSupportedOnThisDevice => 'Hindi Suportado sa device na ito';

  @override
  String get mediaPlayerBehavior => 'Kilos ng Media Player';

  @override
  String get playbackEnhancements => 'Mga Pagpapahusay sa Playback';

  @override
  String get alwaysOn => 'Palaging naka-on.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Palitan ang Skip Outro ng Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Ipakita ang Next Up overlay sa halip na ang Skip Outro button.';

  @override
  String get playerRouting => 'Player Routing';

  @override
  String get preferSoftwareDecoders => 'Piliin ang mga software decoder';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Gamitin ang FFmpeg (audio) at libgav1 (AV1) bago ang mga hardware decoder. I-disable kung nasisira ang HDMI audio passthrough.';

  @override
  String get hevcSoftwareDirectPlay => 'Direct Play ng HEVC (Software Decode)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'I-play ang HEVC hanggang 1080p mula sa orihinal na file sa halip na ipa-transcode ito sa server. Dine-decode ito ng Apple TV na ito gamit ang software, kaya maaaring mag-stutter ang mabibigat na file na 10-bit o may mataas na bitrate.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Direct Play ng 4K AV1 (Software Decode)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'I-play ang AV1 na lampas sa 1080p, kasama ang HDR10, mula sa orihinal na file sa halip na ipa-transcode ito sa server. Dine-decode ng device na ito ang AV1 gamit ang software, kaya maaaring mag-stutter ang mabibigat na file na 4K o may mataas na bitrate.';

  @override
  String get cadenceSlowdown => 'Makinis na 24 fps sa 60 Hz na TV';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kapag naka-off ang Match Frame Rate, i-play ang 24 fps na video nang 0.1% na mas mabagal para bumagay sa TV nang walang nalalaktawang frame. Hindi ginagamit kapag naka-passthrough ang audio sa receiver.';

  @override
  String get upscaleLowResolutionVideo =>
      'I-upscale ang video na mas mababa sa 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Pinapalinaw ang SD at 720p na video para bumagay sa iyong screen. Kailangan ng iOS, tvOS o macOS 26 at gumagamit ng mas maraming kuryente. Magpe-play nang normal ang HDR at Dolby Vision.';

  @override
  String get upscaleFullHdVideo => 'I-upscale ang 1080p na video';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Pinapalinaw ang 1080p na video sa mga screen na lampas sa 1080p, tulad ng 4K na TV. Kailangan ng iOS, tvOS o macOS 26 at gumagamit ng mas maraming kuryente. Sa Apple TV, magpe-play bilang karaniwang surround ang Dolby Atmos sa Dolby Digital Plus.';

  @override
  String get upscaleAnimationLineArt => 'I-upscale ang anime na may line art';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Gumagamit ng scaler na ginawa para sa iginuhit na animation sa mga animated na palabas at anumang nasa genre na Anime, hanggang 1080p. Kailangan ng iOS, tvOS o macOS 26 at gumagamit ng mas maraming kuryente.';

  @override
  String get hdrToneMapping => 'HDR tone mapping';

  @override
  String get hdrToneMappingDescription =>
      'I-set ito sa peak brightness ng iyong screen, at ita-tone map ng Moonfin dito ang mga HDR10 na pamagat na mas maliwanag ang pagkaka-master sa halip na ng screen. Kailangan ng tvOS o macOS 26. Magpe-play nang normal ang Dolby Vision at HDR10+. Sa Apple TV, magpe-play bilang karaniwang surround ang Dolby Atmos sa Dolby Digital Plus.';

  @override
  String get binauralHeadphones => 'Binaural audio para sa headphones';

  @override
  String get binauralHeadphonesSubtitle =>
      'Nagpe-play ng 5.1 at 7.1 na audio bilang 3D stereo, kaya maririnig ang surround sound sa paligid mo. Ginagamit lamang kapag may nakakonektang headphones.';

  @override
  String get atmosSpeakerLayout => 'Layout ng speaker para sa Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Pinapanatili ang Dolby Atmos sa mga video na mismong ang Apple TV ang nagde-decode, tulad ng AV1. Piliin ang layout ng speaker ng iyong receiver o soundbar, o iwanan itong naka-off kung walang Atmos.';

  @override
  String get loudnessTarget => 'Target na lakas ng tunog';

  @override
  String get loudnessTargetDescription =>
      'Pinapalakas ang mga pelikula at palabas na mahina ang pagkaka-mix sa pantay na lakas ng tunog. Hindi nito kailanman pinapahina ang anumang tunog. Habang naka-on ito, magpe-play bilang karaniwang surround ang Atmos at naka-off ang passthrough.';

  @override
  String get loudnessTargetStandard => 'Karaniwan (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Malakas (-16 LUFS)';

  @override
  String get bufferAhead => 'Paunang Pag-buffer';

  @override
  String get bufferAheadDescription =>
      'Kung gaano kalayo ang paunang pag-load ng video habang nagpe-play. Nakakatulong ang mas malaking buffer sa mahinang koneksyon pero gumagamit ng mas maraming storage. Hindi apektado ang Live TV at mga na-transcode na video.';

  @override
  String get bufferAheadWholeVideo => 'Buong video';

  @override
  String get cadenceTipTitle => 'I-on ang Match Frame Rate';

  @override
  String get cadenceTipMessage =>
      'Hindi makakapag-play nang maayos ang video na ito sa kasalukuyang refresh rate ng iyong TV. Sa iyong Apple TV, buksan ang Settings > Video and Audio > Match Content at i-on ang Match Frame Rate.';

  @override
  String get cadenceTipSlowdownHint =>
      'O i-on ang Makinis na 24 fps sa 60 Hz na TV sa Moonfin sa ilalim ng Pag-play > Kalidad at Pag-decode.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Buksan ang video playback sa iyong napiling external app sa Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Lamang';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Gamitin ang external na player para sa Live TV at panatilihin ang iba pa sa built-in na player.';

  @override
  String get automaticQueuing => 'Automatic Queuing';

  @override
  String get preferSdhSubtitles => 'Piliin ang mga SDH subtitle';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Unahin ang mga SDH/CC subtitle track kapag awtomatikong pumipili.';

  @override
  String get preferTextSubtitles => 'Unahin ang Mga Text na Subtitle';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Unahin ang mga subtitle na batay sa text (SRT, VTT) kaysa sa mga format na batay sa larawan (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Unahin ang Mga External na Subtitle';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Unahin ang mga external na subtitle file kaysa sa mga naka-embed na track.';

  @override
  String get rewindSubtitles => 'Mga Subtitle sa Maikling Rewind';

  @override
  String get rewindSubtitlesDescription =>
      'Kapag naka-off ang mga subtitle, lalabas ang mga ito kapag bumalik ka ng 30 segundo o mas maikli hanggang sa makahabol ang pag-play.';

  @override
  String get quickSubtitleToggle => 'Mabilisang Pag-toggle ng Subtitle';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Pindutin ang Up habang nakatago ang mga kontrol o pindutin nang saglit ang button na CC sa remote para i-on at i-off ang mga subtitle. Pindutin nang matagal ang CC para pumili ng track.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'I-tap ang button ng subtitle para i-on at i-off ang mga subtitle. Pindutin ito nang matagal para pumili ng track.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Pindutin ang C o i-click ang button ng subtitle para i-on at i-off ang mga subtitle. Pindutin nang matagal ang button para pumili ng track.';

  @override
  String get quickSubtitleToggleToast =>
      'Notification sa Pag-toggle ng Subtitle';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Magpakita ng maikling notification kapag mabilisang nagto-toggle ng mga subtitle.';

  @override
  String get playerSubtitlesOff => 'Mga Subtitle: Naka-off';

  @override
  String playerSubtitlesOn(String track) {
    return 'Mga Subtitle: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Walang available na subtitle';

  @override
  String get webDiagnostics => 'Web diagnostics';

  @override
  String get webDiagnosticsTitle => 'Moonfin Web Diagnostics';

  @override
  String get webDiagnosticsIntro =>
      'Gamitin ang page na ito para i-diagnose ang mga isyu sa connectivity ng browser (CORS, mixed content, at mga discovery setting).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Natukoy na Mixed-Content Failure';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Natukoy na CORS/Preflight Failure';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Nakakita ang Moonfin ng HTTPS page na sumusubok tumawag sa isang HTTP server URL. Bina-block ng mga browser ang request na ito bago ito umabot sa iyong server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Nakakita ang Moonfin ng browser-level na request failure na karaniwang sanhi ng kulang na CORS o preflight header sa media server.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Target na URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalye: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Kasalukuyang Runtime Context';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Scheme';

  @override
  String get webDiagnosticsPluginMode => 'Plugin Mode';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC Scan';

  @override
  String get webDiagnosticsForcedServerUrl => 'Forced Server URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Default na Server URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery Proxy URL';

  @override
  String get notConfigured => 'hindi naka-configure';

  @override
  String get webDiagnosticsMixedContent => 'Mixed Content';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Nilo-load ang page na ito sa HTTPS, ngunit isa o higit pang naka-configure na URL ang HTTP. Bina-block ng mga browser ang mga HTTPS page sa pagtawag sa mga HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Ayos: ihatid ang iyong media server o proxy endpoint sa pamamagitan ng HTTPS, o i-load ang Moonfin sa HTTP sa mga pinagkakatiwalaang lokal na network lamang.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Walang malinaw na mixed-content na configuration na natukoy mula sa kasalukuyang mga runtime setting.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS Checklist';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Payagan ang browser origin sa Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Isama ang Authorization, X-Emby-Authorization, at X-Emby-Token sa Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ilantad ang Content-Range at Accept-Ranges para sa streaming at seek behavior.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Magbalik ng 204 sa mga OPTIONS preflight request.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Halimbawang Header Snippet (nginx-style)';

  @override
  String get note => 'Tandaan';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ang diagnostics route na ito ay para sa mga web build. Kung nakikita mo ito sa ibang platform, maaaring hindi nalalapat ang mga pagsusuring ito.';

  @override
  String get backToServerSelect => 'Bumalik sa Pagpili ng Server';

  @override
  String get signOutAllUsers => 'I-sign Out ang Lahat ng User';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Permanenteng tinanggihan ang pahintulot sa mikropono. I-enable ito sa mga system setting.';

  @override
  String get voiceSearchPermissionRequired =>
      'Kailangan ang pahintulot sa mikropono para sa voice search.';

  @override
  String get voiceSearchNoMatch => 'Hindi ko naintindihan iyon. Subukan muli.';

  @override
  String get voiceSearchNoSpeechDetected => 'Walang natukoy na pananalita.';

  @override
  String get voiceSearchMicrophoneError => 'Error sa mikropono.';

  @override
  String get voiceSearchNeedsInternet =>
      'Kailangan ng internet ang voice search.';

  @override
  String get voiceSearchServiceBusy => 'Abala ang voice service. Subukan muli.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Permanenteng tinanggihan ang pahintulot sa mikropono.';

  @override
  String get microphonePermissionDenied =>
      'Tinanggihan ang pahintulot sa mikropono.';

  @override
  String get speechRecognitionUnavailable =>
      'Hindi available ang speech recognition sa device na ito.';

  @override
  String get openIosRoutePicker => 'Buksan ang iOS route picker';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Hindi available ang AirPlay route picker sa device na ito.';

  @override
  String get videos => 'Mga Video';

  @override
  String get programs => 'Mga Programa';

  @override
  String get songs => 'Mga Kanta';

  @override
  String get photoAlbums => 'Mga Photo Album';

  @override
  String get photos => 'Mga Larawan';

  @override
  String get people => 'Mga Tao';

  @override
  String get recentlyReleasedEpisodes => 'Kamakailang Inilabas na Mga Episode';

  @override
  String get watchAgain => 'Panoorin Muli';

  @override
  String get guestAppearances => 'Mga Guest Appearance';

  @override
  String get appearancesSeerr => 'Mga Appearance (Seerr)';

  @override
  String get crewContributionsSeerr => 'Mga Kontribusyon ng Crew (Seerr)';

  @override
  String get personWebsite => 'Opisyal na website';

  @override
  String get watchWithGroup => 'Manood kasama ang grupo';

  @override
  String get watchPartyGroupSubtitles => 'Mga subtitle para sa lahat';

  @override
  String get watchPartyOwnSubtitles => 'Pili ng bawat isa';

  @override
  String get watchPartyLobby => 'Nasa lobby';

  @override
  String get watchPartyUpNextLabel => 'Susunod na panonoorin';

  @override
  String get watchPartyRoomSettings => 'Mga setting ng room';

  @override
  String get watchPartyCodeOrLink => 'Code ng room o link ng imbitasyon';

  @override
  String get watchPartyCopyInvite => 'Kopyahin ang link ng imbitasyon';

  @override
  String get watchPartyInviteCopied => 'Nakopya na ang link ng imbitasyon';

  @override
  String get watchPartyLetEveryoneVote =>
      'Payagan ang lahat na bumoto ng pelikula';

  @override
  String get watchPartyVoteHelp =>
      'Magdagdag ng mga pelikula para pagbotohan ng lahat, pagkatapos ay i-play ang gusto mo. Ikaw pa rin ang pipili ng mga episode sa TV.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Iboto ang gusto mong panoorin. Magpe-play ng isa ang host.';

  @override
  String get watchPartySearchMovies => 'Maghanap ng mga pelikula';

  @override
  String get watchPartyNoSuggestions => 'Wala pang pelikulang pagbobotohan.';

  @override
  String get watchPartySuggested => 'Naidagdag na sa botohan ng Watch Party';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boto',
      one: '$count boto',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'Walang Watch Party ang server na ito.';

  @override
  String get watchPartyRoomCode => 'Code ng room';

  @override
  String get watchPartyStart => 'Magsimula ng Watch Party';

  @override
  String get watchPartyPickTitle =>
      'Magbukas ng pamagat at piliin ang Manood kasama ang grupo para pumili ng papanoorin ng lahat.';

  @override
  String get watchPartyWaitingForHost =>
      'Naghihintay na pumili ang host ng papanoorin.';

  @override
  String get watchPartyShareCode =>
      'Sasali ang iba gamit ang code na ito mula sa screen ng Watch Party nila.';

  @override
  String get watchPartyReconnecting => 'Kumokonekta muli...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Simulan para sa lahat';

  @override
  String watchPartyResumeAt(String time) {
    return 'Ipagpatuloy sa $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Magsimula sa umpisa';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Kung saan huminto si $name, ang pinakamaagang puntong naabot ng sinuman dito.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Ang pinakamaagang bahagi na naabot ng sinuman dito.';

  @override
  String get watchPartyResumeYours =>
      'Kung saan ka tumigil. Doon magsisimula ang lahat.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hindi pa ito nasisimulan ng $count tao.',
      one: 'Hindi pa ito nasisimulan ng $count tao.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Bumalik sa lobby';

  @override
  String get watchPartyGuestsCanPause =>
      'Puwedeng mag-play at mag-pause ang mga guest';

  @override
  String get watchPartyEnd => 'Tapusin para sa lahat';

  @override
  String get watchPartyEnded => 'Natapos na ang Watch Party.';

  @override
  String get watchPartyStaged => 'Napili na para sa Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Susunod: $title';
  }

  @override
  String get watchParties => 'Naka-enable ang SyncPlay';

  @override
  String get watchPartyStartWith => 'Simulan ang mga party gamit ang';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, mga reaksyon at pagboto. Tumatakbo sa Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Sarili ng Jellyfin. Puwedeng sumali ang mga kaibigan sa ibang Jellyfin app.';

  @override
  String get watchPartyServiceNote =>
      'Puwede kang sumali sa parehong uri ng room. Pinipili lang nito kung ano ang sisimulan mo.';

  @override
  String get watchPartyDuringParty => 'Habang may party';

  @override
  String get watchPartyChatOverlay => 'Ipakita ang chat sa ibabaw ng video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Ipinapakita nang ilang segundo ang mga bagong mensahe';

  @override
  String get watchPartyAlerts => 'Mga alerto sa party';

  @override
  String get watchPartyAlertsSubtitle =>
      'Abisuhan ako kapag may nagsimula nito sa server na ito';

  @override
  String get watchPartyJoinWithCode => 'Sumali gamit ang code';

  @override
  String get watchPartyOnThisServer => 'Sa server na ito';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count sa server na ito';
  }

  @override
  String get watchPartyRoomsHint =>
      'Kailangan mo ng access sa item para makasali. Nagsasara ang room kapag umalis ang huling tao.';

  @override
  String get watchPartyRoomsEmpty =>
      'Dito lalabas ang mga party na puwede mong panoorin. May code ka ba mula sa iba? Piliin ang Sumali gamit ang code.';

  @override
  String get watchPartyPasteHint =>
      'Gumagana rin dito ang pag-paste ng link ng imbitasyon. Sa telepono, diretsong binubuksan ng link ang Moonfin papasok sa party.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ang nanonood',
      one: '$count ang nanonood',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Party ni $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Kontrolado ng lahat';

  @override
  String get watchPartyVotingNow => 'Bumoboto kung ano ang panonoorin';

  @override
  String get watchPartyNeedsMoonbase =>
      'Kailangan ng Moonbase sa server na ito para sa Mga Watch Party';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Hilingin sa namamahala ng server na i-install ang Moonbase plugin. Sa Jellyfin, gumagana pa rin ang SyncPlay kahit wala ito.';

  @override
  String get watchPartyWrongPin =>
      'Hindi gumana ang PIN na iyon. Subukan muli.';

  @override
  String get watchPartyTooManyTries =>
      'Masyadong maraming pagtatangka. Maghintay ng isang minuto.';

  @override
  String get watchPartyFull => 'Puno na ang party na ito.';

  @override
  String get watchPartyNoSuchCode => 'Walang room na may ganyang code.';

  @override
  String get watchPartyNoAccess => 'Wala kang access sa pinapanood nila.';

  @override
  String get watchPartyRemoved => 'Tinanggal ka ng host sa party.';

  @override
  String get watchPartyYours => 'Ang watch party mo';

  @override
  String get watchPartyInviteHint =>
      'I-paste ito sa anumang chat. Nagbubukas ito ng pahina sa server na ito na may button na Buksan sa Moonfin.';

  @override
  String get watchPartySendInvite => 'Ipadala ang imbitasyon';

  @override
  String get watchPartyScanInvite =>
      'I-scan gamit ang telepono mo para makuha ang link ng imbitasyon, tapos ipadala ito mula roon. O ibahagi na lang ang code.';

  @override
  String get watchPartyStartsTogether =>
      'Maghihintay ang pag-play sa player ng lahat, hanggang 10 segundo lang, bago mag-countdown ng 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Naka-sync';

  @override
  String get watchPartyStatusCatchingUp => 'Humahabol';

  @override
  String get watchPartyStatusBuffering => 'Nagba-buffer';

  @override
  String get watchPartyStatusNotWatching => 'Hindi nanonood';

  @override
  String get watchPartyStatusReady => 'Handa na';

  @override
  String get watchPartyStatusJoining => 'Sumasali';

  @override
  String get watchPartyHost => 'Host';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Naghihintay sa player ni $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Naghihintay sa $count player',
      one: 'Naghihintay sa $count player',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Magsisimula pa rin sa loob ng $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Sabay-sabay na magsisimula';

  @override
  String watchPartyToastPaused(String name) {
    return 'Nag-pause si $name';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Nagpatuloy si $name';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'Lumaktaw si $name sa $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'Sumali si $name';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'Umalis si $name';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'Lumipat si $name sa $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Ikaw na ang host ngayon';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Si $name na ang host ngayon';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Maaari nang kontrolin ng lahat ang pag-play';

  @override
  String get watchPartyToastHostControls =>
      'Ang host na lang ang kumokontrol sa pag-play ngayon';

  @override
  String get watchPartyOnlyHostControls =>
      'Ang host lang ang puwedeng kumontrol sa pag-play.';

  @override
  String get watchPartyToastReconnecting => 'Muling kumokonekta sa party...';

  @override
  String get watchPartyToastReconnected => 'Nakabalik na sa party';

  @override
  String watchPartyToastEnded(String name) {
    return 'Tinapos ni $name ang party';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Ipadala sa party';

  @override
  String get watchPartyBackToClose => 'Back para isara';

  @override
  String get watchPartyType => 'Uri';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Hindi nga';

  @override
  String get watchPartyReplyPausePlease => 'Pa-pause muna';

  @override
  String get watchPartyReplyBrb => 'Babalik agad';

  @override
  String get watchPartyReplyAgain => 'Ulit!';

  @override
  String get watchPartyReactionLove => 'Love';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Malungkot';

  @override
  String get watchPartyReactionFire => 'Apoy';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Gawing host';

  @override
  String get watchPartyEveryoneControls =>
      'Maaaring kontrolin ng lahat ang pag-play';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Puwedeng mag-play, mag-pause at lumaktaw ang sinuman';

  @override
  String get watchPartyRoomPin => 'PIN ng Room';

  @override
  String get watchPartyRoomPinHint =>
      'Humingi ng PIN bago makasali ang sinuman';

  @override
  String get watchPartyPinDigits => '4 hanggang 8 digit';

  @override
  String get watchPartyLeave => 'Umalis';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Umalis · Si $name ang host';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Nagsimula si $name ng watch party';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count ang nasa lobby',
      one: '$title · $count ang nasa lobby',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'Una ito sa Mga Watch Party sa Home';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Ang imbitasyong ito ay para sa server na hindi mo pa naidaragdag, $address. Idagdag ito at mag-sign in para makasali.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Buksan sa Browser';

  @override
  String get achievementBadges => 'Mga Badge ng Achievement';

  @override
  String get achievementBadgesSubtitle =>
      'Mga badge, ranggo, at quest na nakukuha mula sa pinapanood mo';

  @override
  String get achievementsBadges => 'Mga Badge';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked sa $total na badge';
  }

  @override
  String get achievementsUnlockToasts => 'Mga Notification ng Pag-unlock';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Magpakita ng notification kapag na-unlock mo ang isang badge';

  @override
  String get achievementsUnlockedNotification => 'Na-unlock ang achievement';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count achievement ang na-unlock',
      one: '$count achievement ang na-unlock',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count higit pa';
  }

  @override
  String get achievementsQuests => 'Mga Quest';

  @override
  String achievementsQuestCount(int count) {
    return '$count ang nakumpleto';
  }

  @override
  String get achievementsLeaderboard => 'Leaderboard';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Kung paano ka maihahambing sa iba pang user sa server na ito';

  @override
  String get achievementsRecap => 'Recap';

  @override
  String get achievementsRecapSubtitle => 'Ang mga napanood mo kamakailan';

  @override
  String get achievementsLibraryCompletion => 'Pagkumpleto ng library';

  @override
  String achievementsLibraryCount(int count) {
    return '$count library';
  }

  @override
  String achievementsScore(int score) {
    return '$score puntos';
  }

  @override
  String get achievementsScoreLabel => 'Iskor';

  @override
  String get achievementsTopRank => 'Naabot na ang pinakamataas na ranggo';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points puntos patungo sa $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days araw na streak';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Pinakamahaba: $days araw';
  }

  @override
  String get achievementsShowcase => 'Showcase';

  @override
  String get achievementsUnlocked => 'Naka-unlock';

  @override
  String get achievementsLocked => 'Naka-lock';

  @override
  String get achievementsNothingHere => 'Wala pa rito.';

  @override
  String get achievementsHiddenBadge => 'Nakatagong achievement';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Na-unlock noong $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pts';
  }

  @override
  String get achievementsDailyQuests => 'Araw-araw';

  @override
  String get achievementsWeeklyQuests => 'Linggu-linggo';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily =>
      'I-reroll ang mga pang-araw-araw na quest';

  @override
  String get achievementsRerollWeekly => 'I-reroll ang mga lingguhang quest';

  @override
  String get achievementsRerollOffer => 'Palitan ang set na ito ng iba';

  @override
  String get achievementsRerollSpentDaily =>
      'Nagamit na ngayong araw, babalik sa hatinggabi UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Nagamit na ngayong linggo, babalik sa Lunes UTC';

  @override
  String get achievementsRerollConfirm => 'I-reroll ang mga quest na ito?';

  @override
  String get achievementsRerollConfirmBody =>
      'Mayroon kang tig-isang reroll bawat araw at bawat linggo, at gagamitin nito ang isa.';

  @override
  String get achievementsRerollFailed =>
      'Hindi ma-reroll ang mga quest na iyon.';

  @override
  String get achievementsSuggested => 'Mga iminumungkahing panoorin';

  @override
  String get achievementsNoSuggestions =>
      'Walang mairerekomenda para sa badge na ito.';

  @override
  String get achievementsProgressLabel => 'Progreso';

  @override
  String get achievementsLoadout => 'Loadout';

  @override
  String get achievementsLoadoutSubtitle =>
      'Iskor na magagamit at mga boost na hawak mo';

  @override
  String get achievementsAppearance => 'Hitsura';

  @override
  String get achievementsAppearanceSubtitle =>
      'Ang avatar at titulo sa iyong profile';

  @override
  String get achievementsAvatars => 'Mga Avatar';

  @override
  String get achievementsTitles => 'Mga title';

  @override
  String get achievementsEquipped => 'Ginagamit';

  @override
  String get achievementsOwned => 'Pag-aari';

  @override
  String achievementsEarnedAt(int score) {
    return 'Makukuha sa $score kabuuang puntos';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Walang avatar o titulo na maisusuot sa server na ito.';

  @override
  String get achievementsAppearanceFailed =>
      'Hindi mabago ang hitsura ng profile.';

  @override
  String get achievementsPowerUps => 'Mga Power-up';

  @override
  String get achievementsStats => 'Istatistika';

  @override
  String get achievementsStatsSubtitle =>
      'Mga record mo at ang kalagayan ng server';

  @override
  String get achievementsStatsWatched => 'Napanood na';

  @override
  String get achievementsStatsBests => 'Mga Pinakamataas';

  @override
  String get achievementsStatsHabits => 'Mga Gawi';

  @override
  String get achievementsStatsVariety => 'Pagkakaiba-iba';

  @override
  String get achievementsStatsServer => 'Ang server na ito';

  @override
  String get achievementsStatsClock => 'Kung kailan ka nanonood';

  @override
  String get achievementsStatItems => 'Mga napanood na item';

  @override
  String get achievementsStatMovies => 'Mga pelikulang napanood';

  @override
  String get achievementsStatSeries => 'Natapos na serye';

  @override
  String get achievementsStatHours => 'Mga oras na napanood';

  @override
  String get achievementsStatDays => 'Mga araw ng panonood';

  @override
  String get achievementsStatRewatches => 'Mga Muling Panonood';

  @override
  String get achievementsStatBestWatchStreak =>
      'Pinakamahabang streak ng panonood';

  @override
  String get achievementsStatBestLoginStreak =>
      'Pinakamahabang streak ng pag-login';

  @override
  String get achievementsStatMostEpisodes =>
      'Pinakamaraming episode sa isang araw';

  @override
  String get achievementsStatMostMovies =>
      'Pinakamaraming pelikula sa isang araw';

  @override
  String get achievementsStatLongestItem => 'Pinakamahabang iisang item';

  @override
  String get achievementsStatBestCombo => 'Pinakamataas na combo';

  @override
  String get achievementsStatLateNight => 'Mga session sa hatinggabi';

  @override
  String get achievementsStatEarlyMorning => 'Mga sesyon sa madaling-araw';

  @override
  String get achievementsStatWeekend => 'Mga session sa weekend';

  @override
  String get achievementsStatDaysSignedIn => 'Mga araw na naka-sign in';

  @override
  String get achievementsStatLibraries => 'Mga binisitang library';

  @override
  String get achievementsStatGenres => 'Mga napanood na genre';

  @override
  String get achievementsStatDecades => 'Mga dekadang napanood';

  @override
  String get achievementsStatCountries => 'Mga bansang napanood';

  @override
  String get achievementsStatLanguages => 'Mga wikang napanood';

  @override
  String get achievementsStatUsers => 'Mga gumagamit';

  @override
  String get achievementsStatBadgesUnlocked => 'Mga na-unlock na badge';

  @override
  String get achievementsStatScoreEarned => 'Nakuhang iskor';

  @override
  String get achievementsStatCommonBadge => 'Pinakakaraniwang badge';

  @override
  String get achievementsActivity => 'Aktibidad';

  @override
  String get achievementsActivitySubtitle =>
      'Mga na-unlock ng server kamakailan';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return 'Na-unlock ni $user ang $badge';
  }

  @override
  String get achievementsShop => 'Tindahan';

  @override
  String get achievementsShopSubtitle =>
      'Gamitin ang score para sa dagdag na boost';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Walang ibinebenta sa ngayon.';

  @override
  String get achievementsBuyConfirm => 'Bilhin ito?';

  @override
  String get achievementsBuyConfirmBody =>
      'Direkta itong ibabawas sa score bank mo.';

  @override
  String get achievementsBuyFailed => 'Hindi mabili iyon.';

  @override
  String get achievementsScoreBank => 'Naipong iskor';

  @override
  String get achievementsBoost => 'XP Boost';

  @override
  String get achievementsBoostBody =>
      'Dinodoble ang puntos sa loob ng isang oras. Magsisimula ulit ang oras kapag ginamit ito muli.';

  @override
  String get achievementsDoubleCredit => 'Dobleng Kredito';

  @override
  String get achievementsDoubleCreditBody =>
      'Ang susunod mong matatapos ay bibilangin nang dalawang beses para sa mga badge.';

  @override
  String get achievementsStreakFreeze => 'Streak Freeze';

  @override
  String get achievementsStreakFreezeBody =>
      'Sinasagot ang isang napalampas na araw. Isa lang ang puwedeng itabi.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ang hawak',
      one: '$count ang hawak',
      zero: 'Walang hawak',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Gumagana ngayon';

  @override
  String get achievementsUsePowerUp => 'Gamitin ang power-up na ito?';

  @override
  String get achievementsUsePowerUpBody =>
      'Mababawas ito agad kapag kinumpirma mo.';

  @override
  String get achievementsPowerUpFailed => 'Hindi magamit ang power-up na iyon.';

  @override
  String get achievementsHours => 'Mga Oras';

  @override
  String get achievementsStreak => 'Streak';

  @override
  String get achievementsPeriodWeek => 'Linggo';

  @override
  String get achievementsPeriodMonth => 'Buwan';

  @override
  String get achievementsPeriodYear => 'Taon';

  @override
  String achievementsDaysWatched(int count) {
    return '$count araw ng panonood';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count badge ang nakuha';
  }

  @override
  String get achievementsTopDirectors => 'Mga nangungunang direktor';

  @override
  String get achievementsTopActors => 'Mga nangungunang aktor';

  @override
  String get achievementsLoadFailed =>
      'Hindi ma-load ang iyong mga achievement.';

  @override
  String get friends => 'Mga Kaibigan';

  @override
  String get friendsSubtitle =>
      'Tingnan kung sino ang online at makipag-chat sa mga tao sa server na ito';

  @override
  String get friendsShowButton => 'Ipakita ang Button ng Mga Kaibigan';

  @override
  String get friendsShowButtonSubtitle =>
      'Mga kaibigan at chat mula sa plugin na Achievement Badges';

  @override
  String get friendsMessages => 'Mga Mensahe';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hindi pa nababasang mensahe',
      one: '$count hindi pa nababasang mensahe',
      zero: 'Walang hindi pa nababasang mensahe',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Mga friend request';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ang naghihintay sa iyo',
      one: '$count ang naghihintay sa iyo',
      zero: 'Walang naghihintay',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Magdagdag ng mga kaibigan';

  @override
  String get friendsAddSubtitle => 'Maghanap ng mga tao sa server na ito';

  @override
  String get friendsPrivacy => 'Privacy';

  @override
  String get friendsPrivacySubtitle =>
      'Kung ano ang puwedeng makita ng mga kaibigan mo';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Wala pang kaibigan. Magdagdag ng mga tao mula sa server na ito para makita sila rito.';

  @override
  String friendsWatching(String title) {
    return 'Pinapanood ang $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Huling napanood ang $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Huling nakita $time';
  }

  @override
  String get friendsLoadFailed =>
      'Hindi ito ma-load. Suriin ang iyong koneksyon at subukang muli.';

  @override
  String get friendsActionFailed =>
      'Hindi iyon gumana. Subukan muli makalipas ang ilang sandali.';

  @override
  String get friendsIncoming => 'Naghihintay sa iyo';

  @override
  String get friendsOutgoing => 'Ipinadala mo';

  @override
  String get friendsNoRequests => 'Walang friend request.';

  @override
  String get friendsAccept => 'Tanggapin';

  @override
  String get friendsDecline => 'Tanggihan';

  @override
  String get friendsCancelRequest => 'Kanselahin ang request';

  @override
  String friendsRequestFrom(String name) {
    return 'Gustong makipagkaibigan ni $name';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Bawiin ang request na ipinadala mo kay $name?';
  }

  @override
  String get friendsSearchHint => 'Maghanap ng mga tao';

  @override
  String get friendsNoMatches => 'Walang tumutugma sa pangalang iyan.';

  @override
  String friendsRequestSent(String name) {
    return 'Naipadala na ang request kay $name';
  }

  @override
  String get friendsSendRequest => 'Idagdag bilang kaibigan';

  @override
  String get friendsSendMessage => 'Magpadala ng mensahe';

  @override
  String friendsOpenItem(String title) {
    return 'Buksan ang $title';
  }

  @override
  String get friendsRemove => 'Tanggalin bilang kaibigan';

  @override
  String friendsRemoveBody(String name) {
    return 'Tanggalin si $name sa mga kaibigan mo? Puwede mo siyang idagdag ulit sa susunod.';
  }

  @override
  String get friendsBlock => 'I-block';

  @override
  String get friendsUnblock => 'I-unblock';

  @override
  String friendsBlockBody(String name) {
    return 'I-block si $name? Hindi na kayo makakapag-message nang direkta sa isa\'t isa. Mananatiling bukas ang mga group chat na pareho kayong kasali.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'I-unblock si $name?';
  }

  @override
  String get friendsBlocked => 'Mga naka-block na user';

  @override
  String friendsProfileHidden(String name) {
    return 'Pribado ang profile ni $name.';
  }

  @override
  String get friendsAppearOffline => 'Lumitaw bilang Offline';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Palagi kang nakikitang offline ng mga kaibigan mo';

  @override
  String get friendsHideNowPlaying => 'Itago ang Pinapanood Ko';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Nakikita ka pa ring online ng mga kaibigan mo, pero hindi kung ano ang nagpe-play';

  @override
  String get friendsHideLastWatched => 'Itago ang Huli Kong Napanood';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Hindi makikita ng mga kaibigan mo ang huli mong napanood habang offline ka';

  @override
  String get friendsMessageNotifications => 'Mga Notification ng Mensahe';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Magpakita ng banner kapag nagmensahe sa iyo ang isang kaibigan';

  @override
  String get friendsMuteDuringPlayback => 'I-mute Habang Nagpe-play';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Walang banner ng mensahe habang nagpe-play ang video o laro';

  @override
  String get friendsSaveFailed => 'Hindi ma-save ang iyong mga setting.';

  @override
  String get chatNew => 'Bagong mensahe';

  @override
  String get chatNewSubtitle => 'Magsimula ng chat sa isang kaibigan';

  @override
  String get chatNewGroup => 'Bagong grupo';

  @override
  String get chatNewGroupSubtitle =>
      'Makipag-chat sa maraming kaibigan nang sabay-sabay';

  @override
  String get chatNone => 'Wala pang mensahe.';

  @override
  String get chatYou => 'Ikaw';

  @override
  String chatYouSaid(String text) {
    return 'Ikaw: $text';
  }

  @override
  String get chatPhoto => 'Larawan';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Maghanap ng emoji';

  @override
  String get chatNoRecentEmoji => 'Walang kamakailang emoji';

  @override
  String get chatViewPhoto => 'Tingnan ang larawan';

  @override
  String get chatHint => 'Magsulat ng mensahe';

  @override
  String get chatAttach => 'Magpadala ng larawan';

  @override
  String get chatEdited => 'na-edit';

  @override
  String get chatSeen => 'Nabasa na';

  @override
  String get chatSent => 'Naipadala';

  @override
  String get chatEditing => 'Ine-edit ang mensahe';

  @override
  String get chatMessageOptions => 'Mga opsyon sa mensahe';

  @override
  String get chatDeleteBody => 'Burahin ang mensaheng ito para sa lahat?';

  @override
  String get chatClear => 'I-clear ang pag-uusap';

  @override
  String get chatClearBody =>
      'Burahin ang bawat mensahe sa chat na ito para sa lahat ng kasama rito?';

  @override
  String get chatGroupInfo => 'Impormasyon ng grupo';

  @override
  String get chatGroupName => 'Pangalan ng grupo';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miyembro',
      one: '$count miyembro',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'May-ari';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Gawing admin';

  @override
  String get chatRemoveAdmin => 'Tanggalin bilang admin';

  @override
  String get chatRemoveMember => 'Tanggalin sa grupo';

  @override
  String get chatAddMember => 'Magdagdag ng mga tao';

  @override
  String get chatNobodyToAdd => 'Wala nang natitirang maidadagdag.';

  @override
  String get chatLeave => 'Umalis sa grupo';

  @override
  String get chatLeaveBody =>
      'Umalis sa grupong ito? Kailangan kang idagdag ulit ng isang tao para makasali muli.';

  @override
  String get chatCreate => 'Lumikha ng pangkat';

  @override
  String get chatPickMembers => 'Pumili ng kahit dalawang kaibigan';

  @override
  String chatNewMessageFrom(String name) {
    return 'Bagong mensahe mula kay $name';
  }

  @override
  String get chatImageTooLarge => 'Lampas sa 8 MB ang larawang iyan.';

  @override
  String get chatImageUnsupported =>
      'Mga larawang PNG, JPEG, GIF at WebP lamang ang puwedeng ipadala.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Hindi available ang embedded browser sa platform na ito.';

  @override
  String get adminRestartServerConfirmation =>
      'Sigurado ka bang gusto mong i-restart ang server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Sigurado ka bang gusto mong i-shut down ang server? Kakailanganin mong i-restart ito nang manu-mano.';

  @override
  String get internal => 'Internal';

  @override
  String get idle => 'Idle';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Walang nakitang user';

  @override
  String get adminNoUsersMatchSearch =>
      'Walang user na tumutugma sa iyong paghahanap';

  @override
  String get adminNoDevicesFound => 'Walang nakitang device';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Walang device na tumutugma sa kasalukuyang mga filter';

  @override
  String get remoteAccess => 'Remote Access';

  @override
  String get localOnly => 'Lokal Lamang';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nabigong i-load ang media analytics';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Pinagsamang analytics sa lahat ng media library.';

  @override
  String get analyticsTopArtists => 'Nangungunang Mga Artist';

  @override
  String get analyticsTopAuthors => 'Nangungunang Mga May-akda';

  @override
  String get analyticsTopContributors => 'Nangungunang Mga Kontribyutor';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na Library',
      one: '1 Library',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Wala pang available na indexed media total para sa piniling ito.';

  @override
  String get analyticsLibraryDetails => 'Mga Detalye ng Library';

  @override
  String get analyticsLibraryBreakdown => 'Breakdown ng Library';

  @override
  String get analyticsNoLibrariesAvailable => 'Walang available na library.';

  @override
  String get analyticsLibraryShare => 'Bahagi ng mga item ayon sa library';

  @override
  String get analyticsTopRating => 'Pinakakaraniwang rating';

  @override
  String get analyticsTypicalRuntime => 'Karaniwang tagal';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ng mga item';
  }

  @override
  String get adminServerAdministrationTitle => 'Administrasyon ng Server';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Image Cache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Mga Log';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transcode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Walang server path na ibinalik ng server na ito.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ang nagamit';
  }

  @override
  String get userActivity => 'Aktibidad ng User';

  @override
  String get systemEvents => 'Mga Kaganapan sa System';

  @override
  String get needsAttention => 'Kailangan ng Atensyon';

  @override
  String get homeVideos => 'Mga Home Video';

  @override
  String get mixedContent => 'Mixed Content';

  @override
  String get homeVideosAndPhotos => 'Mga Home Video at Larawan';

  @override
  String get mixedMoviesAndShows => 'Halong Mga Pelikula at Palabas';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Walang nakitang recording';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Walang nakitang image page sa loob ng .$extension archive.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Nabigo ang embedded renderer ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Nabigo ang EPUB renderer ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Nawawalang lokal na file para sa reader: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status habang binubuksan ang data ng aklat mula sa $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Walang available na nababasang book endpoint';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Hindi suportadong format ng comic archive: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Hindi available ang CBR extraction plugin sa platform na ito.';

  @override
  String get failedToExtractCbrArchive =>
      'Nabigong i-extract ang .cbr archive.';

  @override
  String get cb7ExtractionUnavailable =>
      'Hindi available ang CB7 extraction sa platform na ito.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Hindi available ang CB7 extraction plugin sa platform na ito.';

  @override
  String get autoHdrSwitching => 'Auto HDR Switching';

  @override
  String get autoHdrSwitchingDescription =>
      'Awtomatikong i-enable ang HDR para sa HDR video playback at ibalik ang display mode pag-labas.';

  @override
  String get whenFullscreen => 'Kapag fullscreen';

  @override
  String get changeArtwork => 'Palitan ang Artwork';

  @override
  String get missing => 'Nawawala';

  @override
  String get clearAllArtworkButton => 'I-clear ang lahat ng artwork?';

  @override
  String get clearAllArtworkWarning =>
      'Sigurado ka bang gusto mong i-clear ang lahat ng na-download na artwork?';

  @override
  String get confirmClear => 'Kumpirmahin ang Pag-clear';

  @override
  String confirmClearMessage(String itemType) {
    return 'Sigurado ka bang gusto mong i-clear ang $itemType na ito?';
  }

  @override
  String get uploadButton => 'I-upload?';

  @override
  String get resolutionLabel => 'Resolution: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Ipakita lang ang artwork sa wika ng interface';

  @override
  String get confirmClearAll => 'Kumpirmahin ang Pag-clear ng Lahat';

  @override
  String get imageUploadSuccess => 'Matagumpay na na-upload ang larawan!';

  @override
  String imageUploadFailed(String error) {
    return 'Nabigong i-upload ang larawan: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nabigong itakda ang larawan: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nabigong tanggalin ang larawan: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nabigong i-clear ang lahat ng artwork: $error';
  }

  @override
  String get yes => 'Oo';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Mga Backdrop';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Thumbnail';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Disc Art';

  @override
  String get screenshotCategory => 'Screenshot';

  @override
  String get boxCoverCategory => 'Box Cover';

  @override
  String get boxRearCoverCategory => 'Box Rear Cover';

  @override
  String get menuArtCategory => 'Menu Art';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'backdrop';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'thumbnail';

  @override
  String get confirmItemArt => 'art';

  @override
  String get confirmItemDiscArt => 'disc art';

  @override
  String get confirmItemScreenshot => 'screenshot';

  @override
  String get confirmItemBoxCover => 'box cover';

  @override
  String get confirmItemBoxRearCover => 'box rear cover';

  @override
  String get confirmItemMenuArt => 'menu art';

  @override
  String get resolutionAll => 'Lahat';

  @override
  String get resolutionHigh => 'High (1080p+)';

  @override
  String get resolutionMedium => 'Medium (720p)';

  @override
  String get resolutionLow => 'Low (<720p)';

  @override
  String get sources => 'Mga Source';

  @override
  String get audiobookChapters => 'Mga Kabanata';

  @override
  String get audiobookBookmarks => 'Mga Bookmark';

  @override
  String get audiobookNotes => 'Mga Tala';

  @override
  String get audiobookQueue => 'Queue';

  @override
  String get audiobookTimeline => 'Timeline';

  @override
  String get audiobookTimelineEmpty => 'Walang laman ang timeline';

  @override
  String get audiobookFocusedTimeline => 'Focused Timeline';

  @override
  String get audiobookFullTimeline => 'Buong Timeline';

  @override
  String get audiobookExportBookmarks => 'I-export ang Mga Bookmark';

  @override
  String get audiobookExportNotes => 'I-export ang Mga Tala';

  @override
  String get audiobookExportAll => 'I-export Lahat';

  @override
  String audiobookExportSuccess(String path) {
    return 'Na-export sa $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Nabigo ang pag-export: $error';
  }

  @override
  String get audiobookLyrics => 'Lyrics';

  @override
  String get audiobookAddBookmark => 'Magdagdag ng bookmark';

  @override
  String get audiobookAddNote => 'Magdagdag ng tala';

  @override
  String get audiobookEditNote => 'I-edit ang tala';

  @override
  String get audiobookNoteHint => 'Magsulat ng tala para sa sandaling ito';

  @override
  String get audiobookSleepTimer => 'Sleep timer';

  @override
  String get audiobookSleepOff => 'Naka-off';

  @override
  String get audiobookSleepEndOfChapter => 'Katapusan ng kabanata';

  @override
  String get audiobookSleepCustom => 'Custom';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining na natitira';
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
  String get audiobookPlaybackSpeed => 'Bilis ng playback';

  @override
  String get audiobookRemainingTime => 'Natitira';

  @override
  String get audiobookElapsedTime => 'Lumipas';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Paatras ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Pasulong ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Nakaraang kabanata';

  @override
  String get audiobookNextChapter => 'Susunod na kabanata';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kabanata $current ng $total';
  }

  @override
  String get audiobookNoChapters => 'Walang kabanata';

  @override
  String get audiobookNoBookmarks => 'Wala pang bookmark';

  @override
  String get audiobookNoNotes => 'Wala pang tala';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Naidagdag ang bookmark sa $position';
  }

  @override
  String get audiobookSpeedReset => 'I-reset sa 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'I-save';

  @override
  String get audiobookCancel => 'Kanselahin';

  @override
  String get audiobookDelete => 'I-delete';

  @override
  String get subtitlePreferencesDescription =>
      'Baguhin ang mga subtitle mode, default na wika, hitsura, at mga rendering na opsyon.';

  @override
  String get subtitleRendering => 'Subtitle Rendering';

  @override
  String get displayOptions => 'Mga Opsyon sa Display';

  @override
  String get releaseDateAscending => 'Petsa ng Paglabas (Pataas)';

  @override
  String get releaseDateDescending => 'Petsa ng Paglabas (Pababa)';

  @override
  String get groupContributions => 'Pagsama-samahin ang Mga Kontribusyon';

  @override
  String get groupMultipleRoles => 'Pagsama-samahin ang maraming role';

  @override
  String get libraryWriteAccessWarningTitle => 'Babala sa Library Write Access';

  @override
  String get libraryWriteAccessHowToFix => 'Paano ito ayusin:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Magbigay ng write permission sa Jellyfin service user (hal. jellyfin o Docker PUID/PGID) para sa mga media library folder mo sa server.\n\n2. O, pumunta sa iyong Jellyfin Dashboard -> Libraries, i-edit ang library na ito, at i-disable ang \'Save artwork into media folders\' para i-store ang artwork sa internal database ng Jellyfin.';

  @override
  String get dismiss => 'I-dismiss';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Ang iyong \"$libraryName\" library ay naka-configure na mag-save ng artwork diretso sa mga media folder (naka-enable ang \'Save artwork into media folders\'). Ngunit, sinubukan ng Jellyfin ang write access at walang pahintulot na magsulat ng mga file sa directory na ito:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Mukhang nabigo ang Jellyfin na i-update ang artwork. Ang iyong library ay naka-configure na mag-save ng artwork diretso sa mga media folder (naka-enable ang \'Save artwork into media folders\'). Karaniwang nangyayari ang error na ito kapag walang pahintulot ang Jellyfin server process na magsulat ng mga file sa iyong mga media directory.';

  @override
  String get replay => 'I-replay';

  @override
  String get fileInformation => 'Impormasyon ng File';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Laki: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Petsa ng Pagdagdag: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Ipakita Lahat ($count) na Audio Track';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Ipakita Lahat ($count) na Subtitle Track';
  }

  @override
  String get checkingDirectPlay => 'Sinusuri ang kakayahan sa Direct Play...';

  @override
  String get directPlayCapabilityLabel => 'Kakayahan sa Direct Play: ';

  @override
  String get forced => 'Forced';

  @override
  String get transcodeContainerNotSupported =>
      'Hindi suportado ng player ang container format.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Hindi suportado ang video codec.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Hindi suportado ang audio codec.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Hindi suportado ang format ng subtitle (nangangailangan ng burning).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Hindi suportado ang audio profile.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Hindi suportado ang video profile.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Hindi suportado ang video level.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Hindi suportado ng device na ito ang video resolution.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Hindi suportado ang video bit depth.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Hindi suportado ang video framerate.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Lumalampas ang bitrate ng file sa streaming limit ng player.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Lumalampas ang video bitrate sa streaming limit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Lumalampas ang audio bitrate sa streaming limit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Hindi suportado ang bilang ng mga audio channel.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Hindi direktang suportado ang audio codec ($codec).';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: Kung sinusuportahan ng iyong audio receiver o soundbar ang $codec, i-enable ang Audio Passthrough sa mga setting ng Audio.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Lumampas sa limitasyon ng player ang bilang ng audio channel (${channels}ch).';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Isaayos ang \'Max Audio Channels\' o multichannel downmixing sa mga setting ng Audio.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Nangangailangan ng transcoding ang mga subtitle na ASS/SSA dahil naka-off ang Direct Play.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: I-enable ang \'ASS/SSA Direct Play\' sa mga setting ng Pag-play para direktang mag-play nang walang transcoding.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Kailangan ng transcode para sa mga PGS subtitle dahil naka-off ang Direct Play.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: I-enable ang \'PGS Direct Play\' sa mga setting ng Pag-play para direktang mag-play nang walang transcoding.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Hindi direktang sinusuportahan ang format ng subtitle ($codec) at kailangang i-burn in.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Lumalampas ang bitrate ng file ($fileBitrate) sa itinakdang limitasyon sa pag-stream ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Lumalampas ang bitrate ng file ($fileBitrate) sa limitasyon ng pag-stream na nakatakda sa server ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Taasan ang \'Max Streaming Bitrate\' sa mga setting ng Pag-play para payagan ang direct streaming.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Taasan ang \'Maximum Resolution\' sa mga setting ng Pag-play para payagan ang direct streaming.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Hindi sinusuportahan ng display na ito ang dynamic range ng video (hal. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Naka-disable ang direct play ng enhancement layer ng Dolby Vision Profile 7.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: I-enable ang \'Dolby Vision Profile 7 Direct Play\' sa mga setting ng Pag-play kung sinusuportahan ito ng iyong display.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Mas pinipili ang transcoding para sa fallback ng Dolby Vision ayon sa mga setting ng user.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: I-set ang \'Dolby Vision Fallback\' sa \'Play as HDR10\' sa mga setting ng Pag-play para maiwasan ang transcoding.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Hindi nag-uulat ng suporta para sa HDR o Dolby Vision ang nakakonektang display.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Walang suporta sa HDR10 ang nakakonektang display na kailangan para sa fallback ng Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Hindi suportado ang sample rate ng audio.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Hindi suportado ang bit depth ng audio.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Lumampas sa limitasyon ng player ang mga reference frame ng video.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Hindi suportado ang anamorphic na video.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Hindi sinusuportahan ang interlaced na video.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Kailangang i-transcode ang pangalawang audio stream.';

  @override
  String get transcodeDirectPlayError =>
      'Hindi sinusuportahan ang Direct Play para sa format ng media na ito.';

  @override
  String get sortServerOrder => 'Pagkakasunod-sunod ng Server';

  @override
  String get sortAlphabetical => 'Alpabetiko';

  @override
  String get sortReleaseAscending => 'Pagkakasunod ng Paglabas (Pataas)';

  @override
  String get sortReleaseDescending => 'Pagkakasunod ng Paglabas (Pababa)';

  @override
  String get sortCustomDragDrop => 'Custom (Drag-and-Drop)';

  @override
  String sortCurrent(String option) {
    return 'Ayusin: $option';
  }

  @override
  String get playlistSortOptions => 'Mga Opsyon sa Pag-sort ng Playlist';

  @override
  String playlistSortPill(String sort) {
    return 'Ayusin: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'I-reset ang Pag-sort';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Panoorin Muli ang S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Panoorin Muli ang Playlist';

  @override
  String get noSubtitlesFound => 'Walang nakitang subtitle.';

  @override
  String get adminControls => 'Mga Admin Control';

  @override
  String get impellerRendering => 'Rendering engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Ang Impeller ay ang modernong GPU renderer ng Flutter para sa mas maayos na animation at mas kaunting stutter. Sa ilang TV box at mas lumang GPU, maaari itong magdulot ng glitch o itim na video; i-off ito kung nakikita mo ang mga iyon. Pinipili ng Automatic ang pinakamahusay na default para sa iyong device. I-restart ang Moonfin para ilapat.';

  @override
  String get impellerAuto => 'Automatic';

  @override
  String get impellerOn => 'Naka-on';

  @override
  String get impellerOff => 'Naka-off';

  @override
  String get impellerRestartTitle => 'Kailangan ng restart';

  @override
  String get impellerRestartMessage =>
      'Kailangang mag-restart ang Moonfin para baguhin ang rendering engine. Isara ang app ngayon, pagkatapos ay buksang muli ito para ilapat.';

  @override
  String get impellerCloseNow => 'Isara ang app ngayon';

  @override
  String get adminRefreshLibrary => 'I-refresh ang Library';

  @override
  String get adminRefreshAllLibraries => 'I-refresh ang Lahat ng Library';

  @override
  String get adminRepoSortDateOldest => 'Petsang Idinagdag (Pinakaluma Muna)';

  @override
  String get adminRepoSortDateNewest => 'Petsang Idinagdag (Pinakabago Muna)';

  @override
  String get adminRepoSortNameAsc => 'Alpabetiko (A hanggang Z)';

  @override
  String get adminRepoSortNameDesc => 'Alpabetiko (Z hanggang A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Nilo-load ang Server Analytics... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Itugma sa source';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 na Pelikula';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 na TV Show';

  @override
  String get imdbMostPopularMovies => 'IMDb Pinakasikat na Mga Pelikula';

  @override
  String get imdbMostPopularTvShows => 'IMDb Pinakasikat na Mga TV Show';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb Pinakamababang Rating na Mga Pelikula';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb Pinakamataas na Rating na Mga Pelikulang Ingles';

  @override
  String get addToWatchlist => 'Idagdag sa Listahan ng Panonoorin';

  @override
  String get removeFromWatchlist => 'Tanggalin sa Listahan ng Panonoorin';

  @override
  String get watchlistUpdateFailed =>
      'Hindi ma-update ang listahan ng panonoorin';

  @override
  String get adminSearchParameters => 'Mga Parameter ng Paghahanap';

  @override
  String get adminCurrentMetadata => 'Kasalukuyang Metadata';

  @override
  String get adminLabelYear => 'Taon';

  @override
  String get adminReplaceImages => 'Palitan ang mga kasalukuyang larawan';

  @override
  String get adminBackToSearch => 'Bumalik sa Mga Pamantayan ng Paghahanap';

  @override
  String get grouping => 'Pagpapangkat';

  @override
  String get groupByType => 'Igrupo ayon sa Uri';

  @override
  String get playlistTypes => 'Mga Uri ng Playlist';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Musika)';

  @override
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Aklat';

  @override
  String get playlistTypePhoto => 'Larawan';

  @override
  String get playlistTypeMixed => 'Halo';

  @override
  String get videoPlaylistsSection => 'Mga Playlist ng Video';

  @override
  String get musicVideoPlaylistsSection => 'Mga Playlist ng Music Video';

  @override
  String get audioPlaylistsSection => 'Mga Audio Playlist';

  @override
  String get audiobookPlaylistsSection => 'Mga Playlist ng Audiobook';

  @override
  String get bookPlaylistsSection => 'Mga Playlist ng Libro';

  @override
  String get photoPlaylistsSection => 'Mga Playlist ng Larawan';

  @override
  String get mixedPlaylistsSection => 'Mga Pinaghalong Playlist';

  @override
  String get currentTime => 'Kasalukuyang Oras';

  @override
  String get playbackTimeDisplay => 'Oras sa Progress Bar';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Piliin kung aling mga label ng oras ang lalabas sa paligid ng progress bar ng pag-play.';

  @override
  String get playbackTimeTotal => 'Kabuuang tagal';

  @override
  String get playbackTimeRemaining => 'Natitirang oras';

  @override
  String get playbackTimeEndsAt => 'Matatapos nang';

  @override
  String get playbackTimeElapsed => 'Lumipas na oras';

  @override
  String get playbackTimeVideoSection => 'Video Player';

  @override
  String get playbackTimeMusicSection => 'Player ng Musika';

  @override
  String get playbackTimeSlotDescription =>
      'Piliin kung ano ang ipapakita rito, o itago ito.';

  @override
  String get playbackTimeAboveBarLeft => 'Sa itaas ng bar, kaliwa';

  @override
  String get playbackTimeAboveBarCenter => 'Sa itaas ng bar, gitna';

  @override
  String get playbackTimeAboveBarRight => 'Sa itaas ng bar, kanan';

  @override
  String get playbackTimeBelowBarLeft => 'Sa ibaba ng bar, kaliwa';

  @override
  String get playbackTimeBelowBarCenter => 'Sa ibaba ng bar, gitna';

  @override
  String get playbackTimeBelowBarRight => 'Sa ibaba ng bar, kanan';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Piliin kung ano ang ipapakita sa kanang bahagi ng progress bar ng musika.';

  @override
  String get groupByTitle => 'Igrupo ayon sa';

  @override
  String get groupByDecade => 'Dekada (Taon)';

  @override
  String get groupByParentalRating => 'Rating ng Magulang';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Ipakita ang Alpabeto';

  @override
  String get libraryFolderView => 'View ng Folder';

  @override
  String get personalRatingStyle => 'Estilo ng Personal na Rating';

  @override
  String get personalRatingThumbs => 'Gusto / hindi gusto';

  @override
  String get personalRatingStars => '5 bituin';

  @override
  String get personalRatingNumeric => 'Numerong rating na hanggang 10';

  @override
  String get personalRatingIntervals => 'Mga Pagitan ng Rating';

  @override
  String get personalRatingIntervalWhole => 'Buo (1)';

  @override
  String get personalRatingIntervalHalf => 'Kalahati (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Sangkapat (0.25)';

  @override
  String get rate => 'I-rate';

  @override
  String get like => 'Gusto';

  @override
  String get dislike => 'Hindi Gusto';

  @override
  String get personalRatingClear => 'I-clear ang rating';

  @override
  String get personalRatingRated => 'Na-rate na';

  @override
  String get personalRatingMine => 'Aking Rating';

  @override
  String get personalRatingSaveFailed => 'Hindi ma-save ang rating';

  @override
  String get increase => 'Dagdagan';

  @override
  String get decrease => 'Bawasan';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Sinimulan na';

  @override
  String get filterUnreleased => 'Hindi pa naipapalabas';

  @override
  String get filterTrailers => 'Mga trailer';

  @override
  String get filterExtras => 'Mga Extra';

  @override
  String get filterThemeSongs => 'Mga Theme Song';

  @override
  String get filterThemeVideos => 'Mga Theme Video';

  @override
  String get source => 'Pinagmulan';

  @override
  String get years => 'Mga Taon';

  @override
  String get audioLanguage => 'Wika ng Audio';

  @override
  String get subtitleLanguage => 'Wika ng Subtitle';

  @override
  String get clearFilters => 'I-clear ang mga Filter';

  @override
  String get seerrShortcutsRow => 'Pag-browse sa Seerr';

  @override
  String get seerrReleased => 'Inilabas';

  @override
  String get seerrMinRating => 'Pinakamababang Rating';

  @override
  String get seerrMinVotes => 'Pinakamababang Boto';

  @override
  String get seerrOriginalLanguage => 'Orihinal na Wika';

  @override
  String get seerrRuntime => 'Runtime';

  @override
  String get seerrStatusReturning => 'Bumabalik';

  @override
  String get seerrStatusPlanned => 'Nakaplano';

  @override
  String get seerrStatusInProduction => 'Nasa Produksyon';

  @override
  String get seerrStatusCanceled => 'Kinansela';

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
  String get subtitleHdrSeparate => 'Hiwalay na Istilo sa HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Mas maliwanag ang puti sa HDR kaysa sa SDR, kaya maiiwasan ang silaw kapag mas madilim ang estilo rito';

  @override
  String get subtitleBold => 'Makapal na Teksto';

  @override
  String get subtitleStrokeWidth => 'Kapal ng Stroke ng Teksto';

  @override
  String get subtitleFont => 'Font';

  @override
  String get subtitleFontDescription =>
      'Dina-download ang mga font mula sa Google Fonts sa unang beses na pipiliin mo ang mga ito';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Hindi ma-download ang $font';
  }

  @override
  String get subtitleShadow => 'Anino ng Teksto';

  @override
  String get subtitleShadowIntensity => 'Tindi ng Anino';

  @override
  String get subtitleShadowOffset => 'Layo ng Anino';

  @override
  String get subtitleShadowBlur => 'Labo ng Anino';

  @override
  String get scrollSensitivity => 'Sensitivity ng Pag-scroll';

  @override
  String get scrollSensitivitySubtitle =>
      'Gaano kalayo ang pag-scroll sa bawat ikot ng mouse wheel';

  @override
  String get mediaDetailsAndSpoilers => 'Mga Detalye ng Media at Spoiler';

  @override
  String get openTrailersExternally =>
      'Buksan ang mga Trailer sa External na App';

  @override
  String get openTrailersExternallySubtitle =>
      'Magbubukas ang mga trailer sa YouTube app o browser sa halip na sa built-in na player';

  @override
  String get hideDetailsMediaDescription => 'Itago ang Paglalarawan ng Media';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Itago ang paglalarawan ng pelikula o episode.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Ipakita o Itago ang Paglalarawan ng Media';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Itago ang mga paglalarawan ng media sa iba\'t ibang pahina ng detalye.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Pagpapakita ng Paglalarawan ng Media';

  @override
  String get hideMediaDescriptionMovie => 'Mga Pahina ng Pelikula';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Itago ang mga paglalarawan sa mga pahina ng detalye ng pelikula';

  @override
  String get hideMediaDescriptionShow => 'Mga Pahina ng Serye';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Itago ang mga paglalarawan sa mga pahina ng detalye ng serye sa TV';

  @override
  String get hideMediaDescriptionSeason => 'Mga Pahina ng Season';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Itago ang mga paglalarawan sa mga pahina ng detalye ng season';

  @override
  String get hideMediaDescriptionEpisode => 'Mga Pahina ng Episode';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Itago ang mga paglalarawan sa mga pahina ng detalye ng episode, mga listahan ng episode ng season, at drawer ng player';

  @override
  String get hideMediaDescriptionBoxSet => 'Mga Pahina ng Koleksyon';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Itago ang mga paglalarawan sa mga pahina ng koleksyon at box set';

  @override
  String get detailUseSeriesThumbnails => 'Gamitin ang Mga Thumbnail ng Serye';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Gamitin ang thumbnail ng serye para sa lahat ng thumbnail sa Classic na pahina ng mga detalye';

  @override
  String get minimalistEpisodeDetails => 'Mga Detalye ng Episode sa Minimalist';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Ipakita ang paglalarawan, tagal at progress ng bawat episode sa mga episode card ng Minimalist.';

  @override
  String get hideHomeMediaDescription => 'Itago ang Paglalarawan ng Media';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Itago ang paglalarawan ng pelikula o episode.';

  @override
  String get hideHomeWatchProgress => 'Itago ang Progreso ng Panonood';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Itago ang progress bar sa mga poster na nasimulan mo nang panoorin.';

  @override
  String get hideHomeUnwatchedCount => 'Itago ang Bilang ng Hindi pa Napanood';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Itago ang badge na nagpapakita kung ilang episode pa ang natitirang panoorin.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Ipagpatuloy ang Panonood at Susunod na Panonoorin';

  @override
  String get setupSkip => 'Laktawan ang setup';

  @override
  String get setupNavbarQuestion => 'Saan dapat ilagay ang navigation?';

  @override
  String get setupMediaBarQuestion =>
      'Ano ang gusto mong hitsura ng itaas na bahagi ng Home screen mo?';

  @override
  String get setupHomeRowsQuestion =>
      'Ano ang gusto mong hitsura ng mga hanay mo?';

  @override
  String get setupDetailQuestion =>
      'Ano ang gusto mong hitsura ng pelikula o serye kapag binuksan mo ito?';

  @override
  String get setupTourQuestion =>
      'Handa ka na. Narito ang iba pang makikita rito.';

  @override
  String get setupPlaybackLanguages => 'Mga wika ng pag-play';

  @override
  String get setupOptional => 'Opsyonal';

  @override
  String get setupStyleClassic => 'Classic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Compact. Mas maraming row sa screen nang sabay-sabay.';

  @override
  String get setupRowsModernHint =>
      'Mas malalaking card na may mga pamagat sa ilalim.';

  @override
  String get setupRowsCarouselHint =>
      'Mga poster na may malaking panel ng detalye sa ibaba.';

  @override
  String get setupDetailClassicHint => 'Nakasentro ang lahat sa isang hanay.';

  @override
  String get setupDetailModernHint =>
      'Sinematiko, na may mga tab para sa cast at mga extra.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Hero muna, na may mga pop-up card para sa cast at mga extra.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Full-screen, sunod-sunod ang mga seksyon sa halip na mga tab.';

  @override
  String get setupStyleMinimalist => 'Minimalist';

  @override
  String get setupDetailMinimalistHint =>
      'Artwork, isang play button, at ang mga episode.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'Nasa harap ang poster, nasa ilalim nito ang I-play, at nasa tabi nito ang mga detalye.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get setupDetailPremiereHint =>
      'Nasa gitna ang pamagat sa ibabaw ng full screen na backdrop, at nasa ibaba ng pahina ang iba pa.';

  @override
  String get setupStyleQuickLook => 'Mabilis na Tingin';

  @override
  String get setupDetailQuickLookHint =>
      'Drawer sa ibabaw ng kasalukuyan mong screen, na may pag-play at mga pangunahing detalye, at isang pindot lang ang buong pahina.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Nasa salaming panel ang pamagat sa ibabaw ng malabong artwork nito, at nasa ilalim ng mga button ang mga tab.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'May ilaw na mga tab sa itaas ng pamagat, isang tiket para mag-play, at nasa sariling tab ang bawat bahagi ng pahina.';

  @override
  String get marqueeNowShowing => 'Palabas ngayon';

  @override
  String get marqueeDirectorsWriters => 'Mga direktor at manunulat';

  @override
  String get marqueePartOf => 'Bahagi ng';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Direct Play sa device na ito';

  @override
  String get marqueeEpisodeDetails => 'Mga detalye ng episode';

  @override
  String get marqueeOpenSeason => 'Buksan ang season';

  @override
  String get marqueeNowReading => 'Binabasa ngayon';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, libro $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Chapter $number ng $count';
  }

  @override
  String get marqueePerson => 'Tao';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sa $count pamagat',
      one: 'Sa $count pamagat',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Malapit nang ipalabas';

  @override
  String get marqueeNotInLibrary => 'Wala sa iyong library';

  @override
  String marqueeRequestedOn(String date) {
    return 'Ni-request noong $date';
  }

  @override
  String get marqueeArtist => 'Artist';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelikula',
      one: '$count pelikula',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position sa $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count sa library mo';
  }

  @override
  String get marqueeDirectPlayNo => 'Nagta-transcode sa device na ito';

  @override
  String get setupNavbarStyleQuestion =>
      'Ano ang gusto mong hitsura ng bottom bar?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Ano ang gusto mong hitsura ng top bar?';

  @override
  String get setupSidebarStyleQuestion =>
      'Ano ang gusto mong hitsura ng sidebar?';

  @override
  String get setupNavbarStyleDockHint =>
      'Lumulutang na pill na may label sa ilalim ng bawat tab.';

  @override
  String get setupNavbarStyleSplitHint =>
      'May sariling button ang Paghahanap, at lumiliit ang bar habang nagso-scroll ka.';

  @override
  String get setupNavbarStyleStripHint =>
      'Isang bar na sumasakop sa buong lapad sa ibaba.';

  @override
  String get setupPickALook => 'Pumili ng hitsura';

  @override
  String get setupTourMoreHeader => 'Marami pang naghihintay sa Mga Setting';

  @override
  String get setupTourBulletRequests => 'Mga request sa Seerr';

  @override
  String get setupTourBulletThemes => 'Mga custom na tema';

  @override
  String get setupTourBulletDownloads => 'Mga offline na download';

  @override
  String get setupTourBulletMore => 'At marami pang iba';

  @override
  String setupStepOf(int current, int total) {
    return 'Hakbang $current ng $total';
  }

  @override
  String get setupCurrent => 'Kasalukuyan';

  @override
  String get setupMoonbaseTitle => 'Idagdag ang Moonbase sa iyong server';

  @override
  String get setupMoonbaseHint =>
      'Libreng server plugin na nagbubukas ng higit pang feature ng Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Libre ang Moonbase at tumatakbo sa iyong server. Gamit ito, magkakaroon ang Moonfin ng:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Admin lang ng server ang puwedeng mag-install nito. Ipadala sa kanya ang link na ito.';

  @override
  String get setupMoonbaseManualSteps =>
      'May ilang hakbang na kailangan sa server mo para ma-install ito. Nasa link na ito ang lahat.';

  @override
  String get setupMoonbaseInstalling => 'Ini-install ang Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Naka-install na ang Moonbase. Gagana ito kapag nag-restart ang server, kaya hihinto ang anumang nagpe-play ngayon.';

  @override
  String get setupMoonbaseRestarting =>
      'Nagre-restart ang server. Mag-o-on ang Moonbase kapag bumalik na ito.';

  @override
  String get moonbaseFeatureSync =>
      'Naka-sync ang mga setting sa lahat ng device mo';

  @override
  String get moonbaseFeatureRatings =>
      'Mga karagdagang rating at review mula sa TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Mga custom na row mula sa iyong mga paboritong listahan';

  @override
  String get moonbaseFeatureGames =>
      'Mga retro na laro na may naka-sync na save';

  @override
  String get moonbaseFeatureCalendar => 'Kalendaryo ng mga paparating';

  @override
  String get moonbaseFeatureCollections =>
      'Sarili mong ayos para sa bawat koleksyon';

  @override
  String get moonbaseFeatureMessages =>
      'Mga mensahe mula sa admin ng server mo';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Hindi ma-install ang Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Pataas at pababa para mag-preview · OK para pumili · Back nang dalawang beses para laktawan';

  @override
  String get setupNavbarTopHint => 'Mga tab sa itaas ng screen.';

  @override
  String get setupNavbarLeftHint =>
      'Makitid na hanay ng mga icon sa kaliwang bahagi.';

  @override
  String get setupNavbarBottomHint =>
      'Mga tab sa ibabang gilid, madaling maabot ng hinlalaki mo.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Malaking artwork na may nakapatong na pamagat, mga detalye at buod.';

  @override
  String get setupMediaBarMakdHint =>
      'Malaking artwork na tampok ang malaking logo ng pamagat.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Nakahilera ang mga pamagat na parang mga spine ng libro sa istante, at nakaharap ang tampok.';

  @override
  String get setupMediaBarGalleryHint =>
      'Nakabukas ang tampok na pamagat, habang nakahanay sa tabi nito ang mga susunod.';

  @override
  String get setupMediaBarBannerHint =>
      'Mas maikling banner sa itaas ng iyong mga row, kaya mas marami ang magkakasya sa screen.';

  @override
  String get setupMediaBarAyaHint =>
      'Una ang artwork sa naka-frame na panel, at nasa ilalim mismo ang iyong mga row.';

  @override
  String get setupMediaBarOffHint =>
      'Walang tampok na bahagi. Diretso nang magbubukas ang Home sa iyong mga row.';

  @override
  String get runSetupAgain => 'Patakbuhin ulit ang setup';

  @override
  String get serverMessages => 'Mga Mensahe';

  @override
  String get serverMessagesEmpty => 'Wala pang mensahe mula sa iyong server';

  @override
  String get serverMessagesMarkAllRead => 'Markahan lahat bilang nabasa';

  @override
  String get serverMessagesShowButton => 'Ipakita ang Button ng Mga Mensahe';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Nagdaragdag ng button sa menu para sa mga mensahe mula sa admin ng iyong server';

  @override
  String get showBookDiscoverTab => 'Ipakita ang Pagtuklas sa Library ng Libro';

  @override
  String get showBookDiscoverTabDescription =>
      'Mag-browse ng mga pamagat mula sa Open Library at LibriVox sa iyong mga library ng libro at audiobook';

  @override
  String get bookFoldersAsSeries =>
      'Ituring ang mga folder ng libro bilang serye';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Ituring na serye ang mga folder na may lamang libro sa halip na umasa sa metadata ng bawat libro';

  @override
  String get autoDownloadNewEpisodes =>
      'I-auto-download ang mga bagong episode';

  @override
  String get autoDownloadStop => 'Ihinto ang auto-download';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nagda-download ng mga bagong episode, hanggang $count na hindi pa napapanood sa isang pagkakataon',
      one:
          'Nagda-download ng mga bagong episode, hanggang $count na hindi pa napapanood sa isang pagkakataon',
      zero: 'Nagda-download ng bawat bagong episode',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Naka-on • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Nagda-download lang ang mga naka-transcode na kalidad habang nakabukas ang Moonfin. Nagda-download din ang orihinal na kalidad sa background.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Hindi maipagpapatuloy ang mga naka-transcode na download kapag naputol at magsisimula ulit sa umpisa. Maaaring ipagpatuloy ang orihinal na kalidad.';

  @override
  String get autoDownloadForegroundOnly =>
      'Nagda-download lang habang nakabukas ang Moonfin';

  @override
  String get autoDownloadQualityTitle => 'Kalidad ng auto-download';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Naka-on ang auto-download para sa $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Inihinto ang auto-download para sa $title';
  }

  @override
  String get smartDownloadsSection => 'Mga Smart Download';

  @override
  String get smartDownloadsEnable => 'I-download ang mga Susunod na Episode';

  @override
  String get smartDownloadsEnableDescription =>
      'Kapag natapos mo ang isang episode sa anumang device, ida-download ng Moonfin ang mga susunod. Binubura ang mga na-download na episode kapag napanood na.';

  @override
  String get smartDownloadsKeepReady =>
      'Mga Episode na Pananatilihing Naka-download';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pinananatiling naka-download ang susunod na $count episode',
      one: 'Pinananatiling naka-download ang susunod na $count episode',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Mananatili sa device mo ang mga episode na naka-download na. Ilalapat ang bagong bilang sa mga susunod na download.';

  @override
  String get autoDownloadSection => 'Mga awtomatikong download';

  @override
  String get autoDownloadEnable => 'I-on ang mga Awtomatikong Download';

  @override
  String get autoDownloadEnableSubtitle =>
      'Nagda-download ng mga bagong episode ng mga seryeng sinusundan mo. Maaari pa ring i-download nang mano-mano ang mga kasalukuyang episode.';

  @override
  String get autoDownloadKeepUnwatched =>
      'Panatilihin ang mga Hindi pa Napanood na Episode';

  @override
  String get autoDownloadKeepAll => 'Lahat';

  @override
  String get autoDownloadDelete => 'Burahin ang mga Na-download na Episode';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kung kailan tatanggalin ang mga episode na na-download para sa mga seryeng sinusundan mo, pagkatapos mong panoorin ang mga ito';

  @override
  String get removeWatchedDownloads => 'Tanggalin ang mga Napanood na Download';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kung kailan tatanggalin ang mga episode at pelikulang ikaw mismo ang nag-download. Ang mga papanoorin mo lang pagkatapos i-on ito ang tatanggalin';

  @override
  String get removeWatchedAsk => 'Tanungin ako';

  @override
  String get deleteFinishedDownloadTitle => 'Burahin ang download na ito?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Natapos mo na ang $title. Burahin ang download nito para magbakante ng espasyo, o panatilihin ito at huwag nang magtanong.';
  }

  @override
  String get notNow => 'Hindi Ngayon';

  @override
  String get keepDownloaded => 'Panatilihing Naka-download';

  @override
  String get keepDownloadedSubtitle =>
      'Huwag kailanman itong awtomatikong tanggalin pagkatapos panoorin';

  @override
  String get autoDownloadDeleteNever => 'Hindi kailanman';

  @override
  String get autoDownloadDeleteImmediately => 'Agad pagkatapos panoorin';

  @override
  String get autoDownloadDeleteAfterDay => '1 araw pagkatapos panoorin';

  @override
  String get autoDownloadDeleteAfterWeek => '1 linggo pagkatapos panoorin';

  @override
  String get autoDownloadBackgroundRefresh => 'Suriin sa Background';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Payagan ang system na pana-panahong tingnan kung may mga bagong episode habang nakasara ang Moonfin';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Naka-disable ang Background App Refresh para sa Moonfin. I-on ito sa Mga Setting ng iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Nililimitahan ang paggamit sa background ng Moonfin sa Mga Setting ng Android.';

  @override
  String get autoDownloadCheckNow => 'Suriin Ngayon';

  @override
  String get autoDownloadChecking => 'Sinusuri...';

  @override
  String get autoDownloadNeverChecked => 'Hindi pa nasusuri';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episode ang nasa pila',
      one: '$queued episode ang nasa pila',
      zero: 'walang bago',
    );
    return 'Huling pagsuri $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Nabigo ang huling pagsusuri ($when): $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Mga sinusundang serye';

  @override
  String get autoDownloadNoSubscriptions =>
      'Magbukas ng serye at piliin ang \"I-auto-download ang mga bagong episode\" sa menu ng download nito';

  @override
  String get autoDownloadRemove => 'Itigil ang pagsunod';

  @override
  String get autoDownloadStorageFull => 'Hindi sapat ang storage';

  @override
  String get autoDownloadWaitingForWifi => 'Naghihintay ng WiFi';

  @override
  String get downloadNotificationRunning => 'Nagda-download';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Nagda-download ($done/$total)';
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
      other: 'Tapos na ang mga pag-download',
      one: 'Tapos na ang mga pag-download',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'Nai-save ang $name para sa offline';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item ang na-save para sa offline na paggamit',
      one: '$count item ang na-save para sa offline na paggamit',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '$count episode',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Nabigo ang pag-download';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Mensahe mula sa server';

  @override
  String get serverMessagesNotificationReceived => 'May natanggap na mensahe';

  @override
  String get downloadStorageLimitReached =>
      'Naabot na ang limitasyon ng storage. Magbakante ng espasyo o taasan ang limitasyon.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Hindi sapat ang storage: $needed ang kailangan, $free ang bakante';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Hindi sapat ang storage para sa mga bagong episode';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode ang naghihintay ng espasyo.',
      one: '$count episode ang naghihintay ng espasyo.',
    );
    return '$_temp0 Magbakante ng espasyo o taasan ang limitasyon sa pag-download.';
  }

  @override
  String get pageTransitions => 'Mga Transisyon ng Pahina';

  @override
  String get pageTransitionsSubtitle =>
      'Ina-adjust ang tagal ng fade kapag lumilipat sa pagitan ng mga pahina';

  @override
  String get navigationSpeed => 'Bilis ng Nabigasyon';

  @override
  String get navigationSpeedSubtitle =>
      'Ina-adjust kung gaano kabilis lumilipat ang focus indicator sa pagitan ng mga item at hanay';

  @override
  String get modernCardsTransitionSpeed =>
      'Bilis ng Transition ng mga Modern Card';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Inaayos ang bilis ng animation kapag pinapalaki ang mga naka-focus na modern card';

  @override
  String get animationSpeedExtraSlow => 'Napakabagal';

  @override
  String get animationSpeedSlow => 'Mabagal';

  @override
  String get animationSpeedMedium => 'Katamtaman';

  @override
  String get animationSpeedFast => 'Mabilis';

  @override
  String get animationSpeedOff => 'Naka-off';

  @override
  String get pageTransitionFadeNone => 'Walang Fade';

  @override
  String get pageTransitionFadeShort => 'Maikling Fade';

  @override
  String get pageTransitionFadeMedium => 'Katamtamang Fade';

  @override
  String get pageTransitionFadeLong => 'Mahabang Fade';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Sensitivity ng Pag-swipe sa Touchpad';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Gaano kalayo ang galaw ng focus sa bawat pag-swipe sa touchpad ng Siri Remote';

  @override
  String get appleTvHomeScreen => 'Home screen ng Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Ang ipinapakita ng home screen ng Apple TV sa itaas ng icon ng Moonfin kapag napili ito. Mananatili ang setting na ito sa device na ito.';

  @override
  String get topShelfLatestMedia => 'Pinakabagong media';

  @override
  String get topShelfAppBanner => 'Banner ng Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Iwasan ng Video ang Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Sa landscape, tinatakpan ng camera housing ang isang gilid ng screen. Inilalayo nito ang larawan mula roon, na may epekto lang sa mga video na sapat ang lapad para umabot dito.';

  @override
  String get bottomNavbarStyle => 'Istilo ng Bottom Bar';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Split';

  @override
  String get bottomNavbarStyleStrip => 'Strip';

  @override
  String get bottomNavbarTabs => 'Mga Tab sa Bottom Bar';

  @override
  String get bottomNavbarTabsDescription =>
      'Mag-pin ng hanggang 3 tab sa pagitan ng Home at Ikaw. Nasa hub ng bottom navbar ang lahat ng iba pa.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatic';

  @override
  String get bottomNavbarTabsPinned => 'Naka-pin';

  @override
  String get bottomNavbarTabsAvailable => 'Available';

  @override
  String get bottomNavbarTabsReset => 'I-reset sa Awtomatiko';

  @override
  String get bottomNavbarTabsLimit =>
      'Maaari kang mag-pin ng hanggang 3 tab. Tanggalin ang isa para mag-pin ng iba.';

  @override
  String get bottomNavbarTabTurnedOff => 'Naka-off sa ilalim ng Mga Button';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Sa istilong Split, palaging may sariling button ang Paghahanap.';

  @override
  String get bottomNavbarButtonsNote =>
      'Ang mga ito ang nagtatakda kung ano ang lalabas sa hub ng bottom navbar at kung aling mga tab ang maaari mong i-pin sa bottom bar. Hindi nakalista rito ang mga tab na nasa bar na.';

  @override
  String get navYou => 'Ikaw';

  @override
  String get cinemaSkipPrerolls => 'Button na Laktawan sa Cinema Mode';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Magpakita ng button na Laktawan habang nagpe-play ang mga trailer ng Cinema Mode, patalastas, at iba pang pre-roll.';

  @override
  String get detailsPage => 'Pahina ng mga Detalye';

  @override
  String get storageAndDownloads => 'Storage at Mga Download';

  @override
  String get integrations => 'Mga pagsasama';

  @override
  String get settingsSync => 'Pag-sync ng mga Setting';

  @override
  String get settingsSyncSubtitle =>
      'Pag-sync ng Moonbase plugin at mga profile sa pag-customize';

  @override
  String get navigationBar => 'Navigation Bar';

  @override
  String get homeRows => 'Mga Row';

  @override
  String get arrangeRows => 'Ayusin ang mga Hanay';

  @override
  String get arrangeRowsSubtitle =>
      'I-on at i-off ang mga hanay at ilipat ang mga ito gamit ang Kaliwa at Kanan';

  @override
  String get homeRowsSubtitle =>
      'I-on o i-off ang mga hanay at baguhin ang ayos ng mga ito';

  @override
  String get rowOptions => 'Mga Opsyon sa Row';

  @override
  String get rowOptionsSubtitle => 'Pag-aayos at nilalaman para sa bawat row';

  @override
  String get imageTypePerRow => 'Uri ng Larawan bawat Hanay';

  @override
  String get externalSources => 'Mga Panlabas na Pinagmulan';

  @override
  String get qualityAndDecoding => 'Kalidad at Decoding';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrate, resolusyon, decoding, HDR, at Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Paglaktaw at Autoplay';

  @override
  String get advancedPlayback => 'Advanced na Pag-play';

  @override
  String get advancedPlaybackSubtitle =>
      'Pag-route ng player, mga external na player, at mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Buksan sa External na Player';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transcode Stream: Mataas na Kalidad (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transcode Stream: Katamtamang Kalidad (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transcode Stream: Mababang Kalidad (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Pag-sign In, PIN code, Kids Mode, kontrol ng magulang, at pag-sync ng mga setting';

  @override
  String get settingsGeneralSubtitle => 'Wika, orasan, input, at performance';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigation, Home screen, mga library, pahina ng mga detalye, at mga tema';

  @override
  String get settingsHomeScreenSubtitle =>
      'Mga row, media bar, hitsura, at panlabas na source';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Pagpapakita, pagkakasunod-sunod, at mga pahina ng library';

  @override
  String get settingsDetailsPageSubtitle =>
      'Layout, mga button, mga seksyon, mga rating, at musika ng tema';

  @override
  String get settingsPlaybackSubtitle =>
      'Player, kalidad, audio, mga subtitle, paglaktaw, at mga watch party';

  @override
  String get settingsStorageSubtitle =>
      'Mga download, lokasyon ng storage, at cache ng larawan';

  @override
  String get settingsServicesSubtitle => 'Seerr at mga Badge ng Tagumpay';

  @override
  String get settingsSignInSection => 'Pag-sign In';

  @override
  String get settingsFamilySection => 'Pamilya';

  @override
  String get settingsServersSection => 'Mga Server';

  @override
  String get settingsLanguageSection => 'Wika';

  @override
  String get settingsInputSection => 'Input';

  @override
  String get settingsMotionSection => 'Galaw';

  @override
  String get settingsContentsSection => 'Nilalaman';

  @override
  String get settingsLooksSection => 'Hitsura';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio at Mga Subtitle';

  @override
  String get settingsSkippingAndQueueSection => 'Paglaktaw at Pila';

  @override
  String get settingsWatchTogetherSection => 'Naka-enable ang SyncPlay';

  @override
  String get settingsAdvancedSection => 'Advanced';

  @override
  String get settingsDecodingAndRenderingSection => 'Pag-decode at Pag-render';

  @override
  String get settingsAudioStreamSection => 'Stream ng Audio';

  @override
  String get settingsAudioOutputSection => 'Output ng Audio';

  @override
  String get settingsPassthroughSettingsSection => 'Mga Setting ng Passthrough';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Mga Row ng Seerr sa Home Page';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Mga Naka-save na Custom na Row sa Home';

  @override
  String get settingsRewatchSection => 'Panoorin Ulit';

  @override
  String get favoritesSwitchViewSection => 'Lumipat ng View';

  @override
  String get playerSettingsSubtitle =>
      'Mga kontrol, pag-seek, mga button ng player, at trick play';

  @override
  String get siloPasswordChangeTitle => 'Pumili ng bagong password';

  @override
  String get siloPasswordChangeMessage =>
      'May pansamantalang password ang account na ito. Pumili ng bagong password para matapos ang pag-sign in.';

  @override
  String get siloPasswordChangeNew => 'Bagong password';

  @override
  String get siloPasswordChangeConfirm => 'Kumpirmahin ang bagong password';

  @override
  String get siloPasswordChangeSubmit => 'Palitan ang password';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gumamit ng hindi bababa sa $count character',
      one: 'Gumamit ng hindi bababa sa $count character',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong =>
      'Masyadong mahaba ang password na iyon';

  @override
  String get siloPasswordChangeMismatch => 'Hindi tugma ang mga password';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Pumili ng password na iba sa pansamantalang password';

  @override
  String get siloPasswordChangeFailed =>
      'Hindi mapalitan ang password. Subukan ulit.';

  @override
  String get siloPasswordChangeUnavailable =>
      'May pansamantalang password ang account na ito, at hindi pinapayagan ng server na ito na palitan ito rito. Palitan ito sa web app ng Silo, pagkatapos ay mag-sign in ulit.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Napalitan na ang iyong password. Mag-sign in gamit ang bagong password.';

  @override
  String get siloServerRowSubtitle => 'Mula sa iyong server';

  @override
  String get playlistSortReleaseDate => 'Petsa ng Paglabas';

  @override
  String get playlistSortCriticRating => 'Rating ng Kritiko';

  @override
  String get playlistSortRuntime => 'Runtime';

  @override
  String get playlistSortLastPlayed => 'Huling Naglaro';

  @override
  String get playlistSortPlayCount => 'Bilang ng Pag-play';

  @override
  String get playlistSortRandom => 'Random';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ang aktibo',
      one: '$count ang aktibo',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Walang track na tumutugma sa mga aktibong filter';

  @override
  String get librarySortPlaylistOrder => 'Pagkakasunod-sunod ng Playlist';

  @override
  String get librarySortDateAdded => 'Petsa ng Pagdagdag';

  @override
  String get librarySortDateEpisodeAdded => 'Petsa ng Pagdagdag ng Episode';

  @override
  String get librarySortParentalRating => 'Rating ng Magulang';

  @override
  String get librarySortMyRating => 'Aking Rating';

  @override
  String get librarySortAlbumArtist => 'Artist ng Album';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Numero ng Track';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Mga Folder Muna';

  @override
  String get librarySortLength => 'Haba';

  @override
  String get homeScreenBackdrop => 'Backdrop ng Home Screen';

  @override
  String get homeScreenBackdropFullScreen => 'Buong Screen';

  @override
  String get homeScreenBackdropCorner => 'Sulok';

  @override
  String get homeScreenBackdropTop => 'Itaas';

  @override
  String get detailsScreenBackdrop => 'Backdrop sa Screen ng Detalye';

  @override
  String get shuffleBackdrops => 'I-shuffle ang mga Backdrop';

  @override
  String get shuffleBackdropsDescription =>
      'Ipakita ang mga backdrop sa pagkakasunod-sunod ng server o nang random';

  @override
  String get backdropDuration => 'Tagal ng Backdrop';

  @override
  String get detailsBackdropSize => 'Laki ng Backdrop';

  @override
  String get detailsBackdropFullScreen => 'Buong Screen';

  @override
  String get detailsBackdropFit => 'Angkop';

  @override
  String get libraryBackdrops => 'Mga Backdrop ng Library';

  @override
  String get playbackInfoChannel => 'Channel';

  @override
  String get playbackInfoProgram => 'Programa';

  @override
  String get playbackInfoWhy => 'Bakit';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Pagsusuri sa compatibility ng server';

  @override
  String get playbackInfoBitrateUnavailable => 'Hindi available ang bitrate';

  @override
  String get playbackInfoQualityLimit => 'Limitasyon sa Kalidad';

  @override
  String get playbackInfoFrameRate => 'Frame Rate';

  @override
  String get playbackInfoDelivery => 'Paghahatid';

  @override
  String get playbackInfoFile => 'File';

  @override
  String get playbackInfoTechnical => 'Teknikal';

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
    return '$count channel';
  }

  @override
  String get playbackInfoBurnedIn => 'Isinama ng server sa video';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (orihinal $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (na-convert mula sa $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, na-convert mula sa $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Pine-play ang orihinal na file nang walang binabago.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Nire-repackage ng server ang file nang hindi ito kino-convert.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Ipinapasa ng server ang channel nang hindi ito kino-convert.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'header ng stream';

  @override
  String get playbackInfoRateSourceMeasured => 'sinukat';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Frame Rate ng Server';

  @override
  String get playbackInfoScan => 'Scan';

  @override
  String get playbackInfoProgressive => 'Progressive';

  @override
  String get playbackInfoInterlaced => 'Interlaced';

  @override
  String get playbackInfoRepeatedFields => 'Telecined (mga inuulit na field)';

  @override
  String get playbackInfoHdmiOutput => 'Output ng HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Mga Pagwawasto ng Rate';

  @override
  String get playbackInfoAudioOutput => 'Output';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Na-decode ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Kino-convert ng server ang video para ma-play sa device na ito.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Kino-convert ng server ang audio para ma-play sa device na ito.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Kino-convert ng server ang video at audio para ma-play sa device na ito.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Kino-convert ng server ang file na ito para ma-play sa device na ito.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Kino-convert ng server ang video para manatili sa ilalim ng limitasyon sa pag-stream.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Kino-convert ng server ang audio para manatili sa ilalim ng limitasyon sa pag-stream.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Kino-convert ng server ang video at audio para manatili sa ilalim ng limitasyon sa pag-stream.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Kino-convert ng server ang file na ito para manatili sa ilalim ng limitasyon sa pag-stream.';

  @override
  String get playbackInfoNoteOffline => 'Nagpe-play ng na-download na kopya.';

  @override
  String get playbackInfoWhyForced =>
      'Sapilitan ang pag-transcode sa mga setting';

  @override
  String get playbackInfoWhyBitrate =>
      'Lagpas sa limitasyon ng streaming ang bitrate';

  @override
  String get playbackInfoWhyContainer =>
      'Hindi ma-play ng device na ito ang uri ng file na ito';

  @override
  String get playbackInfoWhyVideo =>
      'Hindi ma-play ng device na ito ang format ng video na ito';

  @override
  String get playbackInfoWhyHdr =>
      'Hindi kayang ipakita ng device na ito ang ganitong format ng HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Hindi ma-play ng device na ito ang format ng audio na ito';

  @override
  String get playbackInfoWhySubtitles => 'Binu-burn ang mga subtitle sa video';

  @override
  String get playbackInfoWhyOther => 'Hindi direktang ma-play ang file';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Lampas ang $bitrate sa limitasyon sa streaming na $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Hindi mabuksan ng device na ito ang mga $container file';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Hindi ma-play ng device na ito ang video na $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Hindi ma-verify ng server ang $codec profile ng stream na ito.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Hindi ma-play ng device na ito ang video na $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Hindi ma-play ng device na ito ang video na $codec level $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Hindi ma-play ng device na ito ang $bits-bit na video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Hindi ma-play ng device na ito ang video na $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Hindi ma-play ng device na ito ang video na $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Hindi ma-play ng device na ito ang interlaced na video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Hindi ma-play ng device na ito ang anamorphic na video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Hindi kayang ipakita ng device na ito ang $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Hindi ma-play ng device na ito ang audio na $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Hindi ma-play ng device na ito ang $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Hindi ma-play ng device na ito ang $channels na audio';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Hindi ma-play ng device na ito ang audio na $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Hindi ma-play ng device na ito ang $bits-bit na audio';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Nasa hiwalay na file ang track ng audio';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Ang unang track ng audio lang ang kayang i-play ng device na ito';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Ibinu-burn sa video ang mga subtitle na $format';
  }

  @override
  String get playbackInfoDroppedFrames => 'Mga Na-drop na Frame';

  @override
  String get playFromServer => 'I-play mula sa Server';

  @override
  String get settingsApplePlayerUi => 'Video player';

  @override
  String get settingsApplePlayerUiStandard => 'Karaniwan';

  @override
  String get settingsApplePlayerUiNative => 'Native na estilong Apple';

  @override
  String get playerTransportPosition => 'Mga button sa pag-play';

  @override
  String get playerTransportPositionDescription =>
      'Ipakita ang play, skip at seek sa gitna ng video o naka-dock sa ibabang bar';

  @override
  String get playerTransportOnScreen => 'Sa screen';

  @override
  String get playerTransportDocked => 'Naka-dock';

  @override
  String get incompleteRecording => 'Hindi kumpleto';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded sa $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Naka-iskedyul ang kumpletong palabas sa $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Kumpletong kopya ang na-record noong $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Walang nahanap na kumpletong palabas';

  @override
  String get keepAsComplete => 'Panatilihing Kumpleto';

  @override
  String get keptAsComplete => 'Minarkahan bilang kumpleto';

  @override
  String get unableToKeepAsComplete => 'Hindi mamarkahan bilang kumpleto';

  @override
  String recordPromptTitle(String name) {
    return 'I-record ang $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          '$minutes minuto nang nagsimula ang palabas na ito, kaya hindi makukuha ng recording ang simula.',
      one:
          '$minutes minuto nang nagsimula ang palabas na ito, kaya hindi makukuha ng recording ang simula.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'I-record din ba ang susunod na pagpapalabas para kumpleto ang recording?';

  @override
  String get recordPromptSearchLater =>
      'I-record din ba nang awtomatiko ang susunod na pagpapalabas kapag may nahanap, para kumpleto ang recording?';

  @override
  String get recordPromptNow => 'Ngayon';

  @override
  String get recordPromptLater => 'Susunod na palabas';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min na ang naipalabas',
      one: '$minutes min na ang naipalabas',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Itinugma lang ayon sa pamagat at paglalarawan. Tiyaking parehong programa ito.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Magkaiba ang mga paglalarawan, kaya maaaring ibang programa ito.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Parehong episode (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Nakatakda nang i-record';

  @override
  String get recordPromptTomorrow => 'Bukas';

  @override
  String get recordNowOnly => 'I-record Lang Ngayon';

  @override
  String recordNowAnd(String when) {
    return 'I-record Ngayon at $when';
  }

  @override
  String get recordNowAndLater => 'I-record Ngayon at ang Susunod na Palabas';

  @override
  String recordOnlyLater(String when) {
    return 'I-record Lang $when';
  }

  @override
  String get recordLaterShowingOnly => 'I-record Lang ang Susunod na Palabas';

  @override
  String get laterShowingOnlyRequested =>
      'Ire-record ang paparating na palabas.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Hindi ma-request ang paparating na palabas, kaya walang ire-record.';

  @override
  String get laterShowingRequested =>
      'Nagsimula na ang recording. Ire-record din ang susunod na palabas.';

  @override
  String get unableToRequestLaterShowing =>
      'Nagsimula na ang recording, pero hindi na-request ang susunod na palabas.';

  @override
  String get siloCodeSignIn => 'Mag-sign in gamit ang code';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'I-scan ang QR code gamit ang iyong telepono, o pumunta sa $address sa anumang naka-sign in na device at ilagay ang code na ito:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Ilagay ang code na ito sa Silo sa device kung saan ka naka-sign in:';

  @override
  String get siloCodeSignInOpened =>
      'Nahanap ang code. Aprubahan ang pag-sign in sa isa mo pang device.';

  @override
  String get siloCodeSignInDenied => 'Tinanggihan ang pag-sign in na ito.';

  @override
  String get siloCodeSignInNewCode => 'Kumuha ng bagong code';

  @override
  String get siloCodeSignInOff =>
      'Naka-off ang pag-sign in gamit ang code sa server na ito.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'May pansamantalang password ang account na ito. Mag-sign in nang isang beses gamit ang password para palitan ito.';

  @override
  String get siloApproveSignIn => 'Aprubahan ang pag-sign in';

  @override
  String get siloApproveSignInHint => 'Code na ipinapakita sa isa pang device';

  @override
  String get siloApproveSignInApprove => 'Aprubahan';

  @override
  String get siloApproveSignInDone =>
      'Naaprubahan na. Nagsa-sign in na ang isa pang device.';

  @override
  String get siloApproveSignInNoRequest =>
      'Walang naghihintay na pag-sign in para sa code na iyon. Suriin ito, o kumuha ng bagong code sa isa pang device.';

  @override
  String get siloNativeOfferTitle => 'Direktang kumonekta sa Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ang address na ito ay ang Jellyfin-compatible na serbisyo ng $serverName. Direktang makakakonekta ang Moonfin sa Silo sa $address, kasama ang mga sariling feature ng Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Gamitin ang Silo';

  @override
  String get siloNativeOfferKeep => 'Panatilihin ang Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Kailangan ng Silo server na ito ng mas bagong bersyon ng Moonfin. I-update ang Moonfin para magamit ito.';

  @override
  String get siloServerUpdateRequired =>
      'Masyadong luma ang Silo server na ito para sa bersyong ito ng Moonfin. I-update ang Silo para magamit ito.';

  @override
  String get siloTooManyAttempts =>
      'Masyadong maraming pagsubok. Subukan ulit mamaya.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Masyadong maraming pagsubok. Subukan muli sa loob ng $wait.';
  }

  @override
  String get siloServerBusy =>
      'Abala ang server o nagsisimula pa lang. Subukan muli mamaya.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Abala ang server o nagsisimula pa lang. Subukan muli makalipas ang $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundo',
      one: '$count segundo',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuto',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Hindi available ang pag-play sa Silo server na ito.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Kailangan ng Silo server na ito ng mas bagong bersyon ng Moonfin para makapag-play.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Tinapos ang pag-play sa Silo server.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Inihinto ang pag-play sa Silo server.';

  @override
  String siloPinTitle(String name) {
    return 'PIN para sa $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'I-unlock';

  @override
  String get siloPinRemember => 'Tandaan ang PIN sa device na ito';

  @override
  String get siloPinWrong => 'Mali ang PIN na iyon.';

  @override
  String get siloPinLocked =>
      'Masyadong maraming maling PIN. Subukan ulit mamaya.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Masyadong maraming maling PIN. Subukan ulit makalipas ang $wait.';
  }

  @override
  String get siloPinFailed => 'Hindi masuri ang PIN. Subukan ulit.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trailer',
      one: '$count trailer',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trailer $number';
  }

  @override
  String get subtitled => 'May Subtitle';

  @override
  String get rommAccount => 'Account sa RomM';

  @override
  String get rommAccountIntro =>
      'I-link ang iyong account sa RomM para makapaglaro mula sa sarili mong library ng RomM at mapanatili ang iyong mga save sa RomM.';

  @override
  String get rommLinkAccount => 'I-link ang account sa RomM';

  @override
  String get rommLinkInstructions =>
      'Mag-sign in sa RomM at ilagay ang code na ito para i-link ang iyong account.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'I-scan ang QR code gamit ang iyong telepono, o pumunta sa $url';
  }

  @override
  String get rommOpen => 'Buksan ang RomM';

  @override
  String get rommWaitingForApproval =>
      'Naghihintay na aprubahan mo ang code sa RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Naka-link bilang $username';
  }

  @override
  String get rommLinked => 'Naka-link na ang iyong account sa RomM.';

  @override
  String get rommUnlinkNote =>
      'Kapag na-unlink, hindi na gagamitin ng Moonfin ang iyong RomM key. Mananatili ang key sa RomM hanggang sa tanggalin mo ito mula sa iyong mga API token doon.';

  @override
  String get rommUnlink => 'I-unlink';

  @override
  String get rommLinkExpired =>
      'Nag-expire ang code bago ito naaprubahan. I-link ulit para makakuha ng bagong code.';

  @override
  String get rommLinkDenied => 'Tinanggihan ang pag-link sa RomM.';

  @override
  String get rommUnreachable =>
      'Hindi maabot ng Moonfin ang RomM. Subukan ulit maya-maya.';

  @override
  String get rommNotAvailable => 'Walang library ng RomM ang server na ito.';

  @override
  String get rommAccountLoadFailed =>
      'Hindi ma-load ang iyong account sa RomM.';

  @override
  String get reviews => 'Mga Review';

  @override
  String get detailSectionReviews => 'Mga Review';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count review',
      one: '$count review',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Basahin sa TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Gamit ang address, o account sa Plex o Emby Connect';

  @override
  String get addServerChooseHow => 'Piliin kung paano mo gustong kumonekta.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby o Silo sa iyong network o online';

  @override
  String get addServerPlexChoice =>
      'Gamitin ang Plex account mo para hanapin ang mga server nito';

  @override
  String get addServerAddressHelp =>
      'Ang parehong address na bubuksan mo sa browser, kasama ang port.';

  @override
  String get addServerDetectNote =>
      'Gumagana sa Jellyfin, Emby at Silo. Binubuksan ng address ng Plex ang pag-sign in sa Plex.';

  @override
  String addServerChecking(String address) {
    return 'Sinusuri ang $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Suriin ang address at port, at tiyaking gumagana ang server.';

  @override
  String get addServerFound => 'Nahanap ang server';

  @override
  String get addServerFoundNote =>
      'Magpatuloy para piliin kung sino ang magsa-sign in.';

  @override
  String get addServerUseDifferentAddress => 'Gumamit ng ibang address';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artist',
      one: '$count artist',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kanta',
      one: '$count kanta',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlist',
      one: '$count playlist',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count play',
      one: '$count play',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Lahat ng Artist';

  @override
  String get libraryZToA => 'Z hanggang A';

  @override
  String get musicSortYear => 'Taon';

  @override
  String get musicFilter => 'I-filter';

  @override
  String get musicGenreFilterTitle => 'I-filter ayon sa Genre';

  @override
  String get openAlbum => 'Buksan ang Album';

  @override
  String get openPlaylist => 'Buksan ang Playlist';

  @override
  String get allSongsAToZ => 'Lahat ng Kanta A hanggang Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Lahat';

  @override
  String get musicMixEverythingSubtitle => '300 random na kanta';

  @override
  String get mostPlayed => 'Pinakamadalas I-play';

  @override
  String get musicMixMostPlayedSubtitle => 'Nangungunang 100 mo';

  @override
  String get musicMixFreshArrivals => 'Mga Bagong Dating';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Ang pinakabagong 100 kanta';

  @override
  String get musicMixRediscover => 'Tuklasin Muli';

  @override
  String get musicMixRediscoverSubtitle =>
      'Mga paboritong hindi mo na-play kamakailan';

  @override
  String get musicSortMostAlbums => 'Pinakamaraming Album';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Aklat $index ng $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paborito',
      one: '$count paborito',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z hanggang A';

  @override
  String get bookSortMostTitles => 'Pinakamaraming Pamagat';

  @override
  String get bookSurpriseMe => 'Sorpresahin Ako';

  @override
  String get bookShuffleAudiobooks => 'I-shuffle ang Mga Audiobook';

  @override
  String get bookStartReading => 'Simulan ang Pagbabasa';

  @override
  String get bookOtherBooks => 'Iba Pang Libro';

  @override
  String get bookDiscoverSearchBooks => 'Maghanap sa Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Maghanap sa LibriVox';

  @override
  String get bookDiscoverFeatured => 'Tampok';

  @override
  String get bookReaderControlsAutoHide =>
      'Awtomatikong itinatago ang mga kontrol';

  @override
  String get bookReaderControlsStayVisible =>
      'Nananatiling nakikita ang mga kontrol';

  @override
  String get settingsLivePreview => 'Live na preview';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Makikita sa preview ng $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Hindi ipinapakita sa preview';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Naka-off lahat ang Mga Album, Mga Artist, at Mga Audio Playlist. Para ipakita ang isa, pumunta sa Mga Row, buksan ang $group sa ilalim ng $disabled, at i-on ito.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Para makita ang Mga Album, Mga Artist o Mga Audio Playlist sa Home, i-on muna ang $setting. Pagkatapos, pumunta sa Mga Row, buksan ang $group sa ilalim ng $disabled, at i-on ang isa.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Naka-off ang row ng Mga Koleksyon. Para ipakita ito, pumunta sa Rows, buksan ang $group sa ilalim ng $disabled, at i-on ito.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Para makita ang row ng Mga Koleksyon sa Home, i-on muna ang $setting. Pagkatapos, pumunta sa Mga Row, buksan ang $group sa ilalim ng $disabled, at i-on ito.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Itinatago ng Kids Mode ang mga row na ito sa Home, kaya hindi ito mababago ng mga setting na ito.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'I-on ang isang row sa Mga Row, sa ilalim ng $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'I-on ang $setting, pagkatapos ay i-on ang isang row sa Mga Row';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Itinatago ito ng Kids Mode sa Home';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Walang maipapakitang musika, kaya hindi isinasama ng Home ang mga row na ito.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Walang maipapakita sa mga row na ito, kaya hindi na ito isinasama sa Home.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Walang maipapakitang koleksyon, kaya hindi isinasama ng Home ang row na ito.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Mga row lang ng isang koleksyong idinagdag sa Rows ang binabago nito. Pareho pa rin ang hitsura ng row ng Mga Koleksyon.';

  @override
  String get settingsPreviewSaved => 'Na-save';

  @override
  String get smartSearch => 'Smart Search';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smart Search sa $seerr';
  }

  @override
  String get calendar => 'Kalendaryo';

  @override
  String get showCalendarButton => 'Ipakita ang Button ng Kalendaryo';

  @override
  String get showCalendarButtonSubtitle =>
      'Ipakita ang kalendaryo ng mga paparating na episode at pelikula sa navigation bar';

  @override
  String get calendarFullCalendar => 'Buong kalendaryo';

  @override
  String get calendarUpcoming => 'Paparating';

  @override
  String get calendarRecentlyAired => 'Kamakailang ipinalabas';

  @override
  String get calendarRemindMe => 'Paalalahanan ako';

  @override
  String get calendarReminderSet => 'Naitakda ang paalala';

  @override
  String get calendarReminderFailed => 'Hindi ma-save ang paalala';

  @override
  String get calendarReadyToWatch => 'Handa nang panoorin';

  @override
  String get calendarComingUpThisWeek => 'Paparating ngayong linggo';

  @override
  String get calendarNothingUpcoming => 'Walang paparating';

  @override
  String get calendarNothingRecent => 'Walang ipinalabas kamakailan';

  @override
  String get calendarEmptyDay => 'Walang palabas sa araw na ito';

  @override
  String get calendarStartsIn => 'Magsisimula sa';

  @override
  String get calendarUnitDays => 'araw';

  @override
  String get calendarUnitHours => 'oras';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day nang $time';
  }

  @override
  String get calendarAllDay => 'Buong araw';

  @override
  String get calendarBadgeSeriesPremiere => 'Unang episode ng serye';

  @override
  String get calendarBadgeSeasonPremiere => 'Bagong season';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midseason finale';

  @override
  String get calendarBadgeSeriesFinale => 'Huling episode ng serye';

  @override
  String get calendarBadgeNew => 'BAGO';

  @override
  String get calendarStatusInLibrary => 'Nasa library';

  @override
  String get calendarNotMonitored => 'Hindi naka-monitor';

  @override
  String get calendarMovieDetails => 'Mga detalye ng pelikula';

  @override
  String get calendarProblemAdminsOnly =>
      'Limitado lang sa mga admin ang kalendaryo sa server na ito.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Kailangang mag-sign in ng admin sa Seerr sa Moonfin bago ma-load ang kalendaryo.';

  @override
  String get calendarProblemNotConfigured =>
      'Wala pang naka-link na Sonarr o Radarr server.';

  @override
  String get calendarProblemFailed => 'Hindi ma-load ang kalendaryo.';

  @override
  String get calendarSettingsSubtitle =>
      'Istilo, mga filter, at mga aksyon para sa kalendaryo';

  @override
  String get calendarSettingsView => 'Tingnan';

  @override
  String get calendarSettingsStyle => 'Estilo ng kalendaryo';

  @override
  String get calendarSettingsStyleDescription =>
      'Kung ano ang binubuksan ng button na Kalendaryo. Isang pindot lang ang layo ng buong buwan sa pareho.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Countdown';

  @override
  String get calendarSettingsWeekStart => 'Nagsisimula ang linggo sa';

  @override
  String get calendarSettingsWhatShows => 'Mga Ipinapakita';

  @override
  String get calendarSettingsScope => 'Ipakita';

  @override
  String get calendarSettingsScopeDescription =>
      'Pinapanatili ng Mga serye ko ang mga seryeng pinaborito mo o sinimulan mong panoorin';

  @override
  String get calendarSettingsScopeEverything => 'Lahat';

  @override
  String get calendarSettingsScopeMyShows => 'Mga serye ko';

  @override
  String get calendarSettingsUnmonitored => 'Isama ang hindi sinusubaybayan';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Ilista rin ang mga episode at pelikula na hindi nakatakdang i-download ng Sonarr at Radarr';

  @override
  String get calendarSettingsSpecials => 'Mga espesyal';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Mga episode ng Season 0, gaya ng mga extra at holiday special';

  @override
  String get calendarSettingsBadges => 'Mga tag ng premiere at finale';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Markahan ang mga premiere, finale at bagong season';

  @override
  String get calendarSettingsColorBy => 'Kulayan ayon sa';

  @override
  String get calendarSettingsColorByDescription =>
      'Pinag-iiba ng Uri ang mga episode at pelikula. Ipinapakita ng Status kung ano ang nasa library mo, paparating, o wala pa.';

  @override
  String get calendarSettingsColorByType => 'Uri';

  @override
  String get calendarSettingsImageType => 'Larawan ng card';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Ang artwork sa mga row ng Countdown';

  @override
  String get calendarSettingsSpoilerSafe => 'Ligtas sa spoiler';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Itago ang mga pamagat at larawan ng episode para sa mga seryeng hindi mo pa nahahabol';

  @override
  String get calendarSettingsActions => 'Mga aksyon';

  @override
  String get calendarSettingsSelectAction => 'Pagpili ng item';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Kung ano ang ginagawa ng OK o pag-tap sa isang item na nasa library mo na';

  @override
  String get calendarSettingsSelectDetails => 'Buksan ang mga detalye';

  @override
  String get calendarSettingsSelectPlay => 'I-play kapag nasa library';

  @override
  String get calendarSettingsRequestButton => 'Button ng Request';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Ipakita ang request button ng Seerr sa mga nawawalang pelikula at season';

  @override
  String get calendarSettingsReminders => 'Mga paalala';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Ipakita ang Paalalahanan ako, na nagpapadala ng notification kapag naidagdag na sa iyong library ang isang pamagat';

  @override
  String get calendarRowSeeAll => 'Card na Tingnan Lahat';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Tapusin ang mga row ng paparating gamit ang isang card na nagbubukas ng kalendaryo';

  @override
  String get showNextAirDate => 'Susunod na petsa ng pag-ere sa dulo';

  @override
  String get showNextAirDateSubtitle =>
      'Kapag wala pa sa library mo ang susunod na episode, ipinapakita sa card sa dulo ng episode kung kailan ito ipapalabas';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Na-unlock na ang After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pindot pa',
      one: '$count pindot pa',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tap pa',
      one: '$count tap pa',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'I-play';

  @override
  String get afterHoursLeaderboards => 'Mga Leaderboard';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Mga score mula sa $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Mga score sa device na ito';

  @override
  String get afterHoursGameOver => 'Tapos na ang laro';

  @override
  String afterHoursNewRank(int rank) {
    return 'Bagong #$rank sa board';
  }

  @override
  String get afterHoursPlayAgain => 'Maglaro ulit';

  @override
  String get afterHoursBackToArcade => 'Bumalik sa arcade';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote =>
      'Umiikot sa landscape habang naglalaro ka';

  @override
  String get afterHoursTouch => 'Touch';

  @override
  String get afterHoursNewTag => 'BAGO';

  @override
  String get afterHoursNoScores => 'Wala pang score';

  @override
  String get afterHoursPerfect => 'PERPEKTO';

  @override
  String get afterHoursBoxSet => 'BOX SET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Endless runner na bumabaligtad ang gravity';

  @override
  String get afterHoursBufferRunPitch =>
      'May pupuntahan na rin sa wakas ang runner mula sa loading screen. Mag-double jump at ibabaliktad ito ng gravity papunta sa kisame.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: talon, ulit sa ere para bumaligtad. Ibaba: dulas. Sa kisame, palit ang Taas at Ibaba.';

  @override
  String get afterHoursBufferRunTouch =>
      'I-tap para tumalon, i-tap ulit sa ere para bumaliktad. Mag-swipe sa side para mag-slide.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Runner na may tatlong lane';

  @override
  String get afterHoursFastForwardPitch =>
      'Takbuhan sa tatlong pasilyo ng lobby. Talunin ang mabababang harang, at tandaang hindi tumatabi ang mga popcorn cart para kanino man.';

  @override
  String get afterHoursFastForwardRemote =>
      'Taas at Baba para lumipat ng lane. OK para tumalon.';

  @override
  String get afterHoursFastForwardTouch =>
      'Mag-swipe pataas o pababa para lumipat ng lane. I-tap para tumalon.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Grid crawler';

  @override
  String get afterHoursCableCrawlPitch =>
      'Kontrolin ang HDMI cable sa likod ng TV cabinet at isaksak sa signal. Humahaba ito sa bawat bar.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Mga arrow para lumiko. Hindi tumitigil ang cable.';

  @override
  String get afterHoursCableCrawlTouch => 'Mag-swipe para lumiko.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Stacker na isang button lang';

  @override
  String get afterHoursCaseStackPitch =>
      'Magpatong-patong ng mga Blu-ray case hanggang umabot sa taas ng estante, bawat isa ay pamagat mula sa sarili mong library. Natatabas ang lumampas sa gilid, kaya itapat nang eksakto.';

  @override
  String get afterHoursCaseStackRemote => 'Inihuhulog ng OK ang case.';

  @override
  String get afterHoursCaseStackTouch => 'I-tap kahit saan para ihulog.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Paddle breaker';

  @override
  String get afterHoursPixelPurgePitch =>
      'Dahil sa palpak na encode, napuno ng mga blocky na artifact ang larawan, at dahan-dahang bumababa ang mga ito bawat segundo. Patalbugin ang play button sa seek bar para linisin ang mga ito bago umabot dito.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Iniuusog ng Kaliwa at Kanan ang scrubber. Kusa nang nagla-launch ang bola.';

  @override
  String get afterHoursPixelPurgeTouch => 'I-drag para i-slide ang scrubber.';

  @override
  String get afterHoursHowToPlay => 'Paano maglaro';

  @override
  String get afterHoursStart => 'Simula';

  @override
  String get afterHoursBackToGame => 'Bumalik sa laro';

  @override
  String get afterHoursEnemies => 'Mga Kalaban';

  @override
  String get afterHoursObstacles => 'Mga Harang';

  @override
  String get afterHoursPowerups => 'Mga Powerup';

  @override
  String get afterHoursCastShieldLine =>
      'Kalasag na kayang sumalo ng isang tama.';

  @override
  String get afterHoursCastPointsLine => '25 puntos bawat isa.';

  @override
  String get afterHoursCastLagBat => 'Lag Bat';

  @override
  String get afterHoursCastLagBatLine =>
      'Sumusugod sa tapat ng ulo. Mag-slide sa ilalim.';

  @override
  String get afterHoursCastGremlin => 'Static Gremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Tumatalon sa sahig o kisame palapit sa iyo. Tumalon.';

  @override
  String get afterHoursCastCable => 'Pulupot na Cable';

  @override
  String get afterHoursCastCableLine => 'Mababa sa sahig o kisame. Tumalon.';

  @override
  String get afterHoursCastBanner => 'Banner ng Buffering';

  @override
  String get afterHoursCastBannerLine =>
      'Dumulas sa ilalim ng karatula. Pader ang poste sa kabila.';

  @override
  String get afterHoursCastSkipIntro => 'Laktawan ang Intro';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tatlong segundong dash na wawasak sa anumang madaanan.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Nakawalang Reel';

  @override
  String get afterHoursCastRollingReelLine =>
      'Mas mabilis gumulong kaysa sa takbo mo. Lundagin ito.';

  @override
  String get afterHoursCastUsher => 'Usher';

  @override
  String get afterHoursCastUsherLine =>
      'Naglalakad palapit at lumilipat ng lane nang minsan.';

  @override
  String get afterHoursCastVelvetRope => 'Velvet Rope';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Mababa. Lundagin ito o lumipat ng lane.';

  @override
  String get afterHoursCastPopcornCart => 'Kariton ng Popcorn';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Masyadong mataas para lundagin. Lumipat ng lane.';

  @override
  String get afterHoursCastFrontRowPass => 'Front Row Pass';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Humihila ng tiket sa bawat lane nang walong segundo.';

  @override
  String get afterHoursCastTicket => 'Tiket';

  @override
  String get afterHoursCastBug => 'Interference Bug';

  @override
  String get afterHoursCastBugLine => 'Gumagala kung saan-saan.';

  @override
  String get afterHoursCastTangle => 'Buhol';

  @override
  String get afterHoursCastTangleLine => 'Dahan-dahang humahabol sa plug mo.';

  @override
  String get afterHoursCastStatic => 'Static';

  @override
  String get afterHoursCastStaticLine =>
      'Patay na cell. Isa tuwing ikatlong signal.';

  @override
  String get afterHoursCastBrick => 'Power Brick';

  @override
  String get afterHoursCastBrickLine => '2x2 na block tuwing ikalimang signal.';

  @override
  String get afterHoursCastGhost => 'Multo';

  @override
  String get afterHoursCastGhostLine =>
      'Limang segundong tagos sa lahat maliban sa gilid.';

  @override
  String get afterHoursCastSnip => 'Gupit';

  @override
  String get afterHoursCastSnipLine =>
      'Pinuputol sa kalahati ang kable para sa bonus na puntos.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Puntos, at dalawa pang segment.';

  @override
  String get afterHoursCastShelfCat => 'Pusa sa Istante';

  @override
  String get afterHoursCastShelfCatLine =>
      'Tinatapik ang paparating na case para mas mabilis dumulas.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray Case';

  @override
  String get afterHoursCastBluCaseLine =>
      'Pamagat mula sa library mo. Tinatabas ang nakausli.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Tuwing ikasampung case. Mas mabilis dumulas.';

  @override
  String get afterHoursCastPerfect => 'Perpektong Hulog';

  @override
  String get afterHoursCastPerfectLine =>
      'Itama nang sakto at lalapad nang kaunti ang salansan.';

  @override
  String get afterHoursCastBoxSet => 'Box Set';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tatlong sunod na perpektong hulog, lalong lalapad ito.';

  @override
  String get afterHoursCastDeadPixel => 'Dead Pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Hulog ng naalis na block. Lumiliit ang scrubber pag nasalo.';

  @override
  String get afterHoursCastMacroblock => 'Macroblock';

  @override
  String get afterHoursCastMacroblockLine => 'Isang tama lang, tanggal na.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Tatlong tama at maghuhulog ng powerup.';

  @override
  String get afterHoursCastHdrLine =>
      'Dobleng lapad na scrubber nang walong segundo.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Lambat sa ilalim ng scrubber na sasalo sa isang mintis.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'I-tap para tumalon, ulit sa ere para bumaliktad. Mag-swipe sa side mo para mag-slide.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Iniuusod ng Kaliwa at Kanan ang scrubber.';

  @override
  String get remoteMediaNotificationTitle => 'Notification ng remote playback';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Ipakita ang mga kontrol sa media ng system kapag nanonood sa isa pang device';

  @override
  String get remoteActivityWatching => 'Nanonood sa Moonfin';

  @override
  String get remoteActivityListening => 'Nakikinig sa Moonfin';

  @override
  String get clickpadSeeking => 'Payagan ang Pag-seek gamit ang Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Kung kailan puwedeng mag-seek ang Kaliwa, Kanan at pag-swipe sa touchpad. Kung hindi, ipapakita ng una ang mga kontrol.';

  @override
  String get clickpadSeekingControlsVisible => 'Kapag nakikita ang mga kontrol';

  @override
  String get clickpadSeekingPausedOnly => 'Kapag naka-pause lang';

  @override
  String get topNavbarStyle => 'Estilo ng Top Bar';

  @override
  String get topNavbarStyleClassic => 'Classic';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Ang karaniwang bar';

  @override
  String get topNavbarStyleTablineHint =>
      'Mga text tab na may salungguhit, walang pill';

  @override
  String get topNavbarStyleAtlasHint =>
      'Binubuksan ng mga tab ang isang panel na may mga shortcut at artwork';

  @override
  String get sidebarStyle => 'Estilo ng Sidebar';

  @override
  String get sidebarStyleClassic => 'Classic';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'Ang karaniwang sidebar';

  @override
  String get sidebarStyleReelHint =>
      'Isang gulong na umiikot sa mga destinasyon';

  @override
  String get sidebarStyleMosaicHint =>
      'Isang panel ng mga tile na may artwork ng library';

  @override
  String navContinueIn(String section) {
    return 'Ipagpatuloy sa $section';
  }

  @override
  String navFeatured(String title) {
    return 'Tampok: $title';
  }

  @override
  String get navOpenMenu => 'Buksan ang menu';

  @override
  String get navReelSwipeHint =>
      'Mag-swipe para ikutin, i-tap ang gitna para pumunta';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Dahil gusto mo ang $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Dahil Napanood Mo';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Dahil Napanood Mo ang $title';
  }

  @override
  String get siloSectionForYou => 'Para sa Iyo';

  @override
  String get siloSectionHiddenGems => 'Mga Nakatagong Hiyas';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'May Mataas na Rating sa Iyong Library';

  @override
  String get siloSectionNextInYourSeries => 'Susunod sa Iyong mga Serye';

  @override
  String get siloSectionPickedFromYourHistory => 'Pinili mula sa iyong history';

  @override
  String get siloSectionPopularOnServer => 'Sikat sa Server na Ito';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Nagustuhan ng mga Profile na Tulad Mo';

  @override
  String get siloSectionRandomPicks => 'Mga Random na Pinili';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Mga Bagong Dagdag na Audiobook';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Mga Bagong Dagdag na Ebook';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Mga Bagong Dagdag sa $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Mga Bagong Dagdag na Manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Mga Bagong Dagdag na Pelikula';

  @override
  String get siloSectionRecentlyAddedTv => 'Mga Bagong Dagdag sa TV';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Mga Bagong Labas na Audiobook';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Mga Bagong Labas na Ebook';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Mga Bagong Labas na Episode sa $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Mga Bagong Labas sa $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Mga Bagong Labas na Manga';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Mga Bagong Labas na Pelikula';

  @override
  String get siloSectionRecommendedForYou => 'Inirerekomenda para sa Iyo';

  @override
  String get siloSectionReturningShows => 'Mga Nagbabalik na Serye';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Mga Klasikong Pampasko';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Mga Komedyang Pampasko';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Pampamilyang Pasko';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Mga Paboritong Pampasko';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Paskong Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Mga Rom-Com na Pampasko';

  @override
  String get siloSectionSeasonalEasterFaith =>
      'Mga Kuwento ng Pasko ng Pagkabuhay';

  @override
  String get siloSectionSeasonalEasterFamily =>
      'Mga Pelikula ng Pasko ng Pagkabuhay';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Mga Paborito ng Pamilya';

  @override
  String get siloSectionSeasonalFamilyMovieNight =>
      'Gabi ng Pelikula ng Pamilya';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animated na Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween para sa Pamilya';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Mga Paborito sa Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Katatakutan sa Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV sa Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites =>
      'Mga Pelikula para sa Bagong Taon';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Mga Cartoon sa Sabado ng Umaga';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Mga Paborito sa Sabado ng Umaga';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sabado ng Umaga noong Dekada 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Pelikulang Irish';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irish TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'Mga Blockbuster ng Tag-init';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Mga Klasikong Pelikula sa Tag-init';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nostalgia ng Tag-init';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Mga Pelikula para sa Thanksgiving';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Mga Feel-Good na Paborito';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Mga Paborito sa Araw ng mga Puso';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Mga Klasikong Kuwento ng Pag-ibig';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Mga Romantikong Drama';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Mga Rom-Com sa Araw ng mga Puso';

  @override
  String get siloSectionSeasonalPicks => 'Mga Pana-panahong Pinili';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Nangungunang $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Mga Nangungunang Pili Ngayon';

  @override
  String get siloSectionTopRated => 'Pinakamataas ang Rating';

  @override
  String get siloSectionTopRatedMovies =>
      'Mga Pelikulang may Pinakamataas na Rating';

  @override
  String get siloSectionTopRatedTv =>
      'Mga Palabas sa TV na may Pinakamataas na Rating';

  @override
  String get siloSectionTrendingOnServer => 'Trending sa Server';

  @override
  String get siloSectionTrendingThisWeek => 'Trending Ngayong Linggo';

  @override
  String get recordingsScopeMine => 'Akin';

  @override
  String get recordingsScopeEveryone => 'Lahat';

  @override
  String get myRecordings => 'Mga Recording Ko';

  @override
  String get myRecordingsEmpty =>
      'Lalabas dito ang mga recording na ii-schedule mo.';

  @override
  String get addToMyRecordings => 'Idagdag sa Mga Recording Ko';

  @override
  String get addedToMyRecordings => 'Idinagdag sa Mga Recording Ko';

  @override
  String get addSeriesToMyRecordings => 'Idagdag ang Serye sa Mga Recording Ko';

  @override
  String ownerRecordingOne(String name) {
    return 'Nagre-record nito si $name';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'Nagre-record nito sina $first at $second';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iba pang user ang nagre-record nito',
      one: '$count iba pang user ang nagre-record nito',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Naghihintay rin dito si $name';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Naghihintay rin dito sina $first at $second';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iba pang user din ang naghihintay para rito',
      one: '$count iba pang user din ang naghihintay para rito',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Mayroon din nito si $name sa Mga Recording Ko. Kapag kinansela, ihihinto ito para sa lahat.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Mayroon din nito sina $first at $second sa Mga Recording Ko. Kapag kinansela, ihihinto ito para sa lahat.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count iba pang user din ang mayroon nito sa Mga Recording Ko. Kapag kinansela, hihinto ito para sa lahat.',
      one:
          '$count iba pang user din ang mayroon nito sa Mga Recording Ko. Kapag kinansela, hihinto ito para sa lahat.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Nasa Mga Recording din ito ni $name. Kapag binura, matatanggal ito para sa lahat.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Nasa Mga Recording din ito nina $first at $second. Kapag binura, matatanggal ito para sa lahat.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count iba pang user din ang mayroon nito sa Mga Recording Ko. Kapag binura, matatanggal ito para sa lahat.',
      one:
          '$count iba pang user din ang mayroon nito sa Mga Recording Ko. Kapag binura, matatanggal ito para sa lahat.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Panatilihin';

  @override
  String get sharedCancelForEveryone => 'Kanselahin para sa Lahat';

  @override
  String get sharedDeleteForEveryone => 'Burahin para sa Lahat';

  @override
  String get sharedSeriesChange =>
      'Nagre-record din ng seryeng ito ang iba pang user. Nalalapat sa lahat ang mga pagbabago.';

  @override
  String get sharedKeepAsIs => 'Panatilihing Ganito';

  @override
  String get sharedChangeForEveryone => 'Baguhin para sa Lahat';

  @override
  String get showOriginalTitle => 'Ipakita ang Orihinal na Pamagat';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Ipakita ang orihinal na pamagat sa mga pahina ng detalye kapag iba ito sa naka-localize na pamagat';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Ipakita ang orihinal na pamagat sa mga item sa library kapag iba ito sa naka-localize na pamagat';

  @override
  String get originalTitleModeOff => 'Naka-off';

  @override
  String get originalTitleModeReplace => 'Ipakita ang Orihinal na Pamagat';

  @override
  String get originalTitleModeSubtitle => 'Ipakita bilang Pangalawang Pamagat';

  @override
  String get originalTitleModeParentheses => 'Ipakita sa Panaklong';

  @override
  String get readerLayoutSingle => 'Isang pahina';

  @override
  String get readerLayoutTwoPage => 'Dalawang pahina';

  @override
  String get readerLayoutVertical => 'Patayo';

  @override
  String get readerRightToLeft => 'Kanan pakaliwa (manga)';

  @override
  String get readerLeftToRight => 'Kaliwa pakanan';

  @override
  String get readerThumbnails => 'Mga Thumbnail';

  @override
  String get readerHighlight => 'I-highlight';

  @override
  String get readerHighlightSaved => 'Na-save ang highlight';

  @override
  String get readerTextSelected => 'Napili ang teksto';

  @override
  String get readerSearchInDocument => 'Maghanap sa dokumento';

  @override
  String get readerContents => 'Nilalaman';

  @override
  String get readerHighlights => 'Mga Highlight';

  @override
  String get readerNoHighlights => 'Wala pang highlight';

  @override
  String get readerSettings => 'Mga setting sa pagbabasa';

  @override
  String get readerThemeOriginal => 'Orihinal';

  @override
  String get readerThemePaper => 'Papel';

  @override
  String get readerThemeQuiet => 'Banayad';

  @override
  String get readerThemeCalm => 'Kalmado';

  @override
  String get readerThemeNight => 'Gabi';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'I-justify';

  @override
  String get readerBold => 'Bold';

  @override
  String get readerScroll => 'Mag-scroll';

  @override
  String get readerInvertColors => 'Baligtarin ang mga kulay';

  @override
  String get readerMarkRead => 'Markahan bilang nabasa';

  @override
  String get readerReload => 'I-reload';

  @override
  String get readerFontBook => 'Aklat';

  @override
  String get readerLinkFailed => 'Hindi mabuksan ang link na ito';

  @override
  String get readerFitPage => 'Ikasya ang pahina';

  @override
  String get readerFitWidth => 'Ikasya sa lapad';

  @override
  String get readerFitHeight => 'Ikasya sa taas';

  @override
  String get readerZoom => 'I-zoom';

  @override
  String get readerReadNextIssue => 'Basahin ang susunod na isyu';

  @override
  String get readerPdfWrongPassword =>
      'Hindi nabubuksan ng password na iyan ang PDF na ito';

  @override
  String get shufflePickBadge => 'TULUNGAN AKONG PUMILI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Tanong $current sa $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current sa $total';
  }

  @override
  String get shufflePickYourAnswers => 'MGA SAGOT MO';

  @override
  String get shufflePickChange => 'Palitan';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'TANONG $number';
  }

  @override
  String get shufflePickTypeTitle => 'Pelikula o serye?';

  @override
  String get shufflePickTypeSub => 'Pumili ng isa, o kahit alin na lang.';

  @override
  String get shufflePickMovie => 'Pelikula';

  @override
  String get shufflePickShow => 'Serye';

  @override
  String get shufflePickEither => 'Kahit alin';

  @override
  String get shufflePickAnythingGoes => 'Kahit ano, pwede';

  @override
  String get shufflePickMovieOrShow => 'Pelikula o serye';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pelikula',
      one: '$countString pelikula',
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
      other: '$countString serye',
      one: '$countString serye',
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
      other: '$countString pamagat',
      one: '$countString pamagat',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Aling library?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Mga library na may pelikula lang ang nakalista.';

  @override
  String get shufflePickLibrarySubShows =>
      'Mga library na may serye lang ang nakalista.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Mga library na may pelikula o serye lang ang nakalista.';

  @override
  String get shufflePickAllLibraries => 'Lahat ng library';

  @override
  String get shufflePickGenreTitle => 'May genre ka bang naiisip?';

  @override
  String get shufflePickGenreSub => 'Pumili ng isa, o kahit ano na lang.';

  @override
  String get shufflePickAnyGenre => 'Kahit anong genre';

  @override
  String get shufflePickTimeTitle => 'Gaano karami ang oras mo?';

  @override
  String get shufflePickTimeSub =>
      'Mga pelikulang pasok lang ang pipiliin namin.';

  @override
  String get shufflePickTimeShort => 'Wala pang 90 minuto';

  @override
  String get shufflePickTimeShortHint => 'Mabilis lang';

  @override
  String get shufflePickTimeNormal => 'Mga 2 oras';

  @override
  String get shufflePickTimeNormalHint => 'Karaniwang movie night';

  @override
  String get shufflePickTimeLong => 'Epic';

  @override
  String get shufflePickTimeLongHint => 'Ayos lang kahit mahaba';

  @override
  String get shufflePickDoesntMatter => 'Kahit ano';

  @override
  String get shufflePickAnyLength => 'Kahit gaano kahaba';

  @override
  String get shufflePickSeenTitle => 'Napanood mo na ba?';

  @override
  String get shufflePickSeenSub =>
      'Piliin ang mga bago, o balikan ang dati nang paborito.';

  @override
  String get shufflePickSomethingNew => 'Bago sa iyo';

  @override
  String get shufflePickSomethingNewHint => 'Hindi pa napanood';

  @override
  String get shufflePickRewatch => 'Panoorin ulit';

  @override
  String get shufflePickRewatchHint => 'Dating paborito';

  @override
  String get shufflePickSeenOrNot => 'Napanood o hindi';

  @override
  String get shufflePickProgressTitle => 'Bago o ipagpatuloy ang panonood?';

  @override
  String get shufflePickProgressSub =>
      'Magsimula ng bagong serye o balikan ang nasimulan na.';

  @override
  String get shufflePickStartNew => 'Magsimula ng bago';

  @override
  String get shufflePickStartNewHint => 'Mga seryeng hindi mo pa nasisimulan';

  @override
  String get shufflePickKeepWatching => 'Ipagpatuloy ang panonood';

  @override
  String get shufflePickKeepWatchingHint => 'Balikan kung saan ka tumigil';

  @override
  String get shufflePickNewOrStarted => 'Bago o nasimulan na';

  @override
  String get shufflePickSurprise => 'Sorpresahin ako';

  @override
  String get shufflePickPicked => 'PINILI PARA SA IYO';

  @override
  String get shufflePickClosest => 'PINAKAMALAPIT NA TUGMA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Walang tumugma sa lahat ng sagot, kaya binalewala sa napiling ito ang mga sagot mo sa $answers.',
      one:
          'Walang tumugma sa lahat ng sagot, kaya binalewala sa napiling ito ang mga sagot mo sa $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'kung napanood na';

  @override
  String get shufflePickRelaxProgress => 'bago o nasimulan na';

  @override
  String get shufflePickRelaxTime => 'oras';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'library';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first at $second';
  }

  @override
  String get shufflePickMoreInfo => 'Higit pang detalye';

  @override
  String get shufflePickNotThisOne => 'Iba naman';

  @override
  String get shufflePickShuffleAgain => 'I-shuffle ulit';

  @override
  String get shufflePickStartOver => 'Magsimula ulit';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Napili #$current sa $totalString tugma',
      one: 'Napili #$current sa $totalString tugma',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TUGMA RIN';

  @override
  String get shufflePickInProgress => 'Sinimulan na';

  @override
  String get shufflePickNothing => 'Walang mapagpilian';

  @override
  String get shufflePickLoadFailed => 'Hindi ma-load mula sa server.';

  @override
  String get subtitleSyncTitle => 'I-sync sa audio';

  @override
  String get subtitleSyncAction => 'I-sync';

  @override
  String get subtitleSyncReset => 'I-reset ang timing';

  @override
  String get subtitleSyncOriginalTiming => 'Orihinal na timing';

  @override
  String get subtitleSyncHint =>
      'Pinakikinggan ng server ang audio at inililipat ang mga subtitle para tumugma. Sa mahabang video, maaari itong abutin ng ilang minuto.';

  @override
  String get subtitleSyncQueued => 'Naghihintay sa server';

  @override
  String get subtitleSyncAnalyzing => 'Pinapakinggan ang audio';

  @override
  String get subtitleSyncMatching => 'Itinutugma ang mga subtitle';

  @override
  String get subtitleSyncAlreadySynced => 'Tugma na ang mga subtitle sa audio.';

  @override
  String get subtitleSyncNoMatch =>
      'Hindi tugma ang mga subtitle na ito sa audio. Malamang para ito sa ibang release.';

  @override
  String get subtitleSyncNoAudio =>
      'Hindi mabasa ng server ang audio ng video na ito.';

  @override
  String get subtitleSyncUnavailable =>
      'Hindi ma-sync ng server ang mga subtitle ngayon. Subukan muli mamaya.';

  @override
  String get subtitleSyncChanged =>
      'Nagbago ang mga subtitle habang sini-sync. Subukan muli.';

  @override
  String get subtitleSyncFailed => 'Hindi ma-sync ang mga subtitle.';

  @override
  String get subtitleSyncResetDone => 'Naibalik na ang orihinal na timing.';

  @override
  String get subtitleSyncError =>
      'Hindi maabot ang pag-sync ng subtitle ng server.';

  @override
  String get subtitleSyncForbidden =>
      'Hindi makapag-sync ng mga subtitle ang account na ito.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Na-sync na ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Nagsi-sync pa rin ang server. Lalabas ang bagong timing sa susunod na mag-load ang mga subtitle.';

  @override
  String get favoriteMoviesRow => 'Mga Paboritong Pelikula';

  @override
  String get favoriteSeriesRow => 'Mga Paboritong Serye';

  @override
  String get favoriteEpisodesRow => 'Mga Paboritong Episode';

  @override
  String get favoritePeopleRow => 'Mga Paboritong Tao';

  @override
  String get favoriteArtistsRow => 'Mga Paboritong Artist';

  @override
  String get favoriteMusicVideosRow => 'Mga Paboritong Music Video';

  @override
  String get favoriteAlbumsRow => 'Mga Paboritong Album';

  @override
  String get favoriteSongsRow => 'Mga Paboritong Kanta';

  @override
  String get imdbListsTitle => 'Mga Listahan ng IMDb';

  @override
  String get imdbListsSubtitle => 'Ayusin ang mga row ng IMDb chart.';

  @override
  String get tmdbListsTitle => 'Mga Listahan ng TMDB';

  @override
  String get tmdbListsSubtitle => 'Ayusin ang mga row ng TMDB chart.';

  @override
  String get tmdbListsNeedsKey =>
      'Kailangang i-configure ang TMDB API key sa mga setting ng Moonbase para magamit ang feature na ito.';

  @override
  String get seerrRowsTitle => 'Mga Hanay ng Seerr';

  @override
  String get seerrRowsSubtitle => 'I-configure ang mga Row ng Seerr Discovery.';

  @override
  String get customRowsTitle => 'Mga Custom na Row';

  @override
  String get customRowsSubtitle =>
      'ADVANCED: Mag-configure ng mga naka-customize na hanay sa Home mula sa iba\'t ibang source.';

  @override
  String get mediaTypeBadgesTitle => 'Mga badge ng uri ng media';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Ipakita ang mga label na PELIKULA / SERYE sa mga card sa external na row ng Home';

  @override
  String get refreshCustomRowsTitle => 'I-refresh ang Mga Custom na Hanay';

  @override
  String get refreshCustomRowsSubtitle =>
      'Sapilitang i-update nang buo ang mga cache ng custom na hanay.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Nire-refresh ang Mga Custom na Hanay';

  @override
  String get refreshCustomRowsProgressBody =>
      'Nire-refresh ang iyong mga custom na hanay at ina-update ang mga cache ng mga ito...';

  @override
  String get refreshCustomRowsDone =>
      'Na-refresh na ang iyong mga custom na hanay.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Hindi na-refresh ang mga custom na hanay: $detail';
  }

  @override
  String get rewatchRowTitle => 'Panoorin Ulit';

  @override
  String get displayRewatchRow => 'Ipakita ang Row ng Muling Panonood';

  @override
  String get displayRewatchRowSubtitle =>
      'Ipakita ang hanay ng Panoorin Ulit sa mga Seksyon ng Home.';

  @override
  String get rewatchSortDescription =>
      'Piliin ang paraan ng pag-aayos para sa mga natapos na item';

  @override
  String get rewatchSortRecentlyWatched => 'Kamakailang Napanood';

  @override
  String get rewatchSortRandom => 'Random';

  @override
  String get rewatchIncludeMovies => 'Isama ang mga Pelikula';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Ipakita ang mga napanood nang pelikula sa hanay ng Panoorin Ulit';

  @override
  String get rewatchIncludeShows => 'Isama ang mga Serye';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Ipakita ang mga napanood nang serye sa TV sa hanay ng Panoorin Ulit';

  @override
  String get rewatchIncludeCollections => 'Isama ang mga Koleksyon';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Ipakita ang mga napanood nang koleksyon sa hanay ng Panoorin Ulit';

  @override
  String get homeRowKindCollections => 'Row ng mga koleksyon';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Row ng mga koleksyon mula sa $server';
  }

  @override
  String get homeRowKindGenres => 'Hanay ng mga genre';

  @override
  String get homeRowKindPlaylists => 'Hanay ng mga playlist';

  @override
  String get homeRowKindAudio => 'Hanay ng audio';

  @override
  String get stillWatchingPromptDescription =>
      'Magtanong kung ipagpapatuloy ang panonood pagkatapos ng X magkasunod na episode.';

  @override
  String get audioRedetectTitle => 'I-detect muli at ilapat ang inirerekomenda';

  @override
  String get audioRedetectSubtitle =>
      'Patakbuhin muli ang pag-detect ng audio at i-reset sa mga inirerekomendang setting.';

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
