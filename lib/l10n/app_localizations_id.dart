// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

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
  String get animeMarkerPending => 'Tertunda';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Bahasa Antarmuka';

  @override
  String get systemLanguageDefault => 'Default Sistem';

  @override
  String get signIn => 'Masuk';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Kosong';

  @override
  String connectingToServer(String serverName) {
    return 'Menghubungkan ke $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Kata Sandi';

  @override
  String get username => 'Nama Pengguna';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Masukkan kode ini di dashboard web server Anda:';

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
  String get waitingForAuthorization => 'Menunggu otorisasi...';

  @override
  String get back => 'Kembali';

  @override
  String get serverUnavailable => 'Server tidak tersedia';

  @override
  String get loginFailed => 'Gagal masuk';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect tidak tersedia: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect tidak tersedia ($status): $detail';
  }

  @override
  String get whosWatching => 'Siapa yang menonton?';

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
  String get accountActive => 'Aktif';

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
  String get avatarPickerPeople => 'Orang';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Sekarang';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Tambah Pengguna';

  @override
  String get selectServer => 'Pilih Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versi $version';
  }

  @override
  String get savedServers => 'Server Tersimpan';

  @override
  String get discoveredServers => 'Server yang Ditemukan';

  @override
  String get noneFound => 'Tidak ada yang ditemukan';

  @override
  String get unableToConnectToServer => 'Tidak dapat terhubung ke server';

  @override
  String get addServer => 'Tambah Server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Hapus Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Hapus \"$serverName\" dari daftar server Anda?';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get remove => 'Hapus';

  @override
  String get connectToServer => 'Hubungkan ke Server';

  @override
  String get serverAddress => 'Alamat Server';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Hubungkan';

  @override
  String get secureStorageUnavailable => 'Penyimpanan Aman Tidak Tersedia';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin tidak dapat mengakses keyring sistem Anda. Login tetap dapat dilanjutkan, tetapi penyimpanan token aman mungkin tidak tersedia sampai keyring dibuka.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema Aplikasi';

  @override
  String get detailScreenStyle => 'Gaya layar detail';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasik adalah tata letak Moonfin asli yang terpusat. Modern adalah tata letak sinematik yang responsif.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasik';

  @override
  String get detailScreenStyleModern => 'Modern';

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
  String get spotlightCollectionsCard => 'Koleksi';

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
  String get detailScreenStylePremiere => 'Perdana';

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
  String get expandedTabs => 'Tab Diperluas';

  @override
  String get expandedTabsSubtitle =>
      'Tampilkan konten tab secara otomatis saat menjelajahi tab. Matikan untuk membuka dan menutup setiap tab secara manual.';

  @override
  String get showTechnicalDetails => 'Tampilkan Detail Teknis?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Tampilkan informasi codec, resolusi, dan stream pada ringkasan banner';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Sistem Rekomendasi';

  @override
  String get recommendationSystemSubtitle =>
      'Gunakan algoritme pustaka lokal Moonfin Recommends atau metrik kemiripan TMDb online. Catatan: rekomendasi online memerlukan integrasi Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Kemiripan TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Terapkan Batas Rating Orang Tua?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Batasi saran Moonfin Recommends berdasarkan rating orang tua dari media yang dituju';

  @override
  String get interfaceStyle => 'Gaya Antarmuka';

  @override
  String get interfaceStyleSubtitle =>
      'Otomatis menyesuaikan dengan perangkat Anda. Pilih Apple atau Material untuk memaksa tampilan tertentu.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Klasik';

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
  String get interfaceStyleAutomatic => 'Otomatis';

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
  String get interfaceLayoutAutomatic => 'Otomatis';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Kualitas Efek Kaca';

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
      'Otomatis memilih efek kaca terbaik untuk perangkat ini. Penuh memaksa blur asli; Ringan menggunakan efek kaca sederhana yang menghemat daya GPU.';

  @override
  String get glassQualityAuto => 'Otomatis';

  @override
  String get glassQualityFull => 'Penuh';

  @override
  String get glassQualityReduced => 'Ringan';

  @override
  String get performanceMode => 'Performa';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Otomatis';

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
  String get rendererModeAuto => 'Otomatis';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Beralih antara Moonfin dan Neon Pulse tanpa memulai ulang aplikasi';

  @override
  String get customThemeTitle => 'Tema Kustom';

  @override
  String get customThemeSubtitle =>
      'Tema kustom mengubah elemen visual di seluruh Moonfin. Pilih salah satu opsi berikut yang sesuai dengan gaya Anda.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Klasik';

  @override
  String get keyboardStyleGlass => 'Glass';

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
      'Tampilan Moonfin saat ini yang sudah Anda sukai';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Gaya synthwave dengan cahaya magenta, teks sian, dan kontras chrome yang lebih kuat';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Gaya liquid-glass dengan latar gradien mengalun, permukaan frosted, dan aksen biru Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Gaya pixel-art retro dengan palet tebal, bingkai kotak, bayangan tajam, dan font piksel';

  @override
  String get embyConnectSignInSubtitle => 'Masuk dengan akun Emby Connect Anda';

  @override
  String get emailOrUsername => 'Email atau Nama Pengguna';

  @override
  String get selectAServer => 'Pilih Server';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get noLinkedServers =>
      'Tidak ada server yang terhubung ke akun Emby Connect ini';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kredensial Emby Connect tidak valid';

  @override
  String get invalidEmbyConnectLogin =>
      'Nama pengguna atau kata sandi Emby Connect tidak valid';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server tidak mendukung pertukaran Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Terjadi kesalahan jaringan saat menghubungi Emby Connect atau server yang dipilih';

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
  String get loadingLinkedServers => 'Memuat server yang terhubung...';

  @override
  String get connectingToServerEllipsis => 'Menghubungkan ke server...';

  @override
  String get noReachableAddress => 'Tidak ada alamat yang dapat dijangkau';

  @override
  String get invalidServerExchangeResponse =>
      'Respons tidak valid dari endpoint pertukaran server';

  @override
  String unableToConnectTo(String target) {
    return 'Tidak dapat terhubung ke $target';
  }

  @override
  String get exitApp => 'Keluar dari Moonfin?';

  @override
  String get exitAppConfirmation => 'Apakah Anda yakin ingin keluar?';

  @override
  String get exit => 'Keluar';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Dijeda';

  @override
  String get gameSaveState => 'Simpan state';

  @override
  String get games => 'Game';

  @override
  String get gameLoadState => 'Muat state';

  @override
  String get gameFastForward => 'Percepat';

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
  String get gameEmulatorSettings => 'Pengaturan emulator';

  @override
  String get gameNoCoreOptions =>
      'Core ini tidak memiliki opsi yang dapat diatur.';

  @override
  String get gameHoldToOpenMenu => 'Tahan untuk membuka menu';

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
      'Bermain game belum didukung di perangkat ini.';

  @override
  String get noHomeRowsLoaded => 'Tidak ada baris beranda yang dapat dimuat';

  @override
  String get noHomeRowsHint =>
      'Coba segarkan atau kurangi bagian beranda yang aktif.';

  @override
  String get retryHomeRows => 'Coba Lagi Muat Baris Beranda';

  @override
  String get guide => 'Panduan';

  @override
  String get recordings => 'Rekaman';

  @override
  String get schedule => 'Jadwal';

  @override
  String get series => 'Serial';

  @override
  String get noItemsFound => 'Tidak ada item yang ditemukan';

  @override
  String get home => 'Beranda';

  @override
  String get browseAll => 'Lihat Semua';

  @override
  String get genres => 'Genre';

  @override
  String get collectionPlaceholder => 'Item koleksi akan muncul di sini';

  @override
  String get browseByLetter => 'Telusuri berdasarkan Huruf';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Daftar alfabetis akan muncul di sini';

  @override
  String get suggestions => 'Saran';

  @override
  String get suggestionsPlaceholder =>
      'Item yang disarankan akan muncul di sini';

  @override
  String get failedToLoadLibraries => 'Gagal memuat pustaka';

  @override
  String get noLibrariesFound => 'Tidak ada pustaka yang ditemukan';

  @override
  String get library => 'Pustaka';

  @override
  String get displaySettings => 'Pengaturan Tampilan';

  @override
  String get allGenres => 'Semua Genre';

  @override
  String get noGenresFound => 'Tidak ada genre yang ditemukan';

  @override
  String failedToLoadFolderError(String error) {
    return 'Gagal memuat folder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Folder ini kosong';

  @override
  String itemCountLabel(int count) {
    return '$count item';
  }

  @override
  String get failedToLoadFavorites => 'Gagal memuat favorit';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get noFavoritesYet => 'Belum ada favorit';

  @override
  String get favorites => 'Favorit';

  @override
  String totalCountItems(int count) {
    return '$count Item';
  }

  @override
  String get continuing => 'Sedang Berlangsung';

  @override
  String get ended => 'Berakhir';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Urutkan & Filter';

  @override
  String get type => 'Tipe';

  @override
  String get sortBy => 'Urutkan Berdasarkan';

  @override
  String get display => 'Tampilan';

  @override
  String get imageType => 'Tipe Gambar';

  @override
  String get posterSize => 'Ukuran Poster';

  @override
  String get small => 'Kecil';

  @override
  String get medium => 'Sedang';

  @override
  String get large => 'Besar';

  @override
  String get extraLarge => 'Sangat Besar';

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
    return '$name — Genre';
  }

  @override
  String get views => 'Tampilan';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Artis Album';

  @override
  String get artists => 'Artis';

  @override
  String get bookmarks => 'Penanda';

  @override
  String get noSavedBookmarks =>
      'Belum ada penanda yang disimpan untuk judul ini.';

  @override
  String get openBook => 'Buka Buku';

  @override
  String get chapter => 'Bab';

  @override
  String get page => 'Halaman';

  @override
  String get bookmark => 'Penanda';

  @override
  String get justNow => 'Baru saja';

  @override
  String minutesAgo(int count) {
    return '${count}m lalu';
  }

  @override
  String hoursAgo(int count) {
    return '${count}j lalu';
  }

  @override
  String daysAgo(int count) {
    return '${count}h lalu';
  }

  @override
  String get discoverySubjects => 'Subjek Discovery';

  @override
  String get apply => 'Terapkan';

  @override
  String get openLink => 'Buka Tautan';

  @override
  String get scanWithYourPhone => 'Pindai dengan ponsel Anda';

  @override
  String get audiobookGenres => 'Genre Audiobook';

  @override
  String get scrollLeft => 'Gulir ke kiri';

  @override
  String get scrollRight => 'Gulir ke kanan';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Genre ini tidak dapat dimuat saat ini.';

  @override
  String get continueReading => 'Lanjut Membaca';

  @override
  String get savedHighlights => 'Sorotan Tersimpan';

  @override
  String get continueListening => 'Lanjut Mendengarkan';

  @override
  String get listen => 'Dengarkan';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get failedToLoadLibrary => 'Gagal memuat pustaka';

  @override
  String get popularNow => 'Sedang Populer';

  @override
  String get savedForLater => 'Disimpan untuk Nanti';

  @override
  String get topListens => 'Paling Banyak Didengarkan';

  @override
  String get unreadDiscoveries => 'Temuan Belum Dibaca';

  @override
  String get pickUpAgain => 'Lanjutkan Lagi';

  @override
  String get bookHighlightsDescription =>
      'Buku Anda dengan sorotan, favorit, atau progres membaca.';

  @override
  String get handPickedFromLibrary => 'Dipilih khusus dari pustaka Anda.';

  @override
  String get handPickedFromListeningQueue =>
      'Dipilih khusus dari antrean dengar Anda.';

  @override
  String get booksWithHighlights =>
      'Buku dengan sorotan, favorit, atau progres membaca.';

  @override
  String get jumpBackNarration =>
      'Kembali ke narasi tanpa harus mencari posisi Anda.';

  @override
  String get unreadBooksReady =>
      'Buku yang belum dibaca dan siap untuk jam tenang berikutnya.';

  @override
  String get quickAccessFavorites =>
      'Akses cepat ke buku yang terus Anda kunjungi kembali.';

  @override
  String get searchAudiobooks => 'Cari audiobook';

  @override
  String get searchYourLibrary => 'Cari di pustaka Anda';

  @override
  String get pickUpStory =>
      'Lanjutkan cerita dari tempat terakhir Anda berhenti';

  @override
  String get savedPlacesChapters =>
      'Tempat tersimpan dan bab yang belum selesai';

  @override
  String authorsCount(int count) {
    return '$count penulis';
  }

  @override
  String genresCount(int count) {
    return '$count genre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% selesai';
  }

  @override
  String get readyWhenYouAre => 'Siap saat Anda siap';

  @override
  String get details => 'Detail';

  @override
  String get listeningRoom => 'Ruang Dengarkan';

  @override
  String get bookmarksAndProgress => 'Penanda & Progres';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count judul disusun untuk penelusuran yang mengutamakan membaca.';
  }

  @override
  String get titles => 'Judul';

  @override
  String get allTitles => 'Semua Judul';

  @override
  String get authors => 'Penulis';

  @override
  String get browseByAuthor => 'Telusuri berdasarkan Penulis';

  @override
  String get browseByGenre => 'Telusuri berdasarkan Genre';

  @override
  String get discover => 'Jelajahi';

  @override
  String get noBookmarkedItems => 'Belum ada item yang ditandai';

  @override
  String get nothingMatchesSection =>
      'Belum ada yang cocok dengan bagian ini. Coba tab lain atau kembali setelah sinkronisasi pustaka selesai.';

  @override
  String get audiobooks => 'Audiobook';

  @override
  String noLabelFound(String label) {
    return 'Tidak ada $label yang ditemukan';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Filter';

  @override
  String get readingStatus => 'Status Baca';

  @override
  String get playedStatus => 'Status Putar';

  @override
  String get readStatus => 'Sudah Dibaca';

  @override
  String get watched => 'Sudah Ditonton';

  @override
  String get unread => 'Belum Dibaca';

  @override
  String get unwatched => 'Belum Ditonton';

  @override
  String get seriesStatus => 'Status Seri';

  @override
  String get allLibraries => 'Semua Pustaka';

  @override
  String get books => 'Buku';

  @override
  String get latestBooks => 'Buku Terbaru';

  @override
  String get latestAudiobooks => 'Audiobook Terbaru';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buku',
      one: '1 buku',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Buku';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Tidak ada buku yang ditemukan untuk penulis ini.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% dibaca';
  }

  @override
  String bookTimeLeft(String time) {
    return 'tersisa $time';
  }

  @override
  String get bookHeroRead => 'Baca';

  @override
  String get bookHeroListen => 'Dengarkan';

  @override
  String get author => 'Penulis';

  @override
  String get unknownAuthor => 'Penulis Tidak Diketahui';

  @override
  String get uncategorized => 'Tanpa Kategori';

  @override
  String get overview => 'Ikhtisar';

  @override
  String get noLibrivoxDescription =>
      'Belum ada deskripsi yang disediakan oleh LibriVox untuk judul ini.';

  @override
  String get readers => 'Pembaca';

  @override
  String get openLinks => 'Buka Tautan';

  @override
  String get librivoxPage => 'Halaman LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Unduh Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count bagian';
  }

  @override
  String firstPublished(int year) {
    return 'Pertama kali diterbitkan $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Belum ada ikhtisar yang tersedia dari Open Library untuk judul ini.';

  @override
  String get subjects => 'Subjek';

  @override
  String get all => 'Semua';

  @override
  String booksCount(int count) {
    return '$count buku';
  }

  @override
  String get couldNotLoadSubject => 'Subjek ini tidak dapat dimuat saat ini.';

  @override
  String get audiobookDetails => 'Detail Audiobook';

  @override
  String authorsCountTitle(int count) {
    return '$count Penulis';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiobook',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Daftar Trek';

  @override
  String get itemListPlaceholder => 'Daftar item akan muncul di sini';

  @override
  String get failedToLoad => 'Gagal memuat';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get moreLikeThis => 'Lainnya Seperti Ini';

  @override
  String get castAndCrew => 'Pemeran & Kru';

  @override
  String get collection => 'Koleksi';

  @override
  String get episodes => 'Episode';

  @override
  String get nextUp => 'Berikutnya';

  @override
  String get seasons => 'Musim';

  @override
  String get chapters => 'Bab';

  @override
  String get features => 'Fitur';

  @override
  String get movies => 'Film';

  @override
  String get musicVideos => 'Video Musik';

  @override
  String get other => 'Lainnya';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Artis Serupa';

  @override
  String get tableOfContents => 'Daftar Isi';

  @override
  String get tracklist => 'Daftar Trek';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografi';

  @override
  String get authorDetails => 'Detail Penulis';

  @override
  String get noOverviewAvailable =>
      'Belum ada ikhtisar yang tersedia untuk judul ini.';

  @override
  String get noBiographyAvailable =>
      'Belum ada biografi yang tersedia untuk penulis ini.';

  @override
  String get unableToLoadAuthorDetails =>
      'Detail penulis tidak dapat dimuat saat ini.';

  @override
  String published(int year) {
    return 'Diterbitkan $year';
  }

  @override
  String get publicationDateUnknown => 'Tanggal terbit tidak diketahui';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Musim',
      one: '1 Musim',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Berakhir pada $time';
  }

  @override
  String get items => 'Item';

  @override
  String get extras => 'Ekstra';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Di Balik Layar';

  @override
  String get deletedScenes => 'Adegan yang Dihapus';

  @override
  String get featurettes => 'Featurette';

  @override
  String get interviews => 'Wawancara';

  @override
  String get scenes => 'Adegan';

  @override
  String get shorts => 'Film Pendek';

  @override
  String get trailers => 'Trailer';

  @override
  String timeRemaining(String time) {
    return 'tersisa $time';
  }

  @override
  String endsIn(String time) {
    return 'Berakhir dalam $time';
  }

  @override
  String get view => 'Lihat';

  @override
  String get resumeReading => 'Lanjutkan Membaca';

  @override
  String get read => 'Baca';

  @override
  String resumeFrom(String position) {
    return 'Lanjutkan dari $position';
  }

  @override
  String get play => 'Putar';

  @override
  String get startOver => 'Mulai Ulang';

  @override
  String get restart => 'Mulai Lagi';

  @override
  String get readOffline => 'Baca Offline';

  @override
  String get playOffline => 'Putar Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtitle';

  @override
  String get version => 'Versi';

  @override
  String get cast => 'Transmisikan';

  @override
  String get castMembers => 'Transmisikan';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Selesai';

  @override
  String get favorited => 'Difavoritkan';

  @override
  String get favorite => 'Favorit';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Terunduh';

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
  String get downloadAll => 'Unduh Semua';

  @override
  String get download => 'Unduh';

  @override
  String get deleteDownloaded => 'Hapus Hasil Unduhan';

  @override
  String get goToSeries => 'Buka ke Seri';

  @override
  String get goToAlbum => 'Buka Album';

  @override
  String get goToArtist => 'Buka Artis';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get less => 'Lebih Sedikit';

  @override
  String get more => 'Lebih Banyak';

  @override
  String get deleteItem => 'Hapus Item';

  @override
  String get deletePlaylist => 'Hapus Playlist';

  @override
  String get deletePlaylistMessage => 'Hapus playlist ini dari server?';

  @override
  String get deleteItemMessage => 'Hapus item ini dari server?';

  @override
  String get failedToDeletePlaylist => 'Gagal menghapus playlist';

  @override
  String get failedToDeleteItem => 'Gagal menghapus item';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Ubah Nama Playlist';

  @override
  String get playlistName => 'Nama playlist';

  @override
  String get deleteDownloadedAlbum => 'Hapus Album yang Diunduh';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Hapus trek yang diunduh untuk \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Trek yang diunduh telah dihapus';

  @override
  String get downloadedTracksDeleteFailed =>
      'Beberapa trek yang diunduh tidak dapat dihapus';

  @override
  String get noTracksLoaded => 'Tidak ada trek yang dimuat';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Tidak ada $itemLabel yang dimuat';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Mengunduh $title ($count item)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\" dari server? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get itemDeleted => 'Item dihapus';

  @override
  String get noPlayableTrailerFound =>
      'Trailer yang dapat diputar tidak ditemukan.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format buku tidak didukung: .$extension';
  }

  @override
  String get audioTrack => 'Trek Audio';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Trek Subtitle';

  @override
  String get none => 'Tidak ada';

  @override
  String get downloadSubtitlesLabel => 'Unduh subtitle...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Cari menggunakan plugin OpenSubtitles';

  @override
  String get downloadSubtitles => 'Unduh Subtitle';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Subtitle yang dipilih tidak valid.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitle berhasil diunduh dan dipilih: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitle berhasil diunduh. Mungkin perlu beberapa saat sampai muncul saat Jellyfin menyegarkan item ini.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Tidak ada subtitle jarak jauh yang ditemukan untuk $language.';
  }

  @override
  String get selectVersion => 'Pilih Versi';

  @override
  String versionNumber(int number) {
    return 'Versi $number';
  }

  @override
  String get downloadAllQuality => 'Unduh Semua — Kualitas';

  @override
  String get downloadQuality => 'Kualitas Unduhan';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Sedang';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Seluler';

  @override
  String get originalFileNoReencoding => 'File asli, tanpa re-encoding';

  @override
  String get originalFilesNoReencoding => 'File asli, tanpa re-encoding';

  @override
  String get noEpisodesLoaded => 'Tidak ada episode yang dimuat';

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
  String get downloadAllItems => 'All items';

  @override
  String get downloadUnwatchedItems => 'All unwatched items';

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
    return 'Mengunduh $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Hapus File yang Diunduh';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Hapus file lokal untuk $typeLabel?\n\nIni akan mengosongkan ruang penyimpanan. Anda dapat mengunduhnya lagi nanti.';
  }

  @override
  String get downloadedFilesDeleted => 'File yang diunduh telah dihapus';

  @override
  String get failedToDeleteFiles => 'Gagal menghapus file';

  @override
  String get deleteFiles => 'Hapus File';

  @override
  String get director => 'SUTRADARA';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'PARA SUTRADARA';

  @override
  String get writer => 'PENULIS';

  @override
  String get writers => 'PENULIS';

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
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count lagi';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episode';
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
    return 'Bab $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trek',
      one: '1 trek',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bab',
      one: '1 bab',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Lahir $date';
  }

  @override
  String died(String date) {
    return 'Meninggal $date';
  }

  @override
  String age(int age) {
    return 'Usia $age';
  }

  @override
  String get showLess => 'Tampilkan Lebih Sedikit';

  @override
  String get readMore => 'Baca Selengkapnya';

  @override
  String get shuffle => 'Acak';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Acak semua musik';

  @override
  String get carSignInPrompt => 'Masuk ke Moonfin di ponsel Anda';

  @override
  String get carServerUnreachable => 'Tidak dapat menjangkau server Anda';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count unduhan';
  }

  @override
  String get perfectMatch => 'Cocok sempurna';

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
    return 'Tindakan $action subtitle jarak jauh memerlukan izin pengelolaan subtitle Jellyfin untuk pengguna ini.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Item ini tidak dapat ditemukan di server untuk tindakan $action subtitle jarak jauh.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Tindakan $action subtitle jarak jauh gagal: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Tindakan $action subtitle jarak jauh gagal (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Gagal melakukan $action subtitle jarak jauh.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'semua episode yang diunduh untuk \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'semua episode yang diunduh di musim ini';

  @override
  String get stillWatching => 'Masih Menonton?';

  @override
  String get unableToLoadTrailerStream => 'Tidak dapat memuat stream trailer.';

  @override
  String get trailerTimedOut => 'Waktu tunggu habis saat memuat trailer.';

  @override
  String get playbackFailedForTrailer => 'Pemutaran trailer ini gagal.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting tidak tersedia selama pemutaran offline.';

  @override
  String castActionFailed(String label, String error) {
    return 'Tindakan $label gagal: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Gagal mengatur volume cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Kontrol $label';
  }

  @override
  String get deviceVolume => 'Volume Perangkat';

  @override
  String get unavailable => 'Tidak Tersedia';

  @override
  String get pause => 'Jeda';

  @override
  String get syncPosition => 'Sinkronkan Posisi';

  @override
  String stopCast(String label) {
    return 'Hentikan $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Antrean kosong';

  @override
  String trackNumber(int number) {
    return 'Trek $number';
  }

  @override
  String get remotePlayback => 'Pemutaran Jarak Jauh';

  @override
  String get castingToGoogleCast => 'Casting ke Google Cast';

  @override
  String get castingViaAirPlay => 'Casting melalui AirPlay';

  @override
  String get castingViaDlna => 'Casting melalui DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds detik';
  }

  @override
  String get longPressToUnlock => 'Tekan lama untuk membuka kunci';

  @override
  String get off => 'Nonaktif';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Otomatis';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Penundaan Audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Penundaan Subtitle';

  @override
  String get reset => 'Atur Ulang';

  @override
  String get unknown => 'Tidak Diketahui';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Informasi Pemutaran';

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
  String get keyNameDelete => 'Hapus';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Beranda';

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
  String get playback => 'Pemutaran';

  @override
  String get playMethod => 'Metode Putar';

  @override
  String get directPlay => 'Direct Play';

  @override
  String get directStream => 'Direct Stream';

  @override
  String get transcoding => 'Transcoding';

  @override
  String get transcodeReasons => 'Alasan Transcode';

  @override
  String get player => 'Pemutar';

  @override
  String get container => 'Kontainer';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolusi';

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
  String get track => 'Trek';

  @override
  String get channels => 'Kanal';

  @override
  String get format => 'Format';

  @override
  String get external => 'Eksternal';

  @override
  String get embedded => 'Tersemat';

  @override
  String castSessionError(String protocol) {
    return 'Kesalahan sesi $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Gagal memuat detail buku: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Rendering EPUB di dalam aplikasi belum tersedia di platform ini.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Format ini (.$extension) belum dapat dirender di dalam aplikasi.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Rendering dokumen tersemat tidak tersedia di platform ini.';

  @override
  String get couldNotOpenExternalViewer =>
      'Tidak dapat membuka penampil eksternal.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Gagal membuka pembaca di dalam aplikasi: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Penanda sudah disimpan di $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Penanda ditambahkan: $label';
  }

  @override
  String get noBookmarksYet =>
      'Belum ada penanda.\nKetuk ikon penanda saat membaca untuk menyimpan posisi Anda.';

  @override
  String get noTableOfContentsAvailable => 'Tidak ada daftar isi yang tersedia';

  @override
  String pageLabel(int number) {
    return 'Halaman $number';
  }

  @override
  String get position => 'Posisi';

  @override
  String get bookReader => 'Pembaca Buku';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% telah dibaca';
  }

  @override
  String get updating => 'Memperbarui...';

  @override
  String get markUnread => 'Tandai Belum Dibaca';

  @override
  String get markAsRead => 'Tandai sebagai Sudah Dibaca';

  @override
  String get reloadReader => 'Muat Ulang Pembaca';

  @override
  String get noPagesFound => 'Tidak ada halaman yang ditemukan.';

  @override
  String get failedToDecodePageImage => 'Gagal mendekode gambar halaman.';

  @override
  String resetZoom(String zoom) {
    return 'Atur Ulang Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Halaman Tunggal';

  @override
  String get twoPageSpread => 'Tampilan Dua Halaman';

  @override
  String get addBookmark => 'Tambah Penanda';

  @override
  String get bookmarksEllipsis => 'Penanda...';

  @override
  String get markedAsRead => 'Ditandai sebagai sudah dibaca';

  @override
  String get markedAsUnread => 'Ditandai sebagai belum dibaca';

  @override
  String failedToUpdateReadState(String error) {
    return 'Gagal memperbarui status baca: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistem';

  @override
  String get themeLight => 'Tema: Terang';

  @override
  String get themeDark => 'Tema: Gelap';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Balikkan Warna (layout tetap)';

  @override
  String get invertColorsPdf => 'Balikkan Warna (PDF)';

  @override
  String get preparingInAppReader => 'Menyiapkan pembaca di dalam aplikasi...';

  @override
  String get pdfDataNotAvailable => 'Data PDF tidak tersedia.';

  @override
  String get readerFallbackModeActive => 'Mode fallback pembaca aktif';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Platform ini tidak dapat menjalankan engine dokumen tersemat untuk file $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Gunakan Muat Ulang Pembaca setelah beralih ke target platform yang didukung (Android, iOS, macOS).';

  @override
  String get openExternally => 'Buka Secara Eksternal';

  @override
  String get noEpubChaptersFound => 'Tidak ada bab EPUB yang ditemukan.';

  @override
  String get readerNotReady => 'Pembaca belum siap.';

  @override
  String get seriesRecordings => 'Rekaman Serial';

  @override
  String get now => 'Sekarang';

  @override
  String get sports => 'Olahraga';

  @override
  String get news => 'Berita';

  @override
  String get kids => 'Anak-anak';

  @override
  String get premiere => 'Perdana';

  @override
  String get guideRepeatBadge => 'Ulangi';

  @override
  String get guideTimeline => 'Linimasa Panduan';

  @override
  String failedToLoadGuide(String error) {
    return 'Gagal memuat panduan: $error';
  }

  @override
  String get noChannelsFound => 'Tidak ada saluran yang ditemukan';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'LANGSUNG';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Berikutnya: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'tersisa ${minutes}m';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'tersisa ${hours}j';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'tersisa ${hours}j ${minutes}m';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Dihapus dari saluran favorit';

  @override
  String get addedToFavoriteChannels => 'Ditambahkan ke saluran favorit';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Gagal memperbarui saluran favorit';

  @override
  String get unfavoriteChannel => 'Batalkan Favorit Saluran';

  @override
  String get favoriteChannel => 'Favoritkan Saluran';

  @override
  String get record => 'Rekam';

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
  String get seriesRecordingAllEpisodes => 'Semua Episode';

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
  String get cancelRecordingAction => 'Batalkan Rekaman';

  @override
  String get programSetToRecord => 'Program dijadwalkan untuk direkam';

  @override
  String get recordingCancelled => 'Rekaman dibatalkan';

  @override
  String get unableToCreateRecording => 'Tidak dapat membuat rekaman';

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
  String get watch => 'Tonton';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Tutup';

  @override
  String failedToPlayChannel(String name) {
    return 'Gagal memutar $name';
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
  String get playerLoadingStream => 'Loading Stream...';

  @override
  String get playerStoppingPrevious => 'Stopping previous playback...';

  @override
  String get playerRestoringPosition => 'Restoring position...';

  @override
  String get failedToLoadRecordings => 'Gagal memuat rekaman';

  @override
  String get scheduledInNext24Hours => 'Dijadwalkan dalam 24 Jam ke Depan';

  @override
  String get recentRecordings => 'Rekaman Terbaru';

  @override
  String get tvSeries => 'Serial TV';

  @override
  String get failedToLoadSchedule => 'Gagal memuat jadwal';

  @override
  String get noScheduledRecordings => 'Tidak ada rekaman terjadwal';

  @override
  String get cancelRecording => 'Batalkan Rekaman?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Batalkan rekaman terjadwal untuk \"$name\"?';
  }

  @override
  String get no => 'Tidak';

  @override
  String get yesCancel => 'Ya, Batalkan';

  @override
  String get failedToCancelRecording => 'Gagal membatalkan rekaman';

  @override
  String get failedToLoadSeriesRecordings => 'Gagal memuat rekaman serial';

  @override
  String get noSeriesRecordings => 'Tidak ada rekaman serial';

  @override
  String get cancelSeriesRecording => 'Batalkan Rekaman Serial';

  @override
  String get cancelSeriesRecordingQuestion => 'Batalkan Rekaman Serial?';

  @override
  String stopRecordingName(String name) {
    return 'Hentikan rekaman \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Gagal membatalkan rekaman serial';

  @override
  String get searchThisLibrary => 'Cari di pustaka ini...';

  @override
  String get searchEllipsis => 'Cari...';

  @override
  String noResultsForQuery(String query) {
    return 'Tidak ada hasil untuk \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Pencarian gagal: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Tipe Akun Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Media Tersimpan';

  @override
  String get tvShows => 'Acara TV';

  @override
  String get music => 'Musik';

  @override
  String get musicAlbums => 'Album Musik';

  @override
  String get noMediaInFilter => 'Tidak ada media dalam filter ini';

  @override
  String get noDownloadedMediaYet => 'Belum ada media yang diunduh';

  @override
  String get browseLibrary => 'Telusuri Pustaka';

  @override
  String get deleteDownload => 'Hapus Unduhan';

  @override
  String removeItemAndFiles(String name) {
    return 'Hapus \"$name\" beserta file-filenya?';
  }

  @override
  String tracksCount(int count) {
    return '$count trek';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Putar Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Gagal memuat album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Tidak ada trek yang diunduh untuk $name.';
  }

  @override
  String get season => 'Musim';

  @override
  String get errorLoadingEpisodes => 'Kesalahan saat memuat episode';

  @override
  String get noDownloadedEpisodes => 'Tidak ada episode yang diunduh';

  @override
  String get deleteEpisode => 'Hapus Episode';

  @override
  String removeName(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'M$season E$episode';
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
  String get seriesNotFound => 'Serial tidak ditemukan';

  @override
  String get errorLoadingSeries => 'Kesalahan saat memuat serial';

  @override
  String get downloadedEpisodes => 'Episode yang Diunduh';

  @override
  String seasonNumber(int number) {
    return 'Musim $number';
  }

  @override
  String seasonChip(int number) {
    return 'M$number';
  }

  @override
  String get specials => 'Spesial';

  @override
  String get deleteSeason => 'Hapus Musim';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Hapus semua episode yang diunduh di $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Manajemen Penyimpanan';

  @override
  String get storageBreakdown => 'Rincian Penyimpanan';

  @override
  String get downloadedItems => 'Item yang Diunduh';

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
  String get savedMediaRead => 'Sudah Dibaca';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Nama';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Batas Penyimpanan';

  @override
  String get noLimit => 'Tanpa batas';

  @override
  String get deleteAllDownloads => 'Hapus Semua Unduhan';

  @override
  String get deleteAllDownloadsWarning =>
      'Ini akan menghapus semua file media yang diunduh dan tidak dapat dibatalkan.';

  @override
  String get deleteAll => 'Hapus Semua';

  @override
  String get deleteSelected => 'Hapus yang Dipilih';

  @override
  String deleteSelectedCount(int count) {
    return 'Hapus $count item yang diunduh?';
  }

  @override
  String get musicAndAudiobooks => 'Musik & Audiobook';

  @override
  String get images => 'Gambar';

  @override
  String get database => 'Basis Data';

  @override
  String ofStorageLimit(String limit) {
    return 'dari batas $limit';
  }

  @override
  String get settings => 'Pengaturan';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentikasi';

  @override
  String get autoLoginServerManagement => 'Login otomatis, manajemen server';

  @override
  String get pinCode => 'Kode PIN';

  @override
  String get setUpPinCodeProtection => 'Atur perlindungan kode PIN';

  @override
  String get parentalControls => 'Kontrol Orang Tua';

  @override
  String get contentRatingRestrictions => 'Pembatasan rating konten';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolusi, perilaku';

  @override
  String get languageSizeAppearance => 'Bahasa, ukuran, tampilan';

  @override
  String get qualityStorage => 'Kualitas, penyimpanan';

  @override
  String get mediaRequestIntegration => 'Integrasi permintaan media';

  @override
  String get switchServer => 'Ganti Server';

  @override
  String get signOut => 'Keluar';

  @override
  String get versionLicenses => 'Versi, lisensi';

  @override
  String get account => 'Akun';

  @override
  String get signInAndSecurity => 'Masuk dan keamanan';

  @override
  String get administration => 'Administrasi';

  @override
  String get serverSettingsUsersLibraries =>
      'Pengaturan server, pengguna, pustaka';

  @override
  String get customization => 'Kustomisasi';

  @override
  String get themeAndLayout => 'Tema dan tata letak';

  @override
  String get videoAndSubtitles => 'Video dan subtitle';

  @override
  String get pluginAndRequests => 'Plugin dan permintaan';

  @override
  String get customizeAccountPlaybackInterface =>
      'Sesuaikan akun, pemutaran, dan perilaku antarmuka';

  @override
  String optionsCount(int count) {
    return '$count opsi';
  }

  @override
  String get themeAndAppearance => 'Tema & Tampilan';

  @override
  String get focusBorderColor => 'Warna Border Fokus';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Indikator Tontonan';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Selalu';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Sembunyikan yang Belum Ditonton';

  @override
  String get episodesOnly => 'Hanya Episode';

  @override
  String get never => 'Tidak Pernah';

  @override
  String get focusExpansionAnimation => 'Animasi Ekspansi Fokus';

  @override
  String get desktopUiScale => 'Skala UI';

  @override
  String get scaleFocusedCards =>
      'Perbesar kartu dan ubin yang difokuskan atau diarahkan kursor';

  @override
  String get seriesThumbnails => 'Tampilkan Thumbnail Serial';

  @override
  String get seriesThumbnailsDescription =>
      'Untuk serial TV, gunakan artwork serial utama alih-alih thumbnail episode.';

  @override
  String get homeRowInfoOverlay => 'Overlay Info Baris Beranda';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Tampilkan judul dan metadata saat menelusuri baris beranda';

  @override
  String get clockDisplay => 'Tampilan Jam';

  @override
  String get inMenus => 'Di Menu';

  @override
  String get inVideo => 'Di Video';

  @override
  String get seasonalEffects => 'Efek Musiman';

  @override
  String get seasonalEffectsDescription => 'Efek visual dan dekorasi musiman';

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
  String get loadingAnimationSizeThumbnail => 'Thumbnail';

  @override
  String get loadingAnimationSizeSmall => 'Kecil';

  @override
  String get loadingAnimationSizeMedium => 'Sedang';

  @override
  String get loadingAnimationSizeLarge => 'Besar';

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
  String get loadingAnimationPositionBouncing => 'Memantul';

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
  String get snow => 'Salju';

  @override
  String get fireworks => 'Kembang Api';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Daun Berguguran';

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
  String get seasonalDensityNormal => 'Normal';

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
  String get seasonalRowCountry => 'Negara';

  @override
  String get seasonalRowCountryAuto => 'Otomatis';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Lainnya';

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
  String get themeMusic => 'Musik Tema';

  @override
  String get playThemeMusicOnDetailPages =>
      'Putar musik tema di halaman detail';

  @override
  String get themeMusicVolume => 'Volume Musik Tema';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Musik Tema di Baris Beranda';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Putar saat menelusuri layar beranda';

  @override
  String get loopThemeMusic => 'Ulangi Musik Tema';

  @override
  String get loopThemeMusicSubtitle =>
      'Ulangi trek terus-menerus, bukan memutarnya sekali saja';

  @override
  String get detailsBackgroundBlur => 'Blur Latar Belakang Detail';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Blur Latar Belakang Penelusuran';

  @override
  String get maxStreamingBitrate => 'Bitrate Streaming Maksimum';

  @override
  String get maxResolution => 'Resolusi Maksimum';

  @override
  String get playerZoomMode => 'Mode Zoom Player';

  @override
  String get settingsScrollWheelAction => 'Roda gulir mouse';

  @override
  String get settingsScrollWheelActionDescription =>
      'Pilih fungsi guliran roda mouse di atas video selama pemutaran.';

  @override
  String get scrollWheelActionOff => 'Nonaktif';

  @override
  String get scrollWheelActionSeek => 'Seek (maju / mundur)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Sesuai';

  @override
  String get autoCrop => 'Crop Otomatis';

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
  String get stretch => 'Rentangkan';

  @override
  String get refreshRateSwitching => 'Peralihan Refresh Rate';

  @override
  String get disabled => 'Dinonaktifkan';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skalakan di TV';

  @override
  String get scaleOnDevice => 'Skalakan di Perangkat';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Tampilkan thumbnail pratinjau saat seek';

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
  String get showDescriptionOnPause => 'Tampilkan Deskripsi saat Jeda';

  @override
  String get dimVideoShowOverview =>
      'Redupkan video dan tampilkan teks ikhtisar saat dijeda';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Tombol Kunci OSD';

  @override
  String get osdLockButtonDescription =>
      'Tampilkan tombol kunci yang memblokir input sentuh hingga ditekan lama';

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
  String get detailMetadataStatus => 'Status Seri';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Genre';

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
  String get detailSectionGroupOther => 'Lainnya';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Tagline';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Berikutnya';

  @override
  String get detailSectionLyrics => 'Lirik';

  @override
  String get detailSectionCast => 'Transmisikan';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Studio';

  @override
  String get detailSectionChapters => 'Bab';

  @override
  String get detailSectionExtras => 'Ekstra';

  @override
  String get detailSectionCollections => 'Koleksi';

  @override
  String get detailSectionMoreLikeThis => 'Lainnya Seperti Ini';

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
  String get detailSectionSeerrRecommendations => 'Rekomendasi';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Filmografi';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Biografi';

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
  String get upcomingEpisodeToday => 'Hari ini';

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
  String get moveUp => 'Naikkan';

  @override
  String get moveDown => 'Turunkan';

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
  String get audioBehavior => 'Perilaku Audio';

  @override
  String get downmixToStereo => 'Downmix ke Stereo';

  @override
  String get defaultAudioLanguage => 'Bahasa Audio Default';

  @override
  String get fallbackAudioLanguage => 'Bahasa Audio Cadangan';

  @override
  String get preferDefaultAudioTrack => 'Utamakan Trek Audio Bawaan';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Utamakan Trek Deskripsi Audio';

  @override
  String get preferAudioDescriptionDescription =>
      'Utamakan trek deskripsi audio daripada trek biasa.';

  @override
  String get autoServerDefault => 'Otomatis (Default Server)';

  @override
  String get english => 'Inggris';

  @override
  String get spanish => 'Spanyol';

  @override
  String get french => 'Prancis';

  @override
  String get german => 'Jerman';

  @override
  String get italian => 'Italia';

  @override
  String get portuguese => 'Portugis';

  @override
  String get japanese => 'Jepang';

  @override
  String get korean => 'Korea';

  @override
  String get chinese => 'Tionghoa';

  @override
  String get russian => 'Rusia';

  @override
  String get arabic => 'Arab';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Belanda';

  @override
  String get swedish => 'Swedia';

  @override
  String get norwegian => 'Norwegia';

  @override
  String get danish => 'Denmark';

  @override
  String get finnish => 'Finlandia';

  @override
  String get polish => 'Polandia';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Passthrough DTS';

  @override
  String get trueHdSupport => 'Dukungan TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream audio DTS ke AVR saja; memerlukan dukungan receiver dan trek sumber DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec Fallback Audio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Pilih format target untuk transcode audio multi-kanal saat stream sumber tidak dapat di-direct play atau di-passthrough.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Deteksi Otomatis\n(Disarankan)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Bawaan)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Hanya Stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efisien)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Lossless)';

  @override
  String get settingsMaxAudioChannels => 'Kanal Audio Maksimum';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Konfigurasikan jumlah kanal maksimum pada pengaturan audio Anda. Stream multi-kanal yang melebihi batas ini akan di-downmix atau di-transcode.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Deteksi Otomatis\n(Default Perangkat Keras)';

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
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Lanjutan)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough Codec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktifkan hanya format yang didukung oleh AVR atau sink HDMI Anda.';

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
  String get settingsDetectedAudioCapabilities =>
      'Kemampuan Audio yang Terdeteksi';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Belum ada snapshot kemampuan runtime yang tersedia.';

  @override
  String get settingsAudioRouteLabel => 'Rute';

  @override
  String get settingsAudioDecodeLabel => 'Dekode';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Rute audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Speaker';

  @override
  String get settingsAudioRouteHeadphones => 'Headphone';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM ${count}ch';
  }

  @override
  String get nightMode => 'Mode Malam';

  @override
  String get compressDynamicRange => 'Kompres rentang dinamis';

  @override
  String get advancedMpv => 'mpv lanjutan';

  @override
  String get enableCustomMpvConf => 'Aktifkan mpv.conf Kustom';

  @override
  String get applyMpvConfBeforePlayback =>
      'Terapkan mpv.conf yang ditentukan pengguna sebelum pemutaran dimulai';

  @override
  String get unsafeAdvancedMpvOptions => 'Opsi mpv Lanjutan yang Tidak Aman';

  @override
  String get unsafeMpvOptionsDescription =>
      'Izinkan kumpulan opsi mpv yang lebih luas. Dapat merusak perilaku pemutaran.';

  @override
  String get hardwareDecoding => 'Dekode perangkat keras';

  @override
  String get hardwareDecodingSubtitle =>
      'Dapat meningkatkan performa tetapi bisa menyebabkan masalah pemutaran pada beberapa perangkat.';

  @override
  String get nextUpAndQueuing => 'Berikutnya & Antrean';

  @override
  String get nextUpDisplay => 'Tampilan Berikutnya';

  @override
  String get extended => 'Diperluas';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Batas Waktu Berikutnya';

  @override
  String secondsValue(int value) {
    return '${value}d';
  }

  @override
  String get mediaQueuing => 'Antrean Media';

  @override
  String get autoQueueNextEpisodes =>
      'Masukkan episode berikutnya ke antrean secara otomatis';

  @override
  String get stillWatchingPrompt => 'Prompt Masih Menonton';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Setelah $episodes episode / ${hours}j';
  }

  @override
  String get resumeAndSkip => 'Lanjutkan & Lewati';

  @override
  String get resumeRewind => 'Mundur saat Melanjutkan';

  @override
  String get unpauseRewind => 'Mundur saat Lepas Jeda';

  @override
  String get fiveSeconds => '5 detik';

  @override
  String get tenSeconds => '10 detik';

  @override
  String get fifteenSeconds => '15 detik';

  @override
  String get thirtySeconds => '30 detik';

  @override
  String get skipBackLength => 'Durasi Lewat Mundur';

  @override
  String get skipForwardLength => 'Durasi Lewat Maju';

  @override
  String get customMpvConfPath => 'Path mpv.conf Kustom';

  @override
  String get notSetMpvConf =>
      'Belum diatur. Moonfin akan mencoba mpv.conf default di folder app/data.';

  @override
  String get selectMpvConf => 'Pilih mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Pengaturan gaya (ukuran, warna, offset) berlaku untuk subtitle berbasis teks (SRT, VTT, TTML). Subtitle ASS/SSA menggunakan gaya tersematnya sendiri kecuali \"ASS/SSA Direct Play\" dinonaktifkan. Subtitle bitmap (PGS, DVB, VobSub) tidak dapat diubah gayanya.';

  @override
  String get defaultSubtitleLanguage => 'Bahasa Subtitle Default';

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
  String get defaultToNoSubtitles => 'Default tanpa Subtitle';

  @override
  String get turnOffSubtitlesByDefault => 'Nonaktifkan subtitle secara default';

  @override
  String get subtitleSize => 'Ukuran Subtitle';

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
  String get textFillColor => 'Warna Isi Teks';

  @override
  String get backgroundColor => 'Warna Latar Belakang';

  @override
  String get textStrokeColor => 'Warna Stroke Teks';

  @override
  String get subtitleCustomization => 'Kustomisasi Subtitle';

  @override
  String get subtitleCustomizationDescription => 'Sesuaikan tampilan subtitle';

  @override
  String get subtitleMode => 'Mode Subtitle';

  @override
  String get subtitleModeFlagged => 'Ditandai';

  @override
  String get subtitleModeAlways => 'Selalu';

  @override
  String get subtitleModeForeign => 'Bahasa Asing';

  @override
  String get subtitleModeForced => 'Paksa';

  @override
  String get subtitleModeFlaggedDescription =>
      'Memutar trek yang ditandai di dalam metadata berkas media sebagai \"default\" atau \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Memuat dan menampilkan subtitle secara otomatis setiap kali video dimulai.';

  @override
  String get subtitleModeForeignDescription =>
      'Otomatis menyalakan subtitle jika trek audio bawaan menggunakan bahasa asing.';

  @override
  String get subtitleModeForcedDescription =>
      'Hanya memuat subtitle yang secara eksplisit ditandai dengan flag metadata forced.';

  @override
  String get subtitleModeNoneDescription =>
      'Menonaktifkan pemuatan subtitle otomatis sepenuhnya.';

  @override
  String get fallbackSubtitleLanguage => 'Bahasa Subtitle Cadangan';

  @override
  String get subtitleStream => 'Stream Subtitle';

  @override
  String get subtitlePreviewText =>
      'Musang cokelat lincah melompati anjing pemalas';

  @override
  String get verticalOffset => 'Offset Vertikal';

  @override
  String get pgsDirectPlay => 'Direct Play PGS';

  @override
  String get directPlayPgsSubtitles => 'Direct play subtitle PGS';

  @override
  String get assSsaDirectPlay => 'Direct Play ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Direct play subtitle ASS/SSA';

  @override
  String get white => 'Putih';

  @override
  String get black => 'Hitam';

  @override
  String get yellow => 'Kuning';

  @override
  String get green => 'Hijau';

  @override
  String get cyan => 'Sian';

  @override
  String get red => 'Merah';

  @override
  String get transparent => 'Transparan';

  @override
  String get semiTransparentBlack => 'Hitam semi-transparan';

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
  String get global => 'Global';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Seluler';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Pengaturan profil $profile berhasil dimuat.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Gagal memuat pengaturan profil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Pengaturan lokal berhasil disinkronkan ke profil $profile.';
  }

  @override
  String get syncing => 'Menyinkronkan...';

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
  String get profileSyncHidden => 'Sinkronisasi Profil Disembunyikan';

  @override
  String get enablePluginSyncDescription =>
      'Aktifkan Sinkronisasi Plugin Server di pengaturan Plugin untuk menampilkan kontrol profil di sini.';

  @override
  String get quality => 'Kualitas';

  @override
  String get defaultDownloadQuality => 'Kualitas Unduhan Default';

  @override
  String get network => 'Jaringan';

  @override
  String get wifiOnlyDownloads => 'Unduhan Hanya WiFi';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Tampilkan unduhan di server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Izinkan admin server melihat unduhan hasil transcoding Anda di dasbor';

  @override
  String get onlyDownloadOnWifi => 'Unduh hanya saat terhubung ke WiFi';

  @override
  String get storage => 'Penyimpanan';

  @override
  String get storageUsed => 'Penyimpanan Terpakai';

  @override
  String get manage => 'Kelola';

  @override
  String get calculating => 'Menghitung...';

  @override
  String get downloadLocation => 'Lokasi Unduhan';

  @override
  String get defaultLabel => 'Bawaan';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Simpan ke folder Unduhan';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — terlihat oleh aplikasi lain';

  @override
  String get dangerZone => 'Zona Berbahaya';

  @override
  String get clearAllDownloads => 'Hapus Semua Unduhan';

  @override
  String get original => 'Asli';

  @override
  String get changeDownloadLocation => 'Ubah Lokasi Unduhan';

  @override
  String get changeDownloadLocationDescription =>
      'Unduhan baru akan disimpan ke folder yang dipilih. Unduhan yang sudah ada akan tetap berada di lokasi saat ini dan dapat dikelola dari pengaturan Penyimpanan.';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get cannotWriteToFolder =>
      'Tidak dapat menulis ke folder yang dipilih. Silakan pilih lokasi lain atau berikan izin penyimpanan.';

  @override
  String get saveToDownloadsFolderQuestion => 'Simpan ke folder Unduhan?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Media yang diunduh akan disimpan ke Downloads/Moonfin di perangkat Anda. File-file ini akan terlihat oleh aplikasi lain seperti galeri atau pemutar musik Anda.\n\nUnduhan yang sudah ada akan tetap berada di lokasi saat ini.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Aktifkan';

  @override
  String get clearAllDownloadsWarning =>
      'Ini akan menghapus semua media yang diunduh dan tidak dapat dibatalkan.';

  @override
  String get clearAll => 'Hapus Semua';

  @override
  String get navigationStyle => 'Gaya Navigasi';

  @override
  String get topBar => 'Bar Atas';

  @override
  String get leftSidebar => 'Sidebar Kiri';

  @override
  String get showShuffleButton => 'Tampilkan Tombol Acak';

  @override
  String get showGenresButton => 'Tampilkan Tombol Genre';

  @override
  String get showFavoritesButton => 'Tampilkan Tombol Favorit';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Tampilkan Pustaka di Toolbar';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Selalu Tampilkan Label Bilah Navigasi';

  @override
  String get showSeerrButton => 'Tampilkan Tombol Seerr';

  @override
  String get navbarOpacity => 'Opasitas Navbar';

  @override
  String get navbarColor => 'Warna Navbar';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Abu-abu';

  @override
  String get darkBlue => 'Biru Tua';

  @override
  String get purple => 'Ungu';

  @override
  String get teal => 'Tosca';

  @override
  String get navy => 'Navy';

  @override
  String get charcoal => 'Arang';

  @override
  String get brown => 'Cokelat';

  @override
  String get darkRed => 'Merah Tua';

  @override
  String get darkGreen => 'Hijau Tua';

  @override
  String get slate => 'Slate';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Tampilan Pustaka';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Thumbnail';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings => 'Timpa Pengaturan per Pustaka';

  @override
  String get applyImageTypeToAllLibraries =>
      'Terapkan tipe gambar ke semua pustaka';

  @override
  String get multiServerLibraries => 'Pustaka Multi-Server';

  @override
  String get showLibrariesFromAllServers =>
      'Tampilkan pustaka dari semua server yang terhubung';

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
  String get libraryStyleClassic => 'Klasik';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Klasik';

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
  String get musicLibraryStyleClassic => 'Klasik';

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
  String get groupItemsIntoCollections => 'Kelompokkan Item ke dalam Koleksi';

  @override
  String get hideCollectionAssociatedItems =>
      'Sembunyikan item pustaka yang terkait koleksi saat menjelajahi pustaka';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Pemberitahuan Pengelompokan Pustaka';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Untuk menggunakan pengaturan ini, pastikan pengaturan pustaka \"Kelompokkan film ke dalam koleksi\" dan/atau \"Kelompokkan serial ke dalam koleksi\" telah diaktifkan pada pengaturan Tampilan pustaka Anda di server Jellyfin atau Emby.';

  @override
  String get libraryVisibility => 'Visibilitas Pustaka';

  @override
  String get libraryVisibilityDescription =>
      'Atur visibilitas halaman beranda untuk tiap pustaka. Mulai ulang Moonfin agar perubahan berlaku.';

  @override
  String get showInNavigation => 'Tampilkan di navigasi';

  @override
  String get showInLatestMedia => 'Tampilkan di media terbaru';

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
  String get sourceLibraries => 'Pustaka Sumber';

  @override
  String get sourceCollections => 'Koleksi Sumber';

  @override
  String get excludedGenres => 'Genre yang Dikecualikan';

  @override
  String get selectAll => 'Pilih Semua';

  @override
  String itemsSelected(int count) {
    return '$count dipilih';
  }

  @override
  String get mediaBar => 'Bar Media';

  @override
  String get mediaSources => 'Sumber Media';

  @override
  String get behavior => 'Perilaku';

  @override
  String get seconds => 'detik';

  @override
  String get mediaBarMode => 'Gaya Bar Media';

  @override
  String get mediaBarModeDescription =>
      'Pilih di antara berbagai gaya bar media, atau nonaktifkan bar media';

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
  String get mediaBarModeOff => 'Nonaktif';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktifkan Bar Media';

  @override
  String get showFeaturedContentSlideshow =>
      'Tampilkan slideshow konten unggulan di beranda';

  @override
  String get contentType => 'Tipe Konten';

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
  String get mediaBarSortDateAddedNewest =>
      'Tanggal Ditambahkan (Terbaru Dulu)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Tanggal Ditambahkan (Terlama Dulu)';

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
  String get moviesAndTvShows => 'Film & Acara TV';

  @override
  String get moviesOnly => 'Hanya Film';

  @override
  String get tvShowsOnly => 'Hanya Acara TV';

  @override
  String get itemCount => 'Jumlah Item';

  @override
  String get noneSelected => 'Tidak ada yang dipilih';

  @override
  String get noneExcluded => 'Tidak ada yang dikecualikan';

  @override
  String get autoAdvance => 'Maju Otomatis';

  @override
  String get autoAdvanceSlides => 'Maju otomatis ke slide berikutnya';

  @override
  String get autoAdvanceInterval => 'Interval Maju Otomatis';

  @override
  String get trailerPreview => 'Pratinjau Trailer';

  @override
  String get autoPlayTrailers =>
      'Putar trailer secara otomatis di bar media setelah 3 detik';

  @override
  String get trailerAudio => 'Audio Trailer';

  @override
  String get enableTrailerAudio =>
      'Aktifkan audio untuk trailer di bilah media';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Pratinjau Episode';

  @override
  String get mediaPreview => 'Pratinjau Media';

  @override
  String get episodePreviewDescription =>
      'Putar pratinjau inline 30 detik pada kartu yang difokuskan, diarahkan kursor, atau ditekan lama';

  @override
  String get mediaPreviewDescription =>
      'Putar pratinjau inline 30 detik pada kartu yang difokuskan, diarahkan kursor, atau ditekan lama';

  @override
  String get previewAudio => 'Pratinjau Audio';

  @override
  String get enablePreviewAudio =>
      'Aktifkan audio untuk pratinjau trailer dan episode';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Media Terbaru';

  @override
  String get recentlyReleased => 'Baru Dirilis';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Media Saya';

  @override
  String get myMediaSmall => 'Media Saya (Kecil)';

  @override
  String get continueWatching => 'Lanjut Menonton';

  @override
  String get resumeAudio => 'Lanjutkan Audio';

  @override
  String get resumeBooks => 'Lanjutkan Buku';

  @override
  String get activeRecordings => 'Rekaman Aktif';

  @override
  String get playlists => 'Playlist';

  @override
  String get liveTV => 'TV Langsung';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Reset ke default';

  @override
  String get homeRowPosterSize => 'Ukuran Poster Baris Beranda';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurasikan tipe gambar untuk setiap baris beranda yang diaktifkan';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Gabungkan Lanjut Menonton dan Berikutnya';

  @override
  String get combineBothRows =>
      'Gabungkan kedua baris menjadi satu bagian beranda';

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
  String get fullScreenRows => 'Baris Beranda Diperluas';

  @override
  String get fullScreenRowsDescription =>
      'Batasi baris beranda ke 1 baris per layar';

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
  String get homeRowsExternalLists => 'Daftar Eksternal';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Pengaturan per Baris';

  @override
  String get autoLogin => 'Login Otomatis';

  @override
  String get lastUser => 'Pengguna Terakhir';

  @override
  String get currentUser => 'Pengguna Saat Ini';

  @override
  String get alwaysAuthenticate => 'Selalu Autentikasi';

  @override
  String get requirePasswordWithToken =>
      'Wajibkan kata sandi meskipun token tersimpan';

  @override
  String get confirmExit => 'Konfirmasi Keluar';

  @override
  String get showConfirmationBeforeExiting =>
      'Tampilkan konfirmasi sebelum keluar';

  @override
  String get blockContentWithRatings => 'Blokir konten dengan rating berikut:';

  @override
  String get noContentRatingsFound =>
      'Belum ada rating konten yang ditemukan di server ini.';

  @override
  String get couldNotLoadServerRatings =>
      'Tidak dapat memuat rating server. Hanya menampilkan rating yang tersimpan.';

  @override
  String get couldNotRefreshRatings =>
      'Tidak dapat menyegarkan rating dari server. Menampilkan rating yang tersimpan.';

  @override
  String get enablePinCode => 'Aktifkan Kode PIN';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess => 'Wajibkan PIN untuk mengakses akun Anda';

  @override
  String get changePin => 'Ubah PIN';

  @override
  String get setNewPinCode => 'Tetapkan kode PIN baru';

  @override
  String get removePin => 'Hapus PIN';

  @override
  String get removePinProtection => 'Hapus perlindungan kode PIN';

  @override
  String get screensaver => 'Screen saver';

  @override
  String get inAppScreensaver => 'Screen saver Dalam Aplikasi';

  @override
  String get enableBuiltInScreensaver => 'Aktifkan screen saver bawaan';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Art Pustaka';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Jam';

  @override
  String get timeout => 'Batas Waktu';

  @override
  String minutesShort(int minutes) {
    return '$minutes menit';
  }

  @override
  String get dimmingLevel => 'Tingkat Peredupan';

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
  String get maxAgeRating => 'Rating Usia Maksimum';

  @override
  String get any => 'Apa pun';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Wajibkan Rating Usia';

  @override
  String get onlyShowRatedContent =>
      'Tampilkan hanya konten yang memiliki rating';

  @override
  String get displayClockDuringScreensaver =>
      'Tampilkan jam selama screen saver';

  @override
  String get clockModeStatic => 'Statis';

  @override
  String get clockModeBouncing => 'Memantul';

  @override
  String get screensaverGeneralSettings => 'Pengaturan Umum';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Backdrop';

  @override
  String get screensaverBackdropBlack => 'Hitam';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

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
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritikus)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Penonton)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Pengguna)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Rating Komunitas';

  @override
  String get ratings => 'Rating';

  @override
  String get additionalRatings => 'Rating Tambahan';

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
  String get showMdbListAndTmdbRatings => 'Tampilkan rating MDBList dan TMDB';

  @override
  String get ratingLabels => 'Label Rating';

  @override
  String get showLabelsNextToIcons => 'Tampilkan label di samping ikon rating';

  @override
  String get ratingBadges => 'Lencana Rating';

  @override
  String get showDecorativeBadges =>
      'Tampilkan lencana dekoratif di belakang rating';

  @override
  String get episodeRatings => 'Rating Episode';

  @override
  String get showRatingsOnEpisodes =>
      'Tampilkan rating pada episode individual';

  @override
  String get ratingSources => 'Sumber Rating';

  @override
  String get ratingSourcesDescription =>
      'Aktifkan dan atur ulang urutan sumber rating yang ditampilkan di seluruh aplikasi';

  @override
  String get pluginDetected => 'Plugin Terdeteksi';

  @override
  String get pluginNotDetected => 'Plugin Tidak Terdeteksi';

  @override
  String get pluginNotDetectedDescription =>
      'Plugin server saat ini tidak terdeteksi. Pengaturan lokal tetap menggunakan nilai tersimpan atau default bawaan.';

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
  String get recentRequests => 'Permintaan Terbaru';

  @override
  String get recentlyAdded => 'Baru Ditambahkan';

  @override
  String get trending => 'Sedang Tren';

  @override
  String get popularMovies => 'Film Populer';

  @override
  String get movieGenres => 'Genre Film';

  @override
  String get upcomingMovies => 'Film Mendatang';

  @override
  String get studios => 'Studio';

  @override
  String get popularSeries => 'Serial Populer';

  @override
  String get seriesGenres => 'Genre Serial';

  @override
  String get upcomingSeries => 'Serial Mendatang';

  @override
  String get networks => 'Jaringan';

  @override
  String get tags => 'Tag';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Baris Discovery Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Reset baris ke default';

  @override
  String get enableSeerr => 'Aktifkan Seerr';

  @override
  String get showSeerrInNavigation =>
      'Tampilkan Seerr di navigasi (memerlukan plugin server)';

  @override
  String get seerrUnavailable =>
      'Tidak tersedia karena dukungan Seerr pada plugin server dinonaktifkan.';

  @override
  String get nsfwFilter => 'Filter NSFW';

  @override
  String get hideAdultContent => 'Sembunyikan konten dewasa dari hasil';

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
  String get seerrNotificationsSection => 'Notifikasi';

  @override
  String get seerrNotifyNewRequestsTitle => 'Notifikasi permintaan baru';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Beri tahu saya saat seseorang mengirim permintaan';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Pembaruan permintaan';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Disetujui, ditolak, dan ditambahkan ke pustaka Anda';

  @override
  String get seerrNotifyIssuesTitle => 'Pembaruan masalah';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Masalah baru, balasan, dan penyelesaian';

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
  String get notificationsTitle => 'Notifikasi';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Pustaka';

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
  String get notificationsRecordings => 'Rekaman';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Lainnya';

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
  String get notificationChannelGeneral => 'Umum';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Masalah';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Rekaman';

  @override
  String loggedInAs(String username) {
    return 'Masuk sebagai: $username';
  }

  @override
  String get discoverRows => 'Halaman Jelajah Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktifkan baris yang ingin ditampilkan di halaman utama Seerr. Seret untuk mengubah urutan. Urutan kustom disinkronkan dengan Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktifkan baris yang ingin ditampilkan di halaman utama Seerr. Seret untuk mengubah urutan. Urutan kustom disinkronkan dengan Moonbase.';

  @override
  String get enabled => 'Diaktifkan';

  @override
  String get hidden => 'Disembunyikan';

  @override
  String get aboutTitle => 'Tentang';

  @override
  String versionValue(String version) {
    return 'Versi $version';
  }

  @override
  String get openSourceLicenses => 'Lisensi Open Source';

  @override
  String get sourceCode => 'Kode Sumber';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Periksa Pembaruan Sekarang';

  @override
  String get checksLatestDesktopRelease =>
      'Memeriksa rilis desktop terbaru untuk platform ini';

  @override
  String get youAreUpToDate => 'Anda sudah menggunakan versi terbaru.';

  @override
  String get couldNotCheckForUpdates =>
      'Tidak dapat memeriksa pembaruan saat ini.';

  @override
  String get noCompatibleUpdate =>
      'Tidak ditemukan paket pembaruan yang kompatibel untuk platform ini.';

  @override
  String get updateChecksNotSupported =>
      'Pemeriksaan pembaruan tidak didukung di platform ini.';

  @override
  String get updateNotificationsDisabled =>
      'Notifikasi pembaruan dinonaktifkan.';

  @override
  String get pleaseWaitBeforeChecking => 'Harap tunggu sebelum memeriksa lagi.';

  @override
  String get latestUpdateAlreadyShown => 'Pembaruan terbaru sudah ditampilkan.';

  @override
  String get updateAvailable => 'Pembaruan tersedia.';

  @override
  String updateAvailableVersion(String version) {
    return 'Pembaruan tersedia: v$version';
  }

  @override
  String get updateNotifications => 'Notifikasi Pembaruan';

  @override
  String get showWhenUpdatesAvailable => 'Tampilkan saat pembaruan tersedia';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Tersedia';
  }

  @override
  String get readReleaseNotes => 'Baca Catatan Rilis';

  @override
  String get downloadingUpdate => 'Mengunduh pembaruan...';

  @override
  String get updateDownloadFailed =>
      'Pengunduhan pembaruan gagal. Silakan coba lagi.';

  @override
  String get openReleasesPage => 'Buka Halaman Rilis';

  @override
  String get navigation => 'Navigasi';

  @override
  String get watchedIndicatorsBackdrops => 'Indikator tontonan, backdrop';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Warna fokus, indikator tontonan, backdrop';

  @override
  String get navbarStyleToolbarAppearance =>
      'Gaya navbar, tombol toolbar, tampilan';

  @override
  String get featuredContentAppearance => 'Konten unggulan, tampilan';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Batas cache gambar';

  @override
  String get clearImageCache => 'Bersihkan cache gambar';

  @override
  String get imageCacheCleared => 'Cache gambar telah dibersihkan';

  @override
  String get clear => 'Hapus';

  @override
  String get browse => 'Telusuri';

  @override
  String get noResults => 'Tidak ada hasil';

  @override
  String get seerrAvailableStatus => 'Tersedia';

  @override
  String get seerrRequestedStatus => 'Diminta';

  @override
  String get seerrDownloading => 'Mengunduh';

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
    return 'Mengunduh · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Mengimpor';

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
    return '$count Item';
  }

  @override
  String get seerrSettings => 'Pengaturan Seerr';

  @override
  String get requestMore => 'Minta Lagi';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Minta';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Batalkan Permintaan';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Putar di Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Diminta oleh $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Setujui';

  @override
  String get declineAction => 'Tolak';

  @override
  String get similar => 'Serupa';

  @override
  String get recommendations => 'Rekomendasi';

  @override
  String cancelRequestForTitle(String title) {
    return 'Batalkan permintaan untuk \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Batalkan $count permintaan untuk \"$title\"?';
  }

  @override
  String get keep => 'Simpan';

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
      'Item tidak ditemukan di pustaka Moonfin Anda';

  @override
  String get errorSearchingLibrary => 'Kesalahan saat mencari pustaka';

  @override
  String budgetAmount(String amount) {
    return 'Anggaran: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Pendapatan: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Minta $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Kirim Permintaan';

  @override
  String get allSeasons => 'Semua Musim';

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
  String get advancedOptions => 'Opsi Lanjutan';

  @override
  String get noServiceServersConfigured =>
      'Tidak ada server layanan yang dikonfigurasi';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Profil Kualitas';

  @override
  String get rootFolder => 'Folder Root';

  @override
  String get showMore => 'Tampilkan Lebih Banyak';

  @override
  String get appearances => 'Filmografi';

  @override
  String get crewSection => 'Kru';

  @override
  String get noRequests => 'Tidak ada permintaan';

  @override
  String get pendingStatus => 'Tertunda';

  @override
  String get declinedStatus => 'Ditolak';

  @override
  String get partiallyAvailable => 'Tersedia Sebagian';

  @override
  String get downloadingStatus => 'Mengunduh';

  @override
  String get approvedStatus => 'Disetujui';

  @override
  String get notRequestedStatus => 'Belum Diminta';

  @override
  String get blocklistedStatus => 'Masuk daftar blokir';

  @override
  String get deletedStatus => 'Dihapus';

  @override
  String get failedStatus => 'Gagal';

  @override
  String get processingStatus => 'Diproses';

  @override
  String modifiedByName(String name) {
    return 'Diubah oleh $name';
  }

  @override
  String get completedStatus => 'Selesai';

  @override
  String get requestErrorDuplicate => 'Judul ini sudah pernah diminta';

  @override
  String get requestErrorQuota => 'Batas permintaan tercapai';

  @override
  String get requestErrorBlocklisted => 'Judul ini masuk daftar blokir';

  @override
  String get requestErrorNoSeasons => 'Tidak ada musim tersisa untuk diminta';

  @override
  String get requestErrorPermission =>
      'Anda tidak memiliki izin untuk membuat permintaan ini';

  @override
  String get seerrRequestsTitle => 'Permintaan';

  @override
  String get seerrIssuesTitle => 'Masalah';

  @override
  String get sortNewest => 'Terbaru';

  @override
  String get sortLastModified => 'Terakhir Diubah';

  @override
  String get noIssues => 'Tidak ada masalah';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Tersisa $remaining dari $limit permintaan film';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Tersisa $remaining dari $limit permintaan musim';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Bagian dari $name';
  }

  @override
  String get viewCollection => 'Lihat Koleksi';

  @override
  String get requestCollection => 'Minta Koleksi';

  @override
  String requestMoviesCount(int count) {
    return 'Minta $count film';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Meminta $current dari $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count film telah diminta';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok dari $total film telah diminta';
  }

  @override
  String get reportIssue => 'Laporkan Masalah';

  @override
  String get issueTypeVideo => 'Video';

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
  String get whatsWrong => 'Apa masalahnya?';

  @override
  String get allEpisodes => 'Semua Episode';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Terbuka';

  @override
  String get resolvedStatus => 'Selesai';

  @override
  String get resolveAction => 'Selesaikan';

  @override
  String get reopenAction => 'Buka Kembali';

  @override
  String reportedByName(String name) {
    return 'Dilaporkan oleh $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentar';
  }

  @override
  String get addComment => 'Tambahkan komentar';

  @override
  String get deleteIssueConfirm => 'Hapus masalah ini?';

  @override
  String get submitReport => 'Kirim Laporan';

  @override
  String get tmdbScore => 'Skor TMDB';

  @override
  String get releaseDateLabel => 'Tanggal Rilis';

  @override
  String get firstAirDateLabel => 'Tanggal Tayang Perdana';

  @override
  String get revenueLabel => 'Pendapatan';

  @override
  String get runtimeLabel => 'Durasi';

  @override
  String get budgetLabel => 'Anggaran';

  @override
  String get originalLanguageLabel => 'Bahasa Asli';

  @override
  String get seasonsLabel => 'Musim';

  @override
  String get episodesLabel => 'Episode';

  @override
  String get access => 'Akses';

  @override
  String get add => 'Tambah';

  @override
  String get address => 'Alamat';

  @override
  String get analytics => 'Analitik';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Konten';

  @override
  String get copy => 'Salin';

  @override
  String get create => 'Buat';

  @override
  String get disable => 'Nonaktifkan';

  @override
  String get done => 'Selesai';

  @override
  String get edit => 'Edit';

  @override
  String get encoding => 'Encoding';

  @override
  String get error => 'Kesalahan';

  @override
  String get forward => 'Maju';

  @override
  String get general => 'Umum';

  @override
  String get go => 'Buka';

  @override
  String get install => 'Instal';

  @override
  String get installed => 'Terinstal';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Nama';

  @override
  String get networking => 'Jaringan';

  @override
  String get next => 'Berikutnya';

  @override
  String get path => 'Jalur';

  @override
  String get paused => 'Dijeda';

  @override
  String get permissions => 'Izin';

  @override
  String get processing => 'Memproses';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Penyedia';

  @override
  String get refresh => 'Segarkan';

  @override
  String get remote => 'Jarak jauh';

  @override
  String get rename => 'Ubah Nama';

  @override
  String get revoke => 'Cabut';

  @override
  String get role => 'Peran';

  @override
  String get root => 'Root';

  @override
  String get run => 'Jalankan';

  @override
  String get search => 'Cari';

  @override
  String get select => 'Pilih';

  @override
  String get send => 'Kirim';

  @override
  String get sessions => 'Sesi';

  @override
  String get set => 'Atur';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Hentikan';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Waktu';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Copot Instalasi';

  @override
  String get up => 'Naik';

  @override
  String get update => 'Perbarui';

  @override
  String get upload => 'Unggah';

  @override
  String get unmute => 'Bunyikan';

  @override
  String get mute => 'Bisukan';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Dasbor';

  @override
  String get adminDrawerAnalytics => 'Analitik';

  @override
  String get adminDrawerSettings => 'Pengaturan';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Pengguna';

  @override
  String get adminDrawerLibraries => 'Pustaka';

  @override
  String get adminDrawerDisplay => 'Tampilan';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Pengaturan NFO';

  @override
  String get adminDrawerTranscoding => 'Transcoding';

  @override
  String get adminDrawerResume => 'Lanjutkan';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Perangkat';

  @override
  String get adminDrawerActivity => 'Aktivitas';

  @override
  String get adminDrawerNetworking => 'Jaringan';

  @override
  String get adminDrawerApiKeys => 'Kunci API';

  @override
  String get adminDrawerBackups => 'Cadangan';

  @override
  String get adminDrawerLogs => 'Log';

  @override
  String get adminDrawerScheduledTasks => 'Tugas Terjadwal';

  @override
  String get adminDrawerPlugins => 'Plugin';

  @override
  String get adminDrawerRepositories => 'Repositori';

  @override
  String get adminDrawerLiveTv => 'TV Langsung';

  @override
  String get adminExitTooltip => 'Keluar Admin';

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
  String get adminTranscodingHwaAdvanced => 'Lanjutan';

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
  String get adminExternalIdTypeBook => 'Buku';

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
  String get adminMetadataFieldArtists => 'Artis';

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
  String get adminMetadataSectionRatings => 'Rating';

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
  String get adminLiveTvTabRecordings => 'Rekaman';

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
  String get adminLogLevelNone => 'Tidak ada';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Gagal';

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
  String get adminLogWatch => 'Tonton';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Ikhtisar';

  @override
  String get adminGroupLibrary => 'Pustaka';

  @override
  String get adminGroupPlayback => 'Pemutaran';

  @override
  String get adminGroupPeople => 'Orang';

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
  String get adminDashboardLoadFailed => 'Gagal memuat dashboard';

  @override
  String get adminMediaOverview => 'Ikhtisar Media';

  @override
  String get adminMediaTotalsError => 'Tidak dapat memuat total media server.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Gambaran singkat tentang jumlah konten di server ini.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Pembaruan plugin tersedia: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugin yang memerlukan restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tugas terjadwal gagal: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribusi Media';

  @override
  String get analyticsVideoCodecs => 'Codec Video';

  @override
  String get analyticsAudioCodecs => 'Codec Audio';

  @override
  String get analyticsContainers => 'Kontainer';

  @override
  String get analyticsTopGenres => 'Genre Teratas';

  @override
  String get analyticsReleaseYears => 'Tahun Rilis';

  @override
  String get analyticsContentRatings => 'Rating Konten';

  @override
  String get analyticsRuntimeBuckets => 'Kelompok Durasi';

  @override
  String get analyticsFileFormats => 'Format File';

  @override
  String get analyticsNoData => 'Tidak Ada Data Tersedia.';

  @override
  String get adminServerInfo => 'Info Server';

  @override
  String get adminRestartPending => 'Menunggu Restart';

  @override
  String get adminServerPaths => 'Path Server';

  @override
  String get adminServerActions => 'Tindakan Server';

  @override
  String get adminRestartServer => 'Mulai Ulang Server';

  @override
  String get adminShutdownServer => 'Matikan Server';

  @override
  String get adminLibraryScanStarted => 'Pemindaian pustaka dimulai';

  @override
  String errorGeneric(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Restart server sedang berlangsung';

  @override
  String get adminServerRebootMessage =>
      'Restart server sedang berlangsung, silakan mulai ulang Moonfin';

  @override
  String get adminActiveSessions => 'Sesi Aktif';

  @override
  String get adminSessionsLoadFailed => 'Gagal memuat sesi';

  @override
  String get adminNoActiveSessions => 'Tidak ada sesi aktif';

  @override
  String get adminRecentActivity => 'Aktivitas Terbaru';

  @override
  String get adminNoRecentActivity => 'Tidak ada aktivitas terbaru';

  @override
  String adminCommandFailed(String error) {
    return 'Perintah gagal: $error';
  }

  @override
  String get adminSendMessage => 'Kirim Pesan';

  @override
  String get adminMessageTextHint => 'Teks pesan';

  @override
  String get adminSetVolume => 'Atur Volume';

  @override
  String get sessionPrev => 'Sebelumnya';

  @override
  String get sessionRewind => 'Mundur';

  @override
  String get sessionForward => 'Maju cepat';

  @override
  String get sessionNext => 'Berikutnya';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Sedang Diputar';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Tindakan';

  @override
  String get videoCodec => 'Codec Video';

  @override
  String get audioCodec => 'Codec Audio';

  @override
  String get hwAccel => 'Akselerasi HW';

  @override
  String get completion => 'Penyelesaian';

  @override
  String get adminClearDates => 'Hapus tanggal';

  @override
  String get adminActivitySeverityAll => 'Semua tingkat keparahan';

  @override
  String get adminActivityDateRange => 'Rentang tanggal';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Gagal memuat log aktivitas: $error';
  }

  @override
  String get adminNoActivityEntries => 'Tidak ada entri aktivitas';

  @override
  String get adminEditDeviceName => 'Edit Nama Perangkat';

  @override
  String get adminCustomName => 'Nama Kustom';

  @override
  String get adminDeviceNameUpdated => 'Nama perangkat diperbarui';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Gagal memperbarui perangkat: $error';
  }

  @override
  String get adminDeleteDevice => 'Hapus Perangkat';

  @override
  String get adminDeviceDeleted => 'Perangkat dihapus';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Gagal menghapus perangkat: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Hapus perangkat \"$name\"? Pengguna harus masuk kembali di perangkat ini.';
  }

  @override
  String get adminDeleteAllDevices => 'Hapus semua perangkat';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Hapus $count perangkat? Pengguna yang terdampak harus masuk kembali. Perangkat Anda saat ini tidak terdampak.';
  }

  @override
  String get adminDevicesDeletedAll => 'Perangkat telah dihapus';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Sebagian perangkat telah dihapus; $count tidak dapat dihapus.';
  }

  @override
  String get adminDevicesLoadFailed => 'Gagal memuat perangkat';

  @override
  String get adminSearchDevices => 'Cari perangkat';

  @override
  String get adminThisDevice => 'Perangkat Ini';

  @override
  String get adminEditName => 'Edit Nama';

  @override
  String get adminLibrariesLoadFailed => 'Gagal memuat pustaka';

  @override
  String get adminNoLibraries => 'Tidak ada pustaka yang dikonfigurasi';

  @override
  String get adminScanAllLibraries => 'Pindai Semua Pustaka';

  @override
  String get adminAddLibrary => 'Tambah Pustaka';

  @override
  String adminScanFailed(String error) {
    return 'Gagal memulai pemindaian: $error';
  }

  @override
  String get adminRenameLibrary => 'Ubah Nama Pustaka';

  @override
  String get adminNewName => 'Nama baru';

  @override
  String adminLibraryRenamed(String name) {
    return 'Pustaka diubah namanya menjadi \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Gagal mengubah nama: $error';
  }

  @override
  String get adminDeleteLibrary => 'Hapus Pustaka';

  @override
  String adminLibraryDeleted(String name) {
    return 'Pustaka \"$name\" dihapus';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Gagal menghapus pustaka: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Gagal menambahkan path: $error';
  }

  @override
  String get adminRemovePath => 'Hapus Path';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Hapus \"$path\" dari pustaka ini?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Gagal menghapus path: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Gagal memuat pustaka';

  @override
  String get adminNoMediaPaths => 'Tidak ada path media yang dikonfigurasi';

  @override
  String get adminAddPath => 'Tambah Path';

  @override
  String get adminBrowseFilesystem => 'Telusuri sistem file server:';

  @override
  String get adminPreferredMetadataLanguage => 'Bahasa metadata yang dipilih';

  @override
  String get adminMetadataLanguageHint => 'mis. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kode negara metadata';

  @override
  String get adminMetadataCountryHint => 'mis. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Jalur';

  @override
  String get adminLibraryTabOptions => 'Opsi';

  @override
  String get adminLibraryTabDownloaders => 'Pengunduh';

  @override
  String get adminLibMetadataSavers => 'Penyimpan metadata';

  @override
  String get adminLibSubtitleDownloaders => 'Pengunduh subtitle';

  @override
  String get adminLibLyricDownloaders => 'Pengunduh lirik';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Pengunduh metadata: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Pengambil gambar: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Server ini tidak menyediakan pengunduh untuk jenis pustaka ini.';

  @override
  String get adminLibrarySectionGeneral => 'Umum';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Info Tertanam';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitle';

  @override
  String get adminLibrarySectionImages => 'Gambar';

  @override
  String get adminLibrarySectionSeries => 'Serial';

  @override
  String get adminLibrarySectionMusic => 'Musik';

  @override
  String get adminLibrarySectionMovies => 'Film';

  @override
  String get adminLibRealtimeMonitor => 'Aktifkan pemantauan waktu nyata';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Deteksi perubahan berkas dan proses secara otomatis.';

  @override
  String get adminLibEnablePhotos => 'Tampilkan foto';

  @override
  String get adminLibSaveLocalMetadata =>
      'Simpan artwork ke dalam folder media';

  @override
  String get adminLibRefreshInterval => 'Penyegaran metadata otomatis';

  @override
  String get adminLibRefreshNever => 'Tidak pernah';

  @override
  String get adminLibDefault => 'Bawaan';

  @override
  String get adminLibDisplayTitle => 'Tampilan';

  @override
  String get adminLibDisplaySection => 'Tampilan pustaka';

  @override
  String get adminLibFolderView =>
      'Tampilkan tampilan folder untuk folder media biasa';

  @override
  String get adminLibSpecialsInSeasons =>
      'Tampilkan episode spesial di dalam musim saat episode itu ditayangkan';

  @override
  String get adminLibGroupMovies => 'Kelompokkan film ke dalam koleksi';

  @override
  String get adminLibGroupShows => 'Kelompokkan serial ke dalam koleksi';

  @override
  String get adminLibExternalSuggestions =>
      'Tampilkan konten eksternal dalam saran';

  @override
  String get adminLibDateAddedSection => 'Perilaku tanggal ditambahkan';

  @override
  String get adminLibDateAddedLabel => 'Gunakan tanggal ditambahkan dari';

  @override
  String get adminLibDateAddedImport => 'Tanggal dipindai ke dalam pustaka';

  @override
  String get adminLibDateAddedFile => 'Tanggal berkas dibuat';

  @override
  String get adminLibMetadataTitle => 'Metadata dan Gambar';

  @override
  String get adminLibMetadataLangSection => 'Bahasa metadata pilihan';

  @override
  String get adminLibChaptersSection => 'Bab';

  @override
  String get adminLibDummyChapterDuration => 'Durasi bab bawaan (detik)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Durasi bab yang dibuat untuk media yang tidak memilikinya. Setel ke 0 untuk menonaktifkan.';

  @override
  String get adminLibChapterImageResolution => 'Resolusi gambar bab';

  @override
  String get adminLibNfoTitle => 'Pengaturan NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata NFO kompatibel dengan Kodi dan klien serupa. Pengaturan berlaku untuk semua pustaka yang menyimpan metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Pengguna yang data tontonannya disimpan dalam berkas NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Simpan jalur gambar di dalam berkas NFO';

  @override
  String get adminLibPathSubstitution =>
      'Aktifkan substitusi jalur untuk jalur gambar NFO';

  @override
  String get adminLibExtraThumbs =>
      'Salin gambar extrafanart ke dalam folder extrathumbs';

  @override
  String get adminLibNone => 'Tidak ada';

  @override
  String adminLibRefreshDays(int days) {
    return '$days hari';
  }

  @override
  String get adminLibEmbeddedTitles => 'Gunakan judul tertanam';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Gunakan judul tertanam untuk ekstra';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Gunakan informasi episode tertanam';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Izinkan subtitle tertanam';

  @override
  String get adminLibEmbeddedAllowAll => 'Izinkan semua';

  @override
  String get adminLibEmbeddedAllowText => 'Hanya teks';

  @override
  String get adminLibEmbeddedAllowImage => 'Hanya gambar';

  @override
  String get adminLibEmbeddedAllowNone => 'Tidak ada';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Lewati unduhan jika sudah ada subtitle tertanam';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Lewati unduhan jika trek audio sesuai dengan bahasa unduhan';

  @override
  String get adminLibRequirePerfectMatch =>
      'Wajibkan kecocokan subtitle yang sempurna';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Simpan subtitle ke dalam folder media';

  @override
  String get adminLibChapterImageExtraction => 'Ekstrak gambar bab';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Ekstrak gambar bab saat pemindaian pustaka';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktifkan ekstraksi gambar Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Ekstrak gambar Trickplay saat pemindaian pustaka';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Simpan gambar Trickplay ke dalam folder media';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Gabungkan otomatis serial yang tersebar di beberapa folder';

  @override
  String get adminLibSeasonZeroName => 'Nama tampilan musim nol';

  @override
  String get adminLibLufsScan =>
      'Aktifkan pemindaian LUFS untuk normalisasi audio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Utamakan tag artis non-standar';

  @override
  String get adminLibAutoAddToCollection =>
      'Tambahkan film ke koleksi secara otomatis';

  @override
  String get adminLibraryNameRequired => 'Nama pustaka wajib diisi';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Gagal membuat pustaka: $error';
  }

  @override
  String get adminLibraryName => 'Nama Pustaka';

  @override
  String get adminSelectedPaths => 'Path yang Dipilih:';

  @override
  String get adminCreateLibrary => 'Buat Pustaka';

  @override
  String get paths => 'Path:';

  @override
  String get adminDisableUser => 'Nonaktifkan Pengguna';

  @override
  String get adminEnableUser => 'Aktifkan Pengguna';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Nonaktifkan $name? Mereka tidak akan dapat masuk.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Aktifkan $name? Mereka akan dapat masuk lagi.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Pengguna \"$name\" dinonaktifkan';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Pengguna \"$name\" diaktifkan';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Gagal memperbarui kebijakan pengguna: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Gagal memuat pengguna';

  @override
  String get adminSearchUsers => 'Cari pengguna';

  @override
  String get adminEditUser => 'Edit Pengguna';

  @override
  String get adminAddUser => 'Tambah Pengguna';

  @override
  String adminUserCreateFailed(String error) {
    return 'Gagal membuat pengguna: $error';
  }

  @override
  String get adminCreateUser => 'Buat Pengguna';

  @override
  String get adminPasswordOptional => 'Kata sandi (opsional)';

  @override
  String get adminUsernameRequired => 'Nama pengguna tidak boleh kosong';

  @override
  String adminSaveFailed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Kata sandi tidak cocok';

  @override
  String adminFailed(String error) {
    return 'Gagal: $error';
  }

  @override
  String get adminUserLoadFailed => 'Gagal memuat pengguna';

  @override
  String get adminDeleteUser => 'Hapus Pengguna';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administrator memiliki akses penuh ke server. Berikan dengan hati-hati.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Pengguna tersembunyi';

  @override
  String get adminAllowMediaPlayback => 'Izinkan pemutaran media';

  @override
  String get adminAllowAudioTranscoding => 'Izinkan transcoding audio';

  @override
  String get adminAllowVideoTranscoding => 'Izinkan transcoding video';

  @override
  String get adminAllowRemuxing => 'Izinkan remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Paksa transcoding sumber jarak jauh';

  @override
  String get adminAllowContentDownloading => 'Izinkan pengunduhan konten';

  @override
  String get adminAllowPublicSharing => 'Izinkan berbagi publik';

  @override
  String get adminAllowRemoteControl =>
      'Izinkan kendali jarak jauh atas pengguna lain';

  @override
  String get adminAllowSharedDeviceControl =>
      'Izinkan kontrol perangkat bersama';

  @override
  String get adminAllowRemoteAccess => 'Izinkan akses jarak jauh';

  @override
  String get adminLeaveEmptyNoLimit => 'Biarkan kosong untuk tanpa batas';

  @override
  String get adminMaxActiveSessions => 'Maksimum sesi aktif';

  @override
  String get adminAllowLiveTvAccess => 'Izinkan akses TV Langsung';

  @override
  String get adminAllowLiveTvManagement => 'Izinkan pengelolaan TV Langsung';

  @override
  String get adminAllowCollectionManagement => 'Izinkan pengelolaan koleksi';

  @override
  String get adminAllowSubtitleManagement => 'Izinkan pengelolaan subtitle';

  @override
  String get adminAllowLyricManagement => 'Izinkan pengelolaan lirik';

  @override
  String get adminEnableAllLibraryAccess => 'Aktifkan akses ke semua pustaka';

  @override
  String get adminChangePassword => 'Ubah Kata Sandi';

  @override
  String get adminNewPassword => 'Kata Sandi Baru';

  @override
  String get adminConfirmPassword => 'Konfirmasi Kata Sandi';

  @override
  String get adminSetPassword => 'Tetapkan Kata Sandi';

  @override
  String get adminResetPassword => 'Reset Kata Sandi';

  @override
  String get adminPasswordReset => 'Kata sandi direset';

  @override
  String get adminPasswordUpdated => 'Kata sandi diperbarui';

  @override
  String get adminUserSettings => 'Pengaturan Pengguna';

  @override
  String get adminLibraryAccess => 'Akses Pustaka';

  @override
  String get adminEnableAllDevices => 'Aktifkan akses ke semua perangkat';

  @override
  String get adminEnableAllChannels => 'Aktifkan akses ke semua kanal';

  @override
  String get adminParentalControl => 'Kontrol Orang Tua';

  @override
  String get adminMaxParentalRating =>
      'Rating orang tua maksimum yang diizinkan';

  @override
  String get adminMaxParentalRatingHint =>
      'Konten dengan rating lebih tinggi akan disembunyikan dari pengguna ini.';

  @override
  String get adminParentalRatingNone => 'Tidak ada';

  @override
  String get adminBlockUnratedItems =>
      'Blokir item tanpa informasi rating atau dengan rating yang tidak dikenali';

  @override
  String get adminUnratedBook => 'Buku';

  @override
  String get adminUnratedChannelContent => 'Kanal';

  @override
  String get adminUnratedLiveTvChannel => 'TV Langsung';

  @override
  String get adminUnratedMovie => 'Film';

  @override
  String get adminUnratedMusic => 'Musik';

  @override
  String get adminUnratedTrailer => 'Trailer';

  @override
  String get adminUnratedSeries => 'Serial';

  @override
  String get adminAccessSchedules => 'Jadwal Akses';

  @override
  String get adminAccessSchedulesHint =>
      'Izinkan akses hanya pada waktu terjadwal di bawah ini. Akses diizinkan sepanjang hari jika tidak ada jadwal yang disetel.';

  @override
  String get adminAddSchedule => 'Tambah Jadwal';

  @override
  String get adminScheduleDay => 'Hari';

  @override
  String get adminScheduleStart => 'Mulai';

  @override
  String get adminScheduleEnd => 'Selesai';

  @override
  String get adminDayEveryday => 'Setiap hari';

  @override
  String get adminDayWeekday => 'Hari kerja';

  @override
  String get adminDayWeekend => 'Akhir pekan';

  @override
  String get adminDaySunday => 'Minggu';

  @override
  String get adminDayMonday => 'Senin';

  @override
  String get adminDayTuesday => 'Selasa';

  @override
  String get adminDayWednesday => 'Rabu';

  @override
  String get adminDayThursday => 'Kamis';

  @override
  String get adminDayFriday => 'Jumat';

  @override
  String get adminDaySaturday => 'Sabtu';

  @override
  String get adminAllowedTags => 'Tag yang diizinkan';

  @override
  String get adminAllowedTagsHint =>
      'Hanya konten dengan tag ini yang ditampilkan. Kosongkan untuk mengizinkan semua.';

  @override
  String get adminBlockedTags => 'Tag yang diblokir';

  @override
  String get adminBlockedTagsHint =>
      'Konten dengan tag ini disembunyikan dari pengguna ini.';

  @override
  String get adminAddTag => 'Tambah tag';

  @override
  String get adminAuthProvider => 'Penyedia autentikasi';

  @override
  String get adminPasswordResetProvider => 'Penyedia reset kata sandi';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Jumlah maksimum percobaan masuk yang gagal sebelum penguncian';

  @override
  String get adminLoginAttemptsHint =>
      'Setel ke 0 untuk nilai bawaan, atau -1 untuk menonaktifkan penguncian.';

  @override
  String get adminSyncPlayAccess => 'Akses SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Izinkan membuat dan bergabung ke grup';

  @override
  String get adminSyncPlayJoin => 'Izinkan bergabung ke grup';

  @override
  String get adminSyncPlayNone => 'Tanpa akses';

  @override
  String get adminContentDeletionFolders => 'Izinkan penghapusan konten dari';

  @override
  String get adminResetPasswordWarning =>
      'Ini akan menghapus kata sandi. Pengguna akan dapat masuk tanpa kata sandi.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server mengembalikan HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Apakah Anda yakin ingin menghapus $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Pengguna \"$name\" dihapus';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Gagal menghapus pengguna: $error';
  }

  @override
  String get adminCreateApiKey => 'Buat Kunci API';

  @override
  String get adminAppName => 'Nama aplikasi';

  @override
  String get adminApiKeyCreated => 'Kunci API Dibuat';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Kunci berhasil dibuat. Server tidak mengembalikan token. Periksa kunci API server.';

  @override
  String get adminKeyCopied => 'Kunci disalin ke clipboard';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Gagal membuat kunci: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Token kunci tidak ada dalam respons server';

  @override
  String get adminRevokeApiKey => 'Cabut Kunci API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Cabut kunci untuk $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Kunci API dicabut';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Gagal mencabut kunci: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Gagal memuat kunci API';

  @override
  String get adminApiKeysTitle => 'Kunci API';

  @override
  String get adminCreateKey => 'Buat Kunci';

  @override
  String get adminNoApiKeys => 'Tidak ada kunci API yang ditemukan';

  @override
  String get adminUnknownApp => 'Aplikasi Tidak Diketahui';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\nDibuat: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Buat Cadangan';

  @override
  String get adminBackupDatabase => 'Basis Data';

  @override
  String get adminBackupDatabaseAlways => 'Selalu disertakan';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Subtitle';

  @override
  String get adminBackupTrickplay => 'Gambar Trickplay';

  @override
  String get adminCreatingBackup => 'Membuat cadangan...';

  @override
  String get adminBackupCreated => 'Cadangan berhasil dibuat';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Gagal membuat cadangan: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Path cadangan tidak ada dalam respons server';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Gagal memuat manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Konfirmasi Pemulihan';

  @override
  String get adminRestoringBackup => 'Memulihkan cadangan...';

  @override
  String adminRestoreFailed(String error) {
    return 'Gagal memulihkan cadangan: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Gagal memuat cadangan';

  @override
  String get adminCreateBackup => 'Buat Cadangan';

  @override
  String get adminNoBackups => 'Tidak ada cadangan yang ditemukan';

  @override
  String get adminViewDetails => 'Lihat Detail';

  @override
  String get restore => 'Pulihkan';

  @override
  String get adminLogsLoadFailed => 'Gagal memuat log server';

  @override
  String get adminNoLogFiles => 'Tidak ada file log yang ditemukan';

  @override
  String get adminLogCopied => 'Log disalin ke clipboard';

  @override
  String get adminSaveLogFile => 'Simpan file log';

  @override
  String adminSavedTo(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Gagal menyimpan file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Gagal memuat $fileName';
  }

  @override
  String get adminSearchInLog => 'Cari di log';

  @override
  String get adminNoMatchingLines => 'Tidak ada baris yang cocok';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Gagal memuat tugas: $error';
  }

  @override
  String get adminNoScheduledTasks =>
      'Tidak ada tugas terjadwal yang ditemukan';

  @override
  String get adminNoTasksMatchFilter =>
      'Tidak ada tugas yang cocok dengan filter saat ini';

  @override
  String adminTaskStartFailed(String error) {
    return 'Gagal memulai tugas: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Gagal menghentikan tugas: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Gagal memuat tugas: $error';
  }

  @override
  String get adminRunNow => 'Jalankan Sekarang';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Gagal menghapus pemicu: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Gagal menambahkan pemicu: $error';
  }

  @override
  String get adminLastExecution => 'Eksekusi Terakhir';

  @override
  String get adminTriggers => 'Pemicu';

  @override
  String get adminAddTrigger => 'Tambah Pemicu';

  @override
  String get adminNoTriggers => 'Tidak ada pemicu yang dikonfigurasi';

  @override
  String get adminTriggerType => 'Tipe Pemicu';

  @override
  String get adminNoLimit => 'Tanpa batas';

  @override
  String adminHours(String hours) {
    return '$hours jam';
  }

  @override
  String get adminDayOfWeek => 'Hari dalam seminggu';

  @override
  String get adminSearchPlugins => 'Cari plugin...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Gagal mengaktifkan/nonaktifkan plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Copot Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Apakah Anda yakin ingin mencopot \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Gagal mencopot plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Gagal menginstal paket: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Gagal menginstal pembaruan: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Gagal memuat plugin: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Tidak ada plugin yang cocok dengan pencarian Anda';

  @override
  String get adminNoPluginsInstalled => 'Tidak ada plugin yang terinstal';

  @override
  String adminInstallUpdate(String version) {
    return 'Instal pembaruan (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Gagal memuat katalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Tidak ada paket yang cocok dengan pencarian Anda';

  @override
  String get adminNoPackagesAvailable => 'Tidak ada paket yang tersedia';

  @override
  String get adminExperimentalIntegration => 'Integrasi Eksperimental';

  @override
  String get adminExperimentalWarning =>
      'Integrasi pengaturan plugin masih bersifat eksperimental. Beberapa halaman pengaturan mungkin tidak dirender dengan benar.';

  @override
  String get continueAction => 'Lanjutkan';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" akan dihapus setelah server dimulai ulang';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Gagal mencopot: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Memperbarui \"$name\" ke v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Gagal memuat plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin tidak ditemukan';

  @override
  String adminPluginVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get adminEnablePlugin => 'Aktifkan Plugin';

  @override
  String get adminPluginSettingsPage => 'Halaman pengaturan plugin';

  @override
  String get adminRevisionHistory => 'Riwayat Revisi';

  @override
  String get adminNoChangelog => 'Tidak ada changelog yang tersedia.';

  @override
  String get adminRemoveRepository => 'Hapus Repositori';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Gagal menyimpan repositori: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Gagal memuat repositori: $error';
  }

  @override
  String get adminRepositoryNameHint => 'mis. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL Repositori';

  @override
  String get adminAddEntry => 'Tambah entri';

  @override
  String get adminInvalidUrl => 'URL tidak valid';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Tidak dapat memuat pengaturan plugin: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Tidak dapat membuka $uri';
  }

  @override
  String get adminOpenInBrowser => 'Buka di Browser';

  @override
  String get adminOpenExternally => 'Buka secara eksternal';

  @override
  String get adminGeneralSettings => 'Pengaturan Umum';

  @override
  String get adminServerName => 'Nama server';

  @override
  String get adminPreferredMetadataCountry => 'Negara metadata yang dipilih';

  @override
  String get adminCachePath => 'Path cache';

  @override
  String get adminMetadataPath => 'Path metadata';

  @override
  String get adminLibraryScanConcurrency => 'Konkruensi pemindaian pustaka';

  @override
  String get adminParallelImageEncodingLimit => 'Batas encoding gambar paralel';

  @override
  String get adminSlowResponseThreshold => 'Ambang respons lambat (ms)';

  @override
  String get adminBrandingLoadFailed => 'Gagal memuat pengaturan branding';

  @override
  String get adminLoginDisclaimer => 'Disclaimer login';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML ditampilkan di bawah formulir login';

  @override
  String get adminCustomCss => 'CSS Kustom';

  @override
  String get adminCustomCssHint => 'CSS kustom diterapkan ke antarmuka web';

  @override
  String get adminEnableSplashScreen => 'Aktifkan splash screen';

  @override
  String get adminStreamingLoadFailed => 'Gagal memuat pengaturan streaming';

  @override
  String get adminStreamingDescription =>
      'Tetapkan batas bitrate streaming global untuk koneksi jarak jauh.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Batas bitrate klien jarak jauh (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Biarkan kosong atau 0 untuk tanpa batas';

  @override
  String get adminPlaybackLoadFailed => 'Gagal memuat pengaturan pemutaran';

  @override
  String get adminHardwareAcceleration => 'Akselerasi perangkat keras';

  @override
  String get adminVaapiDevice => 'Perangkat VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Aktifkan encoding perangkat keras';

  @override
  String get adminEnableHardwareDecoding =>
      'Aktifkan decoding perangkat keras untuk:';

  @override
  String get adminEncodingThreads => 'Thread encoding';

  @override
  String get adminAutomatic => '0 = otomatis';

  @override
  String get adminTranscodingTempPath => 'Path sementara transcoding';

  @override
  String get adminEnableFallbackFont => 'Aktifkan font fallback';

  @override
  String get adminFallbackFontPath => 'Path font fallback';

  @override
  String get adminAllowSegmentDeletion => 'Izinkan penghapusan segmen';

  @override
  String get adminSegmentKeepSeconds => 'Durasi simpan segmen (detik)';

  @override
  String get adminThrottleBuffering => 'Batasi buffering';

  @override
  String get adminTrickplayLoadFailed => 'Gagal memuat pengaturan trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Aktifkan akselerasi perangkat keras';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktifkan ekstraksi key frame saja';

  @override
  String get adminKeyFrameSubtitle =>
      'Lebih cepat tetapi akurasinya lebih rendah';

  @override
  String get adminScanBehavior => 'Perilaku pemindaian';

  @override
  String get adminProcessPriority => 'Prioritas proses';

  @override
  String get adminImageSettings => 'Pengaturan Gambar';

  @override
  String get adminIntervalMs => 'Interval (md)';

  @override
  String get adminCaptureFrameSubtitle => 'Seberapa sering mengambil frame';

  @override
  String get adminWidthResolutions => 'Resolusi lebar';

  @override
  String get adminTileWidth => 'Lebar tile';

  @override
  String get adminTileHeight => 'Tinggi tile';

  @override
  String get adminQualitySubtitle =>
      'Nilai lebih rendah = kualitas lebih baik, file lebih besar';

  @override
  String get adminProcessThreads => 'Thread proses';

  @override
  String get adminResumeLoadFailed => 'Gagal memuat pengaturan resume';

  @override
  String get adminResumeDescription =>
      'Atur kapan konten harus ditandai sebagai diputar sebagian atau diputar penuh.';

  @override
  String get adminMinResumePercentage => 'Persentase minimum resume';

  @override
  String get adminMinResumeSubtitle =>
      'Konten harus diputar melewati persentase ini untuk menyimpan progres';

  @override
  String get adminMaxResumePercentage => 'Persentase maksimum resume';

  @override
  String get adminMaxResumeSubtitle =>
      'Konten dianggap selesai diputar setelah persentase ini';

  @override
  String get adminMinResumeDuration => 'Durasi minimum resume (detik)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Item yang lebih pendek dari ini tidak dapat dilanjutkan';

  @override
  String get adminMinAudiobookResume => 'Persentase minimum resume audiobook';

  @override
  String get adminMaxAudiobookResume => 'Persentase maksimum resume audiobook';

  @override
  String get adminNetworkingLoadFailed => 'Gagal memuat pengaturan jaringan';

  @override
  String get adminNetworkingWarning =>
      'Perubahan pada pengaturan jaringan mungkin memerlukan restart server.';

  @override
  String get adminEnableRemoteAccess => 'Aktifkan akses jarak jauh';

  @override
  String get ports => 'Port';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Port HTTPS publik';

  @override
  String get adminBaseUrl => 'URL dasar';

  @override
  String get adminBaseUrlHint => 'mis. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktifkan HTTPS';

  @override
  String get adminLocalNetwork => 'Jaringan Lokal';

  @override
  String get adminLocalNetworkAddresses => 'Alamat jaringan lokal';

  @override
  String get adminKnownProxies => 'Proxy yang dikenal';

  @override
  String get adminRemoteIpFilter => 'Filter IP Jarak Jauh';

  @override
  String get adminRemoteIpFilterEntries => 'Filter IP jarak jauh';

  @override
  String get adminCertificatePath => 'Path sertifikat';

  @override
  String get whitelist => 'Daftar putih';

  @override
  String get blacklist => 'Daftar hitam';

  @override
  String get notSet => 'Tidak diatur';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Gagal memuat metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Segarkan Metadata';

  @override
  String get recursive => 'Rekursif';

  @override
  String get adminReplaceAllMetadata => 'Ganti semua metadata';

  @override
  String get adminMetadataRefreshRequested => 'Penyegaran metadata diminta';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Gagal menyegarkan metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Tidak ditemukan kecocokan jarak jauh';

  @override
  String get adminRemoteResults => 'Hasil Jarak Jauh';

  @override
  String get adminRemoteMetadataApplied => 'Metadata jarak jauh diterapkan';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Pencarian jarak jauh gagal: $error';
  }

  @override
  String get adminUpdateContentType => 'Perbarui Tipe Konten';

  @override
  String get adminContentType => 'Tipe konten';

  @override
  String get adminContentTypeUpdated => 'Tipe konten diperbarui';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Gagal memperbarui tipe konten: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'Gagal memuat editor metadata';

  @override
  String get adminNoPeopleEntries => 'Tidak ada entri orang';

  @override
  String get adminNoExternalIds => 'Tidak ada ID eksternal yang tersedia';

  @override
  String adminImageUpdated(String imageType) {
    return 'Gambar $imageType diperbarui';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Gagal mengunduh gambar: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Format gambar tidak didukung';

  @override
  String get adminImageReadFailed => 'Gagal membaca gambar yang dipilih';

  @override
  String adminImageUploaded(String imageType) {
    return 'Gambar $imageType diunggah';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Gagal mengunggah gambar: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Hapus gambar $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Gambar $imageType dihapus';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Gagal menghapus gambar: $error';
  }

  @override
  String get adminAllProviders => 'Semua penyedia';

  @override
  String get adminNoRemoteImages =>
      'Tidak ada gambar jarak jauh yang ditemukan';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Penemuan tuner gagal: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Berkas atau URL';

  @override
  String get adminTunerIpAddress => 'Alamat IP tuner';

  @override
  String get adminTunerFriendlyName => 'Nama ramah';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Batas koneksi bersamaan';

  @override
  String get adminTunerCountHelp =>
      'Jumlah maksimum stream yang diizinkan tuner secara bersamaan. Setel ke 0 untuk tanpa batas.';

  @override
  String get adminTunerFallbackBitrate => 'Bitrate streaming maksimum cadangan';

  @override
  String get adminTunerImportFavoritesOnly => 'Impor hanya kanal favorit';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Izinkan transcoding perangkat keras';

  @override
  String get adminTunerAllowFmp4 => 'Izinkan kontainer transcoding fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Izinkan berbagi stream';

  @override
  String get adminTunerEnableStreamLooping => 'Aktifkan pengulangan stream';

  @override
  String get adminTunerIgnoreDts => 'Abaikan DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Baca masukan pada frame rate asli';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Berkas atau URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefiks film';

  @override
  String get adminXmltvMovieCategories => 'Kategori film';

  @override
  String get adminXmltvCategoriesHelp =>
      'Pisahkan beberapa kategori dengan garis vertikal.';

  @override
  String get adminXmltvKidsCategories => 'Kategori anak';

  @override
  String get adminXmltvNewsCategories => 'Kategori berita';

  @override
  String get adminXmltvSportsCategories => 'Kategori olahraga';

  @override
  String get adminSdUsername => 'Nama pengguna';

  @override
  String get adminSdPassword => 'Kata sandi';

  @override
  String get adminSdCountry => 'Negara';

  @override
  String get adminSdCountrySelect => 'Pilih negara';

  @override
  String get adminSdPostalCode => 'Kode pos';

  @override
  String get adminEnableAllTuners => 'Aktifkan semua tuner';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Gagal menghapus tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Gagal menghapus penyedia: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Path rekaman serial';

  @override
  String get adminMovieRecordingPath => 'Jalur rekaman film';

  @override
  String get adminGuideDaysAuto => 'Otomatis';

  @override
  String get adminRecordingPostProcessor => 'Jalur aplikasi pascaproses';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumen pascaproses';

  @override
  String get adminSaveRecordingNfo => 'Simpan metadata NFO rekaman';

  @override
  String get adminSaveRecordingImages => 'Simpan gambar rekaman';

  @override
  String get adminLiveTvSectionPaths => 'Jalur rekaman';

  @override
  String get adminLiveTvSectionPostProcessing => 'Pascaproses';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Gagal menyimpan pengaturan: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Gagal memuat administrasi TV Langsung';

  @override
  String get adminTunerDevices => 'Perangkat Tuner';

  @override
  String get adminNoTunerHosts => 'Tidak ada host tuner yang dikonfigurasi';

  @override
  String get adminGuideProviders => 'Penyedia Panduan';

  @override
  String get adminGuideRefreshStarted => 'Penyegaran data panduan dimulai';

  @override
  String get adminGuideRefreshUnavailable =>
      'Tugas penyegaran panduan tidak tersedia di server ini.';

  @override
  String get adminNoListingProviders =>
      'Tidak ada penyedia listing yang dikonfigurasi';

  @override
  String get adminSettingsSaved => 'Pengaturan disimpan';

  @override
  String get adminBackupsNotAvailable =>
      'Cadangan tidak tersedia pada build server ini.';

  @override
  String get adminRestoreWarning1 =>
      'Pemulihan akan mengganti SEMUA data server saat ini dengan data cadangan.';

  @override
  String get adminRestoreWarning2 =>
      'Pengaturan server, pengguna, dan data pustaka saat ini akan ditimpa.';

  @override
  String get adminRestoreWarning3 =>
      'Server akan dimulai ulang setelah pemulihan.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Pulihkan cadangan $name sekarang?';
  }

  @override
  String get adminBackupsTitle => 'Cadangan';

  @override
  String get adminUnknownDate => 'Tanggal tidak diketahui';

  @override
  String get adminUnnamedBackup => 'Cadangan Tanpa Nama';

  @override
  String get adminApply => 'Terapkan';

  @override
  String get adminLogsTitle => 'Log Server';

  @override
  String get adminLogsNewestFirst => 'Terbaru Dulu';

  @override
  String get adminLogsOldestFirst => 'Terlama Dulu';

  @override
  String get adminLogsJustNow => 'Baru saja';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes m lalu';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours jam lalu';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days h lalu';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Gagal memuat $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count kecocokan';
  }

  @override
  String get adminLogViewerNoMatches => 'Tidak ada baris yang cocok';

  @override
  String get adminMetadataEditorTitle => 'Editor Metadata';

  @override
  String get adminMetadataIdentify => 'Identifikasi';

  @override
  String get adminMetadataType => 'Tipe';

  @override
  String get adminMetadataDetails => 'Detail';

  @override
  String get adminMetadataExternalIds => 'ID Eksternal';

  @override
  String get adminMetadataImages => 'Gambar';

  @override
  String get adminMetadataFieldTitle => 'Judul';

  @override
  String get adminMetadataFieldSortTitle => 'Judul urut';

  @override
  String get adminMetadataFieldOriginalTitle => 'Judul asli';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Tanggal tayang perdana (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Tanggal berakhir (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Tahun produksi';

  @override
  String get adminMetadataFieldOfficialRating => 'Rating resmi';

  @override
  String get adminMetadataFieldCommunityRating => 'Rating komunitas';

  @override
  String get adminMetadataFieldCriticRating => 'Rating kritikus';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Ikhtisar';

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
  String get adminMetadataPersonKindAuthor => 'Penulis';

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
  String get adminMetadataLockFieldName => 'Nama';

  @override
  String get adminMetadataLockFieldOverview => 'Ikhtisar';

  @override
  String get adminMetadataLockFieldGenres => 'Genre';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Orang';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Durasi';

  @override
  String get adminMetadataLockFieldStudios => 'Studio';

  @override
  String get adminMetadataLockFieldTags => 'Tag';

  @override
  String get adminMetadataGenres => 'Genre';

  @override
  String get adminMetadataTags => 'Tag';

  @override
  String get adminMetadataStudios => 'Studio';

  @override
  String get adminMetadataPeople => 'Orang';

  @override
  String get adminMetadataAddGenre => 'Tambah genre';

  @override
  String get adminMetadataAddTag => 'Tambah tag';

  @override
  String get adminMetadataAddStudio => 'Tambah studio';

  @override
  String get adminMetadataAddPerson => 'Tambah Orang';

  @override
  String get adminMetadataEditPerson => 'Edit Orang';

  @override
  String get adminMetadataRole => 'Peran';

  @override
  String get adminMetadataImagePrimary => 'Utama';

  @override
  String get adminMetadataImageBackdrop => 'Backdrop';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Thumb';

  @override
  String get adminMetadataProvider => 'Penyedia';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Gambar $imageType diperbarui';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Gambar $imageType diunggah';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Gambar $imageType dihapus';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Gagal mengunduh gambar: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Gagal membaca gambar yang dipilih';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Gagal mengunggah gambar: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Hapus gambar $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ini akan menghapus gambar saat ini dari item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Gagal menghapus gambar: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Pilih gambar $imageType';
  }

  @override
  String get adminMetadataUpload => 'Unggah';

  @override
  String get adminMetadataUpdate => 'Perbarui';

  @override
  String get adminMetadataRemoteImage => 'Gambar jarak jauh';

  @override
  String get adminPluginsInstalled => 'Terinstal';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktif';

  @override
  String get adminPluginsRestart => 'Mulai Ulang';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Tidak ada plugin yang cocok dengan pencarian Anda';

  @override
  String get adminPluginsNoneInstalled => 'Tidak ada plugin yang terinstal';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Pembaruan tersedia: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Pembaruan tersedia';

  @override
  String get adminPluginsPendingRemoval =>
      'Menunggu penghapusan setelah restart';

  @override
  String get adminPluginsChangesPending => 'Perubahan menunggu restart';

  @override
  String get adminPluginsEnable => 'Aktifkan';

  @override
  String get adminPluginsDisable => 'Nonaktifkan';

  @override
  String get adminPluginsInstallUpdate => 'Instal pembaruan';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instal pembaruan (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Tidak ada paket yang cocok dengan pencarian Anda';

  @override
  String get adminPluginsCatalogEmpty => 'Tidak ada paket yang tersedia';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" sedang diinstal...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integrasi Eksperimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrasi pengaturan plugin masih bersifat eksperimental. Beberapa field atau tata letak mungkin belum dirender dengan benar.';

  @override
  String get adminPluginDetailToggle404 =>
      'Gagal mengaktifkan/nonaktifkan plugin. Server tidak dapat menemukan versi plugin ini. Coba segarkan plugin, lalu coba lagi.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Gagal mengaktifkan/nonaktifkan plugin. Silakan periksa log server untuk detailnya.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Pengaturan $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detail';

  @override
  String get adminPluginDetailDeveloper => 'Pengembang';

  @override
  String get adminPluginDetailRepository => 'Repositori';

  @override
  String get adminPluginDetailBundled => 'Bundel';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktifkan Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Restart server diperlukan agar perubahan berlaku.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Plugin ini akan dihapus setelah restart server.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Plugin ini mengalami malfungsi dan mungkin tidak berfungsi dengan benar.';

  @override
  String get adminPluginDetailNotSupported =>
      'Plugin ini tidak didukung oleh versi server saat ini.';

  @override
  String get adminPluginDetailSuperseded =>
      'Plugin ini telah digantikan oleh versi yang lebih baru.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Gagal memuat repositori: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Hapus Repositori';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Hapus';

  @override
  String adminReposSaveFailed(String error) {
    return 'Gagal menyimpan repositori: $error';
  }

  @override
  String get adminReposEmpty => 'Tidak ada repositori yang dikonfigurasi';

  @override
  String get adminReposEmptySubtitle =>
      'Tambahkan repositori untuk menelusuri plugin yang tersedia';

  @override
  String get adminReposUnnamed => '(tanpa nama)';

  @override
  String get adminReposEditTitle => 'Edit Repositori';

  @override
  String get adminReposAddTitle => 'Tambah Repositori';

  @override
  String get adminReposUrl => 'URL Repositori';

  @override
  String get adminReposNameHint => 'mis. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL tidak valid';

  @override
  String get adminGeneralSettingsTitle => 'Pengaturan Umum';

  @override
  String get adminGeneralMetadataLanguage => 'Bahasa metadata yang dipilih';

  @override
  String get adminGeneralMetadataLanguageHint => 'mis. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Negara metadata yang dipilih';

  @override
  String get adminGeneralMetadataCountryHint => 'mis. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Konkruensi pemindaian pustaka';

  @override
  String get adminGeneralImageEncodingLimit => 'Batas encoding gambar paralel';

  @override
  String get adminUnknownError => 'Kesalahan tidak diketahui';

  @override
  String get adminBrowse => 'Telusuri';

  @override
  String get adminCloseBrowser => 'Tutup browser';

  @override
  String get adminNetworkingTitle => 'Jaringan';

  @override
  String get adminNetworkingRestartWarning =>
      'Perubahan pada pengaturan jaringan mungkin memerlukan restart server.';

  @override
  String get adminNetworkingEnableHttps => 'Aktifkan HTTPS';

  @override
  String get adminNetworkingAddressHint => 'mis. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxy yang dikenal';

  @override
  String get adminNetworkingProxyHint => 'mis. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Daftar putih';

  @override
  String get adminNetworkingBlacklist => 'Daftar hitam';

  @override
  String get adminNetworkingAddEntry => 'Tambah entri';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Disclaimer login';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML ditampilkan di bawah formulir login';

  @override
  String get adminBrandingCustomCss => 'CSS Kustom';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS kustom diterapkan ke antarmuka web';

  @override
  String get adminBrandingEnableSplash => 'Aktifkan splash screen';

  @override
  String get adminBrandingSplashUpload => 'Unggah gambar';

  @override
  String get adminBrandingSplashUploaded => 'Splashscreen diperbarui';

  @override
  String get adminBrandingSplashUploadFailed => 'Gagal mengunggah splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Splashscreen dihapus';

  @override
  String get adminBrandingNoSplash => 'Tidak ada splashscreen kustom';

  @override
  String get adminPlaybackHwAccel => 'Akselerasi Perangkat Keras';

  @override
  String get adminPlaybackHwAccelLabel => 'Akselerasi perangkat keras';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Aktifkan encoding perangkat keras';

  @override
  String get adminPlaybackQsvDevice => 'Perangkat QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Aktifkan dekoder NVDEC yang disempurnakan';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Utamakan dekoder perangkat keras asli sistem';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dekoding HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dekoding VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Dekoding HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Dekoding HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Encoding perangkat keras';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Izinkan encoding HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Izinkan encoding AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktifkan encoder Intel H.264 berdaya rendah';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktifkan encoder Intel HEVC berdaya rendah';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktifkan tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktifkan tone mapping VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktifkan tone mapping VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritme tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Mode tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Rentang tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturasi tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Puncak tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Kecerahan tone mapping VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'Kontras tone mapping VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Preset encoder';

  @override
  String get adminPlaybackH264Crf => 'CRF encoding H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF encoding H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metode deinterlace';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Gandakan frame rate saat deinterlace';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktifkan encoding audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Penguatan downmix audio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme downmix stereo';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Ukuran maksimum antrean muxing';

  @override
  String get adminPlaybackAutoOption => 'Otomatis';

  @override
  String get adminPlaybackEncoding => 'Encoding';

  @override
  String get adminPlaybackEncodingThreads => 'Thread encoding';

  @override
  String get adminPlaybackFallbackFont => 'Aktifkan font fallback';

  @override
  String get adminPlaybackFallbackFontPath => 'Path font fallback';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiobook';

  @override
  String get adminStreamingBitrateLimit =>
      'Batas bitrate klien jarak jauh (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Biarkan kosong atau 0 untuk tanpa batas';

  @override
  String get adminTrickplayHwAccel => 'Aktifkan akselerasi perangkat keras';

  @override
  String get adminTrickplayHwEncoding => 'Aktifkan encoding perangkat keras';

  @override
  String get adminTrickplayKeyFrameOnly => 'Aktifkan ekstraksi key frame saja';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Lebih cepat tetapi akurasinya lebih rendah';

  @override
  String get adminTrickplayNonBlocking => 'Non-Blokir';

  @override
  String get adminTrickplayBlocking => 'Blokir';

  @override
  String get adminTrickplayPriorityHigh => 'Tinggi';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Di Atas Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Di Bawah Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Saat menganggur';

  @override
  String get adminTrickplayImageSettings => 'Pengaturan Gambar';

  @override
  String get adminTrickplayInterval => 'Interval (md)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Seberapa sering mengambil frame';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Lebar piksel dipisahkan koma (mis. 320)';

  @override
  String get adminTrickplayQuality => 'Kualitas';

  @override
  String get adminTrickplayQScale => 'Skala kualitas';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nilai lebih rendah = kualitas lebih baik, file lebih besar';

  @override
  String get adminTrickplayJpegQuality => 'Kualitas JPEG';

  @override
  String get adminTrickplayProcessing => 'Pemrosesan';

  @override
  String get adminTasksEmpty => 'Tidak ada tugas terjadwal yang ditemukan';

  @override
  String get adminTasksNoFilterMatch =>
      'Tidak ada tugas yang cocok dengan filter saat ini';

  @override
  String get adminTaskCancelling => 'Membatalkan...';

  @override
  String get adminTaskRunning => 'Sedang berjalan...';

  @override
  String get adminTaskNeverRun => 'Tidak pernah dijalankan';

  @override
  String get adminTaskStop => 'Hentikan';

  @override
  String get adminRunningTasks => 'Tugas Berjalan';

  @override
  String get adminTaskRun => 'Jalankan';

  @override
  String get adminTaskDetailLastExecution => 'Eksekusi Terakhir';

  @override
  String get adminTaskDetailStarted => 'Dimulai';

  @override
  String get adminTaskDetailEnded => 'Berakhir';

  @override
  String get adminTaskDetailDuration => 'Durasi';

  @override
  String get adminTaskDetailErrorLabel => 'Kesalahan:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Setiap hari pada $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Setiap $day pada $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Saat aplikasi dimulai';

  @override
  String get adminTaskTriggerTypeDaily => 'Harian';

  @override
  String get adminTaskTriggerTypeWeekly => 'Mingguan';

  @override
  String get adminTaskTriggerTypeInterval => 'Pada interval tertentu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Setiap jam';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
      one: '1 jam',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Waktu';

  @override
  String get adminActivityJustNow => 'Baru saja';

  @override
  String get adminActivityLastHour => 'Satu jam terakhir';

  @override
  String get adminActivityToday => 'Hari ini';

  @override
  String get adminActivityYesterday => 'Kemarin';

  @override
  String get adminActivityOlder => 'Lebih lama';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days h lalu';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours jam lalu';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes m lalu';
  }

  @override
  String get adminActivityNow => 'sekarang';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours jam';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days h';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurasikan pembuatan gambar trickplay untuk thumbnail pratinjau saat seek.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Port HTTPS publik';

  @override
  String get adminNetworkingBaseUrl => 'URL dasar';

  @override
  String get adminNetworkingBaseUrlHint => 'mis. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Port HTTP publik';

  @override
  String get adminNetworkingRequireHttps => 'Wajibkan HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Alihkan semua permintaan jarak jauh ke HTTPS. Tidak berpengaruh jika server tidak memiliki sertifikat yang valid.';

  @override
  String get adminNetworkingCertPassword => 'Kata sandi sertifikat';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktifkan IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktifkan IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Jaringan LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filter IP jarak jauh';

  @override
  String get adminPlaybackVaapiDevice => 'Perangkat VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = otomatis';

  @override
  String get adminPlaybackTranscodeTempPath => 'Path sementara transcoding';

  @override
  String get adminPlaybackSegmentDeletion => 'Izinkan penghapusan segmen';

  @override
  String get adminPlaybackSegmentKeep => 'Durasi simpan segmen (detik)';

  @override
  String get adminPlaybackThrottleBuffering => 'Batasi buffering';

  @override
  String get adminPlaybackThrottleDelay => 'Jeda pembatasan (detik)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Izinkan ekstraksi subtitle secara langsung';

  @override
  String get adminResumeMinPct => 'Persentase minimum resume';

  @override
  String get adminResumeMinPctSubtitle =>
      'Konten harus diputar melewati persentase ini untuk menyimpan progres';

  @override
  String get adminResumeMaxPct => 'Persentase maksimum resume';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Konten dianggap selesai diputar setelah persentase ini';

  @override
  String get adminResumeMinDuration => 'Durasi minimum resume (detik)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Item yang lebih pendek dari ini tidak dapat dilanjutkan';

  @override
  String get adminTrickplayScanBehavior => 'Perilaku pemindaian';

  @override
  String get adminTrickplayProcessPriority => 'Prioritas proses';

  @override
  String get adminTrickplayTileWidth => 'Lebar tile';

  @override
  String get adminTrickplayTileHeight => 'Tinggi tile';

  @override
  String get adminTrickplayProcessThreads => 'Thread proses';

  @override
  String get adminTrickplayWidthResolutions => 'Resolusi lebar';

  @override
  String get adminMetadataDefault => 'Bawaan';

  @override
  String get adminMetadataContentTypeUpdated => 'Tipe konten diperbarui';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Gagal memperbarui tipe konten: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Ambang respons lambat (md)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktifkan peringatan respons lambat';

  @override
  String get adminGeneralQuickConnect => 'Aktifkan Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Jalur';

  @override
  String get adminGeneralSectionPerformance => 'Performa';

  @override
  String get adminGeneralCachePath => 'Path cache';

  @override
  String get adminGeneralMetadataPath => 'Path metadata';

  @override
  String get adminGeneralServerName => 'Nama server';

  @override
  String get adminGeneralDisplayLanguage => 'Bahasa tampilan pilihan';

  @override
  String get adminSettingsLoadFailed => 'Gagal memuat pengaturan';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Gagal memperbarui pemetaan: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Batas waktu: $duration';
  }

  @override
  String get folders => 'Folder';

  @override
  String get libraries => 'Pustaka';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay dinonaktifkan';

  @override
  String get syncPlayDisabledMessage =>
      'Aktifkan SyncPlay di Pengaturan untuk menggunakan pemutaran tersinkronisasi.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server tidak didukung';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay memerlukan server Jellyfin. Server saat ini tidak mendukungnya.';

  @override
  String get syncPlayGroupFallbackName => 'Grup SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'grup SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# peserta',
      one: '# peserta',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Abaikan tunggu';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Jangan menahan grup saat perangkat ini melakukan buffering';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Lanjutkan secara lokal tanpa menunggu anggota yang lambat';

  @override
  String get syncPlayRepeat => 'Ulangi';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Satu';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Diacak';

  @override
  String get syncPlayShuffleModeSorted => 'Diurutkan';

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
      'Sinkronkan antrean pemutaran saat ini';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Ganti antrean grup dengan yang sedang diputar secara lokal';

  @override
  String get syncPlayLeaveGroup => 'Keluar dari grup';

  @override
  String get syncPlayGroupQueue => 'Antrean grup';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Putar sekarang';

  @override
  String get syncPlayCreateNewGroup => 'Buat grup baru';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Nama grup';

  @override
  String get syncPlayDefaultGroupName => 'Grup SyncPlay Saya';

  @override
  String get syncPlayCreateGroup => 'Buat grup';

  @override
  String get syncPlayAvailableGroups => 'Grup yang tersedia';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Tidak ada grup yang tersedia';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Gabung ke grup SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Bergabung ke grup SyncPlay dapat mengganti antrean pemutaran Anda saat ini. Lanjutkan?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Gabung';

  @override
  String get syncPlayStateIdle => 'Diam';

  @override
  String get syncPlayStateWaiting => 'Menunggu';

  @override
  String get syncPlayStatePaused => 'Dijeda';

  @override
  String get syncPlayStatePlaying => 'Memutar';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName bergabung ke grup SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName keluar dari grup SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Akses SyncPlay ditolak';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Anda tidak memiliki akses ke satu atau beberapa item di grup SyncPlay ini. Minta pemilik grup memeriksa izin pustaka atau pilih antrean lain.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Menyinkronkan pemutaran ke $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Pencarian suara tidak tersedia.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Direct Play Dolby Vision Gagal';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direct play gagal dimulai untuk stream Dolby Vision ini. Coba lagi menggunakan transcode server?';

  @override
  String get retryWithTranscode => 'Coba lagi dengan transcode';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Tidak Didukung';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Perangkat ini tidak dapat mendekode konten Dolby Vision secara langsung. Gunakan fallback HDR10 atau minta transcoding server.';

  @override
  String get rememberMyChoice => 'Ingat pilihan saya';

  @override
  String get playHdr10Fallback => 'Putar fallback HDR10';

  @override
  String get requestTranscode => 'Minta transcode';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# baris ditemukan',
      one: '# baris ditemukan',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Lihat Semua';

  @override
  String get noItems => 'Tidak ada item';

  @override
  String get switchUser => 'Ganti Pengguna';

  @override
  String get remoteControl => 'Kontrol Jarak Jauh';

  @override
  String get mediaBarLoading => 'Memuat bilah media...';

  @override
  String get mediaBarError => 'Gagal memuat bilah media';

  @override
  String get offlineServerUnavailable =>
      'Terhubung ke internet, tetapi server saat ini tidak tersedia.';

  @override
  String get offlineNoInternet =>
      'Anda sedang offline. Hanya konten yang diunduh yang tersedia.';

  @override
  String get offlineFileNotAvailable => 'File tidak tersedia';

  @override
  String get offlineSwitchServer => 'Ganti Server';

  @override
  String get offlineSavedMedia => 'Media Tersimpan';

  @override
  String get offlineBannerTitle => 'Anda sedang offline';

  @override
  String get offlineBannerSubtitle => 'Menampilkan unduhan Anda';

  @override
  String get serverUnreachableBannerTitle =>
      'Tidak dapat menjangkau server Anda';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Memutar dari unduhan hingga server kembali tersedia';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Pemutaran Jarak Jauh';

  @override
  String castControlFailed(String error) {
    return 'Kontrol cast gagal: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Kontrol $kind';
  }

  @override
  String get castDeviceVolume => 'Volume Perangkat';

  @override
  String get castVolumeUnavailable => 'Tidak tersedia';

  @override
  String castStopKind(String kind) {
    return 'Hentikan $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtitle';

  @override
  String get pinConfirmTitle => 'Konfirmasi PIN';

  @override
  String get pinSetTitle => 'Tetapkan PIN';

  @override
  String get pinEnterTitle => 'Masukkan PIN';

  @override
  String get pinReenterToConfirm => 'Masukkan ulang PIN Anda untuk konfirmasi';

  @override
  String pinEnterNDigit(int length) {
    return 'Masukkan PIN $length digit';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Masukkan PIN $length digit Anda';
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
  String get pinIncorrect => 'PIN salah';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PIN tidak cocok';

  @override
  String get pinForgot => 'Lupa PIN?';

  @override
  String get pinClear => 'Hapus';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized => 'Permintaan Quick Connect diotorisasi.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kode Quick Connect tidak valid atau kedaluwarsa.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect tidak didukung di server ini.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Gagal mengotorisasi kode Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect dinonaktifkan di server ini.';

  @override
  String get quickConnectForbidden =>
      'Akun Anda tidak dapat mengotorisasi permintaan Quick Connect ini.';

  @override
  String get quickConnectNotFound =>
      'Kode Quick Connect tidak ditemukan. Coba kode baru.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect gagal: $message';
  }

  @override
  String get quickConnectEnterCode => 'Masukkan kode';

  @override
  String get quickConnectAuthorize => 'Otorisasi';

  @override
  String remoteCommandFailed(String error) {
    return 'Perintah gagal: $error';
  }

  @override
  String get remoteControlTitle => 'Kontrol Jarak Jauh';

  @override
  String get remoteFailedToLoadSessions => 'Gagal memuat sesi';

  @override
  String get remoteNoSessions => 'Tidak ada sesi yang dapat dikontrol';

  @override
  String get remoteStartPlayback => 'Mulai pemutaran di perangkat lain';

  @override
  String get unknownUser => 'Tidak diketahui';

  @override
  String get unknownItem => 'Tidak diketahui';

  @override
  String get remoteNothingPlaying => 'Tidak ada yang diputar pada sesi ini';

  @override
  String get castingStarted => 'Casting dimulai pada perangkat yang dipilih';

  @override
  String castingFailed(String error) {
    return 'Gagal memulai casting: $error';
  }

  @override
  String get noRemoteDevices =>
      'Tidak ada perangkat pemutaran jarak jauh yang tersedia.';

  @override
  String get noRemoteDevicesIos =>
      'Tidak ada perangkat pemutaran jarak jauh yang tersedia.\n\nPada iOS, target AirPlay mungkin tidak tersedia di simulator.';

  @override
  String get trackActionPlayNext => 'Putar Berikutnya';

  @override
  String get trackActionViewDetails => 'Lihat Detail';

  @override
  String get trackActionAddToQueue => 'Tambahkan ke Antrean';

  @override
  String get trackActionAddToPlaylist => 'Tambahkan ke Playlist';

  @override
  String get trackActionCancelDownload => 'Batalkan Unduhan';

  @override
  String get trackActionDeleteFromPlaylist => 'Hapus dari Playlist';

  @override
  String get trackActionMoveUp => 'Naikkan';

  @override
  String get trackActionMoveDown => 'Turunkan';

  @override
  String get trackActionRemoveFromFavorites => 'Hapus dari Favorit';

  @override
  String get trackActionAddToFavorites => 'Tambahkan ke Favorit';

  @override
  String get trackActionGoToAlbum => 'Buka Album';

  @override
  String get trackActionGoToArtist => 'Buka Artis';

  @override
  String trackActionDownloading(String name) {
    return 'Mengunduh $name...';
  }

  @override
  String get trackActionDeletedFile => 'File unduhan dihapus';

  @override
  String get trackActionDeleteFileFailed =>
      'Tidak dapat menghapus file unduhan';

  @override
  String get shuffleBy => 'Acak Berdasarkan';

  @override
  String get shuffleLibrary => 'Pustaka';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Tampilan';

  @override
  String get posterImageType => 'Tipe Gambar';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Thumbnail';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Gagal menambahkan ke playlist';

  @override
  String get playlistCreateFailed => 'Gagal membuat playlist';

  @override
  String get playlistNew => 'Playlist Baru';

  @override
  String get playlistCreate => 'Buat';

  @override
  String get playlistCreateNew => 'Buat Playlist Baru';

  @override
  String get playlistNoneFound => 'Tidak ada playlist yang ditemukan';

  @override
  String get addToPlaylist => 'Tambahkan ke Playlist';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Tidak ada lirik yang tersedia';

  @override
  String get upNext => 'Berikutnya';

  @override
  String get playNext => 'Putar Berikutnya';

  @override
  String get stillWatchingContent =>
      'Pemutaran telah dijeda. Apakah Anda masih menonton?';

  @override
  String get stillWatchingStop => 'Hentikan';

  @override
  String get stillWatchingContinue => 'Lanjutkan';

  @override
  String skipSegment(String segment) {
    return 'Lewati $segment';
  }

  @override
  String get liveTv => 'TV Langsung';

  @override
  String get continueWatchingAndNextUp => 'Lanjut Menonton & Berikutnya';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Mengunduh $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Mengunduh $fileName';
  }

  @override
  String get nextEpisode => 'Episode Berikutnya';

  @override
  String get moreFromThisSeason => 'Lebih Banyak dari Musim Ini';

  @override
  String get playerTooltipPlaybackSpeed => 'Kecepatan pemutaran';

  @override
  String get playerTooltipCastControls => 'Kontrol cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Masuk layar penuh';

  @override
  String get playerTooltipExitFullscreen => 'Keluar dari layar penuh';

  @override
  String get playerTooltipFloatOnTop => 'Tetap di atas';

  @override
  String get playerTooltipExitFloatOnTop => 'Nonaktifkan tetap di atas';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Kunci lanskap';

  @override
  String get playerTooltipUnlockOrientation => 'Izinkan rotasi';

  @override
  String get playerTooltipPrevious => 'Sebelumnya';

  @override
  String get playerTooltipSeekBack => 'Mundur';

  @override
  String get playerTooltipSeekForward => 'Maju';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Tandai sebagai Ditonton';

  @override
  String get contextMenuMarkUnwatched => 'Tandai sebagai Belum Ditonton';

  @override
  String get contextMenuAddToFavorites => 'Tambahkan ke Favorit';

  @override
  String get contextMenuRemoveFromFavorites => 'Hapus dari Favorit';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Buka Serial';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Sembunyikan dari Lanjut Menonton';

  @override
  String get contextMenuHideFromNextUp => 'Sembunyikan dari Berikutnya';

  @override
  String get contextMenuAddToCollection => 'Tambahkan ke Koleksi';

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
      'Akses panel administrasi server';

  @override
  String get settingsDynamicContent => 'Konten Dinamis';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar dan overlay visual';

  @override
  String get settingsAboutSubtitle =>
      'Versi aplikasi, informasi hukum, dan kredit';

  @override
  String get settingsSortServersBy => 'Urutkan Server Berdasarkan';

  @override
  String get settingsLastUsed => 'Terakhir Digunakan';

  @override
  String get settingsAlphabetical => 'Alfabetis';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Izinkan sertifikat yang ditandatangani sendiri';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Percayai server yang menggunakan sertifikat TLS yang ditandatangani sendiri atau dari CA privat. Aktifkan hanya untuk server yang Anda kendalikan. Opsi ini menonaktifkan validasi sertifikat untuk semua koneksi.';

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
  String get settingsHomePage => 'Halaman Beranda';

  @override
  String get settingsTwentyFourHourClock => 'Jam 24';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gunakan format waktu 24 jam di mana pun jam ditampilkan';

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
      'Tampilkan tombol acak di bilah navigasi';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Tampilkan tombol genre di bilah navigasi';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Tampilkan tombol favorit di bilah navigasi';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Tampilkan tombol pustaka di bilah navigasi';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Tampilkan tombol Seerr di bilah navigasi';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Selalu tampilkan label teks di bilah navigasi atas';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Atur visibilitas halaman beranda per pustaka. Mulai ulang Moonfin agar perubahan berlaku.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Media Bar & Pratinjau Lokal';

  @override
  String get settingsVisualOverlays => 'Overlay Visual';

  @override
  String get settingsSeasonalSurprise => 'Kejutan Musiman';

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
  String get emulatorCoreDownloading => 'Mengunduh';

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
  String get settingsHigh => 'Tinggi';

  @override
  String get settingsLow => 'Rendah';

  @override
  String get settingsCustomPath => 'Path Kustom';

  @override
  String get settingsEnterDownloadFolderPath => 'Masukkan path folder unduhan';

  @override
  String get settingsConcurrentDownloads => 'Unduhan Bersamaan';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Jumlah maksimum item yang diunduh sekaligus.';

  @override
  String get settingsAppInfo => 'INFO APLIKASI';

  @override
  String get settingsReportAnIssue => 'Laporkan Masalah';

  @override
  String get settingsReportAnIssueSubtitle => 'Buka issue tracker di GitHub';

  @override
  String get settingsJoinDiscord => 'Gabung Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Mengobrol dengan komunitas';

  @override
  String get settingsJoinTheDiscord => 'Gabung ke Discord';

  @override
  String get settingsSupportMoonfin => 'Dukung Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Belikan kopi untuk pengembang';

  @override
  String get settingsLegal => 'HUKUM';

  @override
  String get settingsLicenses => 'Lisensi';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Pemberitahuan lisensi open source';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Cara Moonfin menangani data Anda';

  @override
  String get settingsCheckForUpdates => 'Periksa Pembaruan';

  @override
  String get settingsCheckForUpdatesSubtitle => 'Periksa rilis Moonfin terbaru';

  @override
  String get settingsBoth => 'Keduanya';

  @override
  String get settingsShuffleContentTypeFilter => 'Filter Tipe Konten Acak';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Track audio, pemrosesan, dan opsi passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Pemutaran otomatis dan pengurutan';

  @override
  String get settingsSyncplaySubtitle => 'Logika sinkronisasi untuk sesi grup';

  @override
  String get settingsSkipIntrosAndOutros => 'Lewati Intro dan Outro?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Hitung Mundur Segmen Media';

  @override
  String get settingsProgressBar => 'Bilah Progres';

  @override
  String get settingsTimer => 'Pengatur Waktu';

  @override
  String get settingsNone => 'Tidak ada';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Minta Pengguna';

  @override
  String get settingsSkip => 'Lewati';

  @override
  String get settingsDoNothing => 'Jangan Lakukan Apa-apa';

  @override
  String get settingsMaxBitrateDescription =>
      'Batasi bitrate streaming. Konten di atas ambang ini akan ditranskode agar sesuai.';

  @override
  String get settingsMaxResolutionDescription =>
      'Batasi resolusi maksimum yang akan diminta pemutar. Konten beresolusi lebih tinggi akan ditranskode turun.';

  @override
  String get settingsPlayerZoomDescription =>
      'Cara video diskalakan agar sesuai dengan layar.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Mesin Pemutaran (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Pilih mesin pemutaran default pada perangkat Android TV. Perubahan berlaku pada sesi pemutaran berikutnya.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (direkomendasikan)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (lawas)';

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
  String get settingsDolbyVisionFallback => 'Fallback Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Perilaku untuk judul Dolby Vision pada perangkat tanpa dekode Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Tanya setiap kali';

  @override
  String get settingsPreferHdr10Fallback => 'Utamakan fallback HDR10';

  @override
  String get settingsPreferServerTranscode => 'Utamakan transcode server';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Direct Play Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Mengontrol apakah stream enhancement-layer Dolby Vision profile 7 harus diputar dengan direct play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Otomatis';

  @override
  String get settingsEnabledOnThisDevice => 'Diaktifkan';

  @override
  String get settingsDisabledPreferTranscode => 'Nonaktif';

  @override
  String get settingsResumeRewindDescription =>
      'Saat melanjutkan pemutaran (dari Lanjut Menonton atau halaman item media), berapa detik yang harus dimundurkan?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Saat melanjutkan pemutaran setelah menekan tombol jeda, berapa detik yang harus dimundurkan?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Berapa detik untuk melompat mundur setelah menekan tombol rewind.';

  @override
  String get settingsOneSecond => '1 detik';

  @override
  String get settingsThreeSeconds => '3 detik';

  @override
  String get settingsFortyFiveSeconds => '45 detik';

  @override
  String get settingsSixtySeconds => '60 detik';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Berapa detik untuk melompat maju setelah menekan tombol fast forward.';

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
      'Bitstream AC3 ke dekoder eksternal';

  @override
  String get settingsCinemaMode => 'Mode Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Putar trailer/preroll sebelum fitur utama';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended menampilkan kartu penuh dengan artwork episode dan deskripsi. Minimal menampilkan overlay hitung mundur yang ringkas. Disabled menyembunyikan prompt sepenuhnya.';

  @override
  String get settingsShort => 'Pendek';

  @override
  String get settingsLong => 'Panjang';

  @override
  String get settingsVeryLong => 'Sangat Panjang';

  @override
  String get settingsVideoStartDelay => 'Penundaan Mulai Video';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value md';
  }

  @override
  String get settingsLiveTvDirect => 'TV Langsung Direct';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktifkan direct play untuk Live TV';

  @override
  String get settingsOpenGroups => 'Buka Grup';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Buat, gabung, atau kelola grup SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Diaktifkan';

  @override
  String get settingsSyncplayEnabledSubtitle => 'Aktifkan fitur menonton grup';

  @override
  String get settingsSyncplayButton => 'Tombol SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Tampilkan tombol SyncPlay pada bilah navigasi';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Koreksi Lanjutan';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktifkan logika sinkronisasi yang lebih terperinci';

  @override
  String get settingsSyncplaySyncCorrection => 'Koreksi Sinkronisasi';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Sesuaikan pemutaran secara otomatis agar tetap sinkron';

  @override
  String get settingsSyncplaySpeedToSync => 'Kecepatan untuk Sinkronisasi';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Gunakan penyesuaian kecepatan pemutaran untuk sinkronisasi';

  @override
  String get settingsSyncplaySkipToSync => 'Lewati untuk Sinkronisasi';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Gunakan seek untuk sinkronisasi';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Penundaan Kecepatan Minimum';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Penundaan Kecepatan Maksimum';

  @override
  String get settingsSyncplaySpeedDuration => 'Durasi Kecepatan';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Penundaan Lewati Minimum';

  @override
  String get settingsSyncplayExtraOffset => 'Offset Ekstra SyncPlay';

  @override
  String get onNow => 'Sedang Tayang';

  @override
  String get collections => 'Koleksi';

  @override
  String get lastPlayed => 'Terakhir Diputar';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Terbaru $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName yang Baru Rilis';
  }

  @override
  String get autoplayNextEpisode => 'Putar Otomatis Episode Berikutnya';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Putar otomatis episode berikutnya jika tersedia.';

  @override
  String get skipSilenceTitle => 'Lewati keheningan';

  @override
  String get skipSilenceSubtitle =>
      'Lewati segmen audio hening secara otomatis saat didukung oleh stream.';

  @override
  String get allowExternalAudioEffectsTitle => 'Izinkan efek audio eksternal';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Izinkan equalizer dan aplikasi efek (mis. Wavelet) terhubung ke sesi pemutaran Media3.';

  @override
  String get disableTunnelingTitle => 'Nonaktifkan tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Paksa pemutaran non-tunneled. Berguna pada perangkat dengan diskontinuitas audio/video tunneling.';

  @override
  String get enableTunnelingTitle => 'Aktifkan tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Lanjutan. Merutekan audio dan video melalui jalur perangkat keras yang terhubung. Nonaktif secara default karena menyebabkan dropout audio/video pada beberapa perangkat.';

  @override
  String get mapDolbyVisionP7Title => 'Petakan Dolby Vision profile 7 ke HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Putar stream Dolby Vision profile 7 sebagai HEVC yang kompatibel dengan HDR10 pada perangkat non-DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Gunakan gaya subtitle tertanam';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Terapkan warna, font, dan posisi yang tertanam di track subtitle. Nonaktifkan untuk menggunakan preferensi gaya caption Anda.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Gunakan ukuran font subtitle tertanam';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Terapkan petunjuk ukuran font yang tertanam di track subtitle. Nonaktifkan untuk menggunakan ukuran subtitle dari preferensi gaya Anda.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Tampilkan Detail Media';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Tampilkan detail item yang dipilih di bagian atas halaman Pustaka.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Gunakan Subjudul Terperinci';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Tampilkan subbaris terperinci atau minimal pada halaman Pustaka.';

  @override
  String get savedThemesDeleteDialogTitle => 'Hapus tema tersimpan?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Hapus \"$themeName\" dari cache perangkat ini?';
  }

  @override
  String get themeStore => 'Toko Tema';

  @override
  String get themeStoreSubtitle => 'Telusuri dan simpan tema komunitas';

  @override
  String get themeStoreDescription =>
      'Simpan tema untuk menggunakannya seperti tema tersimpan lainnya.';

  @override
  String get themeStoreEmpty => 'Tidak ada tema yang tersedia saat ini.';

  @override
  String get themeStoreLoadFailed =>
      'Tidak dapat memuat Toko Tema. Periksa koneksi Anda dan coba lagi.';

  @override
  String get themeStoreSave => 'Simpan';

  @override
  String get themeStoreSaveAndApply => 'Simpan & terapkan';

  @override
  String get themeStoreSaved => 'Tersimpan';

  @override
  String get themeStoreInvalidMessage => 'Tema ini tidak dapat dimuat.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" disimpan.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" dihapus dari perangkat ini.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Tidak dapat menghapus \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Tema tersimpan';

  @override
  String get savedThemesEmpty =>
      'Tidak ada tema tersimpan yang ditemukan untuk server ini.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId -  Saat ini aktif';
  }

  @override
  String get savedThemesDeleteTooltip => 'Hapus tema tersimpan';

  @override
  String get savedThemesManageSubtitle =>
      'Kelola tema plugin yang diunduh pada perangkat ini';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Simpan';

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
  String get themeEditor => 'Editor Tema';

  @override
  String get themeEditorSubtitle => 'Buka Editor Tema Moonfin di browser Anda';

  @override
  String get homeScreen => 'Layar Beranda';

  @override
  String get bottomBar => 'Bilah Bawah';

  @override
  String get homeRowsStyleClassic => 'Klasik';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Baris Beranda';

  @override
  String get rowsType => 'Tipe Baris';

  @override
  String get rowsTypeDescription =>
      'Klasik mempertahankan tipe gambar per baris dan overlay info. Modern menggunakan baris potret-ke-backdrop.';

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
  String get homeRowOptions => 'Opsi';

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
  String get displayFavoritesRows => 'Tampilkan Baris Favorit';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Tampilkan baris Film Favorit, Serial Favorit, dan baris favorit lainnya di Bagian Beranda.';

  @override
  String get favoritesRowSorting => 'Pengurutan Baris Favorit';

  @override
  String get favoritesRowSortingDescription =>
      'Urutkan baris Favorit berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Tampilkan Baris Koleksi';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Tampilkan baris Koleksi di Bagian Beranda.';

  @override
  String get collectionsRowSorting => 'Pengurutan Baris Koleksi';

  @override
  String get collectionsRowSortingDescription =>
      'Urutkan baris Koleksi berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Tampilkan Baris Genre';

  @override
  String get displayGenresRowsSubtitle =>
      'Tampilkan baris Genre di Bagian Beranda.';

  @override
  String get genresRowSorting => 'Pengurutan Baris Genre';

  @override
  String get genresRowSortingDescription =>
      'Urutkan baris Genre berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Item Baris Genre';

  @override
  String get genresRowItemsDescription =>
      'Tampilkan Film, Serial, atau keduanya di baris Genre.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'Kemiripan TMDb';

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
  String get selectAllStudios => 'Pilih Semua';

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
  String get filtersHeader => 'Filter';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Tampilkan Baris Playlist';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Tampilkan baris Playlist di Bagian Beranda.';

  @override
  String get playlistsRowSorting => 'Pengurutan Baris Playlist';

  @override
  String get playlistsRowSortingDescription =>
      'Urutkan baris Playlist berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Tampilkan Baris Audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Tampilkan baris Audio di Bagian Beranda.';

  @override
  String get audioRowsSorting => 'Pengurutan Baris Audio';

  @override
  String get audioRowsSortingDescription =>
      'Urutkan baris Audio berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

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
  String get externalRowSortName => 'Nama';

  @override
  String get externalRowSortReleaseDate => 'Tanggal Rilis';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Acak';

  @override
  String get audioPlaylists => 'Playlist Audio';

  @override
  String get appearance => 'Tampilan';

  @override
  String get layout => 'Tata Letak';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Papan Ketik';

  @override
  String get navButtons => 'Tombol';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'Konfigurasi MPV';

  @override
  String get cardSize => 'Ukuran Tampilan Kartu Baris Beranda';

  @override
  String get externalPlayerApp => 'Aplikasi pemutar eksternal';

  @override
  String get externalPlayerAppDescription =>
      'Atur pemutar eksternal untuk mengaktifkan opsi putar dengan tekan lama';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Tampilkan pemilih aplikasi saat pemutaran dimulai.';

  @override
  String get loadingInstalledPlayers => 'Memuat pemutar yang terinstal...';

  @override
  String get connection => 'Koneksi';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Didukung pada perangkat ini';

  @override
  String get notSupportedOnThisDevice => 'Tidak Didukung pada perangkat ini';

  @override
  String get mediaPlayerBehavior => 'Perilaku Pemutar Media';

  @override
  String get playbackEnhancements => 'Peningkatan Pemutaran';

  @override
  String get alwaysOn => 'Selalu aktif.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Ganti Skip Outro dengan Tampilan Next Up';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Tampilkan overlay Next Up alih-alih tombol Skip Outro.';

  @override
  String get playerRouting => 'Perutean Pemutar';

  @override
  String get preferSoftwareDecoders => 'Utamakan dekoder perangkat lunak';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Gunakan FFmpeg (audio) dan libgav1 (AV1) sebelum dekoder perangkat keras. Nonaktifkan jika passthrough audio HDMI bermasalah.';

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
  String get useExternalPlayer => 'Selalu gunakan pemutar eksternal';

  @override
  String get useExternalPlayerSubtitle =>
      'Buka pemutaran video di aplikasi eksternal yang Anda pilih pada Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Pengantrean Otomatis';

  @override
  String get preferSdhSubtitles => 'Utamakan subtitle SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritaskan track subtitle SDH/CC saat memilih otomatis.';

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
  String get webDiagnostics => 'Diagnostik web';

  @override
  String get webDiagnosticsTitle => 'Diagnostik Web Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Gunakan halaman ini untuk mendiagnosis masalah konektivitas browser (CORS, mixed content, dan pengaturan discovery).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Kegagalan Mixed Content Terdeteksi';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Kegagalan CORS/Preflight Terdeteksi';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin mendeteksi halaman HTTPS yang mencoba memanggil URL server HTTP. Browser memblokir permintaan ini sebelum mencapai server Anda.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin mendeteksi kegagalan permintaan pada tingkat browser yang umumnya disebabkan oleh header CORS atau preflight yang tidak ada pada server media.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL Target: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detail: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Konteks Runtime Saat Ini';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Skema';

  @override
  String get webDiagnosticsPluginMode => 'Mode Plugin';

  @override
  String get webDiagnosticsWebRtcScan => 'Pemindaian WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL Server Paksa';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Server Default';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL Proxy Discovery';

  @override
  String get notConfigured => 'tidak dikonfigurasi';

  @override
  String get webDiagnosticsMixedContent => 'Konten Campuran';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Halaman ini dimuat melalui HTTPS, tetapi satu atau lebih URL yang dikonfigurasi menggunakan HTTP. Browser memblokir halaman HTTPS untuk memanggil API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Perbaikan: sajikan server media atau endpoint proxy Anda melalui HTTPS, atau muat Moonfin melalui HTTP hanya pada jaringan lokal tepercaya.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Tidak ada konfigurasi mixed content yang jelas terdeteksi dari pengaturan runtime saat ini.';

  @override
  String get webDiagnosticsCorsChecklist => 'Daftar Periksa CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '-  Izinkan origin browser di Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '-  Sertakan Authorization, X-Emby-Authorization, dan X-Emby-Token di Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '-  Ekspos Content-Range dan Accept-Ranges untuk perilaku streaming dan seek.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '-  Kembalikan 204 untuk permintaan preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Contoh Potongan Header (gaya nginx)';

  @override
  String get note => 'Catatan';

  @override
  String get webDiagnosticsNonWebNote =>
      'Rute diagnostik ini ditujukan untuk build web. Jika Anda melihat ini di platform lain, pemeriksaan ini mungkin tidak berlaku.';

  @override
  String get backToServerSelect => 'Kembali ke Pilih Server';

  @override
  String get signOutAllUsers => 'Keluar dari Semua Pengguna';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Izin mikrofon ditolak secara permanen. Aktifkan di pengaturan sistem.';

  @override
  String get voiceSearchPermissionRequired =>
      'Izin mikrofon diperlukan untuk pencarian suara.';

  @override
  String get voiceSearchNoMatch => 'Tidak tertangkap. Coba lagi.';

  @override
  String get voiceSearchNoSpeechDetected => 'Tidak ada ucapan yang terdeteksi.';

  @override
  String get voiceSearchMicrophoneError => 'Kesalahan mikrofon.';

  @override
  String get voiceSearchNeedsInternet => 'Pencarian suara memerlukan internet.';

  @override
  String get voiceSearchServiceBusy => 'Layanan suara sedang sibuk. Coba lagi.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Izin mikrofon ditolak secara permanen.';

  @override
  String get microphonePermissionDenied => 'Izin mikrofon ditolak.';

  @override
  String get speechRecognitionUnavailable =>
      'Pengenalan suara tidak tersedia di perangkat ini.';

  @override
  String get openIosRoutePicker => 'Buka pemilih rute iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Pemilih rute AirPlay tidak tersedia di perangkat ini.';

  @override
  String get videos => 'Video';

  @override
  String get programs => 'Program';

  @override
  String get songs => 'Lagu';

  @override
  String get photoAlbums => 'Album Foto';

  @override
  String get photos => 'Foto';

  @override
  String get people => 'Orang';

  @override
  String get recentlyReleasedEpisodes => 'Episode yang Baru Dirilis';

  @override
  String get watchAgain => 'Tonton Lagi';

  @override
  String get guestAppearances => 'Penampilan Tamu';

  @override
  String get appearancesSeerr => 'Penampilan (Seerr)';

  @override
  String get crewContributionsSeerr => 'Kontribusi Kru (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Tonton bersama grup';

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
  String get watchPartyType => 'Tipe';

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
  String get openInBrowser => 'Buka di Browser';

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
    return '+$count lagi';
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
  String get achievementsDailyQuests => 'Harian';

  @override
  String get achievementsWeeklyQuests => 'Mingguan';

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
  String get achievementsAppearance => 'Tampilan';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Judul';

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
  String get achievementsStatsWatched => 'Sudah Ditonton';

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
  String get achievementsStatUsers => 'Pengguna';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Aktivitas';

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
  String get friendsDecline => 'Tolak';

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
  String get chatGroupName => 'Nama grup';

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
  String get chatAdmin => 'Admin';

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
  String get chatLeave => 'Keluar dari grup';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Buat grup';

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
      'Browser tertanam tidak tersedia di platform ini.';

  @override
  String get adminRestartServerConfirmation =>
      'Apakah Anda yakin ingin memulai ulang server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Apakah Anda yakin ingin mematikan server? Anda harus menyalakannya kembali secara manual.';

  @override
  String get internal => 'Internal';

  @override
  String get idle => 'Diam';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Tidak ada pengguna yang ditemukan';

  @override
  String get adminNoUsersMatchSearch =>
      'Tidak ada pengguna yang cocok dengan pencarian Anda';

  @override
  String get adminNoDevicesFound => 'Tidak ada perangkat yang ditemukan';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Tidak ada perangkat yang cocok dengan filter saat ini';

  @override
  String get remoteAccess => 'Akses Jarak Jauh';

  @override
  String get localOnly => 'Hanya Lokal';

  @override
  String get adminMediaAnalyticsLoadFailed => 'Gagal memuat analitik media';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analitik gabungan di seluruh pustaka media.';

  @override
  String get analyticsTopArtists => 'Artis Teratas';

  @override
  String get analyticsTopAuthors => 'Penulis Teratas';

  @override
  String get analyticsTopContributors => 'Kontributor Teratas';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pustaka',
      one: '1 Pustaka',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Belum ada total media terindeks yang tersedia untuk pilihan ini.';

  @override
  String get analyticsLibraryDetails => 'Detail Pustaka';

  @override
  String get analyticsLibraryBreakdown => 'Rincian Pustaka';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Tidak ada pustaka yang tersedia.';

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
  String get adminServerAdministrationTitle => 'Administrasi Server';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Cache Gambar';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Log';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transcode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Server ini tidak mengembalikan path server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% terpakai';
  }

  @override
  String get userActivity => 'Aktivitas Pengguna';

  @override
  String get systemEvents => 'Peristiwa Sistem';

  @override
  String get needsAttention => 'Perlu Perhatian';

  @override
  String get homeVideos => 'Video Rumahan';

  @override
  String get mixedContent => 'Konten Campuran';

  @override
  String get homeVideosAndPhotos => 'Video Rumahan & Foto';

  @override
  String get mixedMoviesAndShows => 'Film & Acara Campuran';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Tidak ada rekaman yang ditemukan';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Tidak ada halaman gambar yang ditemukan di dalam arsip .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Renderer tertanam gagal ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Renderer EPUB gagal ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'File lokal untuk pembaca tidak ditemukan: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status saat membuka data buku dari $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Tidak ada endpoint buku yang dapat dibaca';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format arsip komik tidak didukung: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Plugin ekstraksi CBR tidak tersedia di platform ini.';

  @override
  String get failedToExtractCbrArchive => 'Gagal mengekstrak arsip .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Ekstraksi CB7 tidak tersedia di platform ini.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Plugin ekstraksi CB7 tidak tersedia di platform ini.';

  @override
  String get autoHdrSwitching => 'Peralihan HDR Otomatis';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktifkan HDR secara otomatis untuk pemutaran video HDR dan pulihkan mode tampilan saat keluar.';

  @override
  String get whenFullscreen => 'Saat layar penuh';

  @override
  String get changeArtwork => 'Ubah Artwork';

  @override
  String get missing => 'Tidak ada';

  @override
  String get clearAllArtworkButton => 'Hapus semua artwork?';

  @override
  String get clearAllArtworkWarning =>
      'Apakah Anda yakin ingin menghapus semua artwork yang diunduh?';

  @override
  String get confirmClear => 'Konfirmasi Hapus';

  @override
  String confirmClearMessage(String itemType) {
    return 'Apakah Anda yakin ingin menghapus $itemType ini?';
  }

  @override
  String get uploadButton => 'Unggah?';

  @override
  String get resolutionLabel => 'Resolusi: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Tampilkan artwork hanya dalam bahasa antarmuka';

  @override
  String get confirmClearAll => 'Konfirmasi Hapus Semua';

  @override
  String get imageUploadSuccess => 'Gambar berhasil diunggah!';

  @override
  String imageUploadFailed(String error) {
    return 'Gagal mengunggah gambar: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Gagal menetapkan gambar: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Gagal menghapus gambar: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Gagal menghapus semua artwork: $error';
  }

  @override
  String get yes => 'Ya';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Backdrop';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Thumbnail';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Gambar Cakram';

  @override
  String get screenshotCategory => 'Tangkapan Layar';

  @override
  String get boxCoverCategory => 'Sampul Kotak';

  @override
  String get boxRearCoverCategory => 'Sampul Belakang Kotak';

  @override
  String get menuArtCategory => 'Gambar Menu';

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
  String get confirmItemDiscArt => 'gambar cakram';

  @override
  String get confirmItemScreenshot => 'tangkapan layar';

  @override
  String get confirmItemBoxCover => 'sampul kotak';

  @override
  String get confirmItemBoxRearCover => 'sampul belakang kotak';

  @override
  String get confirmItemMenuArt => 'gambar menu';

  @override
  String get resolutionAll => 'Semua';

  @override
  String get resolutionHigh => 'Tinggi (1080p+)';

  @override
  String get resolutionMedium => 'Sedang (720p)';

  @override
  String get resolutionLow => 'Rendah (<720p)';

  @override
  String get sources => 'Sumber';

  @override
  String get audiobookChapters => 'Bab';

  @override
  String get audiobookBookmarks => 'Markah';

  @override
  String get audiobookNotes => 'Catatan';

  @override
  String get audiobookQueue => 'Antrean';

  @override
  String get audiobookTimeline => 'Lini Masa';

  @override
  String get audiobookTimelineEmpty => 'Lini masa kosong';

  @override
  String get audiobookFocusedTimeline => 'Lini Masa Terfokus';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Ekspor Markah';

  @override
  String get audiobookExportNotes => 'Ekspor Catatan';

  @override
  String get audiobookExportAll => 'Ekspor Semua';

  @override
  String audiobookExportSuccess(String path) {
    return 'Diekspor ke $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Ekspor gagal: $error';
  }

  @override
  String get audiobookLyrics => 'Lirik';

  @override
  String get audiobookAddBookmark => 'Tambah markah';

  @override
  String get audiobookAddNote => 'Tambah catatan';

  @override
  String get audiobookEditNote => 'Edit catatan';

  @override
  String get audiobookNoteHint => 'Tulis catatan untuk momen ini';

  @override
  String get audiobookSleepTimer => 'Pengatur waktu tidur';

  @override
  String get audiobookSleepOff => 'Nonaktif';

  @override
  String get audiobookSleepEndOfChapter => 'Akhir bab';

  @override
  String get audiobookSleepCustom => 'Kustom';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'tersisa $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
      one: '1 mnt',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Kecepatan pemutaran';

  @override
  String get audiobookRemainingTime => 'Tersisa';

  @override
  String get audiobookElapsedTime => 'Berlalu';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Mundur ${seconds}d';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Maju ${seconds}d';
  }

  @override
  String get audiobookPreviousChapter => 'Bab sebelumnya';

  @override
  String get audiobookNextChapter => 'Bab berikutnya';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Bab $current dari $total';
  }

  @override
  String get audiobookNoChapters => 'Tidak ada bab';

  @override
  String get audiobookNoBookmarks => 'Belum ada markah';

  @override
  String get audiobookNoNotes => 'Belum ada catatan';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Markah ditambahkan pada $position';
  }

  @override
  String get audiobookSpeedReset => 'Atur ulang ke 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Simpan';

  @override
  String get audiobookCancel => 'Batal';

  @override
  String get audiobookDelete => 'Hapus';

  @override
  String get subtitlePreferencesDescription =>
      'Ubah mode subtitle, bahasa bawaan, tampilan, dan opsi rendering.';

  @override
  String get subtitleRendering => 'Rendering Subtitle';

  @override
  String get displayOptions => 'Opsi Tampilan';

  @override
  String get releaseDateAscending => 'Tanggal Rilis (Menaik)';

  @override
  String get releaseDateDescending => 'Tanggal Rilis (Menurun)';

  @override
  String get groupContributions => 'Kelompokkan Kontribusi';

  @override
  String get groupMultipleRoles => 'Kelompokkan beberapa peran';

  @override
  String get libraryWriteAccessWarningTitle => 'Peringatan Akses Tulis Pustaka';

  @override
  String get libraryWriteAccessHowToFix => 'Cara memperbaikinya:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Berikan izin tulis kepada pengguna layanan Jellyfin (mis. jellyfin atau PUID/PGID Docker) untuk folder pustaka media Anda di server.\n\n2. Atau, buka Dasbor Jellyfin -> Pustaka, edit pustaka ini, lalu nonaktifkan \'Simpan artwork ke dalam folder media\' agar artwork disimpan di basis data internal Jellyfin.';

  @override
  String get dismiss => 'Tutup';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Pustaka \"$libraryName\" Anda dikonfigurasi untuk menyimpan artwork langsung ke dalam folder media (opsi \'Simpan artwork ke dalam folder media\' aktif). Namun, Jellyfin telah menguji akses tulis dan tidak memiliki izin untuk menulis berkas ke direktori ini:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Sepertinya Jellyfin gagal memperbarui artwork. Pustaka Anda dikonfigurasi untuk menyimpan artwork langsung ke dalam folder media (opsi \'Simpan artwork ke dalam folder media\' aktif). Kesalahan ini biasanya terjadi ketika proses server Jellyfin tidak memiliki izin untuk menulis berkas ke direktori media Anda.';

  @override
  String get replay => 'Putar Ulang';

  @override
  String get fileInformation => 'Informasi Berkas';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Ukuran: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Tampilkan Semua ($count) Trek Audio';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Tampilkan Semua ($count) Trek Subtitle';
  }

  @override
  String get checkingDirectPlay => 'Memeriksa kemampuan Direct Play...';

  @override
  String get directPlayCapabilityLabel => 'Kemampuan Direct Play: ';

  @override
  String get forced => 'Dipaksa';

  @override
  String get transcodeContainerNotSupported =>
      'Format kontainer tidak didukung oleh pemutar.';

  @override
  String get transcodeVideoCodecNotSupported => 'Codec video tidak didukung.';

  @override
  String get transcodeAudioCodecNotSupported => 'Codec audio tidak didukung.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Format subtitle tidak didukung (perlu dibakar ke gambar).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profil audio tidak didukung.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profil video tidak didukung.';

  @override
  String get transcodeVideoLevelNotSupported => 'Level video tidak didukung.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Resolusi video tidak didukung oleh perangkat ini.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Kedalaman bit video tidak didukung.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Frame rate video tidak didukung.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitrate berkas melebihi batas streaming pemutar.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitrate video melebihi batas streaming.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitrate audio melebihi batas streaming.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Jumlah kanal audio tidak didukung.';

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
  String get sortAlphabetical => 'Alfabetis';

  @override
  String get sortReleaseAscending => 'Urutan Rilis (Menaik)';

  @override
  String get sortReleaseDescending => 'Urutan Rilis (Menurun)';

  @override
  String get sortCustomDragDrop => 'Kustom (Seret dan Lepas)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Opsi Urutan Playlist';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Atur Ulang Urutan';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Tonton Ulang S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Tonton Ulang Playlist';

  @override
  String get noSubtitlesFound => 'Subtitle tidak ditemukan.';

  @override
  String get adminControls => 'Kontrol Admin';

  @override
  String get impellerRendering => 'Mesin rendering (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller adalah perender GPU modern dari Flutter untuk animasi yang lebih mulus dan minim patah-patah. Pada sebagian TV box dan GPU lama, Impeller dapat menyebabkan gangguan tampilan atau video hitam; matikan jika Anda mengalaminya. Otomatis memilih nilai bawaan terbaik untuk perangkat Anda. Mulai ulang Moonfin untuk menerapkannya.';

  @override
  String get impellerAuto => 'Otomatis';

  @override
  String get impellerOn => 'Aktif';

  @override
  String get impellerOff => 'Nonaktif';

  @override
  String get impellerRestartTitle => 'Perlu dimulai ulang';

  @override
  String get impellerRestartMessage =>
      'Moonfin perlu dimulai ulang untuk mengubah mesin rendering. Tutup aplikasi sekarang, lalu buka kembali untuk menerapkannya.';

  @override
  String get impellerCloseNow => 'Tutup aplikasi sekarang';

  @override
  String get adminRefreshLibrary => 'Segarkan Pustaka';

  @override
  String get adminRefreshAllLibraries => 'Segarkan Semua Pustaka';

  @override
  String get adminRepoSortDateOldest => 'Tanggal Ditambahkan (Terlama Dulu)';

  @override
  String get adminRepoSortDateNewest => 'Tanggal Ditambahkan (Terbaru Dulu)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetis (A ke Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetis (Z ke A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Memuat Analitik Server... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Samakan dengan sumber';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 Film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 Serial TV';

  @override
  String get imdbMostPopularMovies => 'Film Terpopuler IMDb';

  @override
  String get imdbMostPopularTvShows => 'Serial TV Terpopuler IMDb';

  @override
  String get imdbLowestRatedMovies => 'Film dengan Rating Terendah IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Film Berbahasa Inggris dengan Rating Tertinggi IMDb';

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
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Buku';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Playlist Audio';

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
  String get filterTrailers => 'Trailer';

  @override
  String get filterExtras => 'Ekstra';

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
  String get seerrOriginalLanguage => 'Bahasa Asli';

  @override
  String get seerrRuntime => 'Durasi';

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
  String get setupStyleClassic => 'Klasik';

  @override
  String get setupStyleModern => 'Modern';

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
  String get setupStylePremiere => 'Perdana';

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
  String get autoDownloadKeepAll => 'Semua';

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
  String get autoDownloadDeleteNever => 'Tidak Pernah';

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
  String get downloadNotificationRunning => 'Mengunduh';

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
  String get animationSpeedMedium => 'Sedang';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Nonaktif';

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
  String get bottomNavbarTabsAutomatic => 'Otomatis';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'Tersedia';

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
  String get integrations => 'Integrasi';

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
  String get settingsAdvancedSection => 'Lanjutan';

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
  String get playlistSortReleaseDate => 'Tanggal Rilis';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Durasi';

  @override
  String get playlistSortLastPlayed => 'Terakhir Diputar';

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
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Genre';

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
  String get detailsBackdropFit => 'Sesuai';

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
  String get recordPromptNow => 'Sekarang';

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
  String get siloApproveSignInApprove => 'Setujui';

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
  String get calendarSettingsView => 'Lihat';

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
  String get calendarSettingsSpecials => 'Spesial';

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
  String get calendarSettingsColorByType => 'Tipe';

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
  String get calendarSettingsActions => 'Tindakan';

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
  String get afterHoursPlay => 'Putar';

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
  String get afterHoursStart => 'Mulai';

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
  String get afterHoursCastStatic => 'Statis';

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
  String get topNavbarStyleClassic => 'Klasik';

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
  String get sidebarStyleClassic => 'Klasik';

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
  String get sharedKeep => 'Simpan';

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
  String get originalTitleModeOff => 'Nonaktif';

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
  String get readerThemeOriginal => 'Asli';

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
  String get readerFontBook => 'Buku';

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
