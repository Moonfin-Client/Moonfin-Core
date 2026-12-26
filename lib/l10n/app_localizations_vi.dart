// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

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
  String get animeMarkerPending => 'Chưa giải quyết';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Ngôn ngữ giao diện';

  @override
  String get systemLanguageDefault => 'Mặc định của hệ thống';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Trống';

  @override
  String connectingToServer(String serverName) {
    return 'Đang kết nối với $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Mật khẩu';

  @override
  String get username => 'Tên người dùng';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Nhập mã này trên bảng điều khiển web của máy chủ của bạn:';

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
  String get waitingForAuthorization => 'Đang chờ cấp phép...';

  @override
  String get back => 'Quay lại';

  @override
  String get serverUnavailable => 'Máy chủ không khả dụng';

  @override
  String get loginFailed => 'Đăng nhập không thành công';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect không có sẵn: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect không khả dụng ($status): $detail';
  }

  @override
  String get whosWatching => 'Ai đang xem?';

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
  String get accountActive => 'Tích cực';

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
  String get avatarPickerPeople => 'Mọi người';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Hiện nay';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Thêm người dùng';

  @override
  String get selectServer => 'Chọn máy chủ';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin phiên bản $version';
  }

  @override
  String get savedServers => 'Máy chủ đã lưu';

  @override
  String get discoveredServers => 'Máy chủ được phát hiện';

  @override
  String get noneFound => 'Không tìm thấy';

  @override
  String get unableToConnectToServer => 'Không thể kết nối với máy chủ';

  @override
  String get addServer => 'Thêm máy chủ';

  @override
  String get embyConnect => 'Emby Kết nối';

  @override
  String get removeServer => 'Xóa máy chủ';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Xóa \"$serverName\" khỏi máy chủ của bạn?';
  }

  @override
  String get cancel => 'Hủy bỏ';

  @override
  String get remove => 'Gỡ bỏ';

  @override
  String get connectToServer => 'Kết nối với máy chủ';

  @override
  String get serverAddress => 'Địa chỉ máy chủ';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Kết nối';

  @override
  String get secureStorageUnavailable => 'Bộ nhớ an toàn không có sẵn';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin không thể truy cập vào khóa hệ thống của bạn. Việc đăng nhập có thể tiếp tục nhưng việc lưu trữ mã thông báo an toàn có thể không khả dụng cho đến khi khóa được mở khóa.';

  @override
  String get ok => 'ĐƯỢC RỒI';

  @override
  String get settingsAppearanceTheme => 'Chủ đề ứng dụng';

  @override
  String get detailScreenStyle => 'Kiểu màn hình chi tiết';

  @override
  String get detailScreenStyleSubtitle =>
      'Cổ điển là bố cục Moonfin gốc căn giữa. Hiện đại là bố cục điện ảnh tự điều chỉnh.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Cổ điển';

  @override
  String get detailScreenStyleModern => 'Hiện đại';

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
  String get spotlightCollectionsCard => 'Bộ sưu tập';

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
  String get detailScreenStylePremiere => 'Buổi ra mắt';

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
  String get expandedTabs => 'Thẻ mở rộng';

  @override
  String get expandedTabsSubtitle =>
      'Tự động hiển thị nội dung thẻ khi bạn duyệt qua các thẻ. Tắt để tự mở và đóng từng thẻ.';

  @override
  String get showTechnicalDetails => 'Hiển thị chi tiết kỹ thuật?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Hiển thị thông tin codec, độ phân giải và luồng trong phần tóm tắt biểu ngữ';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Hệ thống gợi ý';

  @override
  String get recommendationSystemSubtitle =>
      'Dùng thuật toán Moonfin Gợi ý dựa trên thư viện cục bộ hoặc Chỉ số tương đồng trực tuyến của TMDb. Lưu ý: Gợi ý trực tuyến cần tích hợp Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Gợi ý';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Độ tương đồng TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Giới hạn theo xếp hạng độ tuổi?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Giới hạn gợi ý của Moonfin Gợi ý theo xếp hạng độ tuổi của nội dung đích';

  @override
  String get interfaceStyle => 'Kiểu giao diện';

  @override
  String get interfaceStyleSubtitle =>
      'Tự động sẽ khớp với thiết bị của bạn. Chọn Apple hoặc Material để dùng một giao diện cố định.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Cổ điển';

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
  String get interfaceStyleAutomatic => 'Tự động';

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
  String get interfaceLayoutAutomatic => 'Tự động';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Máy tính để bàn';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Chất lượng hiệu ứng kính';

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
      'Tự động sẽ chọn hiệu ứng kính phù hợp nhất cho thiết bị này. Đầy đủ buộc dùng làm mờ thật; Giảm bớt dùng hiệu ứng kính nhẹ giúp tiết kiệm GPU.';

  @override
  String get glassQualityAuto => 'Tự động';

  @override
  String get glassQualityFull => 'Đầy đủ';

  @override
  String get glassQualityReduced => 'Giảm bớt';

  @override
  String get performanceMode => 'Hiệu năng';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Tự động';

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
  String get rendererModeAuto => 'Tự động';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Chuyển đổi giữa Moonfin và Neon Pulse mà không cần khởi động lại ứng dụng';

  @override
  String get customThemeTitle => 'Chủ đề tùy chỉnh';

  @override
  String get customThemeSubtitle =>
      'Chủ đề tùy chỉnh thay đổi các thành phần giao diện trên toàn Moonfin. Hãy chọn một tùy chọn hợp với phong cách của bạn.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Cổ điển';

  @override
  String get keyboardStyleGlass => 'Kính';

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
      'Diện mạo Moonfin hiện tại được tất cả các bạn yêu thích';

  @override
  String get themeNeonPulse => 'Xung neon';

  @override
  String get themeNeonPulseSubtitle =>
      'Kiểu dáng Synthwave với ánh sáng đỏ tươi, văn bản màu lục lam và độ tương phản chrome mạnh hơn';

  @override
  String get themeGlass => 'Kính';

  @override
  String get themeGlassSubtitle =>
      'Phong cách kính lỏng với nền chuyển sắc chuyển động nhẹ, bề mặt mờ và điểm nhấn xanh Apple';

  @override
  String get theme8BitHero => 'Người hùng 8-bit';

  @override
  String get theme8BitHeroSubtitle =>
      'Phong cách pixel-art hoài cổ với bảng màu đậm, viền khối, đổ bóng sắc nét và phông chữ pixel';

  @override
  String get embyConnectSignInSubtitle =>
      'Đăng nhập bằng tài khoản Emby Connect của bạn';

  @override
  String get emailOrUsername => 'Email hoặc tên người dùng';

  @override
  String get selectAServer => 'Chọn một máy chủ';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get noLinkedServers =>
      'Không có máy chủ nào được liên kết với tài khoản Emby Connect này';

  @override
  String get invalidEmbyConnectCredentials =>
      'Thông tin đăng nhập Emby Connect không hợp lệ';

  @override
  String get invalidEmbyConnectLogin =>
      'Tên người dùng hoặc mật khẩu Emby Connect không hợp lệ';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server không hỗ trợ trao đổi Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Lỗi mạng khi liên hệ với Emby Connect hoặc máy chủ được chọn';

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
  String get loadingLinkedServers => 'Đang tải các máy chủ được liên kết...';

  @override
  String get connectingToServerEllipsis => 'Đang kết nối với máy chủ...';

  @override
  String get noReachableAddress =>
      'Không có địa chỉ có thể truy cập được cung cấp';

  @override
  String get invalidServerExchangeResponse =>
      'Phản hồi không hợp lệ từ điểm cuối trao đổi máy chủ';

  @override
  String unableToConnectTo(String target) {
    return 'Không thể kết nối với $target';
  }

  @override
  String get exitApp => 'Thoát khỏi Moonfin?';

  @override
  String get exitAppConfirmation => 'Bạn có chắc chắn muốn thoát không?';

  @override
  String get exit => 'Ra';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Đã tạm dừng';

  @override
  String get gameSaveState => 'Lưu trạng thái';

  @override
  String get games => 'Trò chơi';

  @override
  String get gameLoadState => 'Tải trạng thái';

  @override
  String get gameFastForward => 'Tua nhanh';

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
  String get gameEmulatorSettings => 'Cài đặt trình giả lập';

  @override
  String get gameNoCoreOptions =>
      'Nhân này không có tùy chọn nào để điều chỉnh.';

  @override
  String get gameHoldToOpenMenu => 'Giữ để mở menu';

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
      'Thiết bị này chưa hỗ trợ chơi trò chơi.';

  @override
  String get noHomeRowsLoaded => 'Không thể tải hàng nhà nào';

  @override
  String get noHomeRowsHint =>
      'Hãy thử làm mới hoặc giảm bớt các phần trang chủ đang hoạt động.';

  @override
  String get retryHomeRows => 'Thử lại các hàng chính';

  @override
  String get guide => 'Hướng dẫn';

  @override
  String get recordings => 'Bản ghi';

  @override
  String get schedule => 'Lịch trình';

  @override
  String get series => 'Phim bộ';

  @override
  String get noItemsFound => 'Không tìm thấy mục nào';

  @override
  String get home => 'Trang chủ';

  @override
  String get browseAll => 'Duyệt tất cả';

  @override
  String get genres => 'Thể loại';

  @override
  String get collectionPlaceholder =>
      'Các mục trong bộ sưu tập sẽ xuất hiện ở đây';

  @override
  String get browseByLetter => 'Duyệt theo thư';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Duyệt theo thứ tự bảng chữ cái sẽ xuất hiện ở đây';

  @override
  String get suggestions => 'Đề xuất';

  @override
  String get suggestionsPlaceholder =>
      'Các mục được đề xuất sẽ xuất hiện ở đây';

  @override
  String get failedToLoadLibraries => 'Không tải được thư viện';

  @override
  String get noLibrariesFound => 'Không tìm thấy thư viện nào';

  @override
  String get library => 'Thư viện';

  @override
  String get displaySettings => 'Cài đặt hiển thị';

  @override
  String get allGenres => 'Tất cả thể loại';

  @override
  String get noGenresFound => 'Không tìm thấy thể loại nào';

  @override
  String failedToLoadFolderError(String error) {
    return 'Không tải được thư mục: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Thư mục này trống';

  @override
  String itemCountLabel(int count) {
    return '$count các mục';
  }

  @override
  String get failedToLoadFavorites => 'Không tải được mục yêu thích';

  @override
  String get retry => 'Thử lại';

  @override
  String get noFavoritesYet => 'Chưa có mục yêu thích nào';

  @override
  String get favorites => 'Yêu thích';

  @override
  String totalCountItems(int count) {
    return '$count Vật phẩm';
  }

  @override
  String get continuing => 'Tiếp tục';

  @override
  String get ended => 'Đã kết thúc';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Sắp xếp & Lọc';

  @override
  String get type => 'Kiểu';

  @override
  String get sortBy => 'Sắp xếp theo';

  @override
  String get display => 'Trưng bày';

  @override
  String get imageType => 'Loại hình ảnh';

  @override
  String get posterSize => 'Kích thước áp phích';

  @override
  String get small => 'Bé nhỏ';

  @override
  String get medium => 'Trung bình';

  @override
  String get large => 'Lớn';

  @override
  String get extraLarge => 'Cực lớn';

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
    return '$name — Thể loại';
  }

  @override
  String get views => 'Lượt xem';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Nghệ sĩ album';

  @override
  String get artists => 'Nghệ sĩ';

  @override
  String get bookmarks => 'Dấu trang';

  @override
  String get noSavedBookmarks =>
      'Chưa có dấu trang nào được lưu cho tiêu đề này.';

  @override
  String get openBook => 'Mở Sách';

  @override
  String get chapter => 'chương';

  @override
  String get page => 'Trang';

  @override
  String get bookmark => 'Đánh dấu';

  @override
  String get justNow => 'Vừa rồi';

  @override
  String minutesAgo(int count) {
    return '${count}m trước';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h trước';
  }

  @override
  String daysAgo(int count) {
    return '${count}d trước';
  }

  @override
  String get discoverySubjects => 'Đối tượng khám phá';

  @override
  String get apply => 'Áp dụng';

  @override
  String get openLink => 'Mở liên kết';

  @override
  String get scanWithYourPhone => 'Quét bằng điện thoại của bạn';

  @override
  String get audiobookGenres => 'Thể loại sách nói';

  @override
  String get scrollLeft => 'Cuộn sang trái';

  @override
  String get scrollRight => 'Cuộn sang phải';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Không thể tải thể loại này ngay bây giờ.';

  @override
  String get continueReading => 'Tiếp tục đọc';

  @override
  String get savedHighlights => 'Điểm nổi bật đã lưu';

  @override
  String get continueListening => 'Tiếp tục nghe';

  @override
  String get listen => 'Nghe';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get failedToLoadLibrary => 'Không tải được thư viện';

  @override
  String get popularNow => 'Phổ biến hiện nay';

  @override
  String get savedForLater => 'Lưu lại để sử dụng sau';

  @override
  String get topListens => 'Nghe hàng đầu';

  @override
  String get unreadDiscoveries => 'Khám phá chưa đọc';

  @override
  String get pickUpAgain => 'Nhặt lại';

  @override
  String get bookHighlightsDescription =>
      'Sách của bạn có nội dung nổi bật, mục yêu thích hoặc tiến trình đọc.';

  @override
  String get handPickedFromLibrary => 'Được chọn thủ công từ thư viện của bạn.';

  @override
  String get handPickedFromListeningQueue =>
      'Được chọn thủ công từ hàng đợi nghe của bạn.';

  @override
  String get booksWithHighlights =>
      'Sách có nội dung nổi bật, yêu thích hoặc tiến trình đọc.';

  @override
  String get jumpBackNarration =>
      'Quay trở lại tường thuật mà không cần tìm kiếm vị trí của mình.';

  @override
  String get unreadBooksReady =>
      'Những cuốn sách chưa đọc đã sẵn sàng cho giờ yên tĩnh tiếp theo.';

  @override
  String get quickAccessFavorites =>
      'Truy cập nhanh vào những cuốn sách mà bạn thường xuyên quay lại.';

  @override
  String get searchAudiobooks => 'Tìm kiếm sách nói';

  @override
  String get searchYourLibrary => 'Tìm kiếm thư viện của bạn';

  @override
  String get pickUpStory => 'Tiếp tục câu chuyện nơi bạn đã dừng lại';

  @override
  String get savedPlacesChapters =>
      'Địa điểm đã lưu và các chương chưa hoàn thành của bạn';

  @override
  String authorsCount(int count) {
    return '$count tác giả';
  }

  @override
  String genresCount(int count) {
    return 'thể loại $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% đã hoàn thành';
  }

  @override
  String get readyWhenYouAre => 'Sẵn sàng khi bạn sẵn sàng';

  @override
  String get details => 'Chi tiết';

  @override
  String get listeningRoom => 'Phòng nghe';

  @override
  String get bookmarksAndProgress => 'Dấu trang & Tiến trình';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Các tiêu đề $count được sắp xếp để duyệt lần đầu tiên.';
  }

  @override
  String get titles => 'Tựa đề';

  @override
  String get allTitles => 'Tất cả các tiêu đề';

  @override
  String get authors => 'tác giả';

  @override
  String get browseByAuthor => 'Duyệt theo tác giả';

  @override
  String get browseByGenre => 'Duyệt theo thể loại';

  @override
  String get discover => 'Phát hiện';

  @override
  String get noBookmarkedItems => 'Chưa có mục nào được đánh dấu';

  @override
  String get nothingMatchesSection =>
      'Chưa có gì phù hợp với phần này. Hãy thử một tab khác hoặc quay lại sau khi đồng bộ hóa thư viện hoàn tất.';

  @override
  String get audiobooks => 'Sách nói';

  @override
  String noLabelFound(String label) {
    return 'Không tìm thấy $label';
  }

  @override
  String get folder => 'Thư mục';

  @override
  String get filters => 'Bộ lọc';

  @override
  String get readingStatus => 'Trạng thái đọc';

  @override
  String get playedStatus => 'Trạng thái đã chơi';

  @override
  String get readStatus => 'Đọc';

  @override
  String get watched => 'Đã xem';

  @override
  String get unread => 'Chưa đọc';

  @override
  String get unwatched => 'Chưa xem';

  @override
  String get seriesStatus => 'Trạng thái loạt phim';

  @override
  String get allLibraries => 'Tất cả thư viện';

  @override
  String get books => 'Sách';

  @override
  String get latestBooks => 'Sách mới nhất';

  @override
  String get latestAudiobooks => 'Sách nói mới nhất';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuốn sách',
      one: '1 cuốn sách',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Sách';

  @override
  String get bookFormatAudiobook => 'Sách nói';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Không tìm thấy sách nào cho tác giả này.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return 'Đã đọc $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Còn $time';
  }

  @override
  String get bookHeroRead => 'Đọc';

  @override
  String get bookHeroListen => 'Nghe';

  @override
  String get author => 'Tác giả';

  @override
  String get unknownAuthor => 'Tác giả không xác định';

  @override
  String get uncategorized => 'Chưa được phân loại';

  @override
  String get overview => 'Tổng quan';

  @override
  String get noLibrivoxDescription =>
      'Chưa có mô tả nào được LibriVox cung cấp cho tựa sách này.';

  @override
  String get readers => 'độc giả';

  @override
  String get openLinks => 'Liên kết mở';

  @override
  String get librivoxPage => 'Trang LibriVox';

  @override
  String get internetArchive => 'Lưu trữ Internet';

  @override
  String get rssFeed => 'Nguồn cấp dữ liệu RSS';

  @override
  String get downloadZip => 'Tải xuống Zip';

  @override
  String sectionCountLabel(int count) {
    return 'phần $count';
  }

  @override
  String firstPublished(int year) {
    return 'Được xuất bản lần đầu tiên $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Chưa có thông tin tổng quan nào từ Open Library cho tựa đề này.';

  @override
  String get subjects => 'môn học';

  @override
  String get all => 'Tất cả';

  @override
  String booksCount(int count) {
    return '$count sách';
  }

  @override
  String get couldNotLoadSubject => 'Không thể tải chủ đề này ngay bây giờ.';

  @override
  String get audiobookDetails => 'Chi tiết sách nói';

  @override
  String authorsCountTitle(int count) {
    return '$count Tác giả';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sách nói',
      one: '1 sách nói',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Danh sách bài hát';

  @override
  String get itemListPlaceholder => 'Danh sách vật phẩm sẽ xuất hiện ở đây';

  @override
  String get failedToLoad => 'Không tải được';

  @override
  String get delete => 'Xóa';

  @override
  String get save => 'Lưu';

  @override
  String get moreLikeThis => 'Tương tự thế này';

  @override
  String get castAndCrew => 'Diễn viên & Đoàn làm phim';

  @override
  String get collection => 'Bộ sưu tập';

  @override
  String get episodes => 'tập phim';

  @override
  String get nextUp => 'Tiếp theo';

  @override
  String get seasons => 'Mùa';

  @override
  String get chapters => 'chương';

  @override
  String get features => 'Đặc trưng';

  @override
  String get movies => 'Phim';

  @override
  String get musicVideos => 'Video Nhạc';

  @override
  String get other => 'Khác';

  @override
  String get discography => 'Đĩa hát';

  @override
  String get similarArtists => 'Nghệ sĩ tương tự';

  @override
  String get tableOfContents => 'Mục lục';

  @override
  String get tracklist => 'Danh sách bài hát';

  @override
  String discNumber(int number) {
    return 'Đĩa $number';
  }

  @override
  String get biography => 'Tiểu sử';

  @override
  String get authorDetails => 'Chi tiết tác giả';

  @override
  String get noOverviewAvailable =>
      'Không có cái nhìn tổng quan có sẵn cho tiêu đề này.';

  @override
  String get noBiographyAvailable => 'Không có tiểu sử có sẵn cho tác giả này.';

  @override
  String get unableToLoadAuthorDetails =>
      'Không thể tải chi tiết tác giả ngay bây giờ.';

  @override
  String published(int year) {
    return 'Đã xuất bản $year';
  }

  @override
  String get publicationDateUnknown => 'Ngày xuất bản không rõ';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mùa',
      one: '1 Mùa',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Kết thúc lúc $time';
  }

  @override
  String get items => 'Mục';

  @override
  String get extras => 'Nội dung thêm';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Hậu trường';

  @override
  String get deletedScenes => 'Cảnh bị cắt';

  @override
  String get featurettes => 'Phim ngắn giới thiệu';

  @override
  String get interviews => 'Phỏng vấn';

  @override
  String get scenes => 'Cảnh phim';

  @override
  String get shorts => 'Phim ngắn';

  @override
  String get trailers => 'Trailer';

  @override
  String timeRemaining(String time) {
    return 'Còn $time';
  }

  @override
  String endsIn(String time) {
    return 'Kết thúc sau $time';
  }

  @override
  String get view => 'Xem';

  @override
  String get resumeReading => 'Tiếp tục đọc';

  @override
  String get read => 'Đọc';

  @override
  String resumeFrom(String position) {
    return 'Tiếp tục từ $position';
  }

  @override
  String get play => 'Phát';

  @override
  String get startOver => 'Bắt đầu lại';

  @override
  String get restart => 'Khởi động lại';

  @override
  String get readOffline => 'Đọc ngoại tuyến';

  @override
  String get playOffline => 'Chơi ngoại tuyến';

  @override
  String get audio => 'Âm thanh';

  @override
  String get subtitles => 'phụ đề';

  @override
  String get version => 'Phiên bản';

  @override
  String get cast => 'Truyền';

  @override
  String get castMembers => 'Truyền';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Hoàn thành';

  @override
  String get favorited => 'Yêu thích';

  @override
  String get favorite => 'Yêu thích';

  @override
  String get playlist => 'Danh sách phát';

  @override
  String get downloaded => 'Đã tải xuống';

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
  String get downloadAll => 'Tải xuống tất cả';

  @override
  String get download => 'Tải xuống';

  @override
  String get deleteDownloaded => 'Xóa đã tải xuống';

  @override
  String get goToSeries => 'Đi tới loạt bài';

  @override
  String get goToAlbum => 'Đi tới Anbom';

  @override
  String get goToArtist => 'Chuyển đến Nghệ sĩ';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Chỉnh sửa siêu dữ liệu';

  @override
  String get less => 'Ít hơn';

  @override
  String get more => 'Hơn';

  @override
  String get deleteItem => 'Xóa mục';

  @override
  String get deletePlaylist => 'Xóa danh sách phát';

  @override
  String get deletePlaylistMessage => 'Xóa danh sách phát này khỏi máy chủ?';

  @override
  String get deleteItemMessage => 'Xóa mục này khỏi máy chủ?';

  @override
  String get failedToDeletePlaylist => 'Không xóa được danh sách phát';

  @override
  String get failedToDeleteItem => 'Không thể xóa mục';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Đổi tên danh sách phát';

  @override
  String get playlistName => 'Tên danh sách phát';

  @override
  String get deleteDownloadedAlbum => 'Xóa Album đã tải xuống';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Xóa các bản nhạc đã tải xuống cho \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Đã xóa các bản nhạc đã tải xuống';

  @override
  String get downloadedTracksDeleteFailed =>
      'Không thể xóa một số bản nhạc đã tải xuống';

  @override
  String get noTracksLoaded => 'Không có bản nhạc nào được tải';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Chưa tải $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Đang tải xuống các mục $title ($count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Bạn có chắc chắn muốn xóa \"$name\" khỏi máy chủ không? Không thể hoàn tác hành động này.';
  }

  @override
  String get itemDeleted => 'Mục đã bị xóa';

  @override
  String get noPlayableTrailerFound =>
      'Không tìm thấy đoạn giới thiệu có thể chơi được.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Định dạng sách không được hỗ trợ: .$extension';
  }

  @override
  String get audioTrack => 'Bản âm thanh';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Bản nhạc phụ đề';

  @override
  String get none => 'Không có';

  @override
  String get downloadSubtitlesLabel => 'Tải phụ đề...';

  @override
  String get searchOpenSubtitlesPlugin => 'Tìm kiếm bằng plugin OpenSubtitles';

  @override
  String get downloadSubtitles => 'Tải xuống phụ đề';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Phụ đề đã chọn không hợp lệ.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Phụ đề đã tải và chọn: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Đã tải phụ đề xuống. Có thể mất một chút thời gian để nó xuất hiện trong khi Jellyfin làm mới vật phẩm.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Không tìm thấy phụ đề từ xa cho $language.';
  }

  @override
  String get selectVersion => 'Chọn phiên bản';

  @override
  String versionNumber(int number) {
    return 'Phiên bản $number';
  }

  @override
  String get downloadAllQuality => 'Tải xuống tất cả - Chất lượng';

  @override
  String get downloadQuality => 'Chất lượng tải xuống';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Trung bình';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Điện thoại di động';

  @override
  String get originalFileNoReencoding => 'Tệp gốc, không mã hóa lại';

  @override
  String get originalFilesNoReencoding => 'Tệp gốc, không mã hóa lại';

  @override
  String get noEpisodesLoaded => 'Không có tập nào được tải';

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
    return 'Đang tải xuống $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Xóa các tập tin đã tải xuống';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Xóa các tệp cục bộ cho $typeLabel?\n\nĐiều này sẽ giải phóng không gian lưu trữ. Bạn có thể tải lại sau.';
  }

  @override
  String get downloadedFilesDeleted => 'Các tập tin đã tải xuống đã bị xóa';

  @override
  String get failedToDeleteFiles => 'Không thể xóa tập tin';

  @override
  String get deleteFiles => 'Xóa tập tin';

  @override
  String get director => 'GIÁM ĐỐC';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'ĐẠO DIỄN';

  @override
  String get writer => 'BIÊN KỊCH';

  @override
  String get writers => 'BIÊN KỊCH';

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
  String get studio => 'PHÒNG THU';

  @override
  String studioMoreCount(int count) {
    return '+$count thêm';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Các tập';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Tập $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Chương $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bản nhạc',
      one: '1 bản nhạc',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chương',
      one: '1 chương',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Sinh ra $date';
  }

  @override
  String died(String date) {
    return 'Đã chết $date';
  }

  @override
  String age(int age) {
    return 'Tuổi $age';
  }

  @override
  String get showLess => 'Hiển thị ít hơn';

  @override
  String get readMore => 'Đọc thêm';

  @override
  String get shuffle => 'Phát ngẫu nhiên';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Phát ngẫu nhiên toàn bộ nhạc';

  @override
  String get carSignInPrompt => 'Đăng nhập Moonfin trên điện thoại của bạn';

  @override
  String get carServerUnreachable => 'Không kết nối được máy chủ của bạn';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count lượt tải xuống';
  }

  @override
  String get perfectMatch => 'Kết hợp hoàn hảo';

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
    return 'Phụ đề từ xa $action yêu cầu quyền quản lý phụ đề Jellyfin cho người dùng này.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Không thể tìm thấy mục này trên máy chủ cho phụ đề từ xa $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Phụ đề từ xa $action không thành công: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Phụ đề từ xa $action không thành công (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Không thể tạo phụ đề từ xa $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'tất cả các tập đã tải xuống cho \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'tất cả các tập đã tải xuống trong phần này';

  @override
  String get stillWatching => 'Vẫn đang xem?';

  @override
  String get unableToLoadTrailerStream => 'Không thể tải luồng trailer.';

  @override
  String get trailerTimedOut =>
      'Đoạn giới thiệu đã hết thời gian chờ trong khi tải.';

  @override
  String get playbackFailedForTrailer =>
      'Không thể phát lại đoạn giới thiệu này.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Tính năng truyền không khả dụng khi phát lại ngoại tuyến.';

  @override
  String castActionFailed(String label, String error) {
    return '$label hành động không thành công: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Không thể đặt âm lượng truyền: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Điều khiển';
  }

  @override
  String get deviceVolume => 'Âm lượng thiết bị';

  @override
  String get unavailable => 'Không có sẵn';

  @override
  String get pause => 'Tạm dừng';

  @override
  String get syncPosition => 'Đồng bộ hóa vị trí';

  @override
  String stopCast(String label) {
    return 'Dừng $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Hàng đợi trống';

  @override
  String trackNumber(int number) {
    return 'Theo dõi $number';
  }

  @override
  String get remotePlayback => 'Phát lại từ xa';

  @override
  String get castingToGoogleCast => 'Truyền tới Google Cast';

  @override
  String get castingViaAirPlay => 'Truyền qua AirPlay';

  @override
  String get castingViaDlna => 'Truyền qua DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds giây';
  }

  @override
  String get longPressToUnlock => 'Nhấn và giữ để mở khóa';

  @override
  String get off => 'Tắt';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Tự động';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Độ trễ âm thanh';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Độ trễ phụ đề';

  @override
  String get reset => 'Đặt lại';

  @override
  String get unknown => 'Không xác định';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Thông tin phát lại';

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
  String get keyNameDelete => 'Xóa';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Trang chủ';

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
  String get playback => 'Phát lại';

  @override
  String get playMethod => 'Phương pháp chơi';

  @override
  String get directPlay => 'Chơi trực tiếp';

  @override
  String get directStream => 'Luồng trực tiếp';

  @override
  String get transcoding => 'Chuyển mã';

  @override
  String get transcodeReasons => 'Lý do chuyển mã';

  @override
  String get player => 'Trình phát';

  @override
  String get container => 'thùng chứa';

  @override
  String get bitrate => 'Tốc độ bit';

  @override
  String get video => 'Băng hình';

  @override
  String get resolution => 'Nghị quyết';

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
  String get track => 'Track';

  @override
  String get channels => 'Kênh';

  @override
  String get format => 'Định dạng';

  @override
  String get external => 'Bên ngoài';

  @override
  String get embedded => 'Đã nhúng';

  @override
  String castSessionError(String protocol) {
    return 'Lỗi phiên $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Không tải được chi tiết sách: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Kết xuất trong ứng dụng EPUB chưa khả dụng trên nền tảng này.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Định dạng này (.$extension) chưa thể hiển thị trong ứng dụng.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Kết xuất tài liệu nhúng không khả dụng trên nền tảng này.';

  @override
  String get couldNotOpenExternalViewer => 'Không thể mở trình xem bên ngoài.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Không mở được trình đọc trong ứng dụng: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Dấu trang đã được lưu tại $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Đã thêm dấu trang: $label';
  }

  @override
  String get noBookmarksYet =>
      'Chưa có dấu trang nào.\nNhấn vào biểu tượng dấu trang trong khi đọc để lưu vị trí của bạn.';

  @override
  String get noTableOfContentsAvailable => 'Không có mục lục';

  @override
  String pageLabel(int number) {
    return 'Trang $number';
  }

  @override
  String get position => 'Chức vụ';

  @override
  String get bookReader => 'Người đọc sách';

  @override
  String formatExtension(String extension) {
    return 'Định dạng: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% đã đọc';
  }

  @override
  String get updating => 'Đang cập nhật...';

  @override
  String get markUnread => 'Đánh dấu là chưa đọc';

  @override
  String get markAsRead => 'Đánh dấu là đã đọc';

  @override
  String get reloadReader => 'Tải lại trình đọc';

  @override
  String get noPagesFound => 'Không tìm thấy trang nào.';

  @override
  String get failedToDecodePageImage => 'Không giải mã được hình ảnh trang.';

  @override
  String resetZoom(String zoom) {
    return 'Đặt lại thu phóng (${zoom}x)';
  }

  @override
  String get singlePage => 'Trang đơn';

  @override
  String get twoPageSpread => 'Trải rộng hai trang';

  @override
  String get addBookmark => 'Thêm dấu trang';

  @override
  String get bookmarksEllipsis => 'Dấu trang...';

  @override
  String get markedAsRead => 'Đã đánh dấu là đã đọc';

  @override
  String get markedAsUnread => 'Đã đánh dấu là chưa đọc';

  @override
  String failedToUpdateReadState(String error) {
    return 'Không cập nhật được trạng thái đọc: $error';
  }

  @override
  String get themeSystem => 'Chủ đề: Hệ thống';

  @override
  String get themeLight => 'chủ đề: Ánh sáng';

  @override
  String get themeDark => 'Chủ đề: Bóng tối';

  @override
  String get themeSepia => 'Chủ đề: Màu nâu đỏ';

  @override
  String get invertColorsFixedLayout => 'Đảo ngược màu sắc (bố cục cố định)';

  @override
  String get invertColorsPdf => 'Đảo ngược màu sắc (PDF)';

  @override
  String get preparingInAppReader =>
      'Đang chuẩn bị trình đọc trong ứng dụng...';

  @override
  String get pdfDataNotAvailable => 'Dữ liệu PDF không có sẵn.';

  @override
  String get readerFallbackModeActive =>
      'Chế độ dự phòng đầu đọc đang hoạt động';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Nền tảng này không thể lưu trữ công cụ tài liệu được nhúng cho các tệp $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Sử dụng Tải lại Reader sau khi chuyển sang mục tiêu nền tảng được hỗ trợ (Android, iOS, macOS).';

  @override
  String get openExternally => 'Mở bên ngoài';

  @override
  String get noEpubChaptersFound => 'Không tìm thấy chương EPUB nào.';

  @override
  String get readerNotReady => 'Người đọc chưa sẵn sàng.';

  @override
  String get seriesRecordings => 'Bản ghi loạt phim';

  @override
  String get now => 'Hiện nay';

  @override
  String get sports => 'Thể thao';

  @override
  String get news => 'Tin tức';

  @override
  String get kids => 'trẻ em';

  @override
  String get premiere => 'Buổi ra mắt';

  @override
  String get guideRepeatBadge => 'Lặp lại';

  @override
  String get guideTimeline => 'Dòng thời gian hướng dẫn';

  @override
  String failedToLoadGuide(String error) {
    return 'Không tải được hướng dẫn: $error';
  }

  @override
  String get noChannelsFound => 'Không tìm thấy kênh nào';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'SỐNG';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Tiếp theo: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Còn $minutes phút';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Còn $hours giờ';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Còn $hours giờ $minutes phút';
  }

  @override
  String get movie => 'Bộ phim';

  @override
  String get removedFromFavoriteChannels => 'Đã xóa khỏi kênh yêu thích';

  @override
  String get addedToFavoriteChannels => 'Đã thêm vào các kênh yêu thích';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Không cập nhật được kênh yêu thích';

  @override
  String get unfavoriteChannel => 'Kênh không yêu thích';

  @override
  String get favoriteChannel => 'Kênh yêu thích';

  @override
  String get record => 'Ghi hình';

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
  String get seriesRecordingAllEpisodes => 'Tất cả các tập';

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
  String get cancelRecordingAction => 'Hủy ghi âm';

  @override
  String get programSetToRecord => 'Chương trình được thiết lập để ghi';

  @override
  String get recordingCancelled => 'Đã hủy ghi âm';

  @override
  String get unableToCreateRecording => 'Không thể tạo bản ghi';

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
  String get watch => 'Xem';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Đóng';

  @override
  String failedToPlayChannel(String name) {
    return 'Không chơi được $name';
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
  String get failedToLoadRecordings => 'Không tải được bản ghi';

  @override
  String get scheduledInNext24Hours => 'Được lên lịch trong 24 giờ tới';

  @override
  String get recentRecordings => 'Bản ghi gần đây';

  @override
  String get tvSeries => 'phim truyền hình';

  @override
  String get failedToLoadSchedule => 'Không tải được lịch biểu';

  @override
  String get noScheduledRecordings => 'Không có bản ghi theo lịch trình';

  @override
  String get cancelRecording => 'Hủy ghi âm?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Hủy ghi âm theo lịch của \"$name\"?';
  }

  @override
  String get no => 'Không';

  @override
  String get yesCancel => 'Có, Hủy';

  @override
  String get failedToCancelRecording => 'Không thể hủy ghi âm';

  @override
  String get failedToLoadSeriesRecordings => 'Không tải được bản ghi loạt phim';

  @override
  String get noSeriesRecordings => 'Không có bản ghi hàng loạt';

  @override
  String get cancelSeriesRecording => 'Hủy ghi loạt phim';

  @override
  String get cancelSeriesRecordingQuestion => 'Hủy ghi loạt phim?';

  @override
  String stopRecordingName(String name) {
    return 'Dừng ghi \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording => 'Không thể hủy ghi loạt phim';

  @override
  String get searchThisLibrary => 'Tìm kiếm thư viện này...';

  @override
  String get searchEllipsis => 'Tìm kiếm...';

  @override
  String noResultsForQuery(String query) {
    return 'Không có kết quả nào cho \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Tìm kiếm không thành công: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Loại tài khoản Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Địa phương';

  @override
  String get savedMedia => 'Phương tiện đã lưu';

  @override
  String get tvShows => 'Chương trình truyền hình';

  @override
  String get music => 'Âm nhạc';

  @override
  String get musicAlbums => 'Album nhạc';

  @override
  String get noMediaInFilter => 'Không có phương tiện nào trong bộ lọc này';

  @override
  String get noDownloadedMediaYet => 'Chưa có phương tiện nào được tải xuống';

  @override
  String get browseLibrary => 'Duyệt thư viện';

  @override
  String get deleteDownload => 'Xóa tải xuống';

  @override
  String removeItemAndFiles(String name) {
    return 'Xóa \"$name\" và các tệp trong đó?';
  }

  @override
  String tracksCount(int count) {
    return 'bài hát $count';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Phát Anbom';

  @override
  String failedToLoadAlbum(String error) {
    return 'Không tải được album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Không tìm thấy bản nhạc đã tải xuống nào cho $name.';
  }

  @override
  String get season => 'Mùa';

  @override
  String get errorLoadingEpisodes => 'Lỗi tải tập';

  @override
  String get noDownloadedEpisodes => 'Không có tập nào được tải xuống';

  @override
  String get deleteEpisode => 'Xóa tập';

  @override
  String removeName(String name) {
    return 'Xóa \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes phút';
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
    return 'Tập $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Không tìm thấy loạt bài';

  @override
  String get errorLoadingSeries => 'Lỗi tải loạt bài';

  @override
  String get downloadedEpisodes => 'Các tập đã tải xuống';

  @override
  String seasonNumber(int number) {
    return 'Mùa $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Khuyến mãi';

  @override
  String get deleteSeason => 'Xóa phần';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Xóa tất cả các tập đã tải xuống trong $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tập',
      one: '1 tập',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Quản lý lưu trữ';

  @override
  String get storageBreakdown => 'Phân tích bộ nhớ';

  @override
  String get downloadedItems => 'Các mục đã tải xuống';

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
  String get savedMediaRead => 'Đọc';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Tên';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Giới hạn lưu trữ';

  @override
  String get noLimit => 'Không giới hạn';

  @override
  String get deleteAllDownloads => 'Xóa tất cả tải xuống';

  @override
  String get deleteAllDownloadsWarning =>
      'Thao tác này sẽ xóa tất cả các tệp phương tiện đã tải xuống và không thể hoàn tác.';

  @override
  String get deleteAll => 'Xóa tất cả';

  @override
  String get deleteSelected => 'Xóa đã chọn';

  @override
  String deleteSelectedCount(int count) {
    return 'Xóa $count các mục đã tải xuống?';
  }

  @override
  String get musicAndAudiobooks => 'Âm nhạc & Sách nói';

  @override
  String get images => 'Hình ảnh';

  @override
  String get database => 'Cơ sở dữ liệu';

  @override
  String ofStorageLimit(String limit) {
    return 'giới hạn $limit';
  }

  @override
  String get settings => 'Cài đặt';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Xác thực';

  @override
  String get autoLoginServerManagement => 'Tự động đăng nhập, quản lý máy chủ';

  @override
  String get pinCode => 'Mã PIN';

  @override
  String get setUpPinCodeProtection => 'Thiết lập bảo vệ mã PIN';

  @override
  String get parentalControls => 'Kiểm soát của phụ huynh';

  @override
  String get contentRatingRestrictions => 'Hạn chế xếp hạng nội dung';

  @override
  String get bitRateResolutionBehavior => 'Tốc độ bit, độ phân giải, hành vi';

  @override
  String get languageSizeAppearance => 'Ngôn ngữ, kích thước, hình thức';

  @override
  String get qualityStorage => 'Chất lượng, bảo quản';

  @override
  String get mediaRequestIntegration => 'Tích hợp yêu cầu phương tiện';

  @override
  String get switchServer => 'Chuyển đổi máy chủ';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get versionLicenses => 'Phiên bản, giấy phép';

  @override
  String get account => 'Tài khoản';

  @override
  String get signInAndSecurity => 'Đăng nhập và bảo mật';

  @override
  String get administration => 'Sự quản lý';

  @override
  String get serverSettingsUsersLibraries =>
      'Cài đặt máy chủ, người dùng, thư viện';

  @override
  String get customization => 'Tùy chỉnh';

  @override
  String get themeAndLayout => 'Chủ đề và bố cục';

  @override
  String get videoAndSubtitles => 'Video và phụ đề';

  @override
  String get pluginAndRequests => 'Plugin và yêu cầu';

  @override
  String get customizeAccountPlaybackInterface =>
      'Tùy chỉnh hành vi tài khoản, phát lại và giao diện';

  @override
  String optionsCount(int count) {
    return 'tùy chọn $count';
  }

  @override
  String get themeAndAppearance => 'Chủ đề & Giao diện';

  @override
  String get focusBorderColor => 'Màu viền tiêu điểm';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Các chỉ số đã xem';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Luôn luôn';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Ẩn phần chưa xem';

  @override
  String get episodesOnly => 'Chỉ các tập';

  @override
  String get never => 'Không bao giờ';

  @override
  String get focusExpansionAnimation => 'Hoạt ảnh mở rộng tiêu điểm';

  @override
  String get desktopUiScale => 'Quy mô giao diện người dùng máy tính để bàn';

  @override
  String get scaleFocusedCards =>
      'Chia tỷ lệ thẻ và ô xếp tập trung hoặc di chuột';

  @override
  String get seriesThumbnails => 'Hình thu nhỏ của loạt phim';

  @override
  String get seriesThumbnailsDescription =>
      'Chỉ các tập: sử dụng tác phẩm nghệ thuật của loạt phim phù hợp với từng loại hình ảnh hàng';

  @override
  String get homeRowInfoOverlay => 'Lớp phủ thông tin hàng đầu';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Hiển thị tiêu đề và siêu dữ liệu khi duyệt các hàng chủ';

  @override
  String get clockDisplay => 'Hiển thị đồng hồ';

  @override
  String get inMenus => 'Trong Menu';

  @override
  String get inVideo => 'Trong Video';

  @override
  String get seasonalEffects => 'Hiệu ứng theo mùa';

  @override
  String get seasonalEffectsDescription =>
      'Hiệu ứng hình ảnh và trang trí theo mùa';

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
  String get loadingAnimationSizeThumbnail => 'Hình thu nhỏ';

  @override
  String get loadingAnimationSizeSmall => 'Bé nhỏ';

  @override
  String get loadingAnimationSizeMedium => 'Trung bình';

  @override
  String get loadingAnimationSizeLarge => 'Lớn';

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
  String get loadingAnimationPositionBouncing => 'Chuyển động';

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
  String get snow => 'Tuyết';

  @override
  String get fireworks => 'Pháo hoa';

  @override
  String get confetti => 'hoa giấy';

  @override
  String get fallingLeaves => 'Lá Rơi';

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
  String get seasonalDensityNormal => 'Bình thường';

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
  String get seasonalRowCountry => 'Quốc gia';

  @override
  String get seasonalRowCountryAuto => 'Tự động';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Khác';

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
  String get themeMusic => 'Âm nhạc chủ đề';

  @override
  String get playThemeMusicOnDetailPages =>
      'Phát nhạc chủ đề trên các trang chi tiết';

  @override
  String get themeMusicVolume => 'Âm lượng nhạc chủ đề';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Nhạc chủ đề trên Home Rows';

  @override
  String get playWhenBrowsingHomeScreen => 'Chơi khi duyệt màn hình chính';

  @override
  String get loopThemeMusic => 'Lặp nhạc chủ đề';

  @override
  String get loopThemeMusicSubtitle =>
      'Lặp lại bản nhạc thay vì chỉ phát một lần';

  @override
  String get detailsBackgroundBlur => 'Chi tiết Làm mờ nền';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Làm mờ nền duyệt web';

  @override
  String get maxStreamingBitrate => 'Tốc độ truyền phát tối đa';

  @override
  String get maxResolution => 'Độ phân giải tối đa';

  @override
  String get playerZoomMode => 'Chế độ thu phóng trình phát';

  @override
  String get settingsScrollWheelAction => 'Con lăn chuột';

  @override
  String get settingsScrollWheelActionDescription =>
      'Chọn hành động khi lăn chuột trên video trong lúc phát.';

  @override
  String get scrollWheelActionOff => 'Tắt';

  @override
  String get scrollWheelActionSeek => 'Tua (tiến / lùi)';

  @override
  String get scrollWheelActionVolume => 'Âm lượng';

  @override
  String get playerTooltipVolume => 'Âm lượng';

  @override
  String get fit => 'Phù hợp';

  @override
  String get autoCrop => 'Tự động cắt';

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
  String get stretch => 'Kéo dài';

  @override
  String get refreshRateSwitching => 'Chuyển đổi tốc độ làm mới';

  @override
  String get disabled => 'Đã tắt';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Cân trên TV';

  @override
  String get scaleOnDevice => 'Chia tỷ lệ trên thiết bị';

  @override
  String get trickPlay => 'Chơi lừa';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Hiển thị hình thu nhỏ xem trước khi tìm kiếm';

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
  String get showDescriptionOnPause => 'Hiển thị mô tả khi tạm dừng';

  @override
  String get dimVideoShowOverview =>
      'Làm mờ video và hiển thị văn bản tổng quan khi bị tạm dừng';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Nút khóa OSD';

  @override
  String get osdLockButtonDescription =>
      'Hiển thị nút khóa chặn đầu vào cảm ứng cho đến khi được nhấn và giữ';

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
  String get detailMetadataStatus => 'Trạng thái loạt phim';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Thể loại';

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
  String get detailSectionGroupOther => 'Khác';

  @override
  String get detailSectionLogo => 'biểu tượng';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Dòng giới thiệu';

  @override
  String get detailSectionPoster => 'Áp phích';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Tiếp theo';

  @override
  String get detailSectionLyrics => 'Lời bài hát';

  @override
  String get detailSectionCast => 'Truyền';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Phim trường';

  @override
  String get detailSectionChapters => 'chương';

  @override
  String get detailSectionExtras => 'Nội dung thêm';

  @override
  String get detailSectionCollections => 'Bộ sưu tập';

  @override
  String get detailSectionMoreLikeThis => 'Tương tự thế này';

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
  String get detailSectionSeerrRecommendations => 'Khuyến nghị';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Tác phẩm tham gia';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Tiểu sử';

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
  String get upcomingEpisodeToday => 'Hôm nay';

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
  String get moveUp => 'Di chuyển lên';

  @override
  String get moveDown => 'Di chuyển xuống';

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
  String get audioBehavior => 'Hành vi âm thanh';

  @override
  String get downmixToStereo => 'Downmix sang âm thanh nổi';

  @override
  String get defaultAudioLanguage => 'Ngôn ngữ âm thanh mặc định';

  @override
  String get fallbackAudioLanguage => 'Ngôn ngữ âm thanh dự phòng';

  @override
  String get preferDefaultAudioTrack => 'Ưu tiên bản âm thanh mặc định';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Ưu tiên bản thuyết minh mô tả';

  @override
  String get preferAudioDescriptionDescription =>
      'Ưu tiên bản thuyết minh mô tả thay vì bản âm thanh thường.';

  @override
  String get autoServerDefault => 'Tự động (Mặc định máy chủ)';

  @override
  String get english => 'Tiếng Anh';

  @override
  String get spanish => 'tiếng Tây Ban Nha';

  @override
  String get french => 'người Pháp';

  @override
  String get german => 'tiếng Đức';

  @override
  String get italian => 'người Ý';

  @override
  String get portuguese => 'tiếng Bồ Đào Nha';

  @override
  String get japanese => 'tiếng Nhật';

  @override
  String get korean => 'Tiếng Hàn';

  @override
  String get chinese => 'Tiếng Trung';

  @override
  String get russian => 'tiếng Nga';

  @override
  String get arabic => 'tiếng Ả Rập';

  @override
  String get hindi => 'Tiếng Hindi';

  @override
  String get dutch => 'tiếng Hà Lan';

  @override
  String get swedish => 'tiếng Thụy Điển';

  @override
  String get norwegian => 'người Na Uy';

  @override
  String get danish => 'tiếng Đan Mạch';

  @override
  String get finnish => 'tiếng Phần Lan';

  @override
  String get polish => 'Đánh bóng';

  @override
  String get ac3Passthrough => 'Truyền qua AC3';

  @override
  String get dtsPassthrough => 'Truyền qua DTS';

  @override
  String get trueHdSupport => 'Hỗ trợ TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Chỉ âm thanh DTS dòng bit đến AVR; yêu cầu hỗ trợ máy thu và theo dõi nguồn DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec dự phòng âm thanh';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Chọn định dạng đích để chuyển mã âm thanh đa kênh khi luồng gốc không thể phát trực tiếp hoặc truyền thẳng.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Tự động nhận diện\n(Khuyên dùng)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Mặc định)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Chỉ Stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Hiệu quả)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Không mất dữ liệu)';

  @override
  String get settingsMaxAudioChannels => 'Số kênh âm thanh tối đa';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Thiết lập số kênh tối đa của hệ thống âm thanh của bạn. Các luồng đa kênh vượt quá giới hạn này sẽ được trộn xuống hoặc chuyển mã.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Tự động nhận diện\n(Mặc định phần cứng)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Vòm';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Vòm';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Vòm';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Vòm';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Vòm';

  @override
  String get settingsAudioPassthroughAdvanced => 'Truyền qua (Nâng cao)';

  @override
  String get settingsAudioCodecPassthrough => 'Truyền qua Codec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Chỉ kích hoạt các định dạng mà bồn AVR hoặc HDMI của bạn hỗ trợ.';

  @override
  String get settingsAudioEac3Passthrough => 'Truyền qua EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Truyền qua lõi DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'Truyền qua DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Truyền qua';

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
  String get settingsAudioTrueHdPassthrough => 'Truyền qua TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Khả năng âm thanh được phát hiện';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Chưa có ảnh chụp nhanh khả năng thời gian chạy.';

  @override
  String get settingsAudioRouteLabel => 'Tuyến đường';

  @override
  String get settingsAudioDecodeLabel => 'Giải mã';

  @override
  String get settingsAudioPassthroughLabel => 'Truyền qua';

  @override
  String get settingsAudioHdRoute => 'Tuyến âm thanh HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Loa';

  @override
  String get settingsAudioRouteHeadphones => 'Tai nghe';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM $count kênh';
  }

  @override
  String get nightMode => 'Chế độ ban đêm';

  @override
  String get compressDynamicRange => 'Nén phạm vi động';

  @override
  String get advancedMpv => 'mpv nâng cao';

  @override
  String get enableCustomMpvConf => 'Bật mpv.conf tùy chỉnh';

  @override
  String get applyMpvConfBeforePlayback =>
      'Áp dụng mpv.conf do người dùng chỉ định trước khi bắt đầu phát lại';

  @override
  String get unsafeAdvancedMpvOptions => 'Tùy chọn mpv nâng cao không an toàn';

  @override
  String get unsafeMpvOptionsDescription =>
      'Cho phép nhiều tùy chọn mpv hơn. Có thể phá vỡ hành vi phát lại.';

  @override
  String get hardwareDecoding => 'Giải mã phần cứng';

  @override
  String get hardwareDecodingSubtitle =>
      'Có thể cải thiện hiệu suất nhưng có thể gây ra sự cố phát lại trên một số thiết bị.';

  @override
  String get nextUpAndQueuing => 'Tiếp theo & Xếp hàng';

  @override
  String get nextUpDisplay => 'Tiếp theo Hiển thị';

  @override
  String get extended => 'Mở rộng';

  @override
  String get minimal => 'Tối thiểu';

  @override
  String get nextUpTimeout => 'Hết thời gian chờ tiếp theo';

  @override
  String secondsValue(int value) {
    return '$value giây';
  }

  @override
  String get mediaQueuing => 'Xếp hàng phương tiện';

  @override
  String get autoQueueNextEpisodes => 'Tự động xếp hàng các tập tiếp theo';

  @override
  String get stillWatchingPrompt => 'Vẫn đang xem Lời nhắc';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Sau các tập $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Tiếp tục & Bỏ qua';

  @override
  String get resumeRewind => 'Tiếp tục tua lại';

  @override
  String get unpauseRewind => 'Bỏ tạm dừng Tua lại';

  @override
  String get fiveSeconds => '5 giây';

  @override
  String get tenSeconds => '10 giây';

  @override
  String get fifteenSeconds => '15 giây';

  @override
  String get thirtySeconds => '30 giây';

  @override
  String get skipBackLength => 'Bỏ qua chiều dài quay lại';

  @override
  String get skipForwardLength => 'Bỏ qua chiều dài chuyển tiếp';

  @override
  String get customMpvConfPath => 'Đường dẫn mpv.conf tùy chỉnh';

  @override
  String get notSetMpvConf =>
      'Chưa được thiết lập. Moonfin sẽ thử mpv.conf mặc định trong thư mục ứng dụng/dữ liệu.';

  @override
  String get selectMpvConf => 'Chọn mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Cài đặt kiểu (kích thước, màu sắc, độ lệch) áp dụng cho phụ đề dựa trên văn bản (SRT, VTT, TTML). Phụ đề ASS/SSA sử dụng kiểu nhúng riêng trừ khi tắt \"ASS/SSA Direct Play\". Không thể thiết kế lại phụ đề bitmap (PGS, DVB, VobSub).';

  @override
  String get defaultSubtitleLanguage => 'Ngôn ngữ phụ đề mặc định';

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
  String get defaultToNoSubtitles => 'Mặc định là Không có phụ đề';

  @override
  String get turnOffSubtitlesByDefault => 'Tắt phụ đề theo mặc định';

  @override
  String get subtitleSize => 'Kích thước phụ đề';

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
  String get textFillColor => 'Màu tô văn bản';

  @override
  String get backgroundColor => 'Màu nền';

  @override
  String get textStrokeColor => 'Màu nét văn bản';

  @override
  String get subtitleCustomization => 'Tùy chỉnh phụ đề';

  @override
  String get subtitleCustomizationDescription => 'Tùy chỉnh giao diện phụ đề';

  @override
  String get subtitleMode => 'Chế độ phụ đề';

  @override
  String get subtitleModeFlagged => 'Theo đánh dấu';

  @override
  String get subtitleModeAlways => 'Luôn luôn';

  @override
  String get subtitleModeForeign => 'Tiếng nước ngoài';

  @override
  String get subtitleModeForced => 'Bắt buộc';

  @override
  String get subtitleModeFlaggedDescription =>
      'Phát các bản được đánh dấu \"default\" hoặc \"forced\" trong siêu dữ liệu của tệp phương tiện.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Tự động tải và hiển thị phụ đề mỗi khi bắt đầu phát video.';

  @override
  String get subtitleModeForeignDescription =>
      'Tự động bật phụ đề nếu bản âm thanh mặc định là tiếng nước ngoài.';

  @override
  String get subtitleModeForcedDescription =>
      'Chỉ tải phụ đề được gắn cờ siêu dữ liệu forced.';

  @override
  String get subtitleModeNoneDescription =>
      'Tắt hoàn toàn việc tự động tải phụ đề.';

  @override
  String get fallbackSubtitleLanguage => 'Ngôn ngữ phụ đề dự phòng';

  @override
  String get subtitleStream => 'Luồng phụ đề';

  @override
  String get subtitlePreviewText => 'Cáo nâu nhanh nhẹn nhảy qua chó lười';

  @override
  String get verticalOffset => 'Bù theo chiều dọc';

  @override
  String get pgsDirectPlay => 'Chơi trực tiếp PGS';

  @override
  String get directPlayPgsSubtitles => 'Phát trực tiếp phụ đề PGS';

  @override
  String get assSsaDirectPlay => 'Chơi trực tiếp ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Phát trực tiếp phụ đề ASS/SSA';

  @override
  String get white => 'Trắng';

  @override
  String get black => 'Đen';

  @override
  String get yellow => 'Màu vàng';

  @override
  String get green => 'Màu xanh lá';

  @override
  String get cyan => 'lục lam';

  @override
  String get red => 'Màu đỏ';

  @override
  String get transparent => 'Minh bạch';

  @override
  String get semiTransparentBlack => 'Màu đen bán trong suốt';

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
  String get global => 'Toàn cầu';

  @override
  String get desktop => 'Máy tính để bàn';

  @override
  String get mobile => 'Điện thoại di động';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Đã tải cài đặt cấu hình $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Không tải được cài đặt hồ sơ $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Đã đồng bộ hóa cài đặt cục bộ với hồ sơ $profile.';
  }

  @override
  String get syncing => 'Đang đồng bộ hóa...';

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
  String get profileSyncHidden => 'Đồng bộ hóa hồ sơ bị ẩn';

  @override
  String get enablePluginSyncDescription =>
      'Bật Đồng bộ hóa plugin máy chủ trong cài đặt Plugin để hiển thị các điều khiển cấu hình tại đây.';

  @override
  String get quality => 'Chất lượng';

  @override
  String get defaultDownloadQuality => 'Chất lượng tải xuống mặc định';

  @override
  String get network => 'Mạng';

  @override
  String get wifiOnlyDownloads => 'Tải xuống chỉ qua Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Hiển thị lượt tải xuống trên máy chủ';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Cho phép quản trị viên máy chủ xem các lượt tải xuống đã chuyển mã của bạn trong bảng điều khiển';

  @override
  String get onlyDownloadOnWifi => 'Chỉ tải xuống khi kết nối với WiFi';

  @override
  String get storage => 'Kho';

  @override
  String get storageUsed => 'Bộ nhớ đã sử dụng';

  @override
  String get manage => 'Quản lý';

  @override
  String get calculating => 'Đang tính...';

  @override
  String get downloadLocation => 'Vị trí tải xuống';

  @override
  String get defaultLabel => 'Mặc định';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Lưu vào thư mục Tải xuống';

  @override
  String get downloadsVisibleToOtherApps =>
      'Tải xuống/Moonfin - hiển thị với các ứng dụng khác';

  @override
  String get dangerZone => 'Vùng nguy hiểm';

  @override
  String get clearAllDownloads => 'Xóa tất cả tải xuống';

  @override
  String get original => 'Nguyên bản';

  @override
  String get changeDownloadLocation => 'Thay đổi vị trí tải xuống';

  @override
  String get changeDownloadLocationDescription =>
      'Các bản tải xuống mới sẽ được lưu vào thư mục đã chọn. Các nội dung tải xuống hiện tại sẽ vẫn ở vị trí hiện tại và có thể được quản lý từ cài đặt Bộ nhớ.';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get cannotWriteToFolder =>
      'Không thể ghi vào thư mục đã chọn. Vui lòng chọn một vị trí khác hoặc cấp quyền lưu trữ.';

  @override
  String get saveToDownloadsFolderQuestion => 'Lưu vào thư mục Tải xuống?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Phương tiện đã tải xuống sẽ được lưu vào Tải xuống/Moonfin trên thiết bị của bạn. Các tệp này sẽ hiển thị với các ứng dụng khác như thư viện hoặc trình phát nhạc của bạn.\n\nCác bản tải xuống hiện tại sẽ vẫn ở vị trí hiện tại của chúng.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Cho phép';

  @override
  String get clearAllDownloadsWarning =>
      'Thao tác này sẽ xóa tất cả phương tiện đã tải xuống và không thể hoàn tác.';

  @override
  String get clearAll => 'Xóa tất cả';

  @override
  String get navigationStyle => 'Kiểu điều hướng';

  @override
  String get topBar => 'Thanh trên cùng';

  @override
  String get leftSidebar => 'Thanh bên trái';

  @override
  String get showShuffleButton => 'Hiển thị nút ngẫu nhiên';

  @override
  String get showGenresButton => 'Nút hiển thị thể loại';

  @override
  String get showFavoritesButton => 'Hiển thị nút yêu thích';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Hiển thị Thư viện trong Thanh công cụ';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Luôn hiển thị nhãn thanh điều hướng';

  @override
  String get showSeerrButton => 'Hiển thị nút Seerr';

  @override
  String get navbarOpacity => 'Độ mờ của thanh điều hướng';

  @override
  String get navbarColor => 'Màu thanh điều hướng';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Xám';

  @override
  String get darkBlue => 'Xanh đậm';

  @override
  String get purple => 'Màu tím';

  @override
  String get teal => 'màu xanh mòng két';

  @override
  String get navy => 'hải quân';

  @override
  String get charcoal => 'Than';

  @override
  String get brown => 'Màu nâu';

  @override
  String get darkRed => 'Màu đỏ sẫm';

  @override
  String get darkGreen => 'Xanh đậm';

  @override
  String get slate => 'Đá phiến';

  @override
  String get indigo => 'màu chàm';

  @override
  String get libraryDisplay => 'Hiển thị thư viện';

  @override
  String get posterLabel => 'Áp phích';

  @override
  String get thumbnailLabel => 'Hình thu nhỏ';

  @override
  String get bannerLabel => 'Ngọn cờ';

  @override
  String get overridePerLibrarySettings => 'Ghi đè cài đặt trên mỗi thư viện';

  @override
  String get applyImageTypeToAllLibraries =>
      'Áp dụng loại hình ảnh cho tất cả các thư viện';

  @override
  String get multiServerLibraries => 'Thư viện nhiều máy chủ';

  @override
  String get showLibrariesFromAllServers =>
      'Hiển thị thư viện từ tất cả các máy chủ được kết nối';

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
  String get libraryStyleClassic => 'Cổ điển';

  @override
  String get libraryStyleModern => 'Hiện đại';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Cổ điển';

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
  String get musicLibraryStyleClassic => 'Cổ điển';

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
  String get groupItemsIntoCollections => 'Nhóm các mục thành bộ sưu tập';

  @override
  String get hideCollectionAssociatedItems =>
      'Ẩn các mục thuộc bộ sưu tập khi duyệt thư viện';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Lưu ý về nhóm thư viện';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Để dùng thiết lập này, hãy đảm bảo các tùy chọn thư viện \"Group movies into collections\" và/hoặc \"Group shows into collections\" đã được bật trong phần cài đặt Hiển thị của thư viện trên máy chủ Jellyfin hoặc Emby của bạn.';

  @override
  String get libraryVisibility => 'Hiển thị thư viện';

  @override
  String get libraryVisibilityDescription =>
      'Chuyển đổi khả năng hiển thị trang chủ cho mỗi thư viện. Khởi động lại Moonfin để các thay đổi có hiệu lực.';

  @override
  String get showInNavigation => 'Hiển thị trong điều hướng';

  @override
  String get showInLatestMedia =>
      'Hiển thị trên phương tiện truyền thông mới nhất';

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
  String get sourceLibraries => 'Thư viện nguồn';

  @override
  String get sourceCollections => 'Bộ sưu tập nguồn';

  @override
  String get excludedGenres => 'Thể loại bị loại trừ';

  @override
  String get selectAll => 'Chọn tất cả';

  @override
  String itemsSelected(int count) {
    return '$count đã chọn';
  }

  @override
  String get mediaBar => 'Thanh truyền thông';

  @override
  String get mediaSources => 'Nguồn truyền thông';

  @override
  String get behavior => 'Hành vi';

  @override
  String get seconds => 'giây';

  @override
  String get mediaBarMode => 'Kiểu thanh phương tiện';

  @override
  String get mediaBarModeDescription =>
      'Chọn giữa Moonfin, MakD hoặc tắt thanh phương tiện';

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
  String get mediaBarModeOff => 'Tắt';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Ngọn cờ';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Bật thanh phương tiện';

  @override
  String get showFeaturedContentSlideshow =>
      'Trình chiếu nội dung nổi bật trên trang chủ';

  @override
  String get contentType => 'Loại nội dung';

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
  String get mediaBarSortDateAddedNewest => 'Ngày thêm (Mới nhất trước)';

  @override
  String get mediaBarSortDateAddedOldest => 'Ngày thêm (Cũ nhất trước)';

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
  String get moviesAndTvShows => 'Phim & Chương trình truyền hình';

  @override
  String get moviesOnly => 'Chỉ phim';

  @override
  String get tvShowsOnly => 'Chỉ chương trình truyền hình';

  @override
  String get itemCount => 'Số lượng vật phẩm';

  @override
  String get noneSelected => 'Không có lựa chọn nào';

  @override
  String get noneExcluded => 'Không loại trừ';

  @override
  String get autoAdvance => 'Tự động nâng cao';

  @override
  String get autoAdvanceSlides => 'Tự động chuyển sang slide tiếp theo';

  @override
  String get autoAdvanceInterval => 'Khoảng thời gian tự động nâng cao';

  @override
  String get trailerPreview => 'Xem trước đoạn giới thiệu';

  @override
  String get autoPlayTrailers =>
      'Tự động phát đoạn giới thiệu trên thanh phương tiện sau 3 giây';

  @override
  String get trailerAudio => 'Âm thanh trailer';

  @override
  String get enableTrailerAudio =>
      'Bật âm thanh cho trailer trong thanh phương tiện';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Xem trước tập';

  @override
  String get mediaPreview => 'Xem trước phương tiện';

  @override
  String get episodePreviewDescription =>
      'Phát bản xem trước nội tuyến dài 30 giây trên các thẻ được tập trung, di chuột hoặc nhấn lâu';

  @override
  String get mediaPreviewDescription =>
      'Phát bản xem trước nội tuyến dài 30 giây trên các thẻ được tập trung, di chuột hoặc nhấn lâu';

  @override
  String get previewAudio => 'Xem trước âm thanh';

  @override
  String get enablePreviewAudio =>
      'Bật âm thanh để xem trước đoạn giới thiệu và tập';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Phương tiện truyền thông mới nhất';

  @override
  String get recentlyReleased => 'Mới phát hành';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Phương tiện của tôi';

  @override
  String get myMediaSmall => 'Phương tiện của tôi (Nhỏ)';

  @override
  String get continueWatching => 'Tiếp tục xem';

  @override
  String get resumeAudio => 'Tiếp tục âm thanh';

  @override
  String get resumeBooks => 'Tiếp tục sách';

  @override
  String get activeRecordings => 'Bản ghi hoạt động';

  @override
  String get playlists => 'Danh sách phát';

  @override
  String get liveTV => 'Truyền hình trực tiếp';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Đặt lại về mặc định';

  @override
  String get homeRowPosterSize => 'Kích thước áp phích hàng đầu';

  @override
  String get configureImageTypeForEachRow =>
      'Định cấu hình loại hình ảnh cho từng hàng chủ được bật';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Hợp nhất Tiếp tục xem và tiếp theo';

  @override
  String get combineBothRows =>
      'Kết hợp cả hai hàng thành một phần nhà duy nhất';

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
  String get fullScreenRows => 'Hàng trang chủ mở rộng';

  @override
  String get fullScreenRowsDescription =>
      'Giới hạn còn 1 hàng trang chủ mỗi màn hình';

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
  String get homeRowsExternalLists => 'Danh sách bên ngoài';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Cài đặt mỗi hàng';

  @override
  String get autoLogin => 'Tự động đăng nhập';

  @override
  String get lastUser => 'Người dùng cuối cùng';

  @override
  String get currentUser => 'Người dùng hiện tại';

  @override
  String get alwaysAuthenticate => 'Luôn xác thực';

  @override
  String get requirePasswordWithToken =>
      'Yêu cầu mật khẩu ngay cả với mã thông báo được lưu trữ';

  @override
  String get confirmExit => 'Xác nhận Thoát';

  @override
  String get showConfirmationBeforeExiting =>
      'Hiển thị xác nhận trước khi thoát';

  @override
  String get blockContentWithRatings => 'Chặn nội dung có xếp hạng sau:';

  @override
  String get noContentRatingsFound =>
      'Chưa có xếp hạng nội dung nào được tìm thấy trên máy chủ này.';

  @override
  String get couldNotLoadServerRatings =>
      'Không thể tải xếp hạng máy chủ. Chỉ hiển thị xếp hạng đã lưu.';

  @override
  String get couldNotRefreshRatings =>
      'Không thể làm mới xếp hạng từ máy chủ. Hiển thị xếp hạng đã lưu.';

  @override
  String get enablePinCode => 'Kích hoạt mã PIN';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'Yêu cầu mã PIN để truy cập tài khoản của bạn';

  @override
  String get changePin => 'Thay đổi mã PIN';

  @override
  String get setNewPinCode => 'Đặt mã PIN mới';

  @override
  String get removePin => 'Xóa mã PIN';

  @override
  String get removePinProtection => 'Loại bỏ bảo vệ mã PIN';

  @override
  String get screensaver => 'Trình bảo vệ màn hình';

  @override
  String get inAppScreensaver => 'Trình bảo vệ màn hình trong ứng dụng';

  @override
  String get enableBuiltInScreensaver =>
      'Kích hoạt trình bảo vệ màn hình tích hợp';

  @override
  String get mode => 'Chế độ';

  @override
  String get libraryArt => 'Thư viện nghệ thuật';

  @override
  String get logo => 'biểu tượng';

  @override
  String get clock => 'Cái đồng hồ';

  @override
  String get timeout => 'Hết giờ';

  @override
  String minutesShort(int minutes) {
    return '$minutes phút';
  }

  @override
  String get dimmingLevel => 'Mức độ mờ';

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
  String get maxAgeRating => 'Xếp hạng độ tuổi tối đa';

  @override
  String get any => 'Bất kì';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Yêu cầu xếp hạng độ tuổi';

  @override
  String get onlyShowRatedContent => 'Chỉ hiển thị nội dung được xếp hạng';

  @override
  String get displayClockDuringScreensaver =>
      'Hiển thị đồng hồ trong khi bảo vệ màn hình';

  @override
  String get clockModeStatic => 'Cố định';

  @override
  String get clockModeBouncing => 'Chuyển động';

  @override
  String get screensaverGeneralSettings => 'Cài đặt chung';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Phông nền';

  @override
  String get screensaverBackdropBlack => 'Đen';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Xung neon';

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
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Nhà phê bình)';

  @override
  String get rottenTomatoesAudience => 'Cà chua thối (Khán giả)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Người dùng)';

  @override
  String get trakt => 'trakt';

  @override
  String get letterboxd => 'Hộp thưd';

  @override
  String get myAnimeList => 'Danh sách Anime của tôi';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Đánh giá cộng đồng';

  @override
  String get ratings => 'Xếp hạng';

  @override
  String get additionalRatings => 'Xếp hạng bổ sung';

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
  String get showMdbListAndTmdbRatings => 'Hiển thị xếp hạng MDBList và TMDB';

  @override
  String get ratingLabels => 'Nhãn xếp hạng';

  @override
  String get showLabelsNextToIcons =>
      'Hiển thị nhãn bên cạnh biểu tượng xếp hạng';

  @override
  String get ratingBadges => 'Huy hiệu xếp hạng';

  @override
  String get showDecorativeBadges =>
      'Hiển thị huy hiệu trang trí phía sau xếp hạng';

  @override
  String get episodeRatings => 'Xếp hạng tập';

  @override
  String get showRatingsOnEpisodes =>
      'Hiển thị xếp hạng trên từng tập riêng lẻ';

  @override
  String get ratingSources => 'Nguồn xếp hạng';

  @override
  String get ratingSourcesDescription =>
      'Bật và sắp xếp lại các nguồn xếp hạng được hiển thị trên toàn bộ ứng dụng';

  @override
  String get pluginDetected => 'Đã phát hiện plugin';

  @override
  String get pluginNotDetected => 'Plugin không được phát hiện';

  @override
  String get pluginNotDetectedDescription =>
      'Plugin máy chủ hiện không được phát hiện. Cài đặt cục bộ vẫn sử dụng các giá trị đã lưu hoặc mặc định tích hợp.';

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
  String get recentRequests => 'Yêu cầu gần đây';

  @override
  String get recentlyAdded => 'Đã thêm gần đây';

  @override
  String get trending => 'Xu hướng';

  @override
  String get popularMovies => 'Phim nổi tiếng';

  @override
  String get movieGenres => 'Thể loại phim';

  @override
  String get upcomingMovies => 'Phim sắp ra mắt';

  @override
  String get studios => 'Phim trường';

  @override
  String get popularSeries => 'Loạt phim nổi tiếng';

  @override
  String get seriesGenres => 'Thể loại phim';

  @override
  String get upcomingSeries => 'Loạt phim sắp tới';

  @override
  String get networks => 'Mạng';

  @override
  String get tags => 'Thẻ';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Hàng khám phá Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Đặt lại các hàng về mặc định';

  @override
  String get enableSeerr => 'Bật Seerr';

  @override
  String get showSeerrInNavigation =>
      'Hiển thị Seerr trong điều hướng (yêu cầu plugin máy chủ)';

  @override
  String get seerrUnavailable =>
      'Không khả dụng vì hỗ trợ plugin máy chủ Seerr bị tắt.';

  @override
  String get nsfwFilter => 'Bộ lọc NSFW';

  @override
  String get hideAdultContent => 'Ẩn nội dung người lớn trong kết quả';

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
  String get seerrNotificationsSection => 'Thông báo';

  @override
  String get seerrNotifyNewRequestsTitle => 'Thông báo yêu cầu mới';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Báo cho tôi khi có người gửi yêu cầu';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Cập nhật yêu cầu';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Đã duyệt, bị từ chối và đã thêm vào thư viện của bạn';

  @override
  String get seerrNotifyIssuesTitle => 'Cập nhật sự cố';

  @override
  String get seerrNotifyIssuesSubtitle => 'Sự cố mới, phản hồi và cách xử lý';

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
  String get notificationsTitle => 'Thông báo';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Thư viện';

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
  String get notificationsRecordings => 'Bản ghi';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Khác';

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
  String get notificationChannelGeneral => 'Chung';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Sự cố';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Bản ghi';

  @override
  String loggedInAs(String username) {
    return 'Đã đăng nhập với tên: $username';
  }

  @override
  String get discoverRows => 'Trang khám phá Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Bật các hàng muốn hiển thị trên trang chính Seerr. Kéo để sắp xếp lại. Thứ tự tùy chỉnh sẽ đồng bộ với Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Bật các hàng muốn hiển thị trên trang chính Seerr. Kéo để sắp xếp lại. Thứ tự tùy chỉnh sẽ đồng bộ với Moonbase.';

  @override
  String get enabled => 'Đã bật';

  @override
  String get hidden => 'Ẩn giấu';

  @override
  String get aboutTitle => 'Về';

  @override
  String versionValue(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get openSourceLicenses => 'Giấy phép nguồn mở';

  @override
  String get sourceCode => 'Mã nguồn';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Kiểm tra cập nhật ngay bây giờ';

  @override
  String get checksLatestDesktopRelease =>
      'Kiểm tra bản phát hành máy tính để bàn mới nhất cho nền tảng này';

  @override
  String get youAreUpToDate => 'Bạn đã được cập nhật.';

  @override
  String get couldNotCheckForUpdates =>
      'Không thể kiểm tra các bản cập nhật ngay bây giờ.';

  @override
  String get noCompatibleUpdate =>
      'Không tìm thấy gói cập nhật tương thích cho nền tảng này.';

  @override
  String get updateChecksNotSupported =>
      'Kiểm tra cập nhật không được hỗ trợ trên nền tảng này.';

  @override
  String get updateNotificationsDisabled => 'Thông báo cập nhật bị tắt.';

  @override
  String get pleaseWaitBeforeChecking => 'Vui lòng đợi trước khi kiểm tra lại.';

  @override
  String get latestUpdateAlreadyShown => 'Cập nhật mới nhất đã được hiển thị.';

  @override
  String get updateAvailable => 'Cập nhật có sẵn.';

  @override
  String updateAvailableVersion(String version) {
    return 'Đã có bản cập nhật: v$version';
  }

  @override
  String get updateNotifications => 'Cập nhật thông báo';

  @override
  String get showWhenUpdatesAvailable => 'Hiển thị khi có bản cập nhật';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Có sẵn';
  }

  @override
  String get readReleaseNotes => 'Đọc ghi chú phát hành';

  @override
  String get downloadingUpdate => 'Đang tải xuống bản cập nhật...';

  @override
  String get updateDownloadFailed =>
      'Tải xuống bản cập nhật không thành công. Vui lòng thử lại.';

  @override
  String get openReleasesPage => 'Mở trang phát hành';

  @override
  String get navigation => 'Điều hướng';

  @override
  String get watchedIndicatorsBackdrops => 'Các chỉ số, phông nền đã xem';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Màu sắc tiêu điểm, chỉ báo đã xem, phông nền';

  @override
  String get navbarStyleToolbarAppearance =>
      'Kiểu thanh điều hướng, các nút trên thanh công cụ, giao diện';

  @override
  String get featuredContentAppearance => 'Nội dung, hình thức nổi bật';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Giới hạn bộ nhớ đệm hình ảnh';

  @override
  String get clearImageCache => 'Xóa bộ nhớ đệm hình ảnh';

  @override
  String get imageCacheCleared => 'Đã xóa bộ nhớ đệm hình ảnh';

  @override
  String get clear => 'Xóa';

  @override
  String get browse => 'Duyệt qua';

  @override
  String get noResults => 'Không có kết quả';

  @override
  String get seerrAvailableStatus => 'Có sẵn';

  @override
  String get seerrRequestedStatus => 'Đã yêu cầu';

  @override
  String get seerrDownloading => 'Đang tải xuống';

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
    return 'Đang tải xuống · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Đang nhập';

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
    return '$count Vật phẩm';
  }

  @override
  String get seerrSettings => 'Cài đặt Seerr';

  @override
  String get requestMore => 'Yêu cầu thêm';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Lời yêu cầu';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Hủy yêu cầu';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Chơi ở Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Được yêu cầu bởi $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Chấp thuận';

  @override
  String get declineAction => 'Sự suy sụp';

  @override
  String get similar => 'Tương tự';

  @override
  String get recommendations => 'Khuyến nghị';

  @override
  String cancelRequestForTitle(String title) {
    return 'Hủy yêu cầu cho \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Hủy các yêu cầu $count cho \"$title\"?';
  }

  @override
  String get keep => 'Giữ';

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
      'Không tìm thấy mục trong thư viện Moonfin của bạn';

  @override
  String get errorSearchingLibrary => 'Lỗi tìm kiếm thư viện';

  @override
  String budgetAmount(String amount) {
    return 'Ngân sách: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Doanh thu: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Yêu cầu $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Gửi yêu cầu';

  @override
  String get allSeasons => 'Tất cả các mùa';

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
  String get advancedOptions => 'Tùy chọn nâng cao';

  @override
  String get noServiceServersConfigured =>
      'Không có máy chủ dịch vụ nào được định cấu hình';

  @override
  String get server => 'Máy chủ';

  @override
  String get qualityProfile => 'Hồ sơ chất lượng';

  @override
  String get rootFolder => 'Thư mục gốc';

  @override
  String get showMore => 'Hiển thị thêm';

  @override
  String get appearances => 'Tác phẩm tham gia';

  @override
  String get crewSection => 'Phi hành đoàn';

  @override
  String get noRequests => 'Không có yêu cầu';

  @override
  String get pendingStatus => 'Chưa giải quyết';

  @override
  String get declinedStatus => 'Bị từ chối';

  @override
  String get partiallyAvailable => 'Có sẵn một phần';

  @override
  String get downloadingStatus => 'Đang tải xuống';

  @override
  String get approvedStatus => 'Tán thành';

  @override
  String get notRequestedStatus => 'Không được yêu cầu';

  @override
  String get blocklistedStatus => 'Bị chặn';

  @override
  String get deletedStatus => 'Đã xóa';

  @override
  String get failedStatus => 'Thất bại';

  @override
  String get processingStatus => 'Đang xử lý';

  @override
  String modifiedByName(String name) {
    return 'Được sửa bởi $name';
  }

  @override
  String get completedStatus => 'Hoàn tất';

  @override
  String get requestErrorDuplicate => 'Tựa đề này đã được yêu cầu';

  @override
  String get requestErrorQuota => 'Đã đạt giới hạn yêu cầu';

  @override
  String get requestErrorBlocklisted => 'Tựa đề này nằm trong danh sách chặn';

  @override
  String get requestErrorNoSeasons => 'Không còn mùa nào để yêu cầu';

  @override
  String get requestErrorPermission => 'Bạn không có quyền gửi yêu cầu này';

  @override
  String get seerrRequestsTitle => 'Yêu cầu';

  @override
  String get seerrIssuesTitle => 'Sự cố';

  @override
  String get sortNewest => 'Mới nhất';

  @override
  String get sortLastModified => 'Sửa gần nhất';

  @override
  String get noIssues => 'Không có sự cố';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Còn $remaining trên $limit lượt yêu cầu phim';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Còn $remaining trên $limit lượt yêu cầu mùa';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Thuộc $name';
  }

  @override
  String get viewCollection => 'Xem bộ sưu tập';

  @override
  String get requestCollection => 'Yêu cầu cả bộ sưu tập';

  @override
  String requestMoviesCount(int count) {
    return 'Yêu cầu $count phim';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Đang yêu cầu $current trên $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Đã yêu cầu $count phim';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Đã yêu cầu $ok trên $total phim';
  }

  @override
  String get reportIssue => 'Báo cáo sự cố';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Âm thanh';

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
  String get whatsWrong => 'Có vấn đề gì?';

  @override
  String get allEpisodes => 'Tất cả các tập';

  @override
  String get episode => 'Tập';

  @override
  String get openStatus => 'Đang mở';

  @override
  String get resolvedStatus => 'Đã xử lý';

  @override
  String get resolveAction => 'Đánh dấu đã xử lý';

  @override
  String get reopenAction => 'Mở lại';

  @override
  String reportedByName(String name) {
    return 'Được báo cáo bởi $name';
  }

  @override
  String commentsCount(int count) {
    return '$count bình luận';
  }

  @override
  String get addComment => 'Thêm bình luận';

  @override
  String get deleteIssueConfirm => 'Xóa sự cố này?';

  @override
  String get submitReport => 'Gửi báo cáo';

  @override
  String get tmdbScore => 'Điểm TMDB';

  @override
  String get releaseDateLabel => 'Ngày phát hành';

  @override
  String get firstAirDateLabel => 'Ngày phát sóng đầu tiên';

  @override
  String get revenueLabel => 'Doanh thu';

  @override
  String get runtimeLabel => 'Thời gian chạy';

  @override
  String get budgetLabel => 'Ngân sách';

  @override
  String get originalLanguageLabel => 'Ngôn ngữ gốc';

  @override
  String get seasonsLabel => 'Mùa';

  @override
  String get episodesLabel => 'tập phim';

  @override
  String get access => 'Truy cập';

  @override
  String get add => 'Thêm';

  @override
  String get address => 'Địa chỉ';

  @override
  String get analytics => 'Phân tích';

  @override
  String get catalog => 'Danh mục';

  @override
  String get content => 'Nội dung';

  @override
  String get copy => 'Sao chép';

  @override
  String get create => 'Tạo nên';

  @override
  String get disable => 'Vô hiệu hóa';

  @override
  String get done => 'Xong';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get encoding => 'Mã hóa';

  @override
  String get error => 'Lỗi';

  @override
  String get forward => 'Tua tới';

  @override
  String get general => 'Chung';

  @override
  String get go => 'Đi';

  @override
  String get install => 'Cài đặt';

  @override
  String get installed => 'Đã cài đặt';

  @override
  String get interval => 'Khoảng thời gian';

  @override
  String get name => 'Tên';

  @override
  String get networking => 'Mạng';

  @override
  String get next => 'Tiếp theo';

  @override
  String get path => 'Con đường';

  @override
  String get paused => 'Đã tạm dừng';

  @override
  String get permissions => 'Quyền';

  @override
  String get processing => 'Xử lý';

  @override
  String get profile => 'Hồ sơ';

  @override
  String get provider => 'nhà cung cấp';

  @override
  String get refresh => 'Làm cho khỏe lại';

  @override
  String get remote => 'Điều khiển từ xa';

  @override
  String get rename => 'Đổi tên';

  @override
  String get revoke => 'Thu hồi';

  @override
  String get role => 'Vai trò';

  @override
  String get root => 'Gốc';

  @override
  String get run => 'Chạy';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get select => 'Lựa chọn';

  @override
  String get send => 'Gửi';

  @override
  String get sessions => 'Phiên';

  @override
  String get set => 'Bộ';

  @override
  String get status => 'Trạng thái';

  @override
  String get stop => 'Dừng';

  @override
  String get streaming => 'Truyền phát';

  @override
  String get time => 'Thời gian';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Gỡ cài đặt';

  @override
  String get up => 'Hướng lên';

  @override
  String get update => 'Cập nhật';

  @override
  String get upload => 'Tải lên';

  @override
  String get unmute => 'Bật tiếng';

  @override
  String get mute => 'Tắt tiếng';

  @override
  String get branding => 'Xây dựng thương hiệu';

  @override
  String get adminDrawerDashboard => 'Trang tổng quan';

  @override
  String get adminDrawerAnalytics => 'Phân tích';

  @override
  String get adminDrawerSettings => 'Cài đặt';

  @override
  String get adminDrawerBranding => 'Xây dựng thương hiệu';

  @override
  String get adminDrawerUsers => 'Người dùng';

  @override
  String get adminDrawerLibraries => 'Thư viện';

  @override
  String get adminDrawerDisplay => 'Hiển thị';

  @override
  String get adminDrawerMetadata => 'Siêu dữ liệu';

  @override
  String get adminDrawerNfo => 'Cài đặt NFO';

  @override
  String get adminDrawerTranscoding => 'Chuyển mã';

  @override
  String get adminDrawerResume => 'Tiếp tục xem';

  @override
  String get adminDrawerStreaming => 'Truyền phát';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Thiết bị';

  @override
  String get adminDrawerActivity => 'Hoạt động';

  @override
  String get adminDrawerNetworking => 'Mạng';

  @override
  String get adminDrawerApiKeys => 'Khóa API';

  @override
  String get adminDrawerBackups => 'Sao lưu';

  @override
  String get adminDrawerLogs => 'Nhật ký';

  @override
  String get adminDrawerScheduledTasks => 'Nhiệm vụ theo lịch trình';

  @override
  String get adminDrawerPlugins => 'Plugin';

  @override
  String get adminDrawerRepositories => 'Kho lưu trữ';

  @override
  String get adminDrawerLiveTv => 'Truyền hình trực tiếp';

  @override
  String get adminExitTooltip => 'Thoát khỏi quản trị viên';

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
  String get adminEmbyConnect => 'Emby Kết nối';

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
  String get adminTranscodingHwaAdvanced => 'Trình độ cao';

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
  String get adminExternalIdTypeBook => 'Sách';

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
  String get adminMetadataFieldArtists => 'Nghệ sĩ';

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
  String get adminMetadataSectionRatings => 'Xếp hạng';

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
  String get adminLiveTvTabRecordings => 'Bản ghi';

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
  String get adminLogLevelNone => 'Không có';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Thất bại';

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
  String get adminLogWatch => 'Xem';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Tổng quan';

  @override
  String get adminGroupLibrary => 'Thư viện';

  @override
  String get adminGroupPlayback => 'Phát lại';

  @override
  String get adminGroupPeople => 'Mọi người';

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
  String get adminDashboardLoadFailed => 'Không tải được trang tổng quan';

  @override
  String get adminMediaOverview => 'Tổng quan về phương tiện truyền thông';

  @override
  String get adminMediaTotalsError =>
      'Không thể tải tổng số phương tiện của máy chủ.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Đọc nhanh về lượng nội dung trên máy chủ này.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Đã có bản cập nhật plugin: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Các plugin yêu cầu khởi động lại: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Nhiệm vụ đã lên lịch không thành công: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Phân phối phương tiện truyền thông';

  @override
  String get analyticsVideoCodecs => 'Codec video';

  @override
  String get analyticsAudioCodecs => 'Bộ giải mã âm thanh';

  @override
  String get analyticsContainers => 'Thùng chứa';

  @override
  String get analyticsTopGenres => 'Thể loại hàng đầu';

  @override
  String get analyticsReleaseYears => 'Năm phát hành';

  @override
  String get analyticsContentRatings => 'Xếp hạng nội dung';

  @override
  String get analyticsRuntimeBuckets => 'Nhóm thời gian chạy';

  @override
  String get analyticsFileFormats => 'Định dạng tệp';

  @override
  String get analyticsNoData => 'Không có sẵn dữ liệu.';

  @override
  String get adminServerInfo => 'Thông tin máy chủ';

  @override
  String get adminRestartPending => 'Đang chờ khởi động lại';

  @override
  String get adminServerPaths => 'Đường dẫn máy chủ';

  @override
  String get adminServerActions => 'Hành động của máy chủ';

  @override
  String get adminRestartServer => 'Khởi động lại máy chủ';

  @override
  String get adminShutdownServer => 'Tắt máy chủ';

  @override
  String get adminLibraryScanStarted => 'Đã bắt đầu quét thư viện';

  @override
  String errorGeneric(String error) {
    return 'Lỗi: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Đang khởi động lại máy chủ';

  @override
  String get adminServerRebootMessage =>
      'Máy chủ đang khởi động lại, vui lòng khởi động lại Moonfin';

  @override
  String get adminActiveSessions => 'Phiên hoạt động';

  @override
  String get adminSessionsLoadFailed => 'Không tải được phiên';

  @override
  String get adminNoActiveSessions => 'Không có phiên hoạt động nào';

  @override
  String get adminRecentActivity => 'Hoạt động gần đây';

  @override
  String get adminNoRecentActivity => 'Không có hoạt động gần đây';

  @override
  String adminCommandFailed(String error) {
    return 'Lệnh không thành công: $error';
  }

  @override
  String get adminSendMessage => 'Gửi tin nhắn';

  @override
  String get adminMessageTextHint => 'Nội dung tin nhắn';

  @override
  String get adminSetVolume => 'Đặt âm lượng';

  @override
  String get sessionPrev => 'Trước đó';

  @override
  String get sessionRewind => 'Tua lại';

  @override
  String get sessionForward => 'Tua tới';

  @override
  String get sessionNext => 'Tiếp theo';

  @override
  String get sessionVolumeDown => 'Tập –';

  @override
  String get sessionVolumeUp => 'tập +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Đang phát';

  @override
  String get volume => 'Âm lượng';

  @override
  String get actions => 'hành động';

  @override
  String get videoCodec => 'Bộ giải mã video';

  @override
  String get audioCodec => 'Bộ giải mã âm thanh';

  @override
  String get hwAccel => 'Tăng tốc CT';

  @override
  String get completion => 'Hoàn thành';

  @override
  String get adminClearDates => 'Xóa ngày';

  @override
  String get adminActivitySeverityAll => 'Mọi mức độ';

  @override
  String get adminActivityDateRange => 'Khoảng thời gian';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Không tải được nhật ký hoạt động: $error';
  }

  @override
  String get adminNoActivityEntries => 'Không có mục hoạt động nào';

  @override
  String get adminEditDeviceName => 'Chỉnh sửa tên thiết bị';

  @override
  String get adminCustomName => 'Tên tùy chỉnh';

  @override
  String get adminDeviceNameUpdated => 'Đã cập nhật tên thiết bị';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Không cập nhật được thiết bị: $error';
  }

  @override
  String get adminDeleteDevice => 'Xóa thiết bị';

  @override
  String get adminDeviceDeleted => 'Đã xóa thiết bị';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Không xóa được thiết bị: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Gỡ thiết bị \"$name\"? Người dùng sẽ phải đăng nhập lại trên thiết bị này.';
  }

  @override
  String get adminDeleteAllDevices => 'Xóa tất cả thiết bị';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Gỡ $count thiết bị? Những người dùng bị ảnh hưởng sẽ phải đăng nhập lại. Thiết bị hiện tại của bạn không bị ảnh hưởng.';
  }

  @override
  String get adminDevicesDeletedAll => 'Đã gỡ thiết bị';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Đã gỡ một số thiết bị; không thể gỡ $count thiết bị.';
  }

  @override
  String get adminDevicesLoadFailed => 'Không tải được thiết bị';

  @override
  String get adminSearchDevices => 'Tìm kiếm thiết bị';

  @override
  String get adminThisDevice => 'Thiết bị này';

  @override
  String get adminEditName => 'Chỉnh sửa tên';

  @override
  String get adminLibrariesLoadFailed => 'Không tải được thư viện';

  @override
  String get adminNoLibraries => 'Không có thư viện nào được định cấu hình';

  @override
  String get adminScanAllLibraries => 'Quét tất cả thư viện';

  @override
  String get adminAddLibrary => 'Thêm thư viện';

  @override
  String adminScanFailed(String error) {
    return 'Không thể bắt đầu quét: $error';
  }

  @override
  String get adminRenameLibrary => 'Đổi tên thư viện';

  @override
  String get adminNewName => 'Tên mới';

  @override
  String adminLibraryRenamed(String name) {
    return 'Thư viện được đổi tên thành \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Không đổi tên được: $error';
  }

  @override
  String get adminDeleteLibrary => 'Xóa thư viện';

  @override
  String adminLibraryDeleted(String name) {
    return 'Đã xóa thư viện \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Không xóa được thư viện: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Không thêm được đường dẫn: $error';
  }

  @override
  String get adminRemovePath => 'Xóa đường dẫn';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Xóa \"$path\" khỏi thư viện này?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Không xóa được đường dẫn: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Không tải được thư viện';

  @override
  String get adminNoMediaPaths =>
      'Không có đường dẫn phương tiện nào được định cấu hình';

  @override
  String get adminAddPath => 'Thêm đường dẫn';

  @override
  String get adminBrowseFilesystem => 'Duyệt hệ thống tập tin máy chủ:';

  @override
  String get adminPreferredMetadataLanguage => 'Ngôn ngữ siêu dữ liệu ưa thích';

  @override
  String get adminMetadataLanguageHint => 'ví dụ. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Mã quốc gia siêu dữ liệu';

  @override
  String get adminMetadataCountryHint => 'ví dụ. Mỹ, Đức, Pháp';

  @override
  String get adminLibraryTabPaths => 'Đường dẫn';

  @override
  String get adminLibraryTabOptions => 'Tùy chọn';

  @override
  String get adminLibraryTabDownloaders => 'Trình tải xuống';

  @override
  String get adminLibMetadataSavers => 'Trình lưu siêu dữ liệu';

  @override
  String get adminLibSubtitleDownloaders => 'Trình tải phụ đề';

  @override
  String get adminLibLyricDownloaders => 'Trình tải lời bài hát';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Trình tải siêu dữ liệu: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Trình lấy hình ảnh: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Máy chủ này không cung cấp trình tải nào cho loại thư viện này.';

  @override
  String get adminLibrarySectionGeneral => 'Chung';

  @override
  String get adminLibrarySectionMetadata => 'Siêu dữ liệu';

  @override
  String get adminLibrarySectionEmbedded => 'Thông tin nhúng';

  @override
  String get adminLibrarySectionSubtitles => 'Phụ đề';

  @override
  String get adminLibrarySectionImages => 'Hình ảnh';

  @override
  String get adminLibrarySectionSeries => 'Phim bộ';

  @override
  String get adminLibrarySectionMusic => 'Nhạc';

  @override
  String get adminLibrarySectionMovies => 'Phim';

  @override
  String get adminLibRealtimeMonitor => 'Bật giám sát theo thời gian thực';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Phát hiện thay đổi của tệp và tự động xử lý.';

  @override
  String get adminLibEnablePhotos => 'Hiển thị ảnh';

  @override
  String get adminLibSaveLocalMetadata => 'Lưu ảnh bìa vào thư mục phương tiện';

  @override
  String get adminLibRefreshInterval => 'Tự động làm mới siêu dữ liệu';

  @override
  String get adminLibRefreshNever => 'Không bao giờ';

  @override
  String get adminLibDefault => 'Mặc định';

  @override
  String get adminLibDisplayTitle => 'Hiển thị';

  @override
  String get adminLibDisplaySection => 'Hiển thị thư viện';

  @override
  String get adminLibFolderView =>
      'Hiển thị dạng thư mục để xem các thư mục phương tiện thuần túy';

  @override
  String get adminLibSpecialsInSeasons =>
      'Hiển thị tập đặc biệt trong mùa mà chúng được phát sóng';

  @override
  String get adminLibGroupMovies => 'Nhóm phim lẻ thành bộ sưu tập';

  @override
  String get adminLibGroupShows => 'Nhóm phim bộ thành bộ sưu tập';

  @override
  String get adminLibExternalSuggestions =>
      'Hiển thị nội dung bên ngoài trong phần gợi ý';

  @override
  String get adminLibDateAddedSection => 'Cách xác định ngày thêm';

  @override
  String get adminLibDateAddedLabel => 'Lấy ngày thêm từ';

  @override
  String get adminLibDateAddedImport => 'Ngày quét vào thư viện';

  @override
  String get adminLibDateAddedFile => 'Ngày tệp được tạo';

  @override
  String get adminLibMetadataTitle => 'Siêu dữ liệu và hình ảnh';

  @override
  String get adminLibMetadataLangSection => 'Ngôn ngữ siêu dữ liệu ưu tiên';

  @override
  String get adminLibChaptersSection => 'Chương';

  @override
  String get adminLibDummyChapterDuration => 'Thời lượng chương giả (giây)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Độ dài của các chương được tạo cho nội dung không có chương. Đặt 0 để tắt.';

  @override
  String get adminLibChapterImageResolution => 'Độ phân giải ảnh chương';

  @override
  String get adminLibNfoTitle => 'Cài đặt NFO';

  @override
  String get adminLibNfoHelp =>
      'Siêu dữ liệu NFO tương thích với Kodi và các ứng dụng tương tự. Các thiết lập này áp dụng cho mọi thư viện có lưu siêu dữ liệu NFO.';

  @override
  String get adminLibKodiUser =>
      'Người dùng được lưu dữ liệu xem trong tệp NFO';

  @override
  String get adminLibSaveImagePaths => 'Lưu đường dẫn hình ảnh trong tệp NFO';

  @override
  String get adminLibPathSubstitution =>
      'Bật thay thế đường dẫn cho đường dẫn hình ảnh NFO';

  @override
  String get adminLibExtraThumbs =>
      'Sao chép ảnh extrafanart vào thư mục extrathumbs';

  @override
  String get adminLibNone => 'Không có';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ngày';
  }

  @override
  String get adminLibEmbeddedTitles => 'Dùng tựa đề nhúng trong tệp';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Dùng tựa đề nhúng cho nội dung thêm';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Dùng thông tin tập nhúng trong tệp';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Cho phép phụ đề nhúng';

  @override
  String get adminLibEmbeddedAllowAll => 'Cho phép tất cả';

  @override
  String get adminLibEmbeddedAllowText => 'Chỉ dạng văn bản';

  @override
  String get adminLibEmbeddedAllowImage => 'Chỉ dạng hình ảnh';

  @override
  String get adminLibEmbeddedAllowNone => 'Không có';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Bỏ qua tải xuống nếu đã có phụ đề nhúng';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Bỏ qua tải xuống nếu bản âm thanh trùng với ngôn ngữ tải xuống';

  @override
  String get adminLibRequirePerfectMatch => 'Yêu cầu phụ đề khớp hoàn toàn';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Lưu phụ đề vào thư mục phương tiện';

  @override
  String get adminLibChapterImageExtraction => 'Trích xuất ảnh chương';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Trích xuất ảnh chương trong lúc quét thư viện';

  @override
  String get adminLibTrickplayExtraction => 'Bật trích xuất ảnh Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Trích xuất ảnh Trickplay trong lúc quét thư viện';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Lưu ảnh Trickplay vào thư mục phương tiện';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Tự động gộp các phim bộ nằm rải rác ở nhiều thư mục';

  @override
  String get adminLibSeasonZeroName => 'Tên hiển thị của mùa 0';

  @override
  String get adminLibLufsScan => 'Bật quét LUFS để chuẩn hóa âm lượng';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Ưu tiên thẻ nghệ sĩ không chuẩn';

  @override
  String get adminLibAutoAddToCollection => 'Tự động thêm phim vào bộ sưu tập';

  @override
  String get adminLibraryNameRequired => 'Tên thư viện là bắt buộc';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Không tạo được thư viện: $error';
  }

  @override
  String get adminLibraryName => 'Tên thư viện';

  @override
  String get adminSelectedPaths => 'Đường dẫn đã chọn:';

  @override
  String get adminCreateLibrary => 'Tạo thư viện';

  @override
  String get paths => 'Đường dẫn:';

  @override
  String get adminDisableUser => 'Vô hiệu hóa người dùng';

  @override
  String get adminEnableUser => 'Kích hoạt người dùng';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Tắt $name? Họ sẽ không thể đăng nhập.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Bật $name? Họ sẽ có thể đăng nhập lại.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Người dùng \"$name\" đã bị vô hiệu hóa';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Người dùng \"$name\" đã bật';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Không cập nhật được chính sách người dùng: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Không tải được người dùng';

  @override
  String get adminSearchUsers => 'Tìm kiếm người dùng';

  @override
  String get adminEditUser => 'Chỉnh sửa người dùng';

  @override
  String get adminAddUser => 'Thêm người dùng';

  @override
  String adminUserCreateFailed(String error) {
    return 'Không tạo được người dùng: $error';
  }

  @override
  String get adminCreateUser => 'Tạo người dùng';

  @override
  String get adminPasswordOptional => 'Mật khẩu (tùy chọn)';

  @override
  String get adminUsernameRequired => 'Tên người dùng không thể trống';

  @override
  String adminSaveFailed(String error) {
    return 'Không lưu được: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Mật khẩu không khớp';

  @override
  String adminFailed(String error) {
    return 'Không thành công: $error';
  }

  @override
  String get adminUserLoadFailed => 'Không thể tải người dùng';

  @override
  String get adminDeleteUser => 'Xóa người dùng';

  @override
  String get admin => 'Quản trị viên';

  @override
  String get adminFullAccessWarning =>
      'Quản trị viên có toàn quyền truy cập vào máy chủ. Cấp một cách thận trọng.';

  @override
  String get administrator => 'Quản trị viên';

  @override
  String get adminHiddenUser => 'Người dùng ẩn';

  @override
  String get adminAllowMediaPlayback => 'Cho phép phát lại phương tiện';

  @override
  String get adminAllowAudioTranscoding => 'Cho phép chuyển mã âm thanh';

  @override
  String get adminAllowVideoTranscoding => 'Cho phép chuyển mã video';

  @override
  String get adminAllowRemuxing => 'Cho phép làm lại';

  @override
  String get adminForceRemoteTranscoding => 'Buộc chuyển mã nguồn từ xa';

  @override
  String get adminAllowContentDownloading => 'Cho phép tải xuống nội dung';

  @override
  String get adminAllowPublicSharing => 'Cho phép chia sẻ công khai';

  @override
  String get adminAllowRemoteControl =>
      'Cho phép điều khiển từ xa của người dùng khác';

  @override
  String get adminAllowSharedDeviceControl =>
      'Cho phép điều khiển thiết bị dùng chung';

  @override
  String get adminAllowRemoteAccess => 'Cho phép truy cập từ xa';

  @override
  String get adminLeaveEmptyNoLimit => 'Để trống không giới hạn';

  @override
  String get adminMaxActiveSessions => 'Phiên hoạt động tối đa';

  @override
  String get adminAllowLiveTvAccess =>
      'Cho phép truy cập Truyền hình trực tiếp';

  @override
  String get adminAllowLiveTvManagement =>
      'Cho phép quản lý truyền hình trực tiếp';

  @override
  String get adminAllowCollectionManagement => 'Cho phép quản lý bộ sưu tập';

  @override
  String get adminAllowSubtitleManagement => 'Cho phép quản lý phụ đề';

  @override
  String get adminAllowLyricManagement => 'Cho phép quản lý lời bài hát';

  @override
  String get adminEnableAllLibraryAccess =>
      'Cho phép truy cập vào tất cả các thư viện';

  @override
  String get adminChangePassword => 'Thay đổi mật khẩu';

  @override
  String get adminNewPassword => 'Mật khẩu mới';

  @override
  String get adminConfirmPassword => 'Xác nhận mật khẩu';

  @override
  String get adminSetPassword => 'Đặt mật khẩu';

  @override
  String get adminResetPassword => 'Đặt lại mật khẩu';

  @override
  String get adminPasswordReset => 'Đặt lại mật khẩu';

  @override
  String get adminPasswordUpdated => 'Đã cập nhật mật khẩu';

  @override
  String get adminUserSettings => 'Cài đặt người dùng';

  @override
  String get adminLibraryAccess => 'Truy cập thư viện';

  @override
  String get adminEnableAllDevices =>
      'Cho phép truy cập vào tất cả các thiết bị';

  @override
  String get adminEnableAllChannels => 'Cho phép truy cập vào tất cả các kênh';

  @override
  String get adminParentalControl => 'Kiểm soát của phụ huynh';

  @override
  String get adminMaxParentalRating => 'Xếp hạng độ tuổi tối đa được phép';

  @override
  String get adminMaxParentalRatingHint =>
      'Nội dung có xếp hạng cao hơn sẽ bị ẩn với người dùng này.';

  @override
  String get adminParentalRatingNone => 'Không có';

  @override
  String get adminBlockUnratedItems =>
      'Chặn các mục không có hoặc có thông tin xếp hạng không xác định';

  @override
  String get adminUnratedBook => 'Sách';

  @override
  String get adminUnratedChannelContent => 'Kênh';

  @override
  String get adminUnratedLiveTvChannel => 'TV trực tiếp';

  @override
  String get adminUnratedMovie => 'Phim';

  @override
  String get adminUnratedMusic => 'Nhạc';

  @override
  String get adminUnratedTrailer => 'Trailer';

  @override
  String get adminUnratedSeries => 'Phim bộ';

  @override
  String get adminAccessSchedules => 'Lịch truy cập';

  @override
  String get adminAccessSchedulesHint =>
      'Chỉ cho phép truy cập trong các khung giờ bên dưới. Nếu không đặt lịch, người dùng được truy cập cả ngày.';

  @override
  String get adminAddSchedule => 'Thêm lịch';

  @override
  String get adminScheduleDay => 'Ngày';

  @override
  String get adminScheduleStart => 'Bắt đầu';

  @override
  String get adminScheduleEnd => 'Kết thúc';

  @override
  String get adminDayEveryday => 'Mỗi ngày';

  @override
  String get adminDayWeekday => 'Ngày trong tuần';

  @override
  String get adminDayWeekend => 'Cuối tuần';

  @override
  String get adminDaySunday => 'Chủ Nhật';

  @override
  String get adminDayMonday => 'Thứ Hai';

  @override
  String get adminDayTuesday => 'Thứ Ba';

  @override
  String get adminDayWednesday => 'Thứ Tư';

  @override
  String get adminDayThursday => 'Thứ Năm';

  @override
  String get adminDayFriday => 'Thứ Sáu';

  @override
  String get adminDaySaturday => 'Thứ Bảy';

  @override
  String get adminAllowedTags => 'Thẻ được phép';

  @override
  String get adminAllowedTagsHint =>
      'Chỉ hiển thị nội dung có các thẻ này. Để trống để cho phép tất cả.';

  @override
  String get adminBlockedTags => 'Thẻ bị chặn';

  @override
  String get adminBlockedTagsHint =>
      'Nội dung có các thẻ này sẽ bị ẩn với người dùng này.';

  @override
  String get adminAddTag => 'Thêm thẻ';

  @override
  String get adminAuthProvider => 'Nhà cung cấp xác thực';

  @override
  String get adminPasswordResetProvider => 'Nhà cung cấp đặt lại mật khẩu';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Số lần đăng nhập thất bại tối đa trước khi khóa';

  @override
  String get adminLoginAttemptsHint =>
      'Đặt 0 để dùng mặc định, hoặc -1 để tắt tính năng khóa.';

  @override
  String get adminSyncPlayAccess => 'Quyền truy cập SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'Cho phép tạo và tham gia nhóm';

  @override
  String get adminSyncPlayJoin => 'Cho phép tham gia nhóm';

  @override
  String get adminSyncPlayNone => 'Không có quyền truy cập';

  @override
  String get adminContentDeletionFolders => 'Cho phép xóa nội dung từ';

  @override
  String get adminResetPasswordWarning =>
      'Điều này sẽ loại bỏ mật khẩu. Người dùng sẽ có thể đăng nhập mà không cần mật khẩu.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Máy chủ trả về HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Bạn có chắc chắn muốn xóa $name không?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Đã xóa người dùng \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Không xóa được người dùng: $error';
  }

  @override
  String get adminCreateApiKey => 'Tạo khóa API';

  @override
  String get adminAppName => 'Tên ứng dụng';

  @override
  String get adminApiKeyCreated => 'Đã tạo khóa API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Khóa được tạo thành công. Máy chủ không trả lại mã thông báo. Kiểm tra khóa API máy chủ.';

  @override
  String get adminKeyCopied => 'Đã sao chép khóa vào bảng nhớ tạm';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Không tạo được khóa: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Mã thông báo khóa bị thiếu trong phản hồi của máy chủ';

  @override
  String get adminRevokeApiKey => 'Thu hồi khóa API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Thu hồi khóa cho $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Khóa API đã bị thu hồi';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Không thu hồi được khóa: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Không tải được khóa API';

  @override
  String get adminApiKeysTitle => 'Khóa API';

  @override
  String get adminCreateKey => 'Tạo khóa';

  @override
  String get adminNoApiKeys => 'Không tìm thấy khóa API nào';

  @override
  String get adminUnknownApp => 'Ứng dụng không xác định';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Mã thông báo: $token\\nĐã tạo: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Tạo bản sao lưu';

  @override
  String get adminBackupDatabase => 'Cơ sở dữ liệu';

  @override
  String get adminBackupDatabaseAlways => 'Luôn được bao gồm';

  @override
  String get adminBackupMetadata => 'Siêu dữ liệu';

  @override
  String get adminBackupSubtitles => 'Phụ đề';

  @override
  String get adminBackupTrickplay => 'Ảnh Trickplay';

  @override
  String get adminCreatingBackup => 'Đang tạo bản sao lưu...';

  @override
  String get adminBackupCreated => 'Sao lưu được tạo thành công';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Không tạo được bản sao lưu: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Đường dẫn sao lưu bị thiếu trong phản hồi của máy chủ';

  @override
  String adminBackupManifest(String name) {
    return 'Bản kê khai: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Không tải được bảng kê khai: $error';
  }

  @override
  String get adminConfirmRestore => 'Xác nhận Khôi phục';

  @override
  String get adminRestoringBackup => 'Đang khôi phục bản sao lưu...';

  @override
  String adminRestoreFailed(String error) {
    return 'Không khôi phục được bản sao lưu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Không tải được bản sao lưu';

  @override
  String get adminCreateBackup => 'Tạo bản sao lưu';

  @override
  String get adminNoBackups => 'Không tìm thấy bản sao lưu nào';

  @override
  String get adminViewDetails => 'Xem chi tiết';

  @override
  String get restore => 'Khôi phục';

  @override
  String get adminLogsLoadFailed => 'Không tải được nhật ký máy chủ';

  @override
  String get adminNoLogFiles => 'Không tìm thấy tệp nhật ký nào';

  @override
  String get adminLogCopied => 'Đã sao chép nhật ký vào bảng nhớ tạm';

  @override
  String get adminSaveLogFile => 'Lưu tệp nhật ký';

  @override
  String adminSavedTo(String path) {
    return 'Đã lưu vào $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Không lưu được tệp: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Không tải được $fileName';
  }

  @override
  String get adminSearchInLog => 'Tìm kiếm trong nhật ký';

  @override
  String get adminNoMatchingLines => 'Không có dòng phù hợp';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Không tải được tác vụ: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Không tìm thấy nhiệm vụ đã lên lịch nào';

  @override
  String get adminNoTasksMatchFilter =>
      'Không có nhiệm vụ nào phù hợp với bộ lọc hiện tại';

  @override
  String adminTaskStartFailed(String error) {
    return 'Không thể bắt đầu tác vụ: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Không dừng được tác vụ: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Không tải được tác vụ: $error';
  }

  @override
  String get adminRunNow => 'Chạy ngay';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Không xóa được trình kích hoạt: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Không thêm được trình kích hoạt: $error';
  }

  @override
  String get adminLastExecution => 'Thực thi lần cuối';

  @override
  String get adminTriggers => 'Trình kích hoạt';

  @override
  String get adminAddTrigger => 'Thêm trình kích hoạt';

  @override
  String get adminNoTriggers =>
      'Không có trình kích hoạt nào được định cấu hình';

  @override
  String get adminTriggerType => 'Loại kích hoạt';

  @override
  String get adminNoLimit => 'Không giới hạn';

  @override
  String adminHours(String hours) {
    return '$hours giờ';
  }

  @override
  String get adminDayOfWeek => 'Ngày trong tuần';

  @override
  String get adminSearchPlugins => 'Tìm kiếm plugin...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Không chuyển đổi được plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Gỡ cài đặt plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Bạn có chắc chắn muốn gỡ cài đặt \"$name\" không?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Không thể gỡ cài đặt plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Không cài đặt được gói: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Không cài đặt được bản cập nhật: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Không tải được plugin: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Không có plugin nào phù hợp với tìm kiếm của bạn';

  @override
  String get adminNoPluginsInstalled => 'Không có plugin nào được cài đặt';

  @override
  String adminInstallUpdate(String version) {
    return 'Cài đặt bản cập nhật (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Không tải được danh mục: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Không có gói nào phù hợp với tìm kiếm của bạn';

  @override
  String get adminNoPackagesAvailable => 'Không có gói nào có sẵn';

  @override
  String get adminExperimentalIntegration => 'Tích hợp thử nghiệm';

  @override
  String get adminExperimentalWarning =>
      'Tích hợp cài đặt plugin vẫn đang thử nghiệm. Một số trang cài đặt có thể không hiển thị chính xác.';

  @override
  String get continueAction => 'Tiếp tục';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" sẽ bị xóa sau khi khởi động lại máy chủ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Không thể gỡ cài đặt: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Đang cập nhật \"$name\" thành v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Không tải được plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Không tìm thấy plugin';

  @override
  String adminPluginVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get adminEnablePlugin => 'Kích hoạt plugin';

  @override
  String get adminPluginSettingsPage => 'Trang cài đặt plugin';

  @override
  String get adminRevisionHistory => 'Lịch sử sửa đổi';

  @override
  String get adminNoChangelog => 'Không có nhật ký thay đổi.';

  @override
  String get adminRemoveRepository => 'Xóa kho lưu trữ';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Bạn có chắc chắn muốn xóa \"$name\" không?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Không lưu được kho lưu trữ: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Không thể tải kho lưu trữ: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ví dụ. Jellyfin Ổn định';

  @override
  String get adminRepositoryUrl => 'URL kho lưu trữ';

  @override
  String get adminAddEntry => 'Thêm mục';

  @override
  String get adminInvalidUrl => 'URL không hợp lệ';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Không thể tải cài đặt plugin: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Không thể mở $uri';
  }

  @override
  String get adminOpenInBrowser => 'Mở trong trình duyệt';

  @override
  String get adminOpenExternally => 'Mở bên ngoài';

  @override
  String get adminGeneralSettings => 'Cài đặt chung';

  @override
  String get adminServerName => 'Tên máy chủ';

  @override
  String get adminPreferredMetadataCountry => 'Quốc gia siêu dữ liệu ưa thích';

  @override
  String get adminCachePath => 'Đường dẫn bộ đệm';

  @override
  String get adminMetadataPath => 'Đường dẫn siêu dữ liệu';

  @override
  String get adminLibraryScanConcurrency => 'Quét thư viện đồng thời';

  @override
  String get adminParallelImageEncodingLimit =>
      'Giới hạn mã hóa hình ảnh song song';

  @override
  String get adminSlowResponseThreshold => 'Ngưỡng phản hồi chậm (ms)';

  @override
  String get adminBrandingLoadFailed => 'Không tải được cài đặt nhãn hiệu';

  @override
  String get adminLoginDisclaimer => 'Tuyên bố từ chối trách nhiệm đăng nhập';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML hiển thị bên dưới biểu mẫu đăng nhập';

  @override
  String get adminCustomCss => 'CSS tùy chỉnh';

  @override
  String get adminCustomCssHint =>
      'CSS tùy chỉnh được áp dụng cho giao diện web';

  @override
  String get adminEnableSplashScreen => 'Bật màn hình giật gân';

  @override
  String get adminStreamingLoadFailed =>
      'Không tải được cài đặt phát trực tuyến';

  @override
  String get adminStreamingDescription =>
      'Đặt giới hạn tốc độ bit phát trực tuyến toàn cầu cho các kết nối từ xa.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Giới hạn tốc độ bit của máy khách từ xa (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Để trống hoặc 0 là không giới hạn';

  @override
  String get adminPlaybackLoadFailed => 'Không tải được cài đặt phát lại';

  @override
  String get adminHardwareAcceleration => 'Tăng tốc phần cứng';

  @override
  String get adminVaapiDevice => 'Thiết bị VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Kích hoạt mã hóa phần cứng';

  @override
  String get adminEnableHardwareDecoding => 'Bật giải mã phần cứng cho:';

  @override
  String get adminEncodingThreads => 'Chủ đề mã hóa';

  @override
  String get adminAutomatic => '0 = tự động';

  @override
  String get adminTranscodingTempPath => 'Chuyển mã đường dẫn tạm thời';

  @override
  String get adminEnableFallbackFont => 'Bật phông chữ dự phòng';

  @override
  String get adminFallbackFontPath => 'Đường dẫn phông chữ dự phòng';

  @override
  String get adminAllowSegmentDeletion => 'Cho phép xóa phân đoạn';

  @override
  String get adminSegmentKeepSeconds => 'Giữ phân đoạn (giây)';

  @override
  String get adminThrottleBuffering => 'Bộ đệm ga';

  @override
  String get adminTrickplayLoadFailed => 'Không tải được cài đặt Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Kích hoạt tính năng tăng tốc phần cứng';

  @override
  String get adminEnableKeyFrameExtraction => 'Chỉ bật trích xuất khung chính';

  @override
  String get adminKeyFrameSubtitle => 'Nhanh hơn nhưng độ chính xác thấp hơn';

  @override
  String get adminScanBehavior => 'Hành vi quét';

  @override
  String get adminProcessPriority => 'Ưu tiên quy trình';

  @override
  String get adminImageSettings => 'Cài đặt hình ảnh';

  @override
  String get adminIntervalMs => 'Khoảng thời gian (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Tần suất chụp khung hình';

  @override
  String get adminWidthResolutions => 'Độ phân giải chiều rộng';

  @override
  String get adminTileWidth => 'Chiều rộng gạch';

  @override
  String get adminTileHeight => 'Chiều cao gạch';

  @override
  String get adminQualitySubtitle =>
      'Giá trị thấp hơn = chất lượng tốt hơn, tệp lớn hơn';

  @override
  String get adminProcessThreads => 'Xử lý chủ đề';

  @override
  String get adminResumeLoadFailed => 'Không tải được cài đặt sơ yếu lý lịch';

  @override
  String get adminResumeDescription =>
      'Định cấu hình khi nào nội dung sẽ được đánh dấu là đã phát một phần hoặc đã phát toàn bộ.';

  @override
  String get adminMinResumePercentage => 'Tỷ lệ sơ yếu lý lịch tối thiểu';

  @override
  String get adminMinResumeSubtitle =>
      'Nội dung phải được phát vượt quá tỷ lệ phần trăm này để lưu tiến trình';

  @override
  String get adminMaxResumePercentage => 'Tỷ lệ tiếp tục tối đa';

  @override
  String get adminMaxResumeSubtitle =>
      'Nội dung được coi là phát đầy đủ sau tỷ lệ phần trăm này';

  @override
  String get adminMinResumeDuration => 'Thời lượng tiếp tục tối thiểu (giây)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Các mục ngắn hơn thế này không thể tiếp tục được';

  @override
  String get adminMinAudiobookResume => 'Tỷ lệ tiếp tục sách nói tối thiểu';

  @override
  String get adminMaxAudiobookResume => 'Tỷ lệ tiếp tục sách nói tối đa';

  @override
  String get adminNetworkingLoadFailed => 'Không tải được cài đặt mạng';

  @override
  String get adminNetworkingWarning =>
      'Những thay đổi đối với cài đặt mạng có thể yêu cầu khởi động lại máy chủ.';

  @override
  String get adminEnableRemoteAccess => 'Cho phép truy cập từ xa';

  @override
  String get ports => 'Cổng';

  @override
  String get adminHttpPort => 'Cổng HTTP';

  @override
  String get adminHttpsPort => 'Cổng HTTPS';

  @override
  String get adminPublicHttpsPort => 'Cổng HTTPS công cộng';

  @override
  String get adminBaseUrl => 'URL cơ sở';

  @override
  String get adminBaseUrlHint => 'ví dụ: /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Kích hoạt HTTPS';

  @override
  String get adminLocalNetwork => 'Mạng cục bộ';

  @override
  String get adminLocalNetworkAddresses => 'Địa chỉ mạng cục bộ';

  @override
  String get adminKnownProxies => 'Proxy đã biết';

  @override
  String get adminRemoteIpFilter => 'Bộ lọc IP từ xa';

  @override
  String get adminRemoteIpFilterEntries => 'Bộ lọc IP từ xa';

  @override
  String get adminCertificatePath => 'Đường dẫn chứng chỉ';

  @override
  String get whitelist => 'Danh sách trắng';

  @override
  String get blacklist => 'Danh sách đen';

  @override
  String get notSet => 'Chưa đặt';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Không tải được siêu dữ liệu: $error';
  }

  @override
  String get adminRefreshMetadata => 'Làm mới siêu dữ liệu';

  @override
  String get recursive => 'đệ quy';

  @override
  String get adminReplaceAllMetadata => 'Thay thế tất cả siêu dữ liệu';

  @override
  String get adminMetadataRefreshRequested => 'Đã yêu cầu làm mới siêu dữ liệu';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Không làm mới được siêu dữ liệu: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Không tìm thấy kết quả phù hợp từ xa';

  @override
  String get adminRemoteResults => 'Kết quả từ xa';

  @override
  String get adminRemoteMetadataApplied => 'Đã áp dụng siêu dữ liệu từ xa';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Tìm kiếm từ xa không thành công: $error';
  }

  @override
  String get adminUpdateContentType => 'Cập nhật loại nội dung';

  @override
  String get adminContentType => 'Loại nội dung';

  @override
  String get adminContentTypeUpdated => 'Đã cập nhật loại nội dung';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Không thể cập nhật loại nội dung: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Không tải được trình chỉnh sửa siêu dữ liệu';

  @override
  String get adminNoPeopleEntries => 'Không có mục nhập người';

  @override
  String get adminNoExternalIds => 'Không có ID bên ngoài nào';

  @override
  String adminImageUpdated(String imageType) {
    return 'Đã cập nhật hình ảnh $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Không tải được hình ảnh: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Định dạng hình ảnh không được hỗ trợ';

  @override
  String get adminImageReadFailed => 'Không thể đọc được hình ảnh đã chọn';

  @override
  String adminImageUploaded(String imageType) {
    return 'Đã tải lên hình ảnh $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Không thể tải hình ảnh lên: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Xóa hình ảnh $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType đã xóa hình ảnh';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Không xóa được hình ảnh: $error';
  }

  @override
  String get adminAllProviders => 'Tất cả các nhà cung cấp';

  @override
  String get adminNoRemoteImages => 'Không tìm thấy hình ảnh từ xa';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Phát hiện bộ điều chỉnh không thành công: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Bộ thu M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Tệp hoặc URL';

  @override
  String get adminTunerIpAddress => 'Địa chỉ IP của bộ thu';

  @override
  String get adminTunerFriendlyName => 'Tên thân thiện';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Giới hạn kết nối đồng thời';

  @override
  String get adminTunerCountHelp =>
      'Số luồng tối đa mà bộ thu cho phép cùng lúc. Đặt 0 để không giới hạn.';

  @override
  String get adminTunerFallbackBitrate => 'Tốc độ bit truyền tối đa dự phòng';

  @override
  String get adminTunerImportFavoritesOnly => 'Chỉ nhập các kênh yêu thích';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Cho phép chuyển mã bằng phần cứng';

  @override
  String get adminTunerAllowFmp4 => 'Cho phép vùng chứa chuyển mã fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Cho phép chia sẻ luồng';

  @override
  String get adminTunerEnableStreamLooping => 'Bật lặp luồng';

  @override
  String get adminTunerIgnoreDts => 'Bỏ qua DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Đọc đầu vào theo tốc độ khung hình gốc';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Tệp hoặc URL';

  @override
  String get adminXmltvMoviePrefix => 'Tiền tố phim';

  @override
  String get adminXmltvMovieCategories => 'Danh mục phim';

  @override
  String get adminXmltvCategoriesHelp =>
      'Phân tách nhiều danh mục bằng dấu gạch đứng (|).';

  @override
  String get adminXmltvKidsCategories => 'Danh mục thiếu nhi';

  @override
  String get adminXmltvNewsCategories => 'Danh mục tin tức';

  @override
  String get adminXmltvSportsCategories => 'Danh mục thể thao';

  @override
  String get adminSdUsername => 'Tên người dùng';

  @override
  String get adminSdPassword => 'Mật khẩu';

  @override
  String get adminSdCountry => 'Quốc gia';

  @override
  String get adminSdCountrySelect => 'Chọn quốc gia';

  @override
  String get adminSdPostalCode => 'Mã bưu chính';

  @override
  String get adminEnableAllTuners => 'Bật tất cả bộ thu';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Không xóa được bộ dò sóng: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Không xóa được nhà cung cấp: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Đường dẫn ghi sê-ri';

  @override
  String get adminMovieRecordingPath => 'Đường dẫn ghi phim';

  @override
  String get adminGuideDaysAuto => 'Tự động';

  @override
  String get adminRecordingPostProcessor => 'Đường dẫn ứng dụng hậu xử lý';

  @override
  String get adminRecordingPostProcessorArgs => 'Tham số của trình hậu xử lý';

  @override
  String get adminSaveRecordingNfo => 'Lưu siêu dữ liệu NFO của bản ghi';

  @override
  String get adminSaveRecordingImages => 'Lưu hình ảnh của bản ghi';

  @override
  String get adminLiveTvSectionPaths => 'Đường dẫn ghi hình';

  @override
  String get adminLiveTvSectionPostProcessing => 'Hậu xử lý';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Không lưu được cài đặt: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Không tải được quản trị Truyền hình trực tiếp';

  @override
  String get adminTunerDevices => 'Thiết bị bắt sóng';

  @override
  String get adminNoTunerHosts =>
      'Không có máy chủ điều chỉnh nào được định cấu hình';

  @override
  String get adminGuideProviders => 'Nhà cung cấp hướng dẫn';

  @override
  String get adminGuideRefreshStarted =>
      'Đã bắt đầu làm mới dữ liệu lịch phát sóng';

  @override
  String get adminGuideRefreshUnavailable =>
      'Tác vụ làm mới lịch phát sóng không khả dụng trên máy chủ này.';

  @override
  String get adminNoListingProviders =>
      'Không có nhà cung cấp danh sách nào được định cấu hình';

  @override
  String get adminSettingsSaved => 'Đã lưu cài đặt';

  @override
  String get adminBackupsNotAvailable =>
      'Bản sao lưu không có sẵn trên bản dựng máy chủ này.';

  @override
  String get adminRestoreWarning1 =>
      'Việc khôi phục sẽ thay thế TẤT CẢ dữ liệu máy chủ hiện tại bằng dữ liệu sao lưu.';

  @override
  String get adminRestoreWarning2 =>
      'Cài đặt máy chủ, người dùng và dữ liệu thư viện hiện tại sẽ bị ghi đè.';

  @override
  String get adminRestoreWarning3 =>
      'Máy chủ sẽ khởi động lại sau khi khôi phục.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Khôi phục bản sao lưu $name ngay bây giờ?';
  }

  @override
  String get adminBackupsTitle => 'Sao lưu';

  @override
  String get adminUnknownDate => 'Ngày không xác định';

  @override
  String get adminUnnamedBackup => 'Sao lưu không tên';

  @override
  String get adminApply => 'Áp dụng';

  @override
  String get adminLogsTitle => 'Nhật ký máy chủ';

  @override
  String get adminLogsNewestFirst => 'Mới nhất đầu tiên';

  @override
  String get adminLogsOldestFirst => 'Cũ nhất đầu tiên';

  @override
  String get adminLogsJustNow => 'Vừa rồi';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m trước';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h trước';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d trước';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Không tải được $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count trùng khớp';
  }

  @override
  String get adminLogViewerNoMatches => 'Không có dòng phù hợp';

  @override
  String get adminMetadataEditorTitle => 'Trình chỉnh sửa siêu dữ liệu';

  @override
  String get adminMetadataIdentify => 'Nhận dạng';

  @override
  String get adminMetadataType => 'Kiểu';

  @override
  String get adminMetadataDetails => 'Chi tiết';

  @override
  String get adminMetadataExternalIds => 'ID bên ngoài';

  @override
  String get adminMetadataImages => 'Hình ảnh';

  @override
  String get adminMetadataFieldTitle => 'Tiêu đề';

  @override
  String get adminMetadataFieldSortTitle => 'Sắp xếp tiêu đề';

  @override
  String get adminMetadataFieldOriginalTitle => 'Tiêu đề gốc';

  @override
  String get adminMetadataFieldPremiereDate => 'Ngày công chiếu (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Ngày kết thúc (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Năm sản xuất';

  @override
  String get adminMetadataFieldOfficialRating => 'Đánh giá chính thức';

  @override
  String get adminMetadataFieldCommunityRating => 'Đánh giá cộng đồng';

  @override
  String get adminMetadataFieldCriticRating => 'Đánh giá phê bình';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Dòng giới thiệu';

  @override
  String get adminMetadataFieldOverview => 'Tổng quan';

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
  String get adminMetadataPersonKindAuthor => 'Tác giả';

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
  String get adminMetadataLockFieldName => 'Tên';

  @override
  String get adminMetadataLockFieldOverview => 'Tổng quan';

  @override
  String get adminMetadataLockFieldGenres => 'Thể loại';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Mọi người';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Thời gian chạy';

  @override
  String get adminMetadataLockFieldStudios => 'Phim trường';

  @override
  String get adminMetadataLockFieldTags => 'Thẻ';

  @override
  String get adminMetadataGenres => 'Thể loại';

  @override
  String get adminMetadataTags => 'Thẻ';

  @override
  String get adminMetadataStudios => 'Phim trường';

  @override
  String get adminMetadataPeople => 'Mọi người';

  @override
  String get adminMetadataAddGenre => 'Thêm thể loại';

  @override
  String get adminMetadataAddTag => 'Thêm thẻ';

  @override
  String get adminMetadataAddStudio => 'Thêm phòng thu';

  @override
  String get adminMetadataAddPerson => 'Thêm người';

  @override
  String get adminMetadataEditPerson => 'Chỉnh sửa người';

  @override
  String get adminMetadataRole => 'Vai trò';

  @override
  String get adminMetadataImagePrimary => 'Sơ đẳng';

  @override
  String get adminMetadataImageBackdrop => 'Phông nền';

  @override
  String get adminMetadataImageLogo => 'biểu tượng';

  @override
  String get adminMetadataImageBanner => 'Ngọn cờ';

  @override
  String get adminMetadataImageThumb => 'ngón tay cái';

  @override
  String get adminMetadataProvider => 'nhà cung cấp';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Đã cập nhật hình ảnh $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Đã tải lên hình ảnh $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType đã xóa hình ảnh';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Không tải được hình ảnh: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Không thể đọc được hình ảnh đã chọn';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Không thể tải hình ảnh lên: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Xóa hình ảnh $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Thao tác này sẽ xóa hình ảnh hiện tại khỏi mục.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Không xóa được hình ảnh: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Chọn hình ảnh $imageType';
  }

  @override
  String get adminMetadataUpload => 'Tải lên';

  @override
  String get adminMetadataUpdate => 'Cập nhật';

  @override
  String get adminMetadataRemoteImage => 'Hình ảnh từ xa';

  @override
  String get adminPluginsInstalled => 'Đã cài đặt';

  @override
  String get adminPluginsCatalog => 'Danh mục';

  @override
  String get adminPluginsActive => 'Tích cực';

  @override
  String get adminPluginsRestart => 'Khởi động lại';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Không có plugin nào phù hợp với tìm kiếm của bạn';

  @override
  String get adminPluginsNoneInstalled => 'Không có plugin nào được cài đặt';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Đã có bản cập nhật: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Đã có bản cập nhật';

  @override
  String get adminPluginsPendingRemoval => 'Đang chờ xóa sau khi khởi động lại';

  @override
  String get adminPluginsChangesPending =>
      'Các thay đổi đang chờ khởi động lại';

  @override
  String get adminPluginsEnable => 'Cho phép';

  @override
  String get adminPluginsDisable => 'Vô hiệu hóa';

  @override
  String get adminPluginsInstallUpdate => 'Cài đặt bản cập nhật';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Cài đặt bản cập nhật (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Không có gói nào phù hợp với tìm kiếm của bạn';

  @override
  String get adminPluginsCatalogEmpty => 'Không có gói nào có sẵn';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" đang được cài đặt...';
  }

  @override
  String get adminPluginDetailExperimental => 'Tích hợp thử nghiệm';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Tích hợp cài đặt plugin vẫn đang thử nghiệm. Một số trường hoặc bố cục có thể chưa hiển thị chính xác.';

  @override
  String get adminPluginDetailToggle404 =>
      'Không thể chuyển đổi plugin. Máy chủ không thể tìm thấy phiên bản plugin này. Hãy thử làm mới plugin rồi thử lại.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Không thể chuyển đổi plugin. Vui lòng kiểm tra nhật ký máy chủ để biết chi tiết.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Cài đặt';
  }

  @override
  String get adminPluginDetailDetails => 'Chi tiết';

  @override
  String get adminPluginDetailDeveloper => 'Nhà phát triển';

  @override
  String get adminPluginDetailRepository => 'Kho lưu trữ';

  @override
  String get adminPluginDetailBundled => 'Đi kèm';

  @override
  String get adminPluginDetailEnablePlugin => 'Kích hoạt plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Cần phải khởi động lại máy chủ để các thay đổi có hiệu lực.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Plugin này sẽ bị xóa sau khi khởi động lại máy chủ.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Plugin này đã gặp trục trặc và có thể không hoạt động chính xác.';

  @override
  String get adminPluginDetailNotSupported =>
      'Phiên bản máy chủ hiện tại không hỗ trợ plugin này.';

  @override
  String get adminPluginDetailSuperseded =>
      'Plugin này đã được thay thế bằng phiên bản mới hơn.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Không thể tải kho lưu trữ: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Xóa kho lưu trữ';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Bạn có chắc chắn muốn xóa \"$name\" không?';
  }

  @override
  String get adminReposRemove => 'Gỡ bỏ';

  @override
  String adminReposSaveFailed(String error) {
    return 'Không lưu được kho lưu trữ: $error';
  }

  @override
  String get adminReposEmpty => 'Không có kho lưu trữ nào được cấu hình';

  @override
  String get adminReposEmptySubtitle =>
      'Thêm kho lưu trữ để duyệt các plugin có sẵn';

  @override
  String get adminReposUnnamed => '(vô danh)';

  @override
  String get adminReposEditTitle => 'Chỉnh sửa kho lưu trữ';

  @override
  String get adminReposAddTitle => 'Thêm kho lưu trữ';

  @override
  String get adminReposUrl => 'URL kho lưu trữ';

  @override
  String get adminReposNameHint => 'ví dụ. Jellyfin Ổn định';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL không hợp lệ';

  @override
  String get adminGeneralSettingsTitle => 'Cài đặt chung';

  @override
  String get adminGeneralMetadataLanguage => 'Ngôn ngữ siêu dữ liệu ưa thích';

  @override
  String get adminGeneralMetadataLanguageHint => 'ví dụ. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Quốc gia siêu dữ liệu ưa thích';

  @override
  String get adminGeneralMetadataCountryHint => 'ví dụ. Mỹ, Đức, Pháp';

  @override
  String get adminGeneralLibraryScanConcurrency => 'Quét thư viện đồng thời';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Giới hạn mã hóa hình ảnh song song';

  @override
  String get adminUnknownError => 'Lỗi không xác định';

  @override
  String get adminBrowse => 'Duyệt qua';

  @override
  String get adminCloseBrowser => 'Đóng trình duyệt';

  @override
  String get adminNetworkingTitle => 'Mạng';

  @override
  String get adminNetworkingRestartWarning =>
      'Những thay đổi đối với cài đặt mạng có thể yêu cầu khởi động lại máy chủ.';

  @override
  String get adminNetworkingEnableHttps => 'Kích hoạt HTTPS';

  @override
  String get adminNetworkingAddressHint => 'ví dụ. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxy đã biết';

  @override
  String get adminNetworkingProxyHint => 'ví dụ. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Danh sách trắng';

  @override
  String get adminNetworkingBlacklist => 'Danh sách đen';

  @override
  String get adminNetworkingAddEntry => 'Thêm mục';

  @override
  String get adminBrandingTitle => 'Xây dựng thương hiệu';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Tuyên bố từ chối trách nhiệm đăng nhập';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML hiển thị bên dưới biểu mẫu đăng nhập';

  @override
  String get adminBrandingCustomCss => 'CSS tùy chỉnh';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS tùy chỉnh được áp dụng cho giao diện web';

  @override
  String get adminBrandingEnableSplash => 'Bật màn hình giật gân';

  @override
  String get adminBrandingSplashUpload => 'Tải hình ảnh lên';

  @override
  String get adminBrandingSplashUploaded => 'Đã cập nhật màn hình chờ';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Không tải được màn hình chờ lên';

  @override
  String get adminBrandingSplashDeleted => 'Đã gỡ màn hình chờ';

  @override
  String get adminBrandingNoSplash => 'Không có màn hình chờ tùy chỉnh';

  @override
  String get adminPlaybackHwAccel => 'Tăng tốc phần cứng';

  @override
  String get adminPlaybackHwAccelLabel => 'Tăng tốc phần cứng';

  @override
  String get adminPlaybackEnableHwEncoding => 'Kích hoạt mã hóa phần cứng';

  @override
  String get adminPlaybackQsvDevice => 'Thiết bị QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Bật bộ giải mã NVDEC nâng cao';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Ưu tiên bộ giải mã phần cứng gốc của hệ thống';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Giải mã HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Giải mã VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Giải mã HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Giải mã HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Mã hóa bằng phần cứng';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Cho phép mã hóa HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Cho phép mã hóa AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Bật bộ mã hóa H.264 tiết kiệm điện của Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Bật bộ mã hóa HEVC tiết kiệm điện của Intel';

  @override
  String get adminPlaybackToneMapping => 'Ánh xạ tông màu';

  @override
  String get adminPlaybackEnableTonemapping => 'Bật ánh xạ tông màu';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Bật ánh xạ tông màu VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Bật ánh xạ tông màu VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Thuật toán ánh xạ tông màu';

  @override
  String get adminPlaybackTonemappingMode => 'Chế độ ánh xạ tông màu';

  @override
  String get adminPlaybackTonemappingRange => 'Dải ánh xạ tông màu';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Độ giảm bão hòa của ánh xạ tông màu';

  @override
  String get adminPlaybackTonemappingPeak => 'Đỉnh sáng của ánh xạ tông màu';

  @override
  String get adminPlaybackTonemappingParam => 'Tham số ánh xạ tông màu';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Độ sáng ánh xạ tông màu VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Độ tương phản ánh xạ tông màu VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Cấu hình sẵn của bộ mã hóa';

  @override
  String get adminPlaybackH264Crf => 'CRF mã hóa H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF mã hóa H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Phương pháp khử xen kẽ';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Nhân đôi tốc độ khung hình khi khử xen kẽ';

  @override
  String get adminPlaybackAudioSection => 'Âm thanh';

  @override
  String get adminPlaybackEnableAudioVbr => 'Bật mã hóa âm thanh VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Tăng âm khi trộn xuống';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Thuật toán trộn xuống Stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Kích thước hàng đợi ghép kênh tối đa';

  @override
  String get adminPlaybackAutoOption => 'Tự động';

  @override
  String get adminPlaybackEncoding => 'Mã hóa';

  @override
  String get adminPlaybackEncodingThreads => 'Chủ đề mã hóa';

  @override
  String get adminPlaybackFallbackFont => 'Bật phông chữ dự phòng';

  @override
  String get adminPlaybackFallbackFontPath => 'Đường dẫn phông chữ dự phòng';

  @override
  String get adminPlaybackStreaming => 'Truyền phát';

  @override
  String get adminResumeVideo => 'Băng hình';

  @override
  String get adminResumeAudiobooks => 'Sách nói';

  @override
  String get adminStreamingBitrateLimit =>
      'Giới hạn tốc độ bit của máy khách từ xa (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Để trống hoặc 0 là không giới hạn';

  @override
  String get adminTrickplayHwAccel => 'Kích hoạt tính năng tăng tốc phần cứng';

  @override
  String get adminTrickplayHwEncoding => 'Kích hoạt mã hóa phần cứng';

  @override
  String get adminTrickplayKeyFrameOnly => 'Chỉ bật trích xuất khung chính';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Nhanh hơn nhưng độ chính xác thấp hơn';

  @override
  String get adminTrickplayNonBlocking => 'Không chặn';

  @override
  String get adminTrickplayBlocking => 'Chặn';

  @override
  String get adminTrickplayPriorityHigh => 'Cao';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Trên mức bình thường';

  @override
  String get adminTrickplayPriorityNormal => 'Bình thường';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Dưới mức bình thường';

  @override
  String get adminTrickplayPriorityIdle => 'Nhàn rỗi';

  @override
  String get adminTrickplayImageSettings => 'Cài đặt hình ảnh';

  @override
  String get adminTrickplayInterval => 'Khoảng thời gian (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Tần suất chụp khung hình';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Độ rộng pixel được phân tách bằng dấu phẩy (ví dụ: 320)';

  @override
  String get adminTrickplayQuality => 'Chất lượng';

  @override
  String get adminTrickplayQScale => 'Thang đo chất lượng';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Giá trị thấp hơn = chất lượng tốt hơn, tệp lớn hơn';

  @override
  String get adminTrickplayJpegQuality => 'chất lượng JPEG';

  @override
  String get adminTrickplayProcessing => 'Xử lý';

  @override
  String get adminTasksEmpty => 'Không tìm thấy nhiệm vụ đã lên lịch nào';

  @override
  String get adminTasksNoFilterMatch =>
      'Không có nhiệm vụ nào phù hợp với bộ lọc hiện tại';

  @override
  String get adminTaskCancelling => 'Đang hủy...';

  @override
  String get adminTaskRunning => 'Đang chạy...';

  @override
  String get adminTaskNeverRun => 'Không bao giờ chạy';

  @override
  String get adminTaskStop => 'Dừng';

  @override
  String get adminRunningTasks => 'Tác vụ đang chạy';

  @override
  String get adminTaskRun => 'Chạy';

  @override
  String get adminTaskDetailLastExecution => 'Thực thi lần cuối';

  @override
  String get adminTaskDetailStarted => 'Đã bắt đầu';

  @override
  String get adminTaskDetailEnded => 'Đã kết thúc';

  @override
  String get adminTaskDetailDuration => 'Khoảng thời gian';

  @override
  String get adminTaskDetailErrorLabel => 'Lỗi:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Hàng ngày tại $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Mọi $day tại $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Khi khởi động ứng dụng';

  @override
  String get adminTaskTriggerTypeDaily => 'Hằng ngày';

  @override
  String get adminTaskTriggerTypeWeekly => 'hàng tuần';

  @override
  String get adminTaskTriggerTypeInterval => 'Trên một khoảng thời gian';

  @override
  String get adminTaskTriggerIntervalLabel => 'Khoảng thời gian';

  @override
  String get adminTaskTriggerEveryHour => 'Mỗi giờ';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ',
      one: '1 giờ',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Thời gian';

  @override
  String get adminActivityJustNow => 'Vừa rồi';

  @override
  String get adminActivityLastHour => 'Giờ trước';

  @override
  String get adminActivityToday => 'Hôm nay';

  @override
  String get adminActivityYesterday => 'Hôm qua';

  @override
  String get adminActivityOlder => 'Lớn hơn';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d trước';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h trước';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m trước';
  }

  @override
  String get adminActivityNow => 'Hiện nay';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes phút';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours giờ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ngày';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Thiết lập việc tạo ảnh Trickplay cho hình thu nhỏ xem trước khi tua.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Cổng HTTPS công cộng';

  @override
  String get adminNetworkingBaseUrl => 'URL cơ sở';

  @override
  String get adminNetworkingBaseUrlHint => 'ví dụ: /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Cổng HTTP công khai';

  @override
  String get adminNetworkingRequireHttps => 'Bắt buộc HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Chuyển hướng mọi yêu cầu từ xa sang HTTPS. Không có tác dụng nếu máy chủ không có chứng chỉ hợp lệ.';

  @override
  String get adminNetworkingCertPassword => 'Mật khẩu chứng chỉ';

  @override
  String get adminNetworkingEnableIpv4 => 'Bật IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Bật IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Mạng LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Bộ lọc IP từ xa';

  @override
  String get adminPlaybackVaapiDevice => 'Thiết bị VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = tự động';

  @override
  String get adminPlaybackTranscodeTempPath => 'Chuyển mã đường dẫn tạm thời';

  @override
  String get adminPlaybackSegmentDeletion => 'Cho phép xóa phân đoạn';

  @override
  String get adminPlaybackSegmentKeep => 'Giữ phân đoạn (giây)';

  @override
  String get adminPlaybackThrottleBuffering => 'Bộ đệm ga';

  @override
  String get adminPlaybackThrottleDelay => 'Độ trễ điều tiết (giây)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Cho phép trích xuất phụ đề tức thời';

  @override
  String get adminResumeMinPct => 'Tỷ lệ sơ yếu lý lịch tối thiểu';

  @override
  String get adminResumeMinPctSubtitle =>
      'Nội dung phải được phát vượt quá tỷ lệ phần trăm này để lưu tiến trình';

  @override
  String get adminResumeMaxPct => 'Tỷ lệ tiếp tục tối đa';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Nội dung được coi là phát đầy đủ sau tỷ lệ phần trăm này';

  @override
  String get adminResumeMinDuration => 'Thời lượng tiếp tục tối thiểu (giây)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Các mục ngắn hơn thế này không thể tiếp tục được';

  @override
  String get adminTrickplayScanBehavior => 'Hành vi quét';

  @override
  String get adminTrickplayProcessPriority => 'Ưu tiên quy trình';

  @override
  String get adminTrickplayTileWidth => 'Chiều rộng gạch';

  @override
  String get adminTrickplayTileHeight => 'Chiều cao gạch';

  @override
  String get adminTrickplayProcessThreads => 'Xử lý chủ đề';

  @override
  String get adminTrickplayWidthResolutions => 'Độ phân giải chiều rộng';

  @override
  String get adminMetadataDefault => 'Mặc định';

  @override
  String get adminMetadataContentTypeUpdated => 'Đã cập nhật loại nội dung';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Không thể cập nhật loại nội dung: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Ngưỡng phản hồi chậm (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'Bật cảnh báo phản hồi chậm';

  @override
  String get adminGeneralQuickConnect => 'Bật Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Máy chủ';

  @override
  String get adminGeneralSectionMetadata => 'Siêu dữ liệu';

  @override
  String get adminGeneralSectionPaths => 'Đường dẫn';

  @override
  String get adminGeneralSectionPerformance => 'Hiệu năng';

  @override
  String get adminGeneralCachePath => 'Đường dẫn bộ đệm';

  @override
  String get adminGeneralMetadataPath => 'Đường dẫn siêu dữ liệu';

  @override
  String get adminGeneralServerName => 'Tên máy chủ';

  @override
  String get adminGeneralDisplayLanguage => 'Ngôn ngữ hiển thị ưu tiên';

  @override
  String get adminSettingsLoadFailed => 'Không tải được cài đặt';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Không cập nhật được ánh xạ: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Giới hạn thời gian: $duration';
  }

  @override
  String get folders => 'Thư mục';

  @override
  String get libraries => 'Thư viện';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Đã tắt SyncPlay';

  @override
  String get syncPlayDisabledMessage =>
      'Bật SyncPlay trong Cài đặt để sử dụng tính năng phát lại được đồng bộ hóa.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Máy chủ không được hỗ trợ';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay yêu cầu máy chủ Jellyfin. Máy chủ hiện tại không hỗ trợ nó.';

  @override
  String get syncPlayGroupFallbackName => 'Nhóm SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Nhóm SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# người tham gia',
      one: '# người tham gia',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Bỏ qua chờ đợi';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Đừng giữ nhóm trong khi thiết bị này đang đệm';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Tiếp tục cục bộ mà không cần chờ thành viên chậm';

  @override
  String get syncPlayRepeat => 'Lặp lại';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Một';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Đã xáo trộn';

  @override
  String get syncPlayShuffleModeSorted => 'Đã sắp xếp';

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
      'Đồng bộ hóa hàng đợi phát lại hiện tại';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Thay thế hàng đợi nhóm bằng hàng đợi đang phát cục bộ';

  @override
  String get syncPlayLeaveGroup => 'Rời khỏi nhóm';

  @override
  String get syncPlayGroupQueue => 'Hàng đợi nhóm';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Mục $index';
  }

  @override
  String get syncPlayPlayNow => 'Chơi ngay';

  @override
  String get syncPlayCreateNewGroup => 'Tạo một nhóm mới';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Tên nhóm';

  @override
  String get syncPlayDefaultGroupName => 'Nhóm SyncPlay của tôi';

  @override
  String get syncPlayCreateGroup => 'Tạo nhóm';

  @override
  String get syncPlayAvailableGroups => 'Các nhóm có sẵn';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Không có nhóm nào';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Tham gia nhóm SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Việc tham gia nhóm SyncPlay có thể thay thế hàng đợi phát lại hiện tại của bạn. Tiếp tục?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Tham gia';

  @override
  String get syncPlayStateIdle => 'Nhàn rỗi';

  @override
  String get syncPlayStateWaiting => 'Chờ';

  @override
  String get syncPlayStatePaused => 'Đã tạm dừng';

  @override
  String get syncPlayStatePlaying => 'Đang chơi';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName đã tham gia nhóm SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName đã rời khỏi nhóm SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Quyền truy cập SyncPlay bị từ chối';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Bạn không có quyền truy cập vào một hoặc nhiều mục trong nhóm SyncPlay này. Yêu cầu chủ sở hữu nhóm xác minh quyền thư viện hoặc chọn một hàng đợi khác.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Đang đồng bộ hóa quá trình phát lại với $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Tìm kiếm bằng giọng nói không khả dụng.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Phát trực tiếp Dolby Vision không thành công';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Không thể bắt đầu phát trực tiếp cho luồng Dolby Vision này. Thử lại bằng cách sử dụng chuyển mã máy chủ?';

  @override
  String get retryWithTranscode => 'Thử lại bằng chuyển mã';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Không được hỗ trợ';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Thiết bị này không thể giải mã trực tiếp nội dung Dolby Vision. Sử dụng dự phòng HDR10 hoặc yêu cầu chuyển mã máy chủ.';

  @override
  String get rememberMyChoice => 'Hãy nhớ sự lựa chọn của tôi';

  @override
  String get playHdr10Fallback => 'Phát dự phòng HDR10';

  @override
  String get requestTranscode => 'Yêu cầu chuyển mã';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã tìm thấy # hàng',
      one: 'Đã tìm thấy # hàng',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Xem Tất Cả';

  @override
  String get noItems => 'Không có mục nào';

  @override
  String get switchUser => 'Chuyển đổi người dùng';

  @override
  String get remoteControl => 'Điều khiển từ xa';

  @override
  String get mediaBarLoading => 'Đang tải thanh phương tiện...';

  @override
  String get mediaBarError => 'Thanh phương tiện không tải được';

  @override
  String get offlineServerUnavailable =>
      'Đã kết nối với internet nhưng máy chủ hiện tại không khả dụng.';

  @override
  String get offlineNoInternet =>
      'Bạn đang ngoại tuyến. Chỉ có nội dung được tải xuống mới có sẵn.';

  @override
  String get offlineFileNotAvailable => 'Tệp không có sẵn';

  @override
  String get offlineSwitchServer => 'Chuyển đổi máy chủ';

  @override
  String get offlineSavedMedia => 'Phương tiện đã lưu';

  @override
  String get offlineBannerTitle => 'Bạn đang ngoại tuyến';

  @override
  String get offlineBannerSubtitle => 'Đang hiển thị các mục đã tải xuống';

  @override
  String get serverUnreachableBannerTitle =>
      'Không kết nối được máy chủ của bạn';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Đang phát từ các mục đã tải xuống cho đến khi máy chủ hoạt động lại';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Phát lại từ xa';

  @override
  String castControlFailed(String error) {
    return 'Điều khiển truyền không thành công: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Điều khiển';
  }

  @override
  String get castDeviceVolume => 'Âm lượng thiết bị';

  @override
  String get castVolumeUnavailable => 'Không có sẵn';

  @override
  String castStopKind(String kind) {
    return 'Dừng $kind';
  }

  @override
  String get audioLabel => 'Âm thanh';

  @override
  String get subtitlesLabel => 'phụ đề';

  @override
  String get pinConfirmTitle => 'Xác nhận mã PIN';

  @override
  String get pinSetTitle => 'Đặt mã PIN';

  @override
  String get pinEnterTitle => 'Nhập mã PIN';

  @override
  String get pinReenterToConfirm => 'Nhập lại mã PIN của bạn để xác nhận';

  @override
  String pinEnterNDigit(int length) {
    return 'Nhập mã PIN $length-chữ số';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Nhập mã PIN $length-chữ số của bạn';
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
  String get pinIncorrect => 'Mã PIN không chính xác';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'Mã PIN không khớp';

  @override
  String get pinForgot => 'Quên mã PIN?';

  @override
  String get pinClear => 'Xóa';

  @override
  String get pinBackspace => 'Phím lùi';

  @override
  String get quickConnectAuthorized => 'Đã phê duyệt yêu cầu Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Mã Quick Connect không hợp lệ hoặc đã hết hạn.';

  @override
  String get quickConnectNotSupported =>
      'Máy chủ này không hỗ trợ Quick Connect.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Không phê duyệt được mã Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect đã bị tắt trên máy chủ này.';

  @override
  String get quickConnectForbidden =>
      'Tài khoản của bạn không thể phê duyệt yêu cầu Quick Connect này.';

  @override
  String get quickConnectNotFound =>
      'Không tìm thấy mã Quick Connect. Hãy thử mã mới.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect thất bại: $message';
  }

  @override
  String get quickConnectEnterCode => 'Nhập mã';

  @override
  String get quickConnectAuthorize => 'Ủy quyền';

  @override
  String remoteCommandFailed(String error) {
    return 'Lệnh không thành công: $error';
  }

  @override
  String get remoteControlTitle => 'Điều khiển từ xa';

  @override
  String get remoteFailedToLoadSessions => 'Không tải được phiên';

  @override
  String get remoteNoSessions => 'Không có phiên kiểm soát';

  @override
  String get remoteStartPlayback => 'Bắt đầu phát lại trên thiết bị khác';

  @override
  String get unknownUser => 'Không xác định';

  @override
  String get unknownItem => 'Không xác định';

  @override
  String get remoteNothingPlaying => 'Không có gì đang phát trong phiên này';

  @override
  String get castingStarted => 'Đã bắt đầu truyền trên thiết bị đã chọn';

  @override
  String castingFailed(String error) {
    return 'Không thể bắt đầu truyền: $error';
  }

  @override
  String get noRemoteDevices => 'Không có thiết bị phát lại từ xa nào.';

  @override
  String get noRemoteDevicesIos =>
      'Không có thiết bị phát lại từ xa nào.\n\nTrên iOS, mục tiêu AirPlay có thể không có sẵn trong trình mô phỏng.';

  @override
  String get trackActionPlayNext => 'Chơi tiếp';

  @override
  String get trackActionViewDetails => 'Xem chi tiết';

  @override
  String get trackActionAddToQueue => 'Thêm vào hàng đợi';

  @override
  String get trackActionAddToPlaylist => 'Thêm vào danh sách phát';

  @override
  String get trackActionCancelDownload => 'Hủy tải xuống';

  @override
  String get trackActionDeleteFromPlaylist => 'Xóa khỏi Danh sách phát';

  @override
  String get trackActionMoveUp => 'Di chuyển lên';

  @override
  String get trackActionMoveDown => 'Di chuyển xuống';

  @override
  String get trackActionRemoveFromFavorites => 'Xóa khỏi Mục yêu thích';

  @override
  String get trackActionAddToFavorites => 'Thêm vào mục yêu thích';

  @override
  String get trackActionGoToAlbum => 'Đi tới Anbom';

  @override
  String get trackActionGoToArtist => 'Chuyển đến Nghệ sĩ';

  @override
  String trackActionDownloading(String name) {
    return 'Đang tải xuống $name...';
  }

  @override
  String get trackActionDeletedFile => 'Đã xóa tệp đã tải xuống';

  @override
  String get trackActionDeleteFileFailed =>
      'Không thể xóa tập tin đã tải xuống';

  @override
  String get shuffleBy => 'Xáo trộn theo';

  @override
  String get shuffleLibrary => 'Thư viện';

  @override
  String get shuffleGenre => 'thể loại';

  @override
  String get posterDisplayTitle => 'Trưng bày';

  @override
  String get posterImageType => 'Loại hình ảnh';

  @override
  String get imageTypePoster => 'Áp phích';

  @override
  String get imageTypeThumbnail => 'Hình thu nhỏ';

  @override
  String get imageTypeBanner => 'Ngọn cờ';

  @override
  String get playlistAddFailed => 'Không thêm được vào danh sách phát';

  @override
  String get playlistCreateFailed => 'Không tạo được danh sách phát';

  @override
  String get playlistNew => 'Danh sách phát mới';

  @override
  String get playlistCreate => 'Tạo nên';

  @override
  String get playlistCreateNew => 'Tạo danh sách phát mới';

  @override
  String get playlistNoneFound => 'Không tìm thấy danh sách phát nào';

  @override
  String get addToPlaylist => 'Thêm vào danh sách phát';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Không có lời bài hát nào';

  @override
  String get upNext => 'Tiếp theo';

  @override
  String get playNext => 'Chơi tiếp';

  @override
  String get stillWatchingContent =>
      'Việc phát lại đã bị tạm dừng. Bạn vẫn đang xem chứ?';

  @override
  String get stillWatchingStop => 'Dừng';

  @override
  String get stillWatchingContinue => 'Tiếp tục';

  @override
  String skipSegment(String segment) {
    return 'Bỏ qua $segment';
  }

  @override
  String get liveTv => 'Truyền hình trực tiếp';

  @override
  String get continueWatchingAndNextUp => 'Tiếp tục xem và tiếp theo';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Đang tải xuống $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Đang tải xuống $fileName';
  }

  @override
  String get nextEpisode => 'Tập tiếp theo';

  @override
  String get moreFromThisSeason => 'Thêm từ mùa này';

  @override
  String get playerTooltipPlaybackSpeed => 'Tốc độ phát lại';

  @override
  String get playerTooltipCastControls => 'Điều khiển truyền';

  @override
  String get playerTooltipPlaybackQuality => 'Tốc độ bit';

  @override
  String get playerTooltipEnterFullscreen => 'Nhập toàn màn hình';

  @override
  String get playerTooltipExitFullscreen => 'Thoát toàn màn hình';

  @override
  String get playerTooltipFloatOnTop => 'Nổi lên trên';

  @override
  String get playerTooltipExitFloatOnTop => 'Vô hiệu hóa float trên cùng';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Khóa phong cảnh';

  @override
  String get playerTooltipUnlockOrientation => 'Cho phép xoay';

  @override
  String get playerTooltipPrevious => 'Trước';

  @override
  String get playerTooltipSeekBack => 'Tìm lại';

  @override
  String get playerTooltipSeekForward => 'Tìm về phía trước';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Đánh dấu là đã xem';

  @override
  String get contextMenuMarkUnwatched => 'Đánh dấu là chưa xem';

  @override
  String get contextMenuAddToFavorites => 'Thêm vào mục yêu thích';

  @override
  String get contextMenuRemoveFromFavorites => 'Xóa khỏi Mục yêu thích';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Đi tới loạt bài';

  @override
  String get contextMenuHideFromContinueWatching => 'Ẩn khỏi Tiếp tục xem';

  @override
  String get contextMenuHideFromNextUp => 'Ẩn khỏi Tiếp theo';

  @override
  String get contextMenuAddToCollection => 'Thêm vào bộ sưu tập';

  @override
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

  @override
  String get settingsAdministrationSubtitle => 'Truy cập bảng quản trị máy chủ';

  @override
  String get settingsDynamicContent => 'Nội dung động';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar và lớp phủ trực quan';

  @override
  String get settingsAboutSubtitle =>
      'Phiên bản ứng dụng, thông tin pháp lý và tín dụng';

  @override
  String get settingsSortServersBy => 'Sắp xếp máy chủ theo';

  @override
  String get settingsLastUsed => 'Được sử dụng lần cuối';

  @override
  String get settingsAlphabetical => 'theo bảng chữ cái';

  @override
  String get settingsAllowSelfSignedCerts => 'Cho phép chứng chỉ tự ký';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Tin cậy các máy chủ dùng chứng chỉ TLS tự ký hoặc từ CA riêng. Chỉ bật với những máy chủ bạn kiểm soát. Tùy chọn này sẽ tắt việc xác thực chứng chỉ cho mọi kết nối.';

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
  String get settingsHomePage => 'Trang chủ';

  @override
  String get settingsTwentyFourHourClock => 'Đồng hồ 24 giờ';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Sử dụng định dạng thời gian 24 giờ ở bất cứ nơi nào đồng hồ được hiển thị';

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
      'Hiển thị nút phát ngẫu nhiên trên thanh điều hướng';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Hiển thị nút thể loại trong thanh điều hướng';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Hiển thị nút yêu thích trên thanh điều hướng';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Hiển thị nút thư viện trong thanh điều hướng';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Hiển thị nút Seerr trên thanh điều hướng';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Luôn hiển thị nhãn chữ trên thanh điều hướng phía trên';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Chuyển đổi khả năng hiển thị trang chủ cho mỗi thư viện. Khởi động lại Moonfin để các thay đổi có hiệu lực.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Thanh phương tiện & bản xem trước cục bộ';

  @override
  String get settingsVisualOverlays => 'Lớp phủ trực quan';

  @override
  String get settingsSeasonalSurprise => 'Bất ngờ theo mùa';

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
  String get emulatorCoreDownloading => 'Đang tải xuống';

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
  String get settingsHigh => 'Cao';

  @override
  String get settingsLow => 'Thấp';

  @override
  String get settingsCustomPath => 'Đường dẫn tùy chỉnh';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Nhập đường dẫn thư mục tải xuống';

  @override
  String get settingsConcurrentDownloads => 'Tải xuống đồng thời';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Số lượng mục tối đa để tải xuống cùng một lúc.';

  @override
  String get settingsAppInfo => 'THÔNG TIN ỨNG DỤNG';

  @override
  String get settingsReportAnIssue => 'Báo cáo sự cố';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Mở trình theo dõi vấn đề trên GitHub';

  @override
  String get settingsJoinDiscord => 'Tham gia Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Trò chuyện với cộng đồng';

  @override
  String get settingsJoinTheDiscord => 'Tham gia Discord';

  @override
  String get settingsSupportMoonfin => 'Hỗ trợ Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Mời nhà phát triển một ly cà phê';

  @override
  String get settingsLegal => 'HỢP PHÁP';

  @override
  String get settingsLicenses => 'Giấy phép';

  @override
  String get settingsOpenSourceLicenseNotices => 'Thông báo giấy phép nguồn mở';

  @override
  String get settingsPrivacyPolicy => 'Chính sách bảo mật';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Cách Moonfin xử lý dữ liệu của bạn';

  @override
  String get settingsCheckForUpdates => 'Kiểm tra cập nhật';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kiểm tra bản phát hành Moonfin mới nhất';

  @override
  String get settingsBoth => 'Cả hai';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Bộ lọc loại nội dung ngẫu nhiên';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Các tùy chọn theo dõi, xử lý và chuyển tiếp âm thanh';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Tự động phát lại và sắp xếp thứ tự';

  @override
  String get settingsSyncplaySubtitle => 'Logic đồng bộ hóa cho phiên nhóm';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Bỏ qua phần giới thiệu và phần kết thúc?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Đếm ngược phân đoạn phương tiện';

  @override
  String get settingsProgressBar => 'Thanh tiến trình';

  @override
  String get settingsTimer => 'Bộ đếm giờ';

  @override
  String get settingsNone => 'Không có';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Nhắc người dùng';

  @override
  String get settingsSkip => 'Nhảy';

  @override
  String get settingsDoNothing => 'Không làm gì cả';

  @override
  String get settingsMaxBitrateDescription =>
      'Giới hạn tốc độ bit phát trực tuyến. Nội dung trên ngưỡng này sẽ được chuyển mã cho phù hợp.';

  @override
  String get settingsMaxResolutionDescription =>
      'Giới hạn độ phân giải tối đa mà người chơi sẽ yêu cầu. Nội dung có độ phân giải cao hơn sẽ được chuyển mã xuống.';

  @override
  String get settingsPlayerZoomDescription =>
      'Video nên được thu nhỏ như thế nào để vừa với màn hình.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Công cụ phát lại (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Chọn công cụ phát lại mặc định trên thiết bị Android TV. Những thay đổi áp dụng cho phiên phát lại tiếp theo.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (được khuyến nghị)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (cũ)';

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
  String get settingsDolbyVisionFallback => 'Dự phòng Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Hành vi của các tựa game Dolby Vision trên các thiết bị không có giải mã Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Hỏi mỗi lần';

  @override
  String get settingsPreferHdr10Fallback => 'Ưu tiên dự phòng HDR10';

  @override
  String get settingsPreferServerTranscode => 'Ưu tiên chuyển mã máy chủ';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Cấu hình Dolby Vision 7 Phát trực tiếp';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kiểm soát xem các luồng lớp nâng cao của cấu hình Dolby Vision có nên phát trực tiếp hay không.';

  @override
  String get settingsAutoAftkrtEnabled => 'Tự động';

  @override
  String get settingsEnabledOnThisDevice => 'Đã bật';

  @override
  String get settingsDisabledPreferTranscode => 'Tắt';

  @override
  String get settingsResumeRewindDescription =>
      'Khi tiếp tục phát lại (từ Tiếp tục xem hoặc trang mục phương tiện), cần tua lại bao nhiêu giây?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Khi tiếp tục phát lại sau khi nhấn nút tạm dừng, cần tua lại bao nhiêu giây?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Quay lại bao nhiêu giây sau khi nhấn nút tua lại.';

  @override
  String get settingsOneSecond => '1 giây';

  @override
  String get settingsThreeSeconds => '3 giây';

  @override
  String get settingsFortyFiveSeconds => '45 giây';

  @override
  String get settingsSixtySeconds => '60 giây';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Nhảy về phía trước bao nhiêu giây sau khi nhấn nút tua đi nhanh.';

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
      'Dòng bit AC3 sang bộ giải mã bên ngoài';

  @override
  String get settingsCinemaMode => 'Chế độ rạp chiếu phim';

  @override
  String get settingsCinemaModeSubtitle =>
      'Phát đoạn giới thiệu/đoạn trước trước tính năng chính';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Phần mở rộng hiển thị thẻ đầy đủ có hình minh họa và mô tả của tập. Tối thiểu hiển thị lớp phủ đếm ngược nhỏ gọn. Đã tắt sẽ ẩn hoàn toàn lời nhắc.';

  @override
  String get settingsShort => 'Ngắn';

  @override
  String get settingsLong => 'Dài';

  @override
  String get settingsVeryLong => 'Rất dài';

  @override
  String get settingsVideoStartDelay => 'Độ trễ bắt đầu video';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Truyền hình trực tiếp trực tiếp';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Bật phát trực tiếp cho Truyền hình trực tiếp';

  @override
  String get settingsOpenGroups => 'Nhóm mở';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Tạo, tham gia hoặc quản lý nhóm SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'Đã bật SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle => 'Bật tính năng xem nhóm';

  @override
  String get settingsSyncplayButton => 'Nút SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Hiển thị nút SyncPlay trên thanh điều hướng';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Chỉnh sửa nâng cao';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Kích hoạt logic đồng bộ hóa chi tiết';

  @override
  String get settingsSyncplaySyncCorrection => 'Chỉnh sửa đồng bộ hóa';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Tự động điều chỉnh phát lại để luôn đồng bộ';

  @override
  String get settingsSyncplaySpeedToSync => 'Tốc độ đồng bộ hóa';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Sử dụng điều chỉnh tốc độ phát lại để đồng bộ hóa';

  @override
  String get settingsSyncplaySkipToSync => 'Chuyển sang Đồng bộ hóa';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Sử dụng tính năng tìm kiếm để đồng bộ hóa';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Độ trễ tốc độ tối thiểu';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Độ trễ tốc độ tối đa';

  @override
  String get settingsSyncplaySpeedDuration => 'Thời lượng tốc độ';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Độ trễ bỏ qua tối thiểu';

  @override
  String get settingsSyncplayExtraOffset => 'Phần bù bổ sung SyncPlay';

  @override
  String get onNow => 'Đang bật';

  @override
  String get collections => 'Bộ sưu tập';

  @override
  String get lastPlayed => 'Chơi lần cuối';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Mới nhất $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName mới phát hành';
  }

  @override
  String get autoplayNextEpisode => 'Tự động phát tập tiếp theo';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Tự động phát tập tiếp theo khi có sẵn.';

  @override
  String get skipSilenceTitle => 'Bỏ qua sự im lặng';

  @override
  String get skipSilenceSubtitle =>
      'Tự động bỏ qua các đoạn âm thanh im lặng khi được luồng hỗ trợ.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Cho phép hiệu ứng âm thanh bên ngoài';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Cho phép các ứng dụng bộ chỉnh âm và hiệu ứng (ví dụ: Wavelet) đính kèm vào các phiên phát lại Media3.';

  @override
  String get disableTunnelingTitle => 'Vô hiệu hóa đường hầm';

  @override
  String get disableTunnelingSubtitle =>
      'Buộc phát lại không theo đường hầm. Hữu ích trên các thiết bị có sự gián đoạn về âm thanh/video trong đường hầm.';

  @override
  String get enableTunnelingTitle => 'Bật tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Nâng cao. Định tuyến âm thanh và video qua một đường phần cứng ghép đôi. Mặc định tắt vì gây mất tiếng hoặc mất hình trên một số thiết bị.';

  @override
  String get mapDolbyVisionP7Title => 'Ánh xạ hồ sơ Dolby Vision 7 tới HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Phát các luồng hồ sơ 7 Dolby Vision dưới dạng HEVC tương thích HDR10 trên các thiết bị không phải DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Sử dụng kiểu phụ đề được nhúng';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Áp dụng màu sắc, phông chữ và vị trí được nhúng trong bản phụ đề. Thay vào đó, hãy tắt sử dụng tùy chọn kiểu chú thích của bạn.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Sử dụng kích thước phông chữ phụ đề được nhúng';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Áp dụng gợi ý về kích thước phông chữ được nhúng trong phụ đề. Tắt để sử dụng kích thước phụ đề từ tùy chọn kiểu của bạn.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Hiển thị chi tiết nội dung';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Hiển thị chi tiết của mục đang chọn ở đầu trang Thư viện.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Sử dụng các tiêu đề phụ chi tiết';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Hiển thị subrow chi tiết hoặc tối thiểu trên các trang Thư viện.';

  @override
  String get savedThemesDeleteDialogTitle => 'Xóa chủ đề đã lưu?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Xóa \"$themeName\" khỏi bộ đệm của thiết bị này?';
  }

  @override
  String get themeStore => 'Kho chủ đề';

  @override
  String get themeStoreSubtitle => 'Duyệt và lưu các chủ đề từ cộng đồng';

  @override
  String get themeStoreDescription =>
      'Lưu một chủ đề để dùng như các chủ đề đã lưu khác của bạn.';

  @override
  String get themeStoreEmpty => 'Hiện chưa có chủ đề nào.';

  @override
  String get themeStoreLoadFailed =>
      'Không tải được Kho chủ đề. Hãy kiểm tra kết nối và thử lại.';

  @override
  String get themeStoreSave => 'Lưu';

  @override
  String get themeStoreSaveAndApply => 'Lưu & áp dụng';

  @override
  String get themeStoreSaved => 'Đã lưu';

  @override
  String get themeStoreInvalidMessage => 'Không tải được chủ đề này.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Đã lưu \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Đã xóa \"$themeName\" khỏi thiết bị này.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Không thể xóa \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Chủ đề đã lưu';

  @override
  String get savedThemesEmpty =>
      'Không tìm thấy chủ đề đã lưu nào cho máy chủ này.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Hiện đang hoạt động';
  }

  @override
  String get savedThemesDeleteTooltip => 'Xóa chủ đề đã lưu';

  @override
  String get savedThemesManageSubtitle =>
      'Quản lý các chủ đề plugin đã tải xuống trên thiết bị này';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Giữ';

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
  String get themeEditor => 'Trình chỉnh sửa chủ đề';

  @override
  String get themeEditorSubtitle =>
      'Mở Trình chỉnh sửa chủ đề Moonfin trong trình duyệt của bạn';

  @override
  String get homeScreen => 'Màn hình chính';

  @override
  String get bottomBar => 'Thanh dưới cùng';

  @override
  String get homeRowsStyleClassic => 'Cổ điển';

  @override
  String get homeRowsStyleModern => 'Hiện đại';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Hàng nhà';

  @override
  String get rowsType => 'Loại hàng';

  @override
  String get rowsTypeDescription =>
      'Classic giữ loại hình ảnh và lớp phủ thông tin trên mỗi hàng. Hiện đại sử dụng các hàng từ dọc đến phông nền.';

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
  String get homeRowOptions => 'Tùy chọn';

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
  String get displayFavoritesRows => 'Hiển thị hàng yêu thích';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Hiển thị Phim, Bộ phim yêu thích và các hàng yêu thích khác trong Phần Trang chủ.';

  @override
  String get favoritesRowSorting => 'Sắp xếp hàng yêu thích';

  @override
  String get favoritesRowSortingDescription =>
      'Sắp xếp các hàng Mục yêu thích theo ngày thêm, ngày phát hành, theo thứ tự bảng chữ cái, v.v.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Hiển thị các hàng bộ sưu tập';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Hiển thị các hàng Bộ sưu tập trong Phần Trang chủ.';

  @override
  String get collectionsRowSorting => 'Sắp xếp hàng bộ sưu tập';

  @override
  String get collectionsRowSortingDescription =>
      'Sắp xếp các hàng Bộ sưu tập theo ngày thêm, ngày phát hành, theo thứ tự bảng chữ cái, v.v.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Hiển thị dòng thể loại';

  @override
  String get displayGenresRowsSubtitle =>
      'Hiển thị các hàng Thể loại trong Phần Trang chủ.';

  @override
  String get genresRowSorting => 'Sắp xếp hàng thể loại';

  @override
  String get genresRowSortingDescription =>
      'Sắp xếp các hàng Thể loại theo ngày thêm, ngày phát hành, theo thứ tự bảng chữ cái, v.v.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Các mục hàng thể loại';

  @override
  String get genresRowItemsDescription =>
      'Hiển thị Phim, Bộ hoặc cả hai trong hàng Thể loại.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin Gợi ý';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'Độ tương đồng TMDb';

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
  String get selectAllStudios => 'Chọn tất cả';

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
  String get filtersHeader => 'Bộ lọc';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Hiển thị hàng danh sách phát';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Hiển thị các hàng danh sách phát trong phần Trang chủ.';

  @override
  String get playlistsRowSorting => 'Sắp xếp hàng danh sách phát';

  @override
  String get playlistsRowSortingDescription =>
      'Sắp xếp hàng danh sách phát theo ngày thêm, ngày phát hành, theo bảng chữ cái và nhiều tiêu chí khác.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Hiển thị hàng âm thanh';

  @override
  String get displayAudioRowsSubtitle =>
      'Hiển thị các hàng âm thanh trong phần Trang chủ.';

  @override
  String get audioRowsSorting => 'Sắp xếp hàng âm thanh';

  @override
  String get audioRowsSortingDescription =>
      'Sắp xếp hàng âm thanh theo ngày thêm, ngày phát hành, theo bảng chữ cái và nhiều tiêu chí khác.';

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
  String get externalRowSortName => 'Tên';

  @override
  String get externalRowSortReleaseDate => 'Ngày phát hành';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Phát ngẫu nhiên';

  @override
  String get audioPlaylists => 'Danh sách phát âm thanh';

  @override
  String get appearance => 'Giao diện';

  @override
  String get layout => 'Bố cục';

  @override
  String get theme => 'Chủ đề';

  @override
  String get keyboard => 'Bàn phím';

  @override
  String get navButtons => 'Nút';

  @override
  String get rendering => 'Kết xuất';

  @override
  String get mpvConfiguration => 'Cấu hình MPV';

  @override
  String get cardSize => 'Kích thước thẻ';

  @override
  String get externalPlayerApp => 'Ứng dụng trình phát bên ngoài';

  @override
  String get externalPlayerAppDescription =>
      'Thiết lập trình phát ngoài để bật tùy chọn phát khi nhấn giữ';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Hiển thị trình chọn ứng dụng khi bắt đầu phát lại.';

  @override
  String get loadingInstalledPlayers => 'Đang tải trình phát đã cài đặt...';

  @override
  String get connection => 'Sự liên quan';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Truyền qua';

  @override
  String get supportedOnThisDevice => 'Được hỗ trợ trên thiết bị này';

  @override
  String get notSupportedOnThisDevice => 'Không được hỗ trợ trên thiết bị này';

  @override
  String get mediaPlayerBehavior => 'Hành vi của trình phát đa phương tiện';

  @override
  String get playbackEnhancements => 'Cải tiến phát lại';

  @override
  String get alwaysOn => 'Luôn bật.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Thay thế Skip Outro bằng Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Hiển thị lớp phủ Tiếp theo thay vì nút Bỏ qua.';

  @override
  String get playerRouting => 'Định tuyến người chơi';

  @override
  String get preferSoftwareDecoders => 'Ưu tiên phần mềm giải mã';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Sử dụng FFmpeg (âm thanh) và libgav1 (AV1) trước bộ giải mã phần cứng. Tắt nếu quá trình truyền âm thanh HDMI bị hỏng.';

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
  String get useExternalPlayer => 'Sử dụng trình phát bên ngoài';

  @override
  String get useExternalPlayerSubtitle =>
      'Mở tính năng phát lại video trong ứng dụng bên ngoài đã chọn của bạn trên Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Xếp hàng tự động';

  @override
  String get preferSdhSubtitles => 'Ưu tiên phụ đề SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Ưu tiên các bản phụ đề SDH/CC khi tự động chọn.';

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
  String get webDiagnostics => 'Chẩn đoán web';

  @override
  String get webDiagnosticsTitle => 'Moonfin Chẩn đoán web';

  @override
  String get webDiagnosticsIntro =>
      'Sử dụng trang này để chẩn đoán các sự cố kết nối trình duyệt (CORS, nội dung hỗn hợp và cài đặt khám phá).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Đã phát hiện lỗi nội dung hỗn hợp';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Đã phát hiện CORS/Lỗi trước ánh sáng';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin đã phát hiện thấy một trang HTTPS đang cố gọi URL máy chủ HTTP. Trình duyệt chặn yêu cầu này trước khi nó đến máy chủ của bạn.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin đã phát hiện ra lỗi yêu cầu ở cấp trình duyệt thường xảy ra do thiếu tiêu đề CORS hoặc preflight trên máy chủ phương tiện.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL mục tiêu: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Chi tiết: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Bối cảnh thời gian chạy hiện tại';

  @override
  String get webDiagnosticsOrigin => 'Nguồn gốc';

  @override
  String get webDiagnosticsScheme => 'Cơ chế';

  @override
  String get webDiagnosticsPluginMode => 'Chế độ bổ trợ';

  @override
  String get webDiagnosticsWebRtcScan => 'Quét WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL máy chủ bắt buộc';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL máy chủ mặc định';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL proxy khám phá';

  @override
  String get notConfigured => 'không được cấu hình';

  @override
  String get webDiagnosticsMixedContent => 'Nội dung hỗn hợp';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Trang này được tải qua HTTPS nhưng một hoặc nhiều URL được định cấu hình là HTTP. Trình duyệt chặn các trang HTTPS gọi API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Khắc phục: phân phối máy chủ phương tiện hoặc điểm cuối proxy của bạn qua HTTPS hoặc chỉ tải Moonfin qua HTTP trên các mạng cục bộ đáng tin cậy.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Không phát hiện thấy cấu hình nội dung hỗn hợp rõ ràng nào từ cài đặt thời gian chạy hiện tại.';

  @override
  String get webDiagnosticsCorsChecklist => 'Danh sách kiểm tra CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Cho phép nguồn gốc trình duyệt trong Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Bao gồm Ủy quyền, X-Emby-Authorization và X-Emby-Token trong Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Hiển thị Phạm vi nội dung và Phạm vi chấp nhận cho hành vi phát trực tuyến và tìm kiếm.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Trả về 204 cho các yêu cầu preflight của OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Đoạn tiêu đề ví dụ (kiểu nginx)';

  @override
  String get note => 'Ghi chú';

  @override
  String get webDiagnosticsNonWebNote =>
      'Tuyến chẩn đoán này dành cho các bản dựng web. Nếu bạn thấy điều này trên nền tảng khác thì những bước kiểm tra này có thể không áp dụng.';

  @override
  String get backToServerSelect => 'Quay lại máy chủ Chọn';

  @override
  String get signOutAllUsers => 'Đăng xuất tất cả người dùng';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Quyền sử dụng micrô bị từ chối vĩnh viễn. Kích hoạt nó trong cài đặt hệ thống.';

  @override
  String get voiceSearchPermissionRequired =>
      'Cần có sự cho phép của micrô để tìm kiếm bằng giọng nói.';

  @override
  String get voiceSearchNoMatch => 'Không nắm bắt được điều đó. Hãy thử lại.';

  @override
  String get voiceSearchNoSpeechDetected =>
      'Không phát hiện thấy giọng nói nào.';

  @override
  String get voiceSearchMicrophoneError => 'Lỗi micro.';

  @override
  String get voiceSearchNeedsInternet =>
      'Tìm kiếm bằng giọng nói cần có internet.';

  @override
  String get voiceSearchServiceBusy => 'Dịch vụ thoại đang bận. Hãy thử lại.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Quyền sử dụng micrô bị từ chối vĩnh viễn.';

  @override
  String get microphonePermissionDenied => 'Quyền sử dụng micrô bị từ chối.';

  @override
  String get speechRecognitionUnavailable =>
      'Tính năng nhận dạng giọng nói không khả dụng trên thiết bị này.';

  @override
  String get openIosRoutePicker => 'Mở bộ chọn tuyến đường iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Công cụ chọn tuyến AirPlay không khả dụng trên thiết bị này.';

  @override
  String get videos => 'Video';

  @override
  String get programs => 'Chương trình';

  @override
  String get songs => 'Bài hát';

  @override
  String get photoAlbums => 'Album ảnh';

  @override
  String get photos => 'Ảnh';

  @override
  String get people => 'Mọi người';

  @override
  String get recentlyReleasedEpisodes => 'Các tập phát hành gần đây';

  @override
  String get watchAgain => 'Xem lại';

  @override
  String get guestAppearances => 'Khách mời xuất hiện';

  @override
  String get appearancesSeerr => 'Xuất hiện (Seerr)';

  @override
  String get crewContributionsSeerr => 'Đóng góp của ê-kíp (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Xem cùng nhóm';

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
  String get watchPartyType => 'Kiểu';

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
  String get disk => 'Đĩa';

  @override
  String get openInBrowser => 'Mở trong trình duyệt';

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
    return '+$count thêm';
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
  String get achievementsDailyQuests => 'Hằng ngày';

  @override
  String get achievementsWeeklyQuests => 'hàng tuần';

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
  String get achievementsAppearance => 'Giao diện';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Tựa đề';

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
  String get achievementsStatsWatched => 'Đã xem';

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
  String get achievementsStatUsers => 'Người dùng';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Hoạt động';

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
  String get friendsDecline => 'Sự suy sụp';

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
  String get chatGroupName => 'Tên nhóm';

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
  String get chatAdmin => 'Quản trị viên';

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
  String get chatLeave => 'Rời khỏi nhóm';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Tạo nhóm';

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
      'Trình duyệt nhúng không có sẵn trên nền tảng này.';

  @override
  String get adminRestartServerConfirmation =>
      'Bạn có chắc chắn muốn khởi động lại máy chủ không?';

  @override
  String get adminShutdownServerConfirmation =>
      'Bạn có chắc chắn muốn tắt máy chủ không? Bạn sẽ cần phải khởi động lại nó bằng tay.';

  @override
  String get internal => 'Nội bộ';

  @override
  String get idle => 'Nhàn rỗi';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Không tìm thấy người dùng nào';

  @override
  String get adminNoUsersMatchSearch =>
      'Không có người dùng nào phù hợp với tìm kiếm của bạn';

  @override
  String get adminNoDevicesFound => 'Không tìm thấy thiết bị nào';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Không có thiết bị nào phù hợp với bộ lọc hiện tại';

  @override
  String get remoteAccess => 'Truy cập từ xa';

  @override
  String get localOnly => 'Chỉ địa phương';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Không tải được phân tích phương tiện';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Phân tích kết hợp trên tất cả các thư viện phương tiện.';

  @override
  String get analyticsTopArtists => 'Nghệ sĩ hàng đầu';

  @override
  String get analyticsTopAuthors => 'tác giả hàng đầu';

  @override
  String get analyticsTopContributors => 'Những người đóng góp hàng đầu';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Thư viện',
      one: '1 Thư viện',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Hiện chưa có tổng số phương tiện được lập chỉ mục cho lựa chọn này.';

  @override
  String get analyticsLibraryDetails => 'Chi tiết thư viện';

  @override
  String get analyticsLibraryBreakdown => 'Phân tích thư viện';

  @override
  String get analyticsNoLibrariesAvailable => 'Không có thư viện có sẵn.';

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
  String get adminServerAdministrationTitle => 'Quản trị máy chủ';

  @override
  String get adminServerPathData => 'dữ liệu';

  @override
  String get adminServerPathImageCache => 'Bộ đệm hình ảnh';

  @override
  String get adminServerPathCache => 'Bộ nhớ đệm';

  @override
  String get adminServerPathLogs => 'Nhật ký';

  @override
  String get adminServerPathMetadata => 'Siêu dữ liệu';

  @override
  String get adminServerPathTranscode => 'Chuyển mã';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Không có đường dẫn máy chủ nào được máy chủ này trả về.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% đã sử dụng';
  }

  @override
  String get userActivity => 'Hoạt động của người dùng';

  @override
  String get systemEvents => 'Sự kiện hệ thống';

  @override
  String get needsAttention => 'Cần chú ý';

  @override
  String get homeVideos => 'Trang chủ Video';

  @override
  String get mixedContent => 'Nội dung hỗn hợp';

  @override
  String get homeVideosAndPhotos => 'Trang chủ Video & Hình ảnh';

  @override
  String get mixedMoviesAndShows => 'Phim và chương trình tổng hợp';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Không tìm thấy bản ghi nào';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Không tìm thấy trang hình ảnh nào trong kho lưu trữ .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Trình kết xuất được nhúng không thành công ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Trình kết xuất EPUB không thành công ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Thiếu tệp cục bộ cho trình đọc: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status trong khi mở dữ liệu sách từ $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Không có điểm cuối sách có thể đọc được';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Định dạng lưu trữ truyện tranh không được hỗ trợ: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Plugin trích xuất CBR không có sẵn trên nền tảng này.';

  @override
  String get failedToExtractCbrArchive =>
      'Không thể giải nén kho lưu trữ .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Trích xuất CB7 không có sẵn trên nền tảng này.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Plugin trích xuất CB7 không có sẵn trên nền tảng này.';

  @override
  String get autoHdrSwitching => 'Tự động chuyển đổi HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Tự động bật HDR để phát lại video HDR và ​​khôi phục chế độ hiển thị khi thoát.';

  @override
  String get whenFullscreen => 'Khi toàn màn hình';

  @override
  String get changeArtwork => 'Đổi ảnh bìa';

  @override
  String get missing => 'Chưa có';

  @override
  String get clearAllArtworkButton => 'Xóa toàn bộ ảnh bìa?';

  @override
  String get clearAllArtworkWarning =>
      'Bạn có chắc muốn xóa toàn bộ ảnh bìa đã tải xuống không?';

  @override
  String get confirmClear => 'Xác nhận xóa';

  @override
  String confirmClearMessage(String itemType) {
    return 'Bạn có chắc muốn xóa $itemType này không?';
  }

  @override
  String get uploadButton => 'Tải lên?';

  @override
  String get resolutionLabel => 'Độ phân giải: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Chỉ hiển thị ảnh bìa theo ngôn ngữ giao diện';

  @override
  String get confirmClearAll => 'Xác nhận xóa tất cả';

  @override
  String get imageUploadSuccess => 'Đã tải hình ảnh lên thành công!';

  @override
  String imageUploadFailed(String error) {
    return 'Không tải được hình ảnh lên: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Không đặt được hình ảnh: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Không xóa được hình ảnh: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Không xóa được toàn bộ ảnh bìa: $error';
  }

  @override
  String get yes => 'Có';

  @override
  String get posterCategory => 'Áp phích';

  @override
  String get backdropsCategory => 'Ảnh nền';

  @override
  String get bannerCategory => 'Biểu ngữ';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Hình thu nhỏ';

  @override
  String get artCategory => 'Ảnh minh họa';

  @override
  String get discArtCategory => 'Ảnh mặt đĩa';

  @override
  String get screenshotCategory => 'Ảnh chụp màn hình';

  @override
  String get boxCoverCategory => 'Bìa hộp';

  @override
  String get boxRearCoverCategory => 'Bìa sau hộp';

  @override
  String get menuArtCategory => 'Ảnh menu';

  @override
  String get confirmItemPoster => 'áp phích';

  @override
  String get confirmItemBackdrop => 'ảnh nền';

  @override
  String get confirmItemBanner => 'biểu ngữ';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'hình thu nhỏ';

  @override
  String get confirmItemArt => 'ảnh minh họa';

  @override
  String get confirmItemDiscArt => 'ảnh mặt đĩa';

  @override
  String get confirmItemScreenshot => 'ảnh chụp màn hình';

  @override
  String get confirmItemBoxCover => 'bìa hộp';

  @override
  String get confirmItemBoxRearCover => 'bìa sau hộp';

  @override
  String get confirmItemMenuArt => 'ảnh menu';

  @override
  String get resolutionAll => 'Tất cả';

  @override
  String get resolutionHigh => 'Cao (1080p+)';

  @override
  String get resolutionMedium => 'Trung bình (720p)';

  @override
  String get resolutionLow => 'Thấp (<720p)';

  @override
  String get sources => 'Nguồn';

  @override
  String get audiobookChapters => 'Chương';

  @override
  String get audiobookBookmarks => 'Dấu trang';

  @override
  String get audiobookNotes => 'Ghi chú';

  @override
  String get audiobookQueue => 'Hàng đợi';

  @override
  String get audiobookTimeline => 'Dòng thời gian';

  @override
  String get audiobookTimelineEmpty => 'Dòng thời gian trống';

  @override
  String get audiobookFocusedTimeline => 'Dòng thời gian thu hẹp';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Xuất dấu trang';

  @override
  String get audiobookExportNotes => 'Xuất ghi chú';

  @override
  String get audiobookExportAll => 'Xuất tất cả';

  @override
  String audiobookExportSuccess(String path) {
    return 'Đã xuất tới $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Xuất thất bại: $error';
  }

  @override
  String get audiobookLyrics => 'Lời bài hát';

  @override
  String get audiobookAddBookmark => 'Thêm dấu trang';

  @override
  String get audiobookAddNote => 'Thêm ghi chú';

  @override
  String get audiobookEditNote => 'Sửa ghi chú';

  @override
  String get audiobookNoteHint => 'Viết ghi chú cho khoảnh khắc này';

  @override
  String get audiobookSleepTimer => 'Hẹn giờ tắt';

  @override
  String get audiobookSleepOff => 'Tắt';

  @override
  String get audiobookSleepEndOfChapter => 'Hết chương';

  @override
  String get audiobookSleepCustom => 'Tùy chỉnh';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Còn $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
      one: '1 phút',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Tốc độ phát';

  @override
  String get audiobookRemainingTime => 'Còn lại';

  @override
  String get audiobookElapsedTime => 'Đã phát';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Lùi $seconds giây';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Tiến $seconds giây';
  }

  @override
  String get audiobookPreviousChapter => 'Chương trước';

  @override
  String get audiobookNextChapter => 'Chương sau';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Chương $current trên $total';
  }

  @override
  String get audiobookNoChapters => 'Không có chương';

  @override
  String get audiobookNoBookmarks => 'Chưa có dấu trang nào';

  @override
  String get audiobookNoNotes => 'Chưa có ghi chú nào';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Đã thêm dấu trang tại $position';
  }

  @override
  String get audiobookSpeedReset => 'Đặt lại về 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Lưu';

  @override
  String get audiobookCancel => 'Hủy';

  @override
  String get audiobookDelete => 'Xóa';

  @override
  String get subtitlePreferencesDescription =>
      'Thay đổi chế độ phụ đề, ngôn ngữ mặc định, giao diện và các tùy chọn kết xuất.';

  @override
  String get subtitleRendering => 'Kết xuất phụ đề';

  @override
  String get displayOptions => 'Tùy chọn hiển thị';

  @override
  String get releaseDateAscending => 'Ngày phát hành (Tăng dần)';

  @override
  String get releaseDateDescending => 'Ngày phát hành (Giảm dần)';

  @override
  String get groupContributions => 'Nhóm các đóng góp';

  @override
  String get groupMultipleRoles => 'Nhóm nhiều vai trò';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Cảnh báo quyền ghi vào thư viện';

  @override
  String get libraryWriteAccessHowToFix => 'Cách khắc phục:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Cấp quyền ghi cho người dùng dịch vụ Jellyfin (ví dụ: jellyfin hoặc PUID/PGID của Docker) đối với các thư mục thư viện phương tiện của bạn trên máy chủ.\n\n2. Hoặc vào Bảng điều khiển Jellyfin -> Thư viện, sửa thư viện này và tắt \'Save artwork into media folders\' để lưu ảnh bìa trong cơ sở dữ liệu nội bộ của Jellyfin.';

  @override
  String get dismiss => 'Bỏ qua';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Thư viện \"$libraryName\" của bạn được cấu hình để lưu ảnh bìa trực tiếp vào thư mục phương tiện (tùy chọn \'Save artwork into media folders\' đang bật). Tuy nhiên, Jellyfin đã kiểm tra quyền ghi và không có quyền ghi tệp vào thư mục này:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Có vẻ Jellyfin không cập nhật được ảnh bìa. Thư viện của bạn được cấu hình để lưu ảnh bìa trực tiếp vào thư mục phương tiện (tùy chọn \'Save artwork into media folders\' đang bật). Lỗi này thường xảy ra khi tiến trình máy chủ Jellyfin không có quyền ghi tệp vào các thư mục phương tiện của bạn.';

  @override
  String get replay => 'Phát lại';

  @override
  String get fileInformation => 'Thông tin tệp';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Kích thước: $size  •  Định dạng: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Hiện tất cả ($count) bản âm thanh';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Hiện tất cả ($count) bản phụ đề';
  }

  @override
  String get checkingDirectPlay => 'Đang kiểm tra khả năng Phát trực tiếp...';

  @override
  String get directPlayCapabilityLabel => 'Khả năng Phát trực tiếp: ';

  @override
  String get forced => 'Bắt buộc';

  @override
  String get transcodeContainerNotSupported =>
      'Trình phát không hỗ trợ định dạng vùng chứa này.';

  @override
  String get transcodeVideoCodecNotSupported => 'Không hỗ trợ codec video này.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Không hỗ trợ codec âm thanh này.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Không hỗ trợ định dạng phụ đề này (cần ghi đè vào hình).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Không hỗ trợ hồ sơ âm thanh này.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Không hỗ trợ hồ sơ video này.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Không hỗ trợ cấp độ video này.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Thiết bị này không hỗ trợ độ phân giải video này.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Không hỗ trợ độ sâu bit của video này.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Không hỗ trợ tốc độ khung hình của video này.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Tốc độ bit của tệp vượt quá giới hạn truyền của trình phát.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Tốc độ bit video vượt quá giới hạn truyền.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Tốc độ bit âm thanh vượt quá giới hạn truyền.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Không hỗ trợ số kênh âm thanh này.';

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
  String get sortAlphabetical => 'Theo bảng chữ cái';

  @override
  String get sortReleaseAscending => 'Thứ tự phát hành (Tăng dần)';

  @override
  String get sortReleaseDescending => 'Thứ tự phát hành (Giảm dần)';

  @override
  String get sortCustomDragDrop => 'Tùy chỉnh (Kéo và thả)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Tùy chọn sắp xếp danh sách phát';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Đặt lại sắp xếp';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Xem lại S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Danh sách phát xem lại';

  @override
  String get noSubtitlesFound => 'Không tìm thấy phụ đề.';

  @override
  String get adminControls => 'Điều khiển quản trị';

  @override
  String get impellerRendering => 'Công cụ kết xuất (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller là bộ kết xuất GPU hiện đại của Flutter, cho hoạt ảnh mượt hơn và ít giật hơn. Trên một số hộp TV và GPU đời cũ, nó có thể gây lỗi hiển thị hoặc video đen; hãy Tắt nếu bạn gặp tình trạng đó. Tự động sẽ chọn mặc định phù hợp nhất cho thiết bị của bạn. Khởi động lại Moonfin để áp dụng.';

  @override
  String get impellerAuto => 'Tự động';

  @override
  String get impellerOn => 'Bật';

  @override
  String get impellerOff => 'Tắt';

  @override
  String get impellerRestartTitle => 'Cần khởi động lại';

  @override
  String get impellerRestartMessage =>
      'Moonfin cần khởi động lại để đổi công cụ kết xuất. Hãy đóng ứng dụng ngay bây giờ, sau đó mở lại để áp dụng.';

  @override
  String get impellerCloseNow => 'Đóng ứng dụng ngay';

  @override
  String get adminRefreshLibrary => 'Làm mới thư viện';

  @override
  String get adminRefreshAllLibraries => 'Làm mới tất cả thư viện';

  @override
  String get adminRepoSortDateOldest => 'Ngày thêm (Cũ nhất trước)';

  @override
  String get adminRepoSortDateNewest => 'Ngày thêm (Mới nhất trước)';

  @override
  String get adminRepoSortNameAsc => 'Theo bảng chữ cái (A đến Z)';

  @override
  String get adminRepoSortNameDesc => 'Theo bảng chữ cái (Z đến A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Đang tải phân tích máy chủ... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Theo nguồn';

  @override
  String get imdbTop250Movies => '250 phim hàng đầu trên IMDb';

  @override
  String get imdbTop250TvShows => '250 chương trình TV hàng đầu trên IMDb';

  @override
  String get imdbMostPopularMovies => 'Phim phổ biến nhất trên IMDb';

  @override
  String get imdbMostPopularTvShows =>
      'Chương trình TV phổ biến nhất trên IMDb';

  @override
  String get imdbLowestRatedMovies => 'Phim bị đánh giá thấp nhất trên IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Phim tiếng Anh được đánh giá cao nhất trên IMDb';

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
  String get playlistTypeVideo => 'Băng hình';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Sách nói';

  @override
  String get playlistTypeBook => 'Sách';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Danh sách phát âm thanh';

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
  String get filterExtras => 'Nội dung thêm';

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
  String get seerrOriginalLanguage => 'Ngôn ngữ gốc';

  @override
  String get seerrRuntime => 'Thời gian chạy';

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
  String get setupStyleClassic => 'Cổ điển';

  @override
  String get setupStyleModern => 'Hiện đại';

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
  String get setupStylePremiere => 'Buổi ra mắt';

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
  String get autoDownloadKeepAll => 'Tất cả';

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
  String get autoDownloadDeleteNever => 'Không bao giờ';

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
  String get downloadNotificationRunning => 'Đang tải xuống';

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
  String get animationSpeedMedium => 'Trung bình';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Tắt';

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
  String get bottomNavbarTabsAutomatic => 'Tự động';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'Có sẵn';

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
  String get integrations => 'Tích hợp';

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
  String get settingsAdvancedSection => 'Trình độ cao';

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
  String get playlistSortReleaseDate => 'Ngày phát hành';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Thời gian chạy';

  @override
  String get playlistSortLastPlayed => 'Chơi lần cuối';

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
  String get librarySortGenre => 'thể loại';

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
  String get detailsBackdropFit => 'Phù hợp';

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
  String get recordPromptNow => 'Hiện nay';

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
  String get siloApproveSignInApprove => 'Chấp thuận';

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
  String get calendarSettingsView => 'Xem';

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
  String get calendarSettingsSpecials => 'Khuyến mãi';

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
  String get calendarSettingsColorByType => 'Kiểu';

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
  String get calendarSettingsActions => 'hành động';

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
  String get afterHoursPlay => 'Phát';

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
  String get afterHoursStart => 'Bắt đầu';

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
  String get afterHoursCastStatic => 'Cố định';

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
  String get topNavbarStyleClassic => 'Cổ điển';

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
  String get sidebarStyleClassic => 'Cổ điển';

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
  String get sharedKeep => 'Giữ';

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
  String get originalTitleModeOff => 'Tắt';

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
  String get readerThemeOriginal => 'Nguyên bản';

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
  String get readerFontBook => 'Sách';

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
