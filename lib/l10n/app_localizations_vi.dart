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
  String get animeMarkerMixed => 'Hỗn hợp';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Phụ đề';

  @override
  String get animeMarkerDubbed => 'Lồng tiếng';

  @override
  String get animeMarkerSubbedAndDubbed => 'Phụ đề/Lồng tiếng';

  @override
  String get animeMarkerSubbedShort => 'Phụ đề';

  @override
  String get animeMarkerDubbedShort => 'Lồng tiếng';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Phụ đề/Lồng tiếng';

  @override
  String get animeMarkerPending => 'Chưa giải quyết';

  @override
  String get animeMarkerRecap => 'Tóm tắt';

  @override
  String get interfaceLanguage => 'Ngôn ngữ giao diện';

  @override
  String get systemLanguageDefault => 'Mặc định của hệ thống';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signingIn => 'Đang đăng nhập...';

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
      'Hoặc quét mã này bằng điện thoại đã đăng nhập vào máy chủ của bạn';

  @override
  String get quickConnectTapOrScanHint =>
      'Chạm để phê duyệt trong trình duyệt, hoặc quét mã này bằng thiết bị khác';

  @override
  String get timesUpTitle => 'Hết giờ';

  @override
  String get timesUpMessage => 'Tài khoản này hiện không khả dụng.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Tài khoản của $name hiện không khả dụng.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Quay lại sau $minutes phút',
      one: 'Quay lại sau 1 phút',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Bạn có thể dùng lại hôm nay lúc $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Bạn có thể dùng lại ngày mai lúc $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Bạn có thể dùng lại vào $day lúc $time.';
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
      'Hiện không thể đăng nhập bằng tài khoản này. Tài khoản có thể đang ngoài khung giờ cho phép, bị khóa hoặc đã bị vô hiệu hóa. Hãy thử lại sau hoặc liên hệ quản trị viên.';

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
  String get signedInOnThisDevice => 'Đã đăng nhập trên thiết bị này';

  @override
  String get pinRequired => 'Yêu cầu mã PIN';

  @override
  String get passwordRequired => 'Yêu cầu mật khẩu';

  @override
  String continueAsUser(String name) {
    return 'Tiếp tục với $name';
  }

  @override
  String switchToUser(String name) {
    return 'Chuyển sang $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Đã đăng nhập với tên $user trên $server';
  }

  @override
  String get accountActive => 'Tích cực';

  @override
  String get profilePictureChange => 'Đổi ảnh';

  @override
  String get profilePictureRemove => 'Xóa ảnh';

  @override
  String get profilePictureEditHint => 'Đổi ảnh hồ sơ';

  @override
  String profilePictureUnsupported(String server) {
    return 'Không thể dùng ảnh này làm ảnh hồ sơ trên $server';
  }

  @override
  String get profilePictureFailed => 'Không thể cập nhật ảnh hồ sơ';

  @override
  String get avatarPickerTitle => 'Chọn ảnh đại diện';

  @override
  String get avatarPickerSubtitle =>
      'Đây sẽ là ảnh hồ sơ của bạn trên máy chủ này.';

  @override
  String get avatarPickerPeople => 'Mọi người';

  @override
  String get avatarPickerAnimals => 'Động vật';

  @override
  String get avatarPickerUse => 'Dùng ảnh đại diện này';

  @override
  String get avatarPickerUpdated => 'Đã cập nhật ảnh hồ sơ';

  @override
  String get avatarPickerUploadPhoto => 'Tải ảnh lên';

  @override
  String get avatarPickerNow => 'Hiện nay';

  @override
  String get avatarPickerNew => 'Mới';

  @override
  String get avatarPickerYourPicture => 'Ảnh hiện tại của bạn';

  @override
  String get avatarPickerKeepCurrent => 'Giữ ảnh hiện tại';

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
    return 'Dùng cho nhạc, sách và danh sách phát khi bố cục của $themeName đang bật';
  }

  @override
  String get detailScreenStyleMoonfin => 'Cổ điển';

  @override
  String get detailScreenStyleModern => 'Hiện đại';

  @override
  String get detailScreenStyleSpotlight => 'Tiêu điểm';

  @override
  String get spotlightMoreActions => 'Thao tác khác';

  @override
  String get spotlightCastCrewStudios => 'Diễn viên, ê-kíp và hãng phim';

  @override
  String get spotlightChaptersExtras => 'Chương và nội dung bổ sung';

  @override
  String get spotlightFileDetails => 'Chi tiết tệp';

  @override
  String get spotlightSimilarRecommendations => 'Tương tự và đề xuất';

  @override
  String get spotlightSeasonsEpisodes => 'Mùa và tập';

  @override
  String get spotlightMoreEpisodes => 'Các tập khác';

  @override
  String get spotlightFilmography => 'Tác phẩm đã tham gia';

  @override
  String get spotlightCollectionsCard => 'Bộ sưu tập';

  @override
  String get spotlightPlaylistOrder => 'Thứ tự danh sách phát';

  @override
  String get spotlightMoviesAndShows => 'Phim lẻ & phim bộ';

  @override
  String get spotlightSimilarSeerr => 'Tương tự (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Đề xuất (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người',
      one: '1 người',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thông tin',
      one: '1 thông tin',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thẻ',
      one: '1 thẻ',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hãng phim',
      one: '1 hãng phim',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chương',
      one: '1 chương',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nội dung bổ sung',
      one: '1 nội dung bổ sung',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mùa',
      one: '1 mùa',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tập',
      one: '1 tập',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phim lẻ',
      one: '1 phim lẻ',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phim bộ',
      one: '1 phim bộ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bản nhạc',
      one: '1 bản nhạc',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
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
      other: '$count bộ sưu tập',
      one: '1 bộ sưu tập',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tựa phim',
      one: '1 tựa phim',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Tối giản';

  @override
  String get detailScreenStyleStage => 'Sân khấu';

  @override
  String get detailScreenStylePremiere => 'Buổi ra mắt';

  @override
  String get detailScreenStyleQuickLook => 'Xem nhanh';

  @override
  String get detailScreenStyleFrost => 'Kính mờ';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Mở trang đầy đủ';

  @override
  String get quickLookBackToClose => 'Quay lại để đóng';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played/$total';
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
  String get detailShowFullDate => 'Hiển thị ngày đầy đủ';

  @override
  String get detailShowFullDateSubtitle =>
      'Hiển thị đầy đủ ngày phát hành hoặc ngày phát sóng thay vì chỉ hiển thị năm trên trang chi tiết';

  @override
  String get recommendationSystem => 'Hệ thống gợi ý';

  @override
  String get recommendationSystemSubtitle =>
      'Dùng thuật toán Moonfin Gợi ý dựa trên thư viện cục bộ hoặc Chỉ số tương đồng trực tuyến của TMDb. Lưu ý: Gợi ý trực tuyến cần tích hợp Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Gợi ý';

  @override
  String get recommendationSystemJellyfin => 'Đề xuất từ máy chủ';

  @override
  String get recommendationSystemTmdb => 'Độ tương đồng TMDb';

  @override
  String get recommendationSystemHybrid => 'Kết hợp';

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
  String get appIcon => 'Biểu tượng ứng dụng';

  @override
  String get appIconClassic => 'Cổ điển';

  @override
  String get appIconDeepSea => 'Biển sâu';

  @override
  String get appIconPearl => 'Ngọc trai';

  @override
  String get appIconAurora => 'Cực quang';

  @override
  String get appIconDusk => 'Hoàng hôn';

  @override
  String get appIconEmber => 'Than hồng';

  @override
  String get appIconLagoon => 'Đầm xanh';

  @override
  String get appIconGilded => 'Mạ vàng';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Than chì';

  @override
  String get appIconBlossom => 'Cánh hoa';

  @override
  String get appIconStarlight => 'Ánh sao';

  @override
  String get appIconAndroidCloses =>
      'Moonfin sẽ đóng để đổi biểu tượng. Hãy mở lại ứng dụng từ biểu tượng mới.';

  @override
  String get interfaceStyleAutomatic => 'Tự động';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Bố cục giao diện';

  @override
  String get interfaceLayoutSubtitle =>
      'Ghi đè bố cục tự nhận diện nếu thiết bị này bị nhận sai. Khởi động lại Moonfin để áp dụng thay đổi.';

  @override
  String get interfaceLayoutAutomatic => 'Tự động';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Máy tính để bàn';

  @override
  String get interfaceLayoutPhone => 'Điện thoại';

  @override
  String get glassQuality => 'Chất lượng hiệu ứng kính';

  @override
  String get oledMode => 'Chế độ OLED';

  @override
  String get oledModeSubtitle =>
      'Tăng độ sâu màu đen và làm sống động hình ảnh. Tốt nhất trên màn hình OLED.';

  @override
  String get oledModeSubtle => 'Nhẹ';

  @override
  String get oledModeVivid => 'Sống động';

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
      'Tự động đánh giá thiết bị này và giảm tải trên thiết bị ít bộ nhớ, giúp lưu ít hình ảnh hơn trong bộ nhớ và giữ trailer ở dạng ảnh tĩnh. Có hiệu lực đầy đủ trong lần mở tiếp theo.';

  @override
  String get performanceModeAuto => 'Tự động';

  @override
  String get performanceModeStandard => 'Tiêu chuẩn';

  @override
  String get performanceModeReduced => 'Giảm bớt';

  @override
  String get rendererMode => 'Trình kết xuất';

  @override
  String get rendererModeSubtitle =>
      'Tự động dùng Impeller trên các thiết bị chạy mượt công nghệ này và dùng Skia cho các thiết bị còn lại. Chọn Skia nếu hoạt ảnh hoặc video hiển thị lỗi. Có hiệu lực trong lần mở tiếp theo.';

  @override
  String get rendererModeAuto => 'Tự động';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Đang tắt vì Hiệu năng của thiết bị này đang đặt ở mức Giảm';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Chuyển đổi giữa Moonfin và Neon Pulse mà không cần khởi động lại ứng dụng';

  @override
  String get customThemeTitle => 'Chủ đề tùy chỉnh';

  @override
  String get customThemeSubtitle =>
      'Chủ đề tùy chỉnh thay đổi các thành phần giao diện trên toàn Moonfin. Hãy chọn một tùy chọn hợp với phong cách của bạn.';

  @override
  String get keyboardStyle => 'Kiểu bàn phím';

  @override
  String get keyboardStyleDescription =>
      'Hệ thống dùng bàn phím có sẵn của TV. Cổ điển là bàn phím gốc của Moonfin. Kính mờ có dạng bảng mờ với các phím lớn hơn. Gắn dưới phủ kín phần đáy màn hình và hiển thị nội dung bạn gõ phía trên các phím.';

  @override
  String get keyboardStyleNative => 'Hệ thống';

  @override
  String get keyboardStyleClassic => 'Cổ điển';

  @override
  String get keyboardStyleGlass => 'Kính';

  @override
  String get keyboardStyleDocked => 'Gắn cạnh dưới';

  @override
  String get keyboardSpace => 'dấu cách';

  @override
  String get keyboardHoldForAccents => 'giữ để gõ dấu';

  @override
  String get keyboardClose => 'đóng';

  @override
  String get controller => 'Tay cầm';

  @override
  String get gamepadNavigation => 'Điều hướng bằng tay cầm';

  @override
  String get gamepadNavigationDescription =>
      'Cho phép tay cầm chơi game đang kết nối di chuyển tiêu điểm và chọn mục';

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
  String get signInWithPlex => 'Đăng nhập bằng Plex';

  @override
  String get plexLinkInstructions =>
      'Truy cập plex.tv/link trên thiết bị bất kỳ và nhập mã này';

  @override
  String get plexOpenLink => 'Mở plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Đang chờ bạn phê duyệt mã...';

  @override
  String get plexSignInWithPassword => 'Đăng nhập bằng mật khẩu';

  @override
  String get plexVerificationCode => 'Mã xác minh';

  @override
  String get plexNoServers =>
      'Không tìm thấy máy chủ Plex nào trong tài khoản này';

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
  String get gameOrientation => 'Hướng chơi game';

  @override
  String get gameOrientationSubtitle => 'Hướng màn hình khi chơi game';

  @override
  String get landscape => 'Ngang';

  @override
  String get portrait => 'Dọc';

  @override
  String get gameEmulatorSettings => 'Cài đặt trình giả lập';

  @override
  String get gameNoCoreOptions =>
      'Nhân này không có tùy chọn nào để điều chỉnh.';

  @override
  String get gameHoldToOpenMenu => 'Giữ để mở menu';

  @override
  String get gameKeepPlaying => 'Tiếp tục chơi';

  @override
  String get gameSaveAndExit => 'Lưu và thoát';

  @override
  String get gameExitGame => 'Thoát game';

  @override
  String get gameSavingBeforeExit => 'Đang lưu…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Không thể lưu trạng thái. Vẫn đang chơi.';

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
  String get seriesStatusUnreleased => 'Chưa phát sóng';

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
  String get uiScaleGrandparents => 'Ông bà';

  @override
  String get uiScaleGreatGrandparents => 'Ông bà cố';

  @override
  String get scrollDirection => 'Hướng cuộn';

  @override
  String get scrollDirectionVertical => 'Dọc';

  @override
  String get scrollDirectionHorizontal => 'Ngang';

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
  String get scrollToTop => 'Cuộn lên đầu';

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
  String get latestComics => 'Truyện tranh mới nhất';

  @override
  String get comics => 'Truyện tranh';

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
  String get bookFormatComic => 'Truyện tranh';

  @override
  String get noBooksFound => 'Không tìm thấy sách nào cho tác giả này.';

  @override
  String get noBooksFoundDescription =>
      'Thư viện này chưa có sách, sách nói hoặc truyện tranh nào.';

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
  String get additionalParts => 'Các phần bổ sung';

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
  String get finalizingDownload => 'Đang hoàn tất…';

  @override
  String get queuedDownload => 'Trong hàng chờ';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count mục trong hàng chờ',
      one: 'Còn 1 mục trong hàng chờ',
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
  String get goToAlbumOrArtist => 'Đi đến album hoặc nghệ sĩ';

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
    return 'Thao tác xóa không thành công do lỗi sau: $error';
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
  String get noOtherAudioTracks => 'Không có rãnh âm thanh khác';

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
  String get searchingSubtitles => 'Đang tìm phụ đề…';

  @override
  String get fetchingSubtitles => 'Đang tải phụ đề';

  @override
  String get downloadingSubtitle => 'Đang tải phụ đề…';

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
  String get downloadQualityHigh => 'Cao';

  @override
  String get downloadQualityMedium => 'Trung bình';

  @override
  String get downloadQualityLow => 'Thấp';

  @override
  String get downloadQualityMobile => 'Điện thoại di động';

  @override
  String get originalFileNoReencoding => 'Tệp gốc, không mã hóa lại';

  @override
  String get originalFilesNoReencoding => 'Tệp gốc, không mã hóa lại';

  @override
  String get noEpisodesLoaded => 'Không có tập nào được tải';

  @override
  String get downloadScopeTitle => 'Chọn nội dung tải xuống';

  @override
  String get downloadAllEpisodes => 'Tất cả tập';

  @override
  String get downloadUnwatchedEpisodes => 'Tất cả tập chưa xem';

  @override
  String get downloadAllMovies => 'Tất cả phim lẻ';

  @override
  String get downloadUnwatchedMovies => 'Tất cả phim lẻ chưa xem';

  @override
  String get downloadAllItems => 'Tất cả mục';

  @override
  String get downloadUnwatchedItems => 'Tất cả mục chưa xem';

  @override
  String get downloadScopeLoading => 'Đang tải nội dung...';

  @override
  String get downloadScopeLoadFailed => 'Không thể tải các mục để tải xuống';

  @override
  String downloadEstimateTotal(String size) {
    return 'Tổng ~$size';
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
    return 'Tổng $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count không xác định';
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
  String get starring => 'DIỄN VIÊN CHÍNH';

  @override
  String get directors => 'ĐẠO DIỄN';

  @override
  String get writer => 'BIÊN KỊCH';

  @override
  String get writers => 'BIÊN KỊCH';

  @override
  String get episodeDirector => 'Đạo diễn tập phim';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Đạo diễn tập phim)';
  }

  @override
  String get episodeWriter => 'Biên kịch tập phim';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Biên kịch tập phim)';
  }

  @override
  String get guestStar => 'Diễn viên khách mời';

  @override
  String guestStarWithRole(String role) {
    return '$role (Diễn viên khách mời)';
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
  String get shuffleAll => 'Phát ngẫu nhiên tất cả';

  @override
  String get shuffleAllMusic => 'Phát ngẫu nhiên toàn bộ nhạc';

  @override
  String get carSignInPrompt => 'Đăng nhập Moonfin trên điện thoại của bạn';

  @override
  String get carServerUnreachable => 'Không kết nối được máy chủ của bạn';

  @override
  String get carListenNow => 'Nghe ngay';

  @override
  String get carRecentlyPlayed => 'Phát gần đây';

  @override
  String get carInstantMix => 'Mix nhanh';

  @override
  String downloadsCount(int count) {
    return '$count lượt tải xuống';
  }

  @override
  String get perfectMatch => 'Kết hợp hoàn hảo';

  @override
  String get aiTranslated => 'Dịch bằng AI';

  @override
  String get machineTranslated => 'Dịch máy';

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
  String get playerQueue => 'Hàng chờ phát';

  @override
  String get playerPreviousQueueItem => 'Mục trước trong hàng chờ';

  @override
  String get playerNextQueueItem => 'Mục tiếp theo trong hàng chờ';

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
  String get unknownSize => 'Không rõ dung lượng';

  @override
  String get unknownCodec => 'Codec không xác định';

  @override
  String get playbackInformation => 'Thông tin phát lại';

  @override
  String get showMpvStats => 'Hiện thống kê mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Ẩn thống kê mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Hiện thông số phát';

  @override
  String get hidePlaybackStats => 'Ẩn thông số phát';

  @override
  String get playbackStatsNetworkActivity => 'Hoạt động mạng';

  @override
  String get playbackStatsBufferHealth => 'Tình trạng bộ nhớ đệm';

  @override
  String get playbackStatsBufferMemory => 'Bộ nhớ đệm';

  @override
  String get playbackStatsRebuffers => 'Số lần đệm lại';

  @override
  String get keyboardShortcutsTitle => 'Phím tắt';

  @override
  String get keyboardShortcutsSubtitle =>
      'Phím tắt cho ứng dụng, trình phát video và trình đọc';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Nhấn ? hoặc F1 khi đang phát video để xem danh sách này mà không cần rời trình phát.';

  @override
  String get keyboardShortcutsSectionApp => 'Mọi nơi';

  @override
  String get keyboardShortcutsSectionAppScope => 'Trên mọi màn hình';

  @override
  String get keyboardShortcutsSectionPlayer => 'Trình phát video';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Khi video đang mở, đang phát hoặc tạm dừng';

  @override
  String get keyboardShortcutsSectionReader => 'Trình đọc sách và truyện tranh';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Khi đang đọc sách hoặc truyện tranh';

  @override
  String get keyNameArrowKeys => 'Phím mũi tên';

  @override
  String get keyNameSpace => 'Phím cách';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Phím lùi';

  @override
  String get keyNameDelete => 'Xóa';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Trang chủ';

  @override
  String get keyNameEnd => 'Kết thúc';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Con lăn chuột';

  @override
  String get shortcutMoveFocus => 'Di chuyển giữa các mục';

  @override
  String get shortcutActivate => 'Mở mục đã chọn';

  @override
  String get shortcutGoBack => 'Quay lại';

  @override
  String get shortcutToggleFullscreen => 'Bật hoặc tắt toàn màn hình';

  @override
  String get shortcutQuit => 'Thoát Moonfin';

  @override
  String get shortcutPlayPause => 'Phát hoặc tạm dừng';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Hiện điều khiển, hoặc phát/tạm dừng nếu đang hiện';

  @override
  String get shortcutSeekBack => 'Tua lùi (giữ để tua xa hơn)';

  @override
  String get shortcutSeekForward => 'Tua tới (giữ để tua xa hơn)';

  @override
  String get shortcutVolumeUp => 'Tăng âm lượng';

  @override
  String get shortcutVolumeDown => 'Giảm âm lượng';

  @override
  String get shortcutMute => 'Tắt hoặc bật tiếng';

  @override
  String get shortcutToggleSubtitles => 'Bật hoặc tắt phụ đề';

  @override
  String get shortcutSlower => 'Giảm tốc độ';

  @override
  String get shortcutFaster => 'Tăng tốc độ';

  @override
  String get shortcutPlaybackInfo => 'Hiện thông tin phát';

  @override
  String get shortcutMpvStats => 'Bật hoặc tắt thống kê mpv';

  @override
  String get shortcutRecropBlackBars => 'Cắt lại viền đen';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Thoát toàn màn hình, hoặc dừng nếu không ở chế độ toàn màn hình';

  @override
  String get shortcutHideControls => 'Ẩn điều khiển';

  @override
  String get shortcutStopPlayback => 'Dừng phát';

  @override
  String get shortcutNextItem => 'Mục tiếp theo';

  @override
  String get shortcutPreviousItem => 'Mục trước';

  @override
  String get shortcutSkipSegment =>
      'Bỏ qua giới thiệu hoặc danh đề khi hiển thị';

  @override
  String get shortcutShowShortcuts => 'Hiện danh sách này';

  @override
  String get shortcutNextPage => 'Trang tiếp theo';

  @override
  String get shortcutPreviousPage => 'Trang trước';

  @override
  String get shortcutScrollPage => 'Cuộn trang (sách điện tử)';

  @override
  String get shortcutFirstPage => 'Trang đầu, hoặc đầu chương';

  @override
  String get shortcutLastPage => 'Trang cuối, hoặc cuối chương';

  @override
  String get shortcutZoom => 'Phóng to hoặc thu nhỏ (truyện tranh)';

  @override
  String get shortcutResetZoom => 'Đặt lại mức thu phóng (truyện tranh)';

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
  String get videoRenderer => 'Trình kết xuất video';

  @override
  String get videoRendererDescription =>
      'Cửa sổ gốc cho chuyển động mượt nhất và truyền nguyên vẹn HDR ra màn hình. Hãy thử tùy chọn khác nếu video hiển thị bất thường.';

  @override
  String get videoRendererNativeWindow => 'Cửa sổ gốc (khuyên dùng)';

  @override
  String get videoRendererNativeHdrOnly => 'Chỉ dùng cửa sổ gốc cho HDR';

  @override
  String get videoRendererInApp => 'Trong ứng dụng (cũ)';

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
  String get bookReadingUnavailableTitle => 'Không thể đọc sách trên Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Mở sách bằng Moonfin trên điện thoại, máy tính bảng hoặc máy tính để đọc. Sách nói vẫn phát được tại đây.';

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
  String get noProgramData => 'Không có dữ liệu chương trình';

  @override
  String get liveBadge => 'SỐNG';

  @override
  String get liveTvJumpToLive => 'Chuyển đến trực tiếp';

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
    return 'Lịch ghi hình loạt tiếp theo: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Đã lên lịch ghi hình phim bộ, nhưng lịch phát sóng chưa có tập sắp phát';

  @override
  String get seriesRecordingSkipsShowing =>
      'Lịch ghi hình phim bộ sẽ bỏ qua lượt phát sóng này';

  @override
  String get seriesRecordingEpisodesQuestion => 'Ghi hình những tập nào?';

  @override
  String get seriesRecordingAllEpisodes => 'Tất cả các tập';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Mọi lượt phát, bao gồm cả phát lại';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Các tập chưa ghi hình';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Bỏ qua các tập đã có trong thư viện và chỉ ghi hình mỗi tập một lần';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Chỉ tập mới';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Chỉ phát sóng lần đầu, không phát lại';

  @override
  String get seriesRecordingSettings => 'Cài đặt phim bộ';

  @override
  String get seriesRecordingUpdated => 'Đã cập nhật lịch ghi hình phim bộ';

  @override
  String get failedToUpdateSeriesRecording =>
      'Không thể cập nhật lịch ghi hình phim bộ';

  @override
  String get recordCurrentEpisode => 'Ghi hình tập này';

  @override
  String get recordCurrentProgram => 'Ghi hình chương trình này';

  @override
  String get cancelCurrentRecording => 'Hủy bản ghi này';

  @override
  String get cancelRecordingAction => 'Hủy ghi âm';

  @override
  String get programSetToRecord => 'Chương trình được thiết lập để ghi';

  @override
  String get recordingCancelled => 'Đã hủy ghi âm';

  @override
  String get unableToCreateRecording => 'Không thể tạo bản ghi';

  @override
  String get recordSeries => 'Ghi hình cả loạt';

  @override
  String get seriesSetToRecord => 'Đã đặt lịch ghi hình phim bộ';

  @override
  String get seriesRecordingCancelled => 'Đã hủy ghi hình phim bộ';

  @override
  String get unableToCreateSeriesRecording =>
      'Không thể tạo lịch ghi hình phim bộ';

  @override
  String get watch => 'Xem';

  @override
  String get watchChannelLive => 'Xem kênh trực tiếp';

  @override
  String get liveTvWatchFromStart => 'Xem từ đầu';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Chương trình này đang được ghi hình nên bạn có thể xem từ đầu.';

  @override
  String get close => 'Đóng';

  @override
  String failedToPlayChannel(String name) {
    return 'Không chơi được $name';
  }

  @override
  String get playbackStreamLost =>
      'Quá trình phát đã dừng và không thể khôi phục.';

  @override
  String get playbackVideoUnsupported =>
      'Thiết bị không thể phát định dạng video này. Hãy thử trình phát ngoài.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Đang kết nối lại… ($attempt/$total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Đang khớp màn hình với $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Đang tải luồng phát...';

  @override
  String get playerStoppingPrevious => 'Đang dừng nội dung phát trước...';

  @override
  String get playerRestoringPosition => 'Đang khôi phục vị trí phát...';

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
    return 'Vẫn đang tìm trong $sources';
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
    return 'M$season:T$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Tập $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Tập $first-$last';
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
  String get activeDownloads => 'Đang tải xuống';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used trên $limit';
  }

  @override
  String get savedMediaSelectItems => 'Chọn mục';

  @override
  String get savedMediaNoDownloads => 'Chưa có mục nào được lưu';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Các mục bạn tải xuống sẽ xuất hiện tại đây và phát được khi không có kết nối.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Hiện không có mục nào đang tải xuống';

  @override
  String get savedMediaNoResults =>
      'Không có bản tải xuống nào khớp với tìm kiếm';

  @override
  String get savedMediaPlayFromStart => 'Phát từ đầu';

  @override
  String get savedMediaGoToDetails => 'Xem chi tiết';

  @override
  String get savedMediaDeleteDownload => 'Xóa bản tải xuống';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Xóa $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa $count tập',
      one: 'Xóa 1 tập',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Mở phim bộ';

  @override
  String get savedMediaPlayNextUnwatched => 'Phát tập chưa xem tiếp theo';

  @override
  String get savedMediaRead => 'Đọc';

  @override
  String get savedMediaCancelDownload => 'Hủy tải xuống';

  @override
  String get sortBySize => 'Dung lượng';

  @override
  String get sortByName => 'Tên';

  @override
  String get sortByDateAdded => 'Ngày thêm';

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
  String get settingsSearchHint => 'Tìm kiếm cài đặt';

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
  String get focusColorThemeDefault => 'Mặc định của chủ đề';

  @override
  String get watchedIndicators => 'Các chỉ số đã xem';

  @override
  String get showPosterLabels => 'Nhãn áp phích';

  @override
  String get showPosterLabelsSubtitle =>
      'Hiển thị nhãn trên áp phích, chẳng hạn như 4K hoặc HDR.';

  @override
  String get always => 'Luôn luôn';

  @override
  String get mixedRowsOnly => 'Chỉ hàng hỗn hợp';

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
  String get loadingAnimation => 'Hiệu ứng tải';

  @override
  String get loadingAnimationDescription =>
      'Tùy chỉnh hiệu ứng tải dùng xuyên suốt Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Cấu hình hiệu ứng tải';

  @override
  String get loadingAnimationImage => 'Hình ảnh';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Vòng xoay';

  @override
  String get loadingAnimationImageRunner => 'Người chạy';

  @override
  String get loadingAnimationImageMoonPhases => 'Chu kỳ mặt trăng';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Chu kỳ Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Chu kỳ Neonfin';

  @override
  String get loadingAnimationSize => 'Kích thước hoạt ảnh';

  @override
  String get loadingAnimationSizeThumbnail => 'Hình thu nhỏ';

  @override
  String get loadingAnimationSizeSmall => 'Bé nhỏ';

  @override
  String get loadingAnimationSizeMedium => 'Trung bình';

  @override
  String get loadingAnimationSizeLarge => 'Lớn';

  @override
  String get loadingAnimationPosition => 'Vị trí hoạt ảnh';

  @override
  String get loadingAnimationPositionTopLeft => 'Trên cùng bên trái';

  @override
  String get loadingAnimationPositionTopCenter => 'Trên cùng ở giữa';

  @override
  String get loadingAnimationPositionTopRight => 'Trên cùng bên phải';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Giữa bên trái';

  @override
  String get loadingAnimationPositionMiddle => 'Giữa';

  @override
  String get loadingAnimationPositionMiddleRight => 'Giữa bên phải';

  @override
  String get loadingAnimationPositionBottomLeft => 'Phía dưới bên trái';

  @override
  String get loadingAnimationPositionBottomCenter => 'Chính giữa phía dưới';

  @override
  String get loadingAnimationPositionBottomRight => 'Phía dưới bên phải';

  @override
  String get loadingAnimationPositionBouncing => 'Chuyển động';

  @override
  String get loadingAnimationSpeed => 'Tốc độ hoạt ảnh';

  @override
  String get loadingAnimationSpeedSlow => 'Chậm';

  @override
  String get loadingAnimationSpeedModerate => 'Vừa phải';

  @override
  String get loadingAnimationSpeedFast => 'Nhanh';

  @override
  String get loadingAnimationSpeedUltra => 'Siêu nhanh';

  @override
  String get showLoadingAnimationText => 'Hiển thị văn bản';

  @override
  String get loadingAnimationPreview => 'Xem trước';

  @override
  String get snow => 'Tuyết';

  @override
  String get fireworks => 'Pháo hoa';

  @override
  String get confetti => 'hoa giấy';

  @override
  String get fallingLeaves => 'Lá Rơi';

  @override
  String get seasonalChristmas => 'Giáng sinh';

  @override
  String get seasonalPetals => 'Cánh hoa mùa xuân';

  @override
  String get seasonalFireflies => 'Đom đóm';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Mật độ';

  @override
  String get seasonalDensityLight => 'Nhẹ';

  @override
  String get seasonalDensityNormal => 'Bình thường';

  @override
  String get seasonalDensityHeavy => 'Nhiều';

  @override
  String get seasonalFollower => 'Biểu tượng theo tiêu điểm';

  @override
  String get seasonalFollowerDescription =>
      'Biểu tượng lễ hội, chẳng hạn con trỏ cầu cơ dịp Halloween, sẽ đi theo mục bạn chọn trên Trang chủ';

  @override
  String get seasonalFollowerPointerDescription =>
      'Vật phẩm lễ hội, như con cơ Halloween, sẽ thay thế con trỏ chuột trên Trang chủ';

  @override
  String get seasonalRow => 'Hàng theo mùa';

  @override
  String get seasonalRowDescription =>
      'Hiển thị một hàng phim dịp lễ từ thư viện của bạn, kèm gợi ý từ Seerr khi có sẵn.';

  @override
  String get seasonalRowSubtitle => 'Theo mùa';

  @override
  String get seasonalRowCountry => 'Quốc gia';

  @override
  String get seasonalRowCountryAuto => 'Tự động';

  @override
  String get countryUnitedStates => 'Hoa Kỳ';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Khác';

  @override
  String get seasonalRowHolidays => 'Ngày lễ';

  @override
  String get seasonalRowHolidaysHint =>
      'Bỏ chọn một ngày lễ để ẩn hàng tương ứng.';

  @override
  String get seasonalRowAllYear => 'Hiện quanh năm';

  @override
  String get seasonalRowAllYearDescription =>
      'Hiển thị hàng ngày lễ cả ngoài dịp lễ, luân phiên các ngày lễ đã chọn mỗi ngày.';

  @override
  String get holidayNewYear => 'Năm mới';

  @override
  String get holidayValentines => 'Ngày lễ tình nhân';

  @override
  String get holidayEaster => 'Lễ Phục sinh';

  @override
  String get holidayPride => 'Tháng Tự hào';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Lễ Tạ ơn';

  @override
  String get holidayChristmas => 'Phim Giáng sinh';

  @override
  String get holidayLunarNewYear => 'Tết Nguyên Đán';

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
  String get detailsBackgroundOpacity => 'Độ mờ đục nền';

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
  String get cropBlackBars => 'Cắt viền đen';

  @override
  String get settingsCropBlackBarsDescription =>
      'Phát hiện viền đen có sẵn sau khi bắt đầu phát, cắt bỏ để lấp đầy màn hình. Cắt lại từ nút thu phóng của trình phát.';

  @override
  String get cropBlackBarsRecropInterval => 'Tần suất cắt lại';

  @override
  String get cropBlackBarsOnce => 'Một lần khi bắt đầu';

  @override
  String get cropBlackBarsEverySecond => 'Mỗi giây';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Theo dõi thay đổi tỷ lệ khung hình trong khi phát.';

  @override
  String get playerRecroppingBlackBars => 'Đang cắt lại viền đen';

  @override
  String get playerBlackBarsCropped => 'Đã cắt viền đen';

  @override
  String get playerNoBlackBarsFound => 'Không tìm thấy viền đen';

  @override
  String get playerBlackBarsNotDetected =>
      'Không thể phát hiện viền đen. Hãy thử lại ở cảnh sáng hơn';

  @override
  String get stretch => 'Kéo dài';

  @override
  String get refreshRateSwitching => 'Chuyển đổi tốc độ làm mới';

  @override
  String get disabled => 'Đã tắt';

  @override
  String get manual => 'Thủ công';

  @override
  String get autoDetect => 'Tự động phát hiện';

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
  String get trickplayDisplayStyleSingle => 'Hình thu nhỏ đơn';

  @override
  String get trickplayDisplayStyleStrip => 'Dải phim';

  @override
  String get trickplayModeFull => 'Toàn màn hình';

  @override
  String get trickplaySettingsPreviewHint =>
      'Kéo thanh trượt để xem trước khi tua';

  @override
  String get trickplayPreviewScale => 'Kích thước xem trước';

  @override
  String get trickplayVerticalOffset => 'Khoảng cách với thanh tua';

  @override
  String get trickplayFollowScrubPosition => 'Bám theo vị trí tua';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Bản xem trước di chuyển theo thanh tua khi bạn tua, thay vì cố định ở giữa';

  @override
  String get trickplayPauseWhileScrubbing => 'Tạm dừng khi tua';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Quá trình phát sẽ tạm dừng khi bạn tua và tiếp tục khi bạn nhấn phát. Tắt tùy chọn này để tiếp tục phát và chuyển thẳng đến vị trí mới';

  @override
  String get showDescriptionOnPause => 'Hiển thị mô tả khi tạm dừng';

  @override
  String get dimVideoShowOverview =>
      'Làm mờ video và hiển thị văn bản tổng quan khi bị tạm dừng';

  @override
  String get showChapterMarkers => 'Mốc chương';

  @override
  String get showChapterMarkersDescription =>
      'Đánh dấu vị trí bắt đầu của từng chương trên thanh tua';

  @override
  String get osdLockButton => 'Nút khóa OSD';

  @override
  String get osdLockButtonDescription =>
      'Hiển thị nút khóa chặn đầu vào cảm ứng cho đến khi được nhấn và giữ';

  @override
  String get playerSwipeGestures => 'Vuốt chỉnh âm lượng và độ sáng';

  @override
  String get playerSwipeGesturesDescription =>
      'Vuốt lên hoặc xuống trên trình phát để chỉnh độ sáng bên trái và âm lượng bên phải';

  @override
  String get playerSwipeSeek => 'Vuốt để tua';

  @override
  String get playerSwipeSeekDescription =>
      'Vuốt trái hoặc phải trên trình phát để tua lùi hoặc tới khi ẩn điều khiển';

  @override
  String get invertGestureIndicators => 'Đảo ngược chỉ báo cử chỉ';

  @override
  String get invertGestureIndicatorsDescription =>
      'Hiển thị chỉ báo độ sáng và âm lượng ở cùng phía hoặc phía đối diện với thao tác vuốt';

  @override
  String get gestureIndicatorSame => 'Cùng phía';

  @override
  String get gestureIndicatorInverted => 'Đảo ngược';

  @override
  String get osdButtons => 'Nút trình phát';

  @override
  String get osdButtonsDescription => 'Chọn các nút hiển thị trên trình phát';

  @override
  String get osdButtonsSectionDescription =>
      'Các nút điều khiển phát luôn hiển thị. Mọi mục bên dưới đều do bạn tùy chỉnh và mỗi loại thiết bị sẽ lưu danh sách riêng.';

  @override
  String get detailButtons => 'Nút thao tác';

  @override
  String get detailButtonsDescription =>
      'Chọn các nút hiển thị trên màn hình chi tiết';

  @override
  String get detailButtonsSectionDescription =>
      'Nút Phát luôn ở đầu tiên và các nút đã khóa luôn hiển thị. Mọi mục khác đều do bạn tùy chỉnh và mỗi loại thiết bị sẽ lưu danh sách riêng.';

  @override
  String get actionButtonsOnScreen => 'Số nút thao tác trên màn hình';

  @override
  String get actionButtonsOnScreenDescription =>
      'Tùy chỉnh số nút thao tác hiển thị trước khi thu gọn vào menu Thao tác khác.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage hiển thị tối đa 5 nút, Quick Look là 6 nút và Frost là 5 hoặc 6 nút tùy màn hình. Các nút còn lại nằm trong mục Thêm.';

  @override
  String get actionButtonsOnScreenAuto => 'Tự động (mặc định của chủ đề)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Chỉ phát)';

  @override
  String get actionButtonsOnScreenAll => 'Tất cả (cuộn ngang)';

  @override
  String get detailMetadata => 'Hàng siêu dữ liệu';

  @override
  String get detailMetadataDescription =>
      'Chọn và sắp xếp lại siêu dữ liệu hiển thị trên màn hình chi tiết';

  @override
  String get detailMetadataSectionDescription =>
      'Bật hoặc tắt các mục siêu dữ liệu và sắp xếp thứ tự hiển thị trên màn hình chi tiết. Mỗi loại thiết bị sẽ lưu danh sách riêng.';

  @override
  String get detailMetadataYear => 'Năm phát hành';

  @override
  String get detailMetadataParentalRating => 'Phân loại độ tuổi';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Thời lượng & số mùa';

  @override
  String get detailMetadataStatus => 'Trạng thái loạt phim';

  @override
  String get detailMetadataStatusSubtitle =>
      'Hiển thị trạng thái phim bộ: đang phát sóng, đã kết thúc hoặc sắp trở lại';

  @override
  String get detailMetadataGenres => 'Thể loại';

  @override
  String get detailMetadataSeerrAvailability => 'Tình trạng trên Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Hiển thị trạng thái yêu cầu và tình trạng có sẵn của nội dung từ Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Tập sắp phát sóng';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Dùng Sonarr và TMDB để hiển thị ngày phát hành sắp tới';

  @override
  String get detailSections => 'Mục hiển thị';

  @override
  String get detailSectionsDescription =>
      'Chọn các phần hiển thị trên màn hình chi tiết';

  @override
  String get detailSectionsScreenDescription =>
      'Chỉ liệt kê các mục mà kiểu màn hình chi tiết hiện tại hỗ trợ hiển thị. Việc ẩn một mục sẽ ẩn mục đó ở mọi kiểu màn hình có mục đó.';

  @override
  String get detailSectionGroupHeader => 'Phần đầu trang';

  @override
  String get detailSectionGroupSections => 'Mục hiển thị';

  @override
  String get detailSectionGroupPerson => 'Trang diễn viên & ê-kíp';

  @override
  String get detailSectionGroupCollection => 'Trang bộ sưu tập';

  @override
  String get detailSectionGroupOther => 'Khác';

  @override
  String get detailSectionLogo => 'biểu tượng';

  @override
  String get detailSectionLogoSubtitle =>
      'Hiển thị tiêu đề dạng văn bản khi tắt';

  @override
  String get detailSectionTagline => 'Dòng giới thiệu';

  @override
  String get detailSectionPoster => 'Áp phích';

  @override
  String get detailSectionVersionBadge => 'Huy hiệu phiên bản';

  @override
  String get detailSectionUpNext => 'Tiếp theo';

  @override
  String get detailSectionLyrics => 'Lời bài hát';

  @override
  String get detailSectionCast => 'Truyền';

  @override
  String get detailSectionCastSubtitle => 'Cũng hiển thị trên trang bộ sưu tập';

  @override
  String get detailSectionCrew => 'Đạo diễn & biên kịch';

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
      'Bao gồm cả album và nghệ sĩ tương tự';

  @override
  String get detailSectionMoreEpisodes => 'Các tập khác';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Trên trang tập phim';

  @override
  String get detailSectionMediaInfo => 'Thông tin media';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Tệp, luồng và kiểm tra Phát trực tiếp';

  @override
  String get detailSectionSeerrGenresTags => 'Thể loại & thẻ';

  @override
  String get detailSectionSeerrStats => 'Thống kê';

  @override
  String get detailSectionSeerrStreaming => 'Dịch vụ phát trực tuyến';

  @override
  String get seerrStreamingOn => 'Phát trực tuyến trên';

  @override
  String get detailSectionSeerrRecommendations => 'Khuyến nghị';

  @override
  String get detailSectionSeerrSimilar => 'Nội dung tương tự';

  @override
  String get detailSectionSeerrCollection => 'Biểu ngữ bộ sưu tập';

  @override
  String get detailSectionSeerrPersonAppearances => 'Tác phẩm tham gia';

  @override
  String get detailSectionSeerrPersonCrew => 'Vai trò ê-kíp';

  @override
  String get detailSectionPersonPagesSubtitle => 'Trên trang diễn viên & ê-kíp';

  @override
  String get detailSectionBiography => 'Tiểu sử';

  @override
  String get detailSectionBirthplace => 'Nơi sinh';

  @override
  String get detailSectionPersonLinks => 'Liên kết';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB và mạng xã hội';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Hiển thị trên các trang mà Minimalist chuyển sang kiểu Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Vai khách mời';

  @override
  String get detailSectionMusicVideos => 'Video ca nhạc';

  @override
  String get detailSectionPlaylistOrder => 'Thứ tự danh sách phát';

  @override
  String get detailSectionBookGenres => 'Thể loại sách';

  @override
  String get detailSectionPhotoExif => 'Chi tiết ảnh';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Tiếp theo: $date (M$season:T$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Hôm nay';

  @override
  String get upcomingEpisodeTomorrow => 'Ngày mai';

  @override
  String get radarrCalendarRow => 'Phim lẻ sắp ra mắt (Radarr)';

  @override
  String get sonarrCalendarRow => 'Phim bộ sắp ra mắt (Sonarr)';

  @override
  String get mergedCalendarRow => 'Sắp phát hành';

  @override
  String get arrCalendarsRowSubtitle => 'Lịch Radarr và Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Lịch Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Lịch Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ngày nữa',
      one: 'Ngày mai',
      zero: 'Hôm nay',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Chiếu rạp';

  @override
  String get calendarReleaseDigital => 'Kỹ thuật số';

  @override
  String get calendarReleasePhysical => 'Bản vật lý';

  @override
  String get upcomingCalendars => 'Lịch sắp phát hành';

  @override
  String get upcomingCalendarsDescription =>
      'Chọn nội dung hiển thị ở hàng Radarr và Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Hiển thị lịch chiếu rạp sắp tới';

  @override
  String get radarrCalendarShowDigital =>
      'Hiển thị lịch phát hành kỹ thuật số sắp tới';

  @override
  String get radarrCalendarShowPhysical =>
      'Hiển thị lịch phát hành vật lý sắp tới';

  @override
  String get calendarShowReleaseDate => 'Hiện ngày phát hành trên Trang chủ';

  @override
  String get radarrCalendarHideDownloaded => 'Ẩn phim lẻ đã có trên máy chủ';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Hiển thị thông tin tập phim';

  @override
  String get sonarrCalendarHideDownloaded => 'Ẩn tập đã có trên máy chủ';

  @override
  String get mergeRadarrSonarrCalendars => 'Gộp lịch Sonarr và Radarr';

  @override
  String get moveUp => 'Di chuyển lên';

  @override
  String get moveDown => 'Di chuyển xuống';

  @override
  String get buttonOrderHint =>
      'Dùng các phím mũi tên để đổi thứ tự. Trên điều khiển từ xa, nhấn trái và phải để di chuyển nút đang chọn. Khi tắt một nút, nút đó sẽ được đưa xuống cuối danh sách.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Chỉ hiển thị khi bạn đang trong phòng xem chung';

  @override
  String get orientationLock => 'Khóa xoay màn hình';

  @override
  String get fullscreen => 'Toàn màn hình';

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
      'Chọn bản âm thanh được tệp đánh dấu mặc định trước khi khớp theo ngôn ngữ.';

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
  String get transcodeAudioCodecs => 'Codec âm thanh chuyển mã';

  @override
  String get transcodeAudioCodecsDescription =>
      'Máy chủ sẽ chuyển đổi âm thanh thuộc các định dạng này thay vì gửi nguyên bản.';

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
      'Cách âm thanh vòm nén được truyền đến TV hoặc bộ thu AV.';

  @override
  String get settingsAudioDelayDecoded => 'Độ trễ âm thanh (giải mã)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Áp dụng cho mọi video khi thiết bị này giải mã âm thanh. Giá trị âm sẽ phát âm thanh sớm hơn.';

  @override
  String get settingsAudioDelayPassthrough => 'Độ trễ âm thanh (truyền qua)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Áp dụng cho mọi video khi âm thanh được truyền qua TV hoặc đầu thu âm thanh của bạn. Giá trị âm sẽ phát âm thanh sớm hơn.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Tắt (luôn giải mã trên thiết bị này)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Tự động (theo khả năng hỗ trợ của thiết bị)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Thủ công (chọn định dạng bên dưới)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Thiết bị Apple của bạn tự quyết định âm thanh nào được truyền nguyên vẹn đến đầu thu âm thanh. DTS và TrueHD luôn được giải mã trước trên thiết bị.';

  @override
  String get settingsAudioPassthroughOutput => 'Đầu ra truyền qua';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Đơn vị đóng gói luồng bit cho kết nối HDMI. Hãy thử trình đóng gói của ứng dụng nếu chế độ truyền qua bị mất tiếng hoặc lỗi trên thiết bị này.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Tự động, trình đóng gói hệ thống (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Trình đóng gói ứng dụng (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Ứng dụng (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Trình đóng gói ứng dụng chỉ cho TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Ứng dụng (chỉ TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Tương thích với hầu hết TV và đầu thu. Nên thử tùy chọn này trước.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Hãy thử tùy chọn này nếu truyền qua bị mất tiếng hoặc lỗi khi chọn Tự động.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Hãy thử tùy chọn này nếu TrueHD không có Atmos khi chọn Tự động, nhưng các định dạng khác không phát được với trình đóng gói ứng dụng.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Giải mã truyền qua khi mất tiếng';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Nếu đầu ra không thể phát luồng truyền qua và bị mất tiếng, hãy giải mã trực tiếp trên thiết bị này.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Trộn tất cả âm thanh đã giải mã xuống hai kênh.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Xuất bitstream E-AC-3, bao gồm Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Xuất bitstream DTS-HD, bao gồm DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Xuất bitstream TrueHD, bao gồm Dolby Atmos.';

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
  String get subtitleDownloadLanguages => 'Ngôn ngữ tải phụ đề';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Các ngôn ngữ cần tìm khi tải phụ đề, tối đa 5 ngôn ngữ. Tự động sẽ tìm một ngôn ngữ theo phụ đề mặc định của bạn hoặc của video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Ngôn ngữ phụ đề phụ ưu tiên';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Hiển thị đồng thời hai bản phụ đề. Sau đó, menu phụ đề sẽ yêu cầu chọn bản phụ đề chính hoặc phụ đề thứ hai trước';

  @override
  String get defaultToNoSubtitles => 'Mặc định là Không có phụ đề';

  @override
  String get turnOffSubtitlesByDefault => 'Tắt phụ đề theo mặc định';

  @override
  String get subtitleSize => 'Kích thước phụ đề';

  @override
  String get primarySubtitleSlot => 'Phụ đề chính';

  @override
  String get secondarySubtitleSlot => 'Phụ đề phụ';

  @override
  String get secondarySubtitleTrack => 'Phụ đề thứ hai';

  @override
  String get secondaryDelayAdjustment => 'Điều chỉnh độ trễ phụ đề phụ';

  @override
  String decreaseValue(String setting) {
    return 'Giảm $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Tăng $setting';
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
  String get semiTransparentWhite => 'Trắng bán trong suốt';

  @override
  String get lightGray => 'Xám nhạt';

  @override
  String get darkGray => 'Xám đậm';

  @override
  String get blue => 'Xanh dương';

  @override
  String get magenta => 'Hồng cánh sen';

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
    return 'Đặt lại $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Thao tác này sẽ xóa hồ sơ $profile khỏi máy chủ và đưa mọi cài đặt đã đồng bộ trên thiết bị này về mặc định.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Thao tác này sẽ xóa mọi hồ sơ đã lưu khỏi máy chủ và đưa mọi cài đặt đã đồng bộ trên thiết bị này về mặc định.';

  @override
  String profileReset(String profile) {
    return 'Đã đặt lại hồ sơ $profile về mặc định.';
  }

  @override
  String get resetRatingsTitle => 'Đặt lại cài đặt đánh giá?';

  @override
  String get resetRatingsDescription =>
      'Thao tác này sẽ đưa mọi cài đặt đánh giá về mặc định, bao gồm các nguồn hiển thị và thứ tự xuất hiện của chúng.';

  @override
  String get ratingsReset => 'Đã đặt lại cài đặt đánh giá về mặc định.';

  @override
  String failedToResetProfile(String profile) {
    return 'Không thể đặt lại hồ sơ $profile.';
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
  String get tvOfflineDownloads => 'Bật tải xuống ngoại tuyến';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Hiển thị thao tác tải xuống trên trang nội dung';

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
  String get sdCard => 'Thẻ SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android chỉ cho phép Moonfin ghi vào các thư mục riêng của ứng dụng và thiết bị này không có bộ nhớ rời. Hãy bật tùy chọn Lưu vào thư mục Tải xuống ở trên để lưu nội dung ở nơi các ứng dụng khác có thể truy cập.';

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
      'Đang chuyển mã: chưa rõ thời gian còn lại';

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
  String get showLiveTvButton => 'Hiển thị nút Truyền hình trực tiếp';

  @override
  String get showDownloadsButton => 'Hiển thị nút tải xuống';

  @override
  String get showLibrariesInButton => 'Hiển thị Thư viện trong Thanh công cụ';

  @override
  String get showLibrariesIndividually => 'Hiển thị riêng từng thư viện';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Hiển thị mỗi thư viện thành một nút riêng trên thanh điều hướng thay vì trong menu Thư viện';

  @override
  String get navbarAlwaysExpanded => 'Luôn hiển thị nhãn thanh điều hướng';

  @override
  String get showSeerrButton => 'Hiển thị nút Seerr';

  @override
  String get navbarOpacity => 'Độ mờ của thanh điều hướng';

  @override
  String get navbarColor => 'Màu thanh điều hướng';

  @override
  String get mediaBarOverlayColor => 'Màu lớp phủ';

  @override
  String get mediaBarOverlayOpacity => 'Độ mờ đục lớp phủ';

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
  String get mergeLibrariesByType => 'Gộp thư viện phim lẻ và phim bộ';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Khi bật thư viện đa máy chủ, hiển thị chung một thư viện Phim lẻ và một thư viện Phim bộ cho mọi máy chủ. Nội dung có trên nhiều máy chủ chỉ xuất hiện một lần.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Có trên $count máy chủ',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Không thay đổi được trên $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Mới thêm và mới phát hành';

  @override
  String get hideWatchedInRecentRows => 'Ẩn mục đã xem';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Ẩn nội dung đã xem khỏi các hàng Mới thêm và Mới phát hành trên Trang chủ.';

  @override
  String get mergeRecentRowsByType => 'Gộp các hàng gần đây theo loại';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Gộp các thư viện riêng lẻ cùng loại cho hàng Mới thêm và Mới phát hành trên trang chủ.';

  @override
  String get libraryView => 'Chế độ xem thư viện';

  @override
  String get libraryStyle => 'Kiểu thư viện video';

  @override
  String get libraryStyleDescription =>
      'Cổ điển là thanh tiêu đề gốc với các nút biểu tượng. Hiện đại đặt tìm kiếm cùng các nút sắp xếp, nhóm và lọc có nhãn trên cùng một thanh. Cố định chuyển các điều khiển và dãy chữ cái vào thanh bên.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Cổ điển là thanh tiêu đề gốc với các nút biểu tượng. Hiện đại thêm các thẻ sắp xếp, nhóm và lọc có nhãn dưới ô tìm kiếm. Cố định giữ các điều khiển trong một thanh ở cuối màn hình.';

  @override
  String get libraryStyleClassic => 'Cổ điển';

  @override
  String get libraryStyleModern => 'Hiện đại';

  @override
  String get libraryStyleDocked => 'Gắn cạnh dưới';

  @override
  String get bookLibraryStyle => 'Kiểu thư viện sách';

  @override
  String get bookLibraryStyleDescription =>
      'Cổ điển giữ các kệ nguyên bản bên dưới tựa sách nổi bật. Phòng đọc đưa sách bạn đang đọc lên đầu bằng thẻ lớn. Hiệu sách duyệt toàn bộ thư viện theo dạng lưới.';

  @override
  String get bookLibraryStyleClassic => 'Cổ điển';

  @override
  String get bookLibraryStyleReadingRoom => 'Phòng đọc';

  @override
  String get bookLibraryStyleBookstore => 'Nhà sách';

  @override
  String get musicLibraryStyle => 'Kiểu thư viện nhạc';

  @override
  String get musicLibraryStyleDescription =>
      'Cổ điển giữ các hàng nguyên bản bên dưới thẻ Nghe tiếp. Truy cập nhanh mở đầu bằng lưới album và danh sách phát gần đây của bạn. Đắm chìm đưa album bạn đang nghe lên đầu.';

  @override
  String get musicLibraryStyleClassic => 'Cổ điển';

  @override
  String get musicLibraryStyleQuickAccess => 'Truy cập nhanh';

  @override
  String get musicLibraryStyleImmersive => 'Đắm chìm';

  @override
  String get jumpBackIn => 'Tiếp tục nghe';

  @override
  String get yourPlaylists => 'Danh sách phát của bạn';

  @override
  String get fromThisAlbum => 'Từ album này';

  @override
  String get searchMusic => 'Tìm kiếm nhạc';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bộ sách',
      one: '1 bộ sách',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count mục đang dở';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xem tất cả $count tựa sách',
      one: 'Xem 1 tựa sách',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Tìm kiếm sách';

  @override
  String get libraryShowLabel => 'Hiển thị';

  @override
  String get libraryAToZ => 'A đến Z';

  @override
  String get libraryJumpToLetter => 'Chuyển đến chữ cái';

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
  String get libraryOrder => 'Thứ tự thư viện';

  @override
  String get libraryOrderSubtitle => 'Chọn thứ tự các thư viện của bạn';

  @override
  String get libraryOrderDescription =>
      'Thư viện sẽ hiển thị theo thứ tự này trong Nội dung của tôi, các hàng mới thêm và thanh điều hướng. Thứ tự được lưu vào tài khoản máy chủ, nên các ứng dụng khác bạn đăng nhập cũng sẽ dùng chung thứ tự này.';

  @override
  String get libraryOrderTvHint =>
      'Nhấn trái hoặc phải để di chuyển thư viện đang chọn.';

  @override
  String get libraryOrderSaveFailed => 'Không thể lưu thứ tự thư viện';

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
  String get peekHomeRows => 'Hé lộ hàng Trang chủ';

  @override
  String get peekHomeRowsDescription =>
      'Hiển thị nửa trên của hàng đầu tiên ở cạnh dưới thanh phương tiện';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Tắt';

  @override
  String get mediaBarModeBookshelf => 'Kệ sách';

  @override
  String get mediaBarModeGallery => 'Trưng bày';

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
  String get mediaBarSourceType => 'Nguồn';

  @override
  String get mediaBarSourceRandom => 'Ngẫu nhiên';

  @override
  String get mediaBarSortOrder => 'Thứ tự sắp xếp';

  @override
  String get mediaBarSortOrderDescription =>
      'Thứ tự hiển thị các mục đã chọn trên thanh nội dung';

  @override
  String get mediaBarSortDefault => 'Mặc định của nguồn';

  @override
  String get mediaBarSortRandom => 'Ngẫu nhiên';

  @override
  String get mediaBarSortDateAddedNewest => 'Ngày thêm (Mới nhất trước)';

  @override
  String get mediaBarSortDateAddedOldest => 'Ngày thêm (Cũ nhất trước)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Ngày phát hành (mới nhất trước)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Ngày phát hành (cũ nhất trước)';

  @override
  String get mediaBarNewReleaseBanner => 'Biểu ngữ phát hành mới';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Khoảng thời gian một tập vẫn được tính là mới sau khi phát sóng.';

  @override
  String get mediaBarNewSeries => 'Phim bộ mới';

  @override
  String get mediaBarNewSeason => 'Mùa mới';

  @override
  String get mediaBarNewEpisode => 'Tập mới';

  @override
  String get mediaBarNewEpisodes => 'Tập mới';

  @override
  String get mediaBarNewMovie => 'Phim lẻ mới';

  @override
  String get mediaBarNewReleasesSection => 'Mới phát hành';

  @override
  String get mediaBarSourceNewReleasesAll => 'Mới phát hành';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Đánh dấu phim bộ, mùa, tập và phim lẻ mới.';

  @override
  String get mediaBarNewReleaseKinds => 'Nhãn';

  @override
  String get mediaBarNewEpisodeDays => 'Thời gian gắn nhãn tập mới';

  @override
  String get mediaBarNewMovieDays => 'Thời gian gắn nhãn phim lẻ mới';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Thời gian một phim lẻ được hiển thị nhãn mới sau khi phát hành. Phim chiếu rạp thường xuất hiện trên máy chủ chậm hơn ngày ra mắt, vì vậy nên đặt thời gian dài hơn so với tập phim.';

  @override
  String get mediaBarNewMovieDetail => 'Hiển thị khẩu hiệu';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Bên dưới nhãn Phim lẻ mới, hiển thị khẩu hiệu của phim. Nếu không có, chỉ hiển thị riêng nhãn.';

  @override
  String get mediaBarFollowedFirst => 'Ưu tiên phim bộ đang theo dõi';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Phim bộ bạn đã bắt đầu xem hoặc đánh dấu yêu thích sẽ hiển thị trước.';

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
  String get trailerVolume => 'Âm lượng trailer';

  @override
  String get trailerVolumeDescription =>
      'Âm lượng phát trailer trên thanh nội dung';

  @override
  String get trailerCaptions => 'Phụ đề trailer';

  @override
  String get trailerCaptionsDescription =>
      'Hiển thị phụ đề trên trailer YouTube';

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
  String get previewVolume => 'Âm lượng xem trước';

  @override
  String get previewVolumeDescription =>
      'Mức âm lượng khi phát bản xem trước trên thẻ';

  @override
  String get latestMedia => 'Phương tiện truyền thông mới nhất';

  @override
  String get recentlyReleased => 'Mới phát hành';

  @override
  String get recentlyReleasedSeriesType => 'Sắp xếp phim bộ mới phát hành theo';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sắp xếp các hàng phim bộ mới phát hành trên Trang chủ theo ngày phát sóng của phim bộ, mùa mới nhất hoặc tập mới nhất';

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
  String get favoriteChannels => 'Kênh yêu thích';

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
  String get continueWatchingDefaultAction => 'Hành động mặc định';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Hành động khi chọn mục trong Tiếp tục xem hoặc Tiếp theo';

  @override
  String get goToDetailsScreen => 'Xem chi tiết';

  @override
  String get playImmediately => 'Phát ngay';

  @override
  String get nextUpMaxDays => 'Số ngày tối đa trong Tiếp theo';

  @override
  String get nextUpMaxDaysDescription =>
      'Thời gian phim bộ hiển thị trong mục Tiếp theo sau lần xem gần nhất';

  @override
  String daysValue(int days) {
    return '$days ngày';
  }

  @override
  String get fullScreenRows => 'Hàng trang chủ mở rộng';

  @override
  String get fullScreenRowsDescription =>
      'Giới hạn còn 1 hàng trang chủ mỗi màn hình';

  @override
  String get homeRowsPadding => 'Khoảng đệm hàng';

  @override
  String get homeRowsPaddingDescription =>
      'Tùy chỉnh khoảng cách giữa các hàng trên trang chủ';

  @override
  String get homeRowsPaddingClassic => 'Khoảng đệm hàng cổ điển';

  @override
  String get homeRowsPaddingModern => 'Khoảng đệm hàng hiện đại';

  @override
  String get homeRowsGenresAndStudios => 'Thể loại và hãng phim';

  @override
  String get homeRowsExternalLists => 'Danh sách bên ngoài';

  @override
  String get homeRowsStreamingServices => 'Dịch vụ phát trực tuyến';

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
  String get pinSynced => 'Đã đồng bộ mã PIN';

  @override
  String get pinResetFailed =>
      'Không thể xóa mã PIN trên máy chủ. Nếu mã PIN vẫn còn được thiết lập, hãy nhờ quản trị viên máy chủ gỡ bỏ.';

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
  String get screensaverDuringAudio => 'Hiện khi nghe nhạc và sách nói';

  @override
  String get screensaverDuringAudioDescription =>
      'Cho phép trình bảo vệ màn hình bật khi phát âm thanh để ảnh bìa không đứng yên nhiều giờ trên màn hình.';

  @override
  String get sleepAfterIdle => 'Để TV vào chế độ ngủ sau';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Đóng Moonfin sau khoảng thời gian này nếu không có thao tác bấm nút để trình bảo vệ màn hình và hẹn giờ ngủ của TV hoạt động. Nội dung đang tạm dừng sẽ được dừng trước để giữ nguyên mốc tiếp tục xem.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Sau khoảng thời gian này không có thao tác bấm nút, trả màn hình về trình bảo vệ màn hình và chế độ ngủ của Apple TV. Moonfin vẫn mở để bạn có thể tiếp tục ngay tại vị trí vừa dừng.';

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
  String get screensaverVisualComponents => 'Thành phần hình ảnh';

  @override
  String get screensaverLibraryContent => 'Nội dung thư viện';

  @override
  String get screensaverBackdrop => 'Phông nền';

  @override
  String get screensaverBackdropBlack => 'Đen';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Êm dịu';

  @override
  String get screensaverBackdropNeonPulse => 'Xung neon';

  @override
  String get screensaverBackdropAurora => 'Cực quang';

  @override
  String get screensaverAdditionalComponent => 'Thành phần bổ sung';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo Moonfin';

  @override
  String get screensaverComponentRunner => 'Người chạy';

  @override
  String get screensaverComponentMovement => 'Chuyển động thành phần';

  @override
  String get screensaverComponentPosition => 'Vị trí thành phần';

  @override
  String get screensaverComponentSize => 'Kích thước thành phần';

  @override
  String get screensaverSourceLibrariesDefault => 'Tất cả (mặc định)';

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
  String get mdblistWatchingNow => 'Đang xem trên MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count đang xem';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users đang xem · $movies phim lẻ · $shows phim bộ';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users đã xem hôm nay · $movies phim lẻ · $shows phim bộ';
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
  String get moonbaseAddress => 'Địa chỉ Moonbase';

  @override
  String get pluginConnected => 'Đã kết nối';

  @override
  String pluginConnectedVersion(String version) {
    return 'Đã kết nối, phiên bản $version';
  }

  @override
  String get pluginSyncOn => 'Đã bật đồng bộ';

  @override
  String get pluginSyncOff => 'Đã tắt đồng bộ';

  @override
  String get syncProfileDescription =>
      'Thiết bị này sẽ đồng bộ với hồ sơ bạn chọn cho đến khi bạn chọn hồ sơ khác.';

  @override
  String get profileAppliesEverywhere => 'Áp dụng ở mọi nơi';

  @override
  String get profileOverridesGlobal => 'Ghi đè cài đặt chung';

  @override
  String get profileThisDevice => 'Thiết bị này';

  @override
  String get profileLoad => 'Nạp';

  @override
  String get profileLoadSubtitle => 'Từ máy chủ sang thiết bị này';

  @override
  String get profileSaveSubtitle => 'Từ thiết bị này lên máy chủ';

  @override
  String resetNamedProfile(String profile) {
    return 'Đặt lại hồ sơ $profile';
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
  String get genresAndTags => 'Thể loại và thẻ';

  @override
  String get seerrDiscoveryRows => 'Hàng khám phá Seerr';

  @override
  String get seerrDiscoverSliders => 'Thanh trượt khám phá Seerr';

  @override
  String get yourWatchlist => 'Danh sách theo dõi của bạn';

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
  String get showMissingCollectionItems =>
      'Hiển thị mục còn thiếu trong bộ sưu tập';

  @override
  String get showMissingCollectionItemsDesc =>
      'Bao gồm các mục còn thiếu trên trang bộ sưu tập';

  @override
  String get showSeerrAvailabilityBadges =>
      'Hiển thị huy hiệu trạng thái có sẵn của Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Hiển thị trạng thái Seerr trên áp phích và mùa trong toàn ứng dụng';

  @override
  String get seerrBadgeStyle => 'Kiểu huy hiệu';

  @override
  String get seerrBadgeStyleDescription =>
      'Huy hiệu đặt dấu chấm của Seerr ở một góc. Biểu ngữ hiển thị trạng thái dọc theo cạnh trên của áp phích.';

  @override
  String get seerrBadgeStyleBadge => 'Huy hiệu';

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
  String get seerrNotifyNewMediaTitle => 'Nội dung mới được thêm';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Mọi nội dung mới được thêm vào thư viện máy chủ';

  @override
  String get seerrTestNotification => 'Gửi thông báo thử';

  @override
  String get seerrTestNotificationDesc =>
      'Kiểm tra gửi thông báo trong ứng dụng và thông báo đẩy chạy nền';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thiết bị',
      one: '1 thiết bị',
    );
    return 'Đã gửi đến $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Đã gửi thông báo trong ứng dụng. Chưa bật thông báo đẩy từ máy chủ.';

  @override
  String get seerrTestNotificationFailed => 'Không thể gửi thông báo thử';

  @override
  String get seerrPushServerStatus => 'Thông báo đẩy từ máy chủ';

  @override
  String get seerrPushDeviceStatus => 'Thông báo đẩy trên thiết bị';

  @override
  String get seerrPushDeviceRegistered => 'Đã đăng ký';

  @override
  String get seerrPushDeviceNotRegistered => 'Chưa đăng ký';

  @override
  String get notificationsTitle => 'Thông báo';

  @override
  String get notificationsSettingsSubtitle =>
      'Thông báo từ máy chủ, giờ yên tĩnh và lịch sử';

  @override
  String get notificationsSeerrLink =>
      'Chọn các thông báo về yêu cầu, sự cố và thư viện mà bạn muốn nhận';

  @override
  String get notificationsLibrarySection => 'Thư viện';

  @override
  String get notificationsNewEpisodes => 'Tập mới';

  @override
  String get notificationsNewEpisodesDescription =>
      'Phim lẻ luôn gửi thông báo. Phim bộ bạn xem là phim bạn đã yêu thích hoặc đã bắt đầu xem.';

  @override
  String get notificationsNewEpisodesAll => 'Tất cả phim bộ';

  @override
  String get notificationsNewEpisodesWatching => 'Chỉ phim bộ tôi xem';

  @override
  String get notificationsRecordings => 'Bản ghi';

  @override
  String get notificationsRecordingsSubtitle =>
      'Khi bản ghi bạn đã hẹn lịch hoàn tất hoặc thất bại';

  @override
  String get notificationsOtherSection => 'Khác';

  @override
  String get quietHours => 'Giờ yên tĩnh';

  @override
  String get quietHoursSubtitle =>
      'Tạm giữ thông báo trên điện thoại và gửi một bản tóm tắt khi kết thúc';

  @override
  String get quietHoursStart => 'Bắt đầu';

  @override
  String get quietHoursEnd => 'Kết thúc';

  @override
  String get notificationHistory => 'Lịch sử thông báo';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thông báo chưa đọc',
      one: '1 thông báo chưa đọc',
      zero: 'Không có thông báo chưa đọc',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Chưa có thông báo nào';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thiết bị',
      one: '1 thiết bị',
    );
    return 'Đã gửi đến $_temp0.';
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
      other: '$countString thiết bị không còn được đăng ký và đã bị xóa.',
      one: '1 thiết bị không còn được đăng ký và đã bị xóa.',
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
      other: 'Không thể kết nối đến $countString thiết bị.',
      one: 'Không thể kết nối đến 1 thiết bị.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Đã gửi thông báo trong ứng dụng. Chưa có thiết bị nào đăng ký nhận thông báo đẩy.';

  @override
  String get notificationChannelGeneral => 'Chung';

  @override
  String get notificationChannelRequests => 'Yêu cầu mới';

  @override
  String get notificationChannelRequestUpdates => 'Cập nhật yêu cầu';

  @override
  String get notificationChannelIssues => 'Sự cố';

  @override
  String get notificationChannelNewMedia => 'Nội dung mới';

  @override
  String get notificationChannelReminders => 'Lời nhắc';

  @override
  String get notificationChannelMessages => 'Tin nhắn từ máy chủ';

  @override
  String get notificationChannelWatchParty => 'Phòng xem chung';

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
    return 'Đang tải xuống · $done / $total';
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
  String get seerrWaitingForImport => 'Đã tải xong, chờ nhập';

  @override
  String get seerrDownloadStalled => 'Đình trệ';

  @override
  String get seerrDownloadFailed => 'Tải xuống thất bại';

  @override
  String get seerrImportBlocked => 'Bị chặn khi nhập';

  @override
  String get seerrNotFoundYet => 'Chưa tìm thấy';

  @override
  String get seerrSearchingIndexers => 'Đang tìm trên trình lập chỉ mục';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Chưa tìm thấy · đã tìm $when';
  }

  @override
  String get seerrNotAvailableYet => 'Chưa có sẵn';

  @override
  String seerrAvailableOn(String date) {
    return 'Có sẵn từ $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Tập tiếp theo ngày $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Tìm bản phát hành khác';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service sẽ xóa $release khỏi trình tải xuống, chặn không cho tải lại và tìm kiếm bản phát hành khác.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Đã xóa. $service đang tìm bản phát hành khác.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Không thể xóa bản tải xuống';

  @override
  String itemsCount(int count) {
    return '$count Vật phẩm';
  }

  @override
  String get seerrSettings => 'Cài đặt Seerr';

  @override
  String get requestMore => 'Yêu cầu thêm';

  @override
  String get requestMore4k => 'Yêu cầu thêm bản 4K';

  @override
  String get request => 'Lời yêu cầu';

  @override
  String get request4k => 'Yêu cầu 4K';

  @override
  String get requested4k => 'Đã yêu cầu 4K';

  @override
  String get cancelRequest => 'Hủy yêu cầu';

  @override
  String get cancelRequest4k => 'Hủy yêu cầu 4K';

  @override
  String get playInMoonfin => 'Chơi ở Moonfin';

  @override
  String get requestedByLabel => 'Người yêu cầu';

  @override
  String requestedByName(String name) {
    return 'Được yêu cầu bởi $name';
  }

  @override
  String get manageRequests => 'Quản lý yêu cầu';

  @override
  String get watchlist => 'Danh sách theo dõi';

  @override
  String get onWatchlist => 'Trong danh sách theo dõi';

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
  String get removeRequest => 'Xóa yêu cầu';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Yêu cầu bị lỗi cho \"$title\" của bạn sẽ bị xóa. Bạn có thể yêu cầu lại sau.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Không thể xóa yêu cầu. Yêu cầu đã được thử lại hoặc một phần đã được tải về.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Yêu cầu bị lỗi cho \"$title\" của $name sẽ bị xóa. Người dùng này có thể yêu cầu lại sau.';
  }

  @override
  String get removeFailedRequestError => 'Không thể xóa yêu cầu. Hãy thử lại.';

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
    return 'Yêu cầu $type 4K';
  }

  @override
  String get submitRequest => 'Gửi yêu cầu';

  @override
  String get allSeasons => 'Tất cả các mùa';

  @override
  String get seerrSeriesContinuing =>
      'Phim bộ đang tiếp diễn · Có thể yêu cầu các mùa sau';

  @override
  String get seerrSeriesMatchDescription =>
      'Không thể tự động khớp phim bộ này. Hãy chọn kết quả đúng bên dưới.';

  @override
  String get seerrSeriesNoMatch =>
      'Không tìm thấy phim bộ phù hợp nên không thể gửi yêu cầu.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr không tìm thấy phim bộ khớp với tựa này hoặc không thể kết nối. Hãy thử lại hoặc kiểm tra trên Seerr.';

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
  String get issueTypeMetadata => 'Thông tin hoặc hình ảnh';

  @override
  String get issueTypeVersion => 'Sai phiên bản hoặc ấn bản';

  @override
  String get issueDetailsOptional => 'Chi tiết (tùy chọn)';

  @override
  String get issueDetailsRequiredHint =>
      'Mô tả sự cố để báo cáo trong mục Khác.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Nhập tối đa $max ký tự.';
  }

  @override
  String get issueReportPrivate =>
      'Chỉ bạn và quản trị viên mới thấy báo cáo của bạn.';

  @override
  String get issueReportSharedWithTracker =>
      'Chỉ bạn và quản trị viên mới thấy báo cáo của bạn trong Silo. Báo cáo cũng được gửi kèm tên bạn đến công cụ theo dõi sự cố của quản trị viên.';

  @override
  String get issueReported => 'Đã báo cáo sự cố';

  @override
  String get issueStatusDismissed => 'Đã bỏ qua';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count báo cáo',
      one: '1 báo cáo',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Do $name và $count người khác báo cáo';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Bình luận cũng được gửi đến công cụ theo dõi sự cố của quản trị viên máy chủ.';

  @override
  String get withdrawIssueAction => 'Rút lại sự cố';

  @override
  String get withdrawIssueConfirm =>
      'Rút lại sự cố này? Báo cáo và bình luận của bạn sẽ bị xóa.';

  @override
  String get deleteSiloIssueConfirm =>
      'Xóa sự cố này? Các báo cáo và dòng thời gian của sự cố sẽ bị xóa. Mọi bản sao trong trình theo dõi sự cố vẫn được giữ lại.';

  @override
  String get issueReportDisabled =>
      'Tính năng báo cáo sự cố đã bị tắt trên máy chủ này.';

  @override
  String get issueReportUnavailable =>
      'Nội dung này không còn khả dụng với bạn.';

  @override
  String get issueReportQuota =>
      'Bạn có quá nhiều sự cố đang mở. Bạn có thể báo cáo thêm khi một số sự cố được giải quyết.';

  @override
  String get issueReportLater =>
      'Hiện không thể báo cáo thêm sự cố. Hãy thử lại sau.';

  @override
  String get issueReportFailed => 'Không thể báo cáo sự cố này. Hãy thử lại.';

  @override
  String get issueActionFailed => 'Không thể cập nhật sự cố này. Hãy thử lại.';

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
      'Truyền hình trực tiếp cần Emby Premiere. Nếu không có, máy chủ sẽ không nhập kênh hoặc ghi hình bất kỳ nội dung nào.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore cần Emby Premiere sau khi hết thời gian dùng thử.';

  @override
  String get adminGeneralRunAtStartup => 'Chạy máy chủ khi khởi động';

  @override
  String get adminGeneralLaunchWebApp =>
      'Mở ứng dụng web trong trình duyệt khi máy chủ khởi động';

  @override
  String get adminGeneralBannerText => 'Nội dung biểu ngữ trang chủ';

  @override
  String get adminGeneralBannerTextHelp =>
      'Hiển thị cho mọi người dùng trên trang chủ của họ';

  @override
  String get adminGeneralSectionMaintenance => 'Chế độ bảo trì';

  @override
  String get adminGeneralMaintenanceMode =>
      'Chuyển máy chủ sang chế độ bảo trì';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Người dùng chỉ thấy thông báo bảo trì.';

  @override
  String get adminGeneralMaintenanceMessage => 'Thông báo bảo trì';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Để trống để hiển thị thông báo chung theo ngôn ngữ của từng người dùng.';

  @override
  String get adminGeneralSectionUpdates => 'Cập nhật tự động';

  @override
  String get adminGeneralAutoUpdate => 'Tự động cập nhật máy chủ';

  @override
  String get adminGeneralAutoRestart =>
      'Tự động khởi động lại để áp dụng bản cập nhật';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Máy chủ chỉ khởi động lại khi không có người dùng nào đang hoạt động.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Sau một sự kiện hệ thống ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Cần Emby Premiere sau 14 ngày dùng thử miễn phí';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby sao lưu dữ liệu thông qua plugin Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Chưa cài đặt plugin Backup & Restore. Hãy cài đặt từ danh mục plugin để sao lưu máy chủ này.';

  @override
  String get adminEmbyBackupNow => 'Sao lưu ngay';

  @override
  String get adminEmbyFullBackup => 'Sao lưu đầy đủ';

  @override
  String get adminEmbyLightBackups => 'Bản sao lưu cơ sở dữ liệu';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Khôi phục $name? Thao tác này sẽ thay thế toàn bộ thư viện, cài đặt, người dùng và mật khẩu của máy chủ này, sau đó máy chủ sẽ tắt khi hoàn tất. Bạn có thể cần tự khởi động lại máy chủ.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Khôi phục ID máy chủ';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Tắt tùy chọn này khi bạn khôi phục cùng một bản sao lưu lên nhiều máy chủ.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Quá trình khôi phục đã hoàn tất và máy chủ đang tắt. Hãy tự bật lại nếu máy chủ không tự khởi động lại.';

  @override
  String get adminHiddenRemotely =>
      'Ẩn khỏi màn hình đăng nhập khi kết nối từ xa';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Ẩn khỏi màn hình đăng nhập trên các thiết bị chưa từng đăng nhập';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Giới hạn số video người dùng này có thể phát cùng lúc.';

  @override
  String get adminUnlimited => 'Không giới hạn';

  @override
  String get adminAutoRemoteQuality => 'Chất lượng từ xa tự động (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Được dùng khi kết nối từ xa và trình phát đặt ở chế độ chất lượng tự động. Để trống để tự động phát hiện.';

  @override
  String get adminAllowCameraUpload => 'Cho phép tải lên từ camera';

  @override
  String get adminAllowSubtitleDownloading => 'Cho phép tải xuống phụ đề';

  @override
  String get adminAllowMediaConversion => 'Cho phép chuyển đổi nội dung';

  @override
  String get adminAllowSyncTranscoding =>
      'Cho phép tải xuống nội dung cần chuyển mã';

  @override
  String get adminAllowSharingPersonalItems =>
      'Cho phép chia sẻ danh sách phát với người dùng khác';

  @override
  String get adminAllowPreferenceAccess =>
      'Cho phép tự đổi mật khẩu và ảnh hồ sơ';

  @override
  String get adminTagMode => 'Chế độ thẻ';

  @override
  String get adminEmbyConnect => 'Emby Kết nối';

  @override
  String get adminEmbyConnectUser => 'Tên người dùng hoặc e-mail Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Cho phép người dùng này đăng nhập từ bất kỳ ứng dụng Emby nào mà không cần biết địa chỉ máy chủ.';

  @override
  String get adminEmbyConnectLink => 'Liên kết';

  @override
  String get adminEmbyConnectUnlink => 'Hủy liên kết';

  @override
  String get adminEmbyConnectLinked => 'Đã liên kết với Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Đã gửi lời mời. Liên kết sẽ được thiết lập khi họ chấp nhận.';

  @override
  String get adminEmbyConnectUnlinked => 'Đã gỡ liên kết Emby Connect';

  @override
  String get adminEmbyConnectNotFound =>
      'Không có tài khoản Emby Connect nào dùng tên người dùng hoặc e-mail này.';

  @override
  String get adminLibImportPlaylists => 'Nhập tệp danh sách phát';

  @override
  String get adminLibExcludeFromSearch => 'Loại trừ khỏi tìm kiếm chung';

  @override
  String get adminLibForcedSubtitlesOnly => 'Chỉ tải phụ đề bắt buộc';

  @override
  String get adminLibImportCollections =>
      'Nhập bộ sưu tập từ trình tải siêu dữ liệu';

  @override
  String get adminLibThumbnailInterval =>
      'Khoảng thời gian tạo hình thu nhỏ xem trước';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Mỗi $count giây';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Tại các dấu chương';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Lưu hình thu nhỏ xem trước vào thư mục nội dung';

  @override
  String get adminLibrarySectionMarkers => 'Đánh dấu đoạn giới thiệu';

  @override
  String get adminLibIntroDetection => 'Phát hiện đoạn giới thiệu';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Phát hiện đoạn giới thiệu khi quét thư viện';

  @override
  String get adminProviderEmbyGuide => 'Dữ liệu lịch phát sóng Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Chọn một danh sách kênh. Nếu không có mục nào hiển thị, hãy kiểm tra mã bưu chính. Danh sách kênh yêu cầu Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Đánh thức máy chủ để ghi hình';

  @override
  String get adminDrawerLiveTvChannels => 'Kênh truyền hình trực tiếp';

  @override
  String get adminPageDescLiveTvChannels =>
      'Bật, tắt và sắp xếp thứ tự các kênh';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Chưa có kênh nào. Kênh sẽ hiển thị tại đây sau khi thiết lập bộ dò kênh và máy chủ nhập xong danh sách kênh.';

  @override
  String get adminTranscodingHwaAdvanced => 'Trình độ cao';

  @override
  String get adminTranscodingHwaHelp =>
      'Tùy chọn nâng cao cho phép bạn chọn và sắp xếp các codec phần cứng.';

  @override
  String get adminTranscodingHwDecoders => 'Bộ giải mã phần cứng ưu tiên';

  @override
  String get adminTranscodingHwEncoders => 'Bộ mã hóa phần cứng ưu tiên';

  @override
  String get adminTranscodingTempPathHelp =>
      'Nơi trình chuyển mã lưu các tệp tạm. Để trống để dùng thư mục dữ liệu của máy chủ.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Làm chậm quá trình chuyển mã khi đã nạp đủ bộ nhớ đệm để giảm mức dùng CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Tăng âm lượng khi gộp kênh âm thanh. Mức 1 giữ nguyên âm lượng gốc.';

  @override
  String get adminTranscodingFontExtraction =>
      'Cho phép trích xuất phông chữ tức thời';

  @override
  String get adminTranscodingMaxResolution => 'Độ phân giải chuyển mã tối đa';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Giới hạn áp dụng cho mọi lần chuyển mã, bất kể ứng dụng yêu cầu chất lượng nào.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Ánh xạ tông màu khi chuyển mã bằng phần mềm';

  @override
  String get adminTranscodingToneMapHardware =>
      'Ánh xạ tông màu khi chuyển mã bằng phần cứng';

  @override
  String get adminTranscodingToneMapHelp =>
      'Giúp video HDR không bị tối và nhạt màu khi chuyển mã.';

  @override
  String get adminNetworkingLocalAddress => 'Địa chỉ IP cục bộ';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Địa chỉ cục bộ mà máy chủ gửi cho các ứng dụng. Để trống để tự động phát hiện.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS được xử lý bởi proxy ngược';

  @override
  String get adminNetworkingExternalDomain => 'Tên miền bên ngoài';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Tên miền hoặc DNS động cho kết nối từ xa, không gồm giao thức hay cổng. Bắt buộc nếu dùng chứng chỉ tùy chỉnh.';

  @override
  String get adminNetworkingUpnp => 'Bật ánh xạ cổng tự động';

  @override
  String get adminNetworkingUpnpHelp =>
      'Thử ánh xạ cổng công khai sang cổng cục bộ bằng UPnP. Một số bộ định tuyến không hỗ trợ tính năng này.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Đọc tiêu đề proxy để lấy địa chỉ máy khách';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Dùng các tiêu đề như X-Forwarded-For để xác định địa chỉ từng máy khách. Chỉ bật khi đứng sau proxy ngược.';

  @override
  String get adminNetworkingProxyHeadersRemote => 'Chỉ khi chứa địa chỉ từ xa';

  @override
  String get adminNetworkingIpv4Only => 'Dùng IPv4 cho các yêu cầu gửi đi';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Dùng khi không thể kết nối đến nhà cung cấp siêu dữ liệu và các dịch vụ khác qua IPv6.';

  @override
  String get adminOnePerLine => 'Mỗi mục một dòng';

  @override
  String get adminStreamingStreamLimit =>
      'Số luồng video phát đồng thời tối đa';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Số lượng video có thể phát cùng lúc trên toàn máy chủ. 0 là không giới hạn.';

  @override
  String get adminSyncJobsConversions => 'Tác vụ chuyển đổi';

  @override
  String get adminSyncJobsDownloads => 'Tác vụ tải xuống';

  @override
  String get adminSyncJobsEmpty => 'Không có tác vụ nào';

  @override
  String get adminSyncJobCancel => 'Hủy tác vụ';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Hủy $name và xóa khỏi danh sách?';
  }

  @override
  String get adminSyncJobConverting => 'Đang chuyển đổi';

  @override
  String get adminSyncJobReady => 'Sẵn sàng truyền';

  @override
  String get adminSyncJobTransferring => 'Đang truyền';

  @override
  String get adminSyncJobCompletedWithError => 'Hoàn tất có lỗi';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Cơ sở dữ liệu';

  @override
  String get adminPageDescDatabase => 'Dung lượng và bảo trì bộ nhớ đệm';

  @override
  String get adminDatabaseWarning =>
      'Đây là các tùy chọn nâng cao. Hãy giữ mặc định trừ khi bạn có lý do cụ thể để thay đổi.';

  @override
  String get adminDatabaseCacheSize =>
      'Dung lượng bộ nhớ đệm cơ sở dữ liệu (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Phần dung lượng của mỗi tệp cơ sở dữ liệu mà máy chủ giữ trong bộ nhớ. Giá trị cao hơn có thể giúp máy chủ nhanh hơn. Có hiệu lực sau khi khởi động lại.';

  @override
  String get adminDatabaseOptimize => 'Tối ưu cơ sở dữ liệu khi tắt máy chủ';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Thường thì tùy chọn này không làm gì, nhưng thỉnh thoảng sẽ phân tích để tăng tốc truy vấn của máy chủ. Thời gian tắt máy chủ có thể lâu hơn.';

  @override
  String get adminDatabaseAnalysisLimit => 'Giới hạn số dòng phân tích';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Số dòng ước lượng trong mỗi chỉ mục mà bước tối ưu sẽ đọc. Đọc nhiều dòng hơn sẽ hiệu quả hơn nhưng có thể làm chậm quá trình tắt máy chủ.';

  @override
  String get adminDatabaseVacuum =>
      'Thu gọn cơ sở dữ liệu ở lần khởi động tiếp theo';

  @override
  String get adminDatabaseVacuumHelp =>
      'Tái tạo tệp cơ sở dữ liệu để chiếm ít dung lượng nhất, giúp cải thiện hiệu suất. Không thể dùng máy chủ trong lúc chạy và sẽ không hiển thị tiến trình, vì vậy đừng buộc dừng máy chủ. Tùy chọn này sẽ tự tắt sau lần khởi động đó.';

  @override
  String get adminDrawerCinemaIntros => 'Giới thiệu rạp phim';

  @override
  String get adminPageDescCinemaIntros =>
      'Trailer và đoạn giới thiệu trước khi phát';

  @override
  String get adminCinemaIntrosPlayBefore => 'Phát đoạn giới thiệu trước';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Bao gồm trailer phim mới và sắp ra mắt';

  @override
  String get adminCinemaIntrosOlder => 'Bao gồm trailer phim cũ hơn';

  @override
  String get adminCinemaIntrosLibrary =>
      'Bao gồm trailer phim trong thư viện của tôi';

  @override
  String get adminCinemaIntrosLibraryHelp => 'Cần thiết lập trailer cục bộ.';

  @override
  String get adminCinemaIntrosCount => 'Số trailer sẽ phát';

  @override
  String get adminCinemaIntrosParental => 'Kiểm soát của phụ huynh thông minh';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Chỉ chọn trailer có phân loại độ tuổi bằng hoặc thấp hơn nội dung đang xem.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Chỉ phát đoạn giới thiệu trước nội dung chưa xem';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Chỉ phát trailer tương tự nội dung đang xem';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Dựa trên thể loại, thẻ, hãng phim dùng chung và các yếu tố tương tự.';

  @override
  String get adminCinemaIntrosCustom => 'Đoạn giới thiệu tùy chỉnh';

  @override
  String get adminCinemaIntrosCustomPath => 'Thư mục đoạn giới thiệu tùy chỉnh';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Thư mục chứa video. Hệ thống sẽ chọn ngẫu nhiên một video để phát sau các trailer.';

  @override
  String get adminCinemaIntrosCodecPath => 'Thư mục đoạn giới thiệu theo codec';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Thư mục chứa video. Video có tên tệp khớp với codec video, codec âm thanh, cấu hình âm thanh hoặc một thẻ sẽ phát trước nội dung chính.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To và máy chủ DLNA';

  @override
  String get adminDlnaPlayTo => 'Bật DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby có thể tìm các thiết bị trên mạng và điều khiển từ xa.';

  @override
  String get adminDlnaServer => 'Bật máy chủ DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Cho phép máy chủ truyền phát nội dung đến các thiết bị DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Người dùng mặc định';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Thư viện của người dùng này sẽ hiển thị trên các thiết bị đã kết nối. Hồ sơ thiết bị có thể ghi đè tùy chọn này.';

  @override
  String get adminDlnaDebugLog => 'Bật ghi nhật ký gỡ lỗi DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Tạo các tệp nhật ký dung lượng lớn. Chỉ bật khi đang khắc phục sự cố.';

  @override
  String get adminDrawerCameraUpload => 'Tải lên từ camera';

  @override
  String get adminPageDescCameraUpload => 'Nơi lưu ảnh từ điện thoại';

  @override
  String get adminCameraUploadPath => 'Thư mục tải lên từ camera';

  @override
  String get adminCameraUploadPathHelp =>
      'Để trống để dùng thư mục mặc định. Nếu chọn thư mục tùy chỉnh, bạn cũng phải thêm nó làm một thư viện.';

  @override
  String get adminCameraUploadSubfolders => 'Tạo thư mục con cho từng thiết bị';

  @override
  String get adminDrawerConversions => 'Chuyển đổi';

  @override
  String get adminPageDescConversions =>
      'Nội dung đã chuyển đổi và bản tải xuống';

  @override
  String get adminConversionsTempPath => 'Thư mục tệp tạm';

  @override
  String get adminConversionsTempPathHelp =>
      'Nơi lưu nội dung trong khi đang chuyển đổi.';

  @override
  String get adminConversionsFullSpeed => 'Chuyển đổi ở tốc độ tối đa';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Mặc định quá trình chuyển đổi chạy chậm để giảm tải cho máy chủ.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Trạng thái và khóa giấy phép';

  @override
  String get adminPremiereActive => 'Premiere đang hoạt động trên máy chủ này.';

  @override
  String get adminPremiereInactive => 'Máy chủ này chưa có khóa Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Đã thiết lập khóa nhưng không hoạt động. Có thể khóa bị nhập sai hoặc đã hết hạn.';

  @override
  String get adminPremiereCurrentKey => 'Khóa hiện tại';

  @override
  String get adminPremiereNewKey => 'Khóa mới';

  @override
  String get adminPremiereNewKeyHint =>
      'Dán khóa từ email Emby Premiere của bạn.';

  @override
  String get adminPremiereSaveKey => 'Lưu khóa';

  @override
  String get adminPremiereRemoveKey => 'Xóa khóa';

  @override
  String get adminPremiereKeyRejected =>
      'Emby đã lưu khóa nhưng không chấp nhận khóa này.';

  @override
  String get adminPremiereLoadFailed => 'Không thể tải trạng thái Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Cần Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Tính năng này cần gói đăng ký Emby Premiere đang hoạt động trên máy chủ.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Tính năng này cần gói đăng ký Emby Premiere đang hoạt động. Emby sẽ giữ cài đặt này nhưng không sử dụng cho đến khi Premiere hoạt động.';

  @override
  String get embyPremiereLearnMore => 'Tìm hiểu thêm';

  @override
  String get embyPremiereSaveAnyway => 'Vẫn lưu';

  @override
  String get embyPremiereEnterKey => 'Nhập khóa';

  @override
  String get adminPremiereNote =>
      'Cần Emby Premiere. Máy chủ sẽ giữ cài đặt này nhưng không sử dụng cho đến khi Premiere hoạt động.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Nghệ sĩ';

  @override
  String get adminExternalIdTypeArtist => 'Nghệ sĩ';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Nghệ sĩ album';

  @override
  String get adminExternalIdTypeOtherArtist => 'Nghệ sĩ khác';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Nhóm phát hành';

  @override
  String get adminExternalIdTypeBook => 'Sách';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Tăng tốc phần cứng có thể không ổn định trên một số hệ thống. Hãy luôn cập nhật hệ điều hành và trình điều khiển video, đồng thời đặt lại thành Không nếu video ngừng phát.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Các thay đổi trong cài đặt siêu dữ liệu sẽ áp dụng cho nội dung mới. Để cập nhật nội dung hiện có, hãy làm mới từ trang chi tiết hoặc làm mới thư viện.';

  @override
  String get adminLibFetcherSettings => 'Cài đặt trình tải dữ liệu';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Tùy chọn hình ảnh cho $type';
  }

  @override
  String get adminLibFetchImages => 'Tải hình ảnh';

  @override
  String get adminLibMaxBackdrops => 'Số ảnh nền tối đa cho mỗi mục';

  @override
  String get adminLibMinBackdropWidth => 'Chiều rộng tối thiểu khi tải ảnh nền';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Vỏ hộp';

  @override
  String get adminImageTypeBoxRear => 'Vỏ hộp (mặt sau)';

  @override
  String get adminImageTypeDisc => 'Đĩa';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Chi tiết phương tiện';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'VD: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Ngôn ngữ gốc';

  @override
  String get adminMetadataFieldDateAdded => 'Ngày thêm';

  @override
  String get adminMetadataFieldArtists => 'Nghệ sĩ';

  @override
  String get adminMetadataFieldAlbumArtists => 'Nghệ sĩ album';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Tên phim bộ';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Số tập';

  @override
  String get adminMetadataFieldSeasonNumber => 'Số mùa';

  @override
  String get adminMetadataFieldTrackNumber => 'Số bài';

  @override
  String get adminMetadataFieldDiscNumber => 'Số đĩa';

  @override
  String get adminMetadataFieldAirTime => 'Giờ phát sóng';

  @override
  String get adminMetadataFieldRuntime => 'Thời lượng (phút)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Nơi sinh';

  @override
  String get adminMetadataFieldBirthDate => 'Ngày sinh';

  @override
  String get adminMetadataFieldBirthYear => 'Năm sinh';

  @override
  String get adminMetadataFieldDeathDate => 'Ngày mất';

  @override
  String get adminMetadataFieldAspectRatio => 'Tỷ lệ khung hình gốc';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Phát sóng trước mùa';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Phát sóng sau mùa';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Phát sóng trước tập';

  @override
  String get adminMetadataNamesHelp =>
      'Phân tách nhiều tên bằng dấu chấm phẩy.';

  @override
  String get adminMetadataSectionRatings => 'Xếp hạng';

  @override
  String get adminMetadataItemLocked =>
      'Siêu dữ liệu của mục này đang bị khóa. Hãy mở khóa trước khi nhận diện.';

  @override
  String get adminMetadataNameOrIdRequired => 'Nhập tên hoặc ID bên ngoài.';

  @override
  String get adminLibMetadataReaders => 'Trình đọc siêu dữ liệu';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Nhà cung cấp mục tương tự: $type';
  }

  @override
  String get adminLibMediaSegmentProviders =>
      'Nhà cung cấp phân đoạn phương tiện';

  @override
  String get adminLibEnableLibrary => 'Bật thư viện';

  @override
  String get adminLibEnableLibraryHelp =>
      'Tắt thư viện sẽ ẩn thư viện khỏi chế độ xem của mọi người dùng.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Lưu lời bài hát vào thư mục phương tiện';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Dùng ký tự phân tách thẻ tùy chỉnh';

  @override
  String get adminLibCustomTagDelimiters => 'Ký tự phân tách thẻ tùy chỉnh';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Các ký tự được dùng để phân tách thẻ.';

  @override
  String get adminLibDelimiterWhitelist => 'Danh sách ngoại lệ ký tự phân tách';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Các mục bỏ qua khi tách thẻ, mỗi mục một dòng.';

  @override
  String get adminLibDownloadLanguages => 'Ngôn ngữ tải xuống';

  @override
  String get adminLibraryFolderRequired =>
      'Thêm ít nhất một thư mục vào thư viện này.';

  @override
  String get adminRenameLibraryWarning =>
      'Đổi tên thư viện sẽ làm mất toàn bộ siêu dữ liệu của thư viện đó. Hãy thận trọng khi tiếp tục.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Xóa thư viện \"$name\"? Các tệp trên ổ đĩa sẽ không bị xóa.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Các vị trí phương tiện sau sẽ bị xóa khỏi thư viện:';

  @override
  String get adminRefreshMode => 'Chế độ làm mới';

  @override
  String get adminRefreshModeScan => 'Quét tệp mới và tệp đã cập nhật';

  @override
  String get adminRefreshModeMissing => 'Tìm siêu dữ liệu còn thiếu';

  @override
  String get adminReplaceTrickplayImages => 'Thay thế ảnh trickplay hiện có';

  @override
  String get adminRefreshDialogHelp =>
      'Siêu dữ liệu được làm mới dựa trên cài đặt và các dịch vụ internet đang bật trong bảng điều khiển.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown trên $total';
  }

  @override
  String get adminLiveTvTabSources => 'Bộ dò sóng và lịch phát sóng';

  @override
  String get adminLiveTvTabRecordings => 'Bản ghi';

  @override
  String get adminLiveTvAddTuner => 'Thêm thiết bị dò sóng';

  @override
  String get adminLiveTvEditTuner => 'Chỉnh sửa thiết bị dò sóng';

  @override
  String get adminLiveTvTunerType => 'Loại bộ dò sóng';

  @override
  String get adminLiveTvDetectDevices => 'Dò tìm thiết bị';

  @override
  String get adminLiveTvNoNewDevices => 'Không tìm thấy thiết bị mới';

  @override
  String get adminLiveTvDrmNote => 'Các kênh có DRM sẽ không được nhập.';

  @override
  String get adminLiveTvTunerSaved => 'Đã lưu bộ dò sóng';

  @override
  String get adminLiveTvDeleteTuner => 'Xóa thiết bị dò sóng';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Bạn có chắc muốn xóa thiết bị dò sóng này không?';

  @override
  String get adminLiveTvDeleteProvider => 'Xóa nhà cung cấp lịch phát sóng';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Bạn có chắc muốn xóa nhà cung cấp lịch phát sóng này không?';

  @override
  String get adminLiveTvProviderSaved => 'Đã lưu nhà cung cấp lịch phát sóng';

  @override
  String get adminLiveTvAddProvider => 'Thêm nhà cung cấp';

  @override
  String get adminLiveTvRefreshGuide => 'Làm mới dữ liệu lịch phát sóng';

  @override
  String get adminLiveTvMapChannels => 'Ánh xạ kênh';

  @override
  String get adminLiveTvNoTunerChannels =>
      'Không tìm thấy kênh nào từ bộ dò sóng';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Đường dẫn hoặc URL đến tệp XMLTV. Máy chủ sẽ đọc và kiểm tra bản cập nhật của tệp này. Bạn tự chịu trách nhiệm tạo và cập nhật tệp.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Tạo tài khoản tại $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Đăng nhập';

  @override
  String get adminLiveTvSdLineup => 'Danh sách kênh';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Chọn một danh sách kênh. Nếu không có mục nào được liệt kê, hãy kiểm tra tên người dùng, mật khẩu và mã bưu chính của bạn.';

  @override
  String get adminLiveTvGuideDays => 'Số ngày dữ liệu lịch phát sóng cần tải';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Càng nhiều ngày thì bạn càng có thể lên lịch xa hơn và xem được nhiều lịch phát sóng hơn, nhưng thời gian tải sẽ lâu hơn. Chế độ Tự động sẽ chọn giá trị dựa trên số lượng kênh.';

  @override
  String get adminLiveTvRecordingPath => 'Đường dẫn lưu bản ghi mặc định';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Nơi lưu các bản ghi. Nếu để trống, máy chủ sẽ dùng thư mục dữ liệu chương trình.';

  @override
  String get adminLiveTvStartWhenPossible => 'Bắt đầu khi có thể';

  @override
  String get adminLiveTvStopWhenPossible => 'Dừng khi có thể';

  @override
  String get adminLiveTvMinutesBefore => 'phút trước';

  @override
  String get adminLiveTvMinutesAfter => 'phút sau';

  @override
  String get adminLiveTvSectionGuide => 'Dữ liệu lịch phát sóng';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Cài đặt ghi hình mặc định';

  @override
  String get adminLiveTvSectionMetadata => 'Siêu dữ liệu bản ghi';

  @override
  String adminUserLastActivity(String time) {
    return 'Hoạt động gần nhất $time';
  }

  @override
  String get adminCurrentPassword => 'Mật khẩu hiện tại';

  @override
  String get adminChannelAccess => 'Quyền truy cập kênh';

  @override
  String get adminDeviceAccess => 'Quyền truy cập thiết bị';

  @override
  String get adminDeleteFromAllLibraries => 'Tất cả thư viện';

  @override
  String get adminUserDisabledBanner =>
      'Người dùng này đang bị vô hiệu hóa. Tắt tùy chọn Vô hiệu hóa trong mục Quyền để cho phép họ đăng nhập lại.';

  @override
  String get adminNewPasswordEmpty => 'Mật khẩu mới không được để trống';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Thời gian bắt đầu phải trước thời gian kết thúc';

  @override
  String get adminDashboardAlerts => 'Cảnh báo';

  @override
  String get adminSessionGoHome => 'Về màn hình chính';

  @override
  String get adminPlayMethodRemux => 'Đang remux';

  @override
  String get adminPlayMethodDirectStream => 'Đang truyền phát trực tiếp';

  @override
  String get adminPlayMethodDirectPlay => 'Đang phát trực tiếp';

  @override
  String get adminLogLevelTrace => 'Truy vết';

  @override
  String get adminLogLevelDebug => 'Gỡ lỗi';

  @override
  String get adminLogLevelInformation => 'Thông tin';

  @override
  String get adminLogLevelWarning => 'Cảnh báo';

  @override
  String get adminLogLevelError => 'Lỗi';

  @override
  String get adminLogLevelCritical => 'Nghiêm trọng';

  @override
  String get adminLogLevelNone => 'Không có';

  @override
  String get adminActivityAllUsers => 'Tất cả người dùng';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Chạy lần cuối lúc $time, mất $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Thất bại';

  @override
  String get adminTaskResultCancelled => 'Đã hủy';

  @override
  String get adminTaskResultAborted => 'Bị hủy do máy chủ tắt';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds giây';
  }

  @override
  String get adminDeleteTaskTrigger => 'Xóa điều kiện kích hoạt tác vụ';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Bạn có chắc muốn xóa điều kiện kích hoạt tác vụ này không?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Mỗi $minutes phút';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Mỗi $hours giờ';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes phút';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours giờ';
  }

  @override
  String get adminTimeLimitHours => 'Giới hạn thời gian (giờ)';

  @override
  String get adminTranscodingDecodingFor => 'Bật giải mã phần cứng cho';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Số luồng tối đa mà tác vụ chuyển mã có thể dùng. Ít luồng hơn giúp giảm mức dùng CPU nhưng có thể quá chậm để phát mượt mà.';

  @override
  String get adminTranscodingThreadMax => 'Tối đa';

  @override
  String get adminTranscodingFfmpegPath => 'Đường dẫn FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg mà máy chủ sử dụng. Tùy chọn này được đặt trên máy chủ, không phải tại đây.';

  @override
  String get adminTranscodingAudioSeek => 'Chiến lược tua âm thanh';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Cách máy chủ xử lý âm thanh khi bạn tua trong luồng HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Cắt âm thanh sao chép';

  @override
  String get adminTranscodingTranscodeAudio => 'Chuyển mã âm thanh';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Thời gian tối thiểu để tiếp tục sách nói (phút)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Sách nói dừng trước mốc này sẽ được tính là chưa nghe.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Số phút còn lại để tiếp tục sách nói';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Sách nói dừng khi còn ít hơn số phút này sẽ được tính là đã nghe.';

  @override
  String get adminBrandingSplashSection => 'Màn hình chờ';

  @override
  String get adminBrandingSectionWebClient => 'Ứng dụng web';

  @override
  String get adminBrandingSplashSizeHint =>
      'Ảnh tùy chỉnh nên có tỷ lệ khung hình 16x9 với kích thước tối thiểu 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Cài đặt địa chỉ máy chủ';

  @override
  String get adminNetworkingSectionHttps => 'Cài đặt HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Cài đặt truy cập từ xa';

  @override
  String get adminNetworkingSectionIpProtocols => 'Giao thức IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Phát hiện mạng';

  @override
  String get adminNetworkingSectionFirewall => 'Cài đặt tường lửa và proxy';

  @override
  String get adminNetworkingLocalHttpPort => 'Số cổng HTTP cục bộ';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Số cổng TCP cho máy chủ HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Lắng nghe trên cổng HTTPS. Cần thiết lập chứng chỉ hợp lệ để tùy chọn này có hiệu lực.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Số cổng HTTPS cục bộ';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Số cổng TCP cho máy chủ HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Thêm thư mục con vào URL máy chủ, ví dụ https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Liên kết với địa chỉ mạng cục bộ';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Ghi đè địa chỉ IP cục bộ của máy chủ HTTP. Để trống để liên kết với tất cả địa chỉ. Cần khởi động lại sau khi thay đổi.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Địa chỉ IP hoặc mục IP/netmask của mạng được coi là cục bộ đối với giới hạn băng thông và truy cập từ xa. Để trống để coi mọi địa chỉ RFC1918 là cục bộ.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Địa chỉ IP hoặc tên máy chủ của proxy đứng trước máy chủ này. Cần thiết để đọc tiêu đề X-Forwarded-For. Cần khởi động lại sau khi thay đổi.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Đường dẫn chứng chỉ SSL tùy chỉnh';

  @override
  String get adminNetworkingCertPathHelp =>
      'Đường dẫn đến tệp PKCS #12 chứa chứng chỉ và khóa riêng tư, dùng cho TLS trên tên miền tùy chỉnh.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Nhập mật khẩu nếu chứng chỉ của bạn yêu cầu.';

  @override
  String get adminNetworkingAllowRemote =>
      'Cho phép kết nối từ xa đến máy chủ này';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Khi tắt, mọi kết nối từ xa sẽ bị chặn.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Địa chỉ IP hoặc mục IP/netmask của mạng từ xa. Để trống để cho phép mọi địa chỉ từ xa.';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'Chế độ lọc địa chỉ IP từ xa';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Cổng công khai được ánh xạ tới cổng HTTP cục bộ.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Cổng công khai được ánh xạ tới cổng HTTPS cục bộ.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Bật tự động phát hiện';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Cho phép ứng dụng tìm thấy máy chủ này qua cổng UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Dùng chung URI máy chủ công bố cho cả truy cập nội bộ và bên ngoài';

  @override
  String get adminNetworkingPublishedUri => 'URI máy chủ công bố';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Ghi đè URI do máy chủ cung cấp, dựa trên giao diện mạng hoặc địa chỉ IP của thiết bị khách.';

  @override
  String get adminNetworkingInternalUri => 'URI nội bộ';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI máy chủ công bố cho truy cập nội bộ.';

  @override
  String get adminNetworkingExternalUri => 'URI bên ngoài';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI máy chủ công bố cho truy cập bên ngoài.';

  @override
  String get adminNetworkingOtherPublishedUris => 'URI công bố khác';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI cho một mạng con hoặc giao diện mạng, viết theo dạng subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Tạo và khôi phục bản chụp của máy chủ. Bản chụp có thể bao gồm cơ sở dữ liệu, siêu dữ liệu, phụ đề và ảnh xem trước khi tua.';

  @override
  String get adminBackupDisclaimer =>
      'Tùy vào dung lượng thư viện, quá trình sao lưu có thể mất khá lâu.';

  @override
  String get adminBackupTasksWarningTitle => 'Có tác vụ theo lịch đang chạy';

  @override
  String get adminBackupTasksWarning =>
      'Hãy dừng các tác vụ này hoặc đợi chúng hoàn tất trước khi tạo bản sao lưu.';

  @override
  String get adminBackupArchiveNotFound =>
      'Máy chủ không tìm thấy tệp sao lưu này.';

  @override
  String get adminRestoreInProgress => 'Đang khôi phục';

  @override
  String get adminRestoreWaitingForServer =>
      'Đang chờ máy chủ hoạt động trở lại.';

  @override
  String get adminRestoreSucceeded => 'Khôi phục hoàn tất';

  @override
  String get adminLogWatch => 'Xem';

  @override
  String get adminLogStopWatching => 'Ngừng xem';

  @override
  String get adminPluginInstallConfirmTitle => 'Xác nhận cài đặt plugin';

  @override
  String get adminPluginInstallDisclaimer =>
      'Cài đặt plugin bên thứ ba tiềm ẩn rủi ro. Plugin có thể chứa mã không ổn định hoặc độc hại và có thể thay đổi bất cứ lúc nào. Chỉ cài đặt plugin từ tác giả bạn tin tưởng và hiểu rõ những gì plugin có thể làm, như truy vấn dịch vụ bên ngoài, làm chậm quá trình quét thư viện hoặc thêm tác vụ nền.';

  @override
  String get adminGroupOverview => 'Tổng quan';

  @override
  String get adminGroupLibrary => 'Thư viện';

  @override
  String get adminGroupPlayback => 'Phát lại';

  @override
  String get adminGroupPeople => 'Mọi người';

  @override
  String get adminGroupSystem => 'Hệ thống';

  @override
  String get adminAreasLabel => 'Khu vực quản trị';

  @override
  String get adminPagesLabel => 'Trang';

  @override
  String get adminPageDescDashboard =>
      'Tình trạng máy chủ, phiên và hoạt động gần đây';

  @override
  String get adminPageDescAnalytics =>
      'Dung lượng thư viện, codec và định dạng';

  @override
  String get adminPageDescActivity => 'Mọi sự kiện đã diễn ra trên máy chủ';

  @override
  String get adminPageDescTasks =>
      'Tác vụ quét, dọn dẹp và điều kiện kích hoạt';

  @override
  String get adminPageDescLibraries =>
      'Thư mục, trình quét và nguồn lấy siêu dữ liệu';

  @override
  String get adminPageDescDisplay => 'Cách thư viện hiển thị với người dùng';

  @override
  String get adminPageDescMetadata => 'Ngôn ngữ, quốc gia và hình ảnh mặc định';

  @override
  String get adminPageDescNfo => 'Đọc và lưu tệp NFO của Kodi';

  @override
  String get adminPageDescLiveTv => 'Bộ thu, dữ liệu lịch phát sóng và bản ghi';

  @override
  String get adminPageDescTranscoding =>
      'Tăng tốc phần cứng, bộ mã hóa, ánh xạ tông màu';

  @override
  String get adminPageDescResume =>
      'Thời điểm tính mục là đã bắt đầu hoặc đã xem';

  @override
  String get adminPageDescStreaming => 'Giới hạn tốc độ bit từ xa';

  @override
  String get adminPageDescTrickplay => 'Hình thu nhỏ xem trước khi tua';

  @override
  String get adminPageDescUsers =>
      'Tài khoản, quyền truy cập và kiểm soát của phụ huynh';

  @override
  String get adminPageDescDevices => 'Thiết bị đã đăng nhập và tên thiết bị';

  @override
  String get adminPageDescApiKeys => 'Khóa cho ứng dụng và tập lệnh';

  @override
  String get adminPageDescSettings =>
      'Tên máy chủ, ngôn ngữ, đường dẫn, hiệu năng';

  @override
  String get adminPageDescBranding =>
      'Thông báo đăng nhập, CSS tùy chỉnh, màn hình chờ';

  @override
  String get adminPageDescNetworking => 'Cổng, HTTPS, LAN và truy cập từ xa';

  @override
  String get adminPageDescPlugins => 'Plugin đã cài đặt và danh mục';

  @override
  String get adminPageDescRepositories => 'Nguồn cung cấp plugin';

  @override
  String get adminPageDescBackups => 'Tạo và khôi phục bản sao lưu máy chủ';

  @override
  String get adminPageDescLogs => 'Tệp nhật ký máy chủ';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Tìm trong $count cài đặt';
  }

  @override
  String get adminSearchNoResults => 'Không có cài đặt phù hợp';

  @override
  String get adminSearchClear => 'Xóa tìm kiếm';

  @override
  String get adminUnsavedChanges => 'Thay đổi chưa lưu';

  @override
  String get adminDiscard => 'Bỏ thay đổi';

  @override
  String get adminLeaveTitle => 'Bỏ các thay đổi chưa lưu?';

  @override
  String get adminLeaveMessage => 'Các thay đổi trên trang này chưa được lưu.';

  @override
  String get adminKeepEditing => 'Tiếp tục chỉnh sửa';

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
  String get adminMetadataFieldCustomRating => 'Đánh giá tùy chỉnh';

  @override
  String get adminMetadataFieldTagline => 'Dòng giới thiệu';

  @override
  String get adminMetadataFieldOverview => 'Tổng quan';

  @override
  String get adminMetadataFieldDisplayOrder => 'Thứ tự hiển thị';

  @override
  String get adminMetadataDisplayOrderAired => 'Phát sóng';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Ngày phát sóng gốc';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Tuyệt đối';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Kỹ thuật số';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Mạch truyện';

  @override
  String get adminMetadataDisplayOrderProduction => 'Sản xuất';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Thay thế';

  @override
  String get adminMetadataDisplayOrderRegional => 'Khu vực';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD thay thế';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Ngày sửa đổi';

  @override
  String get adminMetadataDisplayOrderSortName => 'Tên sắp xếp';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Ngày phát hành';

  @override
  String get adminMetadataSettings => 'Cài đặt siêu dữ liệu';

  @override
  String get adminMetadataDownloadLanguage => 'Ngôn ngữ tải xuống ưu tiên';

  @override
  String get adminMetadataCountryRegion => 'Quốc gia/Khu vực';

  @override
  String get adminMetadataInheritHelp =>
      'Giữ ở mức Mặc định để kế thừa cài đặt từ mục cha hoặc từ mặc định của máy chủ.';

  @override
  String get adminMetadataField3DFormat => 'Định dạng 3D';

  @override
  String get adminMetadataPersonKindActor => 'Diễn viên';

  @override
  String get adminMetadataPersonKindDirector => 'Đạo diễn';

  @override
  String get adminMetadataPersonKindComposer => 'Nhà soạn nhạc';

  @override
  String get adminMetadataPersonKindWriter => 'Biên kịch';

  @override
  String get adminMetadataPersonKindGuestStar => 'Diễn viên khách mời';

  @override
  String get adminMetadataPersonKindProducer => 'Nhà sản xuất';

  @override
  String get adminMetadataPersonKindConductor => 'Nhạc trưởng';

  @override
  String get adminMetadataPersonKindLyricist => 'Người viết lời';

  @override
  String get adminMetadataPersonKindArranger => 'Người phối khí';

  @override
  String get adminMetadataPersonKindEngineer => 'Kỹ sư âm thanh';

  @override
  String get adminMetadataPersonKindMixer => 'Kỹ sư hòa âm';

  @override
  String get adminMetadataPersonKindRemixer => 'Người phối lại';

  @override
  String get adminMetadataPersonKindCreator => 'Nhà sáng tạo';

  @override
  String get adminMetadataPersonKindArtist => 'Nghệ sĩ';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Nghệ sĩ album';

  @override
  String get adminMetadataPersonKindAuthor => 'Tác giả';

  @override
  String get adminMetadataPersonKindIllustrator => 'Họa sĩ minh họa';

  @override
  String get adminMetadataPersonKindPenciller => 'Họa sĩ vẽ chì';

  @override
  String get adminMetadataPersonKindInker => 'Họa sĩ đi nét';

  @override
  String get adminMetadataPersonKindColorist => 'Họa sĩ tô màu';

  @override
  String get adminMetadataPersonKindLetterer => 'Người chèn chữ';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Họa sĩ bìa';

  @override
  String get adminMetadataPersonKindEditor => 'Biên tập viên';

  @override
  String get adminMetadataPersonKindTranslator => 'Dịch giả';

  @override
  String get adminMetadataPersonKindNarrator => 'Người dẫn chuyện';

  @override
  String get adminMetadataAirDays => 'Ngày phát sóng';

  @override
  String get adminMetadataLockItem =>
      'Khóa mục này để ngăn thay đổi siêu dữ liệu trong tương lai';

  @override
  String get adminMetadataEnabledFields => 'Trường được bật';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Bỏ chọn một trường để khóa và ngăn thay đổi dữ liệu của trường đó.';

  @override
  String get adminMetadataLockFieldName => 'Tên';

  @override
  String get adminMetadataLockFieldOverview => 'Tổng quan';

  @override
  String get adminMetadataLockFieldGenres => 'Thể loại';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Phân loại độ tuổi';

  @override
  String get adminMetadataLockFieldCast => 'Mọi người';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Địa điểm sản xuất';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Nơi sinh';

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
  String get adminPluginsRestartRequired => 'Cần khởi động lại';

  @override
  String get adminPluginsNoSearchResults =>
      'Không có plugin nào phù hợp với tìm kiếm của bạn';

  @override
  String get adminPluginsNoneInstalled => 'Không có plugin nào được cài đặt';

  @override
  String get adminPluginsNoneActive => 'Không có plugin nào đang hoạt động';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Không có plugin nào cần khởi động lại máy chủ';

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
  String get syncPlayRepeatSubtitle => 'Phát lại một mục hoặc toàn bộ hàng chờ';

  @override
  String get syncPlayRepeatOne => 'Một';

  @override
  String get syncPlayShuffleSubtitle =>
      'Phát hàng chờ theo thứ tự hoặc ngẫu nhiên';

  @override
  String get syncPlayShuffleModeShuffled => 'Đã xáo trộn';

  @override
  String get syncPlayShuffleModeSorted => 'Đã sắp xếp';

  @override
  String get syncPlayParticipantYou => 'Bạn';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'chưa có nội dung trong hàng chờ';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Người khác có thể tham gia từ màn hình SyncPlay khi nhóm này đang hoạt động.';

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
      'Cùng xem với tất cả những người tham gia';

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
    return 'Nhóm có sẵn · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Không có nhóm nào';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Các nhóm do người khác tạo trên máy chủ này sẽ xuất hiện tại đây.';

  @override
  String get syncPlayJoinGroupQuestion => 'Tham gia nhóm SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Việc tham gia nhóm SyncPlay có thể thay thế hàng đợi phát lại hiện tại của bạn. Tiếp tục?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Việc tham gia nhóm có thể thay thế hàng chờ phát hiện tại của bạn.';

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
  String get kidsMode => 'Chế độ trẻ em';

  @override
  String get kidsModeSubtitle =>
      'Đơn giản hóa ứng dụng và khóa lối thoát bằng mã PIN';

  @override
  String get kidsModeExit => 'Thoát chế độ trẻ em';

  @override
  String get kidsModeExitSubtitle =>
      'Nhập mã PIN của bạn để khôi phục toàn bộ ứng dụng';

  @override
  String get kidsModeNoPin =>
      'Thiết bị này chưa có mã PIN Chế độ trẻ em nên chế độ này vẫn bật. Xóa dữ liệu ứng dụng để tắt.';

  @override
  String get kidsShowsTitle => 'Phim bộ của mình';

  @override
  String get kidsShowsSayIt => 'Nói tên';

  @override
  String get kidsShowsSpellIt => 'Đánh vần';

  @override
  String get kidsShowsEmpty => 'Chưa có phim bộ nào ở đây';

  @override
  String get kidsSpellPickLetter => 'Chọn một chữ cái';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Không có gì tên là “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Thử chữ cái khác, hoặc chọn một mục bên dưới';

  @override
  String get kidsMoviesTitle => 'Phim lẻ của mình';

  @override
  String get kidsMoviesEmpty => 'Chưa có phim lẻ nào ở đây';

  @override
  String get kidsGamesTitle => 'Trò chơi của mình';

  @override
  String get kidsGamesEmpty => 'Chưa có trò chơi nào ở đây';

  @override
  String kidsHomeGreeting(String name) {
    return 'Chào $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Hỏi $names';
  }

  @override
  String get kidsModeAskSubtitle => 'Gửi tin nhắn để nhờ tắt Chế độ trẻ em';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first hoặc $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Đang chờ $names trả lời';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title đồng ý rồi';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title bảo để lúc khác';
  }

  @override
  String get kidsModeAskEnded => 'Chưa ai trả lời. Bạn có thể hỏi lại sau.';

  @override
  String get kidsModeAskFailed => 'Không gửi được tin nhắn. Hãy thử lại.';

  @override
  String kidsAskTitle(String name) {
    return '$name muốn thoát Chế độ trẻ em';
  }

  @override
  String kidsAskBody(String name) {
    return 'Phê duyệt sẽ tắt Chế độ trẻ em trên thiết bị $name đang dùng.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Đang tắt Chế độ trẻ em cho $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Chế độ trẻ em vẫn bật cho $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title đã trả lời rồi';
  }

  @override
  String get kidsAskGone => 'Yêu cầu này đã kết thúc';

  @override
  String get kidsAskInKidsMode =>
      'Thiết bị này đang ở Chế độ trẻ em nên người lớn cần trả lời trên thiết bị riêng của mình.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Nhập mã PIN Chế độ trẻ em để chuyển sang $name';
  }

  @override
  String get kidsPlayerWords => 'Chữ trên màn hình';

  @override
  String get kidsPlayerAlmostDone => 'Sắp hết rồi!';

  @override
  String get pinIncorrect => 'Mã PIN không chính xác';

  @override
  String pinTryAgainIn(String wait) {
    return 'Nhập sai quá nhiều lần. Thử lại sau $wait.';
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
  String get removeFromPlaylist => 'Gỡ khỏi danh sách phát';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Xóa $item khỏi $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Không thể xóa khỏi danh sách phát';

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
  String get playerTooltipPictureInPicture => 'Hình trong hình';

  @override
  String get playerTooltipExitPictureInPicture => 'Thoát hình trong hình';

  @override
  String get playerPlayingInPictureInPicture =>
      'Đang phát ở chế độ hình trong hình';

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
  String get playerTooltipMinimize => 'Thu nhỏ trình phát';

  @override
  String get miniPlayerOpenPlayer => 'Mở trình phát';

  @override
  String get contextMenuMarkWatched => 'Đánh dấu là đã xem';

  @override
  String get contextMenuMarkUnwatched => 'Đánh dấu là chưa xem';

  @override
  String get contextMenuAddToFavorites => 'Thêm vào mục yêu thích';

  @override
  String get contextMenuRemoveFromFavorites => 'Xóa khỏi Mục yêu thích';

  @override
  String get contextMenuGoToSeason => 'Đi đến mùa';

  @override
  String get contextMenuGoToSeries => 'Đi tới loạt bài';

  @override
  String get contextMenuHideFromContinueWatching => 'Ẩn khỏi Tiếp tục xem';

  @override
  String get contextMenuHideFromNextUp => 'Ẩn khỏi Tiếp theo';

  @override
  String get contextMenuAddToCollection => 'Thêm vào bộ sưu tập';

  @override
  String get contextMenuRemoveFromCollection => 'Gỡ khỏi bộ sưu tập';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Gỡ $item khỏi $collection? Mục này vẫn còn trong thư viện của bạn.';
  }

  @override
  String get removeFromCollectionFailed => 'Không thể xóa khỏi bộ sưu tập';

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
      'Chứng chỉ của máy chủ này không đáng tin cậy. Nếu đây là máy chủ của bạn và dùng chứng chỉ tự ký hoặc riêng tư, bạn có thể cho phép tại đây.';

  @override
  String get clientCertTitle => 'Chứng chỉ máy khách';

  @override
  String clientCertHost(String host) {
    return 'Chứng chỉ cho $host';
  }

  @override
  String get clientCertChooseFile => 'Chọn tệp';

  @override
  String get clientCertPassword => 'Mật khẩu chứng chỉ';

  @override
  String get clientCertStartUpload => 'Gửi từ điện thoại';

  @override
  String get clientCertUploadHint =>
      'Quét mã này bằng điện thoại hoặc mở địa chỉ trên trình duyệt của điện thoại, sau đó chọn tệp và nhập mật khẩu của tệp.';

  @override
  String get clientCertStopUpload => 'Ngừng chờ';

  @override
  String get clientCertNoFileData => 'Không thể đọc tệp. Hãy thử lại.';

  @override
  String get clientCertPickFailed => 'Không thể mở trình chọn tệp.';

  @override
  String get clientCertUploadFailed =>
      'Không thể khởi chạy trang tải lên. Hãy thử lại.';

  @override
  String get clientCertNoSecureStorage =>
      'Thiết bị này không có bộ nhớ bảo mật nên không thể lưu chứng chỉ. Trên Linux, hãy cài đặt libsecret rồi thử lại.';

  @override
  String get clientCertDecodeFailed =>
      'Không thể đọc tệp đó dưới dạng chứng chỉ. Hãy đảm bảo tệp có định dạng .p12 hoặc .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Mật khẩu đó không thể mở khóa chứng chỉ này.';

  @override
  String get clientCertRequired =>
      'Máy chủ này cần chứng chỉ máy khách (mTLS). Hãy thêm một chứng chỉ cho địa chỉ máy chủ này để tiếp tục.';

  @override
  String clientCertExpired(String date) {
    return 'Chứng chỉ cho máy chủ này đã hết hạn vào $date. Hãy thay thế để tiếp tục.';
  }

  @override
  String get clientCertAddButton => 'Thêm chứng chỉ máy khách';

  @override
  String get settingsClientCertificates => 'Chứng chỉ máy khách';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Chứng chỉ ứng dụng xuất trình cho máy chủ có yêu cầu (mTLS)';

  @override
  String get clientCertSubject => 'Chủ thể';

  @override
  String clientCertExpires(String date) {
    return 'Hết hạn vào $date';
  }

  @override
  String get clientCertReplace => 'Thay thế';

  @override
  String get clientCertAdd => 'Thêm chứng chỉ';

  @override
  String get clientCertAddHostPrompt => 'Tên máy chủ nào cần chứng chỉ?';

  @override
  String get itemBlockedByParentalControls => 'Nội dung này không khả dụng';

  @override
  String get blockedRatingsCeilingHint =>
      'Chặn một mức phân loại độ tuổi cũng sẽ chặn tất cả các mức cao hơn.';

  @override
  String get blockedRatingsUnrankedSection => 'Chỉ chặn đúng mức này';

  @override
  String get settingsHomePage => 'Trang chủ';

  @override
  String get settingsTwentyFourHourClock => 'Đồng hồ 24 giờ';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Sử dụng định dạng thời gian 24 giờ ở bất cứ nơi nào đồng hồ được hiển thị';

  @override
  String get settingsDateFormat => 'Định dạng ngày';

  @override
  String get settingsDateFormatDescription =>
      'Chọn hiển thị tháng-ngày, ngày-tháng hoặc mặc định theo khu vực cho lịch và ngày phát hành';

  @override
  String get dateFormatSystem => 'Mặc định theo khu vực';

  @override
  String get dateFormatMonthDay => 'Tháng / Ngày (thg 11 10)';

  @override
  String get dateFormatDayMonth => 'Ngày / Tháng (10 thg 11)';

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
      'Hiển thị nút Truyền hình trực tiếp trên thanh điều hướng khi máy chủ có thư viện Truyền hình trực tiếp';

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
  String get useNativeEmulator => 'Giả lập gốc';

  @override
  String get useNativeEmulatorSubtitle =>
      'Chơi trò chơi bằng nhân giả lập gốc thay vì trình phát web EmulatorJS';

  @override
  String get emulatorCores => 'Nhân giả lập';

  @override
  String get emulatorCoresSubtitle =>
      'Tải xuống hệ máy để chơi trò chơi qua giả lập gốc';

  @override
  String get emulatorCoresDescription =>
      'Chọn các hệ máy muốn cài đặt. Nhân giả lập do dự án libretro cung cấp, giúp trò chơi chạy trực tiếp trên thiết bị thay vì qua trình duyệt.';

  @override
  String get emulatorCoreDownloading => 'Đang tải xuống';

  @override
  String get emulatorCoreUnavailable => 'Không khả dụng cho thiết bị này';

  @override
  String get emulatorCoreDownloadFailed =>
      'Không thể tải xuống nhân giả lập. Hãy kiểm tra kết nối và thử lại.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Đặt lại cài đặt $system về mặc định';
  }

  @override
  String get emulatorCoreSettingsReset => 'Đã đặt lại cài đặt về mặc định.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Không thể đặt lại cài đặt. Hãy kiểm tra kết nối và thử lại.';

  @override
  String get downloadedGames => 'Trò chơi đã tải xuống';

  @override
  String get downloadedGamesSubtitle =>
      'Giải phóng dung lượng do tệp trò chơi sử dụng';

  @override
  String get downloadedGamesDescription =>
      'Trò chơi được sao chép vào thiết bị này trước khi chơi. Hãy xóa những trò chơi bạn đã chơi xong để giải phóng dung lượng. Bản lưu được giữ trên máy chủ và sẽ không bị xóa.';

  @override
  String get downloadedGamesEmpty =>
      'Chưa có trò chơi nào được tải xuống thiết bị này.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count trò chơi, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Xóa tất cả';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Xóa $title khỏi thiết bị này? Trò chơi sẽ được tải lại vào lần chơi tiếp theo.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Xóa tất cả trò chơi đã tải xuống khỏi thiết bị này? Các trò chơi sẽ được tải lại vào lần chơi tiếp theo.';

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
    return 'Phân đoạn $segment';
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
  String get settingsSkipButtonAutoHide => 'Tự động ẩn nút bỏ qua';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Tự động ẩn nút bỏ qua giới thiệu và kết thúc sau vài giây.';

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
  String get settingsRedetectDisplay => 'Phát hiện lại màn hình';

  @override
  String get settingsRedetectDisplayDescription =>
      'Kiểm tra lại các định dạng HDR mà TV hỗ trợ. Hãy dùng tùy chọn này nếu nội dung Dolby Vision hoặc HDR10 bị chuyển mã do TV hoặc bộ thu được bật sau.';

  @override
  String get settingsDisplayIsSdr => 'TV của tôi không hỗ trợ HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Ngừng báo cáo hỗ trợ HDR cho màn hình này. Chỉ dùng tùy chọn này nếu quá trình phát hiện vẫn ghi nhận HDR mà TV thực tế không thể hiển thị.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Đã phát hiện lại màn hình: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'Không phát hiện định dạng HDR nào';

  @override
  String get settingsDisplayMarkedSdr => 'Đã lưu màn hình ở chế độ SDR';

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
  String get settingsHideControlsAfter => 'Ẩn điều khiển sau';

  @override
  String get settingsHideControlsAfterDescription =>
      'Thời gian các nút điều khiển trình phát hiển thị trên màn hình sau lần nhấn nút, chạm hoặc di chuyển chuột cuối cùng.';

  @override
  String get settingsHdrControlsDimming => 'Làm mờ điều khiển khi phát HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Màu trắng trông chói hơn nhiều cạnh video HDR nên điều khiển trình phát sẽ mờ đi theo mức này khi phát.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Dòng bit AC3 sang bộ giải mã bên ngoài';

  @override
  String get settingsCinemaMode => 'Chế độ rạp chiếu phim';

  @override
  String get settingsCinemaModeSubtitle =>
      'Phát đoạn giới thiệu/đoạn trước trước tính năng chính';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode cho tập phim';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Phát cả video mở đầu trước các tập phim';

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
      'Phát Dolby Vision kèm HDR10+ dưới dạng HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Loại bỏ lớp Dolby Vision đối với video cũng có HDR10+. Hãy bật tùy chọn này nếu các video đó có âm thanh nhưng màn hình bị đen.';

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
  String get libraryCardTitles => 'Tiêu đề dưới áp phích';

  @override
  String get libraryCardTitlesDescription =>
      'Hiển thị tiêu đề và chi tiết của từng mục bên dưới hình ảnh trong lưới thư viện.';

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
      'Không thể tải xuống chủ đề này. Kiểm tra kết nối và thử lại.';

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
      'Chủ đề từ máy chủ của bạn và chủ đề đã lưu từ Cửa hàng chủ đề. Tại đây chỉ có thể xóa chủ đề từ Cửa hàng chủ đề.';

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
  String get themePreview => 'Xem trước';

  @override
  String get themePreviewKeep => 'Giữ';

  @override
  String get themePreviewRevert => 'Hoàn tác';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName có bố cục riêng';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Áp dụng luôn bố cục này trên thiết bị? Các cài đặt sẽ thay đổi: $settings.';
  }

  @override
  String get themeLayoutUse => 'Dùng bố cục này';

  @override
  String get themeLayoutKeepMine => 'Giữ cài đặt của tôi';

  @override
  String get themeLayoutRestore => 'Khôi phục bố cục trước đó';

  @override
  String get themeLayoutScreens => 'Bố cục trang chi tiết';

  @override
  String get themeLayoutMediaBar => 'Bố cục thanh nội dung';

  @override
  String get themeScreenLayouts => 'Dùng bố cục của chủ đề';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName sắp xếp thanh phương tiện theo bố cục riêng, thay cho chế độ ở trên';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName sắp xếp trang này theo bố cục riêng, thay cho kiểu ở trên';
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
  String get homeRowsStyleCarousel => 'Băng chuyền';

  @override
  String get homeRowsSection => 'Hàng nhà';

  @override
  String get rowsType => 'Loại hàng';

  @override
  String get rowsTypeDescription =>
      'Classic giữ loại hình ảnh và lớp phủ thông tin trên mỗi hàng. Hiện đại sử dụng các hàng từ dọc đến phông nền.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Thẻ hiện đại trên hàng Nội dung của tôi';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Hiển thị áp phích tùy chỉnh có thể mở rộng khi được chọn. Tắt để luôn hiển thị hình thu nhỏ nằm ngang.';

  @override
  String get homeRowsAllRows => 'Tất cả hàng';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Các hàng đặt chế độ Theo tất cả hàng sẽ dùng thiết lập này';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Ảnh thẻ cho các hàng đặt chế độ Theo tất cả hàng';

  @override
  String get homeRowTypeCarouselDescription => 'Bảng chi tiết bên dưới hàng';

  @override
  String get homeRowTypeModernDescription => 'Dòng thông tin ngắn dưới thẻ';

  @override
  String get homeRowTypeClassicDescription =>
      'Chọn loại ảnh, chi tiết hiển thị ở đầu Trang chủ';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Thẻ giữ nguyên tỷ lệ, không hiện chi tiết';

  @override
  String get homeRowFollowAllRows => 'Theo tất cả hàng';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Hiện tại: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Theo tất cả hàng ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Bật chi tiết';

  @override
  String get homeRowDetailsOff => 'Tắt chi tiết';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Hiện chi tiết của mục đang chọn trong bảng dưới hàng';

  @override
  String get homeRowDetailsModernDescription =>
      'Hiện đánh giá và tóm tắt của mục đang chọn dưới thẻ';

  @override
  String get homeRowDetailsClassicDescription =>
      'Hiện chi tiết của mục đang chọn ở đầu Trang chủ';

  @override
  String get homeRowImageTypeDescription => 'Ảnh thẻ cho hàng này';

  @override
  String get homeRowOptions => 'Tùy chọn';

  @override
  String get homeRowShowOnHome => 'Hiện trên Trang chủ';

  @override
  String get homeRowMusicNote =>
      'Hàng nhạc giữ ảnh bìa vuông và không hiện chi tiết, nên các tùy chọn Băng chuyền, Loại ảnh và Chi tiết không khả dụng tại đây.';

  @override
  String get homeRowMyMediaNote =>
      'Nội dung của tôi giữ các ô thư viện và không hiện chi tiết, nên các tùy chọn Băng chuyền, Loại ảnh và Chi tiết không khả dụng tại đây.';

  @override
  String get homeRowMergedNextUpNote =>
      'Đã gộp với Tiếp tục xem, dùng chung giao diện của hàng đó.';

  @override
  String get sortOrder => 'Thứ tự sắp xếp';

  @override
  String get ascending => 'Tăng dần';

  @override
  String get descending => 'Giảm dần';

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
      'Sắp xếp các hàng Yêu thích theo thứ tự tăng dần hoặc giảm dần.';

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
      'Sắp xếp các hàng Bộ sưu tập theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get collectionsRowShowEpisodes => 'Hiển thị từng tập riêng lẻ';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Mở rộng phim bộ để hiển thị riêng từng tập.';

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
      'Sắp xếp các hàng Thể loại theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get genresRowItems => 'Các mục hàng thể loại';

  @override
  String get genresRowItemsDescription =>
      'Hiển thị Phim, Bộ hoặc cả hai trong hàng Thể loại.';

  @override
  String get displayStudiosRows => 'Hiển thị hàng hãng phim';

  @override
  String get displayStudiosRowsSubtitle =>
      'Hiển thị hàng Hãng phim trong các mục Trang chủ.';

  @override
  String get sinceYouWatched => 'Vì bạn đã xem';

  @override
  String get sinceYouWatchedRowTitle => 'Vì bạn đã xem';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Vì bạn đã xem \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Hàng Vì bạn đã xem $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Hiển thị hàng Vì bạn đã xem';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Hiển thị và tùy chỉnh hàng Vì bạn đã xem trong Mục trang chủ.';

  @override
  String get sinceYouWatchedSource => 'Nguồn đề xuất';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Chọn nguồn đề xuất (Moonfin đề xuất: thuật toán cục bộ tùy chỉnh; Máy chủ đề xuất: từ máy chủ nội dung của bạn; hoặc chỉ số tương đồng của TMDb. Lưu ý: Đề xuất trực tuyến yêu cầu tích hợp Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Gợi ý';

  @override
  String get sinceYouWatchedSourceServer => 'Đề xuất từ máy chủ';

  @override
  String get sinceYouWatchedSourceOnline => 'Độ tương đồng TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Loại nguồn';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Chọn loại nội dung muốn đề xuất';

  @override
  String get sinceYouWatchedSourceItem => 'Mục nguồn';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Chọn mục nguồn làm cơ sở đề xuất';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Đã xem gần đây';

  @override
  String get sinceYouWatchedNumRows => 'Số hàng muốn thêm';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Chọn số hàng Vì bạn đã xem muốn hiển thị (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Bao gồm mục đã xem trước đó';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Bao gồm mục đã xem trong đề xuất';

  @override
  String get studiosRowSorting => 'Sắp xếp hàng hãng phim';

  @override
  String get studiosRowSortingDescription =>
      'Hàng hãng phim theo tên, mới thêm gần đây và nhiều tùy chọn khác.';

  @override
  String get studiosRowSortOrderDescription =>
      'Chọn thứ tự sắp xếp tăng dần hoặc giảm dần.';

  @override
  String get selectStudiosToInclude => 'Chọn hãng phim hiển thị';

  @override
  String get selectStudiosToIncludeDescription =>
      'Chọn hãng phim sẽ hiển thị trên hàng Trang chủ.';

  @override
  String get selectAllStudios => 'Chọn tất cả';

  @override
  String get deselectAllStudios => 'Bỏ chọn tất cả';

  @override
  String get tvStudiosFilter => 'Hãng phim truyền hình';

  @override
  String get movieStudiosFilter => 'Hãng phim điện ảnh';

  @override
  String get selectedStudiosFilter => 'Hãng phim đã chọn';

  @override
  String get unselectedStudiosFilter => 'Hãng phim chưa chọn';

  @override
  String get filtersHeader => 'Bộ lọc';

  @override
  String get showHeader => 'Hiển thị';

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
      'Sắp xếp các hàng Danh sách phát theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get playlistsRowShowEpisodes => 'Hiển thị từng tập riêng lẻ';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Mở rộng phim bộ để hiển thị riêng từng tập.';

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
      'Sắp xếp các hàng Âm thanh theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get sorting => 'Sắp xếp';

  @override
  String get imdbRowsSorting => 'Sắp xếp hàng IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Sắp xếp hàng IMDb theo tên, ngày phát hành, đánh giá và nhiều tiêu chí khác.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sắp xếp hàng IMDb theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get tmdbRowsSorting => 'Sắp xếp hàng TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Sắp xếp hàng TMDB theo tên, ngày phát hành, đánh giá và nhiều tiêu chí khác.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sắp xếp hàng TMDB theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get seerrRowsSorting => 'Sắp xếp hàng Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Sắp xếp hàng Seerr theo tên, ngày phát hành, đánh giá và nhiều tiêu chí khác.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sắp xếp hàng Seerr theo thứ tự tăng dần hoặc giảm dần.';

  @override
  String get externalRowSortDefault => 'Mặc định (theo thứ tự danh sách)';

  @override
  String get externalRowSortName => 'Tên';

  @override
  String get externalRowSortReleaseDate => 'Ngày phát hành';

  @override
  String get externalRowSortRating => 'Đánh giá';

  @override
  String get externalRowSortPopularity => 'Độ phổ biến';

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
  String get locallyDecodedCodecs => 'Codec giải mã trên thiết bị';

  @override
  String get transcodeTargetCodecs => 'Codec đích khi chuyển mã';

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
  String get hevcSoftwareDirectPlay =>
      'Phát trực tiếp HEVC (giải mã bằng phần mềm)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Phát HEVC tối đa 1080p từ tệp gốc thay vì yêu cầu máy chủ chuyển mã. Apple TV này giải mã bằng phần mềm nên các tệp 10-bit nặng hoặc có tốc độ bit cao có thể bị giật.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Phát trực tiếp 4K AV1 (giải mã bằng phần mềm)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Phát AV1 trên 1080p, gồm cả HDR10, từ tệp gốc thay vì yêu cầu máy chủ chuyển mã. Thiết bị này giải mã AV1 bằng phần mềm nên các tệp 4K nặng hoặc có tốc độ bit cao có thể bị giật.';

  @override
  String get cadenceSlowdown => 'Làm mượt 24 fps trên TV 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Khi tắt Khớp tốc độ khung hình, phát video 24 fps chậm hơn 0,1% để khớp với TV mà không rớt khung hình. Không áp dụng khi âm thanh được truyền qua bộ thu âm thanh.';

  @override
  String get upscaleLowResolutionVideo => 'Nâng cấp video dưới 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Làm nét video SD và 720p cho vừa màn hình. Yêu cầu iOS, tvOS hoặc macOS 26 và tiêu thụ nhiều năng lượng hơn. HDR và Dolby Vision vẫn phát như bình thường.';

  @override
  String get upscaleFullHdVideo => 'Nâng cấp video 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Làm nét video 1080p trên màn hình có độ phân giải trên 1080p, như TV 4K. Yêu cầu iOS, tvOS hoặc macOS 26 và tiêu thụ nhiều năng lượng hơn. Trên Apple TV, Dolby Atmos trong Dolby Digital Plus sẽ phát ở dạng âm thanh vòm thường.';

  @override
  String get upscaleAnimationLineArt => 'Nâng cấp anime kiểu nét vẽ';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Dùng bộ nâng cấp chuyên cho hoạt hình vẽ tay đối với phim hoạt hình và nội dung thuộc thể loại Anime, tối đa 1080p. Yêu cầu iOS, tvOS hoặc macOS 26 và tiêu thụ nhiều năng lượng hơn.';

  @override
  String get hdrToneMapping => 'Ánh xạ tông màu HDR';

  @override
  String get hdrToneMappingDescription =>
      'Đặt theo độ sáng tối đa của màn hình để Moonfin tự ánh xạ tông màu cho các nội dung HDR10 sáng hơn thay vì để màn hình xử lý. Yêu cầu tvOS hoặc macOS 26. Dolby Vision và HDR10+ vẫn phát như bình thường. Trên Apple TV, Dolby Atmos trong Dolby Digital Plus sẽ phát ở dạng âm thanh vòm thường.';

  @override
  String get binauralHeadphones => 'Âm thanh binaural cho tai nghe';

  @override
  String get binauralHeadphonesSubtitle =>
      'Phát âm thanh 5.1 và 7.1 dưới dạng stereo 3D để âm thanh vòm bao quanh bạn. Chỉ áp dụng khi đang kết nối tai nghe.';

  @override
  String get atmosSpeakerLayout => 'Bố cục loa Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Giữ lại Dolby Atmos trên video do Apple TV tự giải mã, như AV1. Chọn bố cục loa của bộ thu âm thanh hoặc loa thanh, hoặc để tắt nếu thiết bị không có Atmos.';

  @override
  String get loudnessTarget => 'Mức âm lượng mục tiêu';

  @override
  String get loudnessTargetDescription =>
      'Tăng âm lượng các phim và chương trình có bản phối nhỏ lên mức đồng đều. Không bao giờ giảm âm lượng. Khi bật, Atmos sẽ phát ở dạng âm thanh vòm thường và chế độ truyền qua sẽ tắt.';

  @override
  String get loudnessTargetStandard => 'Tiêu chuẩn (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Lớn (-16 LUFS)';

  @override
  String get bufferAhead => 'Tải trước bộ đệm';

  @override
  String get bufferAheadDescription =>
      'Lượng video được tải trước trong khi phát. Giá trị cao giúp phát ổn định khi mạng yếu nhưng tốn dung lượng lưu trữ hơn. Không áp dụng cho truyền hình trực tiếp và video chuyển mã.';

  @override
  String get bufferAheadWholeVideo => 'Toàn bộ video';

  @override
  String get cadenceTipTitle => 'Bật Khớp tốc độ khung hình';

  @override
  String get cadenceTipMessage =>
      'Video này không thể phát mượt ở tần số quét hiện tại của TV. Trên Apple TV, mở Cài đặt > Video và âm thanh > Khớp nội dung rồi bật Khớp tốc độ khung hình.';

  @override
  String get cadenceTipSlowdownHint =>
      'Hoặc bật Làm mượt 24 fps trên TV 60 Hz trong Moonfin tại Phát lại > Chất lượng & giải mã.';

  @override
  String get useExternalPlayer => 'Sử dụng trình phát bên ngoài';

  @override
  String get useExternalPlayerSubtitle =>
      'Mở tính năng phát lại video trong ứng dụng bên ngoài đã chọn của bạn trên Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Chỉ truyền hình trực tiếp';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Dùng trình phát bên ngoài cho truyền hình trực tiếp và phát mọi nội dung khác bằng trình phát tích hợp.';

  @override
  String get automaticQueuing => 'Xếp hàng tự động';

  @override
  String get preferSdhSubtitles => 'Ưu tiên phụ đề SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Ưu tiên các bản phụ đề SDH/CC khi tự động chọn.';

  @override
  String get preferTextSubtitles => 'Ưu tiên phụ đề văn bản';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Ưu tiên phụ đề dạng văn bản (SRT, VTT) hơn định dạng hình ảnh (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Ưu tiên phụ đề rời';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Ưu tiên tệp phụ đề rời hơn bản phụ đề nhúng.';

  @override
  String get rewindSubtitles => 'Phụ đề khi tua lùi ngắn';

  @override
  String get rewindSubtitlesDescription =>
      'Khi đang tắt phụ đề, tua lùi từ 30 giây trở xuống sẽ hiện phụ đề cho đến khi phát lại đến vị trí cũ.';

  @override
  String get quickSubtitleToggle => 'Bật/tắt nhanh phụ đề';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Nhấn Lên khi thanh điều khiển đang ẩn hoặc nhấn nhanh nút CC trên điều khiển để bật/tắt phụ đề. Nhấn giữ CC để chọn bản phụ đề.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Chạm vào nút phụ đề để bật/tắt phụ đề. Nhấn giữ để chọn bản phụ đề.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Nhấn C hoặc nhấp vào nút phụ đề để bật/tắt phụ đề. Nhấn giữ nút để chọn bản phụ đề.';

  @override
  String get quickSubtitleToggleToast => 'Thông báo bật/tắt phụ đề';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Hiện thông báo ngắn khi bật/tắt nhanh phụ đề.';

  @override
  String get playerSubtitlesOff => 'Phụ đề: Tắt';

  @override
  String playerSubtitlesOn(String track) {
    return 'Phụ đề: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Không có phụ đề khả dụng';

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
  String get personWebsite => 'Trang web chính thức';

  @override
  String get watchWithGroup => 'Xem cùng nhóm';

  @override
  String get watchPartyGroupSubtitles => 'Phụ đề cho mọi người';

  @override
  String get watchPartyOwnSubtitles => 'Mỗi người tự chọn';

  @override
  String get watchPartyLobby => 'Trong phòng chờ';

  @override
  String get watchPartyUpNextLabel => 'Tiếp theo';

  @override
  String get watchPartyRoomSettings => 'Cài đặt phòng';

  @override
  String get watchPartyCodeOrLink => 'Mã phòng hoặc liên kết mời';

  @override
  String get watchPartyCopyInvite => 'Sao chép liên kết mời';

  @override
  String get watchPartyInviteCopied => 'Đã sao chép liên kết mời';

  @override
  String get watchPartyLetEveryoneVote => 'Cho phép mọi người bình chọn phim';

  @override
  String get watchPartyVoteHelp =>
      'Thêm phim lẻ để mọi người bình chọn, rồi phát phim bạn muốn. Tập phim bộ vẫn do bạn tự chọn.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Bình chọn phim bạn muốn xem. Chủ phòng sẽ phát một phim.';

  @override
  String get watchPartySearchMovies => 'Tìm kiếm phim';

  @override
  String get watchPartyNoSuggestions => 'Chưa có phim nào để bình chọn.';

  @override
  String get watchPartySuggested => 'Đã thêm vào bình chọn xem chung';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lượt bình chọn',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Xem chung';

  @override
  String get watchPartyUnavailable => 'Máy chủ này không hỗ trợ Xem chung.';

  @override
  String get watchPartyRoomCode => 'Mã phòng';

  @override
  String get watchPartyStart => 'Bắt đầu phòng xem chung';

  @override
  String get watchPartyPickTitle =>
      'Mở một nội dung và chọn Xem cùng nhóm để chọn nội dung cả nhóm cùng xem.';

  @override
  String get watchPartyWaitingForHost => 'Đang chờ chủ phòng chọn nội dung.';

  @override
  String get watchPartyShareCode =>
      'Người khác có thể tham gia bằng mã này từ màn hình Xem chung.';

  @override
  String get watchPartyReconnecting => 'Đang kết nối lại...';

  @override
  String get watchPartyOffline => 'ngoại tuyến';

  @override
  String get watchPartyStartForEveryone => 'Bắt đầu cho mọi người';

  @override
  String watchPartyResumeAt(String time) {
    return 'Tiếp tục từ $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Phát từ đầu';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Vị trí $name đang xem dở, sớm nhất trong phòng.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Thời điểm sớm nhất mà bất kỳ ai ở đây đã xem tới.';

  @override
  String get watchPartyResumeYours =>
      'Đoạn bạn đang xem dở. Mọi người sẽ bắt đầu từ đó.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người chưa bắt đầu xem.',
      one: '1 người chưa bắt đầu xem.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Về phòng chờ';

  @override
  String get watchPartyGuestsCanPause => 'Khách có thể phát và tạm dừng';

  @override
  String get watchPartyEnd => 'Kết thúc cho tất cả';

  @override
  String get watchPartyEnded => 'Buổi xem chung đã kết thúc.';

  @override
  String get watchPartyStaged => 'Đã chọn cho buổi xem chung';

  @override
  String watchPartyUpNext(String title) {
    return 'Tiếp theo: $title';
  }

  @override
  String get watchParties => 'Đã bật SyncPlay';

  @override
  String get watchPartyStartWith => 'Bắt đầu xem chung bằng';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Trò chuyện, thả biểu cảm và bình chọn. Chạy trên Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Tính năng riêng của Jellyfin. Bạn bè dùng ứng dụng Jellyfin khác có thể tham gia.';

  @override
  String get watchPartyServiceNote =>
      'Bạn có thể tham gia cả hai loại phòng. Tùy chọn này chỉ áp dụng khi bạn tạo phòng.';

  @override
  String get watchPartyDuringParty => 'Trong khi xem chung';

  @override
  String get watchPartyChatOverlay => 'Hiển thị trò chuyện trên video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Tin nhắn mới sẽ hiển thị trong vài giây';

  @override
  String get watchPartyAlerts => 'Thông báo xem chung';

  @override
  String get watchPartyAlertsSubtitle =>
      'Thông báo khi có người trên máy chủ này bắt đầu xem chung';

  @override
  String get watchPartyJoinWithCode => 'Tham gia bằng mã';

  @override
  String get watchPartyOnThisServer => 'Trên máy chủ này';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count phòng trên máy chủ này';
  }

  @override
  String get watchPartyRoomsHint =>
      'Bạn cần có quyền truy cập nội dung để tham gia. Phòng sẽ đóng khi người cuối cùng rời đi.';

  @override
  String get watchPartyRoomsEmpty =>
      'Các phòng xem chung bạn có thể tham gia sẽ hiển thị tại đây. Có mã từ người khác? Hãy chọn Tham gia bằng mã.';

  @override
  String get watchPartyPasteHint =>
      'Bạn cũng có thể dán liên kết mời vào đây. Trên điện thoại, liên kết sẽ mở thẳng Moonfin vào phòng xem chung.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người đang xem',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Phòng của $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Tất cả cùng điều khiển';

  @override
  String get watchPartyVotingNow => 'Đang bình chọn nội dung xem';

  @override
  String get watchPartyNeedsMoonbase =>
      'Tính năng xem chung cần có Moonbase trên máy chủ này';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Hãy nhờ người quản trị máy chủ cài đặt plugin Moonbase. Trên Jellyfin, SyncPlay vẫn hoạt động mà không cần plugin này.';

  @override
  String get watchPartyWrongPin => 'Mã PIN không đúng. Hãy thử lại.';

  @override
  String get watchPartyTooManyTries => 'Thử quá nhiều lần. Hãy đợi một phút.';

  @override
  String get watchPartyFull => 'Phòng xem chung này đã đầy.';

  @override
  String get watchPartyNoSuchCode => 'Không tìm thấy phòng với mã đó.';

  @override
  String get watchPartyNoAccess =>
      'Bạn không có quyền xem nội dung họ đang phát.';

  @override
  String get watchPartyRemoved => 'Chủ phòng đã xóa bạn khỏi phòng xem chung.';

  @override
  String get watchPartyYours => 'Phòng xem chung của bạn';

  @override
  String get watchPartyInviteHint =>
      'Dán vào bất kỳ cuộc trò chuyện nào. Liên kết sẽ mở một trang trên máy chủ này kèm nút Mở trong Moonfin.';

  @override
  String get watchPartySendInvite => 'Gửi lời mời';

  @override
  String get watchPartyScanInvite =>
      'Quét bằng điện thoại để lấy liên kết mời rồi gửi đi. Hoặc chỉ cần chia sẻ mã phòng.';

  @override
  String get watchPartyStartsTogether =>
      'Quá trình phát sẽ chờ trình phát của mọi người, tối đa 10 giây, rồi đếm ngược 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Đã đồng bộ';

  @override
  String get watchPartyStatusCatchingUp => 'Đang bắt kịp';

  @override
  String get watchPartyStatusBuffering => 'Đang tải bộ đệm';

  @override
  String get watchPartyStatusNotWatching => 'Không xem';

  @override
  String get watchPartyStatusReady => 'Sẵn sàng';

  @override
  String get watchPartyStatusJoining => 'Đang tham gia';

  @override
  String get watchPartyHost => 'Chủ phòng';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Đang chờ trình phát của $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang chờ $count trình phát',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Vẫn bắt đầu sau $seconds giây';
  }

  @override
  String get watchPartyStartingTogether => 'Bắt đầu cùng nhau';

  @override
  String watchPartyToastPaused(String name) {
    return '$name đã tạm dừng';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name đã tiếp tục';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name đã tua đến $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name đã tham gia';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name đã rời phòng';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name đã chuyển sang $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Bạn hiện là chủ phòng';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name hiện là chủ phòng';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Mọi người hiện có thể điều khiển phát lại';

  @override
  String get watchPartyToastHostControls =>
      'Hiện tại chỉ chủ phòng điều khiển phát lại';

  @override
  String get watchPartyOnlyHostControls =>
      'Chỉ chủ phòng mới có thể điều khiển phát lại.';

  @override
  String get watchPartyToastReconnecting =>
      'Đang kết nối lại với phòng xem chung...';

  @override
  String get watchPartyToastReconnected => 'Đã quay lại phòng';

  @override
  String watchPartyToastEnded(String name) {
    return '$name đã kết thúc buổi xem chung';
  }

  @override
  String get watchPartyChat => 'Trò chuyện';

  @override
  String get watchPartySendToParty => 'Nhắn cho cả phòng';

  @override
  String get watchPartyBackToClose => 'Quay lại để đóng';

  @override
  String get watchPartyType => 'Kiểu';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Không đời nào';

  @override
  String get watchPartyReplyPausePlease => 'Tạm dừng chút nhé';

  @override
  String get watchPartyReplyBrb => 'Quay lại ngay';

  @override
  String get watchPartyReplyAgain => 'Lại nào!';

  @override
  String get watchPartyReactionLove => 'Yêu thích';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Ngạc nhiên';

  @override
  String get watchPartyReactionSad => 'Buồn';

  @override
  String get watchPartyReactionFire => 'Bùng cháy';

  @override
  String get watchPartyReactionPopcorn => 'Bỏng ngô';

  @override
  String get watchPartyMakeHost => 'Đặt làm chủ phòng';

  @override
  String get watchPartyEveryoneControls =>
      'Mọi người đều có thể điều khiển phát lại';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Ai cũng có thể phát, tạm dừng và bỏ qua';

  @override
  String get watchPartyRoomPin => 'Mã PIN phòng';

  @override
  String get watchPartyRoomPinHint => 'Yêu cầu nhập PIN trước khi tham gia';

  @override
  String get watchPartyPinDigits => '4 đến 8 chữ số';

  @override
  String get watchPartyLeave => 'Rời phòng';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Rời đi · $name làm chủ phòng';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name đã mở phòng xem chung';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count người trong phòng chờ',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Xuất hiện đầu tiên trong Xem chung trên Trang chủ';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Lời mời này dành cho máy chủ bạn chưa thêm: $address. Hãy thêm máy chủ và đăng nhập để tham gia.';
  }

  @override
  String get disk => 'Đĩa';

  @override
  String get openInBrowser => 'Mở trong trình duyệt';

  @override
  String get achievementBadges => 'Huy hiệu thành tích';

  @override
  String get achievementBadgesSubtitle =>
      'Huy hiệu, hạng và nhiệm vụ đạt được từ nội dung bạn xem';

  @override
  String get achievementsBadges => 'Huy hiệu';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked/$total huy hiệu';
  }

  @override
  String get achievementsUnlockToasts => 'Thông báo mở khóa huy hiệu';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Hiển thị thông báo khi bạn mở khóa huy hiệu';

  @override
  String get achievementsUnlockedNotification => 'Đã mở khóa thành tựu';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã mở khóa $count thành tựu',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count thêm';
  }

  @override
  String get achievementsQuests => 'Nhiệm vụ';

  @override
  String achievementsQuestCount(int count) {
    return '$count nhiệm vụ đã hoàn thành';
  }

  @override
  String get achievementsLeaderboard => 'Bảng xếp hạng';

  @override
  String get achievementsLeaderboardSubtitle =>
      'So sánh thành tích của bạn với người dùng khác trên máy chủ này';

  @override
  String get achievementsRecap => 'Tóm tắt';

  @override
  String get achievementsRecapSubtitle => 'Những gì bạn đã xem gần đây';

  @override
  String get achievementsLibraryCompletion => 'Tiến độ hoàn thành thư viện';

  @override
  String achievementsLibraryCount(int count) {
    return '$count thư viện';
  }

  @override
  String achievementsScore(int score) {
    return '$score điểm';
  }

  @override
  String get achievementsScoreLabel => 'Điểm';

  @override
  String get achievementsTopRank => 'Đã đạt hạng cao nhất';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'Còn $points điểm để đạt $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Chuỗi $days ngày';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Kỷ lục: $days ngày';
  }

  @override
  String get achievementsShowcase => 'Trưng bày';

  @override
  String get achievementsUnlocked => 'Đã mở khóa';

  @override
  String get achievementsLocked => 'Đã khóa';

  @override
  String get achievementsNothingHere => 'Chưa có gì ở đây.';

  @override
  String get achievementsHiddenBadge => 'Thành tựu ẩn';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Đã mở khóa $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points điểm';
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
  String get achievementsRerollDaily => 'Đổi lại nhiệm vụ hằng ngày';

  @override
  String get achievementsRerollWeekly => 'Đổi lại nhiệm vụ hằng tuần';

  @override
  String get achievementsRerollOffer => 'Đổi bộ này sang bộ khác';

  @override
  String get achievementsRerollSpentDaily =>
      'Đã dùng hôm nay, có lại lúc nửa đêm UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Đã dùng tuần này, có lại vào thứ Hai UTC';

  @override
  String get achievementsRerollConfirm => 'Đổi lại các nhiệm vụ này?';

  @override
  String get achievementsRerollConfirmBody =>
      'Bạn có một lượt đổi nhiệm vụ mỗi ngày và một lượt mỗi tuần, thao tác này sẽ dùng một lượt.';

  @override
  String get achievementsRerollFailed => 'Không thể đổi lại các nhiệm vụ này.';

  @override
  String get achievementsSuggested => 'Nội dung gợi ý nên xem';

  @override
  String get achievementsNoSuggestions =>
      'Không có gợi ý nào cho huy hiệu này.';

  @override
  String get achievementsProgressLabel => 'Tiến độ';

  @override
  String get achievementsLoadout => 'Trang bị';

  @override
  String get achievementsLoadoutSubtitle =>
      'Điểm có thể dùng và các vật phẩm tăng lực bạn đang có';

  @override
  String get achievementsAppearance => 'Giao diện';

  @override
  String get achievementsAppearanceSubtitle =>
      'Ảnh đại diện và danh hiệu trên hồ sơ của bạn';

  @override
  String get achievementsAvatars => 'Ảnh đại diện';

  @override
  String get achievementsTitles => 'Tựa đề';

  @override
  String get achievementsEquipped => 'Đang dùng';

  @override
  String get achievementsOwned => 'Đã sở hữu';

  @override
  String achievementsEarnedAt(int score) {
    return 'Nhận được khi đạt $score điểm tích lũy';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Máy chủ này không có ảnh đại diện hoặc danh hiệu nào để sử dụng.';

  @override
  String get achievementsAppearanceFailed =>
      'Không thể thay đổi giao diện hồ sơ.';

  @override
  String get achievementsPowerUps => 'Vật phẩm tăng cường';

  @override
  String get achievementsStats => 'Thống kê';

  @override
  String get achievementsStatsSubtitle => 'Kỷ lục của bạn và tình hình máy chủ';

  @override
  String get achievementsStatsWatched => 'Đã xem';

  @override
  String get achievementsStatsBests => 'Kỷ lục';

  @override
  String get achievementsStatsHabits => 'Thói quen';

  @override
  String get achievementsStatsVariety => 'Đa dạng';

  @override
  String get achievementsStatsServer => 'Máy chủ này';

  @override
  String get achievementsStatsClock => 'Thời điểm bạn xem';

  @override
  String get achievementsStatItems => 'Số mục đã xem';

  @override
  String get achievementsStatMovies => 'Phim đã xem';

  @override
  String get achievementsStatSeries => 'Phim bộ đã xem hết';

  @override
  String get achievementsStatHours => 'Số giờ đã xem';

  @override
  String get achievementsStatDays => 'Số ngày đã xem';

  @override
  String get achievementsStatRewatches => 'Lượt xem lại';

  @override
  String get achievementsStatBestWatchStreak => 'Chuỗi xem dài nhất';

  @override
  String get achievementsStatBestLoginStreak => 'Chuỗi đăng nhập dài nhất';

  @override
  String get achievementsStatMostEpisodes => 'Nhiều tập nhất trong ngày';

  @override
  String get achievementsStatMostMovies => 'Nhiều phim nhất trong ngày';

  @override
  String get achievementsStatLongestItem => 'Mục đơn dài nhất';

  @override
  String get achievementsStatBestCombo => 'Combo tốt nhất';

  @override
  String get achievementsStatLateNight => 'Phiên xem đêm khuya';

  @override
  String get achievementsStatEarlyMorning => 'Phiên xem sáng sớm';

  @override
  String get achievementsStatWeekend => 'Phiên xem cuối tuần';

  @override
  String get achievementsStatDaysSignedIn => 'Số ngày đăng nhập';

  @override
  String get achievementsStatLibraries => 'Thư viện đã truy cập';

  @override
  String get achievementsStatGenres => 'Thể loại đã xem';

  @override
  String get achievementsStatDecades => 'Thập kỷ đã xem';

  @override
  String get achievementsStatCountries => 'Quốc gia đã xem';

  @override
  String get achievementsStatLanguages => 'Ngôn ngữ đã xem';

  @override
  String get achievementsStatUsers => 'Người dùng';

  @override
  String get achievementsStatBadgesUnlocked => 'Huy hiệu đã mở khóa';

  @override
  String get achievementsStatScoreEarned => 'Điểm đạt được';

  @override
  String get achievementsStatCommonBadge => 'Huy hiệu phổ biến nhất';

  @override
  String get achievementsActivity => 'Hoạt động';

  @override
  String get achievementsActivitySubtitle =>
      'Hoạt động mở khóa gần đây trên máy chủ';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user đã mở khóa $badge';
  }

  @override
  String get achievementsShop => 'Cửa hàng';

  @override
  String get achievementsShopSubtitle =>
      'Dùng điểm mua thêm vật phẩm tăng cường';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Hiện không có mục nào đang bán.';

  @override
  String get achievementsBuyConfirm => 'Mua mục này?';

  @override
  String get achievementsBuyConfirmBody =>
      'Điểm sẽ được trừ trực tiếp từ quỹ điểm của bạn.';

  @override
  String get achievementsBuyFailed => 'Không thể mua mục này.';

  @override
  String get achievementsScoreBank => 'Kho điểm';

  @override
  String get achievementsBoost => 'Tăng cường XP';

  @override
  String get achievementsBoostBody =>
      'Nhân đôi điểm trong một giờ. Dùng lại sẽ tính lại một giờ từ đầu.';

  @override
  String get achievementsDoubleCredit => 'Tính gấp đôi';

  @override
  String get achievementsDoubleCreditBody =>
      'Nội dung tiếp theo bạn xem xong sẽ được tính gấp đôi vào huy hiệu.';

  @override
  String get achievementsStreakFreeze => 'Đóng băng chuỗi';

  @override
  String get achievementsStreakFreezeBody =>
      'Bù một ngày bị lỡ. Chỉ tích trữ được một lượt.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang có $count',
      one: 'Đang có 1',
      zero: 'Chưa có',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Đang có hiệu lực';

  @override
  String get achievementsUsePowerUp => 'Dùng vật phẩm bổ trợ này?';

  @override
  String get achievementsUsePowerUpBody =>
      'Sẽ được sử dụng ngay khi bạn xác nhận.';

  @override
  String get achievementsPowerUpFailed =>
      'Không thể dùng vật phẩm tăng sức mạnh này.';

  @override
  String get achievementsHours => 'Số giờ';

  @override
  String get achievementsStreak => 'Chuỗi';

  @override
  String get achievementsPeriodWeek => 'Tuần';

  @override
  String get achievementsPeriodMonth => 'Tháng';

  @override
  String get achievementsPeriodYear => 'Năm';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ngày đã xem';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Đã đạt $count huy hiệu';
  }

  @override
  String get achievementsTopDirectors => 'Đạo diễn xem nhiều nhất';

  @override
  String get achievementsTopActors => 'Diễn viên xem nhiều nhất';

  @override
  String get achievementsLoadFailed => 'Không thể tải thành tích của bạn.';

  @override
  String get friends => 'Bạn bè';

  @override
  String get friendsSubtitle =>
      'Xem ai đang trực tuyến và trò chuyện với mọi người trên máy chủ này';

  @override
  String get friendsShowButton => 'Hiển thị nút Bạn bè';

  @override
  String get friendsShowButtonSubtitle =>
      'Bạn bè và trò chuyện từ plugin Achievement Badges';

  @override
  String get friendsMessages => 'Tin nhắn';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn chưa đọc',
      one: '1 tin nhắn chưa đọc',
      zero: 'Không có tin nhắn chưa đọc',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Lời mời kết bạn';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lời mời đang chờ',
      one: '1 lời mời đang chờ',
      zero: 'Không có lời mời nào',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Thêm bạn bè';

  @override
  String get friendsAddSubtitle => 'Tìm người dùng trên máy chủ này';

  @override
  String get friendsPrivacy => 'Quyền riêng tư';

  @override
  String get friendsPrivacySubtitle => 'Những gì bạn bè có thể xem';

  @override
  String get friendsOnline => 'Trực tuyến';

  @override
  String get friendsOffline => 'Ngoại tuyến';

  @override
  String get friendsNone =>
      'Chưa có bạn bè. Thêm người từ máy chủ này để hiển thị tại đây.';

  @override
  String friendsWatching(String title) {
    return 'Đang xem $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Xem gần nhất: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Hoạt động lần cuối $time';
  }

  @override
  String get friendsLoadFailed =>
      'Không thể tải nội dung này. Kiểm tra kết nối và thử lại.';

  @override
  String get friendsActionFailed =>
      'Thao tác không thành công. Hãy thử lại sau giây lát.';

  @override
  String get friendsIncoming => 'Đang chờ bạn';

  @override
  String get friendsOutgoing => 'Bạn đã gửi';

  @override
  String get friendsNoRequests => 'Không có lời mời kết bạn nào.';

  @override
  String get friendsAccept => 'Chấp nhận';

  @override
  String get friendsDecline => 'Sự suy sụp';

  @override
  String get friendsCancelRequest => 'Hủy yêu cầu';

  @override
  String friendsRequestFrom(String name) {
    return '$name muốn kết bạn';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Thu hồi lời mời kết bạn đã gửi cho $name?';
  }

  @override
  String get friendsSearchHint => 'Tìm kiếm diễn viên & ê-kíp';

  @override
  String get friendsNoMatches => 'Không tìm thấy ai khớp với tên đó.';

  @override
  String friendsRequestSent(String name) {
    return 'Đã gửi lời mời đến $name';
  }

  @override
  String get friendsSendRequest => 'Kết bạn';

  @override
  String get friendsSendMessage => 'Gửi tin nhắn';

  @override
  String friendsOpenItem(String title) {
    return 'Mở $title';
  }

  @override
  String get friendsRemove => 'Hủy kết bạn';

  @override
  String friendsRemoveBody(String name) {
    return 'Hủy kết bạn với $name? Bạn có thể kết bạn lại sau.';
  }

  @override
  String get friendsBlock => 'Chặn';

  @override
  String get friendsUnblock => 'Bỏ chặn';

  @override
  String friendsBlockBody(String name) {
    return 'Chặn $name? Hai bạn sẽ không thể nhắn tin trực tiếp cho nhau. Các nhóm trò chuyện chung vẫn hoạt động.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Bỏ chặn $name?';
  }

  @override
  String get friendsBlocked => 'Người dùng đã chặn';

  @override
  String friendsProfileHidden(String name) {
    return '$name giữ hồ sơ ở chế độ riêng tư.';
  }

  @override
  String get friendsAppearOffline => 'Hiển thị ngoại tuyến';

  @override
  String get friendsAppearOfflineSubtitle => 'Bạn bè luôn thấy bạn ngoại tuyến';

  @override
  String get friendsHideNowPlaying => 'Ẩn nội dung đang xem';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Bạn bè vẫn thấy bạn trực tuyến nhưng không thấy nội dung đang phát';

  @override
  String get friendsHideLastWatched => 'Ẩn nội dung xem gần nhất';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Bạn bè sẽ không thấy nội dung bạn xem gần nhất khi ngoại tuyến';

  @override
  String get friendsMessageNotifications => 'Thông báo tin nhắn';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Hiển thị biểu ngữ khi bạn bè nhắn tin cho bạn';

  @override
  String get friendsMuteDuringPlayback => 'Tắt thông báo khi đang phát';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Không hiển thị biểu ngữ tin nhắn khi đang phát video hoặc chơi trò chơi';

  @override
  String get friendsSaveFailed => 'Không thể lưu cài đặt của bạn.';

  @override
  String get chatNew => 'Tin nhắn mới';

  @override
  String get chatNewSubtitle => 'Bắt đầu trò chuyện với bạn bè';

  @override
  String get chatNewGroup => 'Nhóm mới';

  @override
  String get chatNewGroupSubtitle => 'Trò chuyện cùng lúc với nhiều bạn bè';

  @override
  String get chatNone => 'Chưa có tin nhắn nào.';

  @override
  String get chatYou => 'Bạn';

  @override
  String chatYouSaid(String text) {
    return 'Bạn: $text';
  }

  @override
  String get chatPhoto => 'Ảnh';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Tìm emoji';

  @override
  String get chatNoRecentEmoji => 'Chưa có emoji gần đây';

  @override
  String get chatViewPhoto => 'Xem ảnh';

  @override
  String get chatHint => 'Viết tin nhắn';

  @override
  String get chatAttach => 'Gửi ảnh';

  @override
  String get chatEdited => 'đã chỉnh sửa';

  @override
  String get chatSeen => 'Đã xem';

  @override
  String get chatSent => 'Đã gửi';

  @override
  String get chatEditing => 'Đang chỉnh sửa tin nhắn';

  @override
  String get chatMessageOptions => 'Tùy chọn tin nhắn';

  @override
  String get chatDeleteBody => 'Xóa tin nhắn này đối với mọi người?';

  @override
  String get chatClear => 'Xóa cuộc trò chuyện';

  @override
  String get chatClearBody =>
      'Xóa mọi tin nhắn trong cuộc trò chuyện này đối với mọi người?';

  @override
  String get chatGroupInfo => 'Thông tin nhóm';

  @override
  String get chatGroupName => 'Tên nhóm';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thành viên',
      one: '1 thành viên',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Chủ nhóm';

  @override
  String get chatAdmin => 'Quản trị viên';

  @override
  String get chatMakeAdmin => 'Đặt làm quản trị viên';

  @override
  String get chatRemoveAdmin => 'Gỡ quyền quản trị';

  @override
  String get chatRemoveMember => 'Xóa khỏi nhóm';

  @override
  String get chatAddMember => 'Thêm người';

  @override
  String get chatNobodyToAdd => 'Không còn ai để thêm.';

  @override
  String get chatLeave => 'Rời khỏi nhóm';

  @override
  String get chatLeaveBody =>
      'Rời khỏi nhóm này? Để tham gia lại, bạn sẽ cần người khác thêm vào.';

  @override
  String get chatCreate => 'Tạo nhóm';

  @override
  String get chatPickMembers => 'Chọn ít nhất hai người bạn';

  @override
  String chatNewMessageFrom(String name) {
    return 'Tin nhắn mới từ $name';
  }

  @override
  String get chatImageTooLarge => 'Ảnh này lớn hơn 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Chỉ có thể gửi ảnh PNG, JPEG, GIF và WebP.';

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
  String get analyticsLibraryShare => 'Tỷ lệ nội dung theo thư viện';

  @override
  String get analyticsTopRating => 'Đánh giá phổ biến nhất';

  @override
  String get analyticsTypicalRuntime => 'Thời lượng điển hình';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% nội dung';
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
  String get audiobookFullTimeline => 'Toàn bộ dòng thời gian';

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
    return 'Ngày thêm: $date';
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
    return 'Bộ giải mã âm thanh ($codec) không được hỗ trợ trực tiếp.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Mẹo: Nếu bộ thu âm thanh hoặc loa thanh của bạn hỗ trợ $codec, hãy bật Truyền qua âm thanh trong cài đặt Âm thanh.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Số kênh âm thanh (${channels}ch) vượt quá giới hạn của trình phát.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Mẹo: Điều chỉnh \'Số kênh âm thanh tối đa\' hoặc trộn giảm đa kênh trong cài đặt Âm thanh.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Phụ đề ASS/SSA cần chuyển mã vì tính năng phát trực tiếp đang tắt.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Mẹo: Bật \'Phát trực tiếp ASS/SSA\' trong cài đặt Phát lại để phát trực tiếp mà không cần chuyển mã.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Phụ đề PGS cần chuyển mã vì chế độ phát trực tiếp đang tắt.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Mẹo: Bật \'Phát trực tiếp PGS\' trong cài đặt Phát lại để phát trực tiếp mà không cần chuyển mã.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Định dạng phụ đề ($codec) không được hỗ trợ trực tiếp và phải ghép cứng vào video.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Tốc độ bit của tệp ($fileBitrate) vượt quá giới hạn phát trực tuyến đã cấu hình ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Tốc độ bit của tệp ($fileBitrate) vượt quá giới hạn phát trực tuyến trên máy chủ ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Mẹo: Tăng \'Tốc độ bit phát trực tuyến tối đa\' trong cài đặt Phát lại để cho phép truyền phát trực tiếp.';

  @override
  String get transcodeResolutionHint =>
      'Mẹo: Tăng \'Độ phân giải tối đa\' trong cài đặt Phát lại để cho phép truyền phát trực tiếp.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Màn hình này không hỗ trợ dải tương phản động của video (như Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Đã tắt phát trực tiếp lớp nâng cao Dolby Vision Profile 7.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Mẹo: Bật \'Phát trực tiếp Dolby Vision Profile 7\' trong cài đặt Phát lại nếu màn hình của bạn hỗ trợ.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Theo cài đặt người dùng, chuyển mã được ưu tiên làm phương án dự phòng cho Dolby Vision.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Mẹo: Đặt \'Dự phòng Dolby Vision\' thành \'Phát dưới dạng HDR10\' trong cài đặt Phát lại để tránh chuyển mã.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Màn hình được kết nối không báo cáo hỗ trợ HDR hoặc Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Màn hình được kết nối không hỗ trợ HDR10 cần thiết cho phương án dự phòng Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Không hỗ trợ tần số lấy mẫu âm thanh.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Không hỗ trợ độ sâu bit của âm thanh.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Số khung hình tham chiếu của video vượt quá giới hạn của trình phát.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Không hỗ trợ video anamorphic.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Không hỗ trợ video quét xen kẽ.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Luồng âm thanh phụ cần chuyển mã.';

  @override
  String get transcodeDirectPlayError =>
      'Định dạng nội dung này không hỗ trợ phát trực tiếp.';

  @override
  String get sortServerOrder => 'Thứ tự máy chủ';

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
    return 'Sắp xếp: $option';
  }

  @override
  String get playlistSortOptions => 'Tùy chọn sắp xếp danh sách phát';

  @override
  String playlistSortPill(String sort) {
    return 'Sắp xếp: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Lọc: $filter';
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
  String get addToWatchlist => 'Thêm vào danh sách theo dõi';

  @override
  String get removeFromWatchlist => 'Xóa khỏi danh sách theo dõi';

  @override
  String get watchlistUpdateFailed => 'Không thể cập nhật danh sách theo dõi';

  @override
  String get adminSearchParameters => 'Tham số tìm kiếm';

  @override
  String get adminCurrentMetadata => 'Siêu dữ liệu hiện tại';

  @override
  String get adminLabelYear => 'Năm';

  @override
  String get adminReplaceImages => 'Thay thế ảnh hiện có';

  @override
  String get adminBackToSearch => 'Quay lại tiêu chí tìm kiếm';

  @override
  String get grouping => 'Phân nhóm';

  @override
  String get groupByType => 'Nhóm theo loại';

  @override
  String get playlistTypes => 'Loại danh sách phát';

  @override
  String get playlistTypeVideo => 'Băng hình';

  @override
  String get playlistTypeMusicVideo => 'Video ca nhạc';

  @override
  String get playlistTypeAudio => 'Âm thanh (nhạc)';

  @override
  String get playlistTypeAudiobook => 'Sách nói';

  @override
  String get playlistTypeBook => 'Sách';

  @override
  String get playlistTypePhoto => 'Ảnh';

  @override
  String get playlistTypeMixed => 'Hỗn hợp';

  @override
  String get videoPlaylistsSection => 'Danh sách phát video';

  @override
  String get musicVideoPlaylistsSection => 'Danh sách phát video nhạc';

  @override
  String get audioPlaylistsSection => 'Danh sách phát âm thanh';

  @override
  String get audiobookPlaylistsSection => 'Danh sách phát sách nói';

  @override
  String get bookPlaylistsSection => 'Danh sách phát sách';

  @override
  String get photoPlaylistsSection => 'Danh sách phát ảnh';

  @override
  String get mixedPlaylistsSection => 'Danh sách phát hỗn hợp';

  @override
  String get currentTime => 'Giờ hiện tại';

  @override
  String get playbackTimeDisplay => 'Thời gian trên thanh tiến trình';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Chọn các nhãn thời gian hiển thị quanh thanh tiến trình phát.';

  @override
  String get playbackTimeTotal => 'Tổng thời lượng';

  @override
  String get playbackTimeRemaining => 'Thời gian còn lại';

  @override
  String get playbackTimeEndsAt => 'Kết thúc lúc';

  @override
  String get playbackTimeElapsed => 'Thời gian đã phát';

  @override
  String get playbackTimeVideoSection => 'Trình phát video';

  @override
  String get playbackTimeMusicSection => 'Trình phát nhạc';

  @override
  String get playbackTimeSlotDescription =>
      'Chọn thông tin hiển thị tại đây hoặc ẩn đi.';

  @override
  String get playbackTimeAboveBarLeft => 'Trên thanh, bên trái';

  @override
  String get playbackTimeAboveBarCenter => 'Trên thanh, ở giữa';

  @override
  String get playbackTimeAboveBarRight => 'Trên thanh, bên phải';

  @override
  String get playbackTimeBelowBarLeft => 'Dưới thanh, bên trái';

  @override
  String get playbackTimeBelowBarCenter => 'Dưới thanh, ở giữa';

  @override
  String get playbackTimeBelowBarRight => 'Dưới thanh, bên phải';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Chọn thông tin hiển thị ở bên phải thanh tiến trình nhạc.';

  @override
  String get groupByTitle => 'Nhóm theo';

  @override
  String get groupByDecade => 'Thập niên (năm)';

  @override
  String get groupByParentalRating => 'Phân loại độ tuổi';

  @override
  String get groupByStudio => 'Hãng phim';

  @override
  String get showAlphabeticalFilters => 'Hiển thị bảng chữ cái';

  @override
  String get libraryFolderView => 'Xem theo thư mục';

  @override
  String get personalRatingStyle => 'Kiểu đánh giá cá nhân';

  @override
  String get personalRatingThumbs => 'Thích / không thích';

  @override
  String get personalRatingStars => '5 sao';

  @override
  String get personalRatingNumeric => 'Điểm số trên thang 10';

  @override
  String get personalRatingIntervals => 'Bước nhảy đánh giá';

  @override
  String get personalRatingIntervalWhole => 'Số nguyên (1)';

  @override
  String get personalRatingIntervalHalf => 'Nửa điểm (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Một phần tư (0,25)';

  @override
  String get rate => 'Đánh giá';

  @override
  String get like => 'Thích';

  @override
  String get dislike => 'Không thích';

  @override
  String get personalRatingClear => 'Xóa đánh giá';

  @override
  String get personalRatingRated => 'Đã đánh giá';

  @override
  String get personalRatingMine => 'Đánh giá của tôi';

  @override
  String get personalRatingSaveFailed => 'Không thể lưu đánh giá';

  @override
  String get increase => 'Tăng';

  @override
  String get decrease => 'Giảm';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Đang xem dở';

  @override
  String get filterUnreleased => 'Chưa phát sóng';

  @override
  String get filterTrailers => 'Trailer';

  @override
  String get filterExtras => 'Nội dung thêm';

  @override
  String get filterThemeSongs => 'Nhạc chủ đề';

  @override
  String get filterThemeVideos => 'Video chủ đề';

  @override
  String get source => 'Nguồn';

  @override
  String get years => 'Năm';

  @override
  String get audioLanguage => 'Ngôn ngữ âm thanh';

  @override
  String get subtitleLanguage => 'Ngôn ngữ phụ đề';

  @override
  String get clearFilters => 'Xóa bộ lọc';

  @override
  String get seerrShortcutsRow => 'Duyệt Seerr';

  @override
  String get seerrReleased => 'Đã phát hành';

  @override
  String get seerrMinRating => 'Đánh giá tối thiểu';

  @override
  String get seerrMinVotes => 'Lượt bình chọn tối thiểu';

  @override
  String get seerrOriginalLanguage => 'Ngôn ngữ gốc';

  @override
  String get seerrRuntime => 'Thời gian chạy';

  @override
  String get seerrStatusReturning => 'Sắp trở lại';

  @override
  String get seerrStatusPlanned => 'Đã lên kế hoạch';

  @override
  String get seerrStatusInProduction => 'Đang sản xuất';

  @override
  String get seerrStatusCanceled => 'Đã hủy';

  @override
  String get seerrStatusPilot => 'Tập mở đầu';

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
  String get subtitleHdrSeparate => 'Kiểu riêng cho HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Màu trắng trên HDR sáng hơn nhiều so với SDR, nên dùng kiểu dịu hơn ở đây sẽ tránh bị chói';

  @override
  String get subtitleBold => 'Chữ đậm';

  @override
  String get subtitleStrokeWidth => 'Độ dày viền chữ';

  @override
  String get subtitleFont => 'Phông chữ';

  @override
  String get subtitleFontDescription =>
      'Phông chữ sẽ được tải từ Google Fonts trong lần đầu bạn chọn';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Không thể tải $font';
  }

  @override
  String get subtitleShadow => 'Đổ bóng chữ';

  @override
  String get subtitleShadowIntensity => 'Độ đậm bóng';

  @override
  String get subtitleShadowOffset => 'Độ lệch bóng';

  @override
  String get subtitleShadowBlur => 'Độ mờ bóng';

  @override
  String get scrollSensitivity => 'Độ nhạy cuộn';

  @override
  String get scrollSensitivitySubtitle =>
      'Khoảng cách cuộn cho mỗi nấc con lăn chuột';

  @override
  String get mediaDetailsAndSpoilers =>
      'Chi tiết phương tiện và tiết lộ tình tiết';

  @override
  String get openTrailersExternally => 'Mở trailer bằng ứng dụng ngoài';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailer sẽ mở trong ứng dụng YouTube hoặc trình duyệt thay vì trình phát tích hợp';

  @override
  String get hideDetailsMediaDescription => 'Ẩn mô tả nội dung';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Ẩn phần mô tả của phim hoặc tập.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Bật/tắt hiển thị mô tả nội dung';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Ẩn mô tả nội dung trên các trang chi tiết.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Hiển thị mô tả nội dung';

  @override
  String get hideMediaDescriptionMovie => 'Trang phim lẻ';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Ẩn mô tả trên trang chi tiết phim lẻ';

  @override
  String get hideMediaDescriptionShow => 'Trang phim bộ';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Ẩn mô tả trên trang chi tiết phim bộ';

  @override
  String get hideMediaDescriptionSeason => 'Trang mùa';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Ẩn mô tả trên trang chi tiết mùa';

  @override
  String get hideMediaDescriptionEpisode => 'Trang tập';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Ẩn mô tả trên trang chi tiết tập, danh sách tập của mùa và ngăn trình phát';

  @override
  String get hideMediaDescriptionBoxSet => 'Trang bộ sưu tập';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Ẩn mô tả trên trang bộ sưu tập và hộp phim';

  @override
  String get detailUseSeriesThumbnails => 'Dùng hình thu nhỏ của phim bộ';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Thay thế toàn bộ hình thu nhỏ trên trang chi tiết Cổ điển bằng hình thu nhỏ của phim bộ';

  @override
  String get minimalistEpisodeDetails => 'Chi tiết tập kiểu Tối giản';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Hiển thị mô tả, thời lượng và tiến độ trên từng thẻ tập ở kiểu Tối giản.';

  @override
  String get hideHomeMediaDescription => 'Ẩn mô tả nội dung';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Ẩn phần mô tả của phim hoặc tập.';

  @override
  String get hideHomeWatchProgress => 'Ẩn tiến trình xem';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Ẩn thanh tiến trình trên áp phích nội dung bạn đã bắt đầu xem.';

  @override
  String get hideHomeUnwatchedCount => 'Ẩn số lượng chưa xem';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Ẩn huy hiệu hiển thị số tập chưa xem còn lại.';

  @override
  String get continueWatchingAndNextUpHeader => 'Tiếp tục xem và Tiếp theo';

  @override
  String get setupSkip => 'Bỏ qua thiết lập';

  @override
  String get setupNavbarQuestion => 'Đặt thanh điều hướng ở đâu?';

  @override
  String get setupMediaBarQuestion =>
      'Bạn muốn phần đầu Trang chủ hiển thị như thế nào?';

  @override
  String get setupHomeRowsQuestion =>
      'Bạn muốn các hàng nội dung hiển thị như thế nào?';

  @override
  String get setupDetailQuestion =>
      'Bạn muốn giao diện phim lẻ hoặc phim bộ hiển thị thế nào khi mở?';

  @override
  String get setupTourQuestion =>
      'Mọi thứ đã sẵn sàng. Đây là những tính năng khác bạn có thể khám phá.';

  @override
  String get setupPlaybackLanguages => 'Ngôn ngữ phát lại';

  @override
  String get setupOptional => 'Tùy chọn';

  @override
  String get setupStyleClassic => 'Cổ điển';

  @override
  String get setupStyleModern => 'Hiện đại';

  @override
  String get setupRowsClassicHint =>
      'Nhỏ gọn. Hiển thị nhiều hàng hơn cùng lúc trên màn hình.';

  @override
  String get setupRowsModernHint => 'Thẻ lớn hơn với tiêu đề bên dưới.';

  @override
  String get setupRowsCarouselHint =>
      'Áp phích kèm bảng thông tin chi tiết lớn bên dưới.';

  @override
  String get setupDetailClassicHint => 'Mọi nội dung căn giữa trong một cột.';

  @override
  String get setupDetailModernHint =>
      'Phong cách điện ảnh, với các tab diễn viên và nội dung bổ sung.';

  @override
  String get setupStyleSpotlight => 'Tiêu điểm';

  @override
  String get setupDetailSpotlightHint =>
      'Ưu tiên hình ảnh nổi bật, kèm thẻ bật lên cho diễn viên và nội dung bổ sung.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Toàn màn hình, các mục xếp chồng thay vì dùng tab.';

  @override
  String get setupStyleMinimalist => 'Tối giản';

  @override
  String get setupDetailMinimalistHint =>
      'Hình ảnh, một nút phát và danh sách tập.';

  @override
  String get setupStyleStage => 'Sân khấu';

  @override
  String get setupDetailStageHint =>
      'Áp phích ở phía trước, nút phát bên dưới và thông tin chi tiết ở bên cạnh.';

  @override
  String get setupStylePremiere => 'Buổi ra mắt';

  @override
  String get setupDetailPremiereHint =>
      'Tiêu đề nằm giữa trên ảnh nền toàn màn hình, mọi thông tin còn lại ở bên dưới.';

  @override
  String get setupStyleQuickLook => 'Xem nhanh';

  @override
  String get setupDetailQuickLookHint =>
      'Bảng trượt hiển thị trên màn hình bạn đang xem, gồm nút phát và các thông tin cơ bản, chỉ cần nhấn một lần để mở trang đầy đủ.';

  @override
  String get setupStyleFrost => 'Kính mờ';

  @override
  String get setupDetailFrostHint =>
      'Tiêu đề nằm trong khung kính trên ảnh làm mờ, các tab nằm bên dưới các nút.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Các tab phát sáng phía trên tựa đề, nút Phát hình tấm vé và từng phần của trang nằm trong tab riêng.';

  @override
  String get marqueeNowShowing => 'Đang chiếu';

  @override
  String get marqueeDirectorsWriters => 'Đạo diễn và biên kịch';

  @override
  String get marqueePartOf => 'Thuộc bộ sưu tập';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'T$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Tập $first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Phát trực tiếp trên thiết bị này';

  @override
  String get marqueeEpisodeDetails => 'Chi tiết tập';

  @override
  String get marqueeOpenSeason => 'Mở mùa';

  @override
  String get marqueeNowReading => 'Đang đọc';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, quyển $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Chương $number/$count';
  }

  @override
  String get marqueePerson => 'Nghệ sĩ';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Có trong $count tựa phim',
      one: 'Có trong 1 tựa phim',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Sắp ra mắt';

  @override
  String get marqueeNotInLibrary => 'Chưa có trong thư viện của bạn';

  @override
  String marqueeRequestedOn(String date) {
    return 'Đã yêu cầu $date';
  }

  @override
  String get marqueeArtist => 'Nghệ sĩ';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phim',
      one: '1 phim',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position/$count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count mục trong thư viện của bạn';
  }

  @override
  String get marqueeDirectPlayNo => 'Chuyển mã trên thiết bị này';

  @override
  String get setupNavbarStyleQuestion =>
      'Bạn muốn thanh dưới cùng trông như thế nào?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Bạn muốn thanh trên cùng hiển thị như thế nào?';

  @override
  String get setupSidebarStyleQuestion =>
      'Bạn muốn thanh bên hiển thị như thế nào?';

  @override
  String get setupNavbarStyleDockHint =>
      'Thanh nổi dạng viên thuốc với nhãn dưới mỗi tab.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Tìm kiếm có nút riêng và thanh sẽ thu gọn khi bạn cuộn.';

  @override
  String get setupNavbarStyleStripHint =>
      'Thanh trải rộng hết chiều ngang dọc theo cạnh dưới.';

  @override
  String get setupPickALook => 'Chọn chủ đề';

  @override
  String get setupTourMoreHeader => 'Còn nhiều tính năng khác trong Cài đặt';

  @override
  String get setupTourBulletRequests => 'Yêu cầu Seerr';

  @override
  String get setupTourBulletThemes => 'Chủ đề tùy chỉnh';

  @override
  String get setupTourBulletDownloads => 'Tải xuống ngoại tuyến';

  @override
  String get setupTourBulletMore => 'Và nhiều tùy chọn khác';

  @override
  String setupStepOf(int current, int total) {
    return 'Bước $current/$total';
  }

  @override
  String get setupCurrent => 'Hiện tại';

  @override
  String get setupMoonbaseTitle => 'Thêm Moonbase vào máy chủ của bạn';

  @override
  String get setupMoonbaseHint =>
      'Plugin máy chủ miễn phí mở khóa thêm nhiều tính năng cho Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase miễn phí và chạy trên máy chủ của bạn. Với Moonbase, Moonfin sẽ có:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Chỉ quản trị viên máy chủ mới có thể cài đặt. Hãy gửi cho họ liên kết này.';

  @override
  String get setupMoonbaseManualSteps =>
      'Cần thực hiện vài bước trên máy chủ để cài đặt. Tất cả hướng dẫn đều có tại liên kết này.';

  @override
  String get setupMoonbaseInstalling => 'Đang cài đặt Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Đã cài đặt Moonbase. Plugin sẽ hoạt động khi máy chủ khởi động lại, thao tác này sẽ dừng mọi nội dung đang phát hiện tại.';

  @override
  String get setupMoonbaseRestarting =>
      'Máy chủ đang khởi động lại. Moonbase sẽ bật khi máy chủ hoạt động trở lại.';

  @override
  String get moonbaseFeatureSync => 'Cài đặt được đồng bộ trên mọi thiết bị';

  @override
  String get moonbaseFeatureRatings => 'Đánh giá bổ sung và nhận xét từ TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Hàng tùy chỉnh từ danh sách yêu thích của bạn';

  @override
  String get moonbaseFeatureGames => 'Trò chơi cổ điển có đồng bộ bản lưu';

  @override
  String get moonbaseFeatureCalendar => 'Lịch các tập và phim sắp ra mắt';

  @override
  String get moonbaseFeatureCollections =>
      'Tùy chỉnh thứ tự riêng cho từng bộ sưu tập';

  @override
  String get moonbaseFeatureMessages => 'Tin nhắn từ quản trị viên máy chủ';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Không thể cài đặt Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Lên và xuống để xem trước · OK để chọn · Nhấn Quay lại 2 lần để bỏ qua';

  @override
  String get setupNavbarTopHint => 'Các tab ở cạnh trên màn hình.';

  @override
  String get setupNavbarLeftHint =>
      'Thanh biểu tượng mảnh dọc theo cạnh trái màn hình.';

  @override
  String get setupNavbarBottomHint =>
      'Các tab nằm dọc theo cạnh dưới, dễ dàng chạm tới bằng ngón tay cái.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Hình ảnh cỡ lớn có tiêu đề, chi tiết và tóm tắt phủ lên trên.';

  @override
  String get setupMediaBarMakdHint =>
      'Hình ảnh cỡ lớn lấy logo tiêu đề làm điểm nhấn.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Các nội dung xếp như gáy sách trên kệ, riêng mục nổi bật quay mặt ra ngoài.';

  @override
  String get setupMediaBarGalleryHint =>
      'Nội dung nổi bật được mở rộng, bên cạnh là các nội dung tiếp theo xếp thành hàng.';

  @override
  String get setupMediaBarBannerHint =>
      'Biểu ngữ gọn hơn phía trên các hàng nội dung, giúp hiển thị được nhiều hàng hơn trên màn hình.';

  @override
  String get setupMediaBarAyaHint =>
      'Hình ảnh nổi bật trong khung riêng, các hàng nội dung nằm ngay bên dưới.';

  @override
  String get setupMediaBarOffHint =>
      'Không có khu vực nổi bật. Trang chủ sẽ mở thẳng vào các hàng nội dung của bạn.';

  @override
  String get runSetupAgain => 'Chạy lại thiết lập';

  @override
  String get serverMessages => 'Tin nhắn';

  @override
  String get serverMessagesEmpty => 'Chưa có tin nhắn nào từ máy chủ của bạn';

  @override
  String get serverMessagesMarkAllRead => 'Đánh dấu tất cả đã đọc';

  @override
  String get serverMessagesShowButton => 'Hiển thị nút Tin nhắn';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Thêm nút vào menu cho các tin nhắn do quản trị viên máy chủ gửi';

  @override
  String get showBookDiscoverTab => 'Hiển thị mục Khám phá trong thư viện sách';

  @override
  String get showBookDiscoverTabDescription =>
      'Duyệt các đầu sách từ Open Library và LibriVox trong thư viện sách và sách nói của bạn';

  @override
  String get bookFoldersAsSeries => 'Coi thư mục sách là một bộ sách';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Coi thư mục chứa sách là một bộ sách thay vì dựa vào siêu dữ liệu của từng cuốn';

  @override
  String get autoDownloadNewEpisodes => 'Tự động tải tập mới';

  @override
  String get autoDownloadStop => 'Dừng tự động tải';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tải xuống tập mới, giữ tối đa $count tập chưa xem',
      one: 'Tải xuống tập mới, giữ tối đa 1 tập chưa xem',
      zero: 'Tải xuống mọi tập mới',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Đang bật • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Chất lượng chuyển mã chỉ tải khi Moonfin đang mở. Chất lượng gốc có thể tải cả ở chế độ nền.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Tệp tải chuyển mã không thể tiếp tục khi bị gián đoạn và sẽ phải tải lại từ đầu. Chất lượng gốc có thể tiếp tục tải.';

  @override
  String get autoDownloadForegroundOnly => 'Chỉ tải khi Moonfin đang mở';

  @override
  String get autoDownloadQualityTitle => 'Chất lượng tự động tải';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Đã bật tự động tải cho $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Đã dừng tự động tải cho $title';
  }

  @override
  String get smartDownloadsSection => 'Tải xuống thông minh';

  @override
  String get smartDownloadsEnable => 'Tải các tập tiếp theo';

  @override
  String get smartDownloadsEnableDescription =>
      'Khi bạn xem xong một tập trên bất kỳ thiết bị nào, Moonfin sẽ tải các tập tiếp theo. Các tập do tính năng này tải sẽ được xóa sau khi xem xong.';

  @override
  String get smartDownloadsKeepReady => 'Số tập đã tải cần giữ lại';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Luôn tải sẵn $count tập tiếp theo',
      one: 'Luôn tải sẵn tập tiếp theo',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Các tập đã tải vẫn được giữ trên thiết bị. Con số mới sẽ áp dụng cho những lần tải tiếp theo.';

  @override
  String get autoDownloadSection => 'Tải xuống tự động';

  @override
  String get autoDownloadEnable => 'Bật tải xuống tự động';

  @override
  String get autoDownloadEnableSubtitle =>
      'Tự động tải các tập mới của phim bộ bạn đang theo dõi. Bạn vẫn có thể tải thủ công các tập đã có.';

  @override
  String get autoDownloadKeepUnwatched => 'Số tập chưa xem giữ lại';

  @override
  String get autoDownloadKeepAll => 'Tất cả';

  @override
  String get autoDownloadDelete => 'Xóa tập đã tải';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Thời điểm xóa các tập đã tải của phim bộ bạn theo dõi sau khi xem xong';

  @override
  String get removeWatchedDownloads => 'Xóa bản tải đã xem';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Thời điểm xóa phim lẻ và tập phim bạn tự tải. Chỉ áp dụng cho nội dung bạn xem sau khi bật tùy chọn này';

  @override
  String get removeWatchedAsk => 'Hỏi tôi';

  @override
  String get deleteFinishedDownloadTitle => 'Xóa bản tải này?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Bạn đã xem xong $title. Xóa bản tải để giải phóng dung lượng, hoặc giữ lại và không hỏi nữa.';
  }

  @override
  String get notNow => 'Để sau';

  @override
  String get keepDownloaded => 'Giữ lại bản tải';

  @override
  String get keepDownloadedSubtitle =>
      'Không bao giờ tự động xóa mục này sau khi xem';

  @override
  String get autoDownloadDeleteNever => 'Không bao giờ';

  @override
  String get autoDownloadDeleteImmediately => 'Ngay sau khi xem';

  @override
  String get autoDownloadDeleteAfterDay => '1 ngày sau khi xem';

  @override
  String get autoDownloadDeleteAfterWeek => '1 tuần sau khi xem';

  @override
  String get autoDownloadBackgroundRefresh => 'Kiểm tra ở chế độ nền';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Cho phép hệ thống định kỳ kiểm tra tập mới khi Moonfin đã đóng';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Làm mới ứng dụng trong nền đã bị tắt cho Moonfin. Hãy bật lại trong Cài đặt iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Quyền hoạt động trong nền của Moonfin bị hạn chế trong Cài đặt Android.';

  @override
  String get autoDownloadCheckNow => 'Kiểm tra ngay';

  @override
  String get autoDownloadChecking => 'Đang kiểm tra...';

  @override
  String get autoDownloadNeverChecked => 'Chưa kiểm tra';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: 'đã thêm $queued tập vào hàng chờ',
      one: 'đã thêm 1 tập vào hàng chờ',
      zero: 'không có tập mới',
    );
    return 'Kiểm tra lần cuối $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Lần kiểm tra gần nhất ($when) thất bại: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Phim bộ đang theo dõi';

  @override
  String get autoDownloadNoSubscriptions =>
      'Mở một phim bộ và chọn \"Tự động tải tập mới\" trong menu tải xuống';

  @override
  String get autoDownloadRemove => 'Bỏ theo dõi';

  @override
  String get autoDownloadStorageFull => 'Không đủ dung lượng';

  @override
  String get autoDownloadWaitingForWifi => 'Đang chờ Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Đang tải xuống';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Đang tải ($done/$total)';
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
      other: 'Hoàn tất tải xuống',
      one: 'Hoàn tất tải xuống',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'Đã lưu $name để xem ngoại tuyến';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã lưu $count mục ngoại tuyến',
      one: 'Đã lưu 1 mục ngoại tuyến',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tập',
      one: '1 tập',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Tải xuống thất bại';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Tin nhắn từ xa';

  @override
  String get serverMessagesNotificationReceived => 'Đã nhận tin nhắn';

  @override
  String get downloadStorageLimitReached =>
      'Đã đạt giới hạn dung lượng. Hãy giải phóng bộ nhớ hoặc tăng giới hạn.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Không đủ dung lượng: cần $needed, còn trống $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Không đủ dung lượng cho các tập mới';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tập đang chờ dung lượng trống.',
      one: '$name cần $size.',
    );
    return '$_temp0 Giải phóng dung lượng hoặc tăng giới hạn tải xuống.';
  }

  @override
  String get pageTransitions => 'Hiệu ứng chuyển trang';

  @override
  String get pageTransitionsSubtitle =>
      'Điều chỉnh thời gian mờ dần khi chuyển giữa các trang';

  @override
  String get navigationSpeed => 'Tốc độ điều hướng';

  @override
  String get navigationSpeedSubtitle =>
      'Điều chỉnh tốc độ di chuyển của khung chọn giữa các mục và hàng';

  @override
  String get modernCardsTransitionSpeed => 'Tốc độ chuyển động thẻ hiện đại';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Điều chỉnh tốc độ hoạt ảnh khi mở rộng thẻ hiện đại đang được chọn';

  @override
  String get animationSpeedExtraSlow => 'Rất chậm';

  @override
  String get animationSpeedSlow => 'Chậm';

  @override
  String get animationSpeedMedium => 'Trung bình';

  @override
  String get animationSpeedFast => 'Nhanh';

  @override
  String get animationSpeedOff => 'Tắt';

  @override
  String get pageTransitionFadeNone => 'Không mờ dần';

  @override
  String get pageTransitionFadeShort => 'Mờ dần nhanh';

  @override
  String get pageTransitionFadeMedium => 'Mờ dần trung bình';

  @override
  String get pageTransitionFadeLong => 'Mờ dần chậm';

  @override
  String get siriRemoteSwipeSensitivity => 'Độ nhạy vuốt bàn di chuột';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Khoảng cách khung chọn di chuyển sau mỗi lần vuốt trên bàn di chuột Siri Remote';

  @override
  String get appleTvHomeScreen => 'Màn hình chính Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Nội dung màn hình chính Apple TV hiển thị phía trên biểu tượng Moonfin khi được chọn. Cài đặt này chỉ lưu trên thiết bị này.';

  @override
  String get topShelfLatestMedia => 'Nội dung mới nhất';

  @override
  String get topShelfAppBanner => 'Biểu ngữ Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Giữ video không bị Dynamic Island che';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Ở chế độ ngang, cụm camera sẽ che một cạnh màn hình. Tùy chọn này giữ hình ảnh lùi khỏi khu vực đó và chỉ ảnh hưởng đến các video đủ rộng để chạm tới cạnh này.';

  @override
  String get bottomNavbarStyle => 'Kiểu thanh dưới cùng';

  @override
  String get bottomNavbarStyleDock => 'Thanh nổi';

  @override
  String get bottomNavbarStyleSplit => 'Tách rời';

  @override
  String get bottomNavbarStyleStrip => 'Dải ngang';

  @override
  String get bottomNavbarTabs => 'Tab trên thanh dưới cùng';

  @override
  String get bottomNavbarTabsDescription =>
      'Ghim tối đa 3 tab giữa Trang chủ và Bạn. Mọi mục khác nằm trong menu thanh dưới cùng.';

  @override
  String get bottomNavbarTabsAutomatic => 'Tự động';

  @override
  String get bottomNavbarTabsPinned => 'Đã ghim';

  @override
  String get bottomNavbarTabsAvailable => 'Có sẵn';

  @override
  String get bottomNavbarTabsReset => 'Đặt lại về tự động';

  @override
  String get bottomNavbarTabsLimit =>
      'Bạn có thể ghim tối đa 3 tab. Hãy bỏ ghim một tab để ghim tab khác.';

  @override
  String get bottomNavbarTabTurnedOff => 'Đã tắt trong mục Nút';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Ở kiểu Tách rời, Tìm kiếm luôn có nút riêng.';

  @override
  String get bottomNavbarButtonsNote =>
      'Các mục này quyết định nội dung hiển thị trong menu thanh dưới cùng và các tab bạn có thể ghim vào thanh dưới cùng. Các tab đã có trên thanh sẽ không hiển thị ở đây.';

  @override
  String get navYou => 'Bạn';

  @override
  String get cinemaSkipPrerolls => 'Nút bỏ qua Cinema Mode';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Hiển thị nút Bỏ qua trong khi phát trailer, quảng cáo và các đoạn mở đầu khác của Chế độ rạp chiếu.';

  @override
  String get detailsPage => 'Trang chi tiết';

  @override
  String get storageAndDownloads => 'Dung lượng & tải xuống';

  @override
  String get integrations => 'Tích hợp';

  @override
  String get settingsSync => 'Đồng bộ cài đặt';

  @override
  String get settingsSyncSubtitle =>
      'Đồng bộ plugin Moonbase và hồ sơ tùy chỉnh';

  @override
  String get navigationBar => 'Thanh điều hướng';

  @override
  String get homeRows => 'Hàng';

  @override
  String get arrangeRows => 'Sắp xếp hàng';

  @override
  String get arrangeRowsSubtitle =>
      'Bật hoặc tắt các hàng và di chuyển bằng nút Trái và Phải';

  @override
  String get homeRowsSubtitle =>
      'Bật hoặc tắt các hàng và thay đổi thứ tự hiển thị';

  @override
  String get rowOptions => 'Tùy chọn hàng';

  @override
  String get rowOptionsSubtitle => 'Sắp xếp và nội dung cho từng hàng';

  @override
  String get imageTypePerRow => 'Loại hình ảnh cho từng hàng';

  @override
  String get externalSources => 'Nguồn bên ngoài';

  @override
  String get qualityAndDecoding => 'Chất lượng & giải mã';

  @override
  String get qualityAndDecodingSubtitle =>
      'Tốc độ bit, độ phân giải, giải mã, HDR và Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Bỏ qua & tự động phát';

  @override
  String get advancedPlayback => 'Phát nâng cao';

  @override
  String get advancedPlaybackSubtitle =>
      'Điều hướng trình phát, trình phát ngoài và mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Mở bằng trình phát ngoài';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Chuyển mã luồng phát: chất lượng cao (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Chuyển mã luồng phát: chất lượng trung bình (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Chuyển mã luồng phát: chất lượng thấp (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Đăng nhập, mã PIN, chế độ trẻ em, kiểm soát của phụ huynh và đồng bộ cài đặt';

  @override
  String get settingsGeneralSubtitle =>
      'Ngôn ngữ, đồng hồ, nhập liệu và hiệu năng';

  @override
  String get settingsAppearanceSubtitle =>
      'Điều hướng, màn hình chính, thư viện, trang chi tiết và chủ đề';

  @override
  String get settingsHomeScreenSubtitle =>
      'Hàng, thanh nội dung, giao diện và nguồn bên ngoài';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Hiển thị thư viện, thứ tự và các trang thư viện';

  @override
  String get settingsDetailsPageSubtitle =>
      'Bố cục, nút bấm, các mục, đánh giá và nhạc chủ đề';

  @override
  String get settingsPlaybackSubtitle =>
      'Trình phát, chất lượng, âm thanh, phụ đề, bỏ qua đoạn và xem chung';

  @override
  String get settingsStorageSubtitle =>
      'Tải xuống, vị trí lưu trữ và bộ nhớ đệm hình ảnh';

  @override
  String get settingsServicesSubtitle => 'Seerr và huy hiệu thành tích';

  @override
  String get settingsSignInSection => 'Đăng nhập';

  @override
  String get settingsFamilySection => 'Gia đình';

  @override
  String get settingsServersSection => 'Máy chủ';

  @override
  String get settingsLanguageSection => 'Ngôn ngữ';

  @override
  String get settingsInputSection => 'Nhập liệu';

  @override
  String get settingsMotionSection => 'Chuyển động';

  @override
  String get settingsContentsSection => 'Nội dung';

  @override
  String get settingsLooksSection => 'Kiểu hiển thị';

  @override
  String get settingsAudioAndSubtitlesSection => 'Âm thanh & phụ đề';

  @override
  String get settingsSkippingAndQueueSection => 'Bỏ qua & hàng chờ';

  @override
  String get settingsWatchTogetherSection => 'Đã bật SyncPlay';

  @override
  String get settingsAdvancedSection => 'Trình độ cao';

  @override
  String get settingsDecodingAndRenderingSection => 'Giải mã & kết xuất';

  @override
  String get settingsAudioStreamSection => 'Luồng âm thanh';

  @override
  String get settingsAudioOutputSection => 'Đầu ra âm thanh';

  @override
  String get settingsPassthroughSettingsSection => 'Cài đặt truyền qua';

  @override
  String get settingsSeerrHomePageRowsSection => 'Hàng Seerr trên trang chủ';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Hàng tùy chỉnh đã lưu trên trang chủ';

  @override
  String get settingsRewatchSection => 'Xem lại';

  @override
  String get favoritesSwitchViewSection => 'Chuyển chế độ xem';

  @override
  String get playerSettingsSubtitle =>
      'Điều khiển, tua, nút phát và xem trước khi tua';

  @override
  String get siloPasswordChangeTitle => 'Chọn mật khẩu mới';

  @override
  String get siloPasswordChangeMessage =>
      'Tài khoản này đang dùng mật khẩu tạm thời. Hãy chọn mật khẩu mới để hoàn tất đăng nhập.';

  @override
  String get siloPasswordChangeNew => 'Mật khẩu mới';

  @override
  String get siloPasswordChangeConfirm => 'Xác nhận mật khẩu mới';

  @override
  String get siloPasswordChangeSubmit => 'Đổi mật khẩu';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dùng ít nhất $count ký tự',
      one: 'Dùng ít nhất 1 ký tự',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Mật khẩu này quá dài';

  @override
  String get siloPasswordChangeMismatch => 'Mật khẩu không khớp';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Chọn mật khẩu khác với mật khẩu tạm thời';

  @override
  String get siloPasswordChangeFailed => 'Không thể đổi mật khẩu. Hãy thử lại.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Tài khoản này đang dùng mật khẩu tạm thời, và máy chủ này không cho phép đổi mật khẩu tại đây. Hãy đổi mật khẩu trong ứng dụng web của Silo, rồi đăng nhập lại.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Đã đổi mật khẩu của bạn. Hãy đăng nhập bằng mật khẩu mới.';

  @override
  String get siloServerRowSubtitle => 'Từ máy chủ của bạn';

  @override
  String get playlistSortReleaseDate => 'Ngày phát hành';

  @override
  String get playlistSortCriticRating => 'Đánh giá giới phê bình';

  @override
  String get playlistSortRuntime => 'Thời gian chạy';

  @override
  String get playlistSortLastPlayed => 'Chơi lần cuối';

  @override
  String get playlistSortPlayCount => 'Lượt phát';

  @override
  String get playlistSortRandom => 'Ngẫu nhiên';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bộ lọc đang bật',
      one: '1 bộ lọc đang bật',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Không có bản nhạc nào khớp với bộ lọc đang hoạt động';

  @override
  String get librarySortPlaylistOrder => 'Thứ tự danh sách phát';

  @override
  String get librarySortDateAdded => 'Ngày thêm';

  @override
  String get librarySortDateEpisodeAdded => 'Ngày thêm tập mới';

  @override
  String get librarySortParentalRating => 'Phân loại độ tuổi';

  @override
  String get librarySortMyRating => 'Đánh giá của tôi';

  @override
  String get librarySortAlbumArtist => 'Nghệ sĩ album';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Nghệ sĩ';

  @override
  String get librarySortTrackNumber => 'Số thứ tự bản nhạc';

  @override
  String get librarySortGenre => 'thể loại';

  @override
  String get librarySortFoldersFirst => 'Ưu tiên thư mục';

  @override
  String get librarySortLength => 'Thời lượng';

  @override
  String get homeScreenBackdrop => 'Ảnh nền trang chủ';

  @override
  String get homeScreenBackdropFullScreen => 'Toàn màn hình';

  @override
  String get homeScreenBackdropCorner => 'Góc';

  @override
  String get homeScreenBackdropTop => 'Phía trên';

  @override
  String get detailsScreenBackdrop => 'Ảnh nền màn hình chi tiết';

  @override
  String get shuffleBackdrops => 'Xáo trộn ảnh nền';

  @override
  String get shuffleBackdropsDescription =>
      'Hiển thị ảnh nền theo thứ tự máy chủ hoặc ngẫu nhiên';

  @override
  String get backdropDuration => 'Thời lượng ảnh nền';

  @override
  String get detailsBackdropSize => 'Kích thước ảnh nền';

  @override
  String get detailsBackdropFullScreen => 'Toàn màn hình';

  @override
  String get detailsBackdropFit => 'Phù hợp';

  @override
  String get libraryBackdrops => 'Ảnh nền thư viện';

  @override
  String get playbackInfoChannel => 'Kênh';

  @override
  String get playbackInfoProgram => 'Chương trình';

  @override
  String get playbackInfoWhy => 'Lý do';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kiểm tra tương thích máy chủ';

  @override
  String get playbackInfoBitrateUnavailable => 'Tốc độ bit không khả dụng';

  @override
  String get playbackInfoQualityLimit => 'Giới hạn chất lượng';

  @override
  String get playbackInfoFrameRate => 'Tốc độ khung hình';

  @override
  String get playbackInfoDelivery => 'Phương thức';

  @override
  String get playbackInfoFile => 'Tệp';

  @override
  String get playbackInfoTechnical => 'Kỹ thuật';

  @override
  String get playbackInfoDevice => 'Thiết bị';

  @override
  String get playbackInfoAudioRoute => 'Đầu ra âm thanh';

  @override
  String get playbackInfoSurround51 => 'Âm thanh vòm 5.1';

  @override
  String get playbackInfoSurround71 => 'Âm thanh vòm 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kênh';
  }

  @override
  String get playbackInfoBurnedIn => 'Do máy chủ gắn cứng';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (gốc $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (chuyển đổi từ $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, chuyển đổi từ $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'Đang phát tệp gốc nguyên bản.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Máy chủ đang đóng gói lại tệp mà không chuyển đổi.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Máy chủ đang chuyển tiếp kênh mà không chuyển đổi.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'tiêu đề luồng';

  @override
  String get playbackInfoRateSourceMeasured => 'đo thực tế';

  @override
  String get playbackInfoRateSourceServer => 'máy chủ';

  @override
  String get playbackInfoServerFrameRate => 'Tốc độ khung hình máy chủ';

  @override
  String get playbackInfoScan => 'Kiểu quét';

  @override
  String get playbackInfoProgressive => 'Quét liên tục';

  @override
  String get playbackInfoInterlaced => 'Quét xen kẽ';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (lặp trường quét)';

  @override
  String get playbackInfoHdmiOutput => 'Đầu ra HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Số lần chỉnh tần số';

  @override
  String get playbackInfoAudioOutput => 'Đầu ra';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Truyền qua ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Đã giải mã ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Máy chủ đang chuyển đổi video để thiết bị này có thể phát.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Máy chủ đang chuyển đổi âm thanh để thiết bị này có thể phát.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Máy chủ đang chuyển đổi video và âm thanh để thiết bị này có thể phát.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Máy chủ đang chuyển đổi tệp này để thiết bị này có thể phát.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Máy chủ đang chuyển đổi video để không vượt quá giới hạn phát trực tuyến.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Máy chủ đang chuyển đổi âm thanh để không vượt quá giới hạn phát trực tuyến.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Máy chủ đang chuyển đổi video và âm thanh để không vượt quá giới hạn phát trực tuyến.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Máy chủ đang chuyển đổi tệp này để không vượt quá giới hạn phát trực tuyến.';

  @override
  String get playbackInfoNoteOffline => 'Đang phát bản tải xuống.';

  @override
  String get playbackInfoWhyForced => 'Cài đặt đang bắt buộc chuyển mã';

  @override
  String get playbackInfoWhyBitrate =>
      'Tốc độ bit vượt quá giới hạn truyền phát';

  @override
  String get playbackInfoWhyContainer =>
      'Thiết bị này không thể phát loại tệp này';

  @override
  String get playbackInfoWhyVideo =>
      'Thiết bị này không thể phát định dạng video này';

  @override
  String get playbackInfoWhyHdr =>
      'Thiết bị này không thể hiển thị định dạng HDR này';

  @override
  String get playbackInfoWhyAudio =>
      'Thiết bị này không thể phát định dạng âm thanh này';

  @override
  String get playbackInfoWhySubtitles => 'Phụ đề đang được gắn cứng vào video';

  @override
  String get playbackInfoWhyOther => 'Không thể phát trực tiếp tệp này';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate vượt quá giới hạn truyền phát $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Thiết bị này không thể mở tệp $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Thiết bị này không thể phát video $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Máy chủ không thể xác minh cấu hình $codec của luồng này.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Thiết bị này không thể phát video $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Thiết bị này không thể phát video $codec mức $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Thiết bị này không thể phát video $bits-bit';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Thiết bị này không thể phát video $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Thiết bị này không thể phát video $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Thiết bị này không thể phát video xen kẽ';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Thiết bị này không thể phát video anamorphic';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Thiết bị này không thể hiển thị $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Thiết bị này không thể phát âm thanh $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Thiết bị này không thể phát $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Thiết bị này không thể phát âm thanh $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Thiết bị này không thể phát âm thanh $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Thiết bị này không thể phát âm thanh $bits-bit';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Âm thanh nằm trong tệp riêng biệt';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Thiết bị này chỉ phát được luồng âm thanh đầu tiên';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Phụ đề $format đang được ghi cứng vào video';
  }

  @override
  String get playbackInfoDroppedFrames => 'Khung hình bị rớt';

  @override
  String get playFromServer => 'Phát từ máy chủ';

  @override
  String get settingsApplePlayerUi => 'Trình phát video';

  @override
  String get settingsApplePlayerUiStandard => 'Tiêu chuẩn';

  @override
  String get settingsApplePlayerUiNative => 'Kiểu gốc của Apple';

  @override
  String get playerTransportPosition => 'Nút phát';

  @override
  String get playerTransportPositionDescription =>
      'Hiện nút phát, bỏ qua và tua ở giữa video hoặc gắn trên thanh dưới cùng';

  @override
  String get playerTransportOnScreen => 'Trên màn hình';

  @override
  String get playerTransportDocked => 'Gắn cạnh dưới';

  @override
  String get incompleteRecording => 'Chưa đầy đủ';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded/$expected phút';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Đã lên lịch phát đầy đủ vào $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Đã ghi bản đầy đủ vào $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Không tìm thấy lần phát sóng đầy đủ';

  @override
  String get keepAsComplete => 'Giữ là bản đầy đủ';

  @override
  String get keptAsComplete => 'Đã đánh dấu hoàn tất';

  @override
  String get unableToKeepAsComplete => 'Không thể đánh dấu hoàn tất';

  @override
  String recordPromptTitle(String name) {
    return 'Ghi hình $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Chương trình này đã bắt đầu cách đây $minutes phút nên bản ghi sẽ thiếu phần đầu.',
      one: 'Chương trình này đã bắt đầu cách đây 1 phút nên bản ghi sẽ thiếu phần đầu.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Ghi hình cả lần phát sóng sau để có bản ghi đầy đủ?';

  @override
  String get recordPromptSearchLater =>
      'Tự động ghi hình thêm một lần phát sóng sắp tới ngay khi tìm thấy để có bản ghi đầy đủ?';

  @override
  String get recordPromptNow => 'Hiện nay';

  @override
  String get recordPromptLater => 'Lần phát sóng sắp tới';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Đã phát $minutes phút',
      one: 'Đã phát 1 phút',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Chỉ khớp theo tiêu đề và mô tả. Hãy kiểm tra xem có đúng cùng một chương trình không.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Nội dung mô tả khác nhau nên đây có thể là một chương trình khác.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Cùng tập (Mùa $season, Tập $episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Đã lên lịch ghi hình';

  @override
  String get recordPromptTomorrow => 'Ngày mai';

  @override
  String get recordNowOnly => 'Chỉ ghi hình lần đang phát';

  @override
  String recordNowAnd(String when) {
    return 'Ghi hình lần đang phát và $when';
  }

  @override
  String get recordNowAndLater => 'Ghi hình lần đang phát và lần phát sau';

  @override
  String recordOnlyLater(String when) {
    return 'Chỉ ghi hình $when';
  }

  @override
  String get recordLaterShowingOnly => 'Chỉ ghi hình lần phát sau';

  @override
  String get laterShowingOnlyRequested =>
      'Buổi phát sóng sau sẽ được ghi hình.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Không thể yêu cầu lần phát sóng sắp tới nên sẽ không ghi hình.';

  @override
  String get laterShowingRequested =>
      'Đã bắt đầu ghi hình. Lần phát sau cũng sẽ được ghi hình.';

  @override
  String get unableToRequestLaterShowing =>
      'Đã bắt đầu ghi hình, nhưng không thể yêu cầu ghi lần phát sau.';

  @override
  String get siloCodeSignIn => 'Đăng nhập bằng mã';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Quét mã QR bằng điện thoại, hoặc truy cập $address trên thiết bị đã đăng nhập bất kỳ và nhập mã này:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Nhập mã này vào Silo trên thiết bị bạn đã đăng nhập:';

  @override
  String get siloCodeSignInOpened =>
      'Đã tìm thấy mã. Hãy duyệt đăng nhập trên thiết bị kia.';

  @override
  String get siloCodeSignInDenied => 'Yêu cầu đăng nhập này đã bị từ chối.';

  @override
  String get siloCodeSignInNewCode => 'Lấy mã mới';

  @override
  String get siloCodeSignInOff =>
      'Tính năng đăng nhập bằng mã đã tắt trên máy chủ này.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Tài khoản này đang dùng mật khẩu tạm thời. Hãy đăng nhập bằng mật khẩu một lần để thay đổi.';

  @override
  String get siloApproveSignIn => 'Duyệt đăng nhập';

  @override
  String get siloApproveSignInHint => 'Mã hiển thị trên thiết bị kia';

  @override
  String get siloApproveSignInApprove => 'Chấp thuận';

  @override
  String get siloApproveSignInDone => 'Đã duyệt. Thiết bị kia đang đăng nhập.';

  @override
  String get siloApproveSignInNoRequest =>
      'Không có lượt đăng nhập nào đang chờ với mã đó. Hãy kiểm tra lại hoặc lấy mã mới trên thiết bị kia.';

  @override
  String get siloNativeOfferTitle => 'Kết nối trực tiếp với Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Địa chỉ này là dịch vụ tương thích Jellyfin của $serverName. Moonfin có thể kết nối trực tiếp với Silo tại $address để dùng đầy đủ tính năng riêng của Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Dùng Silo';

  @override
  String get siloNativeOfferKeep => 'Giữ Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Máy chủ Silo này cần phiên bản Moonfin mới hơn. Hãy cập nhật Moonfin để sử dụng.';

  @override
  String get siloServerUpdateRequired =>
      'Máy chủ Silo này quá cũ so với phiên bản Moonfin hiện tại. Hãy cập nhật Silo để sử dụng.';

  @override
  String get siloTooManyAttempts => 'Quá nhiều lần thử. Hãy thử lại sau.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Nhập sai quá nhiều lần. Thử lại sau $wait.';
  }

  @override
  String get siloServerBusy =>
      'Máy chủ đang bận hoặc đang khởi động. Hãy thử lại sau.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Máy chủ đang bận hoặc đang khởi động. Hãy thử lại sau $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giây',
      one: '1 giây',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
      one: '1 phút',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Tính năng phát không khả dụng trên máy chủ Silo này.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Máy chủ Silo này cần phiên bản Moonfin mới hơn để phát.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Phiên phát đã bị kết thúc trên máy chủ Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Quá trình phát đã bị dừng trên máy chủ Silo.';

  @override
  String siloPinTitle(String name) {
    return 'Mã PIN cho $name';
  }

  @override
  String get siloPinHint => 'Mã PIN';

  @override
  String get siloPinUnlock => 'Mở khóa';

  @override
  String get siloPinRemember => 'Ghi nhớ mã PIN trên thiết bị này';

  @override
  String get siloPinWrong => 'Mã PIN không đúng.';

  @override
  String get siloPinLocked => 'Nhập sai mã PIN quá nhiều lần. Hãy thử lại sau.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Nhập sai mã PIN quá nhiều lần. Hãy thử lại sau $wait.';
  }

  @override
  String get siloPinFailed => 'Không thể kiểm tra mã PIN. Hãy thử lại.';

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
  String get subtitled => 'Có phụ đề';

  @override
  String get rommAccount => 'Tài khoản RomM';

  @override
  String get rommAccountIntro =>
      'Liên kết tài khoản RomM để chơi game từ thư viện RomM của bạn và lưu tiến trình trên RomM.';

  @override
  String get rommLinkAccount => 'Liên kết tài khoản RomM';

  @override
  String get rommLinkInstructions =>
      'Đăng nhập vào RomM và nhập mã này để liên kết tài khoản của bạn.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Quét mã QR bằng điện thoại, hoặc truy cập $url';
  }

  @override
  String get rommOpen => 'Mở RomM';

  @override
  String get rommWaitingForApproval => 'Đang chờ bạn duyệt mã trong RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Đã liên kết với $username';
  }

  @override
  String get rommLinked => 'Đã liên kết tài khoản RomM của bạn.';

  @override
  String get rommUnlinkNote =>
      'Việc hủy liên kết sẽ ngăn Moonfin dùng khóa RomM của bạn. Khóa vẫn còn trong RomM cho đến khi bạn xóa khỏi mục token API tại đó.';

  @override
  String get rommUnlink => 'Hủy liên kết';

  @override
  String get rommLinkExpired =>
      'Mã đã hết hạn trước khi được duyệt. Hãy liên kết lại để lấy mã mới.';

  @override
  String get rommLinkDenied => 'Yêu cầu liên kết đã bị từ chối trong RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin không thể kết nối với RomM. Hãy thử lại sau giây lát.';

  @override
  String get rommNotAvailable => 'Máy chủ này không có thư viện RomM.';

  @override
  String get rommAccountLoadFailed => 'Không thể tải tài khoản RomM của bạn.';

  @override
  String get reviews => 'Bài đánh giá';

  @override
  String get detailSectionReviews => 'Bài đánh giá';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bài đánh giá',
      one: '1 bài đánh giá',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Đọc trên TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Theo địa chỉ, hoặc bằng tài khoản Plex hay Emby Connect';

  @override
  String get addServerChooseHow => 'Chọn cách bạn muốn kết nối.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby hoặc Silo trong mạng của bạn hoặc trực tuyến';

  @override
  String get addServerPlexChoice =>
      'Dùng tài khoản Plex của bạn để tìm máy chủ';

  @override
  String get addServerAddressHelp =>
      'Cùng địa chỉ bạn mở trên trình duyệt, bao gồm cả cổng.';

  @override
  String get addServerDetectNote =>
      'Tương thích với Jellyfin, Emby và Silo. Địa chỉ Plex sẽ mở trang đăng nhập Plex.';

  @override
  String addServerChecking(String address) {
    return 'Đang kiểm tra $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Kiểm tra địa chỉ, cổng và đảm bảo máy chủ đang chạy.';

  @override
  String get addServerFound => 'Đã tìm thấy máy chủ';

  @override
  String get addServerFoundNote => 'Tiếp tục để chọn người đăng nhập.';

  @override
  String get addServerUseDifferentAddress => 'Dùng địa chỉ khác';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nghệ sĩ',
      one: '1 nghệ sĩ',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bài hát',
      one: '1 bài hát',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count danh sách phát',
      one: '1 danh sách phát',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lượt phát',
      one: '1 lượt phát',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Tất cả nghệ sĩ';

  @override
  String get libraryZToA => 'Z đến A';

  @override
  String get musicSortYear => 'Năm';

  @override
  String get musicFilter => 'Lọc';

  @override
  String get musicGenreFilterTitle => 'Lọc theo thể loại';

  @override
  String get openAlbum => 'Mở album';

  @override
  String get openPlaylist => 'Mở danh sách phát';

  @override
  String get allSongsAToZ => 'Tất cả bài hát từ A đến Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Tất cả';

  @override
  String get musicMixEverythingSubtitle => '300 bài hát ngẫu nhiên';

  @override
  String get mostPlayed => 'Nghe nhiều nhất';

  @override
  String get musicMixMostPlayedSubtitle => 'Top 100 của bạn';

  @override
  String get musicMixFreshArrivals => 'Mới cập bến';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 bài hát mới nhất';

  @override
  String get musicMixRediscover => 'Khám phá lại';

  @override
  String get musicMixRediscoverSubtitle =>
      'Nội dung yêu thích bạn chưa phát gần đây';

  @override
  String get musicSortMostAlbums => 'Nhiều album nhất';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Cuốn $index/$total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục yêu thích',
      one: '1 mục yêu thích',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z đến A';

  @override
  String get bookSortMostTitles => 'Nhiều đầu sách nhất';

  @override
  String get bookSurpriseMe => 'Gợi ý bất ngờ';

  @override
  String get bookShuffleAudiobooks => 'Phát ngẫu nhiên sách nói';

  @override
  String get bookStartReading => 'Bắt đầu đọc';

  @override
  String get bookOtherBooks => 'Sách khác';

  @override
  String get bookDiscoverSearchBooks => 'Tìm kiếm trên Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Tìm kiếm trên LibriVox';

  @override
  String get bookDiscoverFeatured => 'Nổi bật';

  @override
  String get bookReaderControlsAutoHide => 'Tự động ẩn điều khiển';

  @override
  String get bookReaderControlsStayVisible => 'Luôn hiện điều khiển';

  @override
  String get settingsLivePreview => 'Xem trước trực tiếp';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Hiển thị trên bản xem trước $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Không hiển thị trong bản xem trước';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Album, Nghệ sĩ và Danh sách phát âm thanh đều đang tắt. Để hiển thị, hãy vào mục Hàng, mở $group trong $disabled rồi bật lên.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Để hiển thị Album, Nghệ sĩ hoặc Danh sách phát âm thanh trên Trang chủ, trước tiên hãy bật $setting. Sau đó vào mục Hàng, mở $group trong $disabled rồi bật một mục lên.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Hàng Bộ sưu tập đang tắt. Để hiển thị, hãy vào Hàng, mở $group trong mục $disabled rồi bật lên.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Để hiển thị hàng Bộ sưu tập trên Trang chủ, trước tiên hãy bật $setting. Sau đó vào Hàng, mở $group trong mục $disabled rồi bật lên.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Chế độ trẻ em ẩn các hàng này khỏi Trang chủ nên các cài đặt này không có tác dụng.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Bật một hàng trong mục Hàng, dưới mục $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Bật $setting, sau đó bật một hàng trong mục Hàng';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Chế độ trẻ em đang ẩn mục này khỏi Trang chủ';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Không có nhạc để hiển thị nên Trang chủ sẽ ẩn các hàng này.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Các hàng này chưa có nội dung để hiển thị nên Trang chủ đã ẩn đi.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Không có bộ sưu tập nào để hiển thị nên Trang chủ sẽ ẩn hàng này.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Tùy chọn này chỉ thay đổi các hàng của từng bộ sưu tập riêng lẻ đã thêm trong mục Hàng. Hàng Bộ sưu tập vẫn giữ nguyên.';

  @override
  String get settingsPreviewSaved => 'Đã lưu';

  @override
  String get smartSearch => 'Tìm kiếm thông minh';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Tìm kiếm thông minh trên $seerr';
  }

  @override
  String get calendar => 'Lịch';

  @override
  String get showCalendarButton => 'Hiển thị nút Lịch';

  @override
  String get showCalendarButtonSubtitle =>
      'Hiển thị lịch các tập và phim sắp ra mắt trên thanh điều hướng';

  @override
  String get calendarFullCalendar => 'Lịch đầy đủ';

  @override
  String get calendarUpcoming => 'Sắp phát';

  @override
  String get calendarRecentlyAired => 'Mới phát sóng';

  @override
  String get calendarRemindMe => 'Nhắc tôi';

  @override
  String get calendarReminderSet => 'Đã đặt nhắc nhở';

  @override
  String get calendarReminderFailed => 'Không thể lưu nhắc nhở';

  @override
  String get calendarReadyToWatch => 'Sẵn sàng xem';

  @override
  String get calendarComingUpThisWeek => 'Sắp phát tuần này';

  @override
  String get calendarNothingUpcoming => 'Không có nội dung sắp phát';

  @override
  String get calendarNothingRecent => 'Chưa có nội dung nào phát sóng gần đây';

  @override
  String get calendarEmptyDay => 'Không có nội dung vào ngày này';

  @override
  String get calendarStartsIn => 'Bắt đầu sau';

  @override
  String get calendarUnitDays => 'ngày';

  @override
  String get calendarUnitHours => 'giờ';

  @override
  String get calendarUnitMinutes => 'phút';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day lúc $time';
  }

  @override
  String get calendarAllDay => 'Cả ngày';

  @override
  String get calendarBadgeSeriesPremiere => 'Tập mở đầu loạt phim';

  @override
  String get calendarBadgeSeasonPremiere => 'Mùa mới';

  @override
  String get calendarBadgeSeasonFinale => 'Tập cuối mùa';

  @override
  String get calendarBadgeMidseasonFinale => 'Tập cuối giữa mùa';

  @override
  String get calendarBadgeSeriesFinale => 'Tập cuối loạt phim';

  @override
  String get calendarBadgeNew => 'MỚI';

  @override
  String get calendarStatusInLibrary => 'Trong thư viện';

  @override
  String get calendarNotMonitored => 'Không theo dõi';

  @override
  String get calendarMovieDetails => 'Chi tiết phim';

  @override
  String get calendarProblemAdminsOnly =>
      'Lịch trên máy chủ này chỉ dành cho quản trị viên.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Quản trị viên cần đăng nhập Seerr trong Moonfin thì mới tải được lịch.';

  @override
  String get calendarProblemNotConfigured =>
      'Chưa liên kết máy chủ Sonarr hoặc Radarr nào.';

  @override
  String get calendarProblemFailed => 'Không thể tải lịch.';

  @override
  String get calendarSettingsSubtitle =>
      'Kiểu hiển thị, bộ lọc và thao tác cho lịch';

  @override
  String get calendarSettingsView => 'Xem';

  @override
  String get calendarSettingsStyle => 'Kiểu lịch';

  @override
  String get calendarSettingsStyleDescription =>
      'Chọn chế độ mở từ nút Lịch. Cả hai đều có thể chuyển nhanh sang lịch tháng đầy đủ.';

  @override
  String get calendarSettingsStyleAgenda => 'Lịch trình';

  @override
  String get calendarSettingsStyleCountdown => 'Đếm ngược';

  @override
  String get calendarSettingsWeekStart => 'Ngày bắt đầu tuần';

  @override
  String get calendarSettingsWhatShows => 'Nội dung hiển thị';

  @override
  String get calendarSettingsScope => 'Hiển thị';

  @override
  String get calendarSettingsScopeDescription =>
      'Phim bộ của tôi chỉ giữ lại các phim bộ bạn đã yêu thích hoặc đã bắt đầu xem';

  @override
  String get calendarSettingsScopeEverything => 'Tất cả';

  @override
  String get calendarSettingsScopeMyShows => 'Phim bộ của tôi';

  @override
  String get calendarSettingsUnmonitored => 'Bao gồm mục không theo dõi';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Hiển thị cả các tập và phim mà Sonarr và Radarr chưa đặt tải xuống';

  @override
  String get calendarSettingsSpecials => 'Khuyến mãi';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Các tập mùa 0, như nội dung phụ và tập đặc biệt dịp lễ';

  @override
  String get calendarSettingsBadges => 'Nhãn tập mở màn và tập kết thúc';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Đánh dấu tập đầu, tập cuối và mùa mới';

  @override
  String get calendarSettingsColorBy => 'Tô màu theo';

  @override
  String get calendarSettingsColorByDescription =>
      'Loại giúp phân biệt tập phim với phim lẻ. Trạng thái cho biết mục nào đã có trong thư viện, sắp phát hoặc còn thiếu.';

  @override
  String get calendarSettingsColorByType => 'Kiểu';

  @override
  String get calendarSettingsImageType => 'Ảnh minh họa thẻ';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Hình ảnh trên các hàng Đếm ngược';

  @override
  String get calendarSettingsSpoilerSafe => 'Tránh tiết lộ nội dung';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Ẩn tiêu đề và ảnh tĩnh cho các phim bộ bạn chưa xem kịp';

  @override
  String get calendarSettingsActions => 'hành động';

  @override
  String get calendarSettingsSelectAction => 'Khi chọn một mục';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Hành động khi nhấn OK hoặc chạm vào mục đã có trong thư viện';

  @override
  String get calendarSettingsSelectDetails => 'Mở chi tiết';

  @override
  String get calendarSettingsSelectPlay => 'Phát khi có trong thư viện';

  @override
  String get calendarSettingsRequestButton => 'Nút yêu cầu';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Hiện nút yêu cầu Seerr trên phim và mùa chưa có';

  @override
  String get calendarSettingsReminders => 'Lời nhắc';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Hiện nút Nhắc tôi để gửi thông báo khi nội dung có trong thư viện của bạn';

  @override
  String get calendarRowSeeAll => 'Thẻ Xem tất cả';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Thêm thẻ mở lịch ở cuối các hàng sắp phát';

  @override
  String get showNextAirDate => 'Ngày phát sóng tập tiếp theo ở cuối tập';

  @override
  String get showNextAirDateSubtitle =>
      'Khi tập tiếp theo chưa có trong thư viện, thẻ cuối tập sẽ hiển thị lịch phát sóng';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Đã mở khóa After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count lần nhấn nữa',
      one: 'Còn 1 lần nhấn nữa',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count lần chạm nữa',
      one: 'Còn 1 lần chạm nữa',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Phát';

  @override
  String get afterHoursLeaderboards => 'Bảng xếp hạng';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Điểm từ $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Điểm trên thiết bị này';

  @override
  String get afterHoursGameOver => 'Trò chơi kết thúc';

  @override
  String afterHoursNewRank(int rank) {
    return 'Hạng #$rank mới trên bảng xếp hạng';
  }

  @override
  String get afterHoursPlayAgain => 'Chơi lại';

  @override
  String get afterHoursBackToArcade => 'Quay lại khu trò chơi';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote => 'Tự xoay ngang khi chơi';

  @override
  String get afterHoursTouch => 'Cảm ứng';

  @override
  String get afterHoursNewTag => 'MỚI';

  @override
  String get afterHoursNoScores => 'Chưa có điểm nào';

  @override
  String get afterHoursPerfect => 'HOÀN HẢO';

  @override
  String get afterHoursBoxSet => 'TRỌN BỘ';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre => 'Chạy vô tận với cơ chế đảo trọng lực';

  @override
  String get afterHoursBufferRunPitch =>
      'Nhân vật chạy trên màn hình tải cuối cùng cũng có đường để chạy. Nhảy kép để lật ngược trọng lực lên trần nhà.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK nhảy, bấm lại trên không để đảo mặt. Xuống trượt. Trên trần, Lên và Xuống đổi chỗ.';

  @override
  String get afterHoursBufferRunTouch =>
      'Chạm để nhảy, chạm tiếp trên không để đảo chiều. Vuốt về phía đang chạy để trượt.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Chạy ba làn';

  @override
  String get afterHoursFastForwardPitch =>
      'Chạy nước rút qua ba lối đi sảnh rạp. Nhảy qua chướng ngại vật thấp và nhớ rằng xe bắp rang bơ chẳng nhường ai đâu.';

  @override
  String get afterHoursFastForwardRemote =>
      'Lên và Xuống để đổi làn. OK để nhảy.';

  @override
  String get afterHoursFastForwardTouch =>
      'Vuốt lên hoặc xuống để đổi làn. Chạm để nhảy.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Luồn dây trên lưới';

  @override
  String get afterHoursCableCrawlPitch =>
      'Luồn dây HDMI phía sau kệ TV để cắm vào nguồn tín hiệu. Mỗi vạch sóng lại giúp dây dài thêm.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Phím mũi tên để rẽ. Cáp không bao giờ dừng.';

  @override
  String get afterHoursCableCrawlTouch => 'Vuốt để rẽ.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Xếp chồng bằng một nút';

  @override
  String get afterHoursCaseStackPitch =>
      'Xếp tháp hộp đĩa Blu-ray cao ngất bằng chính các tựa phim trong thư viện của bạn. Phần nào thừa ra khỏi mép sẽ bị cắt mất, nên hãy thả thật chuẩn xác.';

  @override
  String get afterHoursCaseStackRemote => 'OK để thả hộp.';

  @override
  String get afterHoursCaseStackTouch => 'Chạm bất kỳ đâu để thả.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Phá gạch bằng thanh đỡ';

  @override
  String get afterHoursPixelPurgePitch =>
      'Lỗi mã hóa khiến màn hình đầy các khối nhiễu cứ nhích xuống mỗi giây. Nảy nút phát trên thanh tua để phá sạch chúng trước khi chạm tới thanh.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Trái và Phải để trượt thanh tua. Bóng tự động bắn ra.';

  @override
  String get afterHoursPixelPurgeTouch => 'Kéo để trượt thanh tua.';

  @override
  String get afterHoursHowToPlay => 'Cách chơi';

  @override
  String get afterHoursStart => 'Bắt đầu';

  @override
  String get afterHoursBackToGame => 'Quay lại trò chơi';

  @override
  String get afterHoursEnemies => 'Kẻ địch';

  @override
  String get afterHoursObstacles => 'Chướng ngại vật';

  @override
  String get afterHoursPowerups => 'Vật phẩm tăng lực';

  @override
  String get afterHoursCastShieldLine => 'Tấm khiên đỡ được một cú va chạm.';

  @override
  String get afterHoursCastPointsLine => '25 điểm mỗi vật phẩm.';

  @override
  String get afterHoursCastLagBat => 'Dơi giật lag';

  @override
  String get afterHoursCastLagBatLine =>
      'Lao tới ngang đầu. Trượt xuống để né.';

  @override
  String get afterHoursCastGremlin => 'Quái nhiễu sóng';

  @override
  String get afterHoursCastGremlinLine =>
      'Nhảy dọc sàn hoặc trần về phía bạn. Nhảy qua nó.';

  @override
  String get afterHoursCastCable => 'Cuộn cáp';

  @override
  String get afterHoursCastCableLine => 'Nằm sát sàn hoặc trần. Nhảy qua nó.';

  @override
  String get afterHoursCastBanner => 'Biểu ngữ tải đệm';

  @override
  String get afterHoursCastBannerLine =>
      'Trượt dưới biển. Cột biển là tường ở mặt kia.';

  @override
  String get afterHoursCastSkipIntro => 'Bỏ qua giới thiệu';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Lướt nhanh ba giây, phá tan mọi chướng ngại.';

  @override
  String get afterHoursCastPopcorn => 'Bỏng ngô';

  @override
  String get afterHoursCastRollingReel => 'Cuộn phim rời';

  @override
  String get afterHoursCastRollingReelLine =>
      'Lăn cùng làn nhanh hơn bạn chạy. Hãy nhảy qua.';

  @override
  String get afterHoursCastUsher => 'Người soát vé';

  @override
  String get afterHoursCastUsherLine => 'Đi về phía bạn và đổi làn một lần.';

  @override
  String get afterHoursCastVelvetRope => 'Dây chắn nhung';

  @override
  String get afterHoursCastVelvetRopeLine => 'Thấp. Nhảy qua hoặc đổi làn.';

  @override
  String get afterHoursCastPopcornCart => 'Xe bỏng ngô';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Quá cao để nhảy qua. Hãy đổi làn.';

  @override
  String get afterHoursCastFrontRowPass => 'Vé hàng đầu';

  @override
  String get afterHoursCastMagnet => 'Nam châm';

  @override
  String get afterHoursCastMagnetLine => 'Hút vé từ mọi làn trong 8 giây.';

  @override
  String get afterHoursCastTicket => 'Vé';

  @override
  String get afterHoursCastBug => 'Bọ nhiễu sóng';

  @override
  String get afterHoursCastBugLine => 'Di chuyển ngẫu nhiên.';

  @override
  String get afterHoursCastTangle => 'Dây rối';

  @override
  String get afterHoursCastTangleLine => 'Chậm rãi đuổi theo đầu cắm của bạn.';

  @override
  String get afterHoursCastStatic => 'Cố định';

  @override
  String get afterHoursCastStaticLine =>
      'Ô chết. Xuất hiện sau mỗi 3 tín hiệu.';

  @override
  String get afterHoursCastBrick => 'Cục nguồn';

  @override
  String get afterHoursCastBrickLine =>
      'Khối 2x2 xuất hiện sau mỗi 5 tín hiệu.';

  @override
  String get afterHoursCastGhost => 'Bóng ma';

  @override
  String get afterHoursCastGhostLine =>
      'Đi xuyên mọi thứ trừ viền trong 5 giây.';

  @override
  String get afterHoursCastSnip => 'Cắt dây';

  @override
  String get afterHoursCastSnipLine => 'Cắt đôi dây để nhận điểm thưởng.';

  @override
  String get afterHoursCastSignal => 'Tín hiệu';

  @override
  String get afterHoursCastSignalLine => 'Cộng điểm và thêm 2 đoạn dây.';

  @override
  String get afterHoursCastShelfCat => 'Mèo trên kệ';

  @override
  String get afterHoursCastShelfCatLine =>
      'Gạt hộp đang vào làm nó trượt nhanh hơn.';

  @override
  String get afterHoursCastBluCase => 'Hộp Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Một tựa phim từ thư viện. Phần dư bị cắt bỏ.';

  @override
  String get afterHoursCastSteelbook => 'Hộp thép';

  @override
  String get afterHoursCastSteelbookLine =>
      'Cứ mỗi hộp thứ 10. Trượt nhanh hơn nhiều.';

  @override
  String get afterHoursCastPerfect => 'Thả hoàn hảo';

  @override
  String get afterHoursCastPerfectLine =>
      'Thả khớp hoàn toàn để chồng hộp rộng thêm một chút.';

  @override
  String get afterHoursCastBoxSet => 'Bộ đĩa';

  @override
  String get afterHoursCastBoxSetLine =>
      'Thả hoàn hảo 3 lần liền để mở rộng đáng kể.';

  @override
  String get afterHoursCastDeadPixel => 'Điểm ảnh chết';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Rơi ra khi phá khối. Hứng vào làm hẹp thanh tua.';

  @override
  String get afterHoursCastMacroblock => 'Khối macro';

  @override
  String get afterHoursCastMacroblockLine => 'Vỡ sau 1 lần trúng.';

  @override
  String get afterHoursCastKeyframe => 'Khung hình chính';

  @override
  String get afterHoursCastKeyframeLine => 'Cần 3 lần trúng và rơi vật phẩm.';

  @override
  String get afterHoursCastHdrLine => 'Thanh tua rộng gấp đôi trong 8 giây.';

  @override
  String get afterHoursCastBufferNet => 'Bộ đệm';

  @override
  String get afterHoursCastBufferNetLine =>
      'Lưới dưới thanh tua cứu 1 lần trượt.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Chạm để nhảy, chạm tiếp trên không để đảo mặt. Vuốt về phía đang chạy để trượt.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Trái và Phải để di chuyển thanh tua.';

  @override
  String get remoteMediaNotificationTitle => 'Thông báo phát từ xa';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Hiện điều khiển đa phương tiện của hệ thống khi xem trên thiết bị khác';

  @override
  String get remoteActivityWatching => 'Đang xem trên Moonfin';

  @override
  String get remoteActivityListening => 'Đang nghe trên Moonfin';

  @override
  String get clickpadSeeking => 'Cho phép tua bằng Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Thời điểm có thể tua bằng nút Trái, Phải và thao tác vuốt bàn di chuột. Ngoài ra, lần thao tác đầu sẽ hiện thanh điều khiển.';

  @override
  String get clickpadSeekingControlsVisible => 'Khi thanh điều khiển đang hiện';

  @override
  String get clickpadSeekingPausedOnly => 'Chỉ khi đang tạm dừng';

  @override
  String get topNavbarStyle => 'Kiểu thanh trên cùng';

  @override
  String get topNavbarStyleClassic => 'Cổ điển';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Thanh tiêu chuẩn';

  @override
  String get topNavbarStyleTablineHint =>
      'Tab chữ có gạch chân, không khung nền';

  @override
  String get topNavbarStyleAtlasHint =>
      'Các tab mở bảng chứa lối tắt và ảnh minh họa';

  @override
  String get sidebarStyle => 'Kiểu thanh bên';

  @override
  String get sidebarStyleClassic => 'Cổ điển';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'Thanh bên tiêu chuẩn';

  @override
  String get sidebarStyleReelHint => 'Vòng xoay chuyển qua các mục điều hướng';

  @override
  String get sidebarStyleMosaicHint => 'Bảng các ô kèm ảnh bìa thư viện';

  @override
  String navContinueIn(String section) {
    return 'Tiếp tục trong $section';
  }

  @override
  String navFeatured(String title) {
    return 'Nổi bật: $title';
  }

  @override
  String get navOpenMenu => 'Mở menu';

  @override
  String get navReelSwipeHint => 'Vuốt để xoay, chạm vào giữa để chọn';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Vì bạn thích $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Vì bạn đã xem';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Vì bạn đã xem $title';
  }

  @override
  String get siloSectionForYou => 'Dành cho bạn';

  @override
  String get siloSectionHiddenGems => 'Phim hay ít người biết';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Được đánh giá cao trong thư viện';

  @override
  String get siloSectionNextInYourSeries => 'Tiếp theo trong phim bộ của bạn';

  @override
  String get siloSectionPickedFromYourHistory => 'Chọn lọc từ lịch sử của bạn';

  @override
  String get siloSectionPopularOnServer => 'Phổ biến trên máy chủ này';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Hồ sơ giống bạn cũng thích';

  @override
  String get siloSectionRandomPicks => 'Lựa chọn ngẫu nhiên';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Sách nói mới thêm';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Sách điện tử mới thêm';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Mới thêm trong $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Manga mới thêm';

  @override
  String get siloSectionRecentlyAddedMovies => 'Phim lẻ mới thêm';

  @override
  String get siloSectionRecentlyAddedTv => 'Phim bộ mới thêm';

  @override
  String get siloSectionRecentlyReleasedAudiobooks => 'Sách nói mới phát hành';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Sách điện tử mới phát hành';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Tập mới phát hành trong $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Mới phát hành trong $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Manga mới phát hành';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Phim lẻ mới phát hành';

  @override
  String get siloSectionRecommendedForYou => 'Đề xuất cho bạn';

  @override
  String get siloSectionReturningShows => 'Phim bộ trở lại';

  @override
  String get siloSectionSeasonalChristmasClassics =>
      'Phim Giáng sinh kinh điển';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Phim hài Giáng sinh';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Giáng sinh gia đình';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Phim Giáng sinh yêu thích';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Giáng sinh Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Phim hài lãng mạn Giáng sinh';

  @override
  String get siloSectionSeasonalEasterFaith => 'Câu chuyện Phục sinh';

  @override
  String get siloSectionSeasonalEasterFamily => 'Phim Phục sinh';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Phim gia đình yêu thích';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Đêm phim gia đình';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Hoạt hình Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween gia đình';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Phim Halloween yêu thích';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Kinh dị Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Phim bộ Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Phim năm mới';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Hoạt hình sáng thứ Bảy';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Yêu thích sáng thứ Bảy';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sáng thứ Bảy thập niên 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Phim Ireland';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Truyền hình Ireland';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Bom tấn mùa hè';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Phim mùa hè kinh điển';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Hoài niệm mùa hè';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Phim Lễ Tạ ơn';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Phim ấm áp yêu thích';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Yêu thích dịp Valentine';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Chuyện tình kinh điển';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Phim tâm lý lãng mạn';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Phim hài lãng mạn Valentine';

  @override
  String get siloSectionSeasonalPicks => 'Lựa chọn theo mùa';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Top $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Lựa chọn hàng đầu hôm nay';

  @override
  String get siloSectionTopRated => 'Đánh giá cao nhất';

  @override
  String get siloSectionTopRatedMovies => 'Phim lẻ đánh giá cao nhất';

  @override
  String get siloSectionTopRatedTv => 'Phim bộ đánh giá cao nhất';

  @override
  String get siloSectionTrendingOnServer => 'Thịnh hành trên máy chủ';

  @override
  String get siloSectionTrendingThisWeek => 'Thịnh hành tuần này';

  @override
  String get recordingsScopeMine => 'Của tôi';

  @override
  String get recordingsScopeEveryone => 'Mọi người';

  @override
  String get myRecordings => 'Bản ghi của tôi';

  @override
  String get myRecordingsEmpty =>
      'Các bản ghi bạn lên lịch sẽ hiển thị tại đây.';

  @override
  String get addToMyRecordings => 'Thêm vào Bản ghi của tôi';

  @override
  String get addedToMyRecordings => 'Đã thêm vào Bản ghi của tôi';

  @override
  String get addSeriesToMyRecordings =>
      'Thêm loạt chương trình vào Bản ghi của tôi';

  @override
  String ownerRecordingOne(String name) {
    return '$name đang ghi hình nội dung này';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first và $second đang ghi hình nội dung này';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người dùng khác đang ghi hình nội dung này',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name cũng đang chờ mục này';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first và $second cũng đang chờ mục này';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người dùng khác cũng đang chờ nội dung này',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name cũng có mục này trong Bản ghi của tôi. Hủy sẽ dừng ghi hình cho tất cả mọi người.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first và $second cũng có mục này trong Bản ghi của tôi. Hủy sẽ dừng ghi hình cho tất cả mọi người.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count người dùng khác cũng có nội dung này trong Bản ghi của tôi. Việc hủy sẽ dừng ghi hình cho tất cả mọi người.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name cũng có mục này trong Bản ghi của tôi. Xóa sẽ gỡ mục này cho mọi người.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first và $second cũng có mục này trong Bản ghi của tôi. Xóa sẽ gỡ mục này cho mọi người.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count người dùng khác cũng có nội dung này trong Bản ghi của tôi. Việc xóa sẽ gỡ bỏ bản ghi cho tất cả mọi người.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Giữ';

  @override
  String get sharedCancelForEveryone => 'Hủy cho mọi người';

  @override
  String get sharedDeleteForEveryone => 'Xóa cho mọi người';

  @override
  String get sharedSeriesChange =>
      'Người dùng khác cũng ghi hình loạt chương trình này. Thay đổi sẽ áp dụng cho mọi người.';

  @override
  String get sharedKeepAsIs => 'Giữ nguyên';

  @override
  String get sharedChangeForEveryone => 'Thay đổi cho mọi người';

  @override
  String get showOriginalTitle => 'Hiển thị tên gốc';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Hiển thị tên gốc trên trang chi tiết khi khác với tên đã dịch';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Hiển thị tên gốc trên các mục trong thư viện khi khác với tên đã dịch';

  @override
  String get originalTitleModeOff => 'Tắt';

  @override
  String get originalTitleModeReplace => 'Hiển thị tên gốc';

  @override
  String get originalTitleModeSubtitle => 'Hiển thị ở dòng phụ';

  @override
  String get originalTitleModeParentheses => 'Hiển thị trong ngoặc đơn';

  @override
  String get readerLayoutSingle => 'Một trang';

  @override
  String get readerLayoutTwoPage => 'Hai trang';

  @override
  String get readerLayoutVertical => 'Dọc';

  @override
  String get readerRightToLeft => 'Từ phải sang trái (manga)';

  @override
  String get readerLeftToRight => 'Từ trái sang phải';

  @override
  String get readerThumbnails => 'Hình thu nhỏ';

  @override
  String get readerHighlight => 'Tô sáng';

  @override
  String get readerHighlightSaved => 'Đã lưu đoạn tô sáng';

  @override
  String get readerTextSelected => 'Đã chọn văn bản';

  @override
  String get readerSearchInDocument => 'Tìm kiếm trong tài liệu';

  @override
  String get readerContents => 'Nội dung';

  @override
  String get readerHighlights => 'Đoạn tô sáng';

  @override
  String get readerNoHighlights => 'Chưa có đoạn tô sáng nào';

  @override
  String get readerSettings => 'Cài đặt đọc';

  @override
  String get readerThemeOriginal => 'Nguyên bản';

  @override
  String get readerThemePaper => 'Giấy';

  @override
  String get readerThemeQuiet => 'Yên tĩnh';

  @override
  String get readerThemeCalm => 'Êm dịu';

  @override
  String get readerThemeNight => 'Đêm';

  @override
  String get readerFontSystem => 'Hệ thống';

  @override
  String get readerFontSerif => 'Có chân';

  @override
  String get readerFontSans => 'Không chân';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Căn đều hai bên';

  @override
  String get readerBold => 'In đậm';

  @override
  String get readerScroll => 'Cuộn';

  @override
  String get readerInvertColors => 'Đảo màu';

  @override
  String get readerMarkRead => 'Đánh dấu đã đọc';

  @override
  String get readerReload => 'Tải lại';

  @override
  String get readerFontBook => 'Sách';

  @override
  String get readerLinkFailed => 'Không thể mở liên kết này';

  @override
  String get readerFitPage => 'Vừa trang';

  @override
  String get readerFitWidth => 'Vừa chiều rộng';

  @override
  String get readerFitHeight => 'Vừa chiều cao';

  @override
  String get readerZoom => 'Phóng to';

  @override
  String get readerReadNextIssue => 'Đọc số tiếp theo';

  @override
  String get readerPdfWrongPassword => 'Mật khẩu đó không mở được tệp PDF này';

  @override
  String get shufflePickBadge => 'CHỌN GIÚP TÔI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Câu hỏi $current/$total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current/$total';
  }

  @override
  String get shufflePickYourAnswers => 'CÂU TRẢ LỜI CỦA BẠN';

  @override
  String get shufflePickChange => 'Thay đổi';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'CÂU HỎI $number';
  }

  @override
  String get shufflePickTypeTitle => 'Phim lẻ hay phim bộ?';

  @override
  String get shufflePickTypeSub => 'Chọn một loại, hoặc loại nào cũng được.';

  @override
  String get shufflePickMovie => 'Phim lẻ';

  @override
  String get shufflePickShow => 'Phim bộ';

  @override
  String get shufflePickEither => 'Tùy ý';

  @override
  String get shufflePickAnythingGoes => 'Phim nào cũng được';

  @override
  String get shufflePickMovieOrShow => 'Phim lẻ hoặc phim bộ';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString phim lẻ',
      one: '1 phim lẻ',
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
      other: '$countString phim bộ',
      one: '1 phim bộ',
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
      other: '$countString tựa phim',
      one: '1 tựa phim',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Chọn thư viện nào?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Chỉ hiển thị các thư viện có phim lẻ.';

  @override
  String get shufflePickLibrarySubShows =>
      'Chỉ hiển thị các thư viện có phim bộ.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Chỉ hiển thị các thư viện có phim lẻ hoặc phim bộ.';

  @override
  String get shufflePickAllLibraries => 'Tất cả thư viện';

  @override
  String get shufflePickGenreTitle => 'Bạn thích thể loại nào?';

  @override
  String get shufflePickGenreSub => 'Chọn một thể loại, hoặc bỏ qua.';

  @override
  String get shufflePickAnyGenre => 'Mọi thể loại';

  @override
  String get shufflePickTimeTitle => 'Bạn có bao nhiêu thời gian?';

  @override
  String get shufflePickTimeSub => 'Chỉ chọn phim có thời lượng phù hợp.';

  @override
  String get shufflePickTimeShort => 'Dưới 90 phút';

  @override
  String get shufflePickTimeShortHint => 'Xem nhanh gọn';

  @override
  String get shufflePickTimeNormal => 'Khoảng 2 giờ';

  @override
  String get shufflePickTimeNormalHint => 'Vừa một buổi xem phim';

  @override
  String get shufflePickTimeLong => 'Phim dài';

  @override
  String get shufflePickTimeLongHint => 'Càng dài càng thích';

  @override
  String get shufflePickDoesntMatter => 'Sao cũng được';

  @override
  String get shufflePickAnyLength => 'Thời lượng tùy ý';

  @override
  String get shufflePickSeenTitle => 'Đã xem chưa?';

  @override
  String get shufflePickSeenSub => 'Chọn phim mới hoặc xem lại phim yêu thích.';

  @override
  String get shufflePickSomethingNew => 'Phim mới';

  @override
  String get shufflePickSomethingNewHint => 'Chưa từng xem';

  @override
  String get shufflePickRewatch => 'Xem lại';

  @override
  String get shufflePickRewatchHint => 'Phim cũ yêu thích';

  @override
  String get shufflePickSeenOrNot => 'Đã xem hay chưa';

  @override
  String get shufflePickProgressTitle => 'Xem phim mới hay xem tiếp?';

  @override
  String get shufflePickProgressSub =>
      'Bắt đầu một phim bộ mới hoặc xem tiếp phim đang dở.';

  @override
  String get shufflePickStartNew => 'Bắt đầu phim mới';

  @override
  String get shufflePickStartNewHint => 'Các phim bộ bạn chưa xem';

  @override
  String get shufflePickKeepWatching => 'Xem tiếp';

  @override
  String get shufflePickKeepWatchingHint => 'Tiếp tục từ chỗ đang dở';

  @override
  String get shufflePickNewOrStarted => 'Mới hoặc đang xem';

  @override
  String get shufflePickSurprise => 'Gợi ý bất ngờ';

  @override
  String get shufflePickPicked => 'DÀNH CHO BẠN';

  @override
  String get shufflePickClosest => 'GẦN KHỚP NHẤT';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Không có nội dung nào khớp mọi tiêu chí nên gợi ý này đã bỏ qua các câu trả lời về $answers của bạn.',
      one:
          'Không có nội dung nào khớp mọi tiêu chí nên gợi ý này đã bỏ qua câu trả lời về $answers của bạn.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'đã xem hay chưa';

  @override
  String get shufflePickRelaxProgress => 'mới hoặc đang xem';

  @override
  String get shufflePickRelaxTime => 'thời lượng';

  @override
  String get shufflePickRelaxGenre => 'thể loại';

  @override
  String get shufflePickRelaxLibrary => 'thư viện';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first và $second';
  }

  @override
  String get shufflePickMoreInfo => 'Thông tin thêm';

  @override
  String get shufflePickNotThisOne => 'Chọn mục khác';

  @override
  String get shufflePickShuffleAgain => 'Chọn lại ngẫu nhiên';

  @override
  String get shufflePickStartOver => 'Bắt đầu lại';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Gợi ý $current/$totalString kết quả khớp',
      one: 'Gợi ý $current/1 kết quả khớp',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'CŨNG PHÙ HỢP';

  @override
  String get shufflePickInProgress => 'Đang xem';

  @override
  String get shufflePickNothing => 'Không có nội dung phù hợp';

  @override
  String get shufflePickLoadFailed => 'Không thể tải từ máy chủ.';

  @override
  String get subtitleSyncTitle => 'Đồng bộ với âm thanh';

  @override
  String get subtitleSyncAction => 'Đồng bộ';

  @override
  String get subtitleSyncReset => 'Đặt lại mốc thời gian';

  @override
  String get subtitleSyncOriginalTiming => 'Mốc thời gian gốc';

  @override
  String get subtitleSyncHint =>
      'Máy chủ sẽ phân tích âm thanh và điều chỉnh phụ đề cho khớp. Với video dài, quá trình này có thể mất vài phút.';

  @override
  String get subtitleSyncQueued => 'Đang chờ máy chủ';

  @override
  String get subtitleSyncAnalyzing => 'Đang phân tích âm thanh';

  @override
  String get subtitleSyncMatching => 'Đang căn chỉnh phụ đề';

  @override
  String get subtitleSyncAlreadySynced => 'Phụ đề đã khớp với âm thanh.';

  @override
  String get subtitleSyncNoMatch =>
      'Phụ đề này không khớp với âm thanh. Có thể đây là phụ đề của một bản phát hành khác.';

  @override
  String get subtitleSyncNoAudio =>
      'Máy chủ không thể đọc âm thanh của video này.';

  @override
  String get subtitleSyncUnavailable =>
      'Máy chủ hiện không thể đồng bộ phụ đề. Hãy thử lại sau.';

  @override
  String get subtitleSyncChanged =>
      'Phụ đề đã thay đổi trong lúc đồng bộ. Hãy thử lại.';

  @override
  String get subtitleSyncFailed => 'Không thể đồng bộ phụ đề.';

  @override
  String get subtitleSyncResetDone => 'Đã khôi phục mốc thời gian gốc.';

  @override
  String get subtitleSyncError =>
      'Không thể kết nối với tính năng đồng bộ phụ đề của máy chủ.';

  @override
  String get subtitleSyncForbidden => 'Tài khoản này không thể đồng bộ phụ đề.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Đã đồng bộ ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Máy chủ vẫn đang đồng bộ. Mốc thời gian mới sẽ hiển thị vào lần tải phụ đề tiếp theo.';

  @override
  String get favoriteMoviesRow => 'Phim lẻ yêu thích';

  @override
  String get favoriteSeriesRow => 'Phim bộ yêu thích';

  @override
  String get favoriteEpisodesRow => 'Tập phim yêu thích';

  @override
  String get favoritePeopleRow => 'Diễn viên & ê-kíp yêu thích';

  @override
  String get favoriteArtistsRow => 'Nghệ sĩ yêu thích';

  @override
  String get favoriteMusicVideosRow => 'Video âm nhạc yêu thích';

  @override
  String get favoriteAlbumsRow => 'Album yêu thích';

  @override
  String get favoriteSongsRow => 'Bài hát yêu thích';

  @override
  String get imdbListsTitle => 'Danh sách IMDb';

  @override
  String get imdbListsSubtitle => 'Sắp xếp các hàng bảng xếp hạng IMDb.';

  @override
  String get tmdbListsTitle => 'Danh sách TMDB';

  @override
  String get tmdbListsSubtitle => 'Sắp xếp các hàng bảng xếp hạng TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Cần cấu hình khóa API TMDB trong cài đặt Moonbase để sử dụng tính năng này.';

  @override
  String get seerrRowsTitle => 'Hàng Seerr';

  @override
  String get seerrRowsSubtitle => 'Cấu hình các hàng khám phá Seerr.';

  @override
  String get customRowsTitle => 'Hàng tùy chỉnh';

  @override
  String get customRowsSubtitle =>
      'NÂNG CAO: Cấu hình các hàng trang chủ tùy chỉnh từ nhiều nguồn khác nhau.';

  @override
  String get mediaTypeBadgesTitle => 'Huy hiệu loại nội dung';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Hiển thị nhãn PHIM LẺ / PHIM BỘ trên thẻ của các hàng trang chủ bên ngoài';

  @override
  String get refreshCustomRowsTitle => 'Làm mới hàng tùy chỉnh';

  @override
  String get refreshCustomRowsSubtitle =>
      'Buộc cập nhật toàn bộ bộ nhớ đệm của các hàng tùy chỉnh.';

  @override
  String get refreshCustomRowsProgressTitle => 'Đang làm mới hàng tùy chỉnh';

  @override
  String get refreshCustomRowsProgressBody =>
      'Đang làm mới các hàng tùy chỉnh và cập nhật bộ nhớ đệm...';

  @override
  String get refreshCustomRowsDone => 'Đã làm mới các hàng tùy chỉnh.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Không thể làm mới hàng tùy chỉnh: $detail';
  }

  @override
  String get rewatchRowTitle => 'Xem lại';

  @override
  String get displayRewatchRow => 'Hiển thị hàng xem lại';

  @override
  String get displayRewatchRowSubtitle =>
      'Hiển thị hàng Xem lại trong các mục Trang chủ.';

  @override
  String get rewatchSortDescription =>
      'Chọn cách sắp xếp cho các mục đã hoàn thành';

  @override
  String get rewatchSortRecentlyWatched => 'Đã xem gần đây';

  @override
  String get rewatchSortRandom => 'Ngẫu nhiên';

  @override
  String get rewatchIncludeMovies => 'Bao gồm phim lẻ';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Hiển thị phim lẻ đã xem trong hàng Xem lại';

  @override
  String get rewatchIncludeShows => 'Bao gồm phim bộ';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Hiển thị phim bộ đã xem trong hàng Xem lại';

  @override
  String get rewatchIncludeCollections => 'Bao gồm bộ sưu tập';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Hiển thị bộ sưu tập đã xem trong hàng Xem lại';

  @override
  String get homeRowKindCollections => 'Hàng bộ sưu tập';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Hàng bộ sưu tập từ $server';
  }

  @override
  String get homeRowKindGenres => 'Hàng thể loại';

  @override
  String get homeRowKindPlaylists => 'Hàng danh sách phát';

  @override
  String get homeRowKindAudio => 'Hàng âm thanh';

  @override
  String get stillWatchingPromptDescription =>
      'Hỏi tiếp tục xem sau X tập liên tiếp.';

  @override
  String get audioRedetectTitle => 'Phát hiện lại & áp dụng khuyến nghị';

  @override
  String get audioRedetectSubtitle =>
      'Chạy lại quá trình phát hiện âm thanh và đặt lại về cài đặt khuyến nghị.';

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
