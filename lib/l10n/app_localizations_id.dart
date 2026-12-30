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
  String get animeMarkerMixed => 'Campuran';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Subtitle';

  @override
  String get animeMarkerDubbed => 'Sulih Suara';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subtitle/Sulih Suara';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Tertunda';

  @override
  String get animeMarkerRecap => 'Rekap';

  @override
  String get interfaceLanguage => 'Bahasa Antarmuka';

  @override
  String get systemLanguageDefault => 'Default Sistem';

  @override
  String get signIn => 'Masuk';

  @override
  String get signingIn => 'Sedang masuk...';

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
      'Atau pindai kode ini dengan ponsel yang sudah masuk ke server Anda';

  @override
  String get quickConnectTapOrScanHint =>
      'Ketuk untuk menyetujui di browser Anda, atau pindai kode ini dengan perangkat lain';

  @override
  String get timesUpTitle => 'Waktu Habis';

  @override
  String get timesUpMessage => 'Akun ini tidak tersedia saat ini.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Akun $name sedang tidak tersedia saat ini.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Kembali dalam $minutes menit',
      one: 'Kembali dalam 1 menit',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Anda dapat menggunakannya lagi hari ini pukul $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Anda dapat menggunakannya lagi besok pukul $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Anda dapat menggunakannya lagi pada $day pukul $time.';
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
      'Akun ini tidak dapat masuk saat ini. Mungkin di luar jam yang diizinkan, terkunci, atau dinonaktifkan. Coba lagi nanti atau hubungi administrator.';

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
  String get signedInOnThisDevice => 'Sudah masuk di perangkat ini';

  @override
  String get pinRequired => 'PIN diperlukan';

  @override
  String get passwordRequired => 'Kata sandi diperlukan';

  @override
  String continueAsUser(String name) {
    return 'Lanjutkan sebagai $name';
  }

  @override
  String switchToUser(String name) {
    return 'Beralih ke $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Masuk sebagai $user di $server';
  }

  @override
  String get accountActive => 'Aktif';

  @override
  String get profilePictureChange => 'Ubah Foto';

  @override
  String get profilePictureRemove => 'Hapus Foto';

  @override
  String get profilePictureEditHint => 'Ubah foto profil';

  @override
  String profilePictureUnsupported(String server) {
    return 'Gambar ini tidak dapat digunakan sebagai foto profil di $server';
  }

  @override
  String get profilePictureFailed => 'Tidak dapat memperbarui foto profil';

  @override
  String get avatarPickerTitle => 'Pilih avatar';

  @override
  String get avatarPickerSubtitle =>
      'Gambar ini akan menjadi foto profil Anda di server ini.';

  @override
  String get avatarPickerPeople => 'Orang';

  @override
  String get avatarPickerAnimals => 'Hewan';

  @override
  String get avatarPickerUse => 'Gunakan avatar ini';

  @override
  String get avatarPickerUpdated => 'Foto profil diperbarui';

  @override
  String get avatarPickerUploadPhoto => 'Unggah Foto';

  @override
  String get avatarPickerNow => 'Sekarang';

  @override
  String get avatarPickerNew => 'Baru';

  @override
  String get avatarPickerYourPicture => 'Foto Anda saat ini';

  @override
  String get avatarPickerKeepCurrent => 'Pertahankan foto saat ini';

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
    return 'Digunakan untuk musik, buku, dan daftar putar saat tata letak $themeName aktif';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasik';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Sorotan';

  @override
  String get spotlightMoreActions => 'Tindakan Lainnya';

  @override
  String get spotlightCastCrewStudios => 'Pemeran, Kru, dan Studio';

  @override
  String get spotlightChaptersExtras => 'Bab dan Ekstra';

  @override
  String get spotlightFileDetails => 'Detail File';

  @override
  String get spotlightSimilarRecommendations => 'Serupa dan Rekomendasi';

  @override
  String get spotlightSeasonsEpisodes => 'Musim dan Episode';

  @override
  String get spotlightMoreEpisodes => 'Episode Lainnya';

  @override
  String get spotlightFilmography => 'Filmografi';

  @override
  String get spotlightCollectionsCard => 'Koleksi';

  @override
  String get spotlightPlaylistOrder => 'Urutan Daftar Putar';

  @override
  String get spotlightMoviesAndShows => 'Film & Serial';

  @override
  String get spotlightSimilarSeerr => 'Serupa (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Rekomendasi (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orang',
      one: '1 orang',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fakta',
      one: '1 fakta',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studio',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bab',
      one: '1 bab',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ekstra',
      one: '1 ekstra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count musim',
      one: '1 musim',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count film',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serial',
      one: '1 serial',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trek',
      one: '1 trek',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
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
      other: '$count koleksi',
      one: '1 koleksi',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count judul',
      one: '1 judul',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalis';

  @override
  String get detailScreenStyleStage => 'Panggung';

  @override
  String get detailScreenStylePremiere => 'Perdana';

  @override
  String get detailScreenStyleQuickLook => 'Lihat Cepat';

  @override
  String get detailScreenStyleFrost => 'Kaca Buram';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Buka Halaman Lengkap';

  @override
  String get quickLookBackToClose => 'Kembali untuk menutup';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played dari $total';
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
  String get detailShowFullDate => 'Tampilkan Tanggal Lengkap';

  @override
  String get detailShowFullDateSubtitle =>
      'Tampilkan tanggal rilis atau tayang lengkap alih-alih hanya tahun di halaman detail';

  @override
  String get recommendationSystem => 'Sistem Rekomendasi';

  @override
  String get recommendationSystemSubtitle =>
      'Gunakan algoritme pustaka lokal Moonfin Recommends atau metrik kemiripan TMDb online. Catatan: rekomendasi online memerlukan integrasi Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Rekomendasi Server';

  @override
  String get recommendationSystemTmdb => 'Kemiripan TMDb';

  @override
  String get recommendationSystemHybrid => 'Hibrida';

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
  String get appIcon => 'Ikon Aplikasi';

  @override
  String get appIconClassic => 'Klasik';

  @override
  String get appIconDeepSea => 'Laut Dalam';

  @override
  String get appIconPearl => 'Mutiara';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Senja';

  @override
  String get appIconEmber => 'Bara';

  @override
  String get appIconLagoon => 'Laguna';

  @override
  String get appIconGilded => 'Lapis Emas';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Mekar';

  @override
  String get appIconStarlight => 'Cahaya Bintang';

  @override
  String get appIconAndroidCloses =>
      'Moonfin akan ditutup untuk mengganti ikonnya. Buka kembali dari ikon baru.';

  @override
  String get interfaceStyleAutomatic => 'Otomatis';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Tata Letak Antarmuka';

  @override
  String get interfaceLayoutSubtitle =>
      'Ganti tata letak yang terdeteksi jika perangkat ini salah dikenali. Mulai ulang Moonfin agar perubahan diterapkan.';

  @override
  String get interfaceLayoutAutomatic => 'Otomatis';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Ponsel';

  @override
  String get glassQuality => 'Kualitas Efek Kaca';

  @override
  String get oledMode => 'Mode OLED';

  @override
  String get oledModeSubtitle =>
      'Pekatkan warna hitam dan perkaya karya seni. Terbaik untuk layar OLED.';

  @override
  String get oledModeSubtle => 'Halus';

  @override
  String get oledModeVivid => 'Hidup';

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
      'Otomatis menilai perangkat ini dan mengurangi beban pada perangkat bermemori terbatas, sehingga lebih sedikit gambar disimpan di memori dan trailer ditampilkan sebagai gambar diam. Berlaku penuh saat aplikasi dibuka kembali.';

  @override
  String get performanceModeAuto => 'Otomatis';

  @override
  String get performanceModeStandard => 'Standar';

  @override
  String get performanceModeReduced => 'Ringan';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Otomatis menggunakan Impeller pada perangkat yang grafisnya mampu menjalankannya dengan lancar, dan Skia di perangkat lainnya. Pilih Skia jika animasi atau video tampak bermasalah. Berlaku saat aplikasi dibuka kembali.';

  @override
  String get rendererModeAuto => 'Otomatis';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Nonaktif karena Performa diatur ke Dikurangi untuk perangkat ini';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Beralih antara Moonfin dan Neon Pulse tanpa memulai ulang aplikasi';

  @override
  String get customThemeTitle => 'Tema Kustom';

  @override
  String get customThemeSubtitle =>
      'Tema kustom mengubah elemen visual di seluruh Moonfin. Pilih salah satu opsi berikut yang sesuai dengan gaya Anda.';

  @override
  String get keyboardStyle => 'Gaya Keyboard';

  @override
  String get keyboardStyleDescription =>
      'Bawaan menggunakan keyboard TV Anda sendiri. Klasik adalah keyboard asli Moonfin. Kaca berupa panel buram dengan tombol lebih besar. Tertambat memenuhi bagian bawah layar dan menampilkan teks yang Anda ketik di atas tombol.';

  @override
  String get keyboardStyleNative => 'Bawaan';

  @override
  String get keyboardStyleClassic => 'Klasik';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Tertambat';

  @override
  String get keyboardSpace => 'spasi';

  @override
  String get keyboardHoldForAccents => 'tahan untuk aksen';

  @override
  String get keyboardClose => 'tutup';

  @override
  String get controller => 'Kontroler';

  @override
  String get gamepadNavigation => 'Navigasi Gamepad';

  @override
  String get gamepadNavigationDescription =>
      'Izinkan kontroler game yang terhubung untuk memindahkan fokus dan memilih item';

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
  String get signInWithPlex => 'Masuk dengan Plex';

  @override
  String get plexLinkInstructions =>
      'Buka plex.tv/link di perangkat apa pun lalu masukkan kode ini';

  @override
  String get plexOpenLink => 'Buka plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Menunggu Anda menyetujui kode...';

  @override
  String get plexSignInWithPassword => 'Masuk dengan kata sandi';

  @override
  String get plexVerificationCode => 'Kode Verifikasi';

  @override
  String get plexNoServers =>
      'Tidak ada server Plex yang ditemukan di akun ini';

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
  String get gameOrientation => 'Orientasi Game';

  @override
  String get gameOrientationSubtitle => 'Orientasi layar saat bermain game';

  @override
  String get landscape => 'Lanskap';

  @override
  String get portrait => 'Potret';

  @override
  String get gameEmulatorSettings => 'Pengaturan emulator';

  @override
  String get gameNoCoreOptions =>
      'Core ini tidak memiliki opsi yang dapat diatur.';

  @override
  String get gameHoldToOpenMenu => 'Tahan untuk membuka menu';

  @override
  String get gameKeepPlaying => 'Lanjut Bermain';

  @override
  String get gameSaveAndExit => 'Simpan & Keluar';

  @override
  String get gameExitGame => 'Keluar dari Game';

  @override
  String get gameSavingBeforeExit => 'Menyimpan…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Gagal menyimpan status. Tetap bermain.';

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
  String get seriesStatusUnreleased => 'Belum Tayang';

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
  String get uiScaleGrandparents => 'Kakek-Nenek';

  @override
  String get uiScaleGreatGrandparents => 'Buyut';

  @override
  String get scrollDirection => 'Arah Gulir';

  @override
  String get scrollDirectionVertical => 'Vertikal';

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
  String get scrollToTop => 'Gulir ke atas';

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
  String get latestComics => 'Komik Terbaru';

  @override
  String get comics => 'Komik';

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
  String get bookFormatComic => 'Komik';

  @override
  String get noBooksFound => 'Tidak ada buku yang ditemukan untuk penulis ini.';

  @override
  String get noBooksFoundDescription =>
      'Pustaka ini belum memiliki buku, buku audio, atau komik.';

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
  String get additionalParts => 'Bagian Tambahan';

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
  String get finalizingDownload => 'Menyelesaikan…';

  @override
  String get queuedDownload => 'Dalam Antrean';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi dalam antrean',
      one: '1 lagi dalam antrean',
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
  String get goToAlbumOrArtist => 'Buka Album atau Artis';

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
    return 'Penghapusan gagal dengan kesalahan berikut: $error';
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
  String get noOtherAudioTracks => 'Tidak ada trek audio lain';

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
  String get searchingSubtitles => 'Mencari subtitle…';

  @override
  String get fetchingSubtitles => 'Mengambil subtitle';

  @override
  String get downloadingSubtitle => 'Mengunduh subtitle…';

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
  String get downloadQualityHigh => 'Tinggi';

  @override
  String get downloadQualityMedium => 'Sedang';

  @override
  String get downloadQualityLow => 'Rendah';

  @override
  String get downloadQualityMobile => 'Seluler';

  @override
  String get originalFileNoReencoding => 'File asli, tanpa re-encoding';

  @override
  String get originalFilesNoReencoding => 'File asli, tanpa re-encoding';

  @override
  String get noEpisodesLoaded => 'Tidak ada episode yang dimuat';

  @override
  String get downloadScopeTitle => 'Pilih yang Akan Diunduh';

  @override
  String get downloadAllEpisodes => 'Semua Episode';

  @override
  String get downloadUnwatchedEpisodes => 'Semua Episode yang Belum Ditonton';

  @override
  String get downloadAllMovies => 'Semua Film';

  @override
  String get downloadUnwatchedMovies => 'Semua Film yang Belum Ditonton';

  @override
  String get downloadAllItems => 'Semua Item';

  @override
  String get downloadUnwatchedItems => 'Semua Item yang Belum Ditonton';

  @override
  String get downloadScopeLoading => 'Memuat item...';

  @override
  String get downloadScopeLoadFailed => 'Gagal memuat item untuk diunduh';

  @override
  String downloadEstimateTotal(String size) {
    return 'Total ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received dari $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Total $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count tidak diketahui';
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
  String get starring => 'DIBINTANGI';

  @override
  String get directors => 'PARA SUTRADARA';

  @override
  String get writer => 'PENULIS';

  @override
  String get writers => 'PENULIS';

  @override
  String get episodeDirector => 'Sutradara Episode';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Sutradara Episode)';
  }

  @override
  String get episodeWriter => 'Penulis Episode';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Penulis Episode)';
  }

  @override
  String get guestStar => 'Bintang Tamu';

  @override
  String guestStarWithRole(String role) {
    return '$role (Bintang Tamu)';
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
  String get shuffleAll => 'Acak Semua';

  @override
  String get shuffleAllMusic => 'Acak semua musik';

  @override
  String get carSignInPrompt => 'Masuk ke Moonfin di ponsel Anda';

  @override
  String get carServerUnreachable => 'Tidak dapat menjangkau server Anda';

  @override
  String get carListenNow => 'Dengarkan Sekarang';

  @override
  String get carRecentlyPlayed => 'Baru Diputar';

  @override
  String get carInstantMix => 'Mix Instan';

  @override
  String downloadsCount(int count) {
    return '$count unduhan';
  }

  @override
  String get perfectMatch => 'Cocok sempurna';

  @override
  String get aiTranslated => 'Terjemahan AI';

  @override
  String get machineTranslated => 'Terjemahan Mesin';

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
  String get playerQueue => 'Antrean Pemutaran';

  @override
  String get playerPreviousQueueItem => 'Item antrean sebelumnya';

  @override
  String get playerNextQueueItem => 'Item antrean berikutnya';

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
  String get unknownSize => 'Ukuran Tidak Diketahui';

  @override
  String get unknownCodec => 'Codec Tidak Diketahui';

  @override
  String get playbackInformation => 'Informasi Pemutaran';

  @override
  String get showMpvStats => 'Tampilkan Statistik mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Sembunyikan Statistik mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Tampilkan Statistik Pemutaran';

  @override
  String get hidePlaybackStats => 'Sembunyikan Statistik Pemutaran';

  @override
  String get playbackStatsNetworkActivity => 'Aktivitas Jaringan';

  @override
  String get playbackStatsBufferHealth => 'Kondisi Buffer';

  @override
  String get playbackStatsBufferMemory => 'Memori Buffer';

  @override
  String get playbackStatsRebuffers => 'Buffering Ulang';

  @override
  String get keyboardShortcutsTitle => 'Pintasan Keyboard';

  @override
  String get keyboardShortcutsSubtitle =>
      'Tombol untuk aplikasi, pemutar video, dan pembaca';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Tekan ? atau F1 saat video diputar untuk melihat daftar ini tanpa keluar dari pemutar.';

  @override
  String get keyboardShortcutsSectionApp => 'Di Mana Saja';

  @override
  String get keyboardShortcutsSectionAppScope => 'Di layar mana saja';

  @override
  String get keyboardShortcutsSectionPlayer => 'Pemutar Video';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Saat video terbuka, diputar, atau dijeda';

  @override
  String get keyboardShortcutsSectionReader => 'Pembaca Buku dan Komik';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Saat membaca buku atau komik';

  @override
  String get keyNameArrowKeys => 'Tombol Panah';

  @override
  String get keyNameSpace => 'Spasi';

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
  String get keyNameEnd => 'Selesai';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Roda gulir';

  @override
  String get shortcutMoveFocus => 'Berpindah antaritem';

  @override
  String get shortcutActivate => 'Buka item yang dipilih';

  @override
  String get shortcutGoBack => 'Kembali';

  @override
  String get shortcutToggleFullscreen =>
      'Aktifkan atau nonaktifkan layar penuh';

  @override
  String get shortcutQuit => 'Keluar dari Moonfin';

  @override
  String get shortcutPlayPause => 'Putar atau jeda';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Tampilkan kontrol, atau putar/jeda jika sudah tampil';

  @override
  String get shortcutSeekBack => 'Mundur (tahan untuk lompatan lebih jauh)';

  @override
  String get shortcutSeekForward => 'Maju (tahan untuk lompatan lebih jauh)';

  @override
  String get shortcutVolumeUp => 'Naikkan volume';

  @override
  String get shortcutVolumeDown => 'Turunkan volume';

  @override
  String get shortcutMute => 'Bisukan atau aktifkan suara';

  @override
  String get shortcutToggleSubtitles => 'Aktifkan atau nonaktifkan subtitle';

  @override
  String get shortcutSlower => 'Perlambat';

  @override
  String get shortcutFaster => 'Percepat';

  @override
  String get shortcutPlaybackInfo => 'Tampilkan informasi pemutaran';

  @override
  String get shortcutMpvStats => 'Aktifkan atau nonaktifkan statistik mpv';

  @override
  String get shortcutRecropBlackBars => 'Potong ulang bilah hitam';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Keluar dari layar penuh, atau hentikan jika tidak dalam layar penuh';

  @override
  String get shortcutHideControls => 'Sembunyikan kontrol';

  @override
  String get shortcutStopPlayback => 'Hentikan pemutaran';

  @override
  String get shortcutNextItem => 'Item berikutnya';

  @override
  String get shortcutPreviousItem => 'Item sebelumnya';

  @override
  String get shortcutSkipSegment => 'Lewati intro atau kredit saat ditampilkan';

  @override
  String get shortcutShowShortcuts => 'Tampilkan daftar ini';

  @override
  String get shortcutNextPage => 'Halaman berikutnya';

  @override
  String get shortcutPreviousPage => 'Halaman sebelumnya';

  @override
  String get shortcutScrollPage => 'Gulir halaman (e-book)';

  @override
  String get shortcutFirstPage => 'Halaman pertama, atau awal bab';

  @override
  String get shortcutLastPage => 'Halaman terakhir, atau akhir bab';

  @override
  String get shortcutZoom => 'Perbesar atau perkecil (komik)';

  @override
  String get shortcutResetZoom => 'Atur ulang zoom (komik)';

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
  String get videoRenderer => 'Perender Video';

  @override
  String get videoRendererDescription =>
      'Jendela asli menghasilkan gerakan paling mulus dan mengirim HDR apa adanya ke layar. Coba opsi lain jika video bermasalah.';

  @override
  String get videoRendererNativeWindow => 'Jendela asli (disarankan)';

  @override
  String get videoRendererNativeHdrOnly => 'Jendela asli hanya untuk HDR';

  @override
  String get videoRendererInApp => 'Dalam aplikasi (lama)';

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
  String get bookReadingUnavailableTitle =>
      'Buku tidak dapat dibaca di Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Buka di Moonfin pada ponsel, tablet, atau komputer untuk membacanya. Buku audio tetap dapat diputar di sini.';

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
  String get noProgramData => 'Tidak ada data program';

  @override
  String get liveBadge => 'LANGSUNG';

  @override
  String get liveTvJumpToLive => 'Ke Siaran Langsung';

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
    return 'Rekaman serial berikutnya: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Rekaman serial sudah dijadwalkan, tetapi panduan tidak memiliki episode mendatang';

  @override
  String get seriesRecordingSkipsShowing =>
      'Rekaman serial akan melewati penayangan ini';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Episode mana yang ingin direkam?';

  @override
  String get seriesRecordingAllEpisodes => 'Semua Episode';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Semua tayangan, termasuk tayangan ulang';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Episode yang Belum Direkam';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Melewati episode yang sudah ada di pustaka Anda dan merekam setiap episode sekali';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Hanya Episode Baru';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Hanya penayangan perdana, tanpa tayangan ulang';

  @override
  String get seriesRecordingSettings => 'Pengaturan Serial';

  @override
  String get seriesRecordingUpdated => 'Rekaman serial diperbarui';

  @override
  String get failedToUpdateSeriesRecording =>
      'Tidak dapat memperbarui rekaman serial';

  @override
  String get recordCurrentEpisode => 'Rekam Episode Ini';

  @override
  String get recordCurrentProgram => 'Rekam Acara Ini';

  @override
  String get cancelCurrentRecording => 'Batalkan Rekaman Ini';

  @override
  String get cancelRecordingAction => 'Batalkan Rekaman';

  @override
  String get programSetToRecord => 'Program dijadwalkan untuk direkam';

  @override
  String get recordingCancelled => 'Rekaman dibatalkan';

  @override
  String get unableToCreateRecording => 'Tidak dapat membuat rekaman';

  @override
  String get recordSeries => 'Rekam Serial';

  @override
  String get seriesSetToRecord => 'Serial dijadwalkan untuk direkam';

  @override
  String get seriesRecordingCancelled => 'Rekaman serial dibatalkan';

  @override
  String get unableToCreateSeriesRecording =>
      'Tidak dapat membuat rekaman serial';

  @override
  String get watch => 'Tonton';

  @override
  String get watchChannelLive => 'Tonton Saluran Langsung';

  @override
  String get liveTvWatchFromStart => 'Tonton dari Awal';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Program ini sedang direkam, sehingga Anda dapat menontonnya dari awal.';

  @override
  String get close => 'Tutup';

  @override
  String failedToPlayChannel(String name) {
    return 'Gagal memutar $name';
  }

  @override
  String get playbackStreamLost =>
      'Pemutaran berhenti dan tidak dapat dipulihkan.';

  @override
  String get playbackVideoUnsupported =>
      'Perangkat ini tidak dapat memutar format video ini. Coba pemutar eksternal.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Menghubungkan ulang… ($attempt dari $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Menyesuaikan tampilan ke $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Memuat Stream...';

  @override
  String get playerStoppingPrevious => 'Menghentikan pemutaran sebelumnya...';

  @override
  String get playerRestoringPosition => 'Memulihkan posisi...';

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
    return 'Masih mencari di $sources';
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
  String get activeDownloads => 'Unduhan Aktif';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used dari $limit';
  }

  @override
  String get savedMediaSelectItems => 'Pilih item';

  @override
  String get savedMediaNoDownloads => 'Belum ada yang disimpan';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Unduhan yang Anda mulai akan muncul di sini dan dapat diputar tanpa koneksi.';

  @override
  String get savedMediaNoActiveDownloads => 'Tidak ada unduhan saat ini';

  @override
  String get savedMediaNoResults =>
      'Tidak ada unduhan yang cocok dengan pencarian tersebut';

  @override
  String get savedMediaPlayFromStart => 'Putar dari awal';

  @override
  String get savedMediaGoToDetails => 'Buka detail';

  @override
  String get savedMediaDeleteDownload => 'Hapus unduhan';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Hapus $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count episode',
      one: 'Hapus 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Buka serial';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Putar episode berikutnya yang belum ditonton';

  @override
  String get savedMediaRead => 'Sudah Dibaca';

  @override
  String get savedMediaCancelDownload => 'Batalkan unduhan';

  @override
  String get sortBySize => 'Ukuran';

  @override
  String get sortByName => 'Nama';

  @override
  String get sortByDateAdded => 'Tanggal ditambahkan';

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
  String get settingsSearchHint => 'Cari pengaturan';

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
  String get focusColorThemeDefault => 'Default Tema';

  @override
  String get watchedIndicators => 'Indikator Tontonan';

  @override
  String get showPosterLabels => 'Label Poster';

  @override
  String get showPosterLabelsSubtitle =>
      'Tampilkan label pada poster, seperti 4K atau HDR.';

  @override
  String get always => 'Selalu';

  @override
  String get mixedRowsOnly => 'Hanya baris campuran';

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
  String get loadingAnimation => 'Animasi Pemuatan';

  @override
  String get loadingAnimationDescription =>
      'Sesuaikan animasi pemuatan yang digunakan di seluruh Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Konfigurasi Animasi Pemuatan';

  @override
  String get loadingAnimationImage => 'Gambar';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Pelari';

  @override
  String get loadingAnimationImageMoonPhases => 'Fase Bulan';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fase Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fase Neonfin';

  @override
  String get loadingAnimationSize => 'Ukuran Animasi';

  @override
  String get loadingAnimationSizeThumbnail => 'Thumbnail';

  @override
  String get loadingAnimationSizeSmall => 'Kecil';

  @override
  String get loadingAnimationSizeMedium => 'Sedang';

  @override
  String get loadingAnimationSizeLarge => 'Besar';

  @override
  String get loadingAnimationPosition => 'Posisi Animasi';

  @override
  String get loadingAnimationPositionTopLeft => 'Atas-Kiri';

  @override
  String get loadingAnimationPositionTopCenter => 'Atas-Tengah';

  @override
  String get loadingAnimationPositionTopRight => 'Atas-Kanan';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Tengah-Kiri';

  @override
  String get loadingAnimationPositionMiddle => 'Tengah';

  @override
  String get loadingAnimationPositionMiddleRight => 'Tengah-Kanan';

  @override
  String get loadingAnimationPositionBottomLeft => 'Bawah-Kiri';

  @override
  String get loadingAnimationPositionBottomCenter => 'Bawah-Tengah';

  @override
  String get loadingAnimationPositionBottomRight => 'Bawah-Kanan';

  @override
  String get loadingAnimationPositionBouncing => 'Memantul';

  @override
  String get loadingAnimationSpeed => 'Kecepatan Animasi';

  @override
  String get loadingAnimationSpeedSlow => 'Lambat';

  @override
  String get loadingAnimationSpeedModerate => 'Sedang';

  @override
  String get loadingAnimationSpeedFast => 'Cepat';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Tampilkan Teks';

  @override
  String get loadingAnimationPreview => 'Pratinjau';

  @override
  String get snow => 'Salju';

  @override
  String get fireworks => 'Kembang Api';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Daun Berguguran';

  @override
  String get seasonalChristmas => 'Natal';

  @override
  String get seasonalPetals => 'Kelopak Musim Semi';

  @override
  String get seasonalFireflies => 'Kunang-Kunang';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Kepadatan';

  @override
  String get seasonalDensityLight => 'Ringan';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Lebat';

  @override
  String get seasonalFollower => 'Pengikut Fokus';

  @override
  String get seasonalFollowerDescription =>
      'Ornamen hari raya, seperti planchette Halloween, mengikuti item yang Anda pilih di Beranda';

  @override
  String get seasonalFollowerPointerDescription =>
      'Ikon musiman, seperti planchette Halloween, menggantikan penunjuk mouse di Beranda';

  @override
  String get seasonalRow => 'Baris Musiman';

  @override
  String get seasonalRowDescription =>
      'Tampilkan baris film liburan dari pustaka Anda, beserta saran dari Seerr jika tersedia.';

  @override
  String get seasonalRowSubtitle => 'Musiman';

  @override
  String get seasonalRowCountry => 'Negara';

  @override
  String get seasonalRowCountryAuto => 'Otomatis';

  @override
  String get countryUnitedStates => 'Amerika Serikat';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Lainnya';

  @override
  String get seasonalRowHolidays => 'Hari Libur';

  @override
  String get seasonalRowHolidaysHint =>
      'Hapus centang pada hari libur untuk menyembunyikan barisnya.';

  @override
  String get seasonalRowAllYear => 'Tampilkan Sepanjang Tahun';

  @override
  String get seasonalRowAllYearDescription =>
      'Tampilkan juga baris hari libur di luar tanggalnya, dengan pilihan yang dicentang berbeda setiap hari.';

  @override
  String get holidayNewYear => 'Tahun Baru';

  @override
  String get holidayValentines => 'Hari Valentine';

  @override
  String get holidayEaster => 'Paskah';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Film Natal';

  @override
  String get holidayLunarNewYear => 'Tahun Baru Imlek';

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
  String get detailsBackgroundOpacity => 'Opasitas Latar Belakang';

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
  String get cropBlackBars => 'Potong Bilah Hitam';

  @override
  String get settingsCropBlackBarsDescription =>
      'Deteksi bilah letterbox bawaan setelah pemutaran dimulai, potong, lalu penuhi layar. Potong ulang dari tombol zoom pemutar.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval Pemotongan Ulang';

  @override
  String get cropBlackBarsOnce => 'Sekali di awal';

  @override
  String get cropBlackBarsEverySecond => 'Setiap detik';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Ikuti perubahan rasio aspek selama pemutaran.';

  @override
  String get playerRecroppingBlackBars => 'Memotong ulang bilah hitam';

  @override
  String get playerBlackBarsCropped => 'Bilah hitam telah dipotong';

  @override
  String get playerNoBlackBarsFound => 'Tidak ada bilah hitam yang ditemukan';

  @override
  String get playerBlackBarsNotDetected =>
      'Tidak dapat mendeteksi bilah hitam. Coba lagi pada adegan yang lebih terang';

  @override
  String get stretch => 'Rentangkan';

  @override
  String get refreshRateSwitching => 'Peralihan Refresh Rate';

  @override
  String get disabled => 'Dinonaktifkan';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Deteksi Otomatis';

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
  String get trickplayDisplayStyleSingle => 'Thumbnail Tunggal';

  @override
  String get trickplayDisplayStyleStrip => 'Deret Thumbnail';

  @override
  String get trickplayModeFull => 'Layar Penuh';

  @override
  String get trickplaySettingsPreviewHint =>
      'Seret penggeser untuk melihat pratinjau posisi putar';

  @override
  String get trickplayPreviewScale => 'Ukuran Pratinjau';

  @override
  String get trickplayVerticalOffset => 'Jarak dari Bilah Progres';

  @override
  String get trickplayFollowScrubPosition => 'Ikuti Posisi Geser';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Pratinjau bergeser mengikuti bilah progres saat Anda menggeser, alih-alih tetap di tengah';

  @override
  String get trickplayPauseWhileScrubbing => 'Jeda Saat Menggeser';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Pemutaran dijeda saat Anda menggeser dan dilanjutkan saat Anda menekan putar. Nonaktifkan agar pemutaran tetap berjalan dan langsung melompat ke posisi baru';

  @override
  String get showDescriptionOnPause => 'Tampilkan Deskripsi saat Jeda';

  @override
  String get dimVideoShowOverview =>
      'Redupkan video dan tampilkan teks ikhtisar saat dijeda';

  @override
  String get showChapterMarkers => 'Penanda Bab';

  @override
  String get showChapterMarkersDescription =>
      'Tandai awal setiap bab di bilah geser';

  @override
  String get osdLockButton => 'Tombol Kunci OSD';

  @override
  String get osdLockButtonDescription =>
      'Tampilkan tombol kunci yang memblokir input sentuh hingga ditekan lama';

  @override
  String get playerSwipeGestures => 'Geser Volume dan Kecerahan';

  @override
  String get playerSwipeGesturesDescription =>
      'Geser ke atas atau bawah di pemutar untuk mengubah kecerahan di kiri dan volume di kanan';

  @override
  String get playerSwipeSeek => 'Geser untuk Maju/Mundur';

  @override
  String get playerSwipeSeekDescription =>
      'Geser ke kiri atau kanan di pemutar untuk mundur atau maju saat kontrol disembunyikan';

  @override
  String get invertGestureIndicators => 'Balik Indikator Gestur';

  @override
  String get invertGestureIndicatorsDescription =>
      'Tampilkan indikator visual kecerahan dan volume di sisi layar yang sama atau berlawanan dari arah geser';

  @override
  String get gestureIndicatorSame => 'Sama';

  @override
  String get gestureIndicatorInverted => 'Terbalik';

  @override
  String get osdButtons => 'Tombol Pemutar';

  @override
  String get osdButtonsDescription =>
      'Pilih tombol yang ditampilkan di pemutar';

  @override
  String get osdButtonsSectionDescription =>
      'Kontrol pemutaran selalu ditampilkan. Sisanya bebas Anda atur, dan setiap jenis perangkat menyimpan daftarnya sendiri.';

  @override
  String get detailButtons => 'Tombol Aksi';

  @override
  String get detailButtonsDescription =>
      'Pilih tombol yang ditampilkan di layar detail';

  @override
  String get detailButtonsSectionDescription =>
      'Putar selalu di urutan pertama dan tombol yang dikunci selalu ditampilkan. Sisanya bebas Anda atur, dan setiap jenis perangkat menyimpan daftarnya sendiri.';

  @override
  String get actionButtonsOnScreen => 'Tombol Aksi di Layar';

  @override
  String get actionButtonsOnScreenDescription =>
      'Sesuaikan jumlah tombol tindakan yang tampil sebelum masuk ke menu Tindakan Lainnya.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage menampilkan maksimal 5 tombol, Quick Look 6 tombol, dan Frost 5 atau 6 tombol tergantung layar. Sisanya ada di menu Lainnya.';

  @override
  String get actionButtonsOnScreenAuto => 'Otomatis (Default Tema)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Putar saja)';

  @override
  String get actionButtonsOnScreenAll => 'Semua (Gulir Horizontal)';

  @override
  String get detailMetadata => 'Baris Metadata';

  @override
  String get detailMetadataDescription =>
      'Pilih dan atur urutan metadata yang ditampilkan di layar detail';

  @override
  String get detailMetadataSectionDescription =>
      'Aktifkan atau nonaktifkan item metadata, lalu atur urutan tampilnya di layar detail. Setiap jenis perangkat menyimpan daftarnya sendiri.';

  @override
  String get detailMetadataYear => 'Tahun Rilis';

  @override
  String get detailMetadataParentalRating => 'Batas Usia';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Durasi & Musim';

  @override
  String get detailMetadataStatus => 'Status Seri';

  @override
  String get detailMetadataStatusSubtitle =>
      'Menampilkan apakah serial berlanjut, tamat, atau kembali';

  @override
  String get detailMetadataGenres => 'Genre';

  @override
  String get detailMetadataSeerrAvailability => 'Ketersediaan Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Menampilkan status permintaan dan ketersediaan media dari Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Episode Mendatang';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Menggunakan Sonarr dan TMDB untuk menampilkan tanggal rilis mendatang';

  @override
  String get detailSections => 'Bagian';

  @override
  String get detailSectionsDescription =>
      'Pilih bagian layar Detail yang ingin ditampilkan';

  @override
  String get detailSectionsScreenDescription =>
      'Hanya bagian yang didukung gaya layar Detail saat ini yang ditampilkan. Menyembunyikan salah satu bagian akan menyembunyikannya di semua gaya yang memilikinya.';

  @override
  String get detailSectionGroupHeader => 'Header';

  @override
  String get detailSectionGroupSections => 'Bagian';

  @override
  String get detailSectionGroupPerson => 'Halaman Orang';

  @override
  String get detailSectionGroupCollection => 'Halaman koleksi';

  @override
  String get detailSectionGroupOther => 'Lainnya';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Menampilkan judul sebagai teks saat nonaktif';

  @override
  String get detailSectionTagline => 'Tagline';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Lencana Versi';

  @override
  String get detailSectionUpNext => 'Berikutnya';

  @override
  String get detailSectionLyrics => 'Lirik';

  @override
  String get detailSectionCast => 'Transmisikan';

  @override
  String get detailSectionCastSubtitle => 'Juga di halaman koleksi';

  @override
  String get detailSectionCrew => 'Sutradara & penulis';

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
  String get detailSectionMoreLikeThisSubtitle => 'Juga album dan artis serupa';

  @override
  String get detailSectionMoreEpisodes => 'Episode Lainnya';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Di halaman episode';

  @override
  String get detailSectionMediaInfo => 'Info Media';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'File, stream, dan pemeriksaan Putar Langsung';

  @override
  String get detailSectionSeerrGenresTags => 'Genre & Tag';

  @override
  String get detailSectionSeerrStats => 'Statistik';

  @override
  String get detailSectionSeerrStreaming => 'Layanan streaming';

  @override
  String get seerrStreamingOn => 'Streaming di';

  @override
  String get detailSectionSeerrRecommendations => 'Rekomendasi';

  @override
  String get detailSectionSeerrSimilar => 'Judul serupa';

  @override
  String get detailSectionSeerrCollection => 'Banner koleksi';

  @override
  String get detailSectionSeerrPersonAppearances => 'Filmografi';

  @override
  String get detailSectionSeerrPersonCrew => 'Kredit kru';

  @override
  String get detailSectionPersonPagesSubtitle => 'Di halaman orang';

  @override
  String get detailSectionBiography => 'Biografi';

  @override
  String get detailSectionBirthplace => 'Tempat Lahir';

  @override
  String get detailSectionPersonLinks => 'Tautan';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB, dan media sosial';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Ditampilkan di halaman yang dialihkan Minimalist ke Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Penampilan Tamu';

  @override
  String get detailSectionMusicVideos => 'Video Musik';

  @override
  String get detailSectionPlaylistOrder => 'Urutan Daftar Putar';

  @override
  String get detailSectionBookGenres => 'Genre buku';

  @override
  String get detailSectionPhotoExif => 'Detail foto';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Berikutnya: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Hari ini';

  @override
  String get upcomingEpisodeTomorrow => 'Besok';

  @override
  String get radarrCalendarRow => 'Film Mendatang (Radarr)';

  @override
  String get sonarrCalendarRow => 'Serial TV Mendatang (Sonarr)';

  @override
  String get mergedCalendarRow => 'Rilis Mendatang';

  @override
  String get arrCalendarsRowSubtitle => 'Kalender Radarr dan Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalender Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalender Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dalam $days hari',
      one: 'Besok',
      zero: 'Hari ini',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Bioskop';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get calendarReleasePhysical => 'Fisik';

  @override
  String get upcomingCalendars => 'Kalender Mendatang';

  @override
  String get upcomingCalendarsDescription =>
      'Pilih konten yang ditampilkan pada baris Radarr dan Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Tampilkan Rilis Bioskop Mendatang';

  @override
  String get radarrCalendarShowDigital => 'Tampilkan Rilis Digital Mendatang';

  @override
  String get radarrCalendarShowPhysical => 'Tampilkan Rilis Fisik Mendatang';

  @override
  String get calendarShowReleaseDate =>
      'Tampilkan Tanggal Rilis di Layar Beranda';

  @override
  String get radarrCalendarHideDownloaded =>
      'Sembunyikan Film yang Sudah Ada di Server';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Tampilkan Informasi Episode';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Sembunyikan Episode yang Sudah Ada di Server';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Gabungkan Kalender Sonarr dan Radarr';

  @override
  String get moveUp => 'Naikkan';

  @override
  String get moveDown => 'Turunkan';

  @override
  String get buttonOrderHint =>
      'Gunakan panah untuk mengubah urutan. Pada remote, kiri dan kanan memindahkan tombol yang disorot. Menonaktifkan tombol akan memindahkannya ke paling bawah.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Hanya tampil saat Anda berada di sesi nonton bareng';

  @override
  String get orientationLock => 'Kunci Orientasi';

  @override
  String get fullscreen => 'Layar Penuh';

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
      'Pilih trek yang ditandai sebagai default oleh file sebelum mencocokkan bahasa.';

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
  String get transcodeAudioCodecs => 'Codec Audio Transkode';

  @override
  String get transcodeAudioCodecsDescription =>
      'Server mengonversi audio dalam format ini alih-alih mengirimkannya apa adanya.';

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
      'Cara audio surround terkompresi dikirim ke TV atau receiver Anda.';

  @override
  String get settingsAudioDelayDecoded => 'Penundaan Audio (Didekode)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Diterapkan ke setiap video saat perangkat ini mendekode audio. Nilai negatif membuat suara diputar lebih awal.';

  @override
  String get settingsAudioDelayPassthrough => 'Penundaan Audio (Passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Diterapkan ke setiap video saat audio diteruskan langsung ke TV atau receiver Anda. Nilai negatif membuat suara diputar lebih awal.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Nonaktif (selalu dekode di perangkat ini)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Otomatis (sesuai dukungan perangkat yang terdeteksi)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (pilih format di bawah)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Perangkat Apple Anda menentukan sendiri audio mana yang dikirim apa adanya ke receiver Anda. DTS dan TrueHD selalu didekode di perangkat terlebih dahulu.';

  @override
  String get settingsAudioPassthroughOutput => 'Output Passthrough';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Pengemas bitstream untuk koneksi HDMI. Coba pengemas aplikasi jika passthrough tidak bersuara atau bermasalah di perangkat ini.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Otomatis, pengemas sistem (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Pengemas aplikasi (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikasi (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Pengemas aplikasi khusus TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikasi (khusus TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Berfungsi di sebagian besar TV dan receiver. Mulai dari sini.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Coba ini jika passthrough tidak bersuara atau bermasalah saat memakai Otomatis.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Coba ini jika TrueHD diputar tanpa Atmos saat memakai Otomatis, tetapi format lain gagal dimulai dengan pengemas aplikasi.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekode Passthrough Tanpa Suara';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Jika output tidak dapat memutar trek passthrough dan tidak bersuara, dekode di perangkat ini sebagai gantinya.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Gabungkan semua audio yang didekode ke dua kanal.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, termasuk Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, termasuk DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, termasuk Dolby Atmos.';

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
  String get subtitleDownloadLanguages => 'Bahasa Unduhan Subtitle';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Bahasa yang dicari saat mengunduh subtitle, maksimal 5. Otomatis mencari satu bahasa berdasarkan bahasa subtitle default Anda atau video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Bahasa Subtitle Sekunder Pilihan';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Tampilkan trek subtitle kedua secara bersamaan. Menu subtitle lalu akan menanyakan trek utama atau sekunder terlebih dahulu';

  @override
  String get defaultToNoSubtitles => 'Default tanpa Subtitle';

  @override
  String get turnOffSubtitlesByDefault => 'Nonaktifkan subtitle secara default';

  @override
  String get subtitleSize => 'Ukuran Subtitle';

  @override
  String get primarySubtitleSlot => 'Trek Utama';

  @override
  String get secondarySubtitleSlot => 'Trek Sekunder';

  @override
  String get secondarySubtitleTrack => 'Subtitle Sekunder';

  @override
  String get secondaryDelayAdjustment => 'Penyesuaian Penundaan Sekunder';

  @override
  String decreaseValue(String setting) {
    return 'Kurangi $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Tingkatkan $setting';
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
  String get semiTransparentWhite => 'Putih Semitransparan';

  @override
  String get lightGray => 'Abu-Abu Muda';

  @override
  String get darkGray => 'Abu-Abu Tua';

  @override
  String get blue => 'Biru';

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
    return 'Atur ulang $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Tindakan ini menghapus profil $profile dari server dan mengembalikan semua pengaturan yang disinkronkan di perangkat ini ke default.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Tindakan ini menghapus semua profil tersimpan dari server dan mengembalikan semua pengaturan yang disinkronkan di perangkat ini ke default.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile telah diatur ulang ke default.';
  }

  @override
  String get resetRatingsTitle => 'Atur ulang rating?';

  @override
  String get resetRatingsDescription =>
      'Tindakan ini mengembalikan semua pengaturan rating ke default, termasuk sumber yang ditampilkan dan urutannya.';

  @override
  String get ratingsReset => 'Rating telah diatur ulang ke default.';

  @override
  String failedToResetProfile(String profile) {
    return 'Gagal mengatur ulang profil $profile.';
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
  String get tvOfflineDownloads => 'Aktifkan Unduhan Offline';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Tampilkan opsi unduhan di halaman item';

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
  String get sdCard => 'Kartu SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android hanya mengizinkan Moonfin menulis ke folder miliknya sendiri, dan perangkat ini tidak memiliki penyimpanan yang dapat dilepas. Aktifkan Simpan ke folder Unduhan di atas agar unduhan tersimpan di lokasi yang dapat diakses aplikasi lain.';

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
      'Transkode: Sisa Waktu Tidak Tersedia';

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
  String get showLiveTvButton => 'Tampilkan Tombol TV Langsung';

  @override
  String get showDownloadsButton => 'Tampilkan Tombol Unduhan';

  @override
  String get showLibrariesInButton => 'Tampilkan Pustaka di Toolbar';

  @override
  String get showLibrariesIndividually => 'Tampilkan Pustaka Secara Terpisah';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Tampilkan setiap pustaka sebagai tombol tersendiri di bilah navigasi, bukan di menu Pustaka';

  @override
  String get navbarAlwaysExpanded => 'Selalu Tampilkan Label Bilah Navigasi';

  @override
  String get showSeerrButton => 'Tampilkan Tombol Seerr';

  @override
  String get navbarOpacity => 'Opasitas Navbar';

  @override
  String get navbarColor => 'Warna Navbar';

  @override
  String get mediaBarOverlayColor => 'Warna Lapisan';

  @override
  String get mediaBarOverlayOpacity => 'Opasitas Lapisan';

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
  String get mergeLibrariesByType => 'Gabungkan Pustaka Film dan Serial TV';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Saat pustaka multi-server aktif, tampilkan satu pustaka Film dan satu pustaka Serial TV untuk semua server. Judul yang tersedia di beberapa server hanya ditampilkan sekali.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Di $count server',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Tidak diubah di $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Baru Ditambahkan dan Dirilis';

  @override
  String get hideWatchedInRecentRows => 'Sembunyikan yang Sudah Ditonton';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Sembunyikan konten yang sudah ditonton dari baris beranda Baru Ditambahkan dan Baru Dirilis.';

  @override
  String get mergeRecentRowsByType =>
      'Gabungkan Baris Terbaru berdasarkan Jenis';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Gabungkan pustaka terpisah dengan jenis yang sama untuk baris beranda Baru Ditambahkan dan Baru Dirilis.';

  @override
  String get libraryView => 'Tampilan Pustaka';

  @override
  String get libraryStyle => 'Gaya Pustaka Video';

  @override
  String get libraryStyleDescription =>
      'Klasik adalah header asli dengan tombol ikon. Modern menempatkan pencarian serta tombol berlabel untuk urutkan, kelompokkan, dan filter dalam satu bilah. Tertambat memindahkan kontrol dan indeks huruf ke panel samping.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasik adalah header asli dengan tombol ikon. Modern menambahkan chip berlabel untuk urutkan, kelompokkan, dan filter di bawah pencarian. Tertambat menempatkan kontrol di bilah bagian bawah layar.';

  @override
  String get libraryStyleClassic => 'Klasik';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Tertambat';

  @override
  String get bookLibraryStyle => 'Gaya Pustaka Buku';

  @override
  String get bookLibraryStyleDescription =>
      'Classic adalah rak asli di bawah judul unggulan. Reading Room mengutamakan buku yang sedang Anda baca dalam kartu besar. Bookstore menampilkan seluruh pustaka dalam tampilan kisi.';

  @override
  String get bookLibraryStyleClassic => 'Klasik';

  @override
  String get bookLibraryStyleReadingRoom => 'Ruang Baca';

  @override
  String get bookLibraryStyleBookstore => 'Toko Buku';

  @override
  String get musicLibraryStyle => 'Gaya Pustaka Musik';

  @override
  String get musicLibraryStyleDescription =>
      'Classic adalah baris asli di bawah kartu Jump Back In. Quick Access dimulai dengan kisi album dan daftar putar terbaru Anda. Immersive diawali dengan album yang sedang Anda dengarkan.';

  @override
  String get musicLibraryStyleClassic => 'Klasik';

  @override
  String get musicLibraryStyleQuickAccess => 'Akses Cepat';

  @override
  String get musicLibraryStyleImmersive => 'Imersif';

  @override
  String get jumpBackIn => 'Dengarkan Kembali';

  @override
  String get yourPlaylists => 'Daftar Putar Anda';

  @override
  String get fromThisAlbum => 'Dari Album Ini';

  @override
  String get searchMusic => 'Cari Musik';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seri',
      one: '1 seri',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count sedang berlangsung';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jelajahi semua $count judul',
      one: 'Jelajahi 1 judul',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Cari buku';

  @override
  String get libraryShowLabel => 'Tampilkan';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Lompat ke Huruf';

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
  String get libraryOrder => 'Urutan Pustaka';

  @override
  String get libraryOrderSubtitle => 'Pilih urutan pustaka Anda';

  @override
  String get libraryOrderDescription =>
      'Pustaka Anda muncul dalam urutan ini di Media Saya, baris yang baru ditambahkan, dan bilah navigasi. Urutan ini disimpan ke akun server Anda, sehingga aplikasi lain tempat Anda masuk juga menggunakannya.';

  @override
  String get libraryOrderTvHint =>
      'Tekan kiri atau kanan untuk memindahkan pustaka yang disorot.';

  @override
  String get libraryOrderSaveFailed => 'Gagal menyimpan urutan pustaka';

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
  String get peekHomeRows => 'Intip Baris Beranda';

  @override
  String get peekHomeRowsDescription =>
      'Tampilkan separuh atas baris pertama di bagian bawah bilah media';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Nonaktif';

  @override
  String get mediaBarModeBookshelf => 'Rak Buku';

  @override
  String get mediaBarModeGallery => 'Galeri';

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
  String get mediaBarSourceType => 'Sumber';

  @override
  String get mediaBarSourceRandom => 'Acak';

  @override
  String get mediaBarSortOrder => 'Urutan';

  @override
  String get mediaBarSortOrderDescription =>
      'Urutan tampilan slide bilah media yang dipilih';

  @override
  String get mediaBarSortDefault => 'Default Sumber';

  @override
  String get mediaBarSortRandom => 'Acak';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Tanggal Ditambahkan (Terbaru Dulu)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Tanggal Ditambahkan (Terlama Dulu)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Tanggal Rilis (Terbaru Lebih Dulu)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Tanggal Rilis (Terlama Lebih Dulu)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner Rilis Baru';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Lama waktu episode tetap dianggap baru setelah tayang.';

  @override
  String get mediaBarNewSeries => 'Serial Baru';

  @override
  String get mediaBarNewSeason => 'Musim Baru';

  @override
  String get mediaBarNewEpisode => 'Episode Baru';

  @override
  String get mediaBarNewEpisodes => 'Episode Baru';

  @override
  String get mediaBarNewMovie => 'Film Baru';

  @override
  String get mediaBarNewReleasesSection => 'Rilis Baru';

  @override
  String get mediaBarSourceNewReleasesAll => 'Rilis Baru';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Tandai serial, musim, episode, dan film baru.';

  @override
  String get mediaBarNewReleaseKinds => 'Label';

  @override
  String get mediaBarNewEpisodeDays => 'Periode Episode Baru';

  @override
  String get mediaBarNewMovieDays => 'Periode Film Baru';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Berapa lama sebuah film dianggap baru setelah dirilis. Film bioskop sering masuk ke server beberapa saat setelah rilis, jadi atur lebih lama dibandingkan episode.';

  @override
  String get mediaBarNewMovieDetail => 'Tampilkan Tagline';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Di bawah label Film Baru, tampilkan tagline film. Jika tidak ada, label akan tampil sendiri.';

  @override
  String get mediaBarFollowedFirst => 'Serial yang Diikuti di Awal';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serial yang sudah Anda mulai atau tandai sebagai favorit ditampilkan lebih dulu.';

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
  String get trailerVolume => 'Volume Trailer';

  @override
  String get trailerVolumeDescription =>
      'Volume pemutaran trailer di bilah media';

  @override
  String get trailerCaptions => 'Subtitle Trailer';

  @override
  String get trailerCaptionsDescription =>
      'Tampilkan subtitle pada trailer YouTube';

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
  String get previewVolume => 'Volume Pratinjau';

  @override
  String get previewVolumeDescription =>
      'Tingkat volume pemutaran pratinjau media di kartu';

  @override
  String get latestMedia => 'Media Terbaru';

  @override
  String get recentlyReleased => 'Baru Dirilis';

  @override
  String get recentlyReleasedSeriesType =>
      'Urutkan Serial Baru Rilis berdasarkan';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Urutkan baris Beranda Serial Baru Rilis berdasarkan tanggal tayang serial, musim terbaru, atau episode terbaru';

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
  String get favoriteChannels => 'Saluran Favorit';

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
  String get continueWatchingDefaultAction => 'Aksi Default';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Tindakan saat memilih item di Lanjutkan Menonton atau Berikutnya';

  @override
  String get goToDetailsScreen => 'Buka Detail';

  @override
  String get playImmediately => 'Langsung putar';

  @override
  String get nextUpMaxDays => 'Hari maksimal di Berikutnya';

  @override
  String get nextUpMaxDaysDescription =>
      'Lama serial tetap tampil di Berikutnya setelah terakhir Anda tonton';

  @override
  String daysValue(int days) {
    return '$days hari';
  }

  @override
  String get fullScreenRows => 'Baris Beranda Diperluas';

  @override
  String get fullScreenRowsDescription =>
      'Batasi baris beranda ke 1 baris per layar';

  @override
  String get homeRowsPadding => 'Jarak Baris';

  @override
  String get homeRowsPaddingDescription =>
      'Sesuaikan jarak antarbaris di beranda';

  @override
  String get homeRowsPaddingClassic => 'Jarak Baris Klasik';

  @override
  String get homeRowsPaddingModern => 'Jarak Baris Modern';

  @override
  String get homeRowsGenresAndStudios => 'Genre dan Studio';

  @override
  String get homeRowsExternalLists => 'Daftar Eksternal';

  @override
  String get homeRowsStreamingServices => 'Layanan Streaming';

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
  String get pinSynced => 'PIN disinkronkan';

  @override
  String get pinResetFailed =>
      'PIN di server tidak dapat dihapus. Jika masih aktif, minta administrator server untuk menghapusnya.';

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
  String get screensaverDuringAudio => 'Tampilkan Saat Musik dan Buku Audio';

  @override
  String get screensaverDuringAudioDescription =>
      'Izinkan screensaver aktif saat audio diputar agar gambar sampul tidak tertahan di layar selama berjam-jam.';

  @override
  String get sleepAfterIdle => 'Biarkan TV Tidur Setelah';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Tutup Moonfin setelah durasi ini tanpa menekan tombol agar screensaver dan pengatur waktu tidur TV Anda dapat mengambil alih. Konten yang dijeda akan dihentikan terlebih dahulu agar titik lanjutnya tetap tersimpan.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Setelah durasi ini tanpa menekan tombol, layar akan kembali mengikuti screensaver dan pengaturan tidur Apple TV Anda. Moonfin tetap terbuka sehingga Anda dapat melanjutkan tepat dari posisi terakhir.';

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
  String get screensaverVisualComponents => 'Komponen Visual';

  @override
  String get screensaverLibraryContent => 'Konten Pustaka';

  @override
  String get screensaverBackdrop => 'Backdrop';

  @override
  String get screensaverBackdropBlack => 'Hitam';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Tenang';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Komponen Tambahan';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo Moonfin';

  @override
  String get screensaverComponentRunner => 'Pelari';

  @override
  String get screensaverComponentMovement => 'Pergerakan Komponen';

  @override
  String get screensaverComponentPosition => 'Posisi Komponen';

  @override
  String get screensaverComponentSize => 'Ukuran Komponen';

  @override
  String get screensaverSourceLibrariesDefault => 'Semua (Default)';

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
  String get mdblistWatchingNow => 'Sedang Ditonton di MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count sedang menonton';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users sedang menonton · $movies film · $shows serial';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users menonton hari ini · $movies film · $shows serial';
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
  String get moonbaseAddress => 'Alamat Moonbase';

  @override
  String get pluginConnected => 'Terhubung';

  @override
  String pluginConnectedVersion(String version) {
    return 'Terhubung, versi $version';
  }

  @override
  String get pluginSyncOn => 'Sinkronisasi aktif';

  @override
  String get pluginSyncOff => 'Sinkronisasi nonaktif';

  @override
  String get syncProfileDescription =>
      'Perangkat ini disinkronkan dengan profil yang Anda pilih hingga Anda memilih yang lain.';

  @override
  String get profileAppliesEverywhere => 'Berlaku di semua tempat';

  @override
  String get profileOverridesGlobal => 'Menimpa Global';

  @override
  String get profileThisDevice => 'Perangkat ini';

  @override
  String get profileLoad => 'Muat';

  @override
  String get profileLoadSubtitle => 'Server ke perangkat ini';

  @override
  String get profileSaveSubtitle => 'Perangkat ini ke server';

  @override
  String resetNamedProfile(String profile) {
    return 'Atur Ulang Profil $profile';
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
  String get genresAndTags => 'Genre dan Tag';

  @override
  String get seerrDiscoveryRows => 'Baris Discovery Seerr';

  @override
  String get seerrDiscoverSliders => 'Slider Jelajah Seerr';

  @override
  String get yourWatchlist => 'Daftar Tontonan Anda';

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
  String get showMissingCollectionItems =>
      'Tampilkan Item Koleksi yang Belum Ada';

  @override
  String get showMissingCollectionItemsDesc =>
      'Sertakan item yang belum tersedia di halaman Koleksi';

  @override
  String get showSeerrAvailabilityBadges =>
      'Tampilkan Lencana Ketersediaan Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Tampilkan status Seerr pada poster dan musim di seluruh aplikasi';

  @override
  String get seerrBadgeStyle => 'Gaya Lencana';

  @override
  String get seerrBadgeStyleDescription =>
      'Lencana menempatkan titik status Seerr di sudut. Banner menampilkan status di bagian atas poster.';

  @override
  String get seerrBadgeStyleBadge => 'Lencana';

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
  String get seerrNotifyNewMediaTitle => 'Media Baru Ditambahkan';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Setiap konten baru yang ditambahkan ke pustaka server';

  @override
  String get seerrTestNotification => 'Kirim Notifikasi Uji';

  @override
  String get seerrTestNotificationDesc =>
      'Verifikasi pengiriman notifikasi push di dalam aplikasi dan latar belakang';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString perangkat',
      one: '1 perangkat',
    );
    return 'Dikirim ke $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Notifikasi dalam aplikasi terkirim. Notifikasi push server tidak diaktifkan.';

  @override
  String get seerrTestNotificationFailed => 'Gagal mengirim notifikasi uji';

  @override
  String get seerrPushServerStatus => 'Push Server';

  @override
  String get seerrPushDeviceStatus => 'Push Perangkat';

  @override
  String get seerrPushDeviceRegistered => 'Terdaftar';

  @override
  String get seerrPushDeviceNotRegistered => 'Belum terdaftar';

  @override
  String get notificationsTitle => 'Notifikasi';

  @override
  String get notificationsSettingsSubtitle =>
      'Peringatan dari server Anda, jam hening, dan riwayat';

  @override
  String get notificationsSeerrLink =>
      'Pilih notifikasi permintaan, masalah, dan pustaka yang ingin Anda terima';

  @override
  String get notificationsLibrarySection => 'Pustaka';

  @override
  String get notificationsNewEpisodes => 'Episode Baru';

  @override
  String get notificationsNewEpisodesDescription =>
      'Film selalu memberi notifikasi. Serial yang Anda tonton adalah yang sudah difavoritkan atau mulai ditonton.';

  @override
  String get notificationsNewEpisodesAll => 'Semua serial';

  @override
  String get notificationsNewEpisodesWatching =>
      'Hanya serial yang saya tonton';

  @override
  String get notificationsRecordings => 'Rekaman';

  @override
  String get notificationsRecordingsSubtitle =>
      'Saat rekaman yang Anda jadwalkan selesai atau gagal';

  @override
  String get notificationsOtherSection => 'Lainnya';

  @override
  String get quietHours => 'Jam Hening';

  @override
  String get quietHoursSubtitle =>
      'Tahan notifikasi ponsel dan kirim satu ringkasan saat jam hening berakhir';

  @override
  String get quietHoursStart => 'Mulai';

  @override
  String get quietHoursEnd => 'Berakhir';

  @override
  String get notificationHistory => 'Riwayat Notifikasi';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString belum dibaca',
      one: '1 belum dibaca',
      zero: 'Tidak ada yang belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Belum ada notifikasi';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString perangkat',
      one: '1 perangkat',
    );
    return 'Terkirim ke $_temp0.';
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
      other: '$countString perangkat tidak lagi terdaftar dan telah dihapus.',
      one: '1 perangkat tidak lagi terdaftar dan telah dihapus.',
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
      other: '$countString perangkat tidak dapat dijangkau.',
      one: '1 perangkat tidak dapat dijangkau.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Notifikasi dalam aplikasi terkirim. Tidak ada perangkat yang terdaftar untuk notifikasi push.';

  @override
  String get notificationChannelGeneral => 'Umum';

  @override
  String get notificationChannelRequests => 'Permintaan baru';

  @override
  String get notificationChannelRequestUpdates => 'Pembaruan permintaan';

  @override
  String get notificationChannelIssues => 'Masalah';

  @override
  String get notificationChannelNewMedia => 'Media baru';

  @override
  String get notificationChannelReminders => 'Pengingat';

  @override
  String get notificationChannelMessages => 'Pesan server';

  @override
  String get notificationChannelWatchParty => 'Nonton bareng';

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
    return 'Mengunduh · $done / $total';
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
  String get seerrWaitingForImport => 'Diunduh, menunggu impor';

  @override
  String get seerrDownloadStalled => 'Terhenti';

  @override
  String get seerrDownloadFailed => 'Unduhan gagal';

  @override
  String get seerrImportBlocked => 'Impor diblokir';

  @override
  String get seerrNotFoundYet => 'Belum ditemukan';

  @override
  String get seerrSearchingIndexers => 'Mencari di indexer';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Belum ditemukan · dicari $when';
  }

  @override
  String get seerrNotAvailableYet => 'Belum tersedia';

  @override
  String seerrAvailableOn(String date) {
    return 'Tersedia $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Episode berikutnya $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Cari rilis lain';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service akan mengeluarkan $release dari klien unduhan, memblokirnya agar tidak diambil lagi, dan mencari rilis lain.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Dikeluarkan. $service sedang mencari rilis lain.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Gagal mengeluarkan unduhan';

  @override
  String itemsCount(int count) {
    return '$count Item';
  }

  @override
  String get seerrSettings => 'Pengaturan Seerr';

  @override
  String get requestMore => 'Minta Lagi';

  @override
  String get requestMore4k => 'Minta Lagi dalam 4K';

  @override
  String get request => 'Minta';

  @override
  String get request4k => 'Minta 4K';

  @override
  String get requested4k => '4K Diminta';

  @override
  String get cancelRequest => 'Batalkan Permintaan';

  @override
  String get cancelRequest4k => 'Batalkan Permintaan 4K';

  @override
  String get playInMoonfin => 'Putar di Moonfin';

  @override
  String get requestedByLabel => 'Diminta oleh';

  @override
  String requestedByName(String name) {
    return 'Diminta oleh $name';
  }

  @override
  String get manageRequests => 'Kelola Permintaan';

  @override
  String get watchlist => 'Daftar Tontonan';

  @override
  String get onWatchlist => 'Di Daftar Tontonan';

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
  String get removeRequest => 'Hapus Permintaan';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Permintaan gagal Anda untuk \"$title\" akan dihapus. Anda dapat memintanya lagi nanti.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Permintaan tidak dihapus. Permintaan mungkin sudah dicoba ulang atau sebagian sudah diterima.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Permintaan gagal untuk \"$title\" oleh $name akan dihapus. Pengguna dapat memintanya lagi nanti.';
  }

  @override
  String get removeFailedRequestError =>
      'Gagal menghapus permintaan. Coba lagi.';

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
    return 'Minta $type 4K';
  }

  @override
  String get submitRequest => 'Kirim Permintaan';

  @override
  String get allSeasons => 'Semua Musim';

  @override
  String get seerrSeriesContinuing =>
      'Serial Berlanjut · Musim Mendatang Dapat Diminta';

  @override
  String get seerrSeriesMatchDescription =>
      'Kami tidak dapat mencocokkan serial ini secara otomatis. Pilih yang sesuai di bawah.';

  @override
  String get seerrSeriesNoMatch =>
      'Kami tidak menemukan kecocokan untuk serial ini, jadi tidak dapat diminta.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr tidak menemukan kecocokan untuk serial ini, atau tidak dapat dihubungi. Coba lagi, atau periksa serial tersebut di Seerr.';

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
  String get issueTypeMetadata => 'Detail atau gambar';

  @override
  String get issueTypeVersion => 'Versi atau edisi salah';

  @override
  String get issueDetailsOptional => 'Detail (opsional)';

  @override
  String get issueDetailsRequiredHint =>
      'Jelaskan masalah untuk melaporkannya di kategori Lainnya.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Gunakan maksimal $max karakter.';
  }

  @override
  String get issueReportPrivate =>
      'Hanya Anda dan admin yang dapat melihat laporan Anda.';

  @override
  String get issueReportSharedWithTracker =>
      'Hanya Anda dan admin yang dapat melihat laporan Anda di Silo. Laporan juga dikirim bersama nama Anda ke pelacak masalah yang digunakan admin.';

  @override
  String get issueReported => 'Masalah dilaporkan';

  @override
  String get issueStatusDismissed => 'Dikesampingkan';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laporan',
      one: '1 laporan',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Dilaporkan oleh $name dan $count lainnya';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentar juga dikirim ke pelacak masalah yang digunakan admin server Anda.';

  @override
  String get withdrawIssueAction => 'Tarik masalah';

  @override
  String get withdrawIssueConfirm =>
      'Tarik masalah ini? Laporan dan komentar Anda akan dihapus.';

  @override
  String get deleteSiloIssueConfirm =>
      'Hapus masalah ini? Semua laporan dan linimasanya akan dihapus. Salinan di pelacak masalah tetap ada.';

  @override
  String get issueReportDisabled =>
      'Fitur laporan masalah dinonaktifkan di server ini.';

  @override
  String get issueReportUnavailable =>
      'Judul ini tidak lagi tersedia untuk Anda.';

  @override
  String get issueReportQuota =>
      'Anda memiliki terlalu banyak laporan masalah terbuka. Anda dapat melapor lagi setelah sebagian diselesaikan.';

  @override
  String get issueReportLater =>
      'Anda tidak dapat melaporkan masalah lain saat ini. Coba lagi nanti.';

  @override
  String get issueReportFailed => 'Gagal melaporkan masalah ini. Coba lagi.';

  @override
  String get issueActionFailed => 'Gagal memperbarui masalah ini. Coba lagi.';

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
      'TV Langsung memerlukan Emby Premiere. Tanpanya, server tidak akan mengimpor saluran atau merekam apa pun.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore memerlukan Emby Premiere setelah masa uji coba berakhir.';

  @override
  String get adminGeneralRunAtStartup => 'Jalankan server saat sistem dimulai';

  @override
  String get adminGeneralLaunchWebApp =>
      'Buka aplikasi web di browser saat server dimulai';

  @override
  String get adminGeneralBannerText => 'Teks banner layar Beranda';

  @override
  String get adminGeneralBannerTextHelp =>
      'Ditampilkan kepada setiap pengguna di layar Beranda';

  @override
  String get adminGeneralSectionMaintenance => 'Mode pemeliharaan';

  @override
  String get adminGeneralMaintenanceMode =>
      'Alihkan server ke mode pemeliharaan';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Pengguna hanya melihat pesan pemeliharaan.';

  @override
  String get adminGeneralMaintenanceMessage => 'Pesan pemeliharaan';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Biarkan kosong untuk menampilkan pesan umum dalam bahasa masing-masing pengguna.';

  @override
  String get adminGeneralSectionUpdates => 'Pembaruan otomatis';

  @override
  String get adminGeneralAutoUpdate => 'Perbarui server secara otomatis';

  @override
  String get adminGeneralAutoRestart =>
      'Mulai ulang otomatis untuk menerapkan pembaruan';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Server hanya dimulai ulang saat tidak ada pengguna yang aktif.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Setelah peristiwa sistem ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Memerlukan Emby Premiere setelah uji coba gratis 14 hari';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby melakukan pencadangan melalui plugin Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Plugin Backup & Restore belum terpasang. Pasang dari katalog plugin untuk mencadangkan server ini.';

  @override
  String get adminEmbyBackupNow => 'Cadangkan sekarang';

  @override
  String get adminEmbyFullBackup => 'Cadangan penuh';

  @override
  String get adminEmbyLightBackups => 'Cadangan basis data';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Pulihkan $name? Tindakan ini akan menggantikan pustaka, pengaturan, pengguna, dan kata sandi server ini, lalu server akan dimatikan setelah selesai. Anda mungkin perlu memulainya kembali secara manual.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Pulihkan ID server';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Nonaktifkan opsi ini saat Anda memulihkan cadangan yang sama ke lebih dari satu server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Pemulihan selesai dan server sedang dimatikan. Jalankan kembali jika server tidak dimulai ulang secara otomatis.';

  @override
  String get adminHiddenRemotely =>
      'Sembunyikan dari layar masuk saat terhubung dari jarak jauh';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Sembunyikan dari layar masuk di perangkat yang belum pernah digunakan untuk masuk';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Membatasi jumlah video yang dapat diputar pengguna ini secara bersamaan.';

  @override
  String get adminUnlimited => 'Tanpa batas';

  @override
  String get adminAutoRemoteQuality => 'Kualitas jarak jauh otomatis (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Digunakan dari jarak jauh saat pemutar diatur ke kualitas otomatis. Biarkan kosong untuk deteksi otomatis.';

  @override
  String get adminAllowCameraUpload => 'Izinkan Unggah Kamera';

  @override
  String get adminAllowSubtitleDownloading => 'Izinkan Unduh Subtitle';

  @override
  String get adminAllowMediaConversion => 'Izinkan Konversi Media';

  @override
  String get adminAllowSyncTranscoding =>
      'Izinkan Unduhan yang Memerlukan Transkode';

  @override
  String get adminAllowSharingPersonalItems =>
      'Izinkan Berbagi Daftar Putar dengan Pengguna Lain';

  @override
  String get adminAllowPreferenceAccess =>
      'Izinkan Mengubah Kata Sandi dan Foto Profil Sendiri';

  @override
  String get adminTagMode => 'Mode Tag';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser => 'Nama Pengguna atau Email Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Memungkinkan pengguna ini masuk dari aplikasi Emby mana saja tanpa mengetahui alamat server.';

  @override
  String get adminEmbyConnectLink => 'Tautkan';

  @override
  String get adminEmbyConnectUnlink => 'Putuskan Tautan';

  @override
  String get adminEmbyConnectLinked => 'Tertaut ke Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Undangan terkirim. Akun akan tertaut setelah undangan diterima.';

  @override
  String get adminEmbyConnectUnlinked => 'Tautan Emby Connect dihapus';

  @override
  String get adminEmbyConnectNotFound =>
      'Tidak ada akun Emby Connect dengan nama pengguna atau email tersebut.';

  @override
  String get adminLibImportPlaylists => 'Impor File Daftar Putar';

  @override
  String get adminLibExcludeFromSearch => 'Kecualikan dari Pencarian Global';

  @override
  String get adminLibForcedSubtitlesOnly => 'Hanya Unduh Subtitle Paksa';

  @override
  String get adminLibImportCollections =>
      'Impor Koleksi dari Pengunduh Metadata';

  @override
  String get adminLibThumbnailInterval => 'Interval Thumbnail Pratinjau';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Setiap $count detik';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Di penanda bab';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Simpan Thumbnail Pratinjau ke Folder Media';

  @override
  String get adminLibrarySectionMarkers => 'Penanda Intro';

  @override
  String get adminLibIntroDetection => 'Deteksi Intro';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Deteksi Intro Saat Pemindaian Pustaka';

  @override
  String get adminProviderEmbyGuide => 'Data Panduan Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Pilih daftar saluran. Jika tidak ada yang tercantum, periksa kode pos. Daftar saluran memerlukan Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Bangunkan Server untuk Rekaman';

  @override
  String get adminDrawerLiveTvChannels => 'Saluran TV Langsung';

  @override
  String get adminPageDescLiveTvChannels =>
      'Aktifkan atau nonaktifkan saluran dan atur urutannya';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Belum ada saluran. Saluran akan muncul di sini setelah tuner disiapkan dan server selesai mengimpor salurannya.';

  @override
  String get adminTranscodingHwaAdvanced => 'Lanjutan';

  @override
  String get adminTranscodingHwaHelp =>
      'Mode Lanjutan memungkinkan Anda memilih dan mengurutkan codec perangkat keras.';

  @override
  String get adminTranscodingHwDecoders => 'Dekoder Perangkat Keras Pilihan';

  @override
  String get adminTranscodingHwEncoders => 'Enkoder Perangkat Keras Pilihan';

  @override
  String get adminTranscodingTempPathHelp =>
      'Tempat transkoder menyimpan file kerja. Biarkan kosong untuk menggunakan folder data server.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Memperlambat transkode saat buffer sudah cukup untuk menurunkan penggunaan CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Menaikkan volume saat audio di-downmix. Nilai 1 mempertahankan volume asli.';

  @override
  String get adminTranscodingFontExtraction =>
      'Izinkan Ekstraksi Font Seketika';

  @override
  String get adminTranscodingMaxResolution => 'Resolusi Transkode Maksimal';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Batas untuk setiap transkode, apa pun kualitas yang diminta aplikasi.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tone Mapping pada Transkode Perangkat Lunak';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tone Mapping pada Transkode Perangkat Keras';

  @override
  String get adminTranscodingToneMapHelp =>
      'Mencegah video HDR terlihat redup dan pudar saat ditranskode.';

  @override
  String get adminNetworkingLocalAddress => 'Alamat IP Lokal';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Alamat lokal yang diberikan server ke aplikasi. Biarkan kosong untuk deteksi otomatis.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS ditangani oleh reverse proxy';

  @override
  String get adminNetworkingExternalDomain => 'Domain Eksternal';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Nama domain atau DNS dinamis untuk koneksi jarak jauh, tanpa protokol atau port. Diperlukan untuk sertifikat kustom.';

  @override
  String get adminNetworkingUpnp => 'Aktifkan Pemetaan Port Otomatis';

  @override
  String get adminNetworkingUpnpHelp =>
      'Mencoba memetakan port publik ke port lokal menggunakan UPnP. Sebagian router tidak mendukungnya.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Baca Header Proxy untuk Alamat Klien';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Menggunakan header seperti X-Forwarded-For untuk mendeteksi alamat setiap klien. Aktifkan hanya jika berada di balik reverse proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Hanya jika berisi alamat jarak jauh';

  @override
  String get adminNetworkingIpv4Only => 'Gunakan IPv4 untuk Permintaan Keluar';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Untuk saat penyedia metadata dan layanan lain tidak dapat dijangkau melalui IPv6.';

  @override
  String get adminOnePerLine => 'Satu per baris';

  @override
  String get adminStreamingStreamLimit => 'Maksimal Stream Video Bersamaan';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Jumlah video yang dapat diputar bersamaan di seluruh server. Nilai 0 berarti tanpa batas.';

  @override
  String get adminSyncJobsConversions => 'Tugas Konversi';

  @override
  String get adminSyncJobsDownloads => 'Tugas Unduhan';

  @override
  String get adminSyncJobsEmpty => 'Tidak ada tugas';

  @override
  String get adminSyncJobCancel => 'Batalkan Tugas';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Batalkan $name dan keluarkan dari daftar?';
  }

  @override
  String get adminSyncJobConverting => 'Mengonversi';

  @override
  String get adminSyncJobReady => 'Siap ditransfer';

  @override
  String get adminSyncJobTransferring => 'Mentransfer';

  @override
  String get adminSyncJobCompletedWithError => 'Selesai dengan kesalahan';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Basis Data';

  @override
  String get adminPageDescDatabase => 'Ukuran dan Pemeliharaan Cache';

  @override
  String get adminDatabaseWarning =>
      'Ini adalah opsi lanjutan. Biarkan sesuai default kecuali Anda punya alasan untuk mengubahnya.';

  @override
  String get adminDatabaseCacheSize => 'Ukuran Cache Database (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Ukuran bagian setiap file database yang disimpan server di memori. Nilai lebih besar dapat mempercepat server. Berlaku setelah dimulai ulang.';

  @override
  String get adminDatabaseOptimize =>
      'Optimalkan Database Saat Server Dimatikan';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Biasanya tidak melakukan apa pun, tetapi sesekali menjalankan analisis yang membantu kueri server. Proses mematikan server mungkin memakan waktu lebih lama.';

  @override
  String get adminDatabaseAnalysisLimit => 'Batas Baris Analisis';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Perkiraan jumlah baris dari setiap indeks yang dibaca saat langkah optimasi. Lebih banyak baris memberi hasil lebih baik, tetapi dapat memperlambat proses mematikan server.';

  @override
  String get adminDatabaseVacuum => 'Vacuum Database pada Startup Berikutnya';

  @override
  String get adminDatabaseVacuumHelp =>
      'Membangun ulang file database agar menggunakan ruang seminimal mungkin, sehingga dapat meningkatkan performa. Server tidak dapat digunakan selama proses ini dan tidak menampilkan progres, jadi jangan tutup paksa. Opsi ini akan nonaktif otomatis setelah startup tersebut.';

  @override
  String get adminDrawerCinemaIntros => 'Intro Bioskop';

  @override
  String get adminPageDescCinemaIntros => 'Trailer dan intro sebelum pemutaran';

  @override
  String get adminCinemaIntrosPlayBefore => 'Putar Intro Sebelum';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Sertakan Trailer Film Baru dan Mendatang';

  @override
  String get adminCinemaIntrosOlder => 'Sertakan Trailer Film Lama';

  @override
  String get adminCinemaIntrosLibrary =>
      'Sertakan Trailer dari Film di Pustaka Saya';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Memerlukan trailer lokal yang sudah disiapkan.';

  @override
  String get adminCinemaIntrosCount => 'Jumlah Trailer yang Diputar';

  @override
  String get adminCinemaIntrosParental => 'Kontrol Orang Tua Cerdas';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Hanya memilih trailer dengan batas usia yang sama atau lebih rendah dari tayangan yang sedang ditonton.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Hanya Putar Intro Sebelum Konten Belum Ditonton';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Hanya Putar Trailer Serupa dengan yang Sedang Ditonton';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Berdasarkan kesamaan genre, tag, studio, dan sebagainya.';

  @override
  String get adminCinemaIntrosCustom => 'Intro Kustom';

  @override
  String get adminCinemaIntrosCustomPath => 'Folder Intro Kustom';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Folder berisi video. Satu video dipilih secara acak dan diputar setelah trailer.';

  @override
  String get adminCinemaIntrosCodecPath => 'Folder Intro Codec';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Folder berisi video. Video yang nama file-nya cocok dengan codec video, codec audio, profil audio, atau tag akan diputar sebelum tayangan utama.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To dan Server DLNA';

  @override
  String get adminDlnaPlayTo => 'Aktifkan DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby dapat menemukan perangkat di jaringan Anda dan mengontrolnya dari jarak jauh.';

  @override
  String get adminDlnaServer => 'Aktifkan Server DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Memungkinkan server melakukan streaming media ke perangkat DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Pengguna Default';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Pustaka pengguna yang dapat dilihat perangkat terhubung. Profil perangkat dapat menggantinya.';

  @override
  String get adminDlnaDebugLog => 'Aktifkan Log Debug DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Menghasilkan file log berukuran besar. Aktifkan hanya saat pemecahan masalah.';

  @override
  String get adminDrawerCameraUpload => 'Unggah Kamera';

  @override
  String get adminPageDescCameraUpload => 'Tempat penyimpanan foto dari ponsel';

  @override
  String get adminCameraUploadPath => 'Folder Unggah Kamera';

  @override
  String get adminCameraUploadPathHelp =>
      'Biarkan kosong untuk menggunakan folder default. Folder kustom juga harus ditambahkan sebagai pustaka.';

  @override
  String get adminCameraUploadSubfolders =>
      'Buat Subfolder untuk Setiap Perangkat';

  @override
  String get adminDrawerConversions => 'Konversi';

  @override
  String get adminPageDescConversions => 'Media hasil konversi dan unduhan';

  @override
  String get adminConversionsTempPath => 'Folder File Sementara';

  @override
  String get adminConversionsTempPathHelp =>
      'Tempat media disimpan selama proses konversi.';

  @override
  String get adminConversionsFullSpeed => 'Konversi dengan Kecepatan Penuh';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konversi berjalan lambat secara default untuk menjaga beban tetap rendah.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Status dan kunci lisensi';

  @override
  String get adminPremiereActive => 'Premiere aktif di server ini.';

  @override
  String get adminPremiereInactive =>
      'Server ini tidak memiliki kunci Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Kunci telah diatur, tetapi tidak aktif. Mungkin salah ketik atau sudah kedaluwarsa.';

  @override
  String get adminPremiereCurrentKey => 'Kunci Saat Ini';

  @override
  String get adminPremiereNewKey => 'Kunci Baru';

  @override
  String get adminPremiereNewKeyHint =>
      'Tempel kunci dari email Emby Premiere Anda.';

  @override
  String get adminPremiereSaveKey => 'Simpan Kunci';

  @override
  String get adminPremiereRemoveKey => 'Hapus Kunci';

  @override
  String get adminPremiereKeyRejected =>
      'Emby menyimpan kunci tersebut, tetapi tidak menerimanya.';

  @override
  String get adminPremiereLoadFailed => 'Gagal memuat status Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere Diperlukan';

  @override
  String get embyPremiereRequiredBody =>
      'Fitur ini memerlukan langganan Emby Premiere aktif di server.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Fitur ini memerlukan langganan Emby Premiere aktif. Emby tetap menyimpan pengaturan ini, tetapi tidak akan menggunakannya hingga Premiere aktif.';

  @override
  String get embyPremiereLearnMore => 'Pelajari Lebih Lanjut';

  @override
  String get embyPremiereSaveAnyway => 'Tetap Simpan';

  @override
  String get embyPremiereEnterKey => 'Masukkan Kunci';

  @override
  String get adminPremiereNote =>
      'Memerlukan Emby Premiere. Server tetap menyimpan pengaturan ini, tetapi tidak akan menggunakannya hingga Premiere aktif.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Orang';

  @override
  String get adminExternalIdTypeArtist => 'Artis';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Artis Album';

  @override
  String get adminExternalIdTypeOtherArtist => 'Artis Lainnya';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grup Rilis';

  @override
  String get adminExternalIdTypeBook => 'Buku';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Akselerasi perangkat keras bisa tidak stabil di beberapa sistem. Pastikan sistem operasi dan driver video selalu terbaru, lalu kembalikan pengaturan ini ke Tidak Ada jika video berhenti diputar.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Perubahan pengaturan metadata berlaku untuk konten baru. Untuk memperbarui konten yang sudah ada, segarkan dari halaman detailnya atau segarkan pustaka.';

  @override
  String get adminLibFetcherSettings => 'Pengaturan Pengambil Data';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Opsi Gambar untuk $type';
  }

  @override
  String get adminLibFetchImages => 'Ambil Gambar';

  @override
  String get adminLibMaxBackdrops => 'Jumlah Maksimum Latar Belakang per Item';

  @override
  String get adminLibMinBackdropWidth => 'Lebar Minimum Unduhan Latar Belakang';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Kotak';

  @override
  String get adminImageTypeBoxRear => 'Kotak (Belakang)';

  @override
  String get adminImageTypeDisc => 'Cakram';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Detail Media';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'mis. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Bahasa Asli';

  @override
  String get adminMetadataFieldDateAdded => 'Tanggal ditambahkan';

  @override
  String get adminMetadataFieldArtists => 'Artis';

  @override
  String get adminMetadataFieldAlbumArtists => 'Artis Album';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Nama Serial';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Nomor Episode';

  @override
  String get adminMetadataFieldSeasonNumber => 'Nomor Musim';

  @override
  String get adminMetadataFieldTrackNumber => 'Nomor Trek';

  @override
  String get adminMetadataFieldDiscNumber => 'Nomor Cakram';

  @override
  String get adminMetadataFieldAirTime => 'Waktu Tayang';

  @override
  String get adminMetadataFieldRuntime => 'Durasi dalam Menit';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Tempat Lahir';

  @override
  String get adminMetadataFieldBirthDate => 'Tanggal Lahir';

  @override
  String get adminMetadataFieldBirthYear => 'Tahun Lahir';

  @override
  String get adminMetadataFieldDeathDate => 'Tanggal Wafat';

  @override
  String get adminMetadataFieldAspectRatio => 'Rasio Aspek Asli';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Tayang Sebelum Musim';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Tayang Setelah Musim';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Tayang Sebelum Episode';

  @override
  String get adminMetadataNamesHelp =>
      'Pisahkan beberapa nama dengan titik koma.';

  @override
  String get adminMetadataSectionRatings => 'Rating';

  @override
  String get adminMetadataItemLocked =>
      'Metadata item ini dikunci. Buka kunci sebelum Anda mengidentifikasinya.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Masukkan nama atau ID eksternal.';

  @override
  String get adminLibMetadataReaders => 'Pembaca Metadata';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Penyedia Item Serupa: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Penyedia Segmen Media';

  @override
  String get adminLibEnableLibrary => 'Aktifkan Pustaka';

  @override
  String get adminLibEnableLibraryHelp =>
      'Menonaktifkan pustaka akan menyembunyikannya dari semua tampilan pengguna.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Simpan Lirik ke Folder Media';

  @override
  String get adminLibUseCustomTagDelimiters => 'Gunakan Pemisah Tag Kustom';

  @override
  String get adminLibCustomTagDelimiters => 'Pemisah Tag Kustom';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Karakter yang digunakan sebagai pemisah tag.';

  @override
  String get adminLibDelimiterWhitelist => 'Daftar Putih Pemisah';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Item yang dikecualikan dari pemisahan tag, satu per baris.';

  @override
  String get adminLibDownloadLanguages => 'Bahasa Unduhan';

  @override
  String get adminLibraryFolderRequired =>
      'Tambahkan setidaknya satu folder ke pustaka ini.';

  @override
  String get adminRenameLibraryWarning =>
      'Mengganti nama pustaka akan menghilangkan semua metadatanya. Lanjutkan dengan hati-hati.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Keluarkan pustaka \"$name\"? File di disk tidak dihapus.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Lokasi media ini akan dikeluarkan dari pustaka:';

  @override
  String get adminRefreshMode => 'Mode Penyegaran';

  @override
  String get adminRefreshModeScan => 'Pindai File Baru dan yang Diperbarui';

  @override
  String get adminRefreshModeMissing => 'Cari Metadata yang Hilang';

  @override
  String get adminReplaceTrickplayImages => 'Ganti Gambar Trickplay yang Ada';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata disegarkan berdasarkan pengaturan dan layanan internet yang diaktifkan di dasbor.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown dari $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuner dan Panduan';

  @override
  String get adminLiveTvTabRecordings => 'Rekaman';

  @override
  String get adminLiveTvAddTuner => 'Tambah Perangkat Tuner';

  @override
  String get adminLiveTvEditTuner => 'Edit Perangkat Tuner';

  @override
  String get adminLiveTvTunerType => 'Jenis Tuner';

  @override
  String get adminLiveTvDetectDevices => 'Deteksi Perangkat Saya';

  @override
  String get adminLiveTvNoNewDevices => 'Tidak ada perangkat baru ditemukan';

  @override
  String get adminLiveTvDrmNote => 'Saluran dengan DRM tidak akan diimpor.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner disimpan';

  @override
  String get adminLiveTvDeleteTuner => 'Hapus Perangkat Tuner';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Apakah Anda yakin ingin menghapus perangkat tuner ini?';

  @override
  String get adminLiveTvDeleteProvider => 'Hapus Penyedia Panduan';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Apakah Anda yakin ingin menghapus penyedia panduan ini?';

  @override
  String get adminLiveTvProviderSaved => 'Penyedia panduan disimpan';

  @override
  String get adminLiveTvAddProvider => 'Tambah Penyedia';

  @override
  String get adminLiveTvRefreshGuide => 'Segarkan Data Panduan';

  @override
  String get adminLiveTvMapChannels => 'Petakan Saluran';

  @override
  String get adminLiveTvNoTunerChannels => 'Tidak ada saluran tuner ditemukan';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Jalur atau URL ke file XMLTV. Server membacanya dan memeriksa pembaruannya. Anda bertanggung jawab untuk membuat dan memperbarui file tersebut.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Buat akun di $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Masuk';

  @override
  String get adminLiveTvSdLineup => 'Daftar Saluran';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Pilih daftar saluran. Jika tidak ada yang tercantum, periksa nama pengguna, kata sandi, dan kode pos Anda.';

  @override
  String get adminLiveTvGuideDays => 'Jumlah Hari Data Panduan yang Diunduh';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Lebih banyak hari memungkinkan Anda menjadwalkan lebih jauh ke depan dan melihat lebih banyak jadwal acara, tetapi unduhan akan memakan waktu lebih lama. Otomatis memilih nilai berdasarkan jumlah saluran.';

  @override
  String get adminLiveTvRecordingPath => 'Jalur Rekaman Default';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Lokasi penyimpanan rekaman. Jika kosong, folder data program server akan digunakan.';

  @override
  String get adminLiveTvStartWhenPossible => 'Mulai Bila Memungkinkan';

  @override
  String get adminLiveTvStopWhenPossible => 'Berhenti Bila Memungkinkan';

  @override
  String get adminLiveTvMinutesBefore => 'menit sebelumnya';

  @override
  String get adminLiveTvMinutesAfter => 'menit setelahnya';

  @override
  String get adminLiveTvSectionGuide => 'Data Panduan';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Pengaturan Rekaman Default';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata Rekaman';

  @override
  String adminUserLastActivity(String time) {
    return 'Aktivitas terakhir $time';
  }

  @override
  String get adminCurrentPassword => 'Kata Sandi Saat Ini';

  @override
  String get adminChannelAccess => 'Akses Saluran';

  @override
  String get adminDeviceAccess => 'Akses Perangkat';

  @override
  String get adminDeleteFromAllLibraries => 'Semua pustaka';

  @override
  String get adminUserDisabledBanner =>
      'Pengguna ini dinonaktifkan. Nonaktifkan opsi Dinonaktifkan di bawah Izin agar pengguna dapat masuk kembali.';

  @override
  String get adminNewPasswordEmpty => 'Kata sandi baru tidak boleh kosong';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Waktu mulai harus sebelum waktu selesai';

  @override
  String get adminDashboardAlerts => 'Peringatan';

  @override
  String get adminSessionGoHome => 'Buka Layar Beranda';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Stream Langsung';

  @override
  String get adminPlayMethodDirectPlay => 'Putar Langsung';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'Debug';

  @override
  String get adminLogLevelInformation => 'Informasi';

  @override
  String get adminLogLevelWarning => 'Peringatan';

  @override
  String get adminLogLevelError => 'Kesalahan';

  @override
  String get adminLogLevelCritical => 'Kritis';

  @override
  String get adminLogLevelNone => 'Tidak ada';

  @override
  String get adminActivityAllUsers => 'Semua Pengguna';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Terakhir dijalankan $time, dengan durasi $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Gagal';

  @override
  String get adminTaskResultCancelled => 'Dibatalkan';

  @override
  String get adminTaskResultAborted => 'Dihentikan karena server dimatikan';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds dtk';
  }

  @override
  String get adminDeleteTaskTrigger => 'Hapus Pemicu Tugas';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Anda yakin ingin menghapus pemicu tugas ini?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Setiap $minutes menit';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Setiap $hours jam';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes menit';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours jam';
  }

  @override
  String get adminTimeLimitHours => 'Batas Waktu (Jam)';

  @override
  String get adminTranscodingDecodingFor =>
      'Aktifkan Dekode Perangkat Keras untuk';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Jumlah thread maksimum yang dapat digunakan saat transkode. Lebih sedikit thread menurunkan penggunaan CPU, tetapi mungkin terlalu lambat untuk pemutaran yang lancar.';

  @override
  String get adminTranscodingThreadMax => 'Maks';

  @override
  String get adminTranscodingFfmpegPath => 'Jalur FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg yang dijalankan server. Diatur di server, bukan di sini.';

  @override
  String get adminTranscodingAudioSeek => 'Strategi Seek Audio';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Cara server menangani audio saat Anda berpindah posisi di stream HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Potong Audio yang Disalin';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkode Audio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimum Lanjutkan Buku Audio (Menit)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Buku audio yang dihentikan sebelum waktu ini dianggap belum diputar.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Sisa Menit untuk Lanjutkan Buku Audio';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Buku audio yang dihentikan dengan sisa kurang dari jumlah menit ini dianggap sudah diputar.';

  @override
  String get adminBrandingSplashSection => 'Layar Pembuka';

  @override
  String get adminBrandingSectionWebClient => 'Klien Web';

  @override
  String get adminBrandingSplashSizeHint =>
      'Gambar kustom sebaiknya memiliki rasio aspek 16x9 dengan ukuran minimum 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Pengaturan Alamat Server';

  @override
  String get adminNetworkingSectionHttps => 'Pengaturan HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Pengaturan Akses Jarak Jauh';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protokol IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Penemuan Jaringan';

  @override
  String get adminNetworkingSectionFirewall => 'Pengaturan Firewall dan Proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Nomor Port HTTP Lokal';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Nomor port TCP untuk server HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Terima koneksi di port HTTPS. Sertifikat yang valid juga harus diatur agar ini berlaku.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Nomor Port HTTPS Lokal';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Nomor port TCP untuk server HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Menambahkan subdirektori ke URL server, misalnya https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Ikat ke Alamat Jaringan Lokal';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Mengganti alamat IP lokal server HTTP. Biarkan kosong untuk mengikat ke semua alamat. Perubahan memerlukan mulai ulang.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Alamat IP atau entri IP/netmask jaringan yang dianggap lokal untuk batas bandwidth dan akses jarak jauh. Biarkan kosong untuk menganggap semua alamat RFC1918 sebagai lokal.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Alamat IP atau nama host proxy di depan server ini. Diperlukan untuk membaca header X-Forwarded-For. Perubahan memerlukan mulai ulang.';

  @override
  String get adminNetworkingCustomCertPath => 'Jalur Sertifikat SSL Kustom';

  @override
  String get adminNetworkingCertPathHelp =>
      'Jalur ke file PKCS #12 berisi sertifikat dan kunci privat, untuk TLS di domain kustom.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Masukkan kata sandi jika sertifikat Anda memerlukannya.';

  @override
  String get adminNetworkingAllowRemote =>
      'Izinkan Koneksi Jarak Jauh ke Server Ini';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Saat nonaktif, semua koneksi jarak jauh akan diblokir.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Alamat IP atau entri IP/netmask jaringan jarak jauh. Biarkan kosong untuk mengizinkan semua alamat jarak jauh.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Mode Filter Alamat IP Jarak Jauh';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Port publik yang dipetakan ke port HTTP lokal.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Port publik yang dipetakan ke port HTTPS lokal.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Aktifkan Penemuan Otomatis';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Memungkinkan aplikasi menemukan server ini di port UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Samakan URI Server yang Dipublikasikan untuk Akses Internal dan Eksternal';

  @override
  String get adminNetworkingPublishedUri => 'URI Server yang Dipublikasikan';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Mengganti URI yang diberikan server berdasarkan antarmuka atau alamat IP klien.';

  @override
  String get adminNetworkingInternalUri => 'URI Internal';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI server yang dipublikasikan untuk akses internal.';

  @override
  String get adminNetworkingExternalUri => 'URI Eksternal';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI server yang dipublikasikan untuk akses eksternal.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'URI Lain yang Dipublikasikan';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI untuk satu subnet atau antarmuka, ditulis sebagai subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Buat dan pulihkan snapshot server Anda. Snapshot dapat mencakup database, metadata, subtitle, dan gambar trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Bergantung pada ukuran pustaka Anda, pencadangan dapat memakan waktu cukup lama.';

  @override
  String get adminBackupTasksWarningTitle => 'Tugas Terjadwal Sedang Berjalan';

  @override
  String get adminBackupTasksWarning =>
      'Hentikan tugas-tugas ini atau tunggu hingga selesai sebelum Anda membuat cadangan.';

  @override
  String get adminBackupArchiveNotFound =>
      'Server tidak dapat menemukan arsip cadangan ini.';

  @override
  String get adminRestoreInProgress => 'Pemulihan Sedang Berlangsung';

  @override
  String get adminRestoreWaitingForServer => 'Menunggu server aktif kembali.';

  @override
  String get adminRestoreSucceeded => 'Pemulihan Selesai';

  @override
  String get adminLogWatch => 'Tonton';

  @override
  String get adminLogStopWatching => 'Berhenti Menonton';

  @override
  String get adminPluginInstallConfirmTitle => 'Konfirmasi Instalasi Plugin';

  @override
  String get adminPluginInstallDisclaimer =>
      'Memasang plugin pihak ketiga mengandung risiko. Plugin mungkin berisi kode yang tidak stabil atau berbahaya, dan dapat berubah kapan saja. Hanya pasang plugin dari pembuat tepercaya, dan pahami apa yang dapat dilakukannya, seperti mengakses layanan eksternal, memperlambat pemindaian pustaka, atau menambah aktivitas latar belakang.';

  @override
  String get adminGroupOverview => 'Ikhtisar';

  @override
  String get adminGroupLibrary => 'Pustaka';

  @override
  String get adminGroupPlayback => 'Pemutaran';

  @override
  String get adminGroupPeople => 'Orang';

  @override
  String get adminGroupSystem => 'Sistem';

  @override
  String get adminAreasLabel => 'Area Admin';

  @override
  String get adminPagesLabel => 'Halaman';

  @override
  String get adminPageDescDashboard =>
      'Kondisi server, sesi, dan aktivitas terbaru';

  @override
  String get adminPageDescAnalytics => 'Ukuran pustaka, codec, dan format';

  @override
  String get adminPageDescActivity => 'Semua yang terjadi di server';

  @override
  String get adminPageDescTasks => 'Pemindaian, pembersihan, dan pemicunya';

  @override
  String get adminPageDescLibraries =>
      'Folder, pemindai, dan pengambil metadata';

  @override
  String get adminPageDescDisplay => 'Cara pustaka ditampilkan ke pengguna';

  @override
  String get adminPageDescMetadata => 'Bahasa, negara, dan gambar default';

  @override
  String get adminPageDescNfo => 'Pembacaan dan penyimpanan NFO Kodi';

  @override
  String get adminPageDescLiveTv => 'Tuner, data panduan, dan rekaman';

  @override
  String get adminPageDescTranscoding =>
      'Akselerasi perangkat keras, encoder, tone mapping';

  @override
  String get adminPageDescResume =>
      'Saat item dianggap dimulai atau sudah diputar';

  @override
  String get adminPageDescStreaming => 'Batas bitrate jarak jauh';

  @override
  String get adminPageDescTrickplay => 'Thumbnail pratinjau seek';

  @override
  String get adminPageDescUsers => 'Akun, akses, dan kontrol orang tua';

  @override
  String get adminPageDescDevices => 'Perangkat yang masuk dan namanya';

  @override
  String get adminPageDescApiKeys => 'Kunci untuk aplikasi dan skrip';

  @override
  String get adminPageDescSettings => 'Nama server, bahasa, jalur, performa';

  @override
  String get adminPageDescBranding => 'Pesan masuk, CSS kustom, layar pembuka';

  @override
  String get adminPageDescNetworking =>
      'Port, HTTPS, LAN, dan akses jarak jauh';

  @override
  String get adminPageDescPlugins => 'Plugin terpasang dan katalog';

  @override
  String get adminPageDescRepositories => 'Sumber plugin';

  @override
  String get adminPageDescBackups => 'Buat dan pulihkan cadangan server';

  @override
  String get adminPageDescLogs => 'File log server';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Cari $count pengaturan';
  }

  @override
  String get adminSearchNoResults => 'Tidak ada pengaturan yang cocok';

  @override
  String get adminSearchClear => 'Hapus Pencarian';

  @override
  String get adminUnsavedChanges => 'Perubahan Belum Disimpan';

  @override
  String get adminDiscard => 'Buang';

  @override
  String get adminLeaveTitle => 'Buang perubahan yang belum disimpan?';

  @override
  String get adminLeaveMessage => 'Perubahan di halaman ini belum disimpan.';

  @override
  String get adminKeepEditing => 'Lanjut Mengedit';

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
  String get adminMetadataFieldCustomRating => 'Rating Kustom';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Ikhtisar';

  @override
  String get adminMetadataFieldDisplayOrder => 'Urutan Tampilan';

  @override
  String get adminMetadataDisplayOrderAired => 'Tayang';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Tanggal Tayang Asli';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Alur Cerita';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produksi';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatif';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD Alternatif';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Tanggal Diubah';

  @override
  String get adminMetadataDisplayOrderSortName => 'Nama Urutan';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Tanggal Rilis';

  @override
  String get adminMetadataSettings => 'Pengaturan Metadata';

  @override
  String get adminMetadataDownloadLanguage => 'Bahasa Unduhan Pilihan';

  @override
  String get adminMetadataCountryRegion => 'Negara/Wilayah';

  @override
  String get adminMetadataInheritHelp =>
      'Biarkan pada Default untuk mewarisi pengaturan dari item induk, atau dari default server.';

  @override
  String get adminMetadataField3DFormat => 'Format 3D';

  @override
  String get adminMetadataPersonKindActor => 'Aktor';

  @override
  String get adminMetadataPersonKindDirector => 'Sutradara';

  @override
  String get adminMetadataPersonKindComposer => 'Komposer';

  @override
  String get adminMetadataPersonKindWriter => 'Penulis';

  @override
  String get adminMetadataPersonKindGuestStar => 'Bintang Tamu';

  @override
  String get adminMetadataPersonKindProducer => 'Produser';

  @override
  String get adminMetadataPersonKindConductor => 'Konduktor';

  @override
  String get adminMetadataPersonKindLyricist => 'Penulis Lirik';

  @override
  String get adminMetadataPersonKindArranger => 'Pengaransemen';

  @override
  String get adminMetadataPersonKindEngineer => 'Teknisi';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Kreator';

  @override
  String get adminMetadataPersonKindArtist => 'Artis';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artis Album';

  @override
  String get adminMetadataPersonKindAuthor => 'Penulis';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Penggambar Pensil';

  @override
  String get adminMetadataPersonKindInker => 'Peninta';

  @override
  String get adminMetadataPersonKindColorist => 'Pewarna';

  @override
  String get adminMetadataPersonKindLetterer => 'Penata Huruf';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Seniman Sampul';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Penerjemah';

  @override
  String get adminMetadataPersonKindNarrator => 'Narator';

  @override
  String get adminMetadataAirDays => 'Hari Tayang';

  @override
  String get adminMetadataLockItem =>
      'Kunci item ini untuk mencegah perubahan metadata mendatang';

  @override
  String get adminMetadataEnabledFields => 'Bidang Aktif';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Hapus centang pada bidang untuk menguncinya agar datanya tidak berubah.';

  @override
  String get adminMetadataLockFieldName => 'Nama';

  @override
  String get adminMetadataLockFieldOverview => 'Ikhtisar';

  @override
  String get adminMetadataLockFieldGenres => 'Genre';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Batas Usia';

  @override
  String get adminMetadataLockFieldCast => 'Orang';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Lokasi Produksi';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Tempat Lahir';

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
  String get adminPluginsRestartRequired => 'Perlu dimulai ulang';

  @override
  String get adminPluginsNoSearchResults =>
      'Tidak ada plugin yang cocok dengan pencarian Anda';

  @override
  String get adminPluginsNoneInstalled => 'Tidak ada plugin yang terinstal';

  @override
  String get adminPluginsNoneActive => 'Tidak ada plugin aktif';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Tidak ada plugin yang memerlukan mulai ulang server';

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
  String get syncPlayRepeatSubtitle =>
      'Putar ulang satu item atau seluruh antrean';

  @override
  String get syncPlayRepeatOne => 'Satu';

  @override
  String get syncPlayShuffleSubtitle => 'Putar antrean berurutan atau acak';

  @override
  String get syncPlayShuffleModeShuffled => 'Diacak';

  @override
  String get syncPlayShuffleModeSorted => 'Diurutkan';

  @override
  String get syncPlayParticipantYou => 'Anda';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'belum ada antrean';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Orang lain dapat bergabung dari layar SyncPlay mereka selama grup ini aktif.';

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
      'Tonton bersama semua yang bergabung';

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
    return 'Grup tersedia · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Tidak ada grup yang tersedia';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Grup yang dibuat orang lain di server ini akan muncul di sini.';

  @override
  String get syncPlayJoinGroupQuestion => 'Gabung ke grup SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Bergabung ke grup SyncPlay dapat mengganti antrean pemutaran Anda saat ini. Lanjutkan?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Bergabung ke grup dapat menggantikan antrean pemutaran Anda saat ini.';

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
  String get kidsMode => 'Mode Anak';

  @override
  String get kidsModeSubtitle =>
      'Sederhanakan aplikasi dan kunci akses keluar dengan PIN';

  @override
  String get kidsModeExit => 'Keluar dari Mode Anak';

  @override
  String get kidsModeExitSubtitle =>
      'Masukkan PIN Anda untuk memulihkan aplikasi lengkap';

  @override
  String get kidsModeNoPin =>
      'Belum ada PIN Mode Anak di perangkat ini, jadi Mode Anak tetap aktif. Hapus data aplikasi untuk mematikannya.';

  @override
  String get kidsShowsTitle => 'Serialku';

  @override
  String get kidsShowsSayIt => 'Ucapkan';

  @override
  String get kidsShowsSpellIt => 'Eja';

  @override
  String get kidsShowsEmpty => 'Belum ada serial di sini';

  @override
  String get kidsSpellPickLetter => 'Pilih huruf';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Tidak ada yang bernama “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Coba huruf lain, atau pilih salah satu di bawah';

  @override
  String get kidsMoviesTitle => 'Filmku';

  @override
  String get kidsMoviesEmpty => 'Belum ada film di sini';

  @override
  String get kidsGamesTitle => 'Gameku';

  @override
  String get kidsGamesEmpty => 'Belum ada game di sini';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hai, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Minta Izin $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Mengirim pesan ke mereka untuk mematikan Mode Anak';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first atau $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Menunggu jawaban dari $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title bilang boleh';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title bilang nanti dulu';
  }

  @override
  String get kidsModeAskEnded =>
      'Tidak ada yang menjawab. Coba minta lagi nanti.';

  @override
  String get kidsModeAskFailed => 'Pesan tidak terkirim. Coba lagi.';

  @override
  String kidsAskTitle(String name) {
    return '$name ingin keluar dari Mode Anak';
  }

  @override
  String kidsAskBody(String name) {
    return 'Menyetujui akan menonaktifkan Mode Anak di perangkat yang digunakan $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Mode Anak sedang dinonaktifkan untuk $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Mode Anak tetap aktif untuk $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title sudah menjawab';
  }

  @override
  String get kidsAskGone => 'Permintaan ini telah berakhir';

  @override
  String get kidsAskInKidsMode =>
      'Perangkat ini sedang dalam Mode Anak, jadi orang dewasa harus menjawabnya di perangkat mereka sendiri.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Masukkan PIN Mode Anak untuk beralih ke $name';
  }

  @override
  String get kidsPlayerWords => 'Teks di Layar';

  @override
  String get kidsPlayerAlmostDone => 'Hampir selesai!';

  @override
  String get pinIncorrect => 'PIN salah';

  @override
  String pinTryAgainIn(String wait) {
    return 'Terlalu banyak percobaan. Coba lagi dalam $wait.';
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
  String get removeFromPlaylist => 'Keluarkan dari Daftar Putar';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Keluarkan $item dari $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Gagal mengeluarkan dari daftar putar';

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
  String get playerTooltipPictureInPicture => 'Picture-in-Picture';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Keluar dari Picture-in-Picture';

  @override
  String get playerPlayingInPictureInPicture =>
      'Diputar dalam Picture-in-Picture';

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
  String get playerTooltipMinimize => 'Perkecil Pemutar';

  @override
  String get miniPlayerOpenPlayer => 'Buka Pemutar';

  @override
  String get contextMenuMarkWatched => 'Tandai sebagai Ditonton';

  @override
  String get contextMenuMarkUnwatched => 'Tandai sebagai Belum Ditonton';

  @override
  String get contextMenuAddToFavorites => 'Tambahkan ke Favorit';

  @override
  String get contextMenuRemoveFromFavorites => 'Hapus dari Favorit';

  @override
  String get contextMenuGoToSeason => 'Buka Musim';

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
  String get contextMenuRemoveFromCollection => 'Keluarkan dari Koleksi';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Keluarkan $item dari $collection? Item ini tetap ada di pustaka Anda.';
  }

  @override
  String get removeFromCollectionFailed => 'Gagal mengeluarkan dari koleksi';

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
      'Sertifikat server ini tidak tepercaya. Jika ini server Anda sendiri dan menggunakan sertifikat yang ditandatangani sendiri atau sertifikat privat, Anda dapat mengizinkannya di sini.';

  @override
  String get clientCertTitle => 'Sertifikat Klien';

  @override
  String clientCertHost(String host) {
    return 'Sertifikat untuk $host';
  }

  @override
  String get clientCertChooseFile => 'Pilih File';

  @override
  String get clientCertPassword => 'Kata sandi sertifikat';

  @override
  String get clientCertStartUpload => 'Kirim dari Ponsel';

  @override
  String get clientCertUploadHint =>
      'Pindai kode ini dengan ponsel Anda, atau buka alamatnya di browser ponsel, lalu pilih file dan masukkan kata sandinya.';

  @override
  String get clientCertStopUpload => 'Berhenti Menunggu';

  @override
  String get clientCertNoFileData => 'Tidak dapat membaca file. Coba lagi.';

  @override
  String get clientCertPickFailed => 'Tidak dapat membuka pemilih file.';

  @override
  String get clientCertUploadFailed =>
      'Tidak dapat membuka halaman unggahan. Coba lagi.';

  @override
  String get clientCertNoSecureStorage =>
      'Perangkat ini tidak memiliki penyimpanan aman sehingga sertifikat tidak dapat disimpan. Di Linux, instal libsecret dan coba lagi.';

  @override
  String get clientCertDecodeFailed =>
      'Tidak dapat membaca file tersebut sebagai sertifikat. Pastikan file berformat .p12 atau .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Kata sandi tersebut tidak dapat membuka sertifikat ini.';

  @override
  String get clientCertRequired =>
      'Server ini memerlukan sertifikat klien (mTLS). Tambahkan satu untuk host ini agar dapat melanjutkan.';

  @override
  String clientCertExpired(String date) {
    return 'Sertifikat untuk server ini kedaluwarsa pada $date. Ganti untuk melanjutkan.';
  }

  @override
  String get clientCertAddButton => 'Tambah Sertifikat Klien';

  @override
  String get settingsClientCertificates => 'Sertifikat Klien';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikat yang dikirim aplikasi ini ke server yang memerlukannya (mTLS)';

  @override
  String get clientCertSubject => 'Subjek';

  @override
  String clientCertExpires(String date) {
    return 'Kedaluwarsa $date';
  }

  @override
  String get clientCertReplace => 'Ganti';

  @override
  String get clientCertAdd => 'Tambah Sertifikat';

  @override
  String get clientCertAddHostPrompt =>
      'Host server mana yang memerlukan sertifikat?';

  @override
  String get itemBlockedByParentalControls => 'Konten ini tidak tersedia';

  @override
  String get blockedRatingsCeilingHint =>
      'Memblokir batas usia juga memblokir semua batas usia yang lebih tinggi.';

  @override
  String get blockedRatingsUnrankedSection => 'Hanya Memblokir Rating Tersebut';

  @override
  String get settingsHomePage => 'Halaman Beranda';

  @override
  String get settingsTwentyFourHourClock => 'Jam 24';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gunakan format waktu 24 jam di mana pun jam ditampilkan';

  @override
  String get settingsDateFormat => 'Format Tanggal';

  @override
  String get settingsDateFormatDescription =>
      'Pilih format bulan-hari, hari-bulan, atau default lokal untuk tanggal kalender dan rilis';

  @override
  String get dateFormatSystem => 'Default Lokal';

  @override
  String get dateFormatMonthDay => 'Bulan / Hari (Nov 10)';

  @override
  String get dateFormatDayMonth => 'Hari / Bulan (10 Nov)';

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
      'Tampilkan tombol TV Langsung di bilah navigasi saat server memiliki pustaka TV Langsung';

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
  String get useNativeEmulator => 'Emulasi Native';

  @override
  String get useNativeEmulatorSubtitle =>
      'Mainkan game dengan core native, bukan pemutar web EmulatorJS';

  @override
  String get emulatorCores => 'Core Emulator';

  @override
  String get emulatorCoresSubtitle =>
      'Unduh sistem untuk memainkan game secara native';

  @override
  String get emulatorCoresDescription =>
      'Pilih sistem yang ingin diinstal. Core disediakan oleh proyek libretro agar game dapat berjalan secara native, bukan di tampilan browser.';

  @override
  String get emulatorCoreDownloading => 'Mengunduh';

  @override
  String get emulatorCoreUnavailable => 'Tidak tersedia untuk perangkat ini';

  @override
  String get emulatorCoreDownloadFailed =>
      'Tidak dapat mengunduh core. Periksa koneksi Anda dan coba lagi.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Reset pengaturan $system ke default';
  }

  @override
  String get emulatorCoreSettingsReset => 'Pengaturan direset ke default.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Tidak dapat mereset pengaturan. Periksa koneksi Anda dan coba lagi.';

  @override
  String get downloadedGames => 'Game yang Diunduh';

  @override
  String get downloadedGamesSubtitle =>
      'Kosongkan ruang yang digunakan file game';

  @override
  String get downloadedGamesDescription =>
      'Game disalin ke perangkat ini sebelum dimainkan. Hapus game yang sudah selesai dimainkan untuk mengosongkan ruang. Data simpanan tetap ada di server dan tidak ikut terhapus.';

  @override
  String get downloadedGamesEmpty =>
      'Belum ada game yang diunduh ke perangkat ini.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count game, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Hapus Semua';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Hapus $title dari perangkat ini? Game akan diunduh ulang saat Anda memainkannya lagi.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Hapus semua game yang diunduh dari perangkat ini? Semuanya akan diunduh ulang saat Anda memainkannya lagi.';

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
    return 'Segmen $segment';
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
  String get settingsSkipButtonAutoHide => 'Sembunyikan Tombol Lewati Otomatis';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Tutup tombol lewati intro dan outro secara otomatis setelah beberapa detik.';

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
  String get settingsRedetectDisplay => 'Deteksi Ulang Layar';

  @override
  String get settingsRedetectDisplayDescription =>
      'Periksa kembali format HDR yang didukung TV. Gunakan ini jika judul Dolby Vision atau HDR10 ditranskode karena TV atau receiver dinyalakan belakangan.';

  @override
  String get settingsDisplayIsSdr => 'TV Saya Bukan HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Hentikan pelaporan dukungan HDR untuk layar ini. Gunakan ini hanya jika deteksi terus melaporkan HDR yang sebenarnya tidak dapat ditampilkan TV Anda.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Layar dideteksi ulang: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'Tidak ada format HDR yang terdeteksi';

  @override
  String get settingsDisplayMarkedSdr => 'Layar disimpan sebagai SDR';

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
  String get settingsHideControlsAfter => 'Sembunyikan Kontrol Setelah';

  @override
  String get settingsHideControlsAfterDescription =>
      'Lama kontrol pemutar tetap tampil di layar setelah Anda terakhir menekan tombol, mengetuk, atau menggerakkan mouse.';

  @override
  String get settingsHdrControlsDimming => 'Redupkan Kontrol di HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Warna putih tampak jauh lebih terang di samping video HDR, jadi kontrol pemutar diredupkan sebesar ini saat diputar.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 ke dekoder eksternal';

  @override
  String get settingsCinemaMode => 'Mode Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Putar trailer/preroll sebelum fitur utama';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode untuk Episode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Putar juga preroll sebelum episode TV';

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
      'Putar Dolby Vision dengan HDR10+ sebagai HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Buang lapisan Dolby Vision dari video yang juga memiliki HDR10+. Aktifkan opsi ini jika video tersebut bersuara tetapi layarnya hitam.';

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
  String get libraryCardTitles => 'Judul di Bawah Poster';

  @override
  String get libraryCardTitlesDescription =>
      'Tampilkan judul dan detail setiap item di bawah gambarnya pada kisi pustaka.';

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
      'Tidak dapat mengunduh tema ini. Periksa koneksi Anda, lalu coba lagi.';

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
      'Tema dari server Anda dan tema yang Anda simpan dari Toko Tema. Hanya tema dari Toko Tema yang dapat dihapus di sini.';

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
  String get themePreview => 'Pratinjau';

  @override
  String get themePreviewKeep => 'Simpan';

  @override
  String get themePreviewRevert => 'Kembalikan';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName memiliki tata letak sendiri';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Gunakan tata letaknya di perangkat ini juga? Pengaturan yang berubah: $settings.';
  }

  @override
  String get themeLayoutUse => 'Gunakan Tata Letaknya';

  @override
  String get themeLayoutKeepMine => 'Pertahankan Milik Saya';

  @override
  String get themeLayoutRestore => 'Pulihkan tata letak sebelumnya';

  @override
  String get themeLayoutScreens => 'Tata Letak Halaman Detail';

  @override
  String get themeLayoutMediaBar => 'Tata Letak Bilah Media';

  @override
  String get themeScreenLayouts => 'Gunakan Tata Letak Tema';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName mengatur tata letak bilah media dengan caranya sendiri, menggantikan mode di atas';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName mengatur tata letak halaman ini dengan caranya sendiri, menggantikan gaya di atas';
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
  String get homeRowsStyleCarousel => 'Karusel';

  @override
  String get homeRowsSection => 'Baris Beranda';

  @override
  String get rowsType => 'Tipe Baris';

  @override
  String get rowsTypeDescription =>
      'Klasik mempertahankan tipe gambar per baris dan overlay info. Modern menggunakan baris potret-ke-backdrop.';

  @override
  String get modernCardsOnMyMediaRow => 'Kartu Modern di Baris Media Saya';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Tampilkan poster yang dapat disesuaikan dan membesar saat difokuskan. Nonaktifkan untuk selalu menampilkan thumbnail lanskap.';

  @override
  String get homeRowsAllRows => 'Semua Baris';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Baris yang diatur ke Ikuti Semua Baris menggunakan ini';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Gambar kartu untuk baris yang diatur ke Ikuti Semua Baris';

  @override
  String get homeRowTypeCarouselDescription => 'Panel detail di bawah baris';

  @override
  String get homeRowTypeModernDescription =>
      'Baris info singkat di bawah kartu';

  @override
  String get homeRowTypeClassicDescription =>
      'Pilih jenis gambar, detail di bagian atas Beranda';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Bentuk kartu tetap, tanpa detail';

  @override
  String get homeRowFollowAllRows => 'Ikuti Semua Baris';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type saat ini';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Ikuti Semua Baris ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detail aktif';

  @override
  String get homeRowDetailsOff => 'Detail nonaktif';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Tampilkan detail item yang disorot di panel bawah baris';

  @override
  String get homeRowDetailsModernDescription =>
      'Tampilkan rating dan ringkasan item yang disorot di bawah kartunya';

  @override
  String get homeRowDetailsClassicDescription =>
      'Tampilkan detail item yang disorot di bagian atas Beranda';

  @override
  String get homeRowImageTypeDescription => 'Gambar kartu untuk baris ini';

  @override
  String get homeRowOptions => 'Opsi';

  @override
  String get homeRowShowOnHome => 'Tampilkan di Beranda';

  @override
  String get homeRowMusicNote =>
      'Baris musik tetap menggunakan sampul persegi dan tidak pernah menampilkan detail, sehingga Carousel, Jenis Gambar, dan Detail tidak tersedia di sini.';

  @override
  String get homeRowMyMediaNote =>
      'Media Saya tetap menggunakan ubin pustaka dan tidak pernah menampilkan detail, sehingga Carousel, Jenis Gambar, dan Detail tidak tersedia di sini.';

  @override
  String get homeRowMergedNextUpNote =>
      'Digabung dengan Lanjutkan Menonton, yang mengatur tampilan baris ini.';

  @override
  String get sortOrder => 'Urutan';

  @override
  String get ascending => 'Menaik';

  @override
  String get descending => 'Menurun';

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
      'Urutkan baris Favorit secara menaik atau menurun.';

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
      'Urutkan baris Koleksi secara menaik atau menurun.';

  @override
  String get collectionsRowShowEpisodes => 'Tampilkan Episode Satuan';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Perluas serial TV untuk menampilkan setiap episode secara terpisah.';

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
      'Urutkan baris Genre secara menaik atau menurun.';

  @override
  String get genresRowItems => 'Item Baris Genre';

  @override
  String get genresRowItemsDescription =>
      'Tampilkan Film, Serial, atau keduanya di baris Genre.';

  @override
  String get displayStudiosRows => 'Tampilkan Baris Studio';

  @override
  String get displayStudiosRowsSubtitle =>
      'Tampilkan baris Studio di Bagian Beranda.';

  @override
  String get sinceYouWatched => 'Karena Anda Menonton';

  @override
  String get sinceYouWatchedRowTitle => 'Karena Anda menonton';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Karena Anda Menonton \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Baris Karena Anda Menonton $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Tampilkan Baris Karena Anda Menonton';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Tampilkan dan sesuaikan baris Karena Anda Menonton di Bagian Beranda.';

  @override
  String get sinceYouWatchedSource => 'Sumber Rekomendasi';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Pilih sumber rekomendasi (algoritma lokal kustom Rekomendasi Moonfin, Rekomendasi Server dari server media Anda, atau metrik kemiripan TMDb. Catatan: Rekomendasi online memerlukan integrasi Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Rekomendasi Server';

  @override
  String get sinceYouWatchedSourceOnline => 'Kemiripan TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Jenis Sumber';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Pilih jenis item yang ingin direkomendasikan';

  @override
  String get sinceYouWatchedSourceItem => 'Item Sumber';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Pilih item sumber sebagai dasar rekomendasi';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Terakhir Ditonton';

  @override
  String get sinceYouWatchedNumRows => 'Jumlah Baris yang Ditambahkan';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Pilih jumlah baris Karena Anda Menonton yang ditampilkan (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Sertakan yang Pernah Ditonton';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Sertakan item yang sudah ditonton dalam rekomendasi';

  @override
  String get studiosRowSorting => 'Pengurutan Baris Studio';

  @override
  String get studiosRowSortingDescription =>
      'Baris studio berdasarkan nama, baru ditambahkan, dan lainnya.';

  @override
  String get studiosRowSortOrderDescription => 'Pilih urutan Naik atau Turun.';

  @override
  String get selectStudiosToInclude => 'Pilih Studio yang Disertakan';

  @override
  String get selectStudiosToIncludeDescription =>
      'Pilih studio yang akan disertakan di baris Beranda.';

  @override
  String get selectAllStudios => 'Pilih Semua';

  @override
  String get deselectAllStudios => 'Batalkan Semua Pilihan';

  @override
  String get tvStudiosFilter => 'Studio TV';

  @override
  String get movieStudiosFilter => 'Studio Film';

  @override
  String get selectedStudiosFilter => 'Studio Terpilih';

  @override
  String get unselectedStudiosFilter => 'Studio Belum Dipilih';

  @override
  String get filtersHeader => 'Filter';

  @override
  String get showHeader => 'Tampilkan';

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
      'Urutkan baris Daftar Putar secara menaik atau menurun.';

  @override
  String get playlistsRowShowEpisodes => 'Tampilkan Episode Satuan';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Perluas serial TV untuk menampilkan setiap episode secara terpisah.';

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
      'Urutkan baris Audio secara menaik atau menurun.';

  @override
  String get sorting => 'Pengurutan';

  @override
  String get imdbRowsSorting => 'Pengurutan Baris IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Urutkan baris IMDb berdasarkan nama, tanggal rilis, rating, dan lainnya.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Urutkan baris IMDb dalam urutan naik atau turun.';

  @override
  String get tmdbRowsSorting => 'Pengurutan Baris TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Urutkan baris TMDB berdasarkan nama, tanggal rilis, rating, dan lainnya.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Urutkan baris TMDB secara menaik atau menurun.';

  @override
  String get seerrRowsSorting => 'Pengurutan Baris Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Urutkan baris Seerr berdasarkan nama, tanggal rilis, rating, dan lainnya.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Urutkan baris Seerr dalam urutan naik atau turun.';

  @override
  String get externalRowSortDefault => 'Default (Urutan Daftar)';

  @override
  String get externalRowSortName => 'Nama';

  @override
  String get externalRowSortReleaseDate => 'Tanggal Rilis';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularitas';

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
  String get locallyDecodedCodecs => 'Codec Dekode Lokal';

  @override
  String get transcodeTargetCodecs => 'Codec Target Transkode';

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
  String get hevcSoftwareDirectPlay =>
      'Putar Langsung HEVC (Dekode Perangkat Lunak)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Putar HEVC hingga 1080p dari file asli alih-alih meminta server mentranskodenya. Apple TV ini menggunakan dekode perangkat lunak, sehingga file 10-bit yang berat atau dengan bitrate tinggi mungkin tersendat.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Putar Langsung 4K AV1 (Dekode Perangkat Lunak)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Putar AV1 di atas 1080p, termasuk HDR10, dari file asli alih-alih meminta server mentranskodenya. Perangkat ini menggunakan dekode perangkat lunak untuk AV1, sehingga file 4K yang berat atau dengan bitrate tinggi mungkin tersendat.';

  @override
  String get cadenceSlowdown => '24 fps Halus di TV 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Saat Sesuaikan Kecepatan Bingkai mati, putar video 24 fps 0,1% lebih lambat agar selaras dengan TV tanpa frame terlewat. Tidak digunakan saat audio menggunakan passthrough ke receiver.';

  @override
  String get upscaleLowResolutionVideo =>
      'Tingkatkan Resolusi Video di Bawah 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Mempertajam video SD dan 720p agar pas di layar Anda. Memerlukan iOS, tvOS, atau macOS 26 serta menggunakan lebih banyak daya. HDR dan Dolby Vision diputar seperti biasa.';

  @override
  String get upscaleFullHdVideo => 'Tingkatkan Resolusi Video 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Mempertajam video 1080p di layar di atas 1080p, seperti TV 4K. Memerlukan iOS, tvOS, atau macOS 26 serta menggunakan lebih banyak daya. Di Apple TV, Dolby Atmos dalam Dolby Digital Plus diputar sebagai surround biasa.';

  @override
  String get upscaleAnimationLineArt =>
      'Tingkatkan Resolusi Anime dengan Line Art';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Menggunakan scaler khusus animasi gambar tangan pada tayangan animasi dan konten bergenre Anime hingga 1080p. Memerlukan iOS, tvOS, atau macOS 26 serta menggunakan lebih banyak daya.';

  @override
  String get hdrToneMapping => 'Tone Mapping HDR';

  @override
  String get hdrToneMappingDescription =>
      'Atur ke kecerahan puncak layar Anda agar judul HDR10 dengan mastering lebih terang disesuaikan (tone mapping) di Moonfin, bukan oleh layar. Memerlukan tvOS atau macOS 26. Dolby Vision dan HDR10+ diputar seperti biasa. Di Apple TV, Dolby Atmos dalam Dolby Digital Plus diputar sebagai surround biasa.';

  @override
  String get binauralHeadphones => 'Audio Binaural untuk Headphone';

  @override
  String get binauralHeadphonesSubtitle =>
      'Memutar audio 5.1 dan 7.1 sebagai stereo 3D sehingga suara surround terasa datang dari sekeliling Anda. Hanya digunakan saat headphone terhubung.';

  @override
  String get atmosSpeakerLayout => 'Tata Letak Speaker Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Mempertahankan Dolby Atmos pada video yang didekode langsung oleh Apple TV, seperti AV1. Pilih tata letak speaker receiver atau soundbar Anda, atau biarkan mati jika tidak mendukung Atmos.';

  @override
  String get loudnessTarget => 'Target Kenyaringan';

  @override
  String get loudnessTargetDescription =>
      'Menaikkan film dan serial dengan audio pelan ke tingkat kenyaringan yang merata. Fitur ini tidak pernah menurunkan volume. Saat aktif, Atmos diputar sebagai surround biasa dan passthrough nonaktif.';

  @override
  String get loudnessTargetStandard => 'Standar (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Nyaring (-16 LUFS)';

  @override
  String get bufferAhead => 'Buffer ke Depan';

  @override
  String get bufferAheadDescription =>
      'Seberapa jauh video dimuat ke depan saat diputar. Nilai lebih besar membantu pada koneksi lemah, tetapi memakai lebih banyak penyimpanan. TV Langsung dan video yang ditranskode tidak terpengaruh.';

  @override
  String get bufferAheadWholeVideo => 'Seluruh Video';

  @override
  String get cadenceTipTitle => 'Aktifkan Sesuaikan Kecepatan Bingkai';

  @override
  String get cadenceTipMessage =>
      'Video ini tidak dapat diputar dengan halus pada refresh rate TV Anda saat ini. Di Apple TV Anda, buka Pengaturan > Video dan Audio > Sesuaikan Konten, lalu aktifkan Sesuaikan Kecepatan Bingkai.';

  @override
  String get cadenceTipSlowdownHint =>
      'Atau aktifkan 24 fps Halus di TV 60 Hz pada Moonfin melalui Pemutaran > Kualitas & Dekode.';

  @override
  String get useExternalPlayer => 'Selalu gunakan pemutar eksternal';

  @override
  String get useExternalPlayerSubtitle =>
      'Buka pemutaran video di aplikasi eksternal yang Anda pilih pada Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Hanya TV Langsung';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Gunakan pemutar eksternal untuk TV Langsung dan putar sisanya di pemutar bawaan.';

  @override
  String get automaticQueuing => 'Pengantrean Otomatis';

  @override
  String get preferSdhSubtitles => 'Utamakan subtitle SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritaskan track subtitle SDH/CC saat memilih otomatis.';

  @override
  String get preferTextSubtitles => 'Utamakan Subtitle Teks';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioritaskan subtitle berbasis teks (SRT, VTT) dibandingkan format berbasis gambar (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Utamakan Subtitle Eksternal';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioritaskan file subtitle eksternal dibandingkan trek tertanam.';

  @override
  String get rewindSubtitles => 'Subtitle Saat Mundur Singkat';

  @override
  String get rewindSubtitlesDescription =>
      'Saat subtitle nonaktif, mundur 30 detik atau kurang akan menampilkannya hingga pemutaran kembali ke posisi semula.';

  @override
  String get quickSubtitleToggle => 'Alih Cepat Subtitle';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Tekan Atas saat kontrol tersembunyi atau tekan sebentar tombol CC pada remote untuk mengaktifkan atau menonaktifkan subtitle. Tekan lama CC untuk memilih trek.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Ketuk tombol subtitle untuk mengaktifkan atau menonaktifkan subtitle. Tekan lama untuk memilih trek.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Tekan C atau klik tombol subtitle untuk mengaktifkan atau menonaktifkan subtitle. Tekan lama tombol tersebut untuk memilih trek.';

  @override
  String get quickSubtitleToggleToast => 'Notifikasi Alih Subtitle';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Tampilkan notifikasi singkat saat mengaktifkan atau menonaktifkan subtitle secara cepat.';

  @override
  String get playerSubtitlesOff => 'Subtitle: Nonaktif';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtitle: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Subtitle tidak tersedia';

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
  String get personWebsite => 'Situs Web Resmi';

  @override
  String get watchWithGroup => 'Tonton bersama grup';

  @override
  String get watchPartyGroupSubtitles => 'Subtitle untuk semua';

  @override
  String get watchPartyOwnSubtitles => 'Pilihan Masing-Masing';

  @override
  String get watchPartyLobby => 'Di lobi';

  @override
  String get watchPartyUpNextLabel => 'Berikutnya';

  @override
  String get watchPartyRoomSettings => 'Pengaturan Ruang';

  @override
  String get watchPartyCodeOrLink => 'Kode ruang atau tautan undangan';

  @override
  String get watchPartyCopyInvite => 'Salin Tautan Undangan';

  @override
  String get watchPartyInviteCopied => 'Tautan undangan disalin';

  @override
  String get watchPartyLetEveryoneVote =>
      'Izinkan semua orang ikut voting film';

  @override
  String get watchPartyVoteHelp =>
      'Tambahkan film untuk voting bersama, lalu putar yang Anda inginkan. Episode TV tetap pilihan Anda.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Beri suara untuk tontonan pilihan Anda. Host akan memutar salah satunya.';

  @override
  String get watchPartySearchMovies => 'Cari film';

  @override
  String get watchPartyNoSuggestions => 'Belum ada film untuk voting.';

  @override
  String get watchPartySuggested => 'Ditambahkan ke voting Watch Party';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suara',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable =>
      'Server ini tidak menyediakan Watch Party.';

  @override
  String get watchPartyRoomCode => 'Kode Ruang';

  @override
  String get watchPartyStart => 'Mulai nonton bareng';

  @override
  String get watchPartyPickTitle =>
      'Buka judul lalu pilih Tonton Bersama Grup untuk memilih tontonan semua orang.';

  @override
  String get watchPartyWaitingForHost => 'Menunggu host memilih tontonan.';

  @override
  String get watchPartyShareCode =>
      'Orang lain dapat bergabung dengan kode ini dari layar Watch Party mereka.';

  @override
  String get watchPartyReconnecting => 'Menghubungkan kembali...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Mulai untuk Semua';

  @override
  String watchPartyResumeAt(String time) {
    return 'Lanjutkan di $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Mulai dari awal';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Posisi terakhir $name, paling awal di antara semua anggota di sini.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Titik paling awal yang sudah dicapai siapa pun di sini.';

  @override
  String get watchPartyResumeYours =>
      'Posisi terakhir Anda. Semua orang mulai dari sana.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orang belum memulainya.',
      one: '1 orang belum memulainya.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Kembali ke Lobi';

  @override
  String get watchPartyGuestsCanPause => 'Tamu dapat memutar dan menjeda';

  @override
  String get watchPartyEnd => 'Akhiri untuk Semua';

  @override
  String get watchPartyEnded => 'Watch Party telah berakhir.';

  @override
  String get watchPartyStaged => 'Dipilih untuk Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Berikutnya: $title';
  }

  @override
  String get watchParties => 'SyncPlay Diaktifkan';

  @override
  String get watchPartyStartWith => 'Mulai nonton bareng dengan';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Obrolan, reaksi, dan voting. Berjalan di Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Bawaan Jellyfin. Teman di aplikasi Jellyfin lain dapat bergabung.';

  @override
  String get watchPartyServiceNote =>
      'Anda dapat bergabung ke kedua jenis ruang. Pengaturan ini hanya menentukan jenis yang Anda mulai.';

  @override
  String get watchPartyDuringParty => 'Selama Nonton Bareng';

  @override
  String get watchPartyChatOverlay => 'Tampilkan obrolan di atas video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Pesan baru muncul selama beberapa detik';

  @override
  String get watchPartyAlerts => 'Notifikasi Tonton Bersama';

  @override
  String get watchPartyAlertsSubtitle =>
      'Beri tahu saat seseorang di server ini memulainya';

  @override
  String get watchPartyJoinWithCode => 'Gabung dengan Kode';

  @override
  String get watchPartyOnThisServer => 'Di Server Ini';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count di server ini';
  }

  @override
  String get watchPartyRoomsHint =>
      'Anda memerlukan akses ke item tersebut untuk bergabung. Ruang ditutup saat orang terakhir keluar.';

  @override
  String get watchPartyRoomsEmpty =>
      'Sesi Tonton Bersama yang tersedia akan muncul di sini. Punya kode dari seseorang? Pilih Gabung dengan Kode.';

  @override
  String get watchPartyPasteHint =>
      'Anda juga dapat menempelkan tautan undangan di sini. Di ponsel, tautan akan membuka Moonfin langsung ke sesi nonton bareng.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menonton',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Nonton Bareng $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Kontrol Bersama';

  @override
  String get watchPartyVotingNow => 'Sedang voting tontonan';

  @override
  String get watchPartyNeedsMoonbase =>
      'Nonton Bareng memerlukan Moonbase di server ini';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Minta pengelola server untuk memasang plugin Moonbase. Di Jellyfin, SyncPlay tetap berfungsi tanpanya.';

  @override
  String get watchPartyWrongPin => 'PIN tersebut salah. Coba lagi.';

  @override
  String get watchPartyTooManyTries =>
      'Terlalu banyak percobaan. Tunggu satu menit.';

  @override
  String get watchPartyFull => 'Sesi nonton bareng ini sudah penuh.';

  @override
  String get watchPartyNoSuchCode => 'Tidak ada ruang dengan kode itu.';

  @override
  String get watchPartyNoAccess =>
      'Anda tidak memiliki akses ke tayangan yang sedang mereka tonton.';

  @override
  String get watchPartyRemoved =>
      'Host mengeluarkan Anda dari sesi nonton bareng.';

  @override
  String get watchPartyYours => 'Nonton Bareng Anda';

  @override
  String get watchPartyInviteHint =>
      'Tempel di obrolan mana pun. Tautan akan membuka halaman di server ini dengan tombol Buka di Moonfin.';

  @override
  String get watchPartySendInvite => 'Kirim undangan';

  @override
  String get watchPartyScanInvite =>
      'Pindai dengan ponsel Anda untuk mendapatkan tautan undangan, lalu kirim dari sana. Atau cukup bagikan kodenya.';

  @override
  String get watchPartyStartsTogether =>
      'Pemutaran menunggu pemutar semua orang, maksimal 10 detik, lalu menghitung mundur 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sinkron';

  @override
  String get watchPartyStatusCatchingUp => 'Menyusul';

  @override
  String get watchPartyStatusBuffering => 'Buffering';

  @override
  String get watchPartyStatusNotWatching => 'Tidak Menonton';

  @override
  String get watchPartyStatusReady => 'Siap';

  @override
  String get watchPartyStatusJoining => 'Bergabung';

  @override
  String get watchPartyHost => 'Host';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Menunggu pemutar $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menunggu $count pemutar',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Tetap mulai dalam $seconds dtk';
  }

  @override
  String get watchPartyStartingTogether => 'Mulai bersama';

  @override
  String watchPartyToastPaused(String name) {
    return '$name menjeda pemutaran';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name melanjutkan pemutaran';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name melompat ke $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name bergabung';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name keluar';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name beralih ke $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Anda kini menjadi host';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name kini menjadi host';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Kini semua orang dapat mengontrol pemutaran';

  @override
  String get watchPartyToastHostControls =>
      'Kini hanya host yang mengontrol pemutaran';

  @override
  String get watchPartyOnlyHostControls =>
      'Hanya host yang dapat mengontrol pemutaran.';

  @override
  String get watchPartyToastReconnecting =>
      'Menghubungkan kembali ke pesta nonton...';

  @override
  String get watchPartyToastReconnected => 'Kembali di pesta nonton';

  @override
  String watchPartyToastEnded(String name) {
    return '$name mengakhiri sesi nonton bareng';
  }

  @override
  String get watchPartyChat => 'Obrolan';

  @override
  String get watchPartySendToParty => 'Kirim ke pesta nonton';

  @override
  String get watchPartyBackToClose => 'Kembali untuk menutup';

  @override
  String get watchPartyType => 'Tipe';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Tidak mungkin';

  @override
  String get watchPartyReplyPausePlease => 'Tolong jeda';

  @override
  String get watchPartyReplyBrb => 'Segera kembali';

  @override
  String get watchPartyReplyAgain => 'Lagi!';

  @override
  String get watchPartyReactionLove => 'Cinta';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Sedih';

  @override
  String get watchPartyReactionFire => 'Api';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Jadikan Host';

  @override
  String get watchPartyEveryoneControls =>
      'Semua orang dapat mengontrol pemutaran';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Siapa saja dapat memutar, menjeda, dan melewati';

  @override
  String get watchPartyRoomPin => 'PIN Ruang';

  @override
  String get watchPartyRoomPinHint => 'Minta PIN sebelum siapa pun bergabung';

  @override
  String get watchPartyPinDigits => '4 hingga 8 digit';

  @override
  String get watchPartyLeave => 'Keluar';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Keluar · $name Menjadi Host';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name memulai Nonton Bareng';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count di lobi',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Ada di urutan pertama Nonton Bareng di Beranda';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Undangan ini untuk server yang belum Anda tambahkan, $address. Tambahkan dan masuk untuk bergabung.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Buka di Browser';

  @override
  String get achievementBadges => 'Lencana Pencapaian';

  @override
  String get achievementBadgesSubtitle =>
      'Lencana, peringkat, dan misi dari tontonan Anda';

  @override
  String get achievementsBadges => 'Lencana';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked dari $total lencana';
  }

  @override
  String get achievementsUnlockToasts => 'Notifikasi Lencana Terbuka';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Tampilkan notifikasi saat Anda membuka lencana';

  @override
  String get achievementsUnlockedNotification => 'Pencapaian terbuka';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pencapaian terbuka',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count lagi';
  }

  @override
  String get achievementsQuests => 'Misi';

  @override
  String achievementsQuestCount(int count) {
    return '$count selesai';
  }

  @override
  String get achievementsLeaderboard => 'Papan Peringkat';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Peringkat Anda dibandingkan pengguna lain di server ini';

  @override
  String get achievementsRecap => 'Rekap';

  @override
  String get achievementsRecapSubtitle => 'Yang baru Anda tonton';

  @override
  String get achievementsLibraryCompletion => 'Penyelesaian Pustaka';

  @override
  String achievementsLibraryCount(int count) {
    return '$count pustaka';
  }

  @override
  String achievementsScore(int score) {
    return '$score poin';
  }

  @override
  String get achievementsScoreLabel => 'Skor';

  @override
  String get achievementsTopRank => 'Peringkat tertinggi tercapai';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points poin menuju $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Runtutan $days hari';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Terbaik: $days hari';
  }

  @override
  String get achievementsShowcase => 'Etalase';

  @override
  String get achievementsUnlocked => 'Terbuka';

  @override
  String get achievementsLocked => 'Terkunci';

  @override
  String get achievementsNothingHere => 'Belum ada apa pun di sini.';

  @override
  String get achievementsHiddenBadge => 'Pencapaian Tersembunyi';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Dibuka $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points poin';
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
  String get achievementsRerollDaily => 'Acak ulang misi harian';

  @override
  String get achievementsRerollWeekly => 'Acak ulang misi mingguan';

  @override
  String get achievementsRerollOffer => 'Ganti set ini dengan yang lain';

  @override
  String get achievementsRerollSpentDaily =>
      'Sudah digunakan hari ini, tersedia lagi tengah malam UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Sudah digunakan minggu ini, tersedia lagi Senin UTC';

  @override
  String get achievementsRerollConfirm => 'Acak ulang misi ini?';

  @override
  String get achievementsRerollConfirmBody =>
      'Anda mendapat satu acak ulang harian dan satu mingguan, dan tindakan ini akan menggunakannya.';

  @override
  String get achievementsRerollFailed =>
      'Tidak dapat mengacak ulang misi tersebut.';

  @override
  String get achievementsSuggested => 'Saran tontonan';

  @override
  String get achievementsNoSuggestions =>
      'Tidak ada rekomendasi untuk lencana ini.';

  @override
  String get achievementsProgressLabel => 'Progres';

  @override
  String get achievementsLoadout => 'Perlengkapan';

  @override
  String get achievementsLoadoutSubtitle =>
      'Skor yang dapat digunakan dan boost yang Anda miliki';

  @override
  String get achievementsAppearance => 'Tampilan';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avatar dan gelar di profil Anda';

  @override
  String get achievementsAvatars => 'Avatar';

  @override
  String get achievementsTitles => 'Judul';

  @override
  String get achievementsEquipped => 'Dipakai';

  @override
  String get achievementsOwned => 'Dimiliki';

  @override
  String achievementsEarnedAt(int score) {
    return 'Diperoleh pada skor sepanjang masa $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Server ini tidak memiliki avatar atau gelar untuk dipakai.';

  @override
  String get achievementsAppearanceFailed =>
      'Tidak dapat mengubah tampilan profil.';

  @override
  String get achievementsPowerUps => 'Power-up';

  @override
  String get achievementsStats => 'Statistik';

  @override
  String get achievementsStatsSubtitle => 'Rekor Anda dan performa server';

  @override
  String get achievementsStatsWatched => 'Sudah Ditonton';

  @override
  String get achievementsStatsBests => 'Terbaik';

  @override
  String get achievementsStatsHabits => 'Kebiasaan';

  @override
  String get achievementsStatsVariety => 'Variasi';

  @override
  String get achievementsStatsServer => 'Server ini';

  @override
  String get achievementsStatsClock => 'Waktu Menonton';

  @override
  String get achievementsStatItems => 'Item yang Ditonton';

  @override
  String get achievementsStatMovies => 'Film ditonton';

  @override
  String get achievementsStatSeries => 'Serial selesai';

  @override
  String get achievementsStatHours => 'Jam Tontonan';

  @override
  String get achievementsStatDays => 'Hari menonton';

  @override
  String get achievementsStatRewatches => 'Tonton Ulang';

  @override
  String get achievementsStatBestWatchStreak => 'Runtutan Menonton Terbaik';

  @override
  String get achievementsStatBestLoginStreak => 'Runtutan Masuk Terbaik';

  @override
  String get achievementsStatMostEpisodes => 'Episode terbanyak dalam sehari';

  @override
  String get achievementsStatMostMovies => 'Film terbanyak dalam sehari';

  @override
  String get achievementsStatLongestItem => 'Item tunggal terlama';

  @override
  String get achievementsStatBestCombo => 'Kombo terbaik';

  @override
  String get achievementsStatLateNight => 'Sesi Larut Malam';

  @override
  String get achievementsStatEarlyMorning => 'Sesi dini hari';

  @override
  String get achievementsStatWeekend => 'Sesi Akhir Pekan';

  @override
  String get achievementsStatDaysSignedIn => 'Hari masuk';

  @override
  String get achievementsStatLibraries => 'Pustaka yang Dikunjungi';

  @override
  String get achievementsStatGenres => 'Genre yang Ditonton';

  @override
  String get achievementsStatDecades => 'Dekade ditonton';

  @override
  String get achievementsStatCountries => 'Negara ditonton';

  @override
  String get achievementsStatLanguages => 'Bahasa yang Ditonton';

  @override
  String get achievementsStatUsers => 'Pengguna';

  @override
  String get achievementsStatBadgesUnlocked => 'Lencana terbuka';

  @override
  String get achievementsStatScoreEarned => 'Skor terkumpul';

  @override
  String get achievementsStatCommonBadge => 'Lencana paling umum';

  @override
  String get achievementsActivity => 'Aktivitas';

  @override
  String get achievementsActivitySubtitle => 'Yang baru dibuka di server';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user membuka $badge';
  }

  @override
  String get achievementsShop => 'Toko';

  @override
  String get achievementsShopSubtitle =>
      'Gunakan skor untuk peningkatan lainnya';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Belum ada yang dijual saat ini.';

  @override
  String get achievementsBuyConfirm => 'Beli ini?';

  @override
  String get achievementsBuyConfirmBody =>
      'Langsung dipotong dari bank skor Anda.';

  @override
  String get achievementsBuyFailed => 'Tidak dapat membelinya.';

  @override
  String get achievementsScoreBank => 'Saldo skor';

  @override
  String get achievementsBoost => 'Boost XP';

  @override
  String get achievementsBoostBody =>
      'Menggandakan skor selama satu jam. Menggunakannya lagi akan mengulang hitungan satu jam.';

  @override
  String get achievementsDoubleCredit => 'Kredit Ganda';

  @override
  String get achievementsDoubleCreditBody =>
      'Item berikutnya yang Anda selesaikan dihitung dua kali untuk lencana.';

  @override
  String get achievementsStreakFreeze => 'Pembeku Runtutan';

  @override
  String get achievementsStreakFreezeBody =>
      'Melindungi satu hari yang terlewat. Hanya satu yang dapat disimpan.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dimiliki',
      one: '1 dimiliki',
      zero: 'Belum ada',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Sedang aktif';

  @override
  String get achievementsUsePowerUp => 'Gunakan power-up ini?';

  @override
  String get achievementsUsePowerUpBody =>
      'Langsung terpakai begitu Anda mengonfirmasi.';

  @override
  String get achievementsPowerUpFailed =>
      'Tidak dapat menggunakan power-up tersebut.';

  @override
  String get achievementsHours => 'Jam';

  @override
  String get achievementsStreak => 'Runtutan';

  @override
  String get achievementsPeriodWeek => 'Minggu';

  @override
  String get achievementsPeriodMonth => 'Bulan';

  @override
  String get achievementsPeriodYear => 'Tahun';

  @override
  String achievementsDaysWatched(int count) {
    return '$count hari menonton';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count lencana diperoleh';
  }

  @override
  String get achievementsTopDirectors => 'Sutradara teratas';

  @override
  String get achievementsTopActors => 'Aktor teratas';

  @override
  String get achievementsLoadFailed => 'Tidak dapat memuat pencapaian Anda.';

  @override
  String get friends => 'Teman';

  @override
  String get friendsSubtitle =>
      'Lihat siapa yang sedang online dan mengobrol dengan orang di server ini';

  @override
  String get friendsShowButton => 'Tampilkan Tombol Teman';

  @override
  String get friendsShowButtonSubtitle =>
      'Teman dan obrolan dari plugin Achievement Badges';

  @override
  String get friendsMessages => 'Pesan';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan belum dibaca',
      one: '1 pesan belum dibaca',
      zero: 'Tidak ada pesan yang belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Permintaan Pertemanan';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menunggu Anda',
      one: '1 menunggu Anda',
      zero: 'Tidak ada yang menunggu',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Tambah teman';

  @override
  String get friendsAddSubtitle => 'Temukan orang di server ini';

  @override
  String get friendsPrivacy => 'Privasi';

  @override
  String get friendsPrivacySubtitle => 'Yang dapat dilihat teman Anda';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Belum ada teman. Tambahkan orang dari server ini untuk melihat mereka di sini.';

  @override
  String friendsWatching(String title) {
    return 'Sedang menonton $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Terakhir menonton $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Terakhir dilihat $time';
  }

  @override
  String get friendsLoadFailed =>
      'Tidak dapat memuat konten ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get friendsActionFailed =>
      'Tidak berhasil. Coba lagi beberapa saat lagi.';

  @override
  String get friendsIncoming => 'Menunggu Anda';

  @override
  String get friendsOutgoing => 'Dikirim oleh Anda';

  @override
  String get friendsNoRequests => 'Tidak ada permintaan pertemanan.';

  @override
  String get friendsAccept => 'Terima';

  @override
  String get friendsDecline => 'Tolak';

  @override
  String get friendsCancelRequest => 'Batalkan Permintaan';

  @override
  String friendsRequestFrom(String name) {
    return '$name ingin berteman';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Tarik kembali permintaan yang Anda kirim ke $name?';
  }

  @override
  String get friendsSearchHint => 'Cari orang';

  @override
  String get friendsNoMatches => 'Tidak ada yang cocok dengan nama itu.';

  @override
  String friendsRequestSent(String name) {
    return 'Permintaan terkirim ke $name';
  }

  @override
  String get friendsSendRequest => 'Tambahkan sebagai teman';

  @override
  String get friendsSendMessage => 'Kirim pesan';

  @override
  String friendsOpenItem(String title) {
    return 'Buka $title';
  }

  @override
  String get friendsRemove => 'Hapus teman';

  @override
  String friendsRemoveBody(String name) {
    return 'Hapus $name dari daftar teman Anda? Anda dapat menambahkannya lagi nanti.';
  }

  @override
  String get friendsBlock => 'Blokir';

  @override
  String get friendsUnblock => 'Buka Blokir';

  @override
  String friendsBlockBody(String name) {
    return 'Blokir $name? Anda berdua tidak akan bisa saling mengirim pesan langsung. Obrolan grup bersama tetap terbuka.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Buka blokir $name?';
  }

  @override
  String get friendsBlocked => 'Pengguna Diblokir';

  @override
  String friendsProfileHidden(String name) {
    return 'Profil $name bersifat privat.';
  }

  @override
  String get friendsAppearOffline => 'Tampil Offline';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Teman selalu melihat Anda offline';

  @override
  String get friendsHideNowPlaying => 'Sembunyikan Tontonan Saya';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Teman tetap melihat Anda online, tetapi tidak melihat yang sedang diputar';

  @override
  String get friendsHideLastWatched => 'Sembunyikan Tontonan Terakhir Saya';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Teman tidak akan melihat tontonan terakhir Anda saat offline';

  @override
  String get friendsMessageNotifications => 'Notifikasi Pesan';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Tampilkan banner saat teman mengirim pesan kepada Anda';

  @override
  String get friendsMuteDuringPlayback => 'Bisukan Selama Pemutaran';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Tidak ada banner pesan saat video atau game sedang diputar';

  @override
  String get friendsSaveFailed => 'Tidak dapat menyimpan pengaturan Anda.';

  @override
  String get chatNew => 'Pesan Baru';

  @override
  String get chatNewSubtitle => 'Mulai obrolan dengan teman';

  @override
  String get chatNewGroup => 'Grup Baru';

  @override
  String get chatNewGroupSubtitle =>
      'Mengobrol dengan beberapa teman sekaligus';

  @override
  String get chatNone => 'Belum ada pesan.';

  @override
  String get chatYou => 'Anda';

  @override
  String chatYouSaid(String text) {
    return 'Anda: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Cari emoji';

  @override
  String get chatNoRecentEmoji => 'Belum ada emoji terbaru';

  @override
  String get chatViewPhoto => 'Lihat Foto';

  @override
  String get chatHint => 'Tulis pesan';

  @override
  String get chatAttach => 'Kirim Foto';

  @override
  String get chatEdited => 'diedit';

  @override
  String get chatSeen => 'Dilihat';

  @override
  String get chatSent => 'Terkirim';

  @override
  String get chatEditing => 'Mengedit pesan';

  @override
  String get chatMessageOptions => 'Opsi Pesan';

  @override
  String get chatDeleteBody => 'Hapus pesan ini untuk semua orang?';

  @override
  String get chatClear => 'Hapus percakapan';

  @override
  String get chatClearBody =>
      'Hapus semua pesan dalam obrolan ini untuk semua orang?';

  @override
  String get chatGroupInfo => 'Info Grup';

  @override
  String get chatGroupName => 'Nama grup';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota',
      one: '1 anggota',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Pemilik';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Jadikan Admin';

  @override
  String get chatRemoveAdmin => 'Cabut status admin';

  @override
  String get chatRemoveMember => 'Keluarkan dari grup';

  @override
  String get chatAddMember => 'Tambah orang';

  @override
  String get chatNobodyToAdd => 'Tidak ada lagi yang dapat ditambahkan.';

  @override
  String get chatLeave => 'Keluar dari grup';

  @override
  String get chatLeaveBody =>
      'Keluar dari grup ini? Seseorang harus menambahkan Anda kembali untuk bergabung lagi.';

  @override
  String get chatCreate => 'Buat grup';

  @override
  String get chatPickMembers => 'Pilih minimal dua teman';

  @override
  String chatNewMessageFrom(String name) {
    return 'Pesan Baru dari $name';
  }

  @override
  String get chatImageTooLarge => 'Ukuran gambar tersebut melebihi 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Hanya gambar PNG, JPEG, GIF, dan WebP yang dapat dikirim.';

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
  String get analyticsLibraryShare => 'Proporsi Item per Pustaka';

  @override
  String get analyticsTopRating => 'Rating Paling Umum';

  @override
  String get analyticsTypicalRuntime => 'Durasi Umum';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% dari item';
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
  String get audiobookFullTimeline => 'Linimasa Lengkap';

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
    return 'Tanggal Ditambahkan: $date';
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
    return 'Codec audio ($codec) tidak didukung secara langsung.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tips: Jika receiver audio atau soundbar Anda mendukung $codec, aktifkan Audio Passthrough di pengaturan Audio.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Jumlah saluran audio (${channels}ch) melebihi batas pemutar.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tips: Sesuaikan \'Saluran Audio Maksimal\' atau downmixing multisaluran di pengaturan Audio.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Subtitle ASS/SSA memerlukan transkode karena putar langsung dinonaktifkan.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tips: Aktifkan \'Putar Langsung ASS/SSA\' di pengaturan Pemutaran agar dapat diputar langsung tanpa transkode.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Subtitle PGS memerlukan transkoding karena Putar Langsung dinonaktifkan.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tips: Aktifkan \'Putar Langsung PGS\' di pengaturan Pemutaran agar dapat diputar langsung tanpa transkode.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Format subtitle ($codec) tidak didukung secara langsung dan harus ditanamkan ke video.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Bitrate file ($fileBitrate) melebihi batas streaming yang dikonfigurasi ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Bitrate file ($fileBitrate) melebihi batas streaming yang diatur di server ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tips: Tingkatkan \'Bitrate Streaming Maksimal\' di pengaturan Pemutaran untuk mengizinkan stream langsung.';

  @override
  String get transcodeResolutionHint =>
      'Tips: Tingkatkan \'Resolusi Maksimal\' di pengaturan Pemutaran untuk mengizinkan stream langsung.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Rentang dinamis video (misalnya Dolby Vision / HDR) tidak didukung oleh layar ini.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Putar langsung lapisan peningkatan Dolby Vision Profile 7 dinonaktifkan.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tips: Aktifkan \'Putar Langsung Dolby Vision Profile 7\' di pengaturan Pemutaran jika layar Anda mendukungnya.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkode lebih diutamakan untuk fallback Dolby Vision sesuai pengaturan pengguna.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tips: Atur \'Fallback Dolby Vision\' ke \'Putar sebagai HDR10\' di pengaturan Pemutaran untuk menghindari transkode.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Layar yang terhubung tidak melaporkan dukungan untuk HDR atau Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Layar yang terhubung tidak memiliki dukungan HDR10 yang diperlukan untuk fallback Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Laju sampel audio tidak didukung.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Kedalaman bit audio tidak didukung.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Frame referensi video melebihi batas pemutar.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Video anamorfik tidak didukung.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Video interlaced tidak didukung.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Stream audio sekunder memerlukan transkoding.';

  @override
  String get transcodeDirectPlayError =>
      'Putar langsung tidak didukung untuk format media ini.';

  @override
  String get sortServerOrder => 'Urutan Server';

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
    return 'Urutkan: $option';
  }

  @override
  String get playlistSortOptions => 'Opsi Urutan Playlist';

  @override
  String playlistSortPill(String sort) {
    return 'Urutkan: $sort';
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
  String get addToWatchlist => 'Tambahkan ke Daftar Tontonan';

  @override
  String get removeFromWatchlist => 'Keluarkan dari Daftar Tontonan';

  @override
  String get watchlistUpdateFailed => 'Gagal memperbarui Daftar Tontonan';

  @override
  String get adminSearchParameters => 'Parameter Pencarian';

  @override
  String get adminCurrentMetadata => 'Metadata Saat Ini';

  @override
  String get adminLabelYear => 'Tahun';

  @override
  String get adminReplaceImages => 'Ganti Gambar yang Ada';

  @override
  String get adminBackToSearch => 'Kembali ke Kriteria Pencarian';

  @override
  String get grouping => 'Pengelompokan';

  @override
  String get groupByType => 'Kelompokkan berdasarkan Jenis';

  @override
  String get playlistTypes => 'Jenis Daftar Putar';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Video Musik';

  @override
  String get playlistTypeAudio => 'Audio (Musik)';

  @override
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Buku';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Campuran';

  @override
  String get videoPlaylistsSection => 'Daftar Putar Video';

  @override
  String get musicVideoPlaylistsSection => 'Daftar Putar Video Musik';

  @override
  String get audioPlaylistsSection => 'Playlist Audio';

  @override
  String get audiobookPlaylistsSection => 'Daftar Putar Buku Audio';

  @override
  String get bookPlaylistsSection => 'Daftar Putar Buku';

  @override
  String get photoPlaylistsSection => 'Daftar Putar Foto';

  @override
  String get mixedPlaylistsSection => 'Daftar Putar Campuran';

  @override
  String get currentTime => 'Waktu Saat Ini';

  @override
  String get playbackTimeDisplay => 'Waktu Bilah Progres';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Pilih label waktu yang muncul di sekitar bilah progres pemutaran.';

  @override
  String get playbackTimeTotal => 'Durasi total';

  @override
  String get playbackTimeRemaining => 'Waktu tersisa';

  @override
  String get playbackTimeEndsAt => 'Berakhir pukul';

  @override
  String get playbackTimeElapsed => 'Waktu berjalan';

  @override
  String get playbackTimeVideoSection => 'Pemutar Video';

  @override
  String get playbackTimeMusicSection => 'Pemutar Musik';

  @override
  String get playbackTimeSlotDescription =>
      'Pilih apa yang ditampilkan di sini, atau sembunyikan.';

  @override
  String get playbackTimeAboveBarLeft => 'Di atas bilah, kiri';

  @override
  String get playbackTimeAboveBarCenter => 'Di atas bilah, tengah';

  @override
  String get playbackTimeAboveBarRight => 'Di atas bilah, kanan';

  @override
  String get playbackTimeBelowBarLeft => 'Di bawah bilah, kiri';

  @override
  String get playbackTimeBelowBarCenter => 'Di bawah bilah, tengah';

  @override
  String get playbackTimeBelowBarRight => 'Di bawah bilah, kanan';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Pilih apa yang ditampilkan di sisi kanan bilah progres musik.';

  @override
  String get groupByTitle => 'Kelompokkan berdasarkan';

  @override
  String get groupByDecade => 'Dekade (Tahun)';

  @override
  String get groupByParentalRating => 'Batas Usia';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Tampilkan Alfabet';

  @override
  String get libraryFolderView => 'Tampilan Folder';

  @override
  String get personalRatingStyle => 'Gaya Rating Pribadi';

  @override
  String get personalRatingThumbs => 'Suka / tidak suka';

  @override
  String get personalRatingStars => '5 bintang';

  @override
  String get personalRatingNumeric => 'Skor angka dari 10';

  @override
  String get personalRatingIntervals => 'Interval Rating';

  @override
  String get personalRatingIntervalWhole => 'Bulat (1)';

  @override
  String get personalRatingIntervalHalf => 'Setengah (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Seperempat (0.25)';

  @override
  String get rate => 'Beri Rating';

  @override
  String get like => 'Suka';

  @override
  String get dislike => 'Tidak Suka';

  @override
  String get personalRatingClear => 'Hapus rating';

  @override
  String get personalRatingRated => 'Sudah Diberi Rating';

  @override
  String get personalRatingMine => 'Rating Saya';

  @override
  String get personalRatingSaveFailed => 'Tidak dapat menyimpan rating';

  @override
  String get increase => 'Naikkan';

  @override
  String get decrease => 'Turunkan';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Sedang Ditonton';

  @override
  String get filterUnreleased => 'Belum Tayang';

  @override
  String get filterTrailers => 'Trailer';

  @override
  String get filterExtras => 'Ekstra';

  @override
  String get filterThemeSongs => 'Lagu Tema';

  @override
  String get filterThemeVideos => 'Video Tema';

  @override
  String get source => 'Sumber';

  @override
  String get years => 'Tahun';

  @override
  String get audioLanguage => 'Bahasa Audio';

  @override
  String get subtitleLanguage => 'Bahasa Subtitle';

  @override
  String get clearFilters => 'Hapus Filter';

  @override
  String get seerrShortcutsRow => 'Jelajahi Seerr';

  @override
  String get seerrReleased => 'Dirilis';

  @override
  String get seerrMinRating => 'Rating Minimum';

  @override
  String get seerrMinVotes => 'Suara Minimum';

  @override
  String get seerrOriginalLanguage => 'Bahasa Asli';

  @override
  String get seerrRuntime => 'Durasi';

  @override
  String get seerrStatusReturning => 'Akan Kembali';

  @override
  String get seerrStatusPlanned => 'Direncanakan';

  @override
  String get seerrStatusInProduction => 'Dalam Produksi';

  @override
  String get seerrStatusCanceled => 'Dibatalkan';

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
  String get subtitleHdrSeparate => 'Gaya HDR Terpisah';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Warna putih jauh lebih terang di HDR dibandingkan di SDR, jadi gaya yang lebih redup di sini mencegah silau';

  @override
  String get subtitleBold => 'Teks Tebal';

  @override
  String get subtitleStrokeWidth => 'Ketebalan Garis Tepi Teks';

  @override
  String get subtitleFont => 'Font';

  @override
  String get subtitleFontDescription =>
      'Font diunduh dari Google Fonts saat pertama kali Anda memilihnya';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Gagal mengunduh $font';
  }

  @override
  String get subtitleShadow => 'Bayangan Teks';

  @override
  String get subtitleShadowIntensity => 'Intensitas Bayangan';

  @override
  String get subtitleShadowOffset => 'Jarak Bayangan';

  @override
  String get subtitleShadowBlur => 'Keburaman Bayangan';

  @override
  String get scrollSensitivity => 'Sensitivitas Gulir';

  @override
  String get scrollSensitivitySubtitle =>
      'Jarak gulir untuk setiap klik roda mouse';

  @override
  String get mediaDetailsAndSpoilers => 'Detail Media dan Spoiler';

  @override
  String get openTrailersExternally => 'Buka Trailer di Aplikasi Eksternal';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailer dibuka di aplikasi YouTube atau browser, bukan pemutar bawaan';

  @override
  String get hideDetailsMediaDescription => 'Sembunyikan Deskripsi Media';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Sembunyikan teks deskripsi film atau episode.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Atur Visibilitas Deskripsi Media';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Sembunyikan deskripsi media di berbagai halaman detail.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Visibilitas Deskripsi Media';

  @override
  String get hideMediaDescriptionMovie => 'Halaman Film';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Sembunyikan deskripsi di halaman detail film';

  @override
  String get hideMediaDescriptionShow => 'Halaman Serial';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Sembunyikan deskripsi di halaman detail serial TV';

  @override
  String get hideMediaDescriptionSeason => 'Halaman Musim';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Sembunyikan deskripsi di halaman detail musim';

  @override
  String get hideMediaDescriptionEpisode => 'Halaman Episode';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Sembunyikan deskripsi di halaman detail episode, daftar episode musim, dan panel pemutar';

  @override
  String get hideMediaDescriptionBoxSet => 'Halaman Koleksi';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Sembunyikan deskripsi di halaman koleksi dan box set';

  @override
  String get detailUseSeriesThumbnails => 'Gunakan Thumbnail Serial';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Ganti semua thumbnail di halaman detail Klasik dengan thumbnail serial';

  @override
  String get minimalistEpisodeDetails => 'Detail Episode Minimalis';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Tampilkan deskripsi, durasi, dan progres setiap episode pada kartu episode gaya Minimalis.';

  @override
  String get hideHomeMediaDescription => 'Sembunyikan Deskripsi Media';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Sembunyikan teks deskripsi film atau episode.';

  @override
  String get hideHomeWatchProgress => 'Sembunyikan Progres Tontonan';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Sembunyikan bilah progres pada poster yang sudah mulai Anda tonton.';

  @override
  String get hideHomeUnwatchedCount => 'Sembunyikan Jumlah Belum Ditonton';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Sembunyikan lencana jumlah episode yang tersisa untuk ditonton.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Lanjutkan Menonton dan Berikutnya';

  @override
  String get setupSkip => 'Lewati penyiapan';

  @override
  String get setupNavbarQuestion => 'Di mana posisi navigasi?';

  @override
  String get setupMediaBarQuestion =>
      'Bagaimana tampilan bagian atas layar Beranda Anda?';

  @override
  String get setupHomeRowsQuestion => 'Bagaimana tampilan baris Anda?';

  @override
  String get setupDetailQuestion =>
      'Bagaimana tampilan film atau serial saat Anda membukanya?';

  @override
  String get setupTourQuestion => 'Semua siap. Ini fitur lain yang tersedia.';

  @override
  String get setupPlaybackLanguages => 'Bahasa Pemutaran';

  @override
  String get setupOptional => 'Opsional';

  @override
  String get setupStyleClassic => 'Klasik';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Ringkas. Lebih banyak baris di layar sekaligus.';

  @override
  String get setupRowsModernHint =>
      'Kartu lebih besar dengan judul di bawahnya.';

  @override
  String get setupRowsCarouselHint =>
      'Poster dengan panel detail besar di bawahnya.';

  @override
  String get setupDetailClassicHint =>
      'Semua elemen terpusat dalam satu tumpukan.';

  @override
  String get setupDetailModernHint =>
      'Sinematik, dengan tab untuk pemeran dan ekstra.';

  @override
  String get setupStyleSpotlight => 'Sorotan';

  @override
  String get setupDetailSpotlightHint =>
      'Berfokus pada visual utama, dengan kartu pop-up untuk pemeran dan konten tambahan.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Layar penuh, dengan bagian yang ditumpuk, bukan dalam tab.';

  @override
  String get setupStyleMinimalist => 'Minimalis';

  @override
  String get setupDetailMinimalistHint =>
      'Gambar, satu tombol putar, dan daftar episode.';

  @override
  String get setupStyleStage => 'Panggung';

  @override
  String get setupDetailStageHint =>
      'Poster di bagian depan, dengan tombol putar di bawahnya dan detail di sampingnya.';

  @override
  String get setupStylePremiere => 'Perdana';

  @override
  String get setupDetailPremiereHint =>
      'Judul di tengah latar belakang layar penuh, dengan informasi lainnya di bagian bawah halaman.';

  @override
  String get setupStyleQuickLook => 'Lihat Cepat';

  @override
  String get setupDetailQuickLookHint =>
      'Panel di atas layar yang sedang Anda buka, berisi tombol putar dan info utama, dengan akses satu tekan ke halaman lengkap.';

  @override
  String get setupStyleFrost => 'Kaca Buram';

  @override
  String get setupDetailFrostHint =>
      'Judul dalam panel kaca di atas gambar buram, dengan tab di bawah tombol.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Tab berlampu di atas judul, tombol putar berbentuk tiket, dan setiap bagian halaman di tabnya masing-masing.';

  @override
  String get marqueeNowShowing => 'Sedang Tayang';

  @override
  String get marqueeDirectorsWriters => 'Sutradara dan Penulis';

  @override
  String get marqueePartOf => 'Bagian dari';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Putar Langsung di perangkat ini';

  @override
  String get marqueeEpisodeDetails => 'Detail Episode';

  @override
  String get marqueeOpenSeason => 'Buka musim';

  @override
  String get marqueeNowReading => 'Sedang Dibaca';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, buku $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Bab $number dari $count';
  }

  @override
  String get marqueePerson => 'Orang';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dalam $count judul',
      one: 'Dalam 1 judul',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Segera Tayang';

  @override
  String get marqueeNotInLibrary => 'Tidak ada di pustaka Anda';

  @override
  String marqueeRequestedOn(String date) {
    return 'Diminta $date';
  }

  @override
  String get marqueeArtist => 'Artis';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count film',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position dari $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count di pustaka Anda';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkode di perangkat ini';

  @override
  String get setupNavbarStyleQuestion => 'Bagaimana tampilan bilah bawah?';

  @override
  String get setupTopNavbarStyleQuestion => 'Bagaimana tampilan bilah atas?';

  @override
  String get setupSidebarStyleQuestion => 'Bagaimana tampilan bilah samping?';

  @override
  String get setupNavbarStyleDockHint =>
      'Bilah pil mengambang dengan label di bawah setiap tab.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Cari memiliki tombol sendiri, dan bilah mengecil saat Anda menggulir.';

  @override
  String get setupNavbarStyleStripHint =>
      'Bilah lebar penuh di sepanjang tepi bawah.';

  @override
  String get setupPickALook => 'Pilih tampilan';

  @override
  String get setupTourMoreHeader => 'Masih banyak lagi di Pengaturan';

  @override
  String get setupTourBulletRequests => 'Permintaan Seerr';

  @override
  String get setupTourBulletThemes => 'Tema kustom';

  @override
  String get setupTourBulletDownloads => 'Unduhan offline';

  @override
  String get setupTourBulletMore => 'Dan banyak lagi';

  @override
  String setupStepOf(int current, int total) {
    return 'Langkah $current dari $total';
  }

  @override
  String get setupCurrent => 'Saat Ini';

  @override
  String get setupMoonbaseTitle => 'Tambahkan Moonbase ke server Anda';

  @override
  String get setupMoonbaseHint =>
      'Plugin server gratis yang membuka lebih banyak fitur Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase gratis dan berjalan di server Anda. Dengan Moonbase, Moonfin mendapatkan:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Hanya admin server yang dapat memasangnya. Kirimkan tautan ini kepada mereka.';

  @override
  String get setupMoonbaseManualSteps =>
      'Pemasangannya memerlukan beberapa langkah di server Anda. Semuanya ada di tautan ini.';

  @override
  String get setupMoonbaseInstalling => 'Menginstal Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase sudah terpasang. Plugin ini aktif saat server dimulai ulang, yang akan menghentikan semua pemutaran saat ini.';

  @override
  String get setupMoonbaseRestarting =>
      'Server sedang dimulai ulang. Moonbase akan aktif setelah server kembali berjalan.';

  @override
  String get moonbaseFeatureSync =>
      'Pengaturan tersinkronisasi di semua perangkat Anda';

  @override
  String get moonbaseFeatureRatings => 'Rating tambahan dan ulasan TMDB';

  @override
  String get moonbaseFeatureRows => 'Baris kustom dari daftar favorit Anda';

  @override
  String get moonbaseFeatureGames =>
      'Game retro dengan data simpanan tersinkronisasi';

  @override
  String get moonbaseFeatureCalendar => 'Kalender tayangan mendatang';

  @override
  String get moonbaseFeatureCollections =>
      'Urutan Anda sendiri untuk setiap koleksi';

  @override
  String get moonbaseFeatureMessages => 'Pesan dari admin server Anda';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase tidak dapat diinstal. $error';
  }

  @override
  String get setupTvHint =>
      'Atas dan bawah untuk pratinjau · OK untuk memilih · Kembali dua kali untuk melewati';

  @override
  String get setupNavbarTopHint => 'Tab di sepanjang bagian atas layar.';

  @override
  String get setupNavbarLeftHint => 'Bilah ikon ramping di sisi kiri.';

  @override
  String get setupNavbarBottomHint =>
      'Tab di sepanjang tepi bawah, mudah dijangkau ibu jari.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Visual besar dengan judul, detail, dan ringkasan di atasnya.';

  @override
  String get setupMediaBarMakdHint =>
      'Visual besar yang menonjolkan logo judul berukuran besar.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Judul ditata seperti punggung buku di rak, dengan judul unggulan menghadap ke depan.';

  @override
  String get setupMediaBarGalleryHint =>
      'Judul unggulan tampil penuh, dengan beberapa judul berikutnya berjajar di sampingnya.';

  @override
  String get setupMediaBarBannerHint =>
      'Banner lebih pendek di atas baris Anda agar lebih banyak baris muat di layar.';

  @override
  String get setupMediaBarAyaHint =>
      'Gambar tampil utama dalam panel berbingkai, dengan baris Anda tepat di bawahnya.';

  @override
  String get setupMediaBarOffHint =>
      'Tanpa area unggulan. Beranda langsung menampilkan baris Anda.';

  @override
  String get runSetupAgain => 'Jalankan penyiapan lagi';

  @override
  String get serverMessages => 'Pesan';

  @override
  String get serverMessagesEmpty => 'Belum ada pesan dari server Anda';

  @override
  String get serverMessagesMarkAllRead => 'Tandai semua sudah dibaca';

  @override
  String get serverMessagesShowButton => 'Tampilkan Tombol Pesan';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Menambahkan tombol di menu untuk pesan dari admin server Anda';

  @override
  String get showBookDiscoverTab => 'Tampilkan Jelajah di Pustaka Buku';

  @override
  String get showBookDiscoverTabDescription =>
      'Jelajahi judul dari Open Library dan LibriVox di pustaka buku dan buku audio Anda';

  @override
  String get bookFoldersAsSeries => 'Anggap folder buku sebagai seri';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Anggap folder berisi buku sebagai serial alih-alih mengandalkan metadata tiap buku';

  @override
  String get autoDownloadNewEpisodes => 'Unduh otomatis episode baru';

  @override
  String get autoDownloadStop => 'Hentikan unduhan otomatis';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mengunduh episode baru, hingga $count episode yang belum ditonton dalam satu waktu',
      one: 'Mengunduh episode baru, hingga 1 episode yang belum ditonton dalam satu waktu',
      zero: 'Mengunduh setiap episode baru',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Aktif • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Kualitas transkode hanya diunduh saat Moonfin terbuka. Kualitas asli juga diunduh di latar belakang.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Unduhan transkode tidak dapat dilanjutkan setelah terputus dan akan dimulai ulang dari awal. Kualitas asli dapat dilanjutkan.';

  @override
  String get autoDownloadForegroundOnly => 'Hanya diunduh saat Moonfin terbuka';

  @override
  String get autoDownloadQualityTitle => 'Kualitas unduhan otomatis';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Unduhan otomatis diaktifkan untuk $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Unduhan otomatis dihentikan untuk $title';
  }

  @override
  String get smartDownloadsSection => 'Unduhan cerdas';

  @override
  String get smartDownloadsEnable => 'Unduh Episode Berikutnya';

  @override
  String get smartDownloadsEnableDescription =>
      'Saat Anda selesai menonton satu episode di perangkat mana pun, Moonfin akan mengunduh episode berikutnya. Episode yang diunduh akan dihapus setelah ditonton.';

  @override
  String get smartDownloadsKeepReady => 'Episode yang Tetap Diunduh';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menjaga $count episode berikutnya tetap terunduh',
      one: 'Menjaga episode berikutnya tetap terunduh',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Episode yang sudah diunduh tetap tersimpan di perangkat Anda. Jumlah baru berlaku untuk unduhan mendatang.';

  @override
  String get autoDownloadSection => 'Unduhan otomatis';

  @override
  String get autoDownloadEnable => 'Aktifkan Unduhan Otomatis';

  @override
  String get autoDownloadEnableSubtitle =>
      'Mengunduh episode baru dari serial yang Anda ikuti. Episode yang sudah ada tetap dapat diunduh secara manual.';

  @override
  String get autoDownloadKeepUnwatched => 'Simpan Episode Belum Ditonton';

  @override
  String get autoDownloadKeepAll => 'Semua';

  @override
  String get autoDownloadDelete => 'Hapus Episode yang Diunduh';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Waktu untuk menghapus episode yang diunduh dari serial yang Anda ikuti setelah ditonton';

  @override
  String get removeWatchedDownloads => 'Hapus Unduhan yang Sudah Ditonton';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Waktu untuk menghapus episode dan film yang Anda unduh sendiri. Hanya yang ditonton setelah fitur ini diaktifkan yang akan dihapus';

  @override
  String get removeWatchedAsk => 'Tanya saya';

  @override
  String get deleteFinishedDownloadTitle => 'Hapus unduhan ini?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Anda telah selesai menonton $title. Hapus unduhannya untuk mengosongkan ruang, atau tetap simpan dan jangan tanya lagi.';
  }

  @override
  String get notNow => 'Nanti Saja';

  @override
  String get keepDownloaded => 'Tetap Simpan Unduhan';

  @override
  String get keepDownloadedSubtitle =>
      'Jangan pernah hapus secara otomatis setelah ditonton';

  @override
  String get autoDownloadDeleteNever => 'Tidak Pernah';

  @override
  String get autoDownloadDeleteImmediately => 'Segera setelah ditonton';

  @override
  String get autoDownloadDeleteAfterDay => '1 hari setelah ditonton';

  @override
  String get autoDownloadDeleteAfterWeek => '1 minggu setelah ditonton';

  @override
  String get autoDownloadBackgroundRefresh => 'Periksa di Latar Belakang';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Izinkan sistem memeriksa episode baru secara berkala saat Moonfin ditutup';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Segarkan App di Latar Belakang dinonaktifkan untuk Moonfin. Aktifkan di Pengaturan iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Penggunaan latar belakang dibatasi untuk Moonfin di Pengaturan Android.';

  @override
  String get autoDownloadCheckNow => 'Periksa Sekarang';

  @override
  String get autoDownloadChecking => 'Memeriksa...';

  @override
  String get autoDownloadNeverChecked => 'Belum diperiksa';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episode dalam antrean',
      one: '1 episode dalam antrean',
      zero: 'tidak ada yang baru',
    );
    return 'Pemeriksaan terakhir $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Pemeriksaan terakhir $when gagal: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Serial yang diikuti';

  @override
  String get autoDownloadNoSubscriptions =>
      'Buka serial dan pilih \"Unduh otomatis episode baru\" dari menu unduhannya';

  @override
  String get autoDownloadRemove => 'Berhenti mengikuti';

  @override
  String get autoDownloadStorageFull => 'Penyimpanan tidak cukup';

  @override
  String get autoDownloadWaitingForWifi => 'Menunggu Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Mengunduh';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Mengunduh ($done/$total)';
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
      other: 'Unduhan selesai',
      one: 'Unduhan selesai',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name disimpan untuk offline';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item disimpan untuk akses offline',
      one: '1 item disimpan untuk akses offline',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episode',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Unduhan gagal';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Pesan jarak jauh';

  @override
  String get serverMessagesNotificationReceived => 'Pesan diterima';

  @override
  String get downloadStorageLimitReached =>
      'Batas penyimpanan tercapai. Kosongkan ruang atau tingkatkan batas.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Penyimpanan tidak cukup: perlu $needed, tersisa $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Penyimpanan tidak cukup untuk episode baru';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode menunggu ruang tersedia.',
      one: '$name memerlukan $size.',
    );
    return '$_temp0 Kosongkan ruang atau naikkan batas unduhan.';
  }

  @override
  String get pageTransitions => 'Transisi Halaman';

  @override
  String get pageTransitionsSubtitle =>
      'Mengatur durasi pudar saat berpindah antarhalaman';

  @override
  String get navigationSpeed => 'Kecepatan Navigasi';

  @override
  String get navigationSpeedSubtitle =>
      'Mengatur seberapa cepat indikator fokus berpindah di antara item dan baris';

  @override
  String get modernCardsTransitionSpeed => 'Kecepatan Transisi Kartu Modern';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Menyesuaikan kecepatan animasi saat memperbesar kartu modern yang difokuskan';

  @override
  String get animationSpeedExtraSlow => 'Ekstra Lambat';

  @override
  String get animationSpeedSlow => 'Lambat';

  @override
  String get animationSpeedMedium => 'Sedang';

  @override
  String get animationSpeedFast => 'Cepat';

  @override
  String get animationSpeedOff => 'Nonaktif';

  @override
  String get pageTransitionFadeNone => 'Tanpa Pudar';

  @override
  String get pageTransitionFadeShort => 'Pudar Singkat';

  @override
  String get pageTransitionFadeMedium => 'Pudar Sedang';

  @override
  String get pageTransitionFadeLong => 'Pudar Lama';

  @override
  String get siriRemoteSwipeSensitivity => 'Sensitivitas Usapan Touchpad';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Seberapa jauh fokus berpindah untuk setiap usapan di touchpad Siri Remote';

  @override
  String get appleTvHomeScreen => 'Layar utama Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Konten yang ditampilkan layar utama Apple TV di atas ikon Moonfin saat dipilih. Pengaturan ini hanya tersimpan di perangkat ini.';

  @override
  String get topShelfLatestMedia => 'Media terbaru';

  @override
  String get topShelfAppBanner => 'Banner Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Jauhkan Video dari Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Dalam mode lanskap, area kamera menutupi satu tepi layar. Opsi ini menahan gambar agar tidak tertutup, dan hanya berpengaruh pada video yang cukup lebar hingga mencapai bagian tersebut.';

  @override
  String get bottomNavbarStyle => 'Gaya Bilah Bawah';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Terpisah';

  @override
  String get bottomNavbarStyleStrip => 'Strip';

  @override
  String get bottomNavbarTabs => 'Tab Bilah Bawah';

  @override
  String get bottomNavbarTabsDescription =>
      'Sematkan hingga 3 tab di antara Beranda dan Anda. Lainnya tersedia di hub bilah navigasi bawah.';

  @override
  String get bottomNavbarTabsAutomatic => 'Otomatis';

  @override
  String get bottomNavbarTabsPinned => 'Disematkan';

  @override
  String get bottomNavbarTabsAvailable => 'Tersedia';

  @override
  String get bottomNavbarTabsReset => 'Atur Ulang ke Otomatis';

  @override
  String get bottomNavbarTabsLimit =>
      'Anda dapat menyematkan hingga 3 tab. Keluarkan satu untuk menyematkan yang lain.';

  @override
  String get bottomNavbarTabTurnedOff => 'Dinonaktifkan di bagian Tombol';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Pada gaya Terpisah, Cari selalu memiliki tombol sendiri.';

  @override
  String get bottomNavbarButtonsNote =>
      'Pengaturan ini menentukan apa yang tampil di hub bilah navigasi bawah dan tab mana yang dapat Anda sematkan ke bilah bawah. Tab yang sudah ada di bilah tidak tercantum di sini.';

  @override
  String get navYou => 'Anda';

  @override
  String get cinemaSkipPrerolls => 'Tombol Lewati Cinema Mode';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Tampilkan tombol Lewati selama trailer, iklan, dan tayangan pembuka lainnya di Mode Sinema.';

  @override
  String get detailsPage => 'Halaman Detail';

  @override
  String get storageAndDownloads => 'Penyimpanan & Unduhan';

  @override
  String get integrations => 'Integrasi';

  @override
  String get settingsSync => 'Sinkronisasi Pengaturan';

  @override
  String get settingsSyncSubtitle =>
      'Sinkronisasi plugin Moonbase dan profil kustomisasi';

  @override
  String get navigationBar => 'Bilah Navigasi';

  @override
  String get homeRows => 'Baris';

  @override
  String get arrangeRows => 'Atur Baris';

  @override
  String get arrangeRowsSubtitle =>
      'Aktifkan dan nonaktifkan baris serta pindahkan dengan Kiri dan Kanan';

  @override
  String get homeRowsSubtitle =>
      'Aktifkan atau nonaktifkan baris dan ubah urutannya';

  @override
  String get rowOptions => 'Opsi Baris';

  @override
  String get rowOptionsSubtitle => 'Pengurutan dan konten untuk setiap baris';

  @override
  String get imageTypePerRow => 'Jenis Gambar per Baris';

  @override
  String get externalSources => 'Sumber Eksternal';

  @override
  String get qualityAndDecoding => 'Kualitas & Dekode';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrate, resolusi, dekoding, HDR, dan Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Lewati & Putar Otomatis';

  @override
  String get advancedPlayback => 'Pemutaran Lanjutan';

  @override
  String get advancedPlaybackSubtitle =>
      'Rute pemutar, pemutar eksternal, dan mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Buka di Pemutar Eksternal';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Stream Transkode: Kualitas Tinggi (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Stream Transkode: Kualitas Sedang (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Stream Transkode: Kualitas Rendah (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Masuk, kode PIN, Mode Anak, kontrol orang tua, dan sinkronisasi pengaturan';

  @override
  String get settingsGeneralSubtitle => 'Bahasa, jam, input, dan performa';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigasi, layar beranda, pustaka, halaman detail, dan tema';

  @override
  String get settingsHomeScreenSubtitle =>
      'Baris, bilah media, tampilan, dan sumber eksternal';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Visibilitas, urutan, dan halaman pustaka';

  @override
  String get settingsDetailsPageSubtitle =>
      'Tata letak, tombol, bagian, rating, dan musik tema';

  @override
  String get settingsPlaybackSubtitle =>
      'Pemutar, kualitas, audio, subtitle, fitur lewati, dan nonton bareng';

  @override
  String get settingsStorageSubtitle =>
      'Unduhan, lokasi penyimpanan, dan cache gambar';

  @override
  String get settingsServicesSubtitle => 'Seerr dan Lencana Pencapaian';

  @override
  String get settingsSignInSection => 'Masuk';

  @override
  String get settingsFamilySection => 'Keluarga';

  @override
  String get settingsServersSection => 'Server';

  @override
  String get settingsLanguageSection => 'Bahasa';

  @override
  String get settingsInputSection => 'Input';

  @override
  String get settingsMotionSection => 'Gerakan';

  @override
  String get settingsContentsSection => 'Konten';

  @override
  String get settingsLooksSection => 'Tampilan';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio & Subtitle';

  @override
  String get settingsSkippingAndQueueSection => 'Lewati & Antrean';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Diaktifkan';

  @override
  String get settingsAdvancedSection => 'Lanjutan';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekode & Rendering';

  @override
  String get settingsAudioStreamSection => 'Stream Audio';

  @override
  String get settingsAudioOutputSection => 'Output Audio';

  @override
  String get settingsPassthroughSettingsSection => 'Pengaturan Passthrough';

  @override
  String get settingsSeerrHomePageRowsSection => 'Baris Halaman Beranda Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Baris Beranda Kustom Tersimpan';

  @override
  String get settingsRewatchSection => 'Tonton Ulang';

  @override
  String get favoritesSwitchViewSection => 'Ganti Tampilan';

  @override
  String get playerSettingsSubtitle =>
      'Kontrol, navigasi durasi, tombol pemutar, dan trick play';

  @override
  String get siloPasswordChangeTitle => 'Buat Kata Sandi Baru';

  @override
  String get siloPasswordChangeMessage =>
      'Akun ini menggunakan kata sandi sementara. Buat kata sandi baru untuk menyelesaikan proses masuk.';

  @override
  String get siloPasswordChangeNew => 'Kata Sandi Baru';

  @override
  String get siloPasswordChangeConfirm => 'Konfirmasi Kata Sandi Baru';

  @override
  String get siloPasswordChangeSubmit => 'Ubah Kata Sandi';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gunakan minimal $count karakter',
      one: 'Gunakan minimal 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Kata sandi terlalu panjang';

  @override
  String get siloPasswordChangeMismatch => 'Kata sandi tidak cocok';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Pilih kata sandi yang berbeda dari kata sandi sementara';

  @override
  String get siloPasswordChangeFailed =>
      'Tidak dapat mengubah kata sandi. Coba lagi.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Akun ini menggunakan kata sandi sementara, dan server ini tidak mengizinkan perubahan di sini. Ubah melalui aplikasi web Silo, lalu masuk kembali.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Kata sandi Anda telah diubah. Masuk dengan kata sandi baru.';

  @override
  String get siloServerRowSubtitle => 'Dari server Anda';

  @override
  String get playlistSortReleaseDate => 'Tanggal Rilis';

  @override
  String get playlistSortCriticRating => 'Rating Kritikus';

  @override
  String get playlistSortRuntime => 'Durasi';

  @override
  String get playlistSortLastPlayed => 'Terakhir Diputar';

  @override
  String get playlistSortPlayCount => 'Jumlah Pemutaran';

  @override
  String get playlistSortRandom => 'Acak';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktif',
      one: '1 aktif',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Tidak ada trek yang cocok dengan filter aktif';

  @override
  String get librarySortPlaylistOrder => 'Urutan Daftar Putar';

  @override
  String get librarySortDateAdded => 'Tanggal Ditambahkan';

  @override
  String get librarySortDateEpisodeAdded => 'Tanggal Episode Ditambahkan';

  @override
  String get librarySortParentalRating => 'Batas Usia';

  @override
  String get librarySortMyRating => 'Rating Saya';

  @override
  String get librarySortAlbumArtist => 'Artis Album';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artis';

  @override
  String get librarySortTrackNumber => 'Nomor Trek';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Folder Lebih Dulu';

  @override
  String get librarySortLength => 'Durasi';

  @override
  String get homeScreenBackdrop => 'Latar Belakang Layar Beranda';

  @override
  String get homeScreenBackdropFullScreen => 'Layar Penuh';

  @override
  String get homeScreenBackdropCorner => 'Sudut';

  @override
  String get homeScreenBackdropTop => 'Atas';

  @override
  String get detailsScreenBackdrop => 'Latar Belakang Layar Detail';

  @override
  String get shuffleBackdrops => 'Acak Latar Belakang';

  @override
  String get shuffleBackdropsDescription =>
      'Tampilkan latar belakang sesuai urutan server atau acak';

  @override
  String get backdropDuration => 'Durasi Latar Belakang';

  @override
  String get detailsBackdropSize => 'Ukuran Latar Belakang';

  @override
  String get detailsBackdropFullScreen => 'Layar Penuh';

  @override
  String get detailsBackdropFit => 'Sesuai';

  @override
  String get libraryBackdrops => 'Latar Belakang Pustaka';

  @override
  String get playbackInfoChannel => 'Saluran';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Alasan';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Pemeriksaan Kompatibilitas Server';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitrate tidak tersedia';

  @override
  String get playbackInfoQualityLimit => 'Batas Kualitas';

  @override
  String get playbackInfoFrameRate => 'Frame Rate';

  @override
  String get playbackInfoDelivery => 'Penyajian';

  @override
  String get playbackInfoFile => 'File';

  @override
  String get playbackInfoTechnical => 'Teknis';

  @override
  String get playbackInfoDevice => 'Perangkat';

  @override
  String get playbackInfoAudioRoute => 'Rute Audio';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count saluran';
  }

  @override
  String get playbackInfoBurnedIn => 'Ditanamkan oleh server';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (asli $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (dikonversi dari $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, dikonversi dari $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'Memutar file asli apa adanya.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Server sedang mengemas ulang file tanpa mengonversinya.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Server meneruskan saluran tanpa mengonversinya.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'header stream';

  @override
  String get playbackInfoRateSourceMeasured => 'terukur';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Frame Rate Server';

  @override
  String get playbackInfoScan => 'Pemindaian';

  @override
  String get playbackInfoProgressive => 'Progresif';

  @override
  String get playbackInfoInterlaced => 'Interlaced';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (field berulang)';

  @override
  String get playbackInfoHdmiOutput => 'Output HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Koreksi Refresh Rate';

  @override
  String get playbackInfoAudioOutput => 'Output';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Didekode ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Server sedang mengonversi video agar dapat diputar di perangkat ini.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Server sedang mengonversi audio agar dapat diputar di perangkat ini.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Server sedang mengonversi video dan audio agar dapat diputar di perangkat ini.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Server sedang mengonversi file ini agar dapat diputar di perangkat ini.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Server sedang mengonversi video agar tidak melebihi batas streaming.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Server sedang mengonversi audio agar tidak melebihi batas streaming.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Server sedang mengonversi video dan audio agar tidak melebihi batas streaming.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Server sedang mengonversi file ini agar tidak melebihi batas streaming.';

  @override
  String get playbackInfoNoteOffline => 'Memutar salinan unduhan.';

  @override
  String get playbackInfoWhyForced => 'Transkoding dipaksa di pengaturan';

  @override
  String get playbackInfoWhyBitrate => 'Bitrate melebihi batas streaming';

  @override
  String get playbackInfoWhyContainer =>
      'Perangkat ini tidak dapat memutar jenis file ini';

  @override
  String get playbackInfoWhyVideo =>
      'Perangkat ini tidak dapat memutar format video ini';

  @override
  String get playbackInfoWhyHdr =>
      'Perangkat ini tidak dapat menampilkan format HDR ini';

  @override
  String get playbackInfoWhyAudio =>
      'Perangkat ini tidak dapat memutar format audio ini';

  @override
  String get playbackInfoWhySubtitles => 'Subtitle sedang ditanamkan ke video';

  @override
  String get playbackInfoWhyOther => 'File tidak dapat diputar langsung';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate melebihi batas streaming $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Perangkat ini tidak dapat membuka file $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Perangkat ini tidak dapat memutar video $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Server tidak dapat memverifikasi profil $codec pada stream ini.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Perangkat ini tidak dapat memutar video $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Perangkat ini tidak dapat memutar video $codec level $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Perangkat ini tidak dapat memutar video $bits-bit';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Perangkat ini tidak dapat memutar video $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Perangkat ini tidak dapat memutar video $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Perangkat ini tidak dapat memutar video interlaced';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Perangkat ini tidak dapat memutar video anamorfik';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Perangkat ini tidak dapat menampilkan $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Perangkat ini tidak dapat memutar audio $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Perangkat ini tidak dapat memutar $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Perangkat ini tidak dapat memutar audio $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Perangkat ini tidak dapat memutar audio $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Perangkat ini tidak dapat memutar audio $bits-bit';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Trek audio berada di file terpisah';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Perangkat ini hanya dapat memutar trek audio pertama';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Subtitle $format sedang disematkan permanen ke video';
  }

  @override
  String get playbackInfoDroppedFrames => 'Frame Terbuang';

  @override
  String get playFromServer => 'Putar dari Server';

  @override
  String get settingsApplePlayerUi => 'Pemutar Video';

  @override
  String get settingsApplePlayerUiStandard => 'Standar';

  @override
  String get settingsApplePlayerUiNative => 'Gaya Apple Asli';

  @override
  String get playerTransportPosition => 'Tombol Putar';

  @override
  String get playerTransportPositionDescription =>
      'Tampilkan tombol putar, lewati, dan maju/mundur di tengah video atau di bilah bawah';

  @override
  String get playerTransportOnScreen => 'Di Layar';

  @override
  String get playerTransportDocked => 'Tertambat';

  @override
  String get incompleteRecording => 'Tidak Lengkap';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded dari $expected mnt';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Tayangan lengkap dijadwalkan $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Salinan lengkap direkam $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Penayangan lengkap tidak ditemukan';

  @override
  String get keepAsComplete => 'Simpan sebagai Lengkap';

  @override
  String get keptAsComplete => 'Ditandai selesai';

  @override
  String get unableToKeepAsComplete => 'Tidak dapat menandai sebagai selesai';

  @override
  String recordPromptTitle(String name) {
    return 'Rekam $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Tayangan ini dimulai $minutes menit lalu, jadi rekaman akan melewatkan bagian awal.',
      one: 'Tayangan ini dimulai 1 menit lalu, jadi rekaman akan melewatkan bagian awal.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Rekam juga tayangan mendatang agar rekaman lengkap?';

  @override
  String get recordPromptSearchLater =>
      'Rekam juga tayangan mendatang secara otomatis begitu ditemukan agar rekaman lengkap?';

  @override
  String get recordPromptNow => 'Sekarang';

  @override
  String get recordPromptLater => 'Tayangan Mendatang';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt sudah tayang',
      one: '1 mnt sudah tayang',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Dicocokkan hanya berdasarkan judul dan deskripsi. Pastikan ini program yang sama.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Deskripsinya berbeda, jadi ini mungkin program yang berbeda.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Episode yang sama (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Sudah dijadwalkan untuk direkam';

  @override
  String get recordPromptTomorrow => 'Besok';

  @override
  String get recordNowOnly => 'Rekam Sekarang Saja';

  @override
  String recordNowAnd(String when) {
    return 'Rekam Sekarang dan $when';
  }

  @override
  String get recordNowAndLater => 'Rekam Sekarang dan Tayangan Mendatang';

  @override
  String recordOnlyLater(String when) {
    return 'Rekam $when Saja';
  }

  @override
  String get recordLaterShowingOnly => 'Rekam Tayangan Mendatang Saja';

  @override
  String get laterShowingOnlyRequested => 'Tayangan mendatang akan direkam.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Gagal meminta tayangan mendatang, sehingga tidak ada yang akan direkam.';

  @override
  String get laterShowingRequested =>
      'Rekaman dimulai. Tayangan mendatang juga akan direkam.';

  @override
  String get unableToRequestLaterShowing =>
      'Rekaman dimulai, tetapi tidak dapat meminta tayangan mendatang.';

  @override
  String get siloCodeSignIn => 'Masuk dengan Kode';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Pindai kode QR dengan ponsel Anda, atau buka $address di perangkat yang sudah masuk lalu masukkan kode ini:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Masukkan kode ini di Silo pada perangkat yang sudah masuk:';

  @override
  String get siloCodeSignInOpened =>
      'Kode ditemukan. Setujui proses masuk di perangkat Anda yang lain.';

  @override
  String get siloCodeSignInDenied => 'Permintaan masuk ini ditolak.';

  @override
  String get siloCodeSignInNewCode => 'Dapatkan Kode Baru';

  @override
  String get siloCodeSignInOff =>
      'Masuk dengan kode dinonaktifkan di server ini.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Akun ini menggunakan kata sandi sementara. Masuk dengan kata sandi sekali untuk menggantinya.';

  @override
  String get siloApproveSignIn => 'Setujui Permintaan Masuk';

  @override
  String get siloApproveSignInHint => 'Kode yang ditampilkan di perangkat lain';

  @override
  String get siloApproveSignInApprove => 'Setujui';

  @override
  String get siloApproveSignInDone => 'Disetujui. Perangkat lain sedang masuk.';

  @override
  String get siloApproveSignInNoRequest =>
      'Tidak ada permintaan masuk yang menunggu dengan kode tersebut. Periksa kembali, atau dapatkan kode baru di perangkat lain.';

  @override
  String get siloNativeOfferTitle => 'Hubungkan langsung ke Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Alamat ini adalah layanan kompatibel Jellyfin dari $serverName. Moonfin dapat terhubung langsung ke Silo di $address dengan fitur asli Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Gunakan Silo';

  @override
  String get siloNativeOfferKeep => 'Tetap Gunakan Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Server Silo ini memerlukan versi Moonfin yang lebih baru. Perbarui Moonfin untuk menggunakannya.';

  @override
  String get siloServerUpdateRequired =>
      'Server Silo ini terlalu lama untuk versi Moonfin ini. Perbarui Silo untuk menggunakannya.';

  @override
  String get siloTooManyAttempts =>
      'Terlalu banyak percobaan. Coba lagi nanti.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Terlalu banyak percobaan. Coba lagi dalam $wait.';
  }

  @override
  String get siloServerBusy =>
      'Server sedang sibuk atau masih memulai. Coba lagi nanti.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Server sedang sibuk atau masih memulai. Coba lagi dalam $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count detik',
      one: '1 detik',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Pemutaran tidak tersedia di server Silo ini.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Server Silo ini memerlukan versi Moonfin yang lebih baru untuk memutarnya.';

  @override
  String get siloPlaybackEndedOnServer => 'Pemutaran diakhiri di server Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Pemutaran dihentikan di server Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN untuk $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Buka Kunci';

  @override
  String get siloPinRemember => 'Ingat PIN di perangkat ini';

  @override
  String get siloPinWrong => 'PIN tersebut salah.';

  @override
  String get siloPinLocked => 'Terlalu banyak PIN salah. Coba lagi nanti.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Terlalu banyak PIN salah. Coba lagi dalam $wait.';
  }

  @override
  String get siloPinFailed => 'PIN tidak dapat diperiksa. Coba lagi.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trailer',
      one: '1 trailer',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trailer $number';
  }

  @override
  String get subtitled => 'Dengan Subtitle';

  @override
  String get rommAccount => 'Akun RomM';

  @override
  String get rommAccountIntro =>
      'Tautkan akun RomM Anda untuk bermain dari pustaka RomM sendiri dan menyimpan progres game di RomM.';

  @override
  String get rommLinkAccount => 'Tautkan Akun RomM';

  @override
  String get rommLinkInstructions =>
      'Masuk ke RomM lalu masukkan kode ini untuk menautkan akun Anda.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Pindai kode QR dengan ponsel Anda, atau buka $url';
  }

  @override
  String get rommOpen => 'Buka RomM';

  @override
  String get rommWaitingForApproval =>
      'Menunggu Anda menyetujui kode di RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Tertaut sebagai $username';
  }

  @override
  String get rommLinked => 'Akun RomM Anda telah tertaut.';

  @override
  String get rommUnlinkNote =>
      'Memutuskan tautan akan menghentikan Moonfin menggunakan kunci RomM Anda. Kunci tetap ada di RomM hingga Anda menghapusnya dari token API di sana.';

  @override
  String get rommUnlink => 'Putuskan Tautan';

  @override
  String get rommLinkExpired =>
      'Kode kedaluwarsa sebelum disetujui. Tautkan ulang untuk mendapatkan kode baru.';

  @override
  String get rommLinkDenied => 'Tautan ditolak di RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin tidak dapat terhubung ke RomM. Coba lagi beberapa saat lagi.';

  @override
  String get rommNotAvailable => 'Server ini tidak memiliki pustaka RomM.';

  @override
  String get rommAccountLoadFailed => 'Tidak dapat memuat akun RomM Anda.';

  @override
  String get reviews => 'Ulasan';

  @override
  String get detailSectionReviews => 'Ulasan';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ulasan',
      one: '1 ulasan',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Baca di TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Melalui alamat, atau akun Plex atau Emby Connect';

  @override
  String get addServerChooseHow => 'Pilih cara Anda ingin terhubung.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby, atau Silo di jaringan Anda atau online';

  @override
  String get addServerPlexChoice =>
      'Gunakan akun Plex Anda untuk menemukan servernya';

  @override
  String get addServerAddressHelp =>
      'Alamat yang sama seperti yang Anda buka di browser, termasuk port.';

  @override
  String get addServerDetectNote =>
      'Berfungsi dengan Jellyfin, Emby, dan Silo. Alamat Plex akan membuka halaman masuk Plex.';

  @override
  String addServerChecking(String address) {
    return 'Memeriksa $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Periksa alamat dan port, serta pastikan server sedang berjalan.';

  @override
  String get addServerFound => 'Server ditemukan';

  @override
  String get addServerFoundNote => 'Lanjutkan untuk memilih siapa yang masuk.';

  @override
  String get addServerUseDifferentAddress => 'Gunakan Alamat Lain';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artis',
      one: '1 artis',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagu',
      one: '1 lagu',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count daftar putar',
      one: '1 daftar putar',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali diputar',
      one: '1 kali diputar',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Semua Artis';

  @override
  String get libraryZToA => 'Z ke A';

  @override
  String get musicSortYear => 'Tahun';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filter berdasarkan Genre';

  @override
  String get openAlbum => 'Buka Album';

  @override
  String get openPlaylist => 'Buka Daftar Putar';

  @override
  String get allSongsAToZ => 'Semua Lagu A–Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Semua';

  @override
  String get musicMixEverythingSubtitle => '300 lagu secara acak';

  @override
  String get mostPlayed => 'Paling Sering Diputar';

  @override
  String get musicMixMostPlayedSubtitle => '100 Teratas Anda';

  @override
  String get musicMixFreshArrivals => 'Rilisan Terbaru';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 lagu terbaru';

  @override
  String get musicMixRediscover => 'Temukan Kembali';

  @override
  String get musicMixRediscoverSubtitle => 'Favorit yang lama tidak Anda putar';

  @override
  String get musicSortMostAlbums => 'Album Terbanyak';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Buku $index dari $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorit',
      one: '1 favorit',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z ke A';

  @override
  String get bookSortMostTitles => 'Judul Terbanyak';

  @override
  String get bookSurpriseMe => 'Kejutkan Saya';

  @override
  String get bookShuffleAudiobooks => 'Acak Buku Audio';

  @override
  String get bookStartReading => 'Mulai Membaca';

  @override
  String get bookOtherBooks => 'Buku Lainnya';

  @override
  String get bookDiscoverSearchBooks => 'Cari di Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Cari di LibriVox';

  @override
  String get bookDiscoverFeatured => 'Unggulan';

  @override
  String get bookReaderControlsAutoHide => 'Kontrol disembunyikan otomatis';

  @override
  String get bookReaderControlsStayVisible => 'Kontrol tetap terlihat';

  @override
  String get settingsLivePreview => 'Pratinjau Langsung';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Ditampilkan di pratinjau $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Tidak ditampilkan di pratinjau';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Album, Artis, dan Daftar Putar Audio semuanya dinonaktifkan. Untuk menampilkan salah satunya, masuk ke Baris, buka $group di bawah $disabled, lalu aktifkan.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Untuk menampilkan Album, Artis, atau Daftar Putar Audio di Beranda, aktifkan $setting terlebih dahulu. Setelah itu, masuk ke Baris, buka $group di bawah $disabled, lalu aktifkan salah satunya.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Baris Koleksi dinonaktifkan. Untuk menampilkannya, pergi ke Baris, buka $group di bawah $disabled, lalu aktifkan.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Untuk melihat baris Koleksi di Beranda, aktifkan $setting terlebih dahulu. Lalu pergi ke Baris, buka $group di bawah $disabled, dan aktifkan.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Mode Anak menyembunyikan baris ini dari Beranda, jadi pengaturan ini tidak mengubah tampilannya.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Aktifkan baris di Baris, di bawah $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Aktifkan $setting, lalu aktifkan baris di Baris';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Mode Anak menyembunyikan ini dari Beranda';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Tidak ada musik untuk ditampilkan, jadi Beranda tidak menyertakan baris ini.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Tidak ada konten yang dapat ditampilkan di baris ini, sehingga Beranda menyembunyikannya.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Tidak ada koleksi untuk ditampilkan, jadi Beranda tidak menyertakan baris ini.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Pengaturan ini hanya mengubah baris untuk koleksi satuan yang ditambahkan di Baris. Tampilan baris Koleksi tetap sama.';

  @override
  String get settingsPreviewSaved => 'Tersimpan';

  @override
  String get smartSearch => 'Pencarian Cerdas';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Pencarian Cerdas di $seerr';
  }

  @override
  String get calendar => 'Kalender';

  @override
  String get showCalendarButton => 'Tampilkan Tombol Kalender';

  @override
  String get showCalendarButtonSubtitle =>
      'Tampilkan kalender episode dan film mendatang di bilah navigasi';

  @override
  String get calendarFullCalendar => 'Kalender Lengkap';

  @override
  String get calendarUpcoming => 'Akan Tayang';

  @override
  String get calendarRecentlyAired => 'Baru tayang';

  @override
  String get calendarRemindMe => 'Ingatkan Saya';

  @override
  String get calendarReminderSet => 'Pengingat Aktif';

  @override
  String get calendarReminderFailed => 'Tidak dapat menyimpan pengingat';

  @override
  String get calendarReadyToWatch => 'Siap ditonton';

  @override
  String get calendarComingUpThisWeek => 'Tayang minggu ini';

  @override
  String get calendarNothingUpcoming => 'Tidak ada jadwal mendatang';

  @override
  String get calendarNothingRecent => 'Tidak ada yang tayang baru-baru ini';

  @override
  String get calendarEmptyDay => 'Tidak ada jadwal di tanggal ini';

  @override
  String get calendarStartsIn => 'Dimulai dalam';

  @override
  String get calendarUnitDays => 'hari';

  @override
  String get calendarUnitHours => 'jam';

  @override
  String get calendarUnitMinutes => 'mnt';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day pukul $time';
  }

  @override
  String get calendarAllDay => 'Sepanjang hari';

  @override
  String get calendarBadgeSeriesPremiere => 'Episode perdana serial';

  @override
  String get calendarBadgeSeasonPremiere => 'Musim Baru';

  @override
  String get calendarBadgeSeasonFinale => 'Akhir Musim';

  @override
  String get calendarBadgeMidseasonFinale => 'Akhir Paruh Musim';

  @override
  String get calendarBadgeSeriesFinale => 'Episode terakhir serial';

  @override
  String get calendarBadgeNew => 'BARU';

  @override
  String get calendarStatusInLibrary => 'Di Pustaka';

  @override
  String get calendarNotMonitored => 'Tidak Dipantau';

  @override
  String get calendarMovieDetails => 'Detail Film';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalender hanya dapat diakses oleh admin di server ini.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Admin perlu masuk ke Seerr di Moonfin sebelum kalender dapat dimuat.';

  @override
  String get calendarProblemNotConfigured =>
      'Belum ada server Sonarr atau Radarr yang ditautkan.';

  @override
  String get calendarProblemFailed => 'Gagal memuat kalender.';

  @override
  String get calendarSettingsSubtitle =>
      'Gaya, filter, dan tindakan untuk kalender';

  @override
  String get calendarSettingsView => 'Lihat';

  @override
  String get calendarSettingsStyle => 'Gaya Kalender';

  @override
  String get calendarSettingsStyleDescription =>
      'Tampilan yang dibuka tombol Kalender. Tampilan bulan penuh cukup satu tombol di kedua opsi.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Hitung Mundur';

  @override
  String get calendarSettingsWeekStart => 'Minggu dimulai pada';

  @override
  String get calendarSettingsWhatShows => 'Yang Ditampilkan';

  @override
  String get calendarSettingsScope => 'Tampilkan';

  @override
  String get calendarSettingsScopeDescription =>
      'Serial Saya hanya menampilkan serial yang Anda favoritkan atau mulai tonton';

  @override
  String get calendarSettingsScopeEverything => 'Semua';

  @override
  String get calendarSettingsScopeMyShows => 'Serial Saya';

  @override
  String get calendarSettingsUnmonitored => 'Sertakan yang Tidak Dipantau';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Tampilkan juga episode dan film yang tidak diatur Sonarr dan Radarr untuk diunduh';

  @override
  String get calendarSettingsSpecials => 'Spesial';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Episode Musim 0, seperti ekstra dan tayangan spesial liburan';

  @override
  String get calendarSettingsBadges => 'Label Tayang Perdana dan Akhir';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Tandai episode perdana, akhir musim, dan musim baru';

  @override
  String get calendarSettingsColorBy => 'Warnai berdasarkan';

  @override
  String get calendarSettingsColorByDescription =>
      'Jenis membedakan episode dari film. Status menunjukkan konten di pustaka Anda, yang akan tayang, atau yang belum tersedia.';

  @override
  String get calendarSettingsColorByType => 'Tipe';

  @override
  String get calendarSettingsImageType => 'Gambar Kartu';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Gambar pada baris Hitung Mundur';

  @override
  String get calendarSettingsSpoilerSafe => 'Bebas spoiler';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Sembunyikan judul dan gambar episode untuk serial yang belum selesai Anda tonton';

  @override
  String get calendarSettingsActions => 'Tindakan';

  @override
  String get calendarSettingsSelectAction => 'Memilih item';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Tindakan saat menekan OK atau mengetuk item yang sudah ada di pustaka Anda';

  @override
  String get calendarSettingsSelectDetails => 'Buka Detail';

  @override
  String get calendarSettingsSelectPlay => 'Putar Jika Ada di Pustaka';

  @override
  String get calendarSettingsRequestButton => 'Tombol Minta';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Tampilkan tombol Minta Seerr pada film dan musim yang belum tersedia';

  @override
  String get calendarSettingsReminders => 'Pengingat';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Tampilkan tombol Ingatkan Saya yang mengirim notifikasi saat judul tersedia di pustaka Anda';

  @override
  String get calendarRowSeeAll => 'Kartu Lihat Semua';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Akhiri baris mendatang dengan kartu untuk membuka kalender';

  @override
  String get showNextAirDate => 'Tanggal Tayang Berikutnya di Akhir';

  @override
  String get showNextAirDateSubtitle =>
      'Jika episode berikutnya belum ada di pustaka Anda, kartu akhir episode akan menampilkan jadwal tayangnya';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours terbuka';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali tekan lagi',
      one: '1 kali tekan lagi',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali ketuk lagi',
      one: '1 kali ketuk lagi',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Putar';

  @override
  String get afterHoursLeaderboards => 'Papan Peringkat';

  @override
  String get afterHoursTop3 => '3 Teratas';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Skor dari $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Skor di perangkat ini';

  @override
  String get afterHoursGameOver => 'Permainan berakhir';

  @override
  String afterHoursNewRank(int rank) {
    return 'Posisi #$rank baru di papan peringkat';
  }

  @override
  String get afterHoursPlayAgain => 'Main Lagi';

  @override
  String get afterHoursBackToArcade => 'Kembali ke Arkade';

  @override
  String get afterHoursArcade => 'Arkade';

  @override
  String get afterHoursLandscapeNote => 'Berubah ke mode lanskap saat bermain';

  @override
  String get afterHoursTouch => 'Sentuh';

  @override
  String get afterHoursNewTag => 'BARU';

  @override
  String get afterHoursNoScores => 'Belum ada skor';

  @override
  String get afterHoursPerfect => 'SEMPURNA';

  @override
  String get afterHoursBoxSet => 'BOX SET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Lari tanpa akhir dengan gravitasi terbalik';

  @override
  String get afterHoursBufferRunPitch =>
      'Pelari dari layar pemuatan akhirnya punya tujuan. Lompatan ganda dan gravitasi membalikkannya ke langit-langit.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK lompat, lagi di udara balik sisi. Bawah seluncur. Di plafon, Atas dan Bawah tertukar.';

  @override
  String get afterHoursBufferRunTouch =>
      'Ketuk untuk lompat, lagi di udara untuk berbalik. Usap ke sisi Anda untuk meluncur.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Lari tiga jalur';

  @override
  String get afterHoursFastForwardPitch =>
      'Lari cepat di tiga lorong lobi. Lompati rintangan rendah, dan ingat gerobak popcorn tidak akan menyingkir untuk siapa pun.';

  @override
  String get afterHoursFastForwardRemote =>
      'Atas dan Bawah ganti jalur. OK untuk melompat.';

  @override
  String get afterHoursFastForwardTouch =>
      'Usap ke atas atau bawah untuk pindah jalur. Ketuk untuk melompat.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Penjelajah grid';

  @override
  String get afterHoursCableCrawlPitch =>
      'Arahkan kabel HDMI di belakang kabinet TV dan sambungkan ke sinyal. Setiap bar membuatnya makin panjang.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Panah untuk berbelok. Kabel tidak pernah berhenti.';

  @override
  String get afterHoursCableCrawlTouch => 'Usap untuk berbelok.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Penumpuk satu tombol';

  @override
  String get afterHoursCaseStackPitch =>
      'Susun menara kotak Blu-ray setinggi rak dari judul di pustaka Anda sendiri. Bagian yang menjorok akan terpotong, jadi tumpuk tepat di tengah.';

  @override
  String get afterHoursCaseStackRemote => 'OK menjatuhkan kotak.';

  @override
  String get afterHoursCaseStackTouch =>
      'Ketuk di mana saja untuk menjatuhkan.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Pemecah balok';

  @override
  String get afterHoursPixelPurgePitch =>
      'Encoding buruk membuat gambar penuh artefak kotak-kotak yang turun sedikit demi sedikit setiap detik. Pantulkan tombol putar dari bilah waktu untuk membersihkannya sebelum mengenai bilah itu.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Kiri dan Kanan menggeser bilah waktu. Bola meluncur sendiri.';

  @override
  String get afterHoursPixelPurgeTouch => 'Seret untuk menggeser bilah waktu.';

  @override
  String get afterHoursHowToPlay => 'Cara Bermain';

  @override
  String get afterHoursStart => 'Mulai';

  @override
  String get afterHoursBackToGame => 'Kembali ke Permainan';

  @override
  String get afterHoursEnemies => 'Musuh';

  @override
  String get afterHoursObstacles => 'Rintangan';

  @override
  String get afterHoursPowerups => 'Power-up';

  @override
  String get afterHoursCastShieldLine => 'Perisai yang menahan satu benturan.';

  @override
  String get afterHoursCastPointsLine => '25 poin per item.';

  @override
  String get afterHoursCastLagBat => 'Kelelawar Lag';

  @override
  String get afterHoursCastLagBatLine =>
      'Menukik setinggi kepala. Meluncur di bawahnya.';

  @override
  String get afterHoursCastGremlin => 'Gremlin Statis';

  @override
  String get afterHoursCastGremlinLine =>
      'Melompat di lantai atau langit-langit. Lompati.';

  @override
  String get afterHoursCastCable => 'Gulungan Kabel';

  @override
  String get afterHoursCastCableLine =>
      'Rendah di lantai atau langit-langit. Lompati.';

  @override
  String get afterHoursCastBanner => 'Banner Buffering';

  @override
  String get afterHoursCastBannerLine =>
      'Meluncur di bawah papan. Tiangnya dinding di sisi lain.';

  @override
  String get afterHoursCastSkipIntro => 'Lewati Intro';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tiga detik melesat yang menghancurkan apa saja.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Rol Film Lepas';

  @override
  String get afterHoursCastRollingReelLine =>
      'Menggelinding lebih cepat dari lari Anda. Lompati.';

  @override
  String get afterHoursCastUsher => 'Petugas Bioskop';

  @override
  String get afterHoursCastUsherLine =>
      'Berjalan mendekat lalu pindah jalur sekali.';

  @override
  String get afterHoursCastVelvetRope => 'Tali Beludru';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Rendah. Lompati atau pindah jalur.';

  @override
  String get afterHoursCastPopcornCart => 'Gerobak Popcorn';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Terlalu tinggi untuk dilompati. Pindah jalur.';

  @override
  String get afterHoursCastFrontRowPass => 'Akses Baris Depan';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Menarik tiket dari semua jalur selama 8 detik.';

  @override
  String get afterHoursCastTicket => 'Tiket';

  @override
  String get afterHoursCastBug => 'Bug Interferensi';

  @override
  String get afterHoursCastBugLine => 'Berkeliaran secara acak.';

  @override
  String get afterHoursCastTangle => 'Kabel Kusut';

  @override
  String get afterHoursCastTangleLine => 'Mengejar steker Anda perlahan.';

  @override
  String get afterHoursCastStatic => 'Statis';

  @override
  String get afterHoursCastStaticLine =>
      'Sel mati. Muncul satu setiap sinyal ketiga.';

  @override
  String get afterHoursCastBrick => 'Adaptor Daya';

  @override
  String get afterHoursCastBrickLine => 'Blok 2x2 setiap sinyal kelima.';

  @override
  String get afterHoursCastGhost => 'Hantu';

  @override
  String get afterHoursCastGhostLine =>
      '5 detik menembus segalanya kecuali tepi.';

  @override
  String get afterHoursCastSnip => 'Potong';

  @override
  String get afterHoursCastSnipLine =>
      'Memotong kabel jadi dua untuk poin bonus.';

  @override
  String get afterHoursCastSignal => 'Sinyal';

  @override
  String get afterHoursCastSignalLine => 'Poin, ditambah dua segmen.';

  @override
  String get afterHoursCastShelfCat => 'Kucing Rak';

  @override
  String get afterHoursCastShelfCatLine =>
      'Menepuk kotak yang masuk hingga meluncur lebih cepat.';

  @override
  String get afterHoursCastBluCase => 'Kotak Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Judul dari pustaka Anda. Bagian yang berlebih dipotong.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Setiap kotak kesepuluh. Meluncur jauh lebih cepat.';

  @override
  String get afterHoursCastPerfect => 'Jatuhan Sempurna';

  @override
  String get afterHoursCastPerfectLine =>
      'Jatuhkan tepat sasaran agar tumpukan sedikit melebar.';

  @override
  String get afterHoursCastBoxSet => 'Box Set';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tiga jatuhan sempurna beruntun membuatnya jauh lebih lebar.';

  @override
  String get afterHoursCastDeadPixel => 'Piksel Mati';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Jatuh dari blok hancur. Bila kena, bilah geser mengecil.';

  @override
  String get afterHoursCastMacroblock => 'Macroblock';

  @override
  String get afterHoursCastMacroblockLine => 'Sekali kena langsung hancur.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Butuh tiga hantaman dan menjatuhkan power-up.';

  @override
  String get afterHoursCastHdrLine =>
      'Bilah geser dua kali lebih lebar selama 8 detik.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Jaring di bawah bilah geser untuk satu kali meleset.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Ketuk untuk lompat, lagi di udara untuk balik sisi. Usap ke sisi Anda untuk meluncur.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Kiri dan Kanan menggerakkan bilah geser.';

  @override
  String get remoteMediaNotificationTitle => 'Notifikasi Pemutaran Jarak Jauh';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Tampilkan kontrol media sistem saat menonton di perangkat lain';

  @override
  String get remoteActivityWatching => 'Menonton di Moonfin';

  @override
  String get remoteActivityListening => 'Mendengarkan di Moonfin';

  @override
  String get clickpadSeeking => 'Izinkan Geser Posisi Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Mengatur kapan tombol Kiri, Kanan, dan usapan touchpad dapat menggeser posisi video. Jika tidak, interaksi pertama menampilkan kontrol.';

  @override
  String get clickpadSeekingControlsVisible => 'Saat Kontrol Ditampilkan';

  @override
  String get clickpadSeekingPausedOnly => 'Hanya Saat Dijeda';

  @override
  String get topNavbarStyle => 'Gaya Bilah Atas';

  @override
  String get topNavbarStyleClassic => 'Klasik';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Bilah standar';

  @override
  String get topNavbarStyleTablineHint =>
      'Tab teks dengan garis bawah, tanpa pil';

  @override
  String get topNavbarStyleAtlasHint =>
      'Tab membuka panel berisi pintasan dan gambar';

  @override
  String get sidebarStyle => 'Gaya Bilah Samping';

  @override
  String get sidebarStyleClassic => 'Klasik';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaik';

  @override
  String get sidebarStyleClassicHint => 'Bilah samping standar';

  @override
  String get sidebarStyleReelHint => 'Roda yang berputar menelusuri menu';

  @override
  String get sidebarStyleMosaicHint => 'Panel ubin berisi gambar pustaka';

  @override
  String navContinueIn(String section) {
    return 'Lanjutkan di $section';
  }

  @override
  String navFeatured(String title) {
    return 'Unggulan: $title';
  }

  @override
  String get navOpenMenu => 'Buka Menu';

  @override
  String get navReelSwipeHint =>
      'Usap untuk memutar, ketuk tengah untuk membuka';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Karena Anda menyukai $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Karena Anda Menonton';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Karena Anda Menonton $title';
  }

  @override
  String get siloSectionForYou => 'Untuk Anda';

  @override
  String get siloSectionHiddenGems => 'Permata Tersembunyi';

  @override
  String get siloSectionHighlyRatedInLibrary => 'Rating Tinggi di Pustaka Anda';

  @override
  String get siloSectionNextInYourSeries => 'Berikutnya di Serial Anda';

  @override
  String get siloSectionPickedFromYourHistory => 'Pilihan dari Riwayat Anda';

  @override
  String get siloSectionPopularOnServer => 'Populer di Server Ini';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Disukai oleh Profil Serupa';

  @override
  String get siloSectionRandomPicks => 'Pilihan Acak';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Buku Audio Baru Ditambahkan';

  @override
  String get siloSectionRecentlyAddedEbooks => 'E-book Baru Ditambahkan';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Baru Ditambahkan di $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Manga Baru Ditambahkan';

  @override
  String get siloSectionRecentlyAddedMovies => 'Film Baru Ditambahkan';

  @override
  String get siloSectionRecentlyAddedTv => 'Serial TV Baru Ditambahkan';

  @override
  String get siloSectionRecentlyReleasedAudiobooks => 'Buku Audio Baru Dirilis';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'E-book Baru Dirilis';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Episode Baru Dirilis di $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Baru Dirilis di $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Manga Baru Dirilis';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Film Baru Dirilis';

  @override
  String get siloSectionRecommendedForYou => 'Rekomendasi untuk Anda';

  @override
  String get siloSectionReturningShows => 'Serial yang Kembali Tayang';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Klasik Natal';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Komedi Natal';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Natal Keluarga';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Favorit Natal';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Natal ala Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Komedi Romantis Natal';

  @override
  String get siloSectionSeasonalEasterFaith => 'Kisah Paskah';

  @override
  String get siloSectionSeasonalEasterFamily => 'Film Paskah';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Favorit Keluarga';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Malam Film Keluarga';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Halloween Animasi';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween Keluarga';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Favorit Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Horor Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Film Tahun Baru';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons => 'Kartun Sabtu Pagi';

  @override
  String get siloSectionSeasonalSaturdayMorningModern => 'Favorit Sabtu Pagi';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties => 'Sabtu Pagi 90-an';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Film Irlandia';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'TV Irlandia';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Film Laris Musim Panas';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Film Musim Panas Klasik';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nostalgia Musim Panas';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Film Thanksgiving';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Favorit Penghibur Hati';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Favorit Valentine';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'Kisah Cinta Klasik';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Drama Romantis';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Komedi Romantis Valentine';

  @override
  String get siloSectionSeasonalPicks => 'Pilihan Musiman';

  @override
  String siloSectionTopGenre(String genre) {
    return '$genre Teratas';
  }

  @override
  String get siloSectionTopPicksToday => 'Pilihan Teratas Hari Ini';

  @override
  String get siloSectionTopRated => 'Rating Tertinggi';

  @override
  String get siloSectionTopRatedMovies => 'Film Rating Tertinggi';

  @override
  String get siloSectionTopRatedTv => 'Serial TV Rating Tertinggi';

  @override
  String get siloSectionTrendingOnServer => 'Sedang Tren di Server';

  @override
  String get siloSectionTrendingThisWeek => 'Sedang Tren Minggu Ini';

  @override
  String get recordingsScopeMine => 'Milik Saya';

  @override
  String get recordingsScopeEveryone => 'Semua';

  @override
  String get myRecordings => 'Rekaman Saya';

  @override
  String get myRecordingsEmpty =>
      'Rekaman yang Anda jadwalkan akan muncul di sini.';

  @override
  String get addToMyRecordings => 'Tambahkan ke Rekaman Saya';

  @override
  String get addedToMyRecordings => 'Ditambahkan ke Rekaman Saya';

  @override
  String get addSeriesToMyRecordings => 'Tambahkan Serial ke Rekaman Saya';

  @override
  String ownerRecordingOne(String name) {
    return '$name sedang merekam ini';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first dan $second sedang merekam ini';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengguna lain sedang merekam ini',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name juga menunggu ini';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first dan $second juga menunggu ini';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengguna lain juga menunggu ini',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name juga memiliki ini di Rekaman Saya. Membatalkan akan menghentikannya untuk semua orang.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first dan $second juga memiliki ini di Rekaman Saya. Membatalkan akan menghentikannya untuk semua orang.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count pengguna lain juga menyimpannya di Rekaman Saya. Membatalkannya akan menghentikannya untuk semua orang.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name juga menyimpan ini di Rekaman Saya. Menghapus akan menghilangkannya untuk semua pengguna.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first dan $second juga menyimpan ini di Rekaman Saya. Menghapus akan menghilangkannya untuk semua pengguna.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count pengguna lain juga menyimpannya di Rekaman Saya. Menghapusnya akan menghilangkannya untuk semua orang.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Simpan';

  @override
  String get sharedCancelForEveryone => 'Batalkan untuk Semua';

  @override
  String get sharedDeleteForEveryone => 'Hapus untuk Semua';

  @override
  String get sharedSeriesChange =>
      'Pengguna lain juga merekam serial ini. Perubahan berlaku untuk semua pengguna.';

  @override
  String get sharedKeepAsIs => 'Biarkan Apa Adanya';

  @override
  String get sharedChangeForEveryone => 'Ubah untuk Semua';

  @override
  String get showOriginalTitle => 'Tampilkan Judul Asli';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Tampilkan judul asli di halaman detail jika berbeda dari judul lokal';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Tampilkan judul asli pada item pustaka jika berbeda dari judul lokal';

  @override
  String get originalTitleModeOff => 'Nonaktif';

  @override
  String get originalTitleModeReplace => 'Tampilkan Judul Asli';

  @override
  String get originalTitleModeSubtitle => 'Tampilkan sebagai Subjudul';

  @override
  String get originalTitleModeParentheses => 'Tampilkan dalam Tanda Kurung';

  @override
  String get readerLayoutSingle => 'Tunggal';

  @override
  String get readerLayoutTwoPage => 'Dua Halaman';

  @override
  String get readerLayoutVertical => 'Vertikal';

  @override
  String get readerRightToLeft => 'Kanan ke kiri (manga)';

  @override
  String get readerLeftToRight => 'Kiri ke Kanan';

  @override
  String get readerThumbnails => 'Thumbnail';

  @override
  String get readerHighlight => 'Sorot';

  @override
  String get readerHighlightSaved => 'Sorotan disimpan';

  @override
  String get readerTextSelected => 'Teks dipilih';

  @override
  String get readerSearchInDocument => 'Cari di dokumen';

  @override
  String get readerContents => 'Konten';

  @override
  String get readerHighlights => 'Sorotan';

  @override
  String get readerNoHighlights => 'Belum ada sorotan';

  @override
  String get readerSettings => 'Pengaturan Baca';

  @override
  String get readerThemeOriginal => 'Asli';

  @override
  String get readerThemePaper => 'Kertas';

  @override
  String get readerThemeQuiet => 'Tenang';

  @override
  String get readerThemeCalm => 'Tenang';

  @override
  String get readerThemeNight => 'Malam';

  @override
  String get readerFontSystem => 'Sistem';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Rata Kiri-Kanan';

  @override
  String get readerBold => 'Tebal';

  @override
  String get readerScroll => 'Gulir';

  @override
  String get readerInvertColors => 'Balikkan Warna';

  @override
  String get readerMarkRead => 'Tandai Sudah Dibaca';

  @override
  String get readerReload => 'Muat Ulang';

  @override
  String get readerFontBook => 'Buku';

  @override
  String get readerLinkFailed => 'Tidak dapat membuka tautan ini';

  @override
  String get readerFitPage => 'Sesuaikan Halaman';

  @override
  String get readerFitWidth => 'Sesuaikan Lebar';

  @override
  String get readerFitHeight => 'Sesuaikan Tinggi';

  @override
  String get readerZoom => 'Perbesar';

  @override
  String get readerReadNextIssue => 'Baca Edisi Berikutnya';

  @override
  String get readerPdfWrongPassword =>
      'Kata sandi itu tidak dapat membuka PDF ini';

  @override
  String get shufflePickBadge => 'BANTU PILIHKAN';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Pertanyaan $current dari $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current dari $total';
  }

  @override
  String get shufflePickYourAnswers => 'JAWABAN ANDA';

  @override
  String get shufflePickChange => 'Ubah';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'PERTANYAAN $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film atau serial?';

  @override
  String get shufflePickTypeSub => 'Pilih salah satu, atau biarkan bebas.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Serial';

  @override
  String get shufflePickEither => 'Apa saja';

  @override
  String get shufflePickAnythingGoes => 'Semuanya boleh';

  @override
  String get shufflePickMovieOrShow => 'Film atau serial';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString film',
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
      other: '$countString serial',
      one: '1 serial',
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
      other: '$countString judul',
      one: '1 judul',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Pustaka mana?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Hanya pustaka berisi film yang ditampilkan.';

  @override
  String get shufflePickLibrarySubShows =>
      'Hanya pustaka berisi serial yang ditampilkan.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Hanya pustaka berisi film atau serial yang ditampilkan.';

  @override
  String get shufflePickAllLibraries => 'Semua pustaka';

  @override
  String get shufflePickGenreTitle => 'Ada genre yang diinginkan?';

  @override
  String get shufflePickGenreSub => 'Pilih salah satu, atau biarkan bebas.';

  @override
  String get shufflePickAnyGenre => 'Genre apa saja';

  @override
  String get shufflePickTimeTitle => 'Berapa banyak waktu yang Anda punya?';

  @override
  String get shufflePickTimeSub => 'Hanya film yang sesuai yang akan dipilih.';

  @override
  String get shufflePickTimeShort => 'Di bawah 90 menit';

  @override
  String get shufflePickTimeShortHint => 'Tontonan singkat';

  @override
  String get shufflePickTimeNormal => 'Sekitar 2 jam';

  @override
  String get shufflePickTimeNormalHint => 'Cocok untuk malam nonton biasa';

  @override
  String get shufflePickTimeLong => 'Film epik';

  @override
  String get shufflePickTimeLongHint => 'Durasi panjang tak masalah';

  @override
  String get shufflePickDoesntMatter => 'Tidak masalah';

  @override
  String get shufflePickAnyLength => 'Durasi apa saja';

  @override
  String get shufflePickSeenTitle => 'Sudah pernah ditonton?';

  @override
  String get shufflePickSeenSub =>
      'Pilih yang baru, atau tonton ulang favorit lama.';

  @override
  String get shufflePickSomethingNew => 'Sesuatu yang baru';

  @override
  String get shufflePickSomethingNewHint => 'Belum ditonton';

  @override
  String get shufflePickRewatch => 'Tonton ulang';

  @override
  String get shufflePickRewatchHint => 'Favorit lama';

  @override
  String get shufflePickSeenOrNot => 'Sudah atau belum ditonton';

  @override
  String get shufflePickProgressTitle =>
      'Sesuatu yang baru atau lanjut menonton?';

  @override
  String get shufflePickProgressSub =>
      'Mulai serial baru atau lanjutkan yang sudah dimulai.';

  @override
  String get shufflePickStartNew => 'Mulai yang baru';

  @override
  String get shufflePickStartNewHint => 'Serial yang belum Anda mulai';

  @override
  String get shufflePickKeepWatching => 'Lanjutkan menonton';

  @override
  String get shufflePickKeepWatchingHint => 'Lanjutkan dari bagian terakhir';

  @override
  String get shufflePickNewOrStarted => 'Baru atau sudah dimulai';

  @override
  String get shufflePickSurprise => 'Kejutkan saya';

  @override
  String get shufflePickPicked => 'PILIHAN UNTUK ANDA';

  @override
  String get shufflePickClosest => 'PALING COCOK';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tidak ada yang cocok dengan semua jawaban, jadi pilihan ini mengabaikan jawaban $answers Anda.',
      one:
          'Tidak ada yang cocok dengan semua jawaban, jadi pilihan ini mengabaikan jawaban $answers Anda.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'sudah pernah ditonton';

  @override
  String get shufflePickRelaxProgress => 'baru atau sudah dimulai';

  @override
  String get shufflePickRelaxTime => 'durasi';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'pustaka';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first dan $second';
  }

  @override
  String get shufflePickMoreInfo => 'Info selengkapnya';

  @override
  String get shufflePickNotThisOne => 'Bukan yang ini';

  @override
  String get shufflePickShuffleAgain => 'Acak lagi';

  @override
  String get shufflePickStartOver => 'Mulai ulang';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Pilihan $current dari $totalString hasil',
      one: 'Pilihan $current dari 1 hasil',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'COCOK JUGA';

  @override
  String get shufflePickInProgress => 'Sedang ditonton';

  @override
  String get shufflePickNothing => 'Tidak ada pilihan yang tersedia';

  @override
  String get shufflePickLoadFailed => 'Tidak dapat memuat dari server.';

  @override
  String get subtitleSyncTitle => 'Sinkronkan ke audio';

  @override
  String get subtitleSyncAction => 'Sinkronkan';

  @override
  String get subtitleSyncReset => 'Atur Ulang Waktu';

  @override
  String get subtitleSyncOriginalTiming => 'Waktu Asli';

  @override
  String get subtitleSyncHint =>
      'Server mendengarkan audio dan menyesuaikan waktu subtitle agar cocok. Untuk video berdurasi panjang, proses ini dapat memakan waktu beberapa menit.';

  @override
  String get subtitleSyncQueued => 'Menunggu server';

  @override
  String get subtitleSyncAnalyzing => 'Mendengarkan audio';

  @override
  String get subtitleSyncMatching => 'Mencocokkan subtitle';

  @override
  String get subtitleSyncAlreadySynced => 'Subtitle sudah cocok dengan audio.';

  @override
  String get subtitleSyncNoMatch =>
      'Subtitle ini tidak cocok dengan audio. Kemungkinan untuk rilis lain.';

  @override
  String get subtitleSyncNoAudio =>
      'Server tidak dapat membaca audio video ini.';

  @override
  String get subtitleSyncUnavailable =>
      'Server tidak dapat menyinkronkan subtitle saat ini. Coba lagi nanti.';

  @override
  String get subtitleSyncChanged =>
      'Subtitle berubah saat sedang disinkronkan. Coba lagi.';

  @override
  String get subtitleSyncFailed => 'Subtitle tidak dapat disinkronkan.';

  @override
  String get subtitleSyncResetDone => 'Waktu asli dipulihkan.';

  @override
  String get subtitleSyncError =>
      'Tidak dapat terhubung ke sinkronisasi subtitle server.';

  @override
  String get subtitleSyncForbidden =>
      'Akun ini tidak dapat menyinkronkan subtitle.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Tersinkronisasi ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Server masih menyinkronkan. Penyesuaian waktu baru akan tampil saat subtitle dimuat berikutnya.';

  @override
  String get favoriteMoviesRow => 'Film Favorit';

  @override
  String get favoriteSeriesRow => 'Serial Favorit';

  @override
  String get favoriteEpisodesRow => 'Episode Favorit';

  @override
  String get favoritePeopleRow => 'Tokoh Favorit';

  @override
  String get favoriteArtistsRow => 'Artis Favorit';

  @override
  String get favoriteMusicVideosRow => 'Video Musik Favorit';

  @override
  String get favoriteAlbumsRow => 'Album Favorit';

  @override
  String get favoriteSongsRow => 'Lagu Favorit';

  @override
  String get imdbListsTitle => 'Daftar IMDb';

  @override
  String get imdbListsSubtitle => 'Urutkan baris daftar peringkat IMDb.';

  @override
  String get tmdbListsTitle => 'Daftar TMDB';

  @override
  String get tmdbListsSubtitle => 'Urutkan baris daftar peringkat TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Kunci API TMDB harus dikonfigurasi di pengaturan Moonbase untuk menggunakan fitur ini.';

  @override
  String get seerrRowsTitle => 'Baris Seerr';

  @override
  String get seerrRowsSubtitle => 'Atur Baris Penemuan Seerr.';

  @override
  String get customRowsTitle => 'Baris Kustom';

  @override
  String get customRowsSubtitle =>
      'LANJUTAN: Konfigurasikan baris beranda kustom dari berbagai sumber.';

  @override
  String get mediaTypeBadgesTitle => 'Lencana Jenis Media';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Tampilkan label FILM / SERIAL di kartu baris beranda eksternal';

  @override
  String get refreshCustomRowsTitle => 'Segarkan Baris Kustom';

  @override
  String get refreshCustomRowsSubtitle =>
      'Paksa pembaruan penuh pada cache baris kustom.';

  @override
  String get refreshCustomRowsProgressTitle => 'Menyegarkan Baris Kustom';

  @override
  String get refreshCustomRowsProgressBody =>
      'Menyegarkan baris kustom Anda dan memperbarui cache-nya...';

  @override
  String get refreshCustomRowsDone => 'Baris kustom Anda telah disegarkan.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Gagal menyegarkan baris kustom: $detail';
  }

  @override
  String get rewatchRowTitle => 'Tonton Ulang';

  @override
  String get displayRewatchRow => 'Tampilkan Baris Tonton Ulang';

  @override
  String get displayRewatchRowSubtitle =>
      'Tampilkan baris Tonton Ulang di Bagian Beranda.';

  @override
  String get rewatchSortDescription =>
      'Pilih metode pengurutan untuk item yang sudah selesai';

  @override
  String get rewatchSortRecentlyWatched => 'Terakhir Ditonton';

  @override
  String get rewatchSortRandom => 'Acak';

  @override
  String get rewatchIncludeMovies => 'Sertakan Film';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Tampilkan film yang sudah ditonton di baris tonton ulang';

  @override
  String get rewatchIncludeShows => 'Sertakan Serial';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Tampilkan serial TV yang sudah ditonton di baris tonton ulang';

  @override
  String get rewatchIncludeCollections => 'Sertakan Koleksi';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Tampilkan koleksi yang sudah ditonton di baris tonton ulang';

  @override
  String get homeRowKindCollections => 'Baris koleksi';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Baris koleksi dari $server';
  }

  @override
  String get homeRowKindGenres => 'Baris Genre';

  @override
  String get homeRowKindPlaylists => 'Baris daftar putar';

  @override
  String get homeRowKindAudio => 'Baris Audio';

  @override
  String get stillWatchingPromptDescription =>
      'Tampilkan konfirmasi Lanjutkan Menonton setelah X episode berturut-turut.';

  @override
  String get audioRedetectTitle => 'Deteksi Ulang & Terapkan Rekomendasi';

  @override
  String get audioRedetectSubtitle =>
      'Jalankan ulang deteksi audio dan atur ulang ke pengaturan yang direkomendasikan.';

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
