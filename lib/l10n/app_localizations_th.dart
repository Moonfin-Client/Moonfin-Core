// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'ตอนเสริม';

  @override
  String get animeMarkerMixed => 'ผสม';

  @override
  String get animeMarkerAnimeCanon => 'เนื้อเรื่องอนิเมะ';

  @override
  String get animeMarkerMangaCanon => 'เนื้อเรื่องมังงะ';

  @override
  String get animeMarkerSubbed => 'คำบรรยาย';

  @override
  String get animeMarkerDubbed => 'เสียงพากย์';

  @override
  String get animeMarkerSubbedAndDubbed => 'คำบรรยาย/เสียงพากย์';

  @override
  String get animeMarkerSubbedShort => 'ซับ';

  @override
  String get animeMarkerDubbedShort => 'พากย์';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'ซับ/พากย์';

  @override
  String get animeMarkerPending => 'รอดำเนินการ';

  @override
  String get animeMarkerRecap => 'ตอนสรุป';

  @override
  String get interfaceLanguage => 'ภาษาของอินเทอร์เฟซ';

  @override
  String get systemLanguageDefault => 'ค่าเริ่มต้นของระบบ';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get signingIn => 'กำลังเข้าสู่ระบบ...';

  @override
  String get empty => 'ว่างเปล่า';

  @override
  String connectingToServer(String serverName) {
    return 'กำลังเชื่อมต่อกับ $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get username => 'ชื่อผู้ใช้';

  @override
  String get email => 'อีเมล';

  @override
  String get quickConnectInstruction =>
      'ป้อนรหัสนี้บนแดชบอร์ดเว็บเซิร์ฟเวอร์ของคุณ:';

  @override
  String get quickConnectScanHint =>
      'หรือสแกนด้วยโทรศัพท์ที่เข้าสู่ระบบเซิร์ฟเวอร์ของคุณอยู่';

  @override
  String get quickConnectTapOrScanHint =>
      'แตะเพื่ออนุมัติในเบราว์เซอร์ หรือสแกนด้วยอุปกรณ์อื่น';

  @override
  String get timesUpTitle => 'หมดเวลาใช้งาน';

  @override
  String get timesUpMessage => 'บัญชีนี้ไม่พร้อมใช้งานในขณะนี้.';

  @override
  String timesUpMessageNamed(String name) {
    return 'บัญชีของ $name ไม่สามารถใช้งานได้ในขณะนี้.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'กลับมาใช้ได้ในอีก $minutes นาที',
      one: 'กลับมาใช้ได้ในอีก 1 นาที',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'คุณจะใช้งานได้อีกครั้งวันนี้ เวลา $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'คุณจะใช้งานได้อีกครั้งพรุ่งนี้ เวลา $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'คุณจะใช้งานได้อีกครั้งใน $day เวลา $time.';
  }

  @override
  String get waitingForAuthorization => 'กำลังรอการอนุญาต...';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get serverUnavailable => 'เซิร์ฟเวอร์ไม่พร้อมใช้งาน';

  @override
  String get loginFailed => 'การเข้าสู่ระบบล้มเหลว';

  @override
  String get loginForbidden =>
      'บัญชีนี้ไม่สามารถเข้าสู่ระบบได้ในขณะนี้ อาจอยู่นอกเวลาที่อนุญาต ถูกล็อก หรือถูกปิดใช้งาน ลองอีกครั้งภายหลังหรือติดต่อผู้ดูแลระบบ.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ใช้งานไม่ได้: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ใช้งานไม่ได้ ($status): $detail';
  }

  @override
  String get whosWatching => 'ใครกำลังดูอยู่?';

  @override
  String get signedInOnThisDevice => 'เข้าสู่ระบบอยู่บนอุปกรณ์นี้';

  @override
  String get pinRequired => 'ต้องใช้ PIN';

  @override
  String get passwordRequired => 'ต้องใช้รหัสผ่าน';

  @override
  String continueAsUser(String name) {
    return 'ดำเนินการต่อในชื่อ $name';
  }

  @override
  String switchToUser(String name) {
    return 'สลับเป็น $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'เข้าสู่ระบบในชื่อ $user บน $server';
  }

  @override
  String get accountActive => 'คล่องแคล่ว';

  @override
  String get profilePictureChange => 'เปลี่ยนรูปภาพ';

  @override
  String get profilePictureRemove => 'ลบรูปภาพ';

  @override
  String get profilePictureEditHint => 'เปลี่ยนรูปโปรไฟล์';

  @override
  String profilePictureUnsupported(String server) {
    return 'ไม่สามารถใช้รูปภาพนี้เป็นรูปโปรไฟล์บน $server ได้';
  }

  @override
  String get profilePictureFailed => 'ไม่สามารถอัปเดตรูปโปรไฟล์ได้';

  @override
  String get avatarPickerTitle => 'เลือกอวาตาร์';

  @override
  String get avatarPickerSubtitle =>
      'รูปนี้จะใช้เป็นรูปโปรไฟล์ของคุณบนเซิร์ฟเวอร์นี้.';

  @override
  String get avatarPickerPeople => 'ประชากร';

  @override
  String get avatarPickerAnimals => 'สัตว์';

  @override
  String get avatarPickerUse => 'ใช้อวาตาร์นี้';

  @override
  String get avatarPickerUpdated => 'อัปเดตรูปโปรไฟล์แล้ว';

  @override
  String get avatarPickerUploadPhoto => 'อัปโหลดรูปภาพ';

  @override
  String get avatarPickerNow => 'ตอนนี้';

  @override
  String get avatarPickerNew => 'ใหม่';

  @override
  String get avatarPickerYourPicture => 'รูปปัจจุบันของคุณ';

  @override
  String get avatarPickerKeepCurrent => 'ใช้รูปปัจจุบันต่อไป';

  @override
  String get addUser => 'เพิ่มผู้ใช้';

  @override
  String get selectServer => 'เลือกเซิร์ฟเวอร์';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin เวอร์ชั่น $version';
  }

  @override
  String get savedServers => 'เซิร์ฟเวอร์ที่บันทึกไว้';

  @override
  String get discoveredServers => 'เซิร์ฟเวอร์ที่ค้นพบ';

  @override
  String get noneFound => 'ไม่พบเลย';

  @override
  String get unableToConnectToServer => 'ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้';

  @override
  String get addServer => 'เพิ่มเซิร์ฟเวอร์';

  @override
  String get embyConnect => 'Emby เชื่อมต่อ';

  @override
  String get removeServer => 'ลบเซิร์ฟเวอร์';

  @override
  String removeServerConfirmation(String serverName) {
    return 'ลบ \"$serverName\" ออกจากเซิร์ฟเวอร์ของคุณหรือไม่';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get remove => 'นำออก';

  @override
  String get connectToServer => 'เชื่อมต่อกับเซิร์ฟเวอร์';

  @override
  String get serverAddress => 'ที่อยู่เซิร์ฟเวอร์';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'เชื่อมต่อ';

  @override
  String get secureStorageUnavailable =>
      'พื้นที่เก็บข้อมูลที่ปลอดภัยไม่พร้อมใช้งาน';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ไม่สามารถเข้าถึงพวงกุญแจระบบของคุณได้ การเข้าสู่ระบบสามารถดำเนินการต่อได้ แต่พื้นที่เก็บข้อมูลโทเค็นที่ปลอดภัยอาจไม่พร้อมใช้งานจนกว่าจะปลดล็อคพวงกุญแจ';

  @override
  String get ok => 'ตกลง';

  @override
  String get settingsAppearanceTheme => 'ธีมแอป';

  @override
  String get detailScreenStyle => 'สไตล์หน้ารายละเอียด';

  @override
  String get detailScreenStyleSubtitle =>
      'คลาสสิกคือเลย์เอาต์ Moonfin ดั้งเดิมที่จัดกึ่งกลาง โมเดิร์นคือเลย์เอาต์แนวภาพยนตร์ที่ปรับตามขนาดหน้าจอ';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'ใช้สำหรับเพลง หนังสือ และเพลย์ลิสต์เมื่อเปิดใช้เลย์เอาต์ของ $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'คลาสสิก';

  @override
  String get detailScreenStyleModern => 'โมเดิร์น';

  @override
  String get detailScreenStyleSpotlight => 'สปอตไลต์';

  @override
  String get spotlightMoreActions => 'การทำงานเพิ่มเติม';

  @override
  String get spotlightCastCrewStudios => 'นักแสดง ทีมงาน และสตูดิโอ';

  @override
  String get spotlightChaptersExtras => 'บทและเนื้อหาพิเศษ';

  @override
  String get spotlightFileDetails => 'รายละเอียดไฟล์';

  @override
  String get spotlightSimilarRecommendations =>
      'เรื่องที่คล้ายกันและรายการแนะนำ';

  @override
  String get spotlightSeasonsEpisodes => 'ซีซันและตอน';

  @override
  String get spotlightMoreEpisodes => 'ตอนเพิ่มเติม';

  @override
  String get spotlightFilmography => 'รายชื่อผลงาน';

  @override
  String get spotlightCollectionsCard => 'คอลเลกชัน';

  @override
  String get spotlightPlaylistOrder => 'ลำดับเพลย์ลิสต์';

  @override
  String get spotlightMoviesAndShows => 'ภาพยนตร์และซีรีส์';

  @override
  String get spotlightSimilarSeerr => 'คล้ายกัน (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'รายการแนะนำ (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
      one: '1 คน',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้อมูล $count รายการ',
      one: 'ข้อมูล 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แท็ก',
      one: '1 แท็ก',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สตูดิโอ',
      one: '1 สตูดิโอ',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บท',
      one: '1 บท',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เนื้อหาพิเศษ $count รายการ',
      one: 'เนื้อหาพิเศษ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ซีซัน',
      one: '1 ซีซัน',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตอน',
      one: '1 ตอน',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ภาพยนตร์ $count เรื่อง',
      one: 'ภาพยนตร์ 1 เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ซีรีส์ $count เรื่อง',
      one: 'ซีรีส์ 1 เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แทร็ก',
      one: '1 แทร็ก',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count อัลบั้ม',
      one: '1 อัลบั้ม',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอลเลกชัน',
      one: '1 คอลเลกชัน',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เรื่อง',
      one: '1 เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'มินิมอล';

  @override
  String get detailScreenStyleStage => 'สเตจ';

  @override
  String get detailScreenStylePremiere => 'รอบปฐมทัศน์';

  @override
  String get detailScreenStyleQuickLook => 'ดูแบบรวดเร็ว';

  @override
  String get detailScreenStyleFrost => 'กระจกฝ้า';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'เปิดหน้าเต็ม';

  @override
  String get quickLookBackToClose => 'กดย้อนกลับเพื่อปิด';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played จาก $total';
  }

  @override
  String get expandedTabs => 'แท็บแบบขยาย';

  @override
  String get expandedTabsSubtitle =>
      'แสดงเนื้อหาของแท็บโดยอัตโนมัติขณะเลื่อนดูแท็บ ปิดเพื่อเปิดและปิดแต่ละแท็บด้วยตนเอง';

  @override
  String get showTechnicalDetails => 'แสดงรายละเอียดทางเทคนิคหรือไม่?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'แสดงข้อมูลตัวแปลงสัญญาณ ความละเอียด และสตรีมในสรุปแบนเนอร์';

  @override
  String get detailShowFullDate => 'แสดงวันที่แบบเต็ม';

  @override
  String get detailShowFullDateSubtitle =>
      'แสดงวันที่เปิดตัวหรือวันออกอากาศแบบเต็มแทนการแสดงเฉพาะปีบนหน้ารายละเอียด';

  @override
  String get recommendationSystem => 'ระบบแนะนำ';

  @override
  String get recommendationSystemSubtitle =>
      'ใช้อัลกอริทึม Moonfin แนะนำ ที่ทำงานกับคลังสื่อในเครื่อง หรือใช้ค่าความคล้ายคลึงออนไลน์ของ TMDb หมายเหตุ: การแนะนำแบบออนไลน์ต้องเชื่อมต่อกับ Seerr';

  @override
  String get recommendationSystemMoonfin => 'Moonfin แนะนำ';

  @override
  String get recommendationSystemJellyfin => 'แนะนำจากเซิร์ฟเวอร์';

  @override
  String get recommendationSystemTmdb => 'ความคล้ายคลึงจาก TMDb';

  @override
  String get recommendationSystemHybrid => 'ผสมผสาน';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'จำกัดตามเรตผู้ปกครองหรือไม่?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'จำกัดคำแนะนำของ Moonfin แนะนำ ตามเรตผู้ปกครองของสื่อเป้าหมาย';

  @override
  String get interfaceStyle => 'สไตล์อินเทอร์เฟซ';

  @override
  String get interfaceStyleSubtitle =>
      'อัตโนมัติจะปรับตามอุปกรณ์ของคุณ เลือก Apple หรือ Material เพื่อกำหนดรูปลักษณ์เอง';

  @override
  String get appIcon => 'ไอคอนแอป';

  @override
  String get appIconClassic => 'คลาสสิก';

  @override
  String get appIconDeepSea => 'ทะเลลึก';

  @override
  String get appIconPearl => 'ไข่มุก';

  @override
  String get appIconAurora => 'ออโรรา';

  @override
  String get appIconDusk => 'พลบค่ำ';

  @override
  String get appIconEmber => 'ถ่านเรืองแสง';

  @override
  String get appIconLagoon => 'ลากูน';

  @override
  String get appIconGilded => 'ทองอร่าม';

  @override
  String get appIconNeon => 'นีออน';

  @override
  String get appIconGraphite => 'กราไฟต์';

  @override
  String get appIconBlossom => 'กลีบดอกไม้';

  @override
  String get appIconStarlight => 'แสงดาว';

  @override
  String get appIconAndroidCloses =>
      'Moonfin จะปิดตัวลงเพื่อเปลี่ยนไอคอน จากนั้นเปิดแอปอีกครั้งผ่านไอคอนใหม่.';

  @override
  String get interfaceStyleAutomatic => 'อัตโนมัติ';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'เลย์เอาต์อินเทอร์เฟซ';

  @override
  String get interfaceLayoutSubtitle =>
      'กำหนดเลย์เอาต์เองหากตรวจพบเลย์เอาต์ของอุปกรณ์นี้ไม่ถูกต้อง รีสตาร์ต Moonfin เพื่อให้การเปลี่ยนแปลงมีผล.';

  @override
  String get interfaceLayoutAutomatic => 'อัตโนมัติ';

  @override
  String get interfaceLayoutTv => 'ทีวี';

  @override
  String get interfaceLayoutDesktop => 'เดสก์ท็อป';

  @override
  String get interfaceLayoutPhone => 'โทรศัพท์';

  @override
  String get glassQuality => 'คุณภาพกระจก';

  @override
  String get oledMode => 'โหมด OLED';

  @override
  String get oledModeSubtitle =>
      'ให้สีดำสนิทและภาพอาร์ตเวิร์กสีสันอิ่มสวยขึ้น เหมาะที่สุดสำหรับหน้าจอ OLED.';

  @override
  String get oledModeSubtle => 'เล็กน้อย';

  @override
  String get oledModeVivid => 'สดใส';

  @override
  String get glassQualitySubtitle =>
      'อัตโนมัติจะเลือกเอฟเฟกต์กระจกที่ดีที่สุดสำหรับอุปกรณ์นี้ เต็มรูปแบบจะบังคับใช้การเบลอจริง ส่วนลดทอนจะใช้กระจกแบบเบาที่ช่วยประหยัดพลังงาน GPU';

  @override
  String get glassQualityAuto => 'อัตโนมัติ';

  @override
  String get glassQualityFull => 'เต็มรูปแบบ';

  @override
  String get glassQualityReduced => 'ลดทอน';

  @override
  String get performanceMode => 'ประสิทธิภาพ';

  @override
  String get performanceModeSubtitle =>
      'โหมดอัตโนมัติจะประเมินอุปกรณ์นี้และลดการใช้งานในอุปกรณ์ที่มีหน่วยความจำน้อย โดยเก็บภาพในหน่วยความจำน้อยลงและแสดงตัวอย่างเป็นภาพนิ่ง จะมีผลเต็มที่เมื่อเปิดแอปครั้งถัดไป.';

  @override
  String get performanceModeAuto => 'อัตโนมัติ';

  @override
  String get performanceModeStandard => 'มาตรฐาน';

  @override
  String get performanceModeReduced => 'ลดทอน';

  @override
  String get rendererMode => 'ตัวเรนเดอร์';

  @override
  String get rendererModeSubtitle =>
      'โหมดอัตโนมัติจะใช้ Impeller บนอุปกรณ์ที่กราฟิกรองรับได้อย่างลื่นไหล และใช้ Skia บนอุปกรณ์อื่น เลือก Skia หากภาพเคลื่อนไหวหรือวิดีโอดูผิดปกติ จะมีผลเมื่อเปิดแอปครั้งถัดไป.';

  @override
  String get rendererModeAuto => 'อัตโนมัติ';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'ปิดอยู่เนื่องจากประสิทธิภาพของอุปกรณ์นี้ตั้งไว้เป็นแบบลดลง';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'สลับระหว่าง Moonfin และ Neon Pulse โดยไม่ต้องรีสตาร์ทแอป';

  @override
  String get customThemeTitle => 'ธีมกำหนดเอง';

  @override
  String get customThemeSubtitle =>
      'ธีมกำหนดเองจะเปลี่ยนองค์ประกอบภาพทั่วทั้ง Moonfin เลือกหนึ่งตัวเลือกให้เข้ากับสไตล์ของคุณ';

  @override
  String get keyboardStyle => 'รูปแบบแป้นพิมพ์';

  @override
  String get keyboardStyleDescription =>
      'ของระบบจะใช้แป้นพิมพ์ของทีวีคุณเอง คลาสสิกคือแป้นพิมพ์ดั้งเดิมของ Moonfin กระจกเป็นแผงกระจกฝ้าที่มีปุ่มขนาดใหญ่ขึ้น ติดขอบล่างจะวางเต็มด้านล่างของหน้าจอและแสดงสิ่งที่พิมพ์เหนือปุ่ม.';

  @override
  String get keyboardStyleNative => 'ของระบบ';

  @override
  String get keyboardStyleClassic => 'คลาสสิก';

  @override
  String get keyboardStyleGlass => 'กระจก';

  @override
  String get keyboardStyleDocked => 'ติดขอบล่าง';

  @override
  String get keyboardSpace => 'เว้นวรรค';

  @override
  String get keyboardHoldForAccents => 'กดค้างเพื่อเลือกอักษรเสริม';

  @override
  String get keyboardClose => 'ปิด';

  @override
  String get controller => 'คอนโทรลเลอร์';

  @override
  String get gamepadNavigation => 'การนำทางด้วยเกมแพด';

  @override
  String get gamepadNavigationDescription =>
      'ให้คอนโทรลเลอร์ที่เชื่อมต่ออยู่เลื่อนโฟกัสและเลือกรายการได้';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'ปัจจุบัน Moonfin ดูสิ พวกคุณทุกคนต้องหลงรัก';

  @override
  String get themeNeonPulse => 'นีออนพัลส์';

  @override
  String get themeNeonPulseSubtitle =>
      'สไตล์ซินธ์เวฟพร้อมเรืองแสงสีม่วงแดง ข้อความสีฟ้า และคอนทราสต์ของโครเมียมที่เข้มกว่า';

  @override
  String get themeGlass => 'กระจก';

  @override
  String get themeGlassSubtitle =>
      'สไตล์กระจกเหลว พร้อมพื้นหลังไล่เฉดที่ค่อยๆ เคลื่อน พื้นผิวฝ้า และสีเน้นฟ้าแบบ Apple';

  @override
  String get theme8BitHero => 'ฮีโร่ 8-bit';

  @override
  String get theme8BitHeroSubtitle =>
      'สไตล์พิกเซลอาร์ตย้อนยุค พร้อมชุดสีหนา ขอบทึบเป็นบล็อก เงาตกกระทบคมชัด และฟอนต์พิกเซล';

  @override
  String get embyConnectSignInSubtitle =>
      'ลงชื่อเข้าใช้ด้วยบัญชี Emby เชื่อมต่อของคุณ';

  @override
  String get emailOrUsername => 'อีเมลหรือชื่อผู้ใช้';

  @override
  String get selectAServer => 'เลือกเซิร์ฟเวอร์';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get noLinkedServers =>
      'ไม่มีเซิร์ฟเวอร์ที่เชื่อมโยงกับบัญชี Emby Connect นี้';

  @override
  String get invalidEmbyConnectCredentials =>
      'Emby เชื่อมต่อข้อมูลรับรองไม่ถูกต้อง';

  @override
  String get invalidEmbyConnectLogin =>
      'Emby เชื่อมต่อชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get embyConnectExchangeNotSupported =>
      'เซิร์ฟเวอร์ไม่รองรับการแลกเปลี่ยน Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'เครือข่ายเกิดข้อผิดพลาดขณะติดต่อ Emby Connect หรือเซิร์ฟเวอร์ที่เลือก';

  @override
  String get signInWithPlex => 'เข้าสู่ระบบด้วย Plex';

  @override
  String get plexLinkInstructions =>
      'ไปที่ plex.tv/link บนอุปกรณ์ใดก็ได้ แล้วกรอกรหัสนี้';

  @override
  String get plexOpenLink => 'เปิด plex.tv/link';

  @override
  String get plexWaitingForApproval => 'กำลังรอคุณอนุมัติรหัส...';

  @override
  String get plexSignInWithPassword => 'เข้าสู่ระบบด้วยรหัสผ่าน';

  @override
  String get plexVerificationCode => 'รหัสยืนยัน';

  @override
  String get plexNoServers => 'ไม่พบเซิร์ฟเวอร์ Plex ในบัญชีนี้';

  @override
  String get loadingLinkedServers => 'กำลังโหลดเซิร์ฟเวอร์ที่เชื่อมโยง...';

  @override
  String get connectingToServerEllipsis => 'กำลังเชื่อมต่อกับเซิร์ฟเวอร์...';

  @override
  String get noReachableAddress => 'ไม่มีที่อยู่ที่สามารถติดต่อได้';

  @override
  String get invalidServerExchangeResponse =>
      'การตอบสนองไม่ถูกต้องจากจุดสิ้นสุดการแลกเปลี่ยนเซิร์ฟเวอร์';

  @override
  String unableToConnectTo(String target) {
    return 'ไม่สามารถเชื่อมต่อกับ $target';
  }

  @override
  String get exitApp => 'ออกจาก Moonfin?';

  @override
  String get exitAppConfirmation => 'คุณแน่ใจหรือไม่ว่าต้องการออก';

  @override
  String get exit => 'ออก';

  @override
  String get gameMenu => 'เมนู';

  @override
  String get gamePaused => 'หยุดชั่วคราว';

  @override
  String get gameSaveState => 'บันทึกสถานะ';

  @override
  String get games => 'เกม';

  @override
  String get gameLoadState => 'โหลดสถานะ';

  @override
  String get gameFastForward => 'เดินหน้าเร็ว';

  @override
  String get gameOrientation => 'การวางแนวหน้าจอเกม';

  @override
  String get gameOrientationSubtitle => 'การวางแนวหน้าจอขณะเล่นเกม';

  @override
  String get landscape => 'แนวนอน';

  @override
  String get portrait => 'แนวตั้ง';

  @override
  String get gameEmulatorSettings => 'การตั้งค่าอีมูเลเตอร์';

  @override
  String get gameNoCoreOptions => 'คอร์นี้ไม่มีตัวเลือกที่ปรับได้';

  @override
  String get gameHoldToOpenMenu => 'กดค้างเพื่อเปิดเมนู';

  @override
  String get gameKeepPlaying => 'เล่นต่อ';

  @override
  String get gameSaveAndExit => 'บันทึกและออก';

  @override
  String get gameExitGame => 'ออกจากเกม';

  @override
  String get gameSavingBeforeExit => 'กำลังบันทึก…';

  @override
  String get gameSaveFailedStillPlaying =>
      'ไม่สามารถบันทึกสถานะได้ ยังคงอยู่ในเกม.';

  @override
  String get gamePlaybackUnsupported => 'อุปกรณ์นี้ยังไม่รองรับการเล่นเกม';

  @override
  String get noHomeRowsLoaded => 'ไม่สามารถโหลดแถวบ้านได้';

  @override
  String get noHomeRowsHint => 'ลองรีเฟรชหรือลดส่วนของบ้านที่ใช้งานอยู่';

  @override
  String get retryHomeRows => 'ลองแถวบ้านอีกครั้ง';

  @override
  String get guide => 'แนะนำ';

  @override
  String get recordings => 'รายการบันทึก';

  @override
  String get schedule => 'กำหนดการ';

  @override
  String get series => 'ซีรีส์';

  @override
  String get noItemsFound => 'ไม่พบรายการ';

  @override
  String get home => 'หน้าแรก';

  @override
  String get browseAll => 'เรียกดูทั้งหมด';

  @override
  String get genres => 'ประเภท';

  @override
  String get collectionPlaceholder => 'รายการคอลเลกชันจะปรากฏที่นี่';

  @override
  String get browseByLetter => 'เรียกดูตามตัวอักษร';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'การเรียกดูตามตัวอักษรจะปรากฏที่นี่';

  @override
  String get suggestions => 'ข้อเสนอแนะ';

  @override
  String get suggestionsPlaceholder => 'รายการแนะนำจะปรากฏที่นี่';

  @override
  String get failedToLoadLibraries => 'ไม่สามารถโหลดไลบรารี';

  @override
  String get noLibrariesFound => 'ไม่พบห้องสมุด';

  @override
  String get library => 'ไลบรารี';

  @override
  String get displaySettings => 'การตั้งค่าการแสดงผล';

  @override
  String get allGenres => 'ทุกประเภท';

  @override
  String get noGenresFound => 'ไม่พบประเภท';

  @override
  String failedToLoadFolderError(String error) {
    return 'ไม่สามารถโหลดโฟลเดอร์: $error';
  }

  @override
  String get thisFolderIsEmpty => 'โฟลเดอร์นี้ว่างเปล่า';

  @override
  String itemCountLabel(int count) {
    return '$count รายการ';
  }

  @override
  String get failedToLoadFavorites => 'โหลดรายการโปรดไม่สำเร็จ';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get noFavoritesYet => 'ยังไม่มีรายการโปรด';

  @override
  String get favorites => 'รายการโปรด';

  @override
  String totalCountItems(int count) {
    return '$count รายการ';
  }

  @override
  String get continuing => 'อย่างต่อเนื่อง';

  @override
  String get ended => 'สิ้นสุดแล้ว';

  @override
  String get seriesStatusUnreleased => 'ยังไม่ออกอากาศ';

  @override
  String get sortAndFilter => 'จัดเรียงและกรอง';

  @override
  String get type => 'พิมพ์';

  @override
  String get sortBy => 'เรียงตาม';

  @override
  String get display => 'แสดง';

  @override
  String get imageType => 'ประเภทรูปภาพ';

  @override
  String get posterSize => 'ขนาดโปสเตอร์';

  @override
  String get small => 'เล็ก';

  @override
  String get medium => 'ปานกลาง';

  @override
  String get large => 'ใหญ่';

  @override
  String get extraLarge => 'ใหญ่พิเศษ';

  @override
  String get uiScaleGrandparents => 'สำหรับผู้สูงอายุ';

  @override
  String get uiScaleGreatGrandparents => 'คุณทวด';

  @override
  String get scrollDirection => 'ทิศทางการเลื่อน';

  @override
  String get scrollDirectionVertical => 'แนวตั้ง';

  @override
  String get scrollDirectionHorizontal => 'แนวนอน';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ประเภท';
  }

  @override
  String get views => 'จำนวนการดู';

  @override
  String get albums => 'อัลบั้ม';

  @override
  String get albumArtists => 'ศิลปินอัลบั้ม';

  @override
  String get artists => 'ศิลปิน';

  @override
  String get bookmarks => 'บุ๊กมาร์ก';

  @override
  String get noSavedBookmarks => 'ยังไม่มีบุ๊กมาร์กที่บันทึกไว้สำหรับเรื่องนี้';

  @override
  String get openBook => 'เปิดหนังสือ';

  @override
  String get chapter => 'บท';

  @override
  String get page => 'หน้าหนังสือ';

  @override
  String get bookmark => 'บุ๊กมาร์ก';

  @override
  String get justNow => 'แค่ตอนนี้';

  @override
  String minutesAgo(int count) {
    return '${count}m ที่แล้ว';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ที่แล้ว';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ที่แล้ว';
  }

  @override
  String get discoverySubjects => 'วิชาค้นพบ';

  @override
  String get apply => 'นำไปใช้';

  @override
  String get openLink => 'เปิดลิงก์';

  @override
  String get scanWithYourPhone => 'สแกนด้วยโทรศัพท์ของคุณ';

  @override
  String get audiobookGenres => 'ประเภทหนังสือเสียง';

  @override
  String get scrollLeft => 'เลื่อนไปทางซ้าย';

  @override
  String get scrollRight => 'เลื่อนไปทางขวา';

  @override
  String get scrollToTop => 'เลื่อนขึ้นด้านบนสุด';

  @override
  String get couldNotLoadGenre => 'ไม่สามารถโหลดประเภทนี้ได้ในขณะนี้';

  @override
  String get continueReading => 'อ่านต่อ';

  @override
  String get savedHighlights => 'ไฮไลท์ที่บันทึกไว้';

  @override
  String get continueListening => 'ฟังต่อ';

  @override
  String get listen => 'ฟัง';

  @override
  String get resume => 'อ่านต่อ';

  @override
  String get failedToLoadLibrary => 'โหลดไลบรารี่ไม่สำเร็จ';

  @override
  String get popularNow => 'ยอดนิยมตอนนี้';

  @override
  String get savedForLater => 'บันทึกไว้สำหรับภายหลัง';

  @override
  String get topListens => 'ฟังยอดนิยม';

  @override
  String get unreadDiscoveries => 'การค้นพบที่ยังไม่ได้อ่าน';

  @override
  String get pickUpAgain => 'หยิบขึ้นมาอีกครั้ง';

  @override
  String get bookHighlightsDescription =>
      'หนังสือของคุณที่มีไฮไลท์ รายการโปรด หรือความคืบหน้าในการอ่าน';

  @override
  String get handPickedFromLibrary => 'คัดสรรจากห้องสมุดของคุณ';

  @override
  String get handPickedFromListeningQueue => 'เลือกด้วยมือจากคิวการฟังของคุณ';

  @override
  String get booksWithHighlights =>
      'หนังสือที่มีไฮไลท์ รายการโปรด หรือความคืบหน้าในการอ่าน';

  @override
  String get jumpBackNarration =>
      'กระโดดกลับไปสู่การบรรยายโดยไม่ต้องค้นหาตำแหน่งของคุณ';

  @override
  String get unreadBooksReady =>
      'หนังสือที่ยังไม่ได้อ่านพร้อมสำหรับชั่วโมงที่เงียบสงบถัดไป';

  @override
  String get quickAccessFavorites =>
      'เข้าถึงหนังสือที่คุณกลับมาอ่านได้อย่างรวดเร็ว';

  @override
  String get searchAudiobooks => 'ค้นหาหนังสือเสียง';

  @override
  String get searchYourLibrary => 'ค้นหาห้องสมุดของคุณ';

  @override
  String get pickUpStory => 'หยิบเรื่องราวที่คุณทิ้งไว้';

  @override
  String get savedPlacesChapters => 'สถานที่ที่บันทึกไว้และบทที่ยังไม่เสร็จ';

  @override
  String authorsCount(int count) {
    return '$count ผู้เขียน';
  }

  @override
  String genresCount(int count) {
    return '$count แนว';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% เสร็จสมบูรณ์';
  }

  @override
  String get readyWhenYouAre => 'พร้อมเมื่อคุณพร้อม';

  @override
  String get details => 'รายละเอียด';

  @override
  String get listeningRoom => 'ห้องฟัง';

  @override
  String get bookmarksAndProgress => 'บุ๊กมาร์กและความคืบหน้า';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count ชื่อที่จัดเรียงเพื่อการเรียกดูก่อนการอ่าน';
  }

  @override
  String get titles => 'เรื่อง';

  @override
  String get allTitles => 'ชื่อเรื่องทั้งหมด';

  @override
  String get authors => 'ผู้เขียน';

  @override
  String get browseByAuthor => 'เรียกดูตามผู้แต่ง';

  @override
  String get browseByGenre => 'เรียกดูตามประเภท';

  @override
  String get discover => 'ค้นพบ';

  @override
  String get noBookmarkedItems => 'ยังไม่มีรายการที่บุ๊กมาร์กไว้';

  @override
  String get nothingMatchesSection =>
      'ยังไม่มีอะไรที่ตรงกับส่วนนี้ ลองใช้แท็บอื่นหรือกลับมาใหม่หลังจากการซิงค์ไลบรารีเสร็จสิ้น';

  @override
  String get audiobooks => 'หนังสือเสียง';

  @override
  String noLabelFound(String label) {
    return 'ไม่พบ $label';
  }

  @override
  String get folder => 'โฟลเดอร์';

  @override
  String get filters => 'ตัวกรอง';

  @override
  String get readingStatus => 'สถานะการอ่าน';

  @override
  String get playedStatus => 'สถานะการเล่น';

  @override
  String get readStatus => 'อ่าน';

  @override
  String get watched => 'ดูแล้ว';

  @override
  String get unread => 'ยังไม่ได้อ่าน';

  @override
  String get unwatched => 'ยังไม่ได้ดู';

  @override
  String get seriesStatus => 'สถานะซีรีส์';

  @override
  String get allLibraries => 'ห้องสมุดทั้งหมด';

  @override
  String get books => 'หนังสือ';

  @override
  String get latestBooks => 'หนังสือล่าสุด';

  @override
  String get latestAudiobooks => 'หนังสือเสียงล่าสุด';

  @override
  String get latestComics => 'คอมิกล่าสุด';

  @override
  String get comics => 'คอมิก';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เล่ม',
      one: '1 เล่ม',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'หนังสือ';

  @override
  String get bookFormatAudiobook => 'หนังสือเสียง';

  @override
  String get bookFormatComic => 'คอมิก';

  @override
  String get noBooksFound => 'ไม่พบหนังสือสำหรับผู้แต่งคนนี้';

  @override
  String get noBooksFoundDescription =>
      'คลังสื่อนี้ยังไม่มีหนังสือ หนังสือเสียง หรือการ์ตูน.';

  @override
  String bookPercentRead(int percent) {
    return 'อ่านแล้ว $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'เหลือ $time';
  }

  @override
  String get bookHeroRead => 'อ่าน';

  @override
  String get bookHeroListen => 'ฟัง';

  @override
  String get author => 'ผู้เขียน';

  @override
  String get unknownAuthor => 'ผู้เขียนที่ไม่รู้จัก';

  @override
  String get uncategorized => 'ไม่มีหมวดหมู่';

  @override
  String get overview => 'ภาพรวม';

  @override
  String get noLibrivoxDescription =>
      'ยังไม่มีคำอธิบายโดย LibriVox สำหรับชื่อเรื่องนี้';

  @override
  String get readers => 'ผู้อ่าน';

  @override
  String get openLinks => 'เปิดลิงค์';

  @override
  String get librivoxPage => 'LibriVox เพจ';

  @override
  String get internetArchive => 'คลังอินเทอร์เน็ต';

  @override
  String get rssFeed => 'ฟีด RSS';

  @override
  String get downloadZip => 'ดาวน์โหลด Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count ส่วน';
  }

  @override
  String firstPublished(int year) {
    return 'เผยแพร่ครั้งแรก $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'ยังไม่มีภาพรวมจาก Open Library สำหรับชื่อนี้';

  @override
  String get subjects => 'วิชา';

  @override
  String get all => 'ทั้งหมด';

  @override
  String booksCount(int count) {
    return '$count หนังสือ';
  }

  @override
  String get couldNotLoadSubject => 'ไม่สามารถโหลดหัวข้อนี้ได้ในขณะนี้';

  @override
  String get audiobookDetails => 'รายละเอียดหนังสือเสียง';

  @override
  String authorsCountTitle(int count) {
    return '$count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'หนังสือเสียง $count เล่ม',
      one: 'หนังสือเสียง 1 เล่ม',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'รายการเพลง';

  @override
  String get itemListPlaceholder => 'รายการสินค้าจะปรากฏที่นี่';

  @override
  String get failedToLoad => 'โหลดไม่สำเร็จ';

  @override
  String get delete => 'ลบ';

  @override
  String get save => 'บันทึก';

  @override
  String get moreLikeThis => 'เช่นนี้มากขึ้น';

  @override
  String get castAndCrew => 'นักแสดงและทีมงาน';

  @override
  String get collection => 'ของสะสม';

  @override
  String get episodes => 'ตอน';

  @override
  String get nextUp => 'ถัดไปขึ้นมา';

  @override
  String get seasons => 'ซีซั่น';

  @override
  String get chapters => 'บท';

  @override
  String get features => 'คุณสมบัติ';

  @override
  String get movies => 'ภาพยนตร์';

  @override
  String get musicVideos => 'มิวสิควิดีโอ';

  @override
  String get other => 'อื่น';

  @override
  String get discography => 'รายชื่อจานเสียง';

  @override
  String get similarArtists => 'ศิลปินที่คล้ายกัน';

  @override
  String get tableOfContents => 'สารบัญ';

  @override
  String get tracklist => 'รายการเพลง';

  @override
  String discNumber(int number) {
    return 'ดิสก์ $number';
  }

  @override
  String get biography => 'ชีวประวัติ';

  @override
  String get authorDetails => 'รายละเอียดผู้แต่ง';

  @override
  String get noOverviewAvailable => 'ยังไม่มีภาพรวมสำหรับชื่อเรื่องนี้';

  @override
  String get noBiographyAvailable => 'ไม่มีชีวประวัติของผู้เขียนคนนี้';

  @override
  String get unableToLoadAuthorDetails =>
      'ไม่สามารถโหลดรายละเอียดผู้เขียนได้ในขณะนี้';

  @override
  String published(int year) {
    return 'เผยแพร่แล้ว $year';
  }

  @override
  String get publicationDateUnknown => 'ไม่ทราบวันที่ตีพิมพ์';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ซีซัน',
      one: '1 ซีซัน',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'สิ้นสุดที่ $time';
  }

  @override
  String get items => 'รายการ';

  @override
  String get extras => 'ส่วนเสริม';

  @override
  String get additionalParts => 'ส่วนเพิ่มเติม';

  @override
  String get behindTheScenes => 'เบื้องหลังการถ่ายทำ';

  @override
  String get deletedScenes => 'ฉากที่ถูกตัดออก';

  @override
  String get featurettes => 'สารคดีสั้น';

  @override
  String get interviews => 'บทสัมภาษณ์';

  @override
  String get scenes => 'ฉาก';

  @override
  String get shorts => 'หนังสั้น';

  @override
  String get trailers => 'ตัวอย่าง';

  @override
  String timeRemaining(String time) {
    return 'เหลืออีก $time';
  }

  @override
  String endsIn(String time) {
    return 'จบใน $time';
  }

  @override
  String get view => 'ดู';

  @override
  String get resumeReading => 'อ่านต่อ';

  @override
  String get read => 'อ่าน';

  @override
  String resumeFrom(String position) {
    return 'ดำเนินการต่อจาก $position';
  }

  @override
  String get play => 'เล่น';

  @override
  String get startOver => 'เริ่มต้นใหม่';

  @override
  String get restart => 'รีสตาร์ท';

  @override
  String get readOffline => 'อ่านแบบออฟไลน์';

  @override
  String get playOffline => 'เล่นแบบออฟไลน์';

  @override
  String get audio => 'เสียง';

  @override
  String get subtitles => 'คำบรรยาย';

  @override
  String get version => 'เวอร์ชัน';

  @override
  String get cast => 'แคสต์';

  @override
  String get castMembers => 'แคสต์';

  @override
  String get trailer => 'ตัวอย่าง';

  @override
  String get finished => 'ที่เสร็จเรียบร้อย';

  @override
  String get favorited => 'รายการโปรด';

  @override
  String get favorite => 'ที่ชื่นชอบ';

  @override
  String get playlist => 'เพลย์ลิสต์';

  @override
  String get downloaded => 'ดาวน์โหลดแล้ว';

  @override
  String get finalizingDownload => 'กำลังดำเนินการขั้นสุดท้าย…';

  @override
  String get queuedDownload => 'อยู่ในคิว';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รอในคิวอีก $count รายการ',
      one: 'รอในคิวอีก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'ดาวน์โหลดทั้งหมด';

  @override
  String get download => 'ดาวน์โหลด';

  @override
  String get deleteDownloaded => 'ลบการดาวน์โหลดแล้ว';

  @override
  String get goToSeries => 'ไปที่ซีรีส์';

  @override
  String get goToAlbum => 'ไปที่อัลบั้ม';

  @override
  String get goToArtist => 'ไปที่ศิลปิน';

  @override
  String get goToAlbumOrArtist => 'ไปที่อัลบั้มหรือศิลปิน';

  @override
  String get editMetadata => 'แก้ไขข้อมูลเมตา';

  @override
  String get less => 'น้อย';

  @override
  String get more => 'มากกว่า';

  @override
  String get deleteItem => 'ลบรายการ';

  @override
  String get deletePlaylist => 'ลบเพลย์ลิสต์';

  @override
  String get deletePlaylistMessage => 'ลบเพลย์ลิสต์นี้ออกจากเซิร์ฟเวอร์หรือไม่';

  @override
  String get deleteItemMessage => 'ลบรายการนี้ออกจากเซิร์ฟเวอร์หรือไม่';

  @override
  String get failedToDeletePlaylist => 'ไม่สามารถลบเพลย์ลิสต์';

  @override
  String get failedToDeleteItem => 'ลบรายการไม่สำเร็จ';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'ลบไม่สำเร็จ เนื่องจากเกิดข้อผิดพลาด: $error';
  }

  @override
  String get renamePlaylist => 'เปลี่ยนชื่อเพลย์ลิสต์';

  @override
  String get playlistName => 'ชื่อเพลย์ลิสต์';

  @override
  String get deleteDownloadedAlbum => 'ลบอัลบั้มที่ดาวน์โหลด';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'ลบแทร็กที่ดาวน์โหลดสำหรับ \"$title\" หรือไม่';
  }

  @override
  String get downloadedTracksDeleted => 'เพลงที่ดาวน์โหลดถูกลบแล้ว';

  @override
  String get downloadedTracksDeleteFailed =>
      'ไม่สามารถลบแทร็กที่ดาวน์โหลดบางแทร็กได้';

  @override
  String get noTracksLoaded => 'ไม่มีการโหลดแทร็ก';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'ไม่ได้โหลด $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'กำลังดาวน์โหลด $title ($count รายการ)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ \"$name\" ออกจากเซิร์ฟเวอร์ การดำเนินการนี้ไม่สามารถยกเลิกได้';
  }

  @override
  String get itemDeleted => 'ลบรายการแล้ว';

  @override
  String get noPlayableTrailerFound => 'ไม่พบตัวอย่างที่สามารถเล่นได้';

  @override
  String unsupportedBookFormat(String extension) {
    return 'รูปแบบหนังสือที่ไม่รองรับ: .$extension';
  }

  @override
  String get audioTrack => 'แทร็กเสียง';

  @override
  String get noOtherAudioTracks => 'ไม่มีแทร็กเสียงอื่น';

  @override
  String get subtitleTrack => 'แทร็กคำบรรยาย';

  @override
  String get none => 'ไม่มี';

  @override
  String get downloadSubtitlesLabel => 'ดาวน์โหลดคำบรรยาย...';

  @override
  String get searchOpenSubtitlesPlugin => 'ค้นหาโดยใช้ปลั๊กอิน OpenSubtitles';

  @override
  String get downloadSubtitles => 'ดาวน์โหลดคำบรรยาย';

  @override
  String get searchingSubtitles => 'กำลังค้นหาคำบรรยาย…';

  @override
  String get fetchingSubtitles => 'กำลังโหลดคำบรรยาย';

  @override
  String get downloadingSubtitle => 'กำลังดาวน์โหลดคำบรรยาย…';

  @override
  String get selectedSubtitleInvalid => 'คำบรรยายที่เลือกไม่ถูกต้อง';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'ดาวน์โหลดและเลือกคำบรรยายแล้ว: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'ดาวน์โหลดคำบรรยายแล้ว อาจต้องใช้เวลาสักครู่จึงจะปรากฏในขณะที่ Jellyfin รีเฟรชรายการ';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'ไม่พบคำบรรยายระยะไกลสำหรับ $language';
  }

  @override
  String get selectVersion => 'เลือกเวอร์ชัน';

  @override
  String versionNumber(int number) {
    return 'เวอร์ชัน $number';
  }

  @override
  String get downloadAllQuality => 'ดาวน์โหลดทั้งหมด — คุณภาพ';

  @override
  String get downloadQuality => 'คุณภาพการดาวน์โหลด';

  @override
  String get downloadQualityHigh => 'สูง';

  @override
  String get downloadQualityMedium => 'ปานกลาง';

  @override
  String get downloadQualityLow => 'ต่ำ';

  @override
  String get downloadQualityMobile => 'มือถือ';

  @override
  String get originalFileNoReencoding => 'ไฟล์ต้นฉบับไม่มีการเข้ารหัสซ้ำ';

  @override
  String get originalFilesNoReencoding => 'ไฟล์ต้นฉบับไม่มีการเข้ารหัสซ้ำ';

  @override
  String get noEpisodesLoaded => 'ไม่มีตอนโหลด';

  @override
  String get downloadScopeTitle => 'เลือกรายการที่ต้องการดาวน์โหลด';

  @override
  String get downloadAllEpisodes => 'ทุกตอน';

  @override
  String get downloadUnwatchedEpisodes => 'ตอนที่ยังไม่ได้ดูทั้งหมด';

  @override
  String get downloadAllMovies => 'ภาพยนตร์ทั้งหมด';

  @override
  String get downloadUnwatchedMovies => 'ภาพยนตร์ที่ยังไม่ได้ดูทั้งหมด';

  @override
  String get downloadAllItems => 'ทุกรายการ';

  @override
  String get downloadUnwatchedItems => 'รายการที่ยังไม่ได้ดูทั้งหมด';

  @override
  String get downloadScopeLoading => 'กำลังโหลดรายการ...';

  @override
  String get downloadScopeLoadFailed =>
      'ไม่สามารถโหลดรายการที่ต้องการดาวน์โหลดได้';

  @override
  String downloadEstimateTotal(String size) {
    return 'รวม ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received จาก $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'รวม $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'ไม่ทราบขนาด $count รายการ';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'กำลังดาวน์โหลด $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'ลบไฟล์ที่ดาวน์โหลด';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'ลบไฟล์ในเครื่องสำหรับ $typeLabel?\n\nนี่จะเป็นการเพิ่มพื้นที่เก็บข้อมูล คุณสามารถดาวน์โหลดใหม่ได้ในภายหลัง';
  }

  @override
  String get downloadedFilesDeleted => 'ไฟล์ที่ดาวน์โหลดถูกลบ';

  @override
  String get failedToDeleteFiles => 'ไม่สามารถลบไฟล์ได้';

  @override
  String get deleteFiles => 'ลบไฟล์';

  @override
  String get director => 'ผู้อำนวยการ';

  @override
  String get starring => 'นำแสดงโดย';

  @override
  String get directors => 'ผู้กำกับ';

  @override
  String get writer => 'ผู้เขียนบท';

  @override
  String get writers => 'ผู้เขียนบท';

  @override
  String get episodeDirector => 'ผู้กำกับตอน';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (ผู้กำกับตอน)';
  }

  @override
  String get episodeWriter => 'ผู้เขียนบทตอน';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (ผู้เขียนบทตอน)';
  }

  @override
  String get guestStar => 'นักแสดงรับเชิญ';

  @override
  String guestStarWithRole(String role) {
    return '$role (นักแสดงรับเชิญ)';
  }

  @override
  String get studio => 'สตูดิโอ';

  @override
  String studioMoreCount(int count) {
    return '+$count เพิ่มเติม';
  }

  @override
  String totalEpisodes(int count) {
    return '$count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'ตอน $number';
  }

  @override
  String chapterNumber(int number) {
    return 'บทที่ $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แทร็ก',
      one: '1 แทร็ก',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บท',
      one: '1 บท',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'เกิด $date';
  }

  @override
  String died(String date) {
    return 'เสียชีวิต $date';
  }

  @override
  String age(int age) {
    return 'อายุ $age';
  }

  @override
  String get showLess => 'แสดงน้อยลง';

  @override
  String get readMore => 'อ่านเพิ่มเติม';

  @override
  String get shuffle => 'สุ่มเล่น';

  @override
  String get shuffleAll => 'สุ่มเล่นทั้งหมด';

  @override
  String get shuffleAllMusic => 'สุ่มเล่นเพลงทั้งหมด';

  @override
  String get carSignInPrompt => 'ลงชื่อเข้าใช้ Moonfin บนโทรศัพท์ของคุณ';

  @override
  String get carServerUnreachable => 'เชื่อมต่อเซิร์ฟเวอร์ของคุณไม่ได้';

  @override
  String get carListenNow => 'ฟังตอนนี้';

  @override
  String get carRecentlyPlayed => 'เล่นล่าสุด';

  @override
  String get carInstantMix => 'มิกซ์ทันใจ';

  @override
  String downloadsCount(int count) {
    return '$count ดาวน์โหลด';
  }

  @override
  String get perfectMatch => 'คู่ที่สมบูรณ์แบบ';

  @override
  String get aiTranslated => 'แปลด้วย AI';

  @override
  String get machineTranslated => 'แปลด้วยเครื่อง';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'โมโน';

  @override
  String get stereo => 'สเตอริโอ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'คำบรรยายระยะไกล $action ต้องการสิทธิ์การจัดการคำบรรยาย Jellyfin สำหรับผู้ใช้รายนี้';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'ไม่พบรายการนี้บนเซิร์ฟเวอร์สำหรับคำบรรยายระยะไกล $action';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'คำบรรยายระยะไกล $action ล้มเหลว: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'คำบรรยายระยะไกล $action ล้มเหลว (HTTP $status)';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'ล้มเหลวในการ $action คำบรรยายระยะไกล';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'ตอนที่ดาวน์โหลดทั้งหมดสำหรับ \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'ตอนที่ดาวน์โหลดทั้งหมดในซีซั่นนี้';

  @override
  String get stillWatching => 'ยังดูอยู่เหรอ?';

  @override
  String get unableToLoadTrailerStream => 'ไม่สามารถโหลดสตรีมตัวอย่างได้';

  @override
  String get trailerTimedOut => 'ตัวอย่างหมดเวลาขณะโหลด';

  @override
  String get playbackFailedForTrailer => 'การเล่นล้มเหลวสำหรับตัวอย่างนี้';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'การแคสต์ไม่พร้อมใช้งานระหว่างการเล่นแบบออฟไลน์';

  @override
  String castActionFailed(String label, String error) {
    return 'การดำเนินการ $label ล้มเหลว: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'ไม่สามารถตั้งค่าปริมาณการแคสต์: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label การควบคุม';
  }

  @override
  String get deviceVolume => 'ระดับเสียงของอุปกรณ์';

  @override
  String get unavailable => 'ไม่พร้อมใช้งาน';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get syncPosition => 'ซิงค์ตำแหน่ง';

  @override
  String stopCast(String label) {
    return 'หยุด $label';
  }

  @override
  String get playerQueue => 'คิวการเล่น';

  @override
  String get playerPreviousQueueItem => 'รายการก่อนหน้าในคิว';

  @override
  String get playerNextQueueItem => 'รายการถัดไปในคิว';

  @override
  String get queueIsEmpty => 'คิวว่าง';

  @override
  String trackNumber(int number) {
    return 'ติดตาม $number';
  }

  @override
  String get remotePlayback => 'การเล่นระยะไกล';

  @override
  String get castingToGoogleCast => 'กำลังส่งไปที่ Google Cast';

  @override
  String get castingViaAirPlay => 'กำลังส่งผ่าน AirPlay';

  @override
  String get castingViaDlna => 'กำลังส่งผ่าน DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds วินาที';
  }

  @override
  String get longPressToUnlock => 'กดค้างเพื่อปลดล็อค';

  @override
  String get off => 'ปิด';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'อัตโนมัติ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ความล่าช้าของเสียง';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'คำบรรยายล่าช้า';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get unknown => 'ไม่ทราบ';

  @override
  String get unknownSize => 'ไม่ทราบขนาด';

  @override
  String get unknownCodec => 'ไม่ทราบโคเดก';

  @override
  String get playbackInformation => 'ข้อมูลการเล่น';

  @override
  String get showMpvStats => 'แสดงสถิติ mpv (Shift+I)';

  @override
  String get hideMpvStats => 'ซ่อนสถิติ mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'แสดงสถิติการเล่น';

  @override
  String get hidePlaybackStats => 'ซ่อนสถิติการเล่น';

  @override
  String get playbackStatsNetworkActivity => 'การใช้งานเครือข่าย';

  @override
  String get playbackStatsBufferHealth => 'สถานะบัฟเฟอร์';

  @override
  String get playbackStatsBufferMemory => 'หน่วยความจำบัฟเฟอร์';

  @override
  String get playbackStatsRebuffers => 'บัฟเฟอร์ซ้ำ';

  @override
  String get keyboardShortcutsTitle => 'แป้นพิมพ์ลัด';

  @override
  String get keyboardShortcutsSubtitle =>
      'ปุ่มลัดสำหรับแอป เครื่องเล่นวิดีโอ และโปรแกรมอ่าน';

  @override
  String get keyboardShortcutsPlayerHint =>
      'กด ? หรือ F1 ขณะเล่นวิดีโอเพื่อดูรายการนี้โดยไม่ต้องออกจากเครื่องเล่น.';

  @override
  String get keyboardShortcutsSectionApp => 'ทุกที่';

  @override
  String get keyboardShortcutsSectionAppScope => 'บนหน้าจอใดก็ได้';

  @override
  String get keyboardShortcutsSectionPlayer => 'เครื่องเล่นวิดีโอ';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'ขณะเปิดวิดีโออยู่ ไม่ว่าจะกำลังเล่นหรือหยุดชั่วคราว';

  @override
  String get keyboardShortcutsSectionReader => 'โปรแกรมอ่านหนังสือและการ์ตูน';

  @override
  String get keyboardShortcutsSectionReaderScope => 'ขณะอ่านหนังสือหรือการ์ตูน';

  @override
  String get keyNameArrowKeys => 'ปุ่มลูกศร';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'แบ็คสเปซ';

  @override
  String get keyNameDelete => 'ลบ';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'หน้าแรก';

  @override
  String get keyNameEnd => 'สิ้นสุด';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'ลูกกลิ้งเมาส์';

  @override
  String get shortcutMoveFocus => 'เลื่อนระหว่างรายการ';

  @override
  String get shortcutActivate => 'เปิดรายการที่เลือก';

  @override
  String get shortcutGoBack => 'ย้อนกลับ';

  @override
  String get shortcutToggleFullscreen => 'เปิดหรือปิดเต็มหน้าจอ';

  @override
  String get shortcutQuit => 'ออกจาก Moonfin';

  @override
  String get shortcutPlayPause => 'เล่นหรือหยุดชั่วคราว';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'แสดงปุ่มควบคุม หรือเล่น/หยุดชั่วคราวหากแสดงอยู่';

  @override
  String get shortcutSeekBack => 'กรอกลับ (กดค้างเพื่อข้ามไกลขึ้น)';

  @override
  String get shortcutSeekForward => 'กรอไปข้างหน้า (กดค้างเพื่อข้ามไกลขึ้น)';

  @override
  String get shortcutVolumeUp => 'เพิ่มเสียง';

  @override
  String get shortcutVolumeDown => 'ลดเสียง';

  @override
  String get shortcutMute => 'ปิดหรือเปิดเสียง';

  @override
  String get shortcutToggleSubtitles => 'เปิดหรือปิดคำบรรยาย';

  @override
  String get shortcutSlower => 'ลดความเร็ว';

  @override
  String get shortcutFaster => 'เพิ่มความเร็ว';

  @override
  String get shortcutPlaybackInfo => 'แสดงข้อมูลการเล่น';

  @override
  String get shortcutMpvStats => 'เปิดหรือปิดสถิติ mpv';

  @override
  String get shortcutRecropBlackBars => 'ตัดขอบดำใหม่';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'ออกจากเต็มหน้าจอ หรือหยุดเล่นหากไม่ได้เต็มหน้าจอ';

  @override
  String get shortcutHideControls => 'ซ่อนปุ่มควบคุม';

  @override
  String get shortcutStopPlayback => 'หยุดเล่น';

  @override
  String get shortcutNextItem => 'รายการถัดไป';

  @override
  String get shortcutPreviousItem => 'รายการก่อนหน้า';

  @override
  String get shortcutSkipSegment => 'ข้ามอินโทรหรือเครดิตเมื่อปุ่มปรากฏ';

  @override
  String get shortcutShowShortcuts => 'แสดงรายการนี้';

  @override
  String get shortcutNextPage => 'หน้าถัดไป';

  @override
  String get shortcutPreviousPage => 'หน้าก่อนหน้า';

  @override
  String get shortcutScrollPage => 'เลื่อนหน้า (อีบุ๊ก)';

  @override
  String get shortcutFirstPage => 'หน้าแรก หรือต้นบท';

  @override
  String get shortcutLastPage => 'หน้าสุดท้าย หรือท้ายบท';

  @override
  String get shortcutZoom => 'ซูมเข้าหรือออก (การ์ตูน)';

  @override
  String get shortcutResetZoom => 'รีเซ็ตการซูม (การ์ตูน)';

  @override
  String get playback => 'การเล่น';

  @override
  String get playMethod => 'วิธีการเล่น';

  @override
  String get directPlay => 'เล่นโดยตรง';

  @override
  String get directStream => 'สตรีมโดยตรง';

  @override
  String get transcoding => 'การแปลงรหัส';

  @override
  String get transcodeReasons => 'เหตุผลในการแปลงรหัส';

  @override
  String get player => 'ตัวเล่น';

  @override
  String get container => 'คอนเทนเนอร์';

  @override
  String get bitrate => 'บิตเรต';

  @override
  String get video => 'วีดีโอ';

  @override
  String get resolution => 'ปณิธาน';

  @override
  String get hdr => 'เอชดีอาร์';

  @override
  String get videoRenderer => 'ตัวแสดงผลวิดีโอ';

  @override
  String get videoRendererDescription =>
      'หน้าต่างระบบให้ภาพเคลื่อนไหวลื่นไหลที่สุดและส่งสัญญาณ HDR ไปยังจอแสดงผลโดยไม่ปรับแต่ง ลองเปลี่ยนเป็นตัวเลือกอื่นหากวิดีโอแสดงผลผิดปกติ.';

  @override
  String get videoRendererNativeWindow => 'หน้าต่างระบบ (แนะนำ)';

  @override
  String get videoRendererNativeHdrOnly => 'หน้าต่างระบบสำหรับ HDR เท่านั้น';

  @override
  String get videoRendererInApp => 'ในแอป (แบบเดิม)';

  @override
  String get track => 'แทร็ก';

  @override
  String get channels => 'ช่อง';

  @override
  String get format => 'รูปแบบ';

  @override
  String get external => 'ภายนอก';

  @override
  String get embedded => 'ฝังตัว';

  @override
  String castSessionError(String protocol) {
    return '$protocol ข้อผิดพลาดของเซสชัน';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'ไม่สามารถโหลดรายละเอียดหนังสือ: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'การเรนเดอร์ EPUB ในแอปยังไม่พร้อมใช้งานบนแพลตฟอร์มนี้';

  @override
  String get bookReadingUnavailableTitle => 'อ่านหนังสือบน Apple TV ไม่ได้';

  @override
  String get bookReadingUnavailableMessage =>
      'เปิดอ่านผ่าน Moonfin บนโทรศัพท์ แท็บเล็ต หรือคอมพิวเตอร์ ส่วนหนังสือเสียงยังเล่นได้ที่นี่.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'รูปแบบนี้ (.$extension) ยังไม่สามารถแสดงผลในแอปได้';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'การแสดงผลเอกสารแบบฝังไม่พร้อมใช้งานบนแพลตฟอร์มนี้';

  @override
  String get couldNotOpenExternalViewer => 'ไม่สามารถเปิดโปรแกรมดูภายนอกได้';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ไม่สามารถเปิดโปรแกรมอ่านในแอป: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'บันทึกบุ๊คมาร์คไว้ที่ $label แล้ว';
  }

  @override
  String bookmarkAdded(String label) {
    return 'เพิ่มบุ๊คมาร์คแล้ว: $label';
  }

  @override
  String get noBookmarksYet =>
      'ยังไม่มีบุ๊กมาร์ก\nแตะไอคอนบุ๊กมาร์กขณะอ่านเพื่อบันทึกตำแหน่งของคุณ';

  @override
  String get noTableOfContentsAvailable => 'ไม่มีสารบัญ';

  @override
  String pageLabel(int number) {
    return 'เพจ $number';
  }

  @override
  String get position => 'ตำแหน่ง';

  @override
  String get bookReader => 'เครื่องอ่านหนังสือ';

  @override
  String formatExtension(String extension) {
    return 'รูปแบบ: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% อ่านแล้ว';
  }

  @override
  String get updating => 'กำลังอัปเดต...';

  @override
  String get markUnread => 'ทำเครื่องหมายว่ายังไม่ได้อ่าน';

  @override
  String get markAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get reloadReader => 'โหลดโปรแกรมอ่านซ้ำ';

  @override
  String get noPagesFound => 'ไม่พบหน้า';

  @override
  String get failedToDecodePageImage => 'ไม่สามารถถอดรหัสรูปภาพหน้าได้';

  @override
  String resetZoom(String zoom) {
    return 'รีเซ็ตการซูม (${zoom}x)';
  }

  @override
  String get singlePage => 'หน้าเดียว';

  @override
  String get twoPageSpread => 'การแพร่กระจายสองหน้า';

  @override
  String get addBookmark => 'เพิ่มบุ๊กมาร์ก';

  @override
  String get bookmarksEllipsis => 'บุ๊กมาร์ก...';

  @override
  String get markedAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get markedAsUnread => 'ทำเครื่องหมายว่ายังไม่ได้อ่าน';

  @override
  String failedToUpdateReadState(String error) {
    return 'ไม่สามารถอัปเดตสถานะการอ่าน: $error';
  }

  @override
  String get themeSystem => 'หัวเรื่อง : ระบบ';

  @override
  String get themeLight => 'ธีม: แสง';

  @override
  String get themeDark => 'ธีม: มืด';

  @override
  String get themeSepia => 'ธีม:ซีเปีย';

  @override
  String get invertColorsFixedLayout => 'สลับสี (เค้าโครงคงที่)';

  @override
  String get invertColorsPdf => 'กลับสี (PDF)';

  @override
  String get preparingInAppReader => 'กำลังเตรียมโปรแกรมอ่านในแอป...';

  @override
  String get pdfDataNotAvailable => 'ไม่มีข้อมูล PDF';

  @override
  String get readerFallbackModeActive => 'โหมดสำรองของผู้อ่านทำงานอยู่';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'แพลตฟอร์มนี้ไม่สามารถโฮสต์กลไกจัดการเอกสารแบบฝังสำหรับไฟล์ $extension';
  }

  @override
  String get reloadReaderPlatformHint =>
      'ใช้ Reload Reader หลังจากสลับไปยังเป้าหมายแพลตฟอร์มที่รองรับ (Android, iOS, macOS)';

  @override
  String get openExternally => 'เปิดภายนอก';

  @override
  String get noEpubChaptersFound => 'ไม่พบบทของ EPUB';

  @override
  String get readerNotReady => 'นักอ่านไม่พร้อม';

  @override
  String get seriesRecordings => 'การบันทึกซีรีส์';

  @override
  String get now => 'ตอนนี้';

  @override
  String get sports => 'กีฬา';

  @override
  String get news => 'ข่าว';

  @override
  String get kids => 'เด็กๆ';

  @override
  String get premiere => 'รอบปฐมทัศน์';

  @override
  String get guideRepeatBadge => 'ทำซ้ำ';

  @override
  String get guideTimeline => 'คู่มือไทม์ไลน์';

  @override
  String failedToLoadGuide(String error) {
    return 'ไม่สามารถโหลดคำแนะนำ: $error';
  }

  @override
  String get noChannelsFound => 'ไม่พบช่อง';

  @override
  String get noProgramData => 'ไม่มีข้อมูลรายการ';

  @override
  String get liveBadge => 'สด';

  @override
  String get liveTvJumpToLive => 'ไปที่รายการสด';

  @override
  String guideNextProgram(String time, String title) {
    return 'ถัดไป: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'เหลือ $minutes นาที';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'เหลือ $hours ชม.';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'เหลือ $hours ชม. $minutes นาที';
  }

  @override
  String get movie => 'ภาพยนตร์';

  @override
  String get removedFromFavoriteChannels => 'ลบออกจากช่องโปรดแล้ว';

  @override
  String get addedToFavoriteChannels => 'เพิ่มไปยังช่องโปรดแล้ว';

  @override
  String get failedToUpdateFavoriteChannel => 'ไม่สามารถอัปเดตช่องโปรดได้';

  @override
  String get unfavoriteChannel => 'ช่องที่ไม่ชื่นชอบ';

  @override
  String get favoriteChannel => 'ช่องโปรด';

  @override
  String get record => 'บันทึกรายการ';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'การบันทึกซีรีส์ครั้งถัดไป: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'ตั้งเวลาบันทึกซีรีส์ไว้แล้ว แต่ผังรายการยังไม่มีตอนที่กำลังจะออกอากาศ';

  @override
  String get seriesRecordingSkipsShowing =>
      'การบันทึกซีรีส์จะข้ามรอบออกอากาศนี้';

  @override
  String get seriesRecordingEpisodesQuestion => 'ต้องการบันทึกตอนไหนบ้าง?';

  @override
  String get seriesRecordingAllEpisodes => 'ทุกตอน';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'ทุกรอบออกอากาศ รวมถึงรอบฉายซ้ำ';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'ตอนที่ยังไม่ได้บันทึก';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'ข้ามตอนที่มีอยู่ในคลังสื่อแล้ว และบันทึกแต่ละตอนเพียงครั้งเดียว';

  @override
  String get seriesRecordingNewEpisodesOnly => 'เฉพาะตอนใหม่';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'เฉพาะรอบออกอากาศแรก ไม่มีรอบฉายซ้ำ';

  @override
  String get seriesRecordingSettings => 'การตั้งค่าซีรีส์';

  @override
  String get seriesRecordingUpdated => 'อัปเดตการบันทึกซีรีส์แล้ว';

  @override
  String get failedToUpdateSeriesRecording =>
      'ไม่สามารถอัปเดตการบันทึกซีรีส์ได้';

  @override
  String get recordCurrentEpisode => 'บันทึกตอนนี้';

  @override
  String get recordCurrentProgram => 'บันทึกรายการนี้';

  @override
  String get cancelCurrentRecording => 'ยกเลิกการบันทึกนี้';

  @override
  String get cancelRecordingAction => 'ยกเลิกการบันทึก';

  @override
  String get programSetToRecord => 'โปรแกรมตั้งค่าให้บันทึก';

  @override
  String get recordingCancelled => 'ยกเลิกการบันทึกแล้ว';

  @override
  String get unableToCreateRecording => 'ไม่สามารถสร้างการบันทึกได้';

  @override
  String get recordSeries => 'บันทึกซีรีส์';

  @override
  String get seriesSetToRecord => 'ตั้งให้บันทึกซีรีส์แล้ว';

  @override
  String get seriesRecordingCancelled => 'ยกเลิกการบันทึกซีรีส์แล้ว';

  @override
  String get unableToCreateSeriesRecording =>
      'ไม่สามารถสร้างการบันทึกซีรีส์ได้';

  @override
  String get watch => 'รับชม';

  @override
  String get watchChannelLive => 'ดูช่องนี้แบบสด';

  @override
  String get liveTvWatchFromStart => 'ดูตั้งแต่ต้น';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'กำลังบันทึกรายการนี้อยู่ คุณสามารถรับชมตั้งแต่ต้นได้.';

  @override
  String get close => 'ปิด';

  @override
  String failedToPlayChannel(String name) {
    return 'ไม่สามารถเล่น $name';
  }

  @override
  String get playbackStreamLost => 'การเล่นหยุดลงและไม่สามารถกู้คืนได้.';

  @override
  String get playbackVideoUnsupported =>
      'อุปกรณ์นี้ไม่รองรับรูปแบบวิดีโอนี้ ลองใช้ตัวเล่นภายนอก.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'กำลังเชื่อมต่อใหม่… ($attempt จาก $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'กำลังปรับจอแสดงผลให้ตรงกับ $fps fps…';
  }

  @override
  String get playerLoadingStream => 'กำลังโหลดสตรีม...';

  @override
  String get playerStoppingPrevious => 'กำลังหยุดการเล่นก่อนหน้า...';

  @override
  String get playerRestoringPosition => 'กำลังกลับไปยังตำแหน่งเดิม...';

  @override
  String get failedToLoadRecordings => 'โหลดการบันทึกไม่สำเร็จ';

  @override
  String get scheduledInNext24Hours => 'กำหนดไว้ใน 24 ชั่วโมงข้างหน้า';

  @override
  String get recentRecordings => 'บันทึกล่าสุด';

  @override
  String get tvSeries => 'ละครโทรทัศน์';

  @override
  String get failedToLoadSchedule => 'โหลดกำหนดการไม่สำเร็จ';

  @override
  String get noScheduledRecordings => 'ไม่มีการบันทึกตามกำหนดเวลา';

  @override
  String get cancelRecording => 'ยกเลิกการบันทึกใช่ไหม';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'ยกเลิกการบันทึกที่กำหนดไว้ของ \"$name\" หรือไม่';
  }

  @override
  String get no => 'ไม่';

  @override
  String get yesCancel => 'ใช่ ยกเลิก';

  @override
  String get failedToCancelRecording => 'ยกเลิกการบันทึกไม่สำเร็จ';

  @override
  String get failedToLoadSeriesRecordings => 'โหลดการบันทึกซีรีส์ไม่สำเร็จ';

  @override
  String get noSeriesRecordings => 'ไม่มีการบันทึกซีรีส์';

  @override
  String get cancelSeriesRecording => 'ยกเลิกการบันทึกซีรีส์';

  @override
  String get cancelSeriesRecordingQuestion => 'ยกเลิกการบันทึกซีรีส์ใช่ไหม';

  @override
  String stopRecordingName(String name) {
    return 'หยุดบันทึก \"$name\" หรือไม่';
  }

  @override
  String get failedToCancelSeriesRecording => 'ยกเลิกการบันทึกซีรีส์ไม่สำเร็จ';

  @override
  String get searchThisLibrary => 'ค้นหาห้องสมุดนี้...';

  @override
  String get searchEllipsis => 'ค้นหา...';

  @override
  String noResultsForQuery(String query) {
    return 'ไม่มีผลลัพธ์สำหรับ \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'การค้นหาล้มเหลว: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'ยังค้นหาใน $sources อยู่';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'ประเภทบัญชี Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'ท้องถิ่น';

  @override
  String get savedMedia => 'สื่อที่บันทึกไว้';

  @override
  String get tvShows => 'รายการทีวี';

  @override
  String get music => 'ดนตรี';

  @override
  String get musicAlbums => 'อัลบั้มเพลง';

  @override
  String get noMediaInFilter => 'ไม่มีสื่อในตัวกรองนี้';

  @override
  String get noDownloadedMediaYet => 'ยังไม่มีสื่อที่ดาวน์โหลด';

  @override
  String get browseLibrary => 'เรียกดูห้องสมุด';

  @override
  String get deleteDownload => 'ลบการดาวน์โหลด';

  @override
  String removeItemAndFiles(String name) {
    return 'ลบ \"$name\" และไฟล์ของมันออกหรือไม่';
  }

  @override
  String tracksCount(int count) {
    return '$count เพลง';
  }

  @override
  String get album => 'อัลบั้ม';

  @override
  String get playAlbum => 'เล่นอัลบั้ม';

  @override
  String failedToLoadAlbum(String error) {
    return 'ไม่สามารถโหลดอัลบั้ม: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'ไม่พบเพลงที่ดาวน์โหลดสำหรับ $name';
  }

  @override
  String get season => 'ซีซั่น';

  @override
  String get errorLoadingEpisodes => 'เกิดข้อผิดพลาดในการโหลดตอน';

  @override
  String get noDownloadedEpisodes => 'ไม่มีตอนที่ดาวน์โหลด';

  @override
  String get deleteEpisode => 'ลบตอน';

  @override
  String removeName(String name) {
    return 'ลบ \"$name\" หรือไม่';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes นาที';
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
    return 'ตอน $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'ตอนที่ $first-$last';
  }

  @override
  String get seriesNotFound => 'ไม่พบซีรีส์';

  @override
  String get errorLoadingSeries => 'เกิดข้อผิดพลาดในการโหลดซีรีส์';

  @override
  String get downloadedEpisodes => 'ตอนที่ดาวน์โหลด';

  @override
  String seasonNumber(int number) {
    return 'ซีซั่น $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'พิเศษ';

  @override
  String get deleteSeason => 'ลบซีซัน';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'ลบตอนที่ดาวน์โหลดทั้งหมดใน $season หรือไม่';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตอน',
      one: '1 ตอน',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'การจัดการพื้นที่เก็บข้อมูล';

  @override
  String get storageBreakdown => 'รายละเอียดการจัดเก็บ';

  @override
  String get downloadedItems => 'รายการที่ดาวน์โหลด';

  @override
  String get activeDownloads => 'กำลังดาวน์โหลด';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used จาก $limit';
  }

  @override
  String get savedMediaSelectItems => 'เลือกรายการ';

  @override
  String get savedMediaNoDownloads => 'ยังไม่มีรายการที่บันทึกไว้';

  @override
  String get savedMediaNoDownloadsDetail =>
      'รายการที่คุณดาวน์โหลดจะแสดงที่นี่และเล่นได้โดยไม่ต้องเชื่อมต่ออินเทอร์เน็ต.';

  @override
  String get savedMediaNoActiveDownloads =>
      'ไม่มีรายการที่กำลังดาวน์โหลดในขณะนี้';

  @override
  String get savedMediaNoResults => 'ไม่พบรายการดาวน์โหลดที่ตรงกับการค้นหา';

  @override
  String get savedMediaPlayFromStart => 'เล่นตั้งแต่ต้น';

  @override
  String get savedMediaGoToDetails => 'ดูรายละเอียด';

  @override
  String get savedMediaDeleteDownload => 'ลบรายการดาวน์โหลด';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'ลบ $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count ตอน',
      one: 'ลบ 1 ตอน',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'เปิดซีรีส์';

  @override
  String get savedMediaPlayNextUnwatched => 'เล่นตอนถัดไปที่ยังไม่ได้ดู';

  @override
  String get savedMediaRead => 'อ่าน';

  @override
  String get savedMediaCancelDownload => 'ยกเลิกการดาวน์โหลด';

  @override
  String get sortBySize => 'ขนาด';

  @override
  String get sortByName => 'ชื่อ';

  @override
  String get sortByDateAdded => 'วันที่เพิ่ม';

  @override
  String get storageLimit => 'ขีดจำกัดการจัดเก็บ';

  @override
  String get noLimit => 'ไม่มีขีดจำกัด';

  @override
  String get deleteAllDownloads => 'ลบการดาวน์โหลดทั้งหมด';

  @override
  String get deleteAllDownloadsWarning =>
      'การดำเนินการนี้จะลบไฟล์สื่อที่ดาวน์โหลดมาทั้งหมดและไม่สามารถยกเลิกได้';

  @override
  String get deleteAll => 'ลบทั้งหมด';

  @override
  String get deleteSelected => 'ลบที่เลือก';

  @override
  String deleteSelectedCount(int count) {
    return 'ลบ $count รายการที่ดาวน์โหลดใช่ไหม';
  }

  @override
  String get musicAndAudiobooks => 'เพลงและหนังสือเสียง';

  @override
  String get images => 'รูปภาพ';

  @override
  String get database => 'ฐานข้อมูล';

  @override
  String ofStorageLimit(String limit) {
    return 'ของขีดจำกัด $limit';
  }

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get settingsSearchHint => 'ค้นหาการตั้งค่า';

  @override
  String get authentication => 'การรับรองความถูกต้อง';

  @override
  String get autoLoginServerManagement =>
      'เข้าสู่ระบบอัตโนมัติ การจัดการเซิร์ฟเวอร์';

  @override
  String get pinCode => 'รหัสพิน';

  @override
  String get setUpPinCodeProtection => 'ตั้งค่าการป้องกันรหัส PIN';

  @override
  String get parentalControls => 'การควบคุมโดยผู้ปกครอง';

  @override
  String get contentRatingRestrictions => 'ข้อจำกัดการจัดเรตเนื้อหา';

  @override
  String get bitRateResolutionBehavior => 'บิตเรต ความละเอียด พฤติกรรม';

  @override
  String get languageSizeAppearance => 'ภาษาขนาดรูปลักษณ์';

  @override
  String get qualityStorage => 'คุณภาพการจัดเก็บ';

  @override
  String get mediaRequestIntegration => 'การรวมคำขอสื่อ';

  @override
  String get switchServer => 'สลับเซิร์ฟเวอร์';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get versionLicenses => 'เวอร์ชันใบอนุญาต';

  @override
  String get account => 'บัญชี';

  @override
  String get signInAndSecurity => 'การลงชื่อเข้าใช้และความปลอดภัย';

  @override
  String get administration => 'การบริหาร';

  @override
  String get serverSettingsUsersLibraries =>
      'การตั้งค่าเซิร์ฟเวอร์ ผู้ใช้ ไลบรารี';

  @override
  String get customization => 'การปรับแต่ง';

  @override
  String get themeAndLayout => 'ธีมและเค้าโครง';

  @override
  String get videoAndSubtitles => 'วิดีโอและคำบรรยาย';

  @override
  String get pluginAndRequests => 'ปลั๊กอินและการร้องขอ';

  @override
  String get customizeAccountPlaybackInterface =>
      'ปรับแต่งบัญชี การเล่น และพฤติกรรมของอินเทอร์เฟซ';

  @override
  String optionsCount(int count) {
    return '$count ตัวเลือก';
  }

  @override
  String get themeAndAppearance => 'ธีมและรูปลักษณ์';

  @override
  String get focusBorderColor => 'โฟกัสสีเส้นขอบ';

  @override
  String get focusColorThemeDefault => 'ค่าเริ่มต้นของธีม';

  @override
  String get watchedIndicators => 'ตัวชี้วัดที่จับตามอง';

  @override
  String get showPosterLabels => 'ป้ายกำกับบนโปสเตอร์';

  @override
  String get showPosterLabelsSubtitle =>
      'แสดงป้ายกำกับบนโปสเตอร์ เช่น 4K หรือ HDR.';

  @override
  String get always => 'เสมอ';

  @override
  String get mixedRowsOnly => 'เฉพาะแถวแบบผสม';

  @override
  String get hideUnwatched => 'ซ่อนรายการที่ไม่ได้ดู';

  @override
  String get episodesOnly => 'ตอนเท่านั้น';

  @override
  String get never => 'ไม่เคย';

  @override
  String get focusExpansionAnimation => 'ภาพเคลื่อนไหวการขยายโฟกัส';

  @override
  String get desktopUiScale => 'สเกล UI บนเดสก์ท็อป';

  @override
  String get scaleFocusedCards => 'ปรับขนาดการ์ดและไทล์ที่เน้นหรือโฮเวอร์';

  @override
  String get seriesThumbnails => 'ภาพขนาดย่อของซีรีส์';

  @override
  String get seriesThumbnailsDescription =>
      'เฉพาะตอน: ใช้อาร์ตเวิร์กซีรีส์ที่ตรงกับรูปภาพแต่ละแถว';

  @override
  String get homeRowInfoOverlay => 'การซ้อนทับข้อมูลแถวบ้าน';

  @override
  String get showTitleMetadataOnHomeRows =>
      'แสดงชื่อและข้อมูลเมตาเมื่อเรียกดูแถวบ้าน';

  @override
  String get clockDisplay => 'การแสดงนาฬิกา';

  @override
  String get inMenus => 'ในเมนู';

  @override
  String get inVideo => 'ในวิดีโอ';

  @override
  String get seasonalEffects => 'ผลกระทบตามฤดูกาล';

  @override
  String get seasonalEffectsDescription => 'เอฟเฟกต์ภาพและการตกแต่งตามฤดูกาล';

  @override
  String get loadingAnimation => 'แอนิเมชันขณะโหลด';

  @override
  String get loadingAnimationDescription =>
      'ปรับแต่งแอนิเมชันการโหลดที่ใช้ทั่วทั้ง Moonfin';

  @override
  String get loadingAnimationConfiguration => 'การตั้งค่าแอนิเมชันขณะโหลด';

  @override
  String get loadingAnimationImage => 'รูปภาพ';

  @override
  String get loadingAnimationImageMoonfinLogo => 'โลโก้ Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'วงกลมหมุน';

  @override
  String get loadingAnimationImageRunner => 'นักวิ่ง';

  @override
  String get loadingAnimationImageMoonPhases => 'ข้างขึ้นข้างแรม';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'ขนาดแอนิเมชัน';

  @override
  String get loadingAnimationSizeThumbnail => 'ภาพขนาดย่อ';

  @override
  String get loadingAnimationSizeSmall => 'เล็ก';

  @override
  String get loadingAnimationSizeMedium => 'ปานกลาง';

  @override
  String get loadingAnimationSizeLarge => 'ใหญ่';

  @override
  String get loadingAnimationPosition => 'ตำแหน่งแอนิเมชัน';

  @override
  String get loadingAnimationPositionTopLeft => 'บนซ้าย';

  @override
  String get loadingAnimationPositionTopCenter => 'บนกลาง';

  @override
  String get loadingAnimationPositionTopRight => 'บนขวา';

  @override
  String get loadingAnimationPositionMiddleLeft => 'กลางซ้าย';

  @override
  String get loadingAnimationPositionMiddle => 'ตรงกลาง';

  @override
  String get loadingAnimationPositionMiddleRight => 'กลางขวา';

  @override
  String get loadingAnimationPositionBottomLeft => 'ด้านล่างซ้าย';

  @override
  String get loadingAnimationPositionBottomCenter => 'ด้านล่างตรงกลาง';

  @override
  String get loadingAnimationPositionBottomRight => 'ด้านล่างขวา';

  @override
  String get loadingAnimationPositionBouncing => 'เคลื่อนไปมา';

  @override
  String get loadingAnimationSpeed => 'ความเร็วแอนิเมชัน';

  @override
  String get loadingAnimationSpeedSlow => 'ช้า';

  @override
  String get loadingAnimationSpeedModerate => 'ปานกลาง';

  @override
  String get loadingAnimationSpeedFast => 'เร็ว';

  @override
  String get loadingAnimationSpeedUltra => 'เร็วสูงสุด';

  @override
  String get showLoadingAnimationText => 'แสดงข้อความ';

  @override
  String get loadingAnimationPreview => 'ตัวอย่าง';

  @override
  String get snow => 'หิมะ';

  @override
  String get fireworks => 'ดอกไม้ไฟ';

  @override
  String get confetti => 'ลูกปา';

  @override
  String get fallingLeaves => 'ใบไม้ร่วง';

  @override
  String get seasonalChristmas => 'คริสต์มาส';

  @override
  String get seasonalPetals => 'กลีบดอกไม้ฤดูใบไม้ผลิ';

  @override
  String get seasonalFireflies => 'หิ่งห้อย';

  @override
  String get seasonalHalloween => 'ฮาโลวีน';

  @override
  String get seasonalDensity => 'ความหนาแน่น';

  @override
  String get seasonalDensityLight => 'เบาบาง';

  @override
  String get seasonalDensityNormal => 'ปกติ';

  @override
  String get seasonalDensityHeavy => 'หนาแน่น';

  @override
  String get seasonalFollower => 'ตัวติดตามโฟกัส';

  @override
  String get seasonalFollowerDescription =>
      'ของตกแต่งตามเทศกาล เช่น แผ่นชี้กระดานวีจาในวันฮาโลวีน จะขยับตามรายการที่คุณเลือกบนหน้าแรก';

  @override
  String get seasonalFollowerPointerDescription =>
      'ของตกแต่งตามเทศกาล เช่น แผ่นไม้ฮาโลวีน จะแทนที่ตัวชี้เมาส์ในหน้าแรก';

  @override
  String get seasonalRow => 'แถวตามฤดูกาล';

  @override
  String get seasonalRowDescription =>
      'แสดงแถวภาพยนตร์ช่วงวันหยุดจากคลังสื่อของคุณ พร้อมรายการแนะนำจาก Seerr เมื่อมีข้อมูล.';

  @override
  String get seasonalRowSubtitle => 'ตามฤดูกาล';

  @override
  String get seasonalRowCountry => 'ประเทศ';

  @override
  String get seasonalRowCountryAuto => 'อัตโนมัติ';

  @override
  String get countryUnitedStates => 'สหรัฐอเมริกา';

  @override
  String get countryCanada => 'แคนาดา';

  @override
  String get seasonalRowCountryOther => 'อื่น';

  @override
  String get seasonalRowHolidays => 'วันหยุดเทศกาล';

  @override
  String get seasonalRowHolidaysHint =>
      'เอาเครื่องหมายถูกออกจากวันหยุดเพื่อซ่อนแถวของวันนั้น.';

  @override
  String get seasonalRowAllYear => 'แสดงตลอดทั้งปี';

  @override
  String get seasonalRowAllYearDescription =>
      'แสดงแถววันหยุดนอกช่วงเทศกาลด้วย โดยสลับวันหยุดที่เลือกไว้แตกต่างกันในแต่ละวัน.';

  @override
  String get holidayNewYear => 'ปีใหม่';

  @override
  String get holidayValentines => 'วันวาเลนไทน์';

  @override
  String get holidayEaster => 'อีสเตอร์';

  @override
  String get holidayPride => 'ไพรด์';

  @override
  String get holidayHalloween => 'ฮาโลวีน';

  @override
  String get holidayThanksgiving => 'วันขอบคุณพระเจ้า';

  @override
  String get holidayChristmas => 'ภาพยนตร์คริสต์มาส';

  @override
  String get holidayLunarNewYear => 'ตรุษจีน';

  @override
  String get holidayDiwali => 'ดิวาลี';

  @override
  String get themeMusic => 'เพลงธีม';

  @override
  String get playThemeMusicOnDetailPages => 'เล่นเพลงประกอบในหน้ารายละเอียด';

  @override
  String get themeMusicVolume => 'ปริมาณเพลงธีม';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'เพลงประกอบในแถวบ้าน';

  @override
  String get playWhenBrowsingHomeScreen => 'เล่นเมื่อเรียกดูหน้าจอหลัก';

  @override
  String get loopThemeMusic => 'เล่นเพลงประจำเรื่องวนซ้ำ';

  @override
  String get loopThemeMusicSubtitle => 'เล่นแทร็กซ้ำแทนการเล่นเพียงครั้งเดียว';

  @override
  String get detailsBackgroundBlur => 'รายละเอียด พื้นหลังเบลอ';

  @override
  String get detailsBackgroundOpacity => 'ความทึบพื้นหลัง';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'กำลังเปิดหาพื้นหลังเบลอ';

  @override
  String get maxStreamingBitrate => 'บิตเรตสตรีมมิ่งสูงสุด';

  @override
  String get maxResolution => 'ความละเอียดสูงสุด';

  @override
  String get playerZoomMode => 'โหมดซูมผู้เล่น';

  @override
  String get settingsScrollWheelAction => 'ล้อเลื่อนเมาส์';

  @override
  String get settingsScrollWheelActionDescription =>
      'เลือกการทำงานเมื่อเลื่อนล้อเมาส์เหนือวิดีโอระหว่างการเล่น';

  @override
  String get scrollWheelActionOff => 'ปิด';

  @override
  String get scrollWheelActionSeek => 'เลื่อนหา (ไปหน้า / ย้อนกลับ)';

  @override
  String get scrollWheelActionVolume => 'ระดับเสียง';

  @override
  String get playerTooltipVolume => 'ระดับเสียง';

  @override
  String get fit => 'พอดี';

  @override
  String get autoCrop => 'ครอบตัดอัตโนมัติ';

  @override
  String get cropBlackBars => 'ตัดขอบดำ';

  @override
  String get settingsCropBlackBarsDescription =>
      'ตรวจหาขอบดำที่ฝังมากับวิดีโอหลังจากเริ่มเล่น แล้วตัดออกเพื่อให้เต็มหน้าจอ สั่งตัดใหม่ได้จากปุ่มซูมในตัวเล่น.';

  @override
  String get cropBlackBarsRecropInterval => 'ความถี่ในการตัดขอบดำใหม่';

  @override
  String get cropBlackBarsOnce => 'ครั้งเดียวตอนเริ่มเล่น';

  @override
  String get cropBlackBarsEverySecond => 'ทุกวินาที';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'ปรับตามสัดส่วนภาพที่เปลี่ยนไประหว่างเล่น.';

  @override
  String get playerRecroppingBlackBars => 'กำลังตัดขอบดำใหม่';

  @override
  String get playerBlackBarsCropped => 'ตัดขอบดำแล้ว';

  @override
  String get playerNoBlackBarsFound => 'ไม่พบขอบดำ';

  @override
  String get playerBlackBarsNotDetected =>
      'ตรวจหาขอบดำไม่สำเร็จ ลองอีกครั้งในฉากที่สว่างขึ้น';

  @override
  String get stretch => 'ยืด';

  @override
  String get refreshRateSwitching => 'การสลับอัตราการรีเฟรช';

  @override
  String get disabled => 'ปิดใช้งาน';

  @override
  String get manual => 'กำหนดเอง';

  @override
  String get autoDetect => 'ตรวจหาอัตโนมัติ';

  @override
  String get scaleOnTv => 'สเกลบนทีวี';

  @override
  String get scaleOnDevice => 'ปรับขนาดบนอุปกรณ์';

  @override
  String get trickPlay => 'เล่นกล';

  @override
  String get showPreviewThumbnailsWhenSeeking => 'แสดงภาพตัวอย่างเมื่อค้นหา';

  @override
  String get trickplayDisplayStyleSingle => 'ภาพขนาดย่อเดี่ยว';

  @override
  String get trickplayDisplayStyleStrip => 'แถบฟิล์ม';

  @override
  String get trickplayModeFull => 'เต็มหน้าจอ';

  @override
  String get trickplaySettingsPreviewHint =>
      'ลากแถบเลื่อนเพื่อดูตัวอย่างขณะกรอเวลา';

  @override
  String get trickplayPreviewScale => 'ขนาดภาพตัวอย่าง';

  @override
  String get trickplayVerticalOffset => 'ระยะห่างจากแถบเลื่อนเวลา';

  @override
  String get trickplayFollowScrubPosition => 'เลื่อนตามตำแหน่งที่กรอ';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'ภาพตัวอย่างจะเลื่อนไปตามแถบเลื่อนเวลาขณะที่คุณกรอ แทนที่จะอยู่ตรงกลาง';

  @override
  String get trickplayPauseWhileScrubbing => 'หยุดชั่วคราวขณะเลื่อนดู';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'การเล่นจะหยุดชั่วคราวขณะเลื่อนดูและเล่นต่อเมื่อกดเล่น ปิดตัวเลือกนี้เพื่อให้เล่นต่อเนื่องและข้ามไปยังตำแหน่งใหม่ทันที';

  @override
  String get showDescriptionOnPause => 'แสดงคำอธิบายเมื่อหยุดชั่วคราว';

  @override
  String get dimVideoShowOverview =>
      'หรี่แสงวิดีโอและแสดงข้อความภาพรวมขณะหยุดชั่วคราว';

  @override
  String get showChapterMarkers => 'เครื่องหมายบท';

  @override
  String get showChapterMarkersDescription =>
      'แสดงเครื่องหมายจุดเริ่มต้นของแต่ละบทบนแถบเลื่อนเวลา';

  @override
  String get osdLockButton => 'ปุ่มล็อค OSD';

  @override
  String get osdLockButtonDescription =>
      'แสดงปุ่มล็อคที่บล็อกการป้อนข้อมูลแบบสัมผัสจนกว่าจะกดค้าง';

  @override
  String get playerSwipeGestures => 'ปัดปรับระดับเสียงและความสว่าง';

  @override
  String get playerSwipeGesturesDescription =>
      'เลื่อนขึ้นหรือลงบนตัวเล่นเพื่อปรับความสว่างทางซ้ายและระดับเสียงทางขวา';

  @override
  String get playerSwipeSeek => 'ปัดเพื่อกรอเวลา';

  @override
  String get playerSwipeSeekDescription =>
      'เลื่อนซ้ายหรือขวาบนตัวเล่นเพื่อกรอกลับหรือกรอไปข้างหน้าขณะที่ซ่อนปุ่มควบคุมอยู่';

  @override
  String get invertGestureIndicators => 'สลับด้านตัวแสดงท่าทาง';

  @override
  String get invertGestureIndicatorsDescription =>
      'แสดงแถบความสว่างและระดับเสียงในฝั่งเดียวกับหรือฝั่งตรงข้ามกับที่ปัด';

  @override
  String get gestureIndicatorSame => 'ฝั่งเดียวกัน';

  @override
  String get gestureIndicatorInverted => 'สลับฝั่ง';

  @override
  String get osdButtons => 'ปุ่มควบคุมเครื่องเล่น';

  @override
  String get osdButtonsDescription => 'เลือกปุ่มที่จะแสดงบนตัวเล่น';

  @override
  String get osdButtonsSectionDescription =>
      'ปุ่มควบคุมการเล่นจะแสดงอยู่เสมอ ส่วนรายการด้านล่างคุณสามารถปรับแต่งได้เอง โดยอุปกรณ์แต่ละประเภทจะบันทึกรายการแยกกัน.';

  @override
  String get detailButtons => 'ปุ่มการทำงาน';

  @override
  String get detailButtonsDescription => 'เลือกปุ่มที่จะแสดงบนหน้ารายละเอียด';

  @override
  String get detailButtonsSectionDescription =>
      'ปุ่มเล่นจะอยู่ตำแหน่งแรกเสมอ และปุ่มที่ล็อกไว้จะแสดงอยู่เสมอ ส่วนปุ่มอื่นปรับแต่งได้เอง โดยอุปกรณ์แต่ละประเภทจะบันทึกรายการแยกกัน.';

  @override
  String get actionButtonsOnScreen => 'ปุ่มการทำงานบนหน้าจอ';

  @override
  String get actionButtonsOnScreenDescription =>
      'กำหนดจำนวนปุ่มการทำงานที่แสดงก่อนซ่อนไว้ในเมนูการทำงานเพิ่มเติม.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'รูปแบบ Stage แสดงได้สูงสุด 5 ปุ่ม, Quick Look 6 ปุ่ม และ Frost 5 หรือ 6 ปุ่มขึ้นอยู่กับหน้าจอ ส่วนที่เหลือจะอยู่ในเมนูเพิ่มเติม.';

  @override
  String get actionButtonsOnScreenAuto => 'อัตโนมัติ (ค่าเริ่มต้นของธีม)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (เล่นเท่านั้น)';

  @override
  String get actionButtonsOnScreenAll => 'ทั้งหมด (เลื่อนแนวนอน)';

  @override
  String get detailMetadata => 'แถวข้อมูลเมตา';

  @override
  String get detailMetadataDescription =>
      'เลือกและจัดลำดับข้อมูลเมตาที่จะแสดงบนหน้ารายละเอียด';

  @override
  String get detailMetadataSectionDescription =>
      'เปิดหรือปิดรายการข้อมูลเมตา และจัดเรียงลำดับการแสดงผลในหน้ารายละเอียด อุปกรณ์แต่ละประเภทจะบันทึกรายการแยกกัน.';

  @override
  String get detailMetadataYear => 'ปีที่ออกฉาย';

  @override
  String get detailMetadataParentalRating => 'เรตอายุ';

  @override
  String get detailMetadataRuntimeAndSeasons => 'ความยาวและซีซัน';

  @override
  String get detailMetadataStatus => 'สถานะซีรีส์';

  @override
  String get detailMetadataStatusSubtitle =>
      'แสดงสถานะว่าซีรีส์ยังฉายอยู่ จบแล้ว หรือกำลังจะกลับมาฉาย';

  @override
  String get detailMetadataGenres => 'ประเภท';

  @override
  String get detailMetadataSeerrAvailability => 'ความพร้อมใช้งาน Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'แสดงสถานะคำขอและความพร้อมรับชมของสื่อจาก Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'ตอนที่จะออกอากาศ';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'ใช้ข้อมูลจาก Sonarr และ TMDB เพื่อแสดงวันออกอากาศที่กำลังจะมา';

  @override
  String get detailSections => 'ส่วนข้อมูล';

  @override
  String get detailSectionsDescription => 'เลือกส่วนที่จะแสดงบนหน้ารายละเอียด';

  @override
  String get detailSectionsScreenDescription =>
      'แสดงเฉพาะส่วนที่รูปแบบหน้ารายละเอียดปัจจุบันรองรับเท่านั้น การซ่อนส่วนใดส่วนหนึ่งจะซ่อนในทุกรูปแบบที่มีส่วนนั้น.';

  @override
  String get detailSectionGroupHeader => 'ส่วนหัว';

  @override
  String get detailSectionGroupSections => 'ส่วนข้อมูล';

  @override
  String get detailSectionGroupPerson => 'หน้าบุคคล';

  @override
  String get detailSectionGroupCollection => 'หน้าคอลเลกชัน';

  @override
  String get detailSectionGroupOther => 'อื่น';

  @override
  String get detailSectionLogo => 'โลโก้';

  @override
  String get detailSectionLogoSubtitle => 'แสดงชื่อเรื่องเป็นข้อความเมื่อปิด';

  @override
  String get detailSectionTagline => 'สโลแกน';

  @override
  String get detailSectionPoster => 'โปสเตอร์';

  @override
  String get detailSectionVersionBadge => 'ป้ายแสดงเวอร์ชัน';

  @override
  String get detailSectionUpNext => 'ถัดไปขึ้นมา';

  @override
  String get detailSectionLyrics => 'เนื้อเพลง';

  @override
  String get detailSectionCast => 'แคสต์';

  @override
  String get detailSectionCastSubtitle => 'แสดงในหน้าคอลเลกชันด้วย';

  @override
  String get detailSectionCrew => 'ผู้กำกับและผู้เขียนบท';

  @override
  String get detailSectionStudios => 'สตูดิโอ';

  @override
  String get detailSectionChapters => 'บท';

  @override
  String get detailSectionExtras => 'ส่วนเสริม';

  @override
  String get detailSectionCollections => 'คอลเลกชัน';

  @override
  String get detailSectionMoreLikeThis => 'เช่นนี้มากขึ้น';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'รวมถึงอัลบั้มและศิลปินที่คล้ายกัน';

  @override
  String get detailSectionMoreEpisodes => 'ตอนเพิ่มเติม';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'ในหน้าตอน';

  @override
  String get detailSectionMediaInfo => 'ข้อมูลสื่อ';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ไฟล์ สตรีม และการตรวจสอบการเล่นโดยตรง';

  @override
  String get detailSectionSeerrGenresTags => 'ประเภทและแท็ก';

  @override
  String get detailSectionSeerrStats => 'สถิติ';

  @override
  String get detailSectionSeerrStreaming => 'บริการสตรีมมิง';

  @override
  String get seerrStreamingOn => 'สตรีมบน';

  @override
  String get detailSectionSeerrRecommendations => 'ข้อแนะนำ';

  @override
  String get detailSectionSeerrSimilar => 'เรื่องที่คล้ายกัน';

  @override
  String get detailSectionSeerrCollection => 'แบนเนอร์คอลเลกชัน';

  @override
  String get detailSectionSeerrPersonAppearances => 'ผลงานการแสดง';

  @override
  String get detailSectionSeerrPersonCrew => 'ผลงานทีมงาน';

  @override
  String get detailSectionPersonPagesSubtitle => 'ในหน้าบุคคล';

  @override
  String get detailSectionBiography => 'ชีวประวัติ';

  @override
  String get detailSectionBirthplace => 'สถานที่เกิด';

  @override
  String get detailSectionPersonLinks => 'ลิงก์';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB และโซเชียลมีเดีย';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'แสดงในหน้าที่รูปแบบ Minimalist ส่งต่อให้ Spotlight';

  @override
  String get detailSectionGuestAppearances => 'ผลงานรับเชิญ';

  @override
  String get detailSectionMusicVideos => 'มิวสิกวิดีโอ';

  @override
  String get detailSectionPlaylistOrder => 'ลำดับเพลย์ลิสต์';

  @override
  String get detailSectionBookGenres => 'ประเภทหนังสือ';

  @override
  String get detailSectionPhotoExif => 'รายละเอียดรูปภาพ';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'ถัดไป: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'วันนี้';

  @override
  String get upcomingEpisodeTomorrow => 'พรุ่งนี้';

  @override
  String get radarrCalendarRow => 'ภาพยนตร์ที่กำลังจะมาถึง (Radarr)';

  @override
  String get sonarrCalendarRow => 'ซีรีส์ที่กำลังจะมาถึง (Sonarr)';

  @override
  String get mergedCalendarRow => 'กำหนดฉายเร็วๆ นี้';

  @override
  String get arrCalendarsRowSubtitle => 'ปฏิทิน Radarr และ Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'ปฏิทิน Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'ปฏิทิน Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'อีก $days วัน',
      one: 'พรุ่งนี้',
      zero: 'วันนี้',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'โรงภาพยนตร์';

  @override
  String get calendarReleaseDigital => 'ดิจิทัล';

  @override
  String get calendarReleasePhysical => 'แบบแผ่น';

  @override
  String get upcomingCalendars => 'ปฏิทินกำหนดฉาย';

  @override
  String get upcomingCalendarsDescription =>
      'เลือกรายการที่จะแสดงในแถว Radarr และ Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'แสดงกำหนดเข้าฉายในโรงภาพยนตร์ที่กำลังจะมาถึง';

  @override
  String get radarrCalendarShowDigital =>
      'แสดงกำหนดวางจำหน่ายแบบดิจิทัลที่กำลังจะมาถึง';

  @override
  String get radarrCalendarShowPhysical =>
      'แสดงกำหนดวางจำหน่ายแบบแผ่นที่กำลังจะมาถึง';

  @override
  String get calendarShowReleaseDate => 'แสดงวันฉายบนหน้าแรก';

  @override
  String get radarrCalendarHideDownloaded =>
      'ซ่อนภาพยนตร์ที่มีอยู่แล้วบนเซิร์ฟเวอร์';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'แสดงข้อมูลตอน';

  @override
  String get sonarrCalendarHideDownloaded =>
      'ซ่อนตอนที่มีอยู่แล้วบนเซิร์ฟเวอร์';

  @override
  String get mergeRadarrSonarrCalendars => 'รวมปฏิทิน Sonarr และ Radarr';

  @override
  String get moveUp => 'เลื่อนขึ้น';

  @override
  String get moveDown => 'เลื่อนลง';

  @override
  String get buttonOrderHint =>
      'ใช้ปุ่มลูกศรเพื่อเปลี่ยนลำดับ หากใช้รีโมต ปุ่มซ้ายและขวาจะเลื่อนปุ่มที่เลือกอยู่ เมื่อปิดใช้งานปุ่มใด ปุ่มนั้นจะย้ายไปอยู่ด้านล่างสุด.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'จะแสดงเฉพาะขณะอยู่ในปาร์ตี้รับชมด้วยกัน';

  @override
  String get orientationLock => 'ล็อกการหมุนหน้าจอ';

  @override
  String get fullscreen => 'เต็มหน้าจอ';

  @override
  String get audioBehavior => 'พฤติกรรมเสียง';

  @override
  String get downmixToStereo => 'ดาวน์มิกซ์เป็นสเตอริโอ';

  @override
  String get defaultAudioLanguage => 'ภาษาเสียงเริ่มต้น';

  @override
  String get fallbackAudioLanguage => 'ภาษาเสียงสำรอง';

  @override
  String get preferDefaultAudioTrack => 'ใช้แทร็กเสียงเริ่มต้นก่อน';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'เลือกแทร็กที่ไฟล์ตั้งเป็นค่าเริ่มต้นก่อนจับคู่ภาษา.';

  @override
  String get preferAudioDescription => 'ใช้แทร็กเสียงบรรยายภาพก่อน';

  @override
  String get preferAudioDescriptionDescription =>
      'ใช้แทร็กเสียงบรรยายภาพแทนแทร็กปกติ';

  @override
  String get autoServerDefault => 'อัตโนมัติ (ค่าเริ่มต้นของเซิร์ฟเวอร์)';

  @override
  String get english => 'ภาษาอังกฤษ';

  @override
  String get spanish => 'สเปน';

  @override
  String get french => 'ภาษาฝรั่งเศส';

  @override
  String get german => 'เยอรมัน';

  @override
  String get italian => 'ภาษาอิตาลี';

  @override
  String get portuguese => 'โปรตุเกส';

  @override
  String get japanese => 'ญี่ปุ่น';

  @override
  String get korean => 'เกาหลี';

  @override
  String get chinese => 'ชาวจีน';

  @override
  String get russian => 'ภาษารัสเซีย';

  @override
  String get arabic => 'ภาษาอาหรับ';

  @override
  String get hindi => 'ฮินดี';

  @override
  String get dutch => 'ภาษาดัตช์';

  @override
  String get swedish => 'ภาษาสวีเดน';

  @override
  String get norwegian => 'ภาษานอร์เวย์';

  @override
  String get danish => 'ภาษาเดนมาร์ก';

  @override
  String get finnish => 'ภาษาฟินแลนด์';

  @override
  String get polish => 'ขัด';

  @override
  String get ac3Passthrough => 'AC3 พาสทรู';

  @override
  String get dtsPassthrough => 'DTS พาสทรู';

  @override
  String get trueHdSupport => 'รองรับ TrueHD';

  @override
  String get enableDtsPassthrough =>
      'เสียง Bitstream DTS เป็น AVR เท่านั้น ต้องการการสนับสนุนเครื่องรับและแทร็กต้นฉบับ DTS';

  @override
  String get settingsAudioFallbackCodec => 'ตัวแปลงสัญญาณสำรองเสียง';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'เลือกรูปแบบปลายทางสำหรับแปลงเสียงหลายช่องสัญญาณ เมื่อสตรีมต้นทางไม่สามารถเล่นโดยตรงหรือส่งผ่านได้';

  @override
  String get transcodeAudioCodecs => 'โคเดกเสียงที่ต้องแปลงรหัส';

  @override
  String get transcodeAudioCodecsDescription =>
      'เซิร์ฟเวอร์จะแปลงเสียงในรูปแบบเหล่านี้แทนการส่งตามต้นฉบับ.';

  @override
  String get settingsAudioFallbackCodecAuto => 'ตรวจหาอัตโนมัติ\n(แนะนำ)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ค่าเริ่มต้น)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(สเตอริโอเท่านั้น)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ประหยัดพื้นที่)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ไม่สูญเสียคุณภาพ)';

  @override
  String get settingsMaxAudioChannels => 'ช่องสัญญาณเสียงสูงสุด';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'กำหนดจำนวนช่องสัญญาณสูงสุดของชุดเครื่องเสียงของคุณ สตรีมหลายช่องสัญญาณที่เกินขีดจำกัดนี้จะถูกดาวน์มิกซ์หรือแปลงสัญญาณ';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ตรวจหาอัตโนมัติ\n(ค่าเริ่มต้นของฮาร์ดแวร์)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 โมโน';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 สเตอริโอ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 เซอร์ราวด์';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 ควอดราโฟนิก';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 เซอร์ราวด์';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 เซอร์ราวด์';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 เซอร์ราวด์';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 เซอร์ราวด์';

  @override
  String get settingsAudioPassthroughAdvanced => 'ส่งผ่าน (ขั้นสูง)';

  @override
  String get settingsAudioCodecPassthrough => 'ตัวแปลงสัญญาณส่งผ่าน';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'เปิดใช้งานเฉพาะรูปแบบ AVR หรือ HDMI sink ของคุณรองรับ';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 ส่งผ่าน';

  @override
  String get settingsAudioDtsCorePassthrough => 'การส่งผ่านหลัก DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'ส่งผ่าน DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'ทะลุผ่าน';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'วิธีส่งเสียงรอบทิศทางแบบบีบอัดไปยังทีวีหรือรีซีฟเวอร์ของคุณ.';

  @override
  String get settingsAudioDelayDecoded => 'ความหน่วงเสียง (ถอดรหัส)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'มีผลกับทุกวิดีโอเมื่ออุปกรณ์นี้เป็นผู้ถอดรหัสเสียง ค่าติดลบจะเลื่อนเสียงให้เล่นก่อน.';

  @override
  String get settingsAudioDelayPassthrough => 'ความหน่วงเสียง (ส่งผ่านโดยตรง)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'มีผลกับทุกวิดีโอเมื่อส่งผ่านสัญญาณเสียงโดยตรงไปยังทีวีหรือรีซีฟเวอร์ ค่าติดลบจะเลื่อนเสียงให้เล่นก่อน.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'ปิดใช้งาน (ถอดรหัสบนอุปกรณ์นี้เสมอ)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'อัตโนมัติ (ตามที่อุปกรณ์รองรับ)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'กำหนดเอง (เลือกรูปแบบด้านล่าง)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'อุปกรณ์ Apple ของคุณจะเลือกเองว่าเสียงใดจะส่งตรงไปยังรีซีฟเวอร์โดยไม่ถูกปรับแต่ง ส่วน DTS และ TrueHD จะถูกถอดรหัสบนอุปกรณ์ก่อนเสมอ.';

  @override
  String get settingsAudioPassthroughOutput => 'เอาต์พุตส่งผ่านโดยตรง';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'ตัวจัดแพ็กบิตสตรีมสำหรับการเชื่อมต่อ HDMI ลองใช้ตัวจัดแพ็กของแอปหากการส่งผ่านโดยตรงไม่มีเสียงหรือเสียงสะดุดบนอุปกรณ์นี้.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'อัตโนมัติ, ตัวจัดแพ็กของระบบ (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'ตัวจัดแพ็กของแอป (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'แอป (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'ตัวจัดแพ็กของแอปสำหรับ TrueHD เท่านั้น';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'แอป (TrueHD เท่านั้น)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'ใช้งานได้กับทีวีและรีซีฟเวอร์ส่วนใหญ่ แนะนำให้เริ่มจากตัวเลือกนี้.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ลองใช้ตัวเลือกนี้หากการส่งผ่านโดยตรงไม่มีเสียงหรือเสียงสะดุดเมื่อเลือกอัตโนมัติ.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ลองใช้ตัวเลือกนี้หาก TrueHD เล่นได้แต่ไม่มี Atmos เมื่อเลือกอัตโนมัติ แต่รูปแบบอื่นเริ่มเล่นไม่ได้เมื่อใช้ตัวจัดแพ็กของแอป.';

  @override
  String get settingsAudioPassthroughFallback =>
      'ถอดรหัสการส่งผ่านโดยตรงที่ไม่มีเสียง';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'หากเอาต์พุตไม่สามารถเล่นแทร็กส่งผ่านโดยตรงได้และไม่มีเสียง ให้ถอดรหัสบนอุปกรณ์นี้แทน.';

  @override
  String get settingsDownmixToStereoDescription =>
      'มิกซ์เสียงที่ถอดรหัสทั้งหมดลงเป็น 2 แชนเนล.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'ส่งสัญญาณบิตสตรีม E-AC-3 รวมถึง Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'ส่งสัญญาณบิตสตรีม DTS-HD รวมถึง DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'ส่งสัญญาณบิตสตรีม TrueHD รวมถึง Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD พาสทรู';

  @override
  String get settingsDetectedAudioCapabilities =>
      'ความสามารถด้านเสียงที่ตรวจพบ';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ยังไม่มีสแนปช็อตความสามารถรันไทม์';

  @override
  String get settingsAudioRouteLabel => 'เส้นทาง';

  @override
  String get settingsAudioDecodeLabel => 'ถอดรหัส';

  @override
  String get settingsAudioPassthroughLabel => 'ทะลุผ่าน';

  @override
  String get settingsAudioHdRoute => 'เส้นทางเสียง HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'อีอาร์ค';

  @override
  String get settingsAudioRouteBluetooth => 'บลูทูธ';

  @override
  String get settingsAudioRouteSpeaker => 'วิทยากร';

  @override
  String get settingsAudioRouteHeadphones => 'หูฟัง';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM $count ช่อง';
  }

  @override
  String get nightMode => 'โหมดกลางคืน';

  @override
  String get compressDynamicRange => 'บีบอัดช่วงไดนามิก';

  @override
  String get advancedMpv => 'ขั้นสูง mpv';

  @override
  String get enableCustomMpvConf => 'เปิดใช้งานกำหนดเอง mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'ใช้ mpv.conf ที่ผู้ใช้ระบุก่อนที่จะเริ่มเล่น';

  @override
  String get unsafeAdvancedMpvOptions => 'ไม่ปลอดภัยขั้นสูง mpv ตัวเลือก';

  @override
  String get unsafeMpvOptionsDescription =>
      'อนุญาตให้ใช้ชุดตัวเลือก mpv ที่กว้างขึ้น อาจหยุดพฤติกรรมการเล่น';

  @override
  String get hardwareDecoding => 'การถอดรหัสฮาร์ดแวร์';

  @override
  String get hardwareDecodingSubtitle =>
      'อาจปรับปรุงประสิทธิภาพ แต่อาจทำให้เกิดปัญหาในการเล่นบนอุปกรณ์บางอย่างได้';

  @override
  String get nextUpAndQueuing => 'ถัดไปและการเข้าคิว';

  @override
  String get nextUpDisplay => 'การแสดงผลถัดไป';

  @override
  String get extended => 'ขยาย';

  @override
  String get minimal => 'น้อยที่สุด';

  @override
  String get nextUpTimeout => 'หมดเวลาถัดไป';

  @override
  String secondsValue(int value) {
    return '$value วิ';
  }

  @override
  String get mediaQueuing => 'การจัดคิวสื่อ';

  @override
  String get autoQueueNextEpisodes => 'คิวอัตโนมัติตอนต่อไป';

  @override
  String get stillWatchingPrompt => 'ยังคงดูพรอมต์อยู่';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'หลังจาก $episodes ตอน / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'ดำเนินการต่อ & ข้าม';

  @override
  String get resumeRewind => 'กรอกลับต่อ';

  @override
  String get unpauseRewind => 'ยกเลิกการหยุดการกรอกลับชั่วคราว';

  @override
  String get fiveSeconds => '5 วินาที';

  @override
  String get tenSeconds => '10 วินาที';

  @override
  String get fifteenSeconds => '15 วินาที';

  @override
  String get thirtySeconds => '30 วินาที';

  @override
  String get skipBackLength => 'ข้ามความยาวด้านหลัง';

  @override
  String get skipForwardLength => 'ข้ามความยาวไปข้างหน้า';

  @override
  String get customMpvConfPath => 'กำหนดเอง mpv.conf เส้นทาง';

  @override
  String get notSetMpvConf =>
      'ไม่ได้ตั้งค่า Moonfin จะลองใช้ค่าเริ่มต้น mpv.conf ในโฟลเดอร์ app/data';

  @override
  String get selectMpvConf => 'เลือก mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'การตั้งค่ารูปแบบ (ขนาด สี ออฟเซ็ต) ใช้กับคำบรรยายแบบข้อความ (SRT, VTT, TTML) คำบรรยาย ASS/SSA ใช้สไตล์แบบฝังของตัวเอง เว้นแต่จะปิด \"ASS/SSA Direct Play\" คำบรรยายบิตแมป (PGS, DVB, VobSub) ไม่สามารถจัดรูปแบบใหม่ได้';

  @override
  String get defaultSubtitleLanguage => 'ภาษาคำบรรยายเริ่มต้น';

  @override
  String get subtitleDownloadLanguages => 'ภาษาสำหรับดาวน์โหลดคำบรรยาย';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'ภาษาที่ใช้ค้นหาเมื่อดาวน์โหลดคำบรรยาย เลือกได้สูงสุด 5 ภาษา ตัวเลือกอัตโนมัติจะค้นหา 1 ภาษาตามภาษาคำบรรยายเริ่มต้นของคุณหรือภาษาของวิดีโอ.';

  @override
  String get preferredSecondarySubtitleLanguage => 'ภาษาคำบรรยายรองที่ต้องการ';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'แสดงแทร็กคำบรรยายที่สองพร้อมกัน โดยเมนูคำบรรยายจะถามให้เลือกแทร็กหลักหรือแทร็กรองก่อน';

  @override
  String get defaultToNoSubtitles => 'ค่าเริ่มต้นเป็นไม่มีคำบรรยาย';

  @override
  String get turnOffSubtitlesByDefault => 'ปิดคำบรรยายตามค่าเริ่มต้น';

  @override
  String get subtitleSize => 'ขนาดคำบรรยาย';

  @override
  String get primarySubtitleSlot => 'แทร็กหลัก';

  @override
  String get secondarySubtitleSlot => 'แทร็กรอง';

  @override
  String get secondarySubtitleTrack => 'คำบรรยายรอง';

  @override
  String get secondaryDelayAdjustment => 'ปรับการหน่วงเวลาแทร็กรอง';

  @override
  String decreaseValue(String setting) {
    return 'ลด $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'เพิ่ม $setting';
  }

  @override
  String get textFillColor => 'สีเติมข้อความ';

  @override
  String get backgroundColor => 'สีพื้นหลัง';

  @override
  String get textStrokeColor => 'สีเส้นขีดของข้อความ';

  @override
  String get subtitleCustomization => 'การปรับแต่งคำบรรยาย';

  @override
  String get subtitleCustomizationDescription => 'ปรับแต่งลักษณะคำบรรยาย';

  @override
  String get subtitleMode => 'โหมดคำบรรยาย';

  @override
  String get subtitleModeFlagged => 'ตามการกำกับ';

  @override
  String get subtitleModeAlways => 'เสมอ';

  @override
  String get subtitleModeForeign => 'ภาษาต่างประเทศ';

  @override
  String get subtitleModeForced => 'บังคับ';

  @override
  String get subtitleModeFlaggedDescription =>
      'เล่นแทร็กที่ถูกกำกับไว้ในข้อมูลเมตาของไฟล์สื่อว่าเป็น \"default\" หรือ \"forced\"';

  @override
  String get subtitleModeAlwaysDescription =>
      'โหลดและแสดงคำบรรยายโดยอัตโนมัติทุกครั้งที่เริ่มเล่นวิดีโอ';

  @override
  String get subtitleModeForeignDescription =>
      'เปิดคำบรรยายโดยอัตโนมัติหากแทร็กเสียงเริ่มต้นเป็นภาษาต่างประเทศ';

  @override
  String get subtitleModeForcedDescription =>
      'โหลดเฉพาะคำบรรยายที่ถูกกำกับด้วยแฟล็ก forced เท่านั้น';

  @override
  String get subtitleModeNoneDescription =>
      'ปิดการโหลดคำบรรยายอัตโนมัติทั้งหมด';

  @override
  String get fallbackSubtitleLanguage => 'ภาษาคำบรรยายสำรอง';

  @override
  String get subtitleStream => 'สตรีมคำบรรยาย';

  @override
  String get subtitlePreviewText =>
      'สุนัขจิ้งจอกสีน้ำตาลที่รวดเร็วกระโดดข้ามสุนัขขี้เกียจ';

  @override
  String get verticalOffset => 'ออฟเซ็ตแนวตั้ง';

  @override
  String get pgsDirectPlay => 'การเล่นโดยตรงของ PGS';

  @override
  String get directPlayPgsSubtitles => 'เล่นคำบรรยาย PGS โดยตรง';

  @override
  String get assSsaDirectPlay => 'เล่นโดยตรง ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'เล่นคำบรรยาย ASS/SSA โดยตรง';

  @override
  String get white => 'สีขาว';

  @override
  String get black => 'สีดำ';

  @override
  String get yellow => 'สีเหลือง';

  @override
  String get green => 'สีเขียว';

  @override
  String get cyan => 'สีฟ้า';

  @override
  String get red => 'สีแดง';

  @override
  String get transparent => 'โปร่งใส';

  @override
  String get semiTransparentBlack => 'สีดำกึ่งโปร่งใส';

  @override
  String get semiTransparentWhite => 'สีขาวกึ่งโปร่งใส';

  @override
  String get lightGray => 'เทาอ่อน';

  @override
  String get darkGray => 'เทาเข้ม';

  @override
  String get blue => 'สีน้ำเงิน';

  @override
  String get magenta => 'ม่วงแดง';

  @override
  String get global => 'ทั่วโลก';

  @override
  String get desktop => 'เดสก์ท็อป';

  @override
  String get mobile => 'มือถือ';

  @override
  String get tv => 'ทีวี';

  @override
  String loadedProfileSettings(String profile) {
    return 'โหลดการตั้งค่าโปรไฟล์ $profile แล้ว';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'ไม่สามารถโหลดการตั้งค่าโปรไฟล์ $profile';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ซิงค์การตั้งค่าท้องถิ่นกับโปรไฟล์ $profile';
  }

  @override
  String get syncing => 'กำลังซิงค์...';

  @override
  String resetProfileTitle(String profile) {
    return 'รีเซ็ต $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'การดำเนินการนี้จะลบโปรไฟล์ $profile ออกจากเซิร์ฟเวอร์ และคืนค่าการตั้งค่าที่ซิงก์ไว้ทั้งหมดบนอุปกรณ์นี้กลับเป็นค่าเริ่มต้น.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'การดำเนินการนี้จะลบโปรไฟล์ที่บันทึกไว้ทั้งหมดออกจากเซิร์ฟเวอร์ และคืนค่าการตั้งค่าที่ซิงก์ไว้ทั้งหมดบนอุปกรณ์นี้กลับเป็นค่าเริ่มต้น.';

  @override
  String profileReset(String profile) {
    return 'รีเซ็ตโปรไฟล์ $profile เป็นค่าเริ่มต้นแล้ว.';
  }

  @override
  String get resetRatingsTitle => 'รีเซ็ตการตั้งค่าคะแนน?';

  @override
  String get resetRatingsDescription =>
      'การดำเนินการนี้จะคืนค่าการตั้งค่าคะแนนทั้งหมดกลับเป็นค่าเริ่มต้น รวมถึงแหล่งคะแนนที่จะแสดงและลำดับการแสดงผล.';

  @override
  String get ratingsReset => 'รีเซ็ตการตั้งค่าคะแนนเป็นค่าเริ่มต้นแล้ว.';

  @override
  String failedToResetProfile(String profile) {
    return 'รีเซ็ตโปรไฟล์ $profile ไม่สำเร็จ.';
  }

  @override
  String get profileSyncHidden => 'การซิงค์โปรไฟล์ถูกซ่อนไว้';

  @override
  String get enablePluginSyncDescription =>
      'เปิดใช้งานการซิงค์ปลั๊กอินเซิร์ฟเวอร์ในการตั้งค่าปลั๊กอินเพื่อแสดงการควบคุมโปรไฟล์ที่นี่';

  @override
  String get quality => 'คุณภาพ';

  @override
  String get defaultDownloadQuality => 'คุณภาพการดาวน์โหลดเริ่มต้น';

  @override
  String get network => 'เครือข่าย';

  @override
  String get wifiOnlyDownloads => 'ดาวน์โหลดเฉพาะ WiFi เท่านั้น';

  @override
  String get tvOfflineDownloads => 'เปิดใช้การดาวน์โหลดออฟไลน์';

  @override
  String get tvOfflineDownloadsSubtitle => 'แสดงปุ่มดาวน์โหลดในหน้ารายการ';

  @override
  String get reportDownloadsActivity => 'แสดงการดาวน์โหลดบนเซิร์ฟเวอร์';

  @override
  String get reportDownloadsActivitySubtitle =>
      'อนุญาตให้ผู้ดูแลเซิร์ฟเวอร์เห็นการดาวน์โหลดที่แปลงสัญญาณของคุณในแดชบอร์ด';

  @override
  String get onlyDownloadOnWifi => 'ดาวน์โหลดเมื่อเชื่อมต่อกับ WiFi เท่านั้น';

  @override
  String get storage => 'พื้นที่จัดเก็บ';

  @override
  String get storageUsed => 'พื้นที่เก็บข้อมูลที่ใช้';

  @override
  String get manage => 'จัดการ';

  @override
  String get calculating => 'กำลังคำนวณ...';

  @override
  String get downloadLocation => 'ดาวน์โหลดตำแหน่ง';

  @override
  String get defaultLabel => 'ค่าเริ่มต้น';

  @override
  String get sdCard => 'การ์ด SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android อนุญาตให้ Moonfin เขียนข้อมูลลงในโฟลเดอร์ของตัวเองเท่านั้น และอุปกรณ์นี้ไม่มีพื้นที่จัดเก็บข้อมูลแบบถอดได้ เปิดใช้ \"บันทึกลงในโฟลเดอร์ดาวน์โหลด\" ด้านบนเพื่อเก็บไฟล์ดาวน์โหลดไว้ในที่ที่แอปอื่นเข้าถึงได้.';

  @override
  String get saveToDownloadsFolder => 'บันทึกลงในโฟลเดอร์ดาวน์โหลด';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — มองเห็นได้โดยแอปอื่น';

  @override
  String get dangerZone => 'โซนอันตราย';

  @override
  String get clearAllDownloads => 'ล้างการดาวน์โหลดทั้งหมด';

  @override
  String get original => 'ต้นฉบับ';

  @override
  String get changeDownloadLocation => 'เปลี่ยนตำแหน่งการดาวน์โหลด';

  @override
  String get changeDownloadLocationDescription =>
      'การดาวน์โหลดใหม่จะถูกบันทึกลงในโฟลเดอร์ที่เลือก การดาวน์โหลดที่มีอยู่จะยังคงอยู่ในตำแหน่งปัจจุบันและสามารถจัดการได้จากการตั้งค่าที่เก็บข้อมูล';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get cannotWriteToFolder =>
      'ไม่สามารถเขียนไปยังโฟลเดอร์ที่เลือกได้ โปรดเลือกสถานที่อื่นหรือให้สิทธิ์ในการจัดเก็บข้อมูล';

  @override
  String get saveToDownloadsFolderQuestion => 'บันทึกลงโฟลเดอร์ดาวน์โหลดใช่ไหม';

  @override
  String get saveToDownloadsFolderDescription =>
      'สื่อที่ดาวน์โหลดจะถูกบันทึกไว้ใน Downloads/Moonfin บนอุปกรณ์ของคุณ ไฟล์เหล่านี้จะปรากฏแก่แอปอื่นๆ เช่น แกลเลอรีหรือเครื่องเล่นเพลงของคุณ\n\nการดาวน์โหลดที่มีอยู่จะยังคงอยู่ในตำแหน่งปัจจุบัน';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'กำลังแปลงรหัส: ไม่สามารถระบุเวลาที่เหลือได้';

  @override
  String get enable => 'เปิดใช้งาน';

  @override
  String get clearAllDownloadsWarning =>
      'การดำเนินการนี้จะลบสื่อที่ดาวน์โหลดมาทั้งหมดและไม่สามารถยกเลิกได้';

  @override
  String get clearAll => 'ล้างทั้งหมด';

  @override
  String get navigationStyle => 'รูปแบบการนำทาง';

  @override
  String get topBar => 'ท็อปบาร์';

  @override
  String get leftSidebar => 'แถบด้านข้างซ้าย';

  @override
  String get showShuffleButton => 'แสดงปุ่มสุ่ม';

  @override
  String get showGenresButton => 'ปุ่มแสดงประเภท';

  @override
  String get showFavoritesButton => 'แสดงปุ่มรายการโปรด';

  @override
  String get showLiveTvButton => 'แสดงปุ่มทีวีสด';

  @override
  String get showDownloadsButton => 'แสดงปุ่มดาวน์โหลด';

  @override
  String get showLibrariesInButton => 'แสดงไลบรารีในแถบเครื่องมือ';

  @override
  String get showLibrariesIndividually => 'แสดงคลังสื่อแยกแต่ละรายการ';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'แสดงคลังสื่อแต่ละรายการเป็นปุ่มแยกในแถบนำทางแทนการรวมไว้ในเมนูคลังสื่อ';

  @override
  String get navbarAlwaysExpanded => 'แสดงชื่อเมนูบนแถบนำทางเสมอ';

  @override
  String get showSeerrButton => 'แสดงปุ่ม Seerr';

  @override
  String get navbarOpacity => 'ความทึบของแถบนำทาง';

  @override
  String get navbarColor => 'สีของแถบนำทาง';

  @override
  String get mediaBarOverlayColor => 'สีโอเวอร์เลย์';

  @override
  String get mediaBarOverlayOpacity => 'ความทึบโอเวอร์เลย์';

  @override
  String get gray => 'สีเทา';

  @override
  String get darkBlue => 'สีน้ำเงินเข้ม';

  @override
  String get purple => 'สีม่วง';

  @override
  String get teal => 'นกเป็ดน้ำ';

  @override
  String get navy => 'กองทัพเรือ';

  @override
  String get charcoal => 'ถ่าน';

  @override
  String get brown => 'สีน้ำตาล';

  @override
  String get darkRed => 'สีแดงเข้ม';

  @override
  String get darkGreen => 'สีเขียวเข้ม';

  @override
  String get slate => 'กระดานชนวน';

  @override
  String get indigo => 'คราม';

  @override
  String get libraryDisplay => 'การแสดงห้องสมุด';

  @override
  String get posterLabel => 'โปสเตอร์';

  @override
  String get thumbnailLabel => 'ภาพขนาดย่อ';

  @override
  String get bannerLabel => 'แบนเนอร์';

  @override
  String get overridePerLibrarySettings => 'แทนที่การตั้งค่าต่อไลบรารี';

  @override
  String get applyImageTypeToAllLibraries => 'ใช้ประเภทรูปภาพกับไลบรารีทั้งหมด';

  @override
  String get multiServerLibraries => 'ไลบรารีหลายเซิร์ฟเวอร์';

  @override
  String get showLibrariesFromAllServers =>
      'แสดงไลบรารีจากเซิร์ฟเวอร์ที่เชื่อมต่อทั้งหมด';

  @override
  String get mergeLibrariesByType => 'รวมคลังสื่อภาพยนตร์และรายการทีวี';

  @override
  String get mergeLibrariesByTypeDescription =>
      'เมื่อเปิดใช้คลังสื่อหลายเซิร์ฟเวอร์ จะรวมคลังสื่อของทุกเซิร์ฟเวอร์เป็นคลังภาพยนตร์ 1 คลังและคลังรายการทีวี 1 คลัง รายการที่มีอยู่ในหลายเซิร์ฟเวอร์จะแสดงเพียงครั้งเดียว.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีใน $count เซิร์ฟเวอร์',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'ไม่ได้เปลี่ยนแปลงบน $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'เพิ่มล่าสุดและเผยแพร่ล่าสุด';

  @override
  String get hideWatchedInRecentRows => 'ซ่อนรายการที่ดูแล้ว';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'ซ่อนเนื้อหาที่ดูแล้วจากแถวเพิ่มล่าสุดและเผยแพร่ล่าสุดบนหน้าแรก.';

  @override
  String get mergeRecentRowsByType => 'รวมแถวล่าสุดตามประเภท';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'รวมคลังสื่อประเภทเดียวกันที่แยกกันไว้ในแถวเพิ่มล่าสุดและเผยแพร่ล่าสุดบนหน้าแรก.';

  @override
  String get libraryView => 'มุมมองคลังสื่อ';

  @override
  String get libraryStyle => 'สไตล์คลังสื่อวิดีโอ';

  @override
  String get libraryStyleDescription =>
      'แบบคลาสสิกเป็นส่วนหัวดั้งเดิมที่มีปุ่มไอคอน แบบโมเดิร์นจะรวมช่องค้นหาและปุ่มเรียงลำดับ จัดกลุ่ม และตัวกรองที่มีป้ายชื่อไว้ในแถบเดียว แบบตรึงขอบจะย้ายปุ่มควบคุมและตัวอักษรไปไว้ในแผงด้านข้าง.';

  @override
  String get libraryStyleDescriptionPhone =>
      'แบบคลาสสิกเป็นส่วนหัวดั้งเดิมที่มีปุ่มไอคอน แบบโมเดิร์นจะเพิ่มตัวเลือกเรียงลำดับ จัดกลุ่ม และตัวกรองที่มีป้ายชื่อไว้ใต้ช่องค้นหา แบบตรึงขอบจะเก็บปุ่มควบคุมไว้ในแถบด้านล่างของหน้าจอ.';

  @override
  String get libraryStyleClassic => 'คลาสสิก';

  @override
  String get libraryStyleModern => 'โมเดิร์น';

  @override
  String get libraryStyleDocked => 'ติดขอบล่าง';

  @override
  String get bookLibraryStyle => 'รูปแบบคลังหนังสือ';

  @override
  String get bookLibraryStyleDescription =>
      'Classic คือชั้นวางดั้งเดิมใต้เรื่องแนะนำ Reading Room แสดงสิ่งที่คุณกำลังอ่านอยู่บนการ์ดขนาดใหญ่ไว้ด้านบน Bookstore ให้เลือกดูทั้งคลังสื่อในรูปแบบตาราง.';

  @override
  String get bookLibraryStyleClassic => 'คลาสสิก';

  @override
  String get bookLibraryStyleReadingRoom => 'ห้องอ่านหนังสือ';

  @override
  String get bookLibraryStyleBookstore => 'ร้านหนังสือ';

  @override
  String get musicLibraryStyle => 'รูปแบบคลังเพลง';

  @override
  String get musicLibraryStyleDescription =>
      'Classic คือแถวดั้งเดิมใต้การ์ดกลับไปฟังต่อ Quick Access เริ่มต้นด้วยตารางอัลบั้มและเพลย์ลิสต์ล่าสุดของคุณ Immersive เน้นอัลบั้มที่คุณกำลังฟังอยู่เป็นหลัก.';

  @override
  String get musicLibraryStyleClassic => 'คลาสสิก';

  @override
  String get musicLibraryStyleQuickAccess => 'เข้าถึงด่วน';

  @override
  String get musicLibraryStyleImmersive => 'เต็มตา';

  @override
  String get jumpBackIn => 'กลับมาฟังต่อ';

  @override
  String get yourPlaylists => 'เพลย์ลิสต์ของคุณ';

  @override
  String get fromThisAlbum => 'จากอัลบั้มนี้';

  @override
  String get searchMusic => 'ค้นหาเพลง';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ซีรีส์',
      one: '1 ซีรีส์',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'กำลังอ่าน/ฟัง $count รายการ';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดูทั้งหมด $count เล่ม',
      one: 'ดู 1 เล่ม',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'ค้นหาหนังสือ';

  @override
  String get libraryShowLabel => 'แสดง';

  @override
  String get libraryAToZ => 'A ถึง Z';

  @override
  String get libraryJumpToLetter => 'ข้ามไปยังตัวอักษร';

  @override
  String get groupItemsIntoCollections => 'จัดกลุ่มรายการเป็นคอลเลกชัน';

  @override
  String get hideCollectionAssociatedItems =>
      'ซ่อนรายการในคลังที่อยู่ในคอลเลกชันขณะเรียกดูคลังสื่อ';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'ประกาศเกี่ยวกับการจัดกลุ่มคลังสื่อ';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'หากต้องการใช้การตั้งค่านี้ โปรดตรวจสอบว่าได้เปิดการตั้งค่าคลังสื่อ \"Group movies into collections\" และ/หรือ \"Group shows into collections\" ในการตั้งค่าการแสดงผลของคลังสื่อบนเซิร์ฟเวอร์ Jellyfin หรือ Emby ของคุณแล้ว';

  @override
  String get libraryVisibility => 'การมองเห็นห้องสมุด';

  @override
  String get libraryVisibilityDescription =>
      'สลับการเปิดเผยหน้าแรกต่อห้องสมุด รีสตาร์ท Moonfin เพื่อให้การเปลี่ยนแปลงมีผล';

  @override
  String get showInNavigation => 'แสดงในการนำทาง';

  @override
  String get showInLatestMedia => 'แสดงในสื่อใหม่ล่าสุด';

  @override
  String get libraryOrder => 'ลำดับคลังสื่อ';

  @override
  String get libraryOrderSubtitle => 'เลือกลำดับของคลังสื่อ';

  @override
  String get libraryOrderDescription =>
      'คลังสื่อของคุณจะแสดงตามลำดับนี้ในสื่อของฉัน แถวรายการที่เพิ่มล่าสุด และแถบนำทาง โดยลำดับนี้จะบันทึกไว้ในบัญชีเซิร์ฟเวอร์ของคุณ เพื่อให้แอปอื่นที่คุณเข้าสู่ระบบนำไปใช้ด้วย.';

  @override
  String get libraryOrderTvHint =>
      'กดซ้ายหรือขวาเพื่อย้ายคลังสื่อที่เลือกอยู่.';

  @override
  String get libraryOrderSaveFailed => 'ไม่สามารถบันทึกลำดับคลังสื่อได้';

  @override
  String get sourceLibraries => 'ไลบรารีต้นทาง';

  @override
  String get sourceCollections => 'แหล่งรวบรวม';

  @override
  String get excludedGenres => 'ประเภทที่ยกเว้น';

  @override
  String get selectAll => 'เลือกทั้งหมด';

  @override
  String itemsSelected(int count) {
    return '$count เลือกแล้ว';
  }

  @override
  String get mediaBar => 'แถบมีเดีย';

  @override
  String get mediaSources => 'แหล่งสื่อ';

  @override
  String get behavior => 'พฤติกรรม';

  @override
  String get seconds => 'วินาที';

  @override
  String get mediaBarMode => 'สไตล์มีเดียบาร์';

  @override
  String get mediaBarModeDescription =>
      'เลือกระหว่าง Moonfin, MakD หรือปิดแถบสื่อ';

  @override
  String get peekHomeRows => 'แสดงแถวหน้าแรกบางส่วน';

  @override
  String get peekHomeRowsDescription =>
      'แสดงครึ่งบนของแถวแรกบริเวณขอบล่างของแถบสื่อ';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'หมากดี';

  @override
  String get mediaBarModeOff => 'ปิด';

  @override
  String get mediaBarModeBookshelf => 'ชั้นหนังสือ';

  @override
  String get mediaBarModeGallery => 'แกลเลอรี';

  @override
  String get mediaBarModeBanner => 'แบนเนอร์';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'เปิดใช้งานแถบสื่อ';

  @override
  String get showFeaturedContentSlideshow =>
      'แสดงสไลด์โชว์เนื้อหาเด่นบนหน้าแรก';

  @override
  String get contentType => 'ประเภทเนื้อหา';

  @override
  String get mediaBarSourceType => 'แหล่งที่มา';

  @override
  String get mediaBarSourceRandom => 'สุ่ม';

  @override
  String get mediaBarSortOrder => 'ลำดับการเรียง';

  @override
  String get mediaBarSortOrderDescription => 'ลำดับการแสดงสไลด์แถบสื่อที่เลือก';

  @override
  String get mediaBarSortDefault => 'ค่าเริ่มต้นของแหล่งที่มา';

  @override
  String get mediaBarSortRandom => 'สุ่ม';

  @override
  String get mediaBarSortDateAddedNewest => 'วันที่เพิ่ม (ใหม่สุดก่อน)';

  @override
  String get mediaBarSortDateAddedOldest => 'วันที่เพิ่ม (เก่าสุดก่อน)';

  @override
  String get mediaBarSortReleaseDateNewest => 'วันที่เผยแพร่ (ใหม่สุดก่อน)';

  @override
  String get mediaBarSortReleaseDateOldest => 'วันที่เผยแพร่ (เก่าสุดก่อน)';

  @override
  String get mediaBarNewReleaseBanner => 'แบนเนอร์รายการมาใหม่';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'ระยะเวลาหลังตอนออกอากาศที่ยังคงนับว่าเป็นตอนใหม่.';

  @override
  String get mediaBarNewSeries => 'ซีรีส์ใหม่';

  @override
  String get mediaBarNewSeason => 'ซีซันใหม่';

  @override
  String get mediaBarNewEpisode => 'ตอนใหม่';

  @override
  String get mediaBarNewEpisodes => 'ตอนใหม่';

  @override
  String get mediaBarNewMovie => 'ภาพยนตร์ใหม่';

  @override
  String get mediaBarNewReleasesSection => 'ออกใหม่';

  @override
  String get mediaBarSourceNewReleasesAll => 'ออกใหม่';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'ติดป้ายกำกับให้กับซีรีส์ ซีซัน ตอน และภาพยนตร์ใหม่.';

  @override
  String get mediaBarNewReleaseKinds => 'ป้ายกำกับ';

  @override
  String get mediaBarNewEpisodeDays => 'ช่วงเวลานับเป็นตอนใหม่';

  @override
  String get mediaBarNewMovieDays => 'ช่วงเวลานับเป็นภาพยนตร์ใหม่';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'ระยะเวลาที่ภาพยนตร์ยังคงนับว่าใหม่หลังออกฉาย ภาพยนตร์ที่ฉายโรงมักมาถึงเซิร์ฟเวอร์หลังวันฉายไประยะหนึ่ง จึงควรตั้งไว้นานกว่าตอนทั่วไป.';

  @override
  String get mediaBarNewMovieDetail => 'แสดงคำโปรย';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'แสดงคำโปรยของภาพยนตร์ไว้ใต้ป้าย \"ภาพยนตร์ใหม่\" หากไม่มีคำโปรย จะแสดงเฉพาะป้ายอย่างเดียว.';

  @override
  String get mediaBarFollowedFirst => 'ซีรีส์ที่ติดตามขึ้นก่อน';

  @override
  String get mediaBarFollowedFirstDescription =>
      'ซีรีส์ที่คุณเริ่มดูแล้วหรือตั้งเป็นรายการโปรดจะแสดงก่อน.';

  @override
  String get moviesAndTvShows => 'ภาพยนตร์และรายการทีวี';

  @override
  String get moviesOnly => 'ภาพยนตร์เท่านั้น';

  @override
  String get tvShowsOnly => 'รายการทีวีเท่านั้น';

  @override
  String get itemCount => 'จำนวนรายการ';

  @override
  String get noneSelected => 'ไม่มีการเลือกเลย';

  @override
  String get noneExcluded => 'ไม่มีการยกเว้น';

  @override
  String get autoAdvance => 'ออโต้แอดวานซ์';

  @override
  String get autoAdvanceSlides => 'เลื่อนไปยังสไลด์ถัดไปโดยอัตโนมัติ';

  @override
  String get autoAdvanceInterval => 'ช่วงเวลาล่วงหน้าอัตโนมัติ';

  @override
  String get trailerPreview => 'ตัวอย่างตัวอย่าง';

  @override
  String get autoPlayTrailers =>
      'เล่นตัวอย่างอัตโนมัติในแถบสื่อหลังจากผ่านไป 3 วินาที';

  @override
  String get trailerAudio => 'เสียงตัวอย่าง';

  @override
  String get enableTrailerAudio => 'เปิดเสียงสำหรับตัวอย่างในแถบสื่อ';

  @override
  String get trailerVolume => 'ระดับเสียงตัวอย่าง';

  @override
  String get trailerVolumeDescription => 'ระดับเสียงของตัวอย่างในแถบสื่อ';

  @override
  String get trailerCaptions => 'คำบรรยายวิดีโอตัวอย่าง';

  @override
  String get trailerCaptionsDescription => 'แสดงคำบรรยายบนตัวอย่าง YouTube';

  @override
  String get episodePreview => 'ดูตัวอย่างตอน';

  @override
  String get mediaPreview => 'การแสดงตัวอย่างสื่อ';

  @override
  String get episodePreviewDescription =>
      'เล่นตัวอย่างอินไลน์ 30 วินาทีบนการ์ดที่โฟกัส โฮเวอร์ หรือกดค้าง';

  @override
  String get mediaPreviewDescription =>
      'เล่นตัวอย่างอินไลน์ 30 วินาทีบนการ์ดที่โฟกัส โฮเวอร์ หรือกดค้าง';

  @override
  String get previewAudio => 'ดูตัวอย่างเสียง';

  @override
  String get enablePreviewAudio =>
      'เปิดใช้งานเสียงสำหรับตัวอย่างและตัวอย่างตอน';

  @override
  String get previewVolume => 'ระดับเสียงตัวอย่าง';

  @override
  String get previewVolumeDescription =>
      'ความดังของเสียงตัวอย่างสื่อที่เล่นบนการ์ด';

  @override
  String get latestMedia => 'สื่อล่าสุด';

  @override
  String get recentlyReleased => 'เพิ่งเปิดตัว';

  @override
  String get recentlyReleasedSeriesType => 'เรียงลำดับซีรีส์ที่ออกใหม่';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'เรียงลำดับแถวซีรีส์ที่ออกใหม่บนหน้าแรกตามวันออกอากาศของซีรีส์ ซีซันล่าสุด หรือตอนล่าสุด';

  @override
  String get myMedia => 'สื่อของฉัน';

  @override
  String get myMediaSmall => 'สื่อของฉัน (เล็ก)';

  @override
  String get continueWatching => 'ดูต่อ';

  @override
  String get resumeAudio => 'เล่นเสียงต่อ';

  @override
  String get resumeBooks => 'หนังสือประวัติย่อ';

  @override
  String get activeRecordings => 'การบันทึกที่ใช้งานอยู่';

  @override
  String get playlists => 'เพลย์ลิสต์';

  @override
  String get liveTV => 'รายการสดทางทีวี';

  @override
  String get favoriteChannels => 'ช่องโปรด';

  @override
  String get resetToDefaults => 'รีเซ็ตเป็นค่าเริ่มต้น';

  @override
  String get homeRowPosterSize => 'ขนาดโปสเตอร์แถวบ้าน';

  @override
  String get configureImageTypeForEachRow =>
      'กำหนดค่าประเภทรูปภาพสำหรับแถวหลักที่เปิดใช้งานแต่ละแถว';

  @override
  String get mergeContinueWatchingAndNextUp => 'รวมดูต่อและถัดไป';

  @override
  String get combineBothRows => 'รวมทั้งสองแถวเป็นส่วนบ้านเดียว';

  @override
  String get continueWatchingDefaultAction => 'การทำงานเริ่มต้น';

  @override
  String get continueWatchingDefaultActionDescription =>
      'กำหนดการทำงานเมื่อเลือกรายการในแถวดูต่อหรือรายการถัดไป';

  @override
  String get goToDetailsScreen => 'ดูรายละเอียด';

  @override
  String get playImmediately => 'เล่นทันที';

  @override
  String get nextUpMaxDays => 'จำนวนวันสูงสุดในรายการถัดไป';

  @override
  String get nextUpMaxDaysDescription =>
      'ระยะเวลาที่ซีรีส์จะแสดงในรายการถัดไปหลังจากดูครั้งล่าสุด';

  @override
  String daysValue(int days) {
    return '$days วัน';
  }

  @override
  String get fullScreenRows => 'แถวหน้าแรกแบบขยาย';

  @override
  String get fullScreenRowsDescription =>
      'จำกัดแถวหน้าแรกให้เหลือ 1 แถวต่อหน้าจอ';

  @override
  String get homeRowsPadding => 'ระยะห่างแถว';

  @override
  String get homeRowsPaddingDescription =>
      'ปรับแต่งระยะห่างระหว่างแถวในหน้าแรก';

  @override
  String get homeRowsPaddingClassic => 'ระยะห่างแถวแบบคลาสสิก';

  @override
  String get homeRowsPaddingModern => 'ระยะห่างแถวแบบโมเดิร์น';

  @override
  String get homeRowsGenresAndStudios => 'ประเภทและสตูดิโอ';

  @override
  String get homeRowsExternalLists => 'รายการภายนอก';

  @override
  String get homeRowsStreamingServices => 'บริการสตรีมมิง';

  @override
  String get perRowSettings => 'การตั้งค่าต่อแถว';

  @override
  String get autoLogin => 'เข้าสู่ระบบอัตโนมัติ';

  @override
  String get lastUser => 'ผู้ใช้คนสุดท้าย';

  @override
  String get currentUser => 'ผู้ใช้ปัจจุบัน';

  @override
  String get alwaysAuthenticate => 'ตรวจสอบสิทธิ์เสมอ';

  @override
  String get requirePasswordWithToken =>
      'ต้องใช้รหัสผ่านแม้จะมีโทเค็นที่เก็บไว้';

  @override
  String get confirmExit => 'ยืนยันการออก';

  @override
  String get showConfirmationBeforeExiting => 'แสดงการยืนยันก่อนออก';

  @override
  String get blockContentWithRatings => 'บล็อกเนื้อหาที่มีการให้คะแนนต่อไปนี้:';

  @override
  String get noContentRatingsFound =>
      'ยังไม่พบการให้คะแนนเนื้อหาบนเซิร์ฟเวอร์นี้';

  @override
  String get couldNotLoadServerRatings =>
      'ไม่สามารถโหลดการให้คะแนนของเซิร์ฟเวอร์ แสดงการให้คะแนนที่บันทึกไว้เท่านั้น';

  @override
  String get couldNotRefreshRatings =>
      'ไม่สามารถรีเฟรชการให้คะแนนจากเซิร์ฟเวอร์ได้ กำลังแสดงคะแนนที่บันทึกไว้';

  @override
  String get enablePinCode => 'เปิดใช้งานรหัส PIN';

  @override
  String get pinSynced => 'ซิงก์ PIN แล้ว';

  @override
  String get pinResetFailed =>
      'ไม่สามารถล้าง PIN บนเซิร์ฟเวอร์ได้ หากยังตั้งไว้อยู่ ให้ติดต่อผู้ดูแลเซิร์ฟเวอร์เพื่อลบออก.';

  @override
  String get requirePinToAccess => 'ต้องใช้ PIN เพื่อเข้าถึงบัญชีของคุณ';

  @override
  String get changePin => 'เปลี่ยนรหัส PIN';

  @override
  String get setNewPinCode => 'ตั้งรหัส PIN ใหม่';

  @override
  String get removePin => 'ลบ PIN';

  @override
  String get removePinProtection => 'ลบการป้องกันรหัส PIN';

  @override
  String get screensaver => 'สกรีนเซฟเวอร์';

  @override
  String get inAppScreensaver => 'สกรีนเซฟเวอร์ในแอป';

  @override
  String get enableBuiltInScreensaver => 'เปิดใช้งานสกรีนเซฟเวอร์ในตัว';

  @override
  String get mode => 'โหมด';

  @override
  String get libraryArt => 'ห้องสมุดศิลปะ';

  @override
  String get logo => 'โลโก้';

  @override
  String get clock => 'นาฬิกา';

  @override
  String get timeout => 'หมดเวลา';

  @override
  String minutesShort(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get dimmingLevel => 'ระดับการหรี่แสง';

  @override
  String get screensaverDuringAudio => 'แสดงระหว่างเล่นเพลงและหนังสือเสียง';

  @override
  String get screensaverDuringAudioDescription =>
      'ให้ภาพพักหน้าจอทำงานระหว่างเล่นเสียง เพื่อไม่ให้ภาพปกค้างอยู่บนจอนานหลายชั่วโมง.';

  @override
  String get sleepAfterIdle => 'ให้ทีวีพักเครื่องหลังจาก';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'ปิด Moonfin เมื่อไม่มีการกดปุ่มตามระยะเวลานี้ เพื่อให้ภาพพักหน้าจอและตัวตั้งเวลาปิดเครื่องของทีวีทำงานต่อ โดยรายการที่หยุดชั่วคราวจะถูกหยุดก่อนเพื่อบันทึกจุดเล่นต่อไว้.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'หากไม่มีการกดปุ่มตามระยะเวลานี้ ระบบจะคืนหน้าจอให้กับภาพพักหน้าจอและการตั้งค่าพักเครื่องของ Apple TV โดย Moonfin จะยังเปิดอยู่ คุณจึงใช้งานต่อจากจุดที่ค้างไว้ได้ทันที.';

  @override
  String get maxAgeRating => 'เรตติ้งอายุสูงสุด';

  @override
  String get any => 'ใดๆ';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'ต้องมีการจัดระดับอายุ';

  @override
  String get onlyShowRatedContent => 'แสดงเฉพาะเนื้อหาที่ได้รับการจัดอันดับ';

  @override
  String get displayClockDuringScreensaver => 'แสดงนาฬิการะหว่างสกรีนเซฟเวอร์';

  @override
  String get clockModeStatic => 'อยู่กับที่';

  @override
  String get clockModeBouncing => 'เคลื่อนไปมา';

  @override
  String get screensaverGeneralSettings => 'การตั้งค่าทั่วไป';

  @override
  String get screensaverVisualComponents => 'องค์ประกอบภาพ';

  @override
  String get screensaverLibraryContent => 'เนื้อหาในคลังสื่อ';

  @override
  String get screensaverBackdrop => 'ฉากหลัง';

  @override
  String get screensaverBackdropBlack => 'สีดำ';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'สงบ';

  @override
  String get screensaverBackdropNeonPulse => 'นีออนพัลส์';

  @override
  String get screensaverBackdropAurora => 'ออโรรา';

  @override
  String get screensaverAdditionalComponent => 'องค์ประกอบเพิ่มเติม';

  @override
  String get screensaverComponentMoonfinLogo => 'โลโก้ Moonfin';

  @override
  String get screensaverComponentRunner => 'นักวิ่ง';

  @override
  String get screensaverComponentMovement => 'การเคลื่อนไหวขององค์ประกอบ';

  @override
  String get screensaverComponentPosition => 'ตำแหน่งขององค์ประกอบ';

  @override
  String get screensaverComponentSize => 'ขนาดขององค์ประกอบ';

  @override
  String get screensaverSourceLibrariesDefault => 'ทั้งหมด (ค่าเริ่มต้น)';

  @override
  String get rottenTomatoesCritics => 'มะเขือเทศเน่า (นักวิจารณ์)';

  @override
  String get rottenTomatoesAudience => 'มะเขือเทศเน่า (ผู้ชม)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'ริติค';

  @override
  String get metacriticUser => 'ริติค (ผู้ใช้)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ตู้จดหมายd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'การให้คะแนนของชุมชน';

  @override
  String get ratings => 'การให้คะแนน';

  @override
  String get additionalRatings => 'การให้คะแนนเพิ่มเติม';

  @override
  String get mdblistWatchingNow => 'กำลังดูบน MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'กำลังดู $count คน';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'กำลังดูอยู่ $users คน · ภาพยนตร์ $movies เรื่อง · ซีรีส์ $shows เรื่อง';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'ดูแล้ววันนี้ $users คน · ภาพยนตร์ $movies เรื่อง · ซีรีส์ $shows เรื่อง';
  }

  @override
  String get showMdbListAndTmdbRatings => 'แสดงการให้คะแนน MDBList และ TMDB';

  @override
  String get ratingLabels => 'ป้ายกำกับการให้คะแนน';

  @override
  String get showLabelsNextToIcons => 'แสดงป้ายกำกับถัดจากไอคอนการให้คะแนน';

  @override
  String get ratingBadges => 'ป้ายเรตติ้ง';

  @override
  String get showDecorativeBadges => 'แสดงป้ายตกแต่งด้านหลังเรตติ้ง';

  @override
  String get episodeRatings => 'การให้คะแนนตอน';

  @override
  String get showRatingsOnEpisodes => 'แสดงเรตติ้งในแต่ละตอน';

  @override
  String get ratingSources => 'แหล่งที่มาของการให้คะแนน';

  @override
  String get ratingSourcesDescription =>
      'เปิดใช้งานและจัดลำดับแหล่งการให้คะแนนที่แสดงทั่วทั้งแอปใหม่';

  @override
  String get pluginDetected => 'ตรวจพบปลั๊กอิน';

  @override
  String get pluginNotDetected => 'ตรวจไม่พบปลั๊กอิน';

  @override
  String get pluginNotDetectedDescription =>
      'ตรวจไม่พบปลั๊กอินของเซิร์ฟเวอร์ในขณะนี้ การตั้งค่าในเครื่องยังคงใช้ค่าที่บันทึกไว้หรือค่าเริ่มต้นในตัว';

  @override
  String get moonbaseAddress => 'ที่อยู่ Moonbase';

  @override
  String get pluginConnected => 'เชื่อมต่อแล้ว';

  @override
  String pluginConnectedVersion(String version) {
    return 'เชื่อมต่อแล้ว เวอร์ชัน $version';
  }

  @override
  String get pluginSyncOn => 'ซิงก์เปิดอยู่';

  @override
  String get pluginSyncOff => 'ซิงก์ปิดอยู่';

  @override
  String get syncProfileDescription =>
      'อุปกรณ์นี้จะซิงก์กับโปรไฟล์ที่คุณเลือกไว้จนกว่าจะเปลี่ยนไปเลือกโปรไฟล์อื่น.';

  @override
  String get profileAppliesEverywhere => 'มีผลกับทุกส่วน';

  @override
  String get profileOverridesGlobal => 'แทนที่การตั้งค่าส่วนกลาง';

  @override
  String get profileThisDevice => 'อุปกรณ์นี้';

  @override
  String get profileLoad => 'โหลด';

  @override
  String get profileLoadSubtitle => 'จากเซิร์ฟเวอร์มายังอุปกรณ์นี้';

  @override
  String get profileSaveSubtitle => 'จากอุปกรณ์นี้ไปยังเซิร์ฟเวอร์';

  @override
  String resetNamedProfile(String profile) {
    return 'รีเซ็ตโปรไฟล์ $profile';
  }

  @override
  String get recentRequests => 'คำขอล่าสุด';

  @override
  String get recentlyAdded => 'เพิ่งเพิ่มเข้ามา';

  @override
  String get trending => 'กำลังมาแรง';

  @override
  String get popularMovies => 'ภาพยนตร์ยอดนิยม';

  @override
  String get movieGenres => 'ประเภทภาพยนตร์';

  @override
  String get upcomingMovies => 'ภาพยนตร์ที่จะเกิดขึ้น';

  @override
  String get studios => 'สตูดิโอ';

  @override
  String get popularSeries => 'ซีรีย์ยอดนิยม';

  @override
  String get seriesGenres => 'ประเภทซีรีส์';

  @override
  String get upcomingSeries => 'ซีรี่ส์ที่กำลังจะมาถึง';

  @override
  String get networks => 'เครือข่าย';

  @override
  String get tags => 'แท็ก';

  @override
  String get genresAndTags => 'ประเภทและแท็ก';

  @override
  String get seerrDiscoveryRows => 'แถวสำรวจของ Seerr';

  @override
  String get seerrDiscoverSliders => 'แถบเลื่อนหน้าสำรวจ Seerr';

  @override
  String get yourWatchlist => 'รายการที่จะดูของคุณ';

  @override
  String get resetRowsToDefaults => 'รีเซ็ตแถวเป็นค่าเริ่มต้น';

  @override
  String get enableSeerr => 'เปิดใช้งาน Seerr';

  @override
  String get showSeerrInNavigation =>
      'แสดง Seerr ในการนำทาง (ต้องใช้ปลั๊กอินเซิร์ฟเวอร์)';

  @override
  String get seerrUnavailable =>
      'ไม่พร้อมใช้งานเนื่องจากการรองรับปลั๊กอินเซิร์ฟเวอร์ Seerr ถูกปิดใช้งาน';

  @override
  String get nsfwFilter => 'ตัวกรอง NSFW';

  @override
  String get hideAdultContent => 'ซ่อนเนื้อหาสำหรับผู้ใหญ่ในผลลัพธ์';

  @override
  String get showMissingCollectionItems => 'แสดงรายการที่ขาดในคอลเลกชัน';

  @override
  String get showMissingCollectionItemsDesc =>
      'รวมรายการที่ยังไม่มีในหน้าคอลเลกชัน';

  @override
  String get showSeerrAvailabilityBadges =>
      'แสดงป้ายสถานะความพร้อมใช้งาน Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'แสดงสถานะ Seerr บนโปสเตอร์และซีซันทั่วทั้งแอป';

  @override
  String get seerrBadgeStyle => 'รูปแบบป้ายสถานะ';

  @override
  String get seerrBadgeStyleDescription =>
      'ป้ายสถานะจะแสดงจุดของ Seerr ที่มุมโปสเตอร์ ส่วนแบนเนอร์จะแสดงสถานะพาดด้านบนของโปสเตอร์.';

  @override
  String get seerrBadgeStyleBadge => 'ป้ายสถานะ';

  @override
  String get seerrNotificationsSection => 'การแจ้งเตือน';

  @override
  String get seerrNotifyNewRequestsTitle => 'แจ้งเตือนคำขอใหม่';

  @override
  String get seerrNotifyNewRequestsSubtitle => 'แจ้งเตือนฉันเมื่อมีคนส่งคำขอ';

  @override
  String get seerrNotifyLibraryAddedTitle => 'อัปเดตคำขอ';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'อนุมัติ ปฏิเสธ และเพิ่มลงคลังสื่อของคุณ';

  @override
  String get seerrNotifyIssuesTitle => 'อัปเดตปัญหา';

  @override
  String get seerrNotifyIssuesSubtitle => 'ปัญหาใหม่ การตอบกลับ และการแก้ไข';

  @override
  String get seerrNotifyNewMediaTitle => 'การเพิ่มสื่อใหม่';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'รายการใหม่ทั้งหมดที่เพิ่มเข้าคลังสื่อของเซิร์ฟเวอร์';

  @override
  String get seerrTestNotification => 'ส่งการแจ้งเตือนทดสอบ';

  @override
  String get seerrTestNotificationDesc =>
      'ตรวจสอบการส่งการแจ้งเตือนแบบพุชในแอปและเบื้องหลัง';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อุปกรณ์ $countString เครื่อง',
      one: 'อุปกรณ์ 1 เครื่อง',
    );
    return 'ส่งไปยัง$_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'ส่งการแจ้งเตือนในแอปแล้ว แต่ไม่ได้เปิดการแจ้งเตือนแบบพุชของเซิร์ฟเวอร์.';

  @override
  String get seerrTestNotificationFailed => 'ส่งการแจ้งเตือนทดสอบไม่สำเร็จ';

  @override
  String get seerrPushServerStatus => 'พุชของเซิร์ฟเวอร์';

  @override
  String get seerrPushDeviceStatus => 'พุชของอุปกรณ์';

  @override
  String get seerrPushDeviceRegistered => 'ลงทะเบียนแล้ว';

  @override
  String get seerrPushDeviceNotRegistered => 'ยังไม่ได้ลงทะเบียน';

  @override
  String get notificationsTitle => 'การแจ้งเตือน';

  @override
  String get notificationsSettingsSubtitle =>
      'การแจ้งเตือนจากเซิร์ฟเวอร์ ช่วงเวลางดแจ้งเตือน และประวัติ';

  @override
  String get notificationsSeerrLink =>
      'เลือกการแจ้งเตือนเกี่ยวกับคำขอ ปัญหา และคลังสื่อที่ต้องการรับ';

  @override
  String get notificationsLibrarySection => 'ไลบรารี';

  @override
  String get notificationsNewEpisodes => 'ตอนใหม่';

  @override
  String get notificationsNewEpisodesDescription =>
      'แจ้งเตือนภาพยนตร์เสมอ ส่วนซีรีส์ที่คุณดูคือเรื่องที่คุณเพิ่มในรายการโปรดหรือเริ่มดูแล้ว.';

  @override
  String get notificationsNewEpisodesAll => 'ซีรีส์ทั้งหมด';

  @override
  String get notificationsNewEpisodesWatching => 'เฉพาะซีรีส์ที่ฉันดู';

  @override
  String get notificationsRecordings => 'รายการบันทึก';

  @override
  String get notificationsRecordingsSubtitle =>
      'เมื่อการบันทึกที่ตั้งเวลาไว้เสร็จสิ้นหรือล้มเหลว';

  @override
  String get notificationsOtherSection => 'อื่น';

  @override
  String get quietHours => 'ช่วงเวลางดแจ้งเตือน';

  @override
  String get quietHoursSubtitle =>
      'พักการแจ้งเตือนบนโทรศัพท์ไว้แล้วส่งสรุปครั้งเดียวเมื่อหมดช่วงเวลา';

  @override
  String get quietHoursStart => 'เริ่มต้น';

  @override
  String get quietHoursEnd => 'สิ้นสุด';

  @override
  String get notificationHistory => 'ประวัติการแจ้งเตือน';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยังไม่ได้อ่าน $countString รายการ',
      one: 'ยังไม่ได้อ่าน 1 รายการ',
      zero: 'ไม่มีรายการที่ยังไม่ได้อ่าน',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'ยังไม่มีการแจ้งเตือน';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อุปกรณ์ $countString เครื่อง',
      one: 'อุปกรณ์ 1 เครื่อง',
    );
    return 'ส่งไปยัง$_temp0.';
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
      other: 'อุปกรณ์ $countString เครื่องไม่ได้ลงทะเบียนแล้วและถูกลบออก',
      one: 'อุปกรณ์ 1 เครื่องไม่ได้ลงทะเบียนแล้วและถูกลบออก',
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
      other: 'ติดต่ออุปกรณ์ $countString เครื่องไม่ได้',
      one: 'ติดต่ออุปกรณ์ 1 เครื่องไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'ส่งการแจ้งเตือนในแอปแล้ว แต่ไม่มีอุปกรณ์ที่ลงทะเบียนรับการแจ้งเตือนแบบพุช.';

  @override
  String get notificationChannelGeneral => 'ทั่วไป';

  @override
  String get notificationChannelRequests => 'คำขอใหม่';

  @override
  String get notificationChannelRequestUpdates => 'อัปเดตคำขอ';

  @override
  String get notificationChannelIssues => 'ปัญหา';

  @override
  String get notificationChannelNewMedia => 'สื่อใหม่';

  @override
  String get notificationChannelReminders => 'การเตือนความจำ';

  @override
  String get notificationChannelMessages => 'ข้อความจากเซิร์ฟเวอร์';

  @override
  String get notificationChannelWatchParty => 'ปาร์ตี้ดูด้วยกัน';

  @override
  String get notificationChannelRecordings => 'รายการบันทึก';

  @override
  String loggedInAs(String username) {
    return 'เข้าสู่ระบบด้วย: $username';
  }

  @override
  String get discoverRows => 'หน้าสำรวจของ Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'เปิดแถวที่ต้องการแสดงบนหน้าหลักของ Seerr ลากเพื่อจัดลำดับ ลำดับที่กำหนดเองจะซิงค์กับ Moonbase';

  @override
  String get discoverRowsDescription =>
      'เปิดแถวที่ต้องการแสดงบนหน้าหลักของ Seerr ลากเพื่อจัดลำดับ ลำดับที่กำหนดเองจะซิงค์กับ Moonbase';

  @override
  String get enabled => 'เปิดใช้งาน';

  @override
  String get hidden => 'ที่ซ่อนอยู่';

  @override
  String get aboutTitle => 'เกี่ยวกับ';

  @override
  String versionValue(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get openSourceLicenses => 'ใบอนุญาตโอเพ่นซอร์ส';

  @override
  String get sourceCode => 'ซอร์สโค้ด';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'ตรวจสอบการอัปเดตทันที';

  @override
  String get checksLatestDesktopRelease =>
      'ตรวจสอบเดสก์ท็อปรุ่นล่าสุดสำหรับแพลตฟอร์มนี้';

  @override
  String get youAreUpToDate => 'คุณทันสมัยแล้ว';

  @override
  String get couldNotCheckForUpdates => 'ไม่สามารถตรวจสอบการอัปเดตได้ในขณะนี้';

  @override
  String get noCompatibleUpdate =>
      'ไม่พบแพ็คเกจการอัปเดตที่เข้ากันได้สำหรับแพลตฟอร์มนี้';

  @override
  String get updateChecksNotSupported =>
      'แพลตฟอร์มนี้ไม่รองรับการตรวจสอบการอัปเดต';

  @override
  String get updateNotificationsDisabled => 'การแจ้งเตือนการอัปเดตถูกปิดใช้งาน';

  @override
  String get pleaseWaitBeforeChecking => 'กรุณารอก่อนตรวจสอบอีกครั้ง';

  @override
  String get latestUpdateAlreadyShown => 'มีการแสดงการอัปเดตล่าสุดแล้ว';

  @override
  String get updateAvailable => 'อัปเดตพร้อมใช้งาน';

  @override
  String updateAvailableVersion(String version) {
    return 'มีการอัปเดต: v$version';
  }

  @override
  String get updateNotifications => 'อัปเดตการแจ้งเตือน';

  @override
  String get showWhenUpdatesAvailable => 'แสดงเมื่อมีการอัพเดต';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version ว่างแล้ว';
  }

  @override
  String get readReleaseNotes => 'อ่านบันทึกประจำรุ่น';

  @override
  String get downloadingUpdate => 'กำลังดาวน์โหลดอัปเดต...';

  @override
  String get updateDownloadFailed =>
      'การดาวน์โหลดอัปเดตล้มเหลว โปรดลองอีกครั้ง';

  @override
  String get openReleasesPage => 'เปิดหน้าการเผยแพร่';

  @override
  String get navigation => 'การนำทาง';

  @override
  String get watchedIndicatorsBackdrops => 'ตัวบ่งชี้ที่รับชม, ฉากหลัง';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'โฟกัสสี ตัวบ่งชี้ที่ดู ฉากหลัง';

  @override
  String get navbarStyleToolbarAppearance =>
      'สไตล์แถบนำทาง ปุ่มแถบเครื่องมือ ลักษณะที่ปรากฏ';

  @override
  String get featuredContentAppearance => 'เนื้อหาเด่น รูปลักษณ์ภายนอก';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ขีดจำกัดแคชรูปภาพ';

  @override
  String get clearImageCache => 'ล้างแคชรูปภาพ';

  @override
  String get imageCacheCleared => 'ล้างแคชรูปภาพแล้ว';

  @override
  String get clear => 'ล้าง';

  @override
  String get browse => 'เรียกดู';

  @override
  String get noResults => 'ไม่มีผลลัพธ์';

  @override
  String get seerrAvailableStatus => 'มีอยู่';

  @override
  String get seerrRequestedStatus => 'ร้องขอ';

  @override
  String get seerrDownloading => 'กำลังดาวน์โหลด';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'กำลังดาวน์โหลด · $done / $total';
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
    return 'กำลังดาวน์โหลด · $percent%';
  }

  @override
  String get seerrImportingStatus => 'กำลังนำเข้า';

  @override
  String get seerrWaitingForImport => 'ดาวน์โหลดแล้ว รอนำเข้า';

  @override
  String get seerrDownloadStalled => 'หยุดชะงัก';

  @override
  String get seerrDownloadFailed => 'ดาวน์โหลดไม่สำเร็จ';

  @override
  String get seerrImportBlocked => 'การนำเข้าถูกบล็อก';

  @override
  String get seerrNotFoundYet => 'ยังไม่พบ';

  @override
  String get seerrSearchingIndexers => 'กำลังค้นหาจากอินเด็กเซอร์';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'ยังไม่พบ · ค้นหาล่าสุด $when';
  }

  @override
  String get seerrNotAvailableYet => 'ยังไม่ถึงกำหนดเผยแพร่';

  @override
  String seerrAvailableOn(String date) {
    return 'เผยแพร่ $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'ตอนถัดไป $date';
  }

  @override
  String get seerrGetDifferentRelease => 'หารีลีสอื่น';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service จะลบ $release ออกจากโปรแกรมดาวน์โหลด บล็อกไม่ให้ดาวน์โหลดซ้ำ แล้วค้นหารีลีสอื่นแทน.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'ลบแล้ว $service กำลังค้นหารีลีสอื่น.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'ลบรายการดาวน์โหลดไม่ได้';

  @override
  String itemsCount(int count) {
    return '$count รายการ';
  }

  @override
  String get seerrSettings => 'การตั้งค่า Seerr';

  @override
  String get requestMore => 'ขอเพิ่มเติม';

  @override
  String get requestMore4k => 'ขอเพิ่มเติมแบบ 4K';

  @override
  String get request => 'ขอ';

  @override
  String get request4k => 'ขอเพิ่ม 4K';

  @override
  String get requested4k => 'ขอเพิ่ม 4K แล้ว';

  @override
  String get cancelRequest => 'ยกเลิกคำขอ';

  @override
  String get cancelRequest4k => 'ยกเลิกคำขอ 4K';

  @override
  String get playInMoonfin => 'เล่นใน Moonfin';

  @override
  String get requestedByLabel => 'ขอเพิ่มโดย';

  @override
  String requestedByName(String name) {
    return 'ร้องขอโดย $name';
  }

  @override
  String get manageRequests => 'จัดการคำขอ';

  @override
  String get watchlist => 'รายการที่จะดู';

  @override
  String get onWatchlist => 'อยู่ในรายการที่จะดู';

  @override
  String get approve => 'อนุมัติ';

  @override
  String get declineAction => 'ปฏิเสธ';

  @override
  String get similar => 'คล้ายกัน';

  @override
  String get recommendations => 'ข้อแนะนำ';

  @override
  String cancelRequestForTitle(String title) {
    return 'ยกเลิกคำขอ \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'ยกเลิกคำขอ $count สำหรับ \"$title\" หรือไม่';
  }

  @override
  String get keep => 'เก็บ';

  @override
  String get removeRequest => 'ลบคำขอ';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'คำขอที่ล้มเหลวของคุณสำหรับ \"$title\" จะถูกลบ. คุณสามารถขอเพิ่มใหม่ได้ภายหลัง.';
  }

  @override
  String get removeFailedRequestRefused =>
      'ไม่ได้ลบคำขอ เนื่องจากมีการลองใหม่อีกครั้งหรือบางส่วนเข้ามาแล้ว.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'คำขอที่ล้มเหลวสำหรับ \"$title\" ของ $name จะถูกลบ. ผู้ใช้สามารถขอเพิ่มใหม่ได้ภายหลัง.';
  }

  @override
  String get removeFailedRequestError => 'ไม่สามารถลบคำขอได้ ลองอีกครั้ง.';

  @override
  String get itemNotFoundInLibrary => 'ไม่พบรายการในไลบรารี Moonfin ของคุณ';

  @override
  String get errorSearchingLibrary => 'เกิดข้อผิดพลาดในการค้นหาห้องสมุด';

  @override
  String budgetAmount(String amount) {
    return 'งบประมาณ: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'รายได้: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'ร้องขอ $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'ขอเพิ่ม $type แบบ 4K';
  }

  @override
  String get submitRequest => 'ส่งคำขอ';

  @override
  String get allSeasons => 'ทุกฤดูกาล';

  @override
  String get seerrSeriesContinuing =>
      'ซีรีส์กำลังออกอากาศ · ขอเพิ่มซีซันถัดไปได้';

  @override
  String get seerrSeriesMatchDescription =>
      'จับคู่ซีรีส์นี้อัตโนมัติไม่ได้ เลือกรายการที่ถูกต้องด้านล่าง.';

  @override
  String get seerrSeriesNoMatch =>
      'ไม่พบรายการที่ตรงกับซีรีส์นี้ จึงขอเพิ่มไม่ได้.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr ไม่พบรายการที่ตรงกับซีรีส์นี้ หรือเชื่อมต่อไม่ได้ ลองอีกครั้ง หรือตรวจสอบซีรีส์นี้บน Seerr.';

  @override
  String get advancedOptions => 'ตัวเลือกขั้นสูง';

  @override
  String get noServiceServersConfigured => 'ไม่มีการกำหนดค่าเซิร์ฟเวอร์บริการ';

  @override
  String get server => 'เซิร์ฟเวอร์';

  @override
  String get qualityProfile => 'โปรไฟล์คุณภาพ';

  @override
  String get rootFolder => 'โฟลเดอร์รูท';

  @override
  String get showMore => 'แสดงเพิ่มเติม';

  @override
  String get appearances => 'ผลงานการแสดง';

  @override
  String get crewSection => 'ลูกทีม';

  @override
  String get noRequests => 'ไม่มีการร้องขอ';

  @override
  String get pendingStatus => 'รอดำเนินการ';

  @override
  String get declinedStatus => 'ปฏิเสธ';

  @override
  String get partiallyAvailable => 'มีจำหน่ายบางส่วน';

  @override
  String get downloadingStatus => 'กำลังดาวน์โหลด';

  @override
  String get approvedStatus => 'ที่ได้รับการอนุมัติ';

  @override
  String get notRequestedStatus => 'ไม่ได้รับการร้องขอ';

  @override
  String get blocklistedStatus => 'อยู่ในรายการบล็อก';

  @override
  String get deletedStatus => 'ลบแล้ว';

  @override
  String get failedStatus => 'ล้มเหลว';

  @override
  String get processingStatus => 'กำลังดำเนินการ';

  @override
  String modifiedByName(String name) {
    return 'แก้ไขโดย $name';
  }

  @override
  String get completedStatus => 'เสร็จสิ้น';

  @override
  String get requestErrorDuplicate => 'มีการขอเรื่องนี้ไปแล้ว';

  @override
  String get requestErrorQuota => 'ใช้สิทธิ์การขอครบแล้ว';

  @override
  String get requestErrorBlocklisted => 'เรื่องนี้อยู่ในรายการที่ถูกบล็อก';

  @override
  String get requestErrorNoSeasons => 'ไม่มีซีซันที่ขอได้เหลืออยู่';

  @override
  String get requestErrorPermission => 'คุณไม่มีสิทธิ์ส่งคำขอนี้';

  @override
  String get seerrRequestsTitle => 'คำขอ';

  @override
  String get seerrIssuesTitle => 'ปัญหา';

  @override
  String get sortNewest => 'ใหม่ที่สุด';

  @override
  String get sortLastModified => 'แก้ไขล่าสุด';

  @override
  String get noIssues => 'ไม่มีปัญหา';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'เหลือสิทธิ์ขอภาพยนตร์ $remaining จาก $limit ครั้ง';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'เหลือสิทธิ์ขอซีซัน $remaining จาก $limit ครั้ง';
  }

  @override
  String partOfCollectionName(String name) {
    return 'อยู่ในชุด $name';
  }

  @override
  String get viewCollection => 'ดูคอลเลกชัน';

  @override
  String get requestCollection => 'ขอทั้งคอลเลกชัน';

  @override
  String requestMoviesCount(int count) {
    return 'ขอภาพยนตร์ $count เรื่อง';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'กำลังส่งคำขอ $current จาก $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'ขอภาพยนตร์แล้ว $count เรื่อง';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'ขอภาพยนตร์แล้ว $ok จาก $total เรื่อง';
  }

  @override
  String get reportIssue => 'รายงานปัญหา';

  @override
  String get issueTypeVideo => 'วิดีโอ';

  @override
  String get issueTypeAudio => 'เสียง';

  @override
  String get issueTypeMetadata => 'รายละเอียดหรือภาพประกอบ';

  @override
  String get issueTypeVersion => 'เวอร์ชันหรือฉบับไม่ถูกต้อง';

  @override
  String get issueDetailsOptional => 'รายละเอียด (ไม่บังคับ)';

  @override
  String get issueDetailsRequiredHint => 'อธิบายปัญหาเพื่อรายงานในหมวดอื่น.';

  @override
  String issueDetailsTooLong(int max) {
    return 'ใช้ไม่เกิน $max ตัวอักษร.';
  }

  @override
  String get issueReportPrivate =>
      'มีเพียงคุณและผู้ดูแลระบบเท่านั้นที่เห็นรายงานของคุณ.';

  @override
  String get issueReportSharedWithTracker =>
      'มีเพียงคุณและผู้ดูแลระบบเท่านั้นที่เห็นรายงานของคุณใน Silo โดยจะส่งพร้อมชื่อของคุณไปยังระบบติดตามปัญหาที่ผู้ดูแลระบบใช้ด้วย.';

  @override
  String get issueReported => 'รายงานปัญหาแล้ว';

  @override
  String get issueStatusDismissed => 'ไม่ดำเนินการ';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รายงาน $count รายการ',
      one: 'รายงาน 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'รายงานโดย $name และอีก $count คน';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'ความคิดเห็นจะถูกส่งไปยังระบบติดตามปัญหาที่ผู้ดูแลระบบของเซิร์ฟเวอร์ใช้ด้วย.';

  @override
  String get withdrawIssueAction => 'ถอนรายงานปัญหา';

  @override
  String get withdrawIssueConfirm =>
      'ถอนรายงานปัญหานี้? รายงานและความคิดเห็นของคุณจะถูกลบ.';

  @override
  String get deleteSiloIssueConfirm =>
      'ลบปัญหานี้? รายงานและไทม์ไลน์ทั้งหมดจะถูกลบ แต่สำเนาในระบบติดตามปัญหาจะยังคงอยู่.';

  @override
  String get issueReportDisabled => 'ปิดการรายงานปัญหาบนเซิร์ฟเวอร์นี้แล้ว.';

  @override
  String get issueReportUnavailable =>
      'คุณไม่สามารถเข้าถึงรายการนี้ได้อีกต่อไป.';

  @override
  String get issueReportQuota =>
      'คุณมีรายงานปัญหาที่ค้างอยู่มากเกินไป สามารถรายงานเพิ่มได้เมื่อแก้ไขบางรายการเสร็จแล้ว.';

  @override
  String get issueReportLater =>
      'ไม่สามารถรายงานปัญหาเพิ่มเติมได้ในขณะนี้ ลองอีกครั้งภายหลัง.';

  @override
  String get issueReportFailed => 'ไม่สามารถรายงานปัญหานี้ได้ ลองอีกครั้ง.';

  @override
  String get issueActionFailed => 'ไม่สามารถอัปเดตปัญหานี้ได้ ลองอีกครั้ง.';

  @override
  String get whatsWrong => 'เกิดปัญหาอะไรขึ้น?';

  @override
  String get allEpisodes => 'ทุกตอน';

  @override
  String get episode => 'ตอน';

  @override
  String get openStatus => 'เปิดอยู่';

  @override
  String get resolvedStatus => 'แก้ไขแล้ว';

  @override
  String get resolveAction => 'ปิดปัญหา';

  @override
  String get reopenAction => 'เปิดปัญหาใหม่';

  @override
  String reportedByName(String name) {
    return 'รายงานโดย $name';
  }

  @override
  String commentsCount(int count) {
    return '$count ความคิดเห็น';
  }

  @override
  String get addComment => 'เพิ่มความคิดเห็น';

  @override
  String get deleteIssueConfirm => 'ลบปัญหานี้หรือไม่?';

  @override
  String get submitReport => 'ส่งรายงาน';

  @override
  String get tmdbScore => 'คะแนน TMDB';

  @override
  String get releaseDateLabel => 'วันที่วางจำหน่าย';

  @override
  String get firstAirDateLabel => 'วันที่ออกอากาศครั้งแรก';

  @override
  String get revenueLabel => 'รายได้';

  @override
  String get runtimeLabel => 'รันไทม์';

  @override
  String get budgetLabel => 'งบประมาณ';

  @override
  String get originalLanguageLabel => 'ภาษาต้นฉบับ';

  @override
  String get seasonsLabel => 'ซีซั่น';

  @override
  String get episodesLabel => 'ตอน';

  @override
  String get access => 'เข้าถึง';

  @override
  String get add => 'เพิ่ม';

  @override
  String get address => 'ที่อยู่';

  @override
  String get analytics => 'การวิเคราะห์';

  @override
  String get catalog => 'แคตตาล็อก';

  @override
  String get content => 'เนื้อหา';

  @override
  String get copy => 'สำเนา';

  @override
  String get create => 'สร้าง';

  @override
  String get disable => 'ปิดการใช้งาน';

  @override
  String get done => 'เสร็จสิ้น';

  @override
  String get edit => 'แก้ไข';

  @override
  String get encoding => 'การเข้ารหัส';

  @override
  String get error => 'ข้อผิดพลาด';

  @override
  String get forward => 'กรอไปข้างหน้า';

  @override
  String get general => 'ทั่วไป';

  @override
  String get go => 'ไป';

  @override
  String get install => 'ติดตั้ง';

  @override
  String get installed => 'ติดตั้งแล้ว';

  @override
  String get interval => 'ช่วงเวลา';

  @override
  String get name => 'ชื่อ';

  @override
  String get networking => 'เครือข่าย';

  @override
  String get next => 'ถัดไป';

  @override
  String get path => 'เส้นทาง';

  @override
  String get paused => 'หยุดชั่วคราว';

  @override
  String get permissions => 'สิทธิ์';

  @override
  String get processing => 'กำลังประมวลผล';

  @override
  String get profile => 'ประวัติโดยย่อ';

  @override
  String get provider => 'ผู้ให้บริการ';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get remote => 'รีโมต';

  @override
  String get rename => 'เปลี่ยนชื่อ';

  @override
  String get revoke => 'ถอน';

  @override
  String get role => 'บทบาท';

  @override
  String get root => 'ราก';

  @override
  String get run => 'วิ่ง';

  @override
  String get search => 'ค้นหา';

  @override
  String get select => 'เลือก';

  @override
  String get send => 'ส่ง';

  @override
  String get sessions => 'เซสชัน';

  @override
  String get set => 'ชุด';

  @override
  String get status => 'สถานะ';

  @override
  String get stop => 'หยุด';

  @override
  String get streaming => 'สตรีมมิ่ง';

  @override
  String get time => 'เวลา';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'ถอนการติดตั้ง';

  @override
  String get up => 'ขึ้น';

  @override
  String get update => 'อัปเดต';

  @override
  String get upload => 'อัปโหลด';

  @override
  String get unmute => 'เปิดเสียง';

  @override
  String get mute => 'ปิดเสียง';

  @override
  String get branding => 'การสร้างแบรนด์';

  @override
  String get adminDrawerDashboard => 'แดชบอร์ด';

  @override
  String get adminDrawerAnalytics => 'การวิเคราะห์';

  @override
  String get adminDrawerSettings => 'การตั้งค่า';

  @override
  String get adminDrawerBranding => 'การสร้างแบรนด์';

  @override
  String get adminDrawerUsers => 'ผู้ใช้';

  @override
  String get adminDrawerLibraries => 'ไลบรารี';

  @override
  String get adminDrawerDisplay => 'การแสดงผล';

  @override
  String get adminDrawerMetadata => 'ข้อมูลเมตา';

  @override
  String get adminDrawerNfo => 'การตั้งค่า NFO';

  @override
  String get adminDrawerTranscoding => 'การแปลงรหัส';

  @override
  String get adminDrawerResume => 'เล่นต่อ';

  @override
  String get adminDrawerStreaming => 'สตรีมมิ่ง';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'อุปกรณ์';

  @override
  String get adminDrawerActivity => 'กิจกรรม';

  @override
  String get adminDrawerNetworking => 'เครือข่าย';

  @override
  String get adminDrawerApiKeys => 'คีย์ API';

  @override
  String get adminDrawerBackups => 'การสำรองข้อมูล';

  @override
  String get adminDrawerLogs => 'บันทึก';

  @override
  String get adminDrawerScheduledTasks => 'งานที่กำหนดเวลาไว้';

  @override
  String get adminDrawerPlugins => 'ปลั๊กอิน';

  @override
  String get adminDrawerRepositories => 'ที่เก็บ';

  @override
  String get adminDrawerLiveTv => 'รายการสดทางทีวี';

  @override
  String get adminExitTooltip => 'ออกจากผู้ดูแลระบบ';

  @override
  String get adminPremiereNoteLiveTv =>
      'ทีวีสดต้องใช้ Emby Premiere หากไม่มี เซิร์ฟเวอร์จะไม่นำเข้าช่องหรือบันทึกรายการใดเลย.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore ต้องใช้ Emby Premiere เมื่อสิ้นสุดช่วงทดลองใช้.';

  @override
  String get adminGeneralRunAtStartup => 'เรียกใช้เซิร์ฟเวอร์เมื่อเริ่มต้นระบบ';

  @override
  String get adminGeneralLaunchWebApp =>
      'เปิดเว็บแอปในเบราว์เซอร์เมื่อเซิร์ฟเวอร์เริ่มทำงาน';

  @override
  String get adminGeneralBannerText => 'ข้อความแบนเนอร์บนหน้าแรก';

  @override
  String get adminGeneralBannerTextHelp =>
      'แสดงให้ผู้ใช้ทุกคนเห็นบนหน้าแรกของตนเอง';

  @override
  String get adminGeneralSectionMaintenance => 'โหมดบำรุงรักษา';

  @override
  String get adminGeneralMaintenanceMode =>
      'ตั้งเซิร์ฟเวอร์ให้อยู่ในโหมดบำรุงรักษา';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'ผู้ใช้จะเห็นเฉพาะข้อความแจ้งการบำรุงรักษาเท่านั้น.';

  @override
  String get adminGeneralMaintenanceMessage => 'ข้อความแจ้งการบำรุงรักษา';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'เว้นว่างไว้เพื่อแสดงข้อความทั่วไปตามภาษาของผู้ใช้แต่ละคน.';

  @override
  String get adminGeneralSectionUpdates => 'อัปเดตอัตโนมัติ';

  @override
  String get adminGeneralAutoUpdate => 'อัปเดตเซิร์ฟเวอร์อัตโนมัติ';

  @override
  String get adminGeneralAutoRestart => 'รีสตาร์ตอัตโนมัติเพื่อติดตั้งอัปเดต';

  @override
  String get adminGeneralAutoRestartHelp =>
      'เซิร์ฟเวอร์จะรีสตาร์ตเฉพาะเมื่อไม่มีผู้ใช้ที่กำลังใช้งานอยู่.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'หลังเหตุการณ์ของระบบ ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'ต้องใช้ Emby Premiere หลังหมดช่วงทดลองใช้ฟรี 14 วัน';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby จะสำรองข้อมูลผ่านปลั๊กอิน Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'ยังไม่ได้ติดตั้งปลั๊กอิน Backup & Restore ติดตั้งจากแค็ตตาล็อกปลั๊กอินเพื่อสำรองข้อมูลเซิร์ฟเวอร์นี้.';

  @override
  String get adminEmbyBackupNow => 'สำรองข้อมูลตอนนี้';

  @override
  String get adminEmbyFullBackup => 'การสำรองข้อมูลแบบเต็ม';

  @override
  String get adminEmbyLightBackups => 'ไฟล์สำรองฐานข้อมูล';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'กู้คืน $name? การดำเนินการนี้จะแทนที่คลังสื่อ การตั้งค่า ผู้ใช้ และรหัสผ่านของเซิร์ฟเวอร์นี้ และเซิร์ฟเวอร์จะปิดตัวลงเมื่อเสร็จสิ้น คุณอาจต้องเปิดเซิร์ฟเวอร์ใหม่ด้วยตนเอง.';
  }

  @override
  String get adminEmbyRestoreServerId => 'กู้คืน ID ของเซิร์ฟเวอร์';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'ปิดตัวเลือกนี้เมื่อคุณกู้คืนข้อมูลสำรองชุดเดียวกันไปยังเซิร์ฟเวอร์มากกว่า 1 เครื่อง.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'การกู้คืนเสร็จสิ้นแล้ว และเซิร์ฟเวอร์กำลังปิดตัวลง เปิดเซิร์ฟเวอร์ใหม่ด้วยตนเองหากระบบไม่รีสตาร์ตเอง.';

  @override
  String get adminHiddenRemotely =>
      'ซ่อนจากหน้าจอเข้าสู่ระบบเมื่อเชื่อมต่อจากระยะไกล';

  @override
  String get adminHiddenFromUnusedDevices =>
      'ซ่อนจากหน้าจอเข้าสู่ระบบบนอุปกรณ์ที่ไม่เคยเข้าสู่ระบบมาก่อน';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'จำกัดจำนวนวิดีโอที่ผู้ใช้นี้สามารถเล่นพร้อมกันได้.';

  @override
  String get adminUnlimited => 'ไม่จำกัด';

  @override
  String get adminAutoRemoteQuality => 'คุณภาพระยะไกลอัตโนมัติ (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'ใช้เมื่อเล่นจากระยะไกลโดยตั้งคุณภาพเป็นอัตโนมัติ เว้นว่างไว้เพื่อให้ระบบตรวจจับเอง.';

  @override
  String get adminAllowCameraUpload => 'อนุญาตให้อัปโหลดจากกล้อง';

  @override
  String get adminAllowSubtitleDownloading => 'อนุญาตให้ดาวน์โหลดคำบรรยาย';

  @override
  String get adminAllowMediaConversion => 'อนุญาตให้แปลงไฟล์สื่อ';

  @override
  String get adminAllowSyncTranscoding =>
      'อนุญาตให้ดาวน์โหลดรายการที่ต้องแปลงรหัส';

  @override
  String get adminAllowSharingPersonalItems =>
      'อนุญาตให้แชร์เพลย์ลิสต์กับผู้ใช้อื่น';

  @override
  String get adminAllowPreferenceAccess =>
      'อนุญาตให้เปลี่ยนรหัสผ่านและรูปโปรไฟล์ของตนเอง';

  @override
  String get adminTagMode => 'โหมดแท็ก';

  @override
  String get adminEmbyConnect => 'Emby เชื่อมต่อ';

  @override
  String get adminEmbyConnectUser => 'ชื่อผู้ใช้หรืออีเมล Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'ช่วยให้ผู้ใช้นี้เข้าสู่ระบบจากแอป Emby ใดก็ได้โดยไม่ต้องรู้ที่อยู่เซิร์ฟเวอร์.';

  @override
  String get adminEmbyConnectLink => 'เชื่อมโยง';

  @override
  String get adminEmbyConnectUnlink => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get adminEmbyConnectLinked => 'เชื่อมโยงกับ Emby Connect แล้ว';

  @override
  String get adminEmbyConnectPending =>
      'ส่งคำเชิญแล้ว ระบบจะเชื่อมโยงให้เมื่ออีกฝ่ายกดยอมรับ.';

  @override
  String get adminEmbyConnectUnlinked => 'ยกเลิกการเชื่อมโยง Emby Connect แล้ว';

  @override
  String get adminEmbyConnectNotFound =>
      'ไม่พบบัญชี Emby Connect ที่ใช้ชื่อผู้ใช้หรืออีเมลนี้.';

  @override
  String get adminLibImportPlaylists => 'นำเข้าไฟล์เพลย์ลิสต์';

  @override
  String get adminLibExcludeFromSearch => 'ไม่รวมในการค้นหาทั้งหมด';

  @override
  String get adminLibForcedSubtitlesOnly => 'ดาวน์โหลดเฉพาะคำบรรยายแบบบังคับ';

  @override
  String get adminLibImportCollections =>
      'นำเข้าคอลเลกชันจากตัวดาวน์โหลดข้อมูลเมตา';

  @override
  String get adminLibThumbnailInterval => 'ช่วงเวลาสร้างภาพขนาดย่อตัวอย่าง';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ทุก $count วินาที';
  }

  @override
  String get adminLibThumbnailAtChapters => 'ที่เครื่องหมายบท';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'บันทึกภาพขนาดย่อตัวอย่างลงในโฟลเดอร์สื่อ';

  @override
  String get adminLibrarySectionMarkers => 'เครื่องหมายอินโทร';

  @override
  String get adminLibIntroDetection => 'ตรวจจับอินโทร';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'ตรวจจับอินโทรระหว่างสแกนคลังสื่อ';

  @override
  String get adminProviderEmbyGuide => 'ข้อมูลผังรายการ Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'เลือกชุดช่องรายการ หากไม่มีรายการแสดง ให้ตรวจสอบรหัสไปรษณีย์ ชุดช่องรายการต้องใช้ Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'ปลุกเซิร์ฟเวอร์เพื่อบันทึกรายการ';

  @override
  String get adminDrawerLiveTvChannels => 'ช่องทีวีสด';

  @override
  String get adminPageDescLiveTvChannels => 'เปิดหรือปิดช่องและจัดลำดับ';

  @override
  String get adminLiveTvChannelsEmpty =>
      'ยังไม่มีช่องรายการ ช่องจะแสดงที่นี่เมื่อตั้งค่าจูนเนอร์และเซิร์ฟเวอร์นำเข้าช่องเสร็จแล้ว.';

  @override
  String get adminTranscodingHwaAdvanced => 'ขั้นสูง';

  @override
  String get adminTranscodingHwaHelp =>
      'โหมดขั้นสูงช่วยให้เลือกและจัดลำดับโคเดกฮาร์ดแวร์ได้.';

  @override
  String get adminTranscodingHwDecoders => 'ตัวถอดรหัสฮาร์ดแวร์ที่ต้องการ';

  @override
  String get adminTranscodingHwEncoders => 'ตัวเข้ารหัสฮาร์ดแวร์ที่ต้องการ';

  @override
  String get adminTranscodingTempPathHelp =>
      'ตำแหน่งที่ตัวแปลงรหัสใช้เก็บไฟล์ชั่วคราว เว้นว่างไว้เพื่อใช้โฟลเดอร์ข้อมูลของเซิร์ฟเวอร์.';

  @override
  String get adminTranscodingThrottleHelp =>
      'ชะลอการแปลงรหัสเมื่อบัฟเฟอร์เพียงพอ เพื่อลดการใช้งาน CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'เพิ่มระดับเสียงเมื่อมิกซ์เสียงลง ค่า 1 จะคงระดับเสียงเดิมไว้.';

  @override
  String get adminTranscodingFontExtraction => 'อนุญาตให้แยกฟอนต์แบบเรียลไทม์';

  @override
  String get adminTranscodingMaxResolution => 'ความละเอียดสูงสุดในการแปลงรหัส';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'จำกัดความละเอียดของการแปลงรหัสทุกครั้ง ไม่ว่าแอปจะขอคุณภาพระดับใด.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'โทนแมปปิงในการแปลงรหัสด้วยซอฟต์แวร์';

  @override
  String get adminTranscodingToneMapHardware =>
      'โทนแมปปิงในการแปลงรหัสด้วยฮาร์ดแวร์';

  @override
  String get adminTranscodingToneMapHelp =>
      'ช่วยให้วิดีโอ HDR ไม่ดูมืดหรือสีซีดเมื่อแปลงรหัส.';

  @override
  String get adminNetworkingLocalAddress => 'ที่อยู่ IP ภายใน';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'ที่อยู่ภายในที่เซิร์ฟเวอร์ส่งให้แอป เว้นว่างไว้เพื่อตรวจจับอัตโนมัติ.';

  @override
  String get adminNetworkingBehindProxy => 'จัดการ HTTPS ผ่านรีเวิร์สพร็อกซี';

  @override
  String get adminNetworkingExternalDomain => 'โดเมนภายนอก';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'โดเมนหรือชื่อ DNS แบบไดนามิกสำหรับการเชื่อมต่อจากระยะไกล โดยไม่ใส่โปรโตคอลหรือพอร์ต จำเป็นสำหรับใบรับรองที่กำหนดเอง.';

  @override
  String get adminNetworkingUpnp => 'เปิดใช้การแมปพอร์ตอัตโนมัติ';

  @override
  String get adminNetworkingUpnpHelp =>
      'พยายามแมปพอร์ตสาธารณะไปยังพอร์ตภายในด้วย UPnP เราเตอร์บางรุ่นไม่รองรับ.';

  @override
  String get adminNetworkingProxyHeaders =>
      'อ่านเฮดเดอร์พร็อกซีเพื่อหาที่อยู่ไคลเอนต์';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ใช้เฮดเดอร์อย่าง X-Forwarded-For เพื่อระบุที่อยู่ของแต่ละไคลเอนต์ เปิดใช้เฉพาะเมื่ออยู่หลังรีเวิร์สพร็อกซีเท่านั้น.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'เฉพาะเมื่อมีที่อยู่ระยะไกลเท่านั้น';

  @override
  String get adminNetworkingIpv4Only => 'ใช้ IPv4 สำหรับคำขอขาออก';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'ใช้เมื่อไม่สามารถเข้าถึงผู้ให้บริการข้อมูลเมตาและบริการอื่นผ่าน IPv6.';

  @override
  String get adminOnePerLine => 'บรรทัดละ 1 รายการ';

  @override
  String get adminStreamingStreamLimit => 'จำนวนสตรีมวิดีโอพร้อมกันสูงสุด';

  @override
  String get adminStreamingStreamLimitHelp =>
      'จำนวนวิดีโอที่เล่นพร้อมกันได้ทั้งเซิร์ฟเวอร์ ค่า 0 หมายถึงไม่จำกัด.';

  @override
  String get adminSyncJobsConversions => 'งานแปลงไฟล์';

  @override
  String get adminSyncJobsDownloads => 'งานดาวน์โหลด';

  @override
  String get adminSyncJobsEmpty => 'ไม่มีงาน';

  @override
  String get adminSyncJobCancel => 'ยกเลิกงาน';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'ยกเลิก $name และนำออกจากรายการหรือไม่?';
  }

  @override
  String get adminSyncJobConverting => 'กำลังแปลงไฟล์';

  @override
  String get adminSyncJobReady => 'พร้อมถ่ายโอน';

  @override
  String get adminSyncJobTransferring => 'กำลังถ่ายโอน';

  @override
  String get adminSyncJobCompletedWithError => 'เสร็จสิ้นแต่มีข้อผิดพลาด';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'ฐานข้อมูล';

  @override
  String get adminPageDescDatabase => 'ขนาดแคชและการดูแลรักษา';

  @override
  String get adminDatabaseWarning =>
      'ตัวเลือกเหล่านี้เป็นตัวเลือกขั้นสูง ควรคงค่าเริ่มต้นไว้หากไม่มีเหตุจำเป็นต้องเปลี่ยน.';

  @override
  String get adminDatabaseCacheSize => 'ขนาดแคชฐานข้อมูล (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'ปริมาณไฟล์ฐานข้อมูลแต่ละไฟล์ที่เซิร์ฟเวอร์เก็บไว้ในหน่วยความจำ ค่าที่มากขึ้นอาจช่วยให้เซิร์ฟเวอร์เร็วขึ้น มีผลหลังรีสตาร์ต.';

  @override
  String get adminDatabaseOptimize =>
      'เพิ่มประสิทธิภาพฐานข้อมูลเมื่อปิดเซิร์ฟเวอร์';

  @override
  String get adminDatabaseOptimizeHelp =>
      'โดยทั่วไปจะไม่ทำอะไร แต่จะวิเคราะห์ข้อมูลเป็นครั้งคราวเพื่อช่วยให้การสืบค้นของเซิร์ฟเวอร์ดีขึ้น อาจทำให้ปิดเซิร์ฟเวอร์ช้าลง.';

  @override
  String get adminDatabaseAnalysisLimit => 'ขีดจำกัดแถวในการวิเคราะห์';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'จำนวนแถวโดยประมาณของแต่ละดัชนีที่ขั้นตอนการเพิ่มประสิทธิภาพจะอ่าน ยิ่งอ่านมากยิ่งให้ผลดี แต่อาจทำให้ปิดเซิร์ฟเวอร์ช้าลง.';

  @override
  String get adminDatabaseVacuum =>
      'บีบอัดฐานข้อมูล (Vacuum) เมื่อเริ่มทำงานครั้งถัดไป';

  @override
  String get adminDatabaseVacuumHelp =>
      'สร้างไฟล์ฐานข้อมูลขึ้นใหม่เพื่อให้ใช้พื้นที่น้อยที่สุด ซึ่งอาจช่วยเพิ่มประสิทธิภาพได้ ระหว่างทำงานจะไม่สามารถใช้งานเซิร์ฟเวอร์ได้และไม่มีแถบแสดงความคืบหน้า ดังนั้นอย่าบังคับปิด ตัวเลือกนี้จะปิดเองหลังเริ่มทำงานครั้งนั้น.';

  @override
  String get adminDrawerCinemaIntros => 'อินโทรโรงภาพยนตร์';

  @override
  String get adminPageDescCinemaIntros => 'ตัวอย่างและอินโทรก่อนเริ่มเล่น';

  @override
  String get adminCinemaIntrosPlayBefore => 'เล่นอินโทรก่อน';

  @override
  String get adminCinemaIntrosUpcoming =>
      'รวมตัวอย่างจากภาพยนตร์ใหม่และที่กำลังจะเข้าฉาย';

  @override
  String get adminCinemaIntrosOlder => 'รวมตัวอย่างจากภาพยนตร์เก่า';

  @override
  String get adminCinemaIntrosLibrary =>
      'รวมตัวอย่างจากภาพยนตร์ในคลังสื่อของฉัน';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'ต้องตั้งค่าตัวอย่างในเครื่องไว้ก่อน.';

  @override
  String get adminCinemaIntrosCount => 'จำนวนตัวอย่างที่เล่น';

  @override
  String get adminCinemaIntrosParental => 'การควบคุมโดยผู้ปกครองอัจฉริยะ';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'เลือกเฉพาะตัวอย่างที่มีเรตอายุเท่ากันหรือต่ำกว่าเรื่องที่กำลังดู.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'เล่นอินโทรเฉพาะก่อนเนื้อหาที่ยังไม่ได้ดู';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'เล่นเฉพาะตัวอย่างที่คล้ายกับเรื่องที่กำลังดู';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'อิงจากประเภท แท็ก สตูดิโอ ฯลฯ ที่ตรงกัน.';

  @override
  String get adminCinemaIntrosCustom => 'อินโทรกำหนดเอง';

  @override
  String get adminCinemaIntrosCustomPath => 'โฟลเดอร์อินโทรกำหนดเอง';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'โฟลเดอร์สำหรับเก็บวิดีโอ ระบบจะสุ่มเลือก 1 รายการมาเล่นหลังจบตัวอย่าง.';

  @override
  String get adminCinemaIntrosCodecPath => 'โฟลเดอร์อินโทรตามโคเดก';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'โฟลเดอร์สำหรับเก็บวิดีโอ ระบบจะเล่นวิดีโอที่มีชื่อไฟล์ตรงกับโคเดกวิดีโอ โคเดกเสียง โปรไฟล์เสียง หรือแท็กก่อนเข้าสู่เนื้อหาหลัก.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To และเซิร์ฟเวอร์ DLNA';

  @override
  String get adminDlnaPlayTo => 'เปิดใช้ DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby สามารถค้นหาอุปกรณ์ในเครือข่ายและควบคุมจากระยะไกลได้.';

  @override
  String get adminDlnaServer => 'เปิดใช้เซิร์ฟเวอร์ DLNA';

  @override
  String get adminDlnaServerHelp =>
      'ช่วยให้เซิร์ฟเวอร์สตรีมสื่อไปยังอุปกรณ์ DLNA ได้.';

  @override
  String get adminDlnaDefaultUser => 'ผู้ใช้เริ่มต้น';

  @override
  String get adminDlnaDefaultUserHelp =>
      'กำหนดว่าอุปกรณ์ที่เชื่อมต่อจะเห็นคลังสื่อของผู้ใช้รายใด โปรไฟล์อุปกรณ์สามารถกำหนดทับค่านี้ได้.';

  @override
  String get adminDlnaDebugLog => 'เปิดใช้ล็อกดีบัก DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'ทำให้ไฟล์ล็อกมีขนาดใหญ่ เปิดใช้เฉพาะขณะแก้ไขปัญหาเท่านั้น.';

  @override
  String get adminDrawerCameraUpload => 'อัปโหลดจากกล้อง';

  @override
  String get adminPageDescCameraUpload => 'ตำแหน่งบันทึกรูปภาพจากโทรศัพท์';

  @override
  String get adminCameraUploadPath => 'โฟลเดอร์อัปโหลดจากกล้อง';

  @override
  String get adminCameraUploadPathHelp =>
      'เว้นว่างไว้เพื่อใช้โฟลเดอร์เริ่มต้น หากกำหนดโฟลเดอร์เอง ต้องเพิ่มโฟลเดอร์นั้นเป็นคลังสื่อด้วย.';

  @override
  String get adminCameraUploadSubfolders => 'สร้างโฟลเดอร์ย่อยแยกตามอุปกรณ์';

  @override
  String get adminDrawerConversions => 'การแปลงไฟล์';

  @override
  String get adminPageDescConversions =>
      'สื่อที่แปลงไฟล์แล้วและรายการดาวน์โหลด';

  @override
  String get adminConversionsTempPath => 'โฟลเดอร์ไฟล์ชั่วคราว';

  @override
  String get adminConversionsTempPathHelp =>
      'ตำแหน่งเก็บสื่อระหว่างการแปลงไฟล์.';

  @override
  String get adminConversionsFullSpeed => 'แปลงไฟล์เต็มความเร็ว';

  @override
  String get adminConversionsFullSpeedHelp =>
      'โดยค่าเริ่มต้นระบบจะแปลงไฟล์แบบช้า ๆ เพื่อลดภาระการทำงาน.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'สถานะสิทธิ์การใช้งานและคีย์';

  @override
  String get adminPremiereActive => 'Premiere ใช้งานอยู่บนเซิร์ฟเวอร์นี้.';

  @override
  String get adminPremiereInactive => 'เซิร์ฟเวอร์นี้ยังไม่มีคีย์ Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'ตั้งค่าคีย์ไว้แล้วแต่ยังใช้งานไม่ได้ อาจพิมพ์ผิดหรือหมดอายุ.';

  @override
  String get adminPremiereCurrentKey => 'คีย์ปัจจุบัน';

  @override
  String get adminPremiereNewKey => 'คีย์ใหม่';

  @override
  String get adminPremiereNewKeyHint => 'วางคีย์จากอีเมล Emby Premiere ของคุณ.';

  @override
  String get adminPremiereSaveKey => 'บันทึกคีย์';

  @override
  String get adminPremiereRemoveKey => 'นำคีย์ออก';

  @override
  String get adminPremiereKeyRejected =>
      'Emby บันทึกคีย์แล้วแต่ไม่ยอมรับคีย์นี้.';

  @override
  String get adminPremiereLoadFailed => 'โหลดสถานะ Premiere ไม่สำเร็จ';

  @override
  String get embyPremiereRequiredTitle => 'ต้องใช้ Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'ฟีเจอร์นี้ต้องใช้การสมัครสมาชิก Emby Premiere ที่ใช้งานอยู่บนเซิร์ฟเวอร์.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'ฟีเจอร์นี้ต้องใช้การสมัครสมาชิก Emby Premiere ที่ใช้งานอยู่ Emby จะเก็บการตั้งค่านี้ไว้แต่จะยังไม่นำมาใช้จนกว่า Premiere จะเปิดใช้งาน.';

  @override
  String get embyPremiereLearnMore => 'เรียนรู้เพิ่มเติม';

  @override
  String get embyPremiereSaveAnyway => 'บันทึกไว้ก่อน';

  @override
  String get embyPremiereEnterKey => 'ป้อนคีย์';

  @override
  String get adminPremiereNote =>
      'ต้องใช้ Emby Premiere เซิร์ฟเวอร์จะเก็บการตั้งค่านี้ไว้แต่จะยังไม่นำมาใช้จนกว่า Premiere จะเปิดใช้งาน.';

  @override
  String adminExternalIdLabel(String name) {
    return 'รหัส $name';
  }

  @override
  String get adminExternalIdTypePerson => 'บุคคล';

  @override
  String get adminExternalIdTypeArtist => 'ศิลปิน';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ศิลปินของอัลบั้ม';

  @override
  String get adminExternalIdTypeOtherArtist => 'ศิลปินอื่น';

  @override
  String get adminExternalIdTypeReleaseGroup => 'กลุ่มการเผยแพร่';

  @override
  String get adminExternalIdTypeBook => 'หนังสือ';

  @override
  String get adminPlaybackHwAccelWarning =>
      'การเร่งความเร็วด้วยฮาร์ดแวร์อาจไม่เสถียรในบางระบบ ควรอัปเดตระบบปฏิบัติการและไดรเวอร์วิดีโอให้เป็นปัจจุบันอยู่เสมอ และตั้งค่านี้กลับเป็น \"ไม่มี\" หากวิดีโอหยุดเล่น.';

  @override
  String get adminLibMetadataChangeHelp =>
      'การเปลี่ยนแปลงการตั้งค่าข้อมูลเมตาจะมีผลกับเนื้อหาใหม่ หากต้องการอัปเดตเนื้อหาที่มีอยู่ ให้รีเฟรชจากหน้ารายละเอียดหรือรีเฟรชคลังสื่อ.';

  @override
  String get adminLibFetcherSettings => 'การตั้งค่าตัวดึงข้อมูล';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'ตัวเลือกรูปภาพสำหรับ $type';
  }

  @override
  String get adminLibFetchImages => 'ดึงรูปภาพ';

  @override
  String get adminLibMaxBackdrops => 'จำนวนภาพพื้นหลังสูงสุดต่อรายการ';

  @override
  String get adminLibMinBackdropWidth =>
      'ความกว้างขั้นต่ำในการดาวน์โหลดภาพพื้นหลัง';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'ปกกล่อง';

  @override
  String get adminImageTypeBoxRear => 'ปกกล่อง (ด้านหลัง)';

  @override
  String get adminImageTypeDisc => 'แผ่นดิสก์';

  @override
  String get adminImageTypeMenu => 'เมนู';

  @override
  String get adminActivityMediaDetails => 'รายละเอียดสื่อ';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'เช่น 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'ภาษาต้นฉบับ';

  @override
  String get adminMetadataFieldDateAdded => 'วันที่เพิ่ม';

  @override
  String get adminMetadataFieldArtists => 'ศิลปิน';

  @override
  String get adminMetadataFieldAlbumArtists => 'ศิลปินอัลบั้ม';

  @override
  String get adminMetadataFieldAlbum => 'อัลบั้ม';

  @override
  String get adminMetadataFieldSeriesName => 'ชื่อซีรีส์';

  @override
  String get adminMetadataFieldEpisodeNumber => 'หมายเลขตอน';

  @override
  String get adminMetadataFieldSeasonNumber => 'หมายเลขซีซัน';

  @override
  String get adminMetadataFieldTrackNumber => 'หมายเลขแทร็ก';

  @override
  String get adminMetadataFieldDiscNumber => 'หมายเลขแผ่น';

  @override
  String get adminMetadataFieldAirTime => 'เวลาออกอากาศ';

  @override
  String get adminMetadataFieldRuntime => 'ความยาว (นาที)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'สถานที่เกิด';

  @override
  String get adminMetadataFieldBirthDate => 'วันเกิด';

  @override
  String get adminMetadataFieldBirthYear => 'ปีเกิด';

  @override
  String get adminMetadataFieldDeathDate => 'วันเสียชีวิต';

  @override
  String get adminMetadataFieldAspectRatio => 'อัตราส่วนภาพต้นฉบับ';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'ออกอากาศก่อนซีซัน';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'ออกอากาศหลังซีซัน';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'ออกอากาศก่อนตอน';

  @override
  String get adminMetadataNamesHelp =>
      'คั่นหลายชื่อด้วยเครื่องหมายเซมิโคลอน (;).';

  @override
  String get adminMetadataSectionRatings => 'การให้คะแนน';

  @override
  String get adminMetadataItemLocked =>
      'ข้อมูลเมตาของรายการนี้ถูกล็อกอยู่ ปลดล็อกก่อนเพื่อระบุรายการ.';

  @override
  String get adminMetadataNameOrIdRequired => 'ป้อนชื่อหรือ ID ภายนอก.';

  @override
  String get adminLibMetadataReaders => 'ตัวอ่านข้อมูลเมตา';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ผู้ให้บริการรายการที่คล้ายกัน: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'ผู้ให้บริการช่วงสื่อ';

  @override
  String get adminLibEnableLibrary => 'เปิดใช้งานคลังสื่อ';

  @override
  String get adminLibEnableLibraryHelp =>
      'การปิดใช้งานคลังสื่อจะซ่อนคลังสื่อนี้จากมุมมองผู้ใช้ทั้งหมด.';

  @override
  String get adminLibSaveLyricsWithMedia => 'บันทึกเนื้อเพลงไว้ในโฟลเดอร์สื่อ';

  @override
  String get adminLibUseCustomTagDelimiters => 'ใช้ตัวคั่นแท็กแบบกำหนดเอง';

  @override
  String get adminLibCustomTagDelimiters => 'ตัวคั่นแท็กแบบกำหนดเอง';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'อักขระที่จะใช้เป็นตัวคั่นเพื่อแยกแท็ก.';

  @override
  String get adminLibDelimiterWhitelist => 'รายการตัวคั่นที่อนุญาต';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'รายการที่ยกเว้นจากการแยกแท็ก บรรทัดละ 1 รายการ.';

  @override
  String get adminLibDownloadLanguages => 'ภาษาที่ดาวน์โหลด';

  @override
  String get adminLibraryFolderRequired =>
      'เพิ่มโฟลเดอร์อย่างน้อย 1 โฟลเดอร์ในคลังสื่อนี้.';

  @override
  String get adminRenameLibraryWarning =>
      'การเปลี่ยนชื่อคลังสื่อจะทำให้ข้อมูลเมตาทั้งหมดสูญหาย ดำเนินการด้วยความระมัดระวัง.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'นำคลังสื่อ \"$name\" ออกหรือไม่? ไฟล์บนดิสก์จะไม่ถูกลบ.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ตำแหน่งที่เก็บสื่อเหล่านี้จะถูกนำออกจากคลังสื่อ:';

  @override
  String get adminRefreshMode => 'โหมดรีเฟรช';

  @override
  String get adminRefreshModeScan => 'สแกนหาไฟล์ใหม่และไฟล์ที่อัปเดต';

  @override
  String get adminRefreshModeMissing => 'ค้นหาข้อมูลเมตาที่ขาดหายไป';

  @override
  String get adminReplaceTrickplayImages => 'แทนที่ภาพ trickplay ที่มีอยู่';

  @override
  String get adminRefreshDialogHelp =>
      'ข้อมูลเมตาจะถูกรีเฟรชตามการตั้งค่าและบริการอินเทอร์เน็ตที่เปิดใช้งานในแดชบอร์ด.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown จาก $total';
  }

  @override
  String get adminLiveTvTabSources => 'จูนเนอร์และผังรายการ';

  @override
  String get adminLiveTvTabRecordings => 'รายการบันทึก';

  @override
  String get adminLiveTvAddTuner => 'เพิ่มอุปกรณ์จูนเนอร์';

  @override
  String get adminLiveTvEditTuner => 'แก้ไขอุปกรณ์จูนเนอร์';

  @override
  String get adminLiveTvTunerType => 'ประเภทจูนเนอร์';

  @override
  String get adminLiveTvDetectDevices => 'ตรวจหาอุปกรณ์ของฉัน';

  @override
  String get adminLiveTvNoNewDevices => 'ไม่พบอุปกรณ์ใหม่';

  @override
  String get adminLiveTvDrmNote => 'ช่องที่มี DRM จะไม่ถูกนำเข้า.';

  @override
  String get adminLiveTvTunerSaved => 'บันทึกจูนเนอร์แล้ว';

  @override
  String get adminLiveTvDeleteTuner => 'ลบอุปกรณ์จูนเนอร์';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบอุปกรณ์จูนเนอร์นี้?';

  @override
  String get adminLiveTvDeleteProvider => 'ลบผู้ให้บริการผังรายการ';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบผู้ให้บริการผังรายการนี้?';

  @override
  String get adminLiveTvProviderSaved => 'บันทึกผู้ให้บริการผังรายการแล้ว';

  @override
  String get adminLiveTvAddProvider => 'เพิ่มผู้ให้บริการ';

  @override
  String get adminLiveTvRefreshGuide => 'รีเฟรชข้อมูลผังรายการ';

  @override
  String get adminLiveTvMapChannels => 'จับคู่ช่อง';

  @override
  String get adminLiveTvNoTunerChannels => 'ไม่พบช่องจากจูนเนอร์';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'เส้นทางไฟล์หรือ URL ไปยังไฟล์ XMLTV เซิร์ฟเวอร์จะอ่านไฟล์นี้และตรวจสอบการอัปเดต โดยคุณเป็นผู้รับผิดชอบในการสร้างและอัปเดตไฟล์.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'สร้างบัญชีที่ $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'เข้าสู่ระบบ';

  @override
  String get adminLiveTvSdLineup => 'ชุดช่องรายการ';

  @override
  String get adminLiveTvSdSelectLineup =>
      'เลือกชุดช่องรายการ หากไม่มีรายการแสดงอยู่ ให้ตรวจสอบชื่อผู้ใช้ รหัสผ่าน และรหัสไปรษณีย์.';

  @override
  String get adminLiveTvGuideDays => 'จำนวนวันของข้อมูลผังรายการที่จะดาวน์โหลด';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'การเลือกจำนวนวันเพิ่มช่วยให้ตั้งเวลาล่วงหน้าได้ไกลขึ้นและดูรายการได้มากขึ้น แต่จะใช้เวลาดาวน์โหลดนานขึ้น โหมดอัตโนมัติจะเลือกค่าตามจำนวนช่อง.';

  @override
  String get adminLiveTvRecordingPath => 'เส้นทางการบันทึกเริ่มต้น';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'ตำแหน่งจัดเก็บรายการที่บันทึก หากเว้นว่างไว้ ระบบจะใช้โฟลเดอร์ข้อมูลโปรแกรมของเซิร์ฟเวอร์.';

  @override
  String get adminLiveTvStartWhenPossible => 'เริ่มเมื่อทำได้';

  @override
  String get adminLiveTvStopWhenPossible => 'หยุดเมื่อทำได้';

  @override
  String get adminLiveTvMinutesBefore => 'นาทีก่อนเริ่ม';

  @override
  String get adminLiveTvMinutesAfter => 'นาทีหลังจบ';

  @override
  String get adminLiveTvSectionGuide => 'ข้อมูลผังรายการ';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'การตั้งค่าการบันทึกเริ่มต้น';

  @override
  String get adminLiveTvSectionMetadata => 'ข้อมูลเมตาของการบันทึก';

  @override
  String adminUserLastActivity(String time) {
    return 'ใช้งานล่าสุด $time';
  }

  @override
  String get adminCurrentPassword => 'รหัสผ่านปัจจุบัน';

  @override
  String get adminChannelAccess => 'สิทธิ์เข้าถึงช่อง';

  @override
  String get adminDeviceAccess => 'สิทธิ์เข้าถึงอุปกรณ์';

  @override
  String get adminDeleteFromAllLibraries => 'ทุกคลังสื่อ';

  @override
  String get adminUserDisabledBanner =>
      'ผู้ใช้นี้ถูกปิดใช้งาน ปิดตัวเลือก \"ปิดใช้งาน\" ในหมวดสิทธิ์เพื่อให้เข้าสู่ระบบได้อีกครั้ง.';

  @override
  String get adminNewPasswordEmpty => 'รหัสผ่านใหม่ต้องไม่ว่างเปล่า';

  @override
  String get adminScheduleStartBeforeEnd =>
      'เวลาเริ่มต้นต้องอยู่ก่อนเวลาสิ้นสุด';

  @override
  String get adminDashboardAlerts => 'การแจ้งเตือน';

  @override
  String get adminSessionGoHome => 'ไปที่หน้าแรก';

  @override
  String get adminPlayMethodRemux => 'กำลังรีมักซ์';

  @override
  String get adminPlayMethodDirectStream => 'กำลังสตรีมโดยตรง';

  @override
  String get adminPlayMethodDirectPlay => 'กำลังเล่นโดยตรง';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'ดีบัก';

  @override
  String get adminLogLevelInformation => 'ข้อมูล';

  @override
  String get adminLogLevelWarning => 'คำเตือน';

  @override
  String get adminLogLevelError => 'ข้อผิดพลาด';

  @override
  String get adminLogLevelCritical => 'วิกฤต';

  @override
  String get adminLogLevelNone => 'ไม่มี';

  @override
  String get adminActivityAllUsers => 'ผู้ใช้ทั้งหมด';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'ทำงานล่าสุดเมื่อ $time ใช้เวลา $duration.';
  }

  @override
  String get adminTaskResultFailed => 'ล้มเหลว';

  @override
  String get adminTaskResultCancelled => 'ยกเลิกแล้ว';

  @override
  String get adminTaskResultAborted => 'ยุติการทำงานเนื่องจากเซิร์ฟเวอร์ปิดตัว';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds วินาที';
  }

  @override
  String get adminDeleteTaskTrigger => 'ลบทริกเกอร์งาน';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'ต้องการลบทริกเกอร์งานนี้หรือไม่?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ทุก $minutes นาที';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ทุก $hours ชั่วโมง';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes นาที';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String get adminTimeLimitHours => 'ขีดจำกัดเวลา (ชั่วโมง)';

  @override
  String get adminTranscodingDecodingFor =>
      'เปิดใช้การถอดรหัสด้วยฮาร์ดแวร์สำหรับ';

  @override
  String get adminTranscodingThreadCountHelp =>
      'จำนวนเธรดสูงสุดที่ใช้ในการแปลงรหัส การใช้เธรดน้อยลงจะลดภาระ CPU แต่อาจช้าเกินไปจนเล่นได้ไม่ราบรื่น.';

  @override
  String get adminTranscodingThreadMax => 'สูงสุด';

  @override
  String get adminTranscodingFfmpegPath => 'เส้นทาง FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg ที่เซิร์ฟเวอร์ใช้งาน โดยตั้งค่าไว้ที่เซิร์ฟเวอร์ ไม่ใช่ที่นี่.';

  @override
  String get adminTranscodingAudioSeek => 'วิธีเลื่อนตำแหน่งเสียง';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'วิธีที่เซิร์ฟเวอร์จัดการเสียงเมื่อเลื่อนตำแหน่งในสตรีม HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'ตัดแต่งเสียงที่คัดลอก';

  @override
  String get adminTranscodingTranscodeAudio => 'แปลงรหัสเสียง';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'เวลาขั้นต่ำในการเล่นหนังสือเสียงต่อ (นาที)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'หนังสือเสียงที่หยุดก่อนเวลานี้จะถือว่ายังไม่ได้ฟัง.';

  @override
  String get adminResumeAudiobookRemaining =>
      'จำนวนนาทีที่เหลือสำหรับเล่นหนังสือเสียงต่อ';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'หนังสือเสียงที่หยุดเมื่อเหลือเวลาน้อยกว่าจำนวนนี้จะถือว่าฟังแล้ว.';

  @override
  String get adminBrandingSplashSection => 'หน้าจอเริ่มต้น';

  @override
  String get adminBrandingSectionWebClient => 'เว็บไคลเอนต์';

  @override
  String get adminBrandingSplashSizeHint =>
      'รูปภาพกำหนดเองควรมีอัตราส่วน 16x9 และขนาดอย่างน้อย 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'การตั้งค่าที่อยู่เซิร์ฟเวอร์';

  @override
  String get adminNetworkingSectionHttps => 'การตั้งค่า HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'การตั้งค่าการเข้าถึงระยะไกล';

  @override
  String get adminNetworkingSectionIpProtocols => 'โปรโตคอล IP';

  @override
  String get adminNetworkingSectionDiscovery => 'การค้นหาเครือข่าย';

  @override
  String get adminNetworkingSectionFirewall => 'การตั้งค่าไฟร์วอลล์และพร็อกซี';

  @override
  String get adminNetworkingLocalHttpPort => 'หมายเลขพอร์ต HTTP ภายใน';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'หมายเลขพอร์ต TCP สำหรับเซิร์ฟเวอร์ HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'รับการเชื่อมต่อผ่านพอร์ต HTTPS โดยต้องตั้งค่าใบรับรองที่ถูกต้องด้วยจึงจะมีผล.';

  @override
  String get adminNetworkingLocalHttpsPort => 'หมายเลขพอร์ต HTTPS ภายใน';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'หมายเลขพอร์ต TCP สำหรับเซิร์ฟเวอร์ HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'เพิ่มไดเรกทอรีย่อยต่อท้าย URL ของเซิร์ฟเวอร์ เช่น https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'ผูกกับที่อยู่เครือข่ายภายใน';

  @override
  String get adminNetworkingBindAddressHelp =>
      'แทนที่ที่อยู่ IP ภายในของเซิร์ฟเวอร์ HTTP เว้นว่างไว้เพื่อผูกกับทุกที่อยู่ การเปลี่ยนแปลงจำเป็นต้องรีสตาร์ต.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'ที่อยู่ IP หรือรายการ IP/netmask ของเครือข่ายที่ถือเป็นเครือข่ายภายในสำหรับขีดจำกัดแบนด์วิดท์และการเข้าถึงระยะไกล เว้นว่างไว้เพื่อถือว่าที่อยู่ RFC1918 ทั้งหมดเป็นเครือข่ายภายใน.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'ที่อยู่ IP หรือชื่อโฮสต์ของพร็อกซีที่อยู่หน้าเซิร์ฟเวอร์นี้ จำเป็นสำหรับการอ่านส่วนหัว X-Forwarded-For การเปลี่ยนแปลงจำเป็นต้องรีสตาร์ต.';

  @override
  String get adminNetworkingCustomCertPath => 'เส้นทางใบรับรอง SSL กำหนดเอง';

  @override
  String get adminNetworkingCertPathHelp =>
      'เส้นทางไปยังไฟล์ PKCS #12 ที่มีใบรับรองและคีย์ส่วนตัวสำหรับใช้ TLS บนโดเมนกำหนดเอง.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'ป้อนรหัสผ่านหากใบรับรองต้องใช้รหัสผ่าน.';

  @override
  String get adminNetworkingAllowRemote =>
      'อนุญาตการเชื่อมต่อระยะไกลมายังเซิร์ฟเวอร์นี้';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'เมื่อปิด การเชื่อมต่อระยะไกลทั้งหมดจะถูกบล็อก.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'ที่อยู่ IP หรือรายการ IP/netmask ของเครือข่ายระยะไกล เว้นว่างไว้เพื่ออนุญาตที่อยู่ระยะไกลทั้งหมด.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'โหมดตัวกรองที่อยู่ IP ระยะไกล';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'พอร์ตสาธารณะที่จับคู่กับพอร์ต HTTP ภายใน.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'พอร์ตสาธารณะที่จับคู่กับพอร์ต HTTPS ภายใน.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'เปิดใช้การค้นหาอัตโนมัติ';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'อนุญาตให้แอปค้นหาเซิร์ฟเวอร์นี้ผ่านพอร์ต UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'ใช้ URI เซิร์ฟเวอร์ที่เผยแพร่เดียวกันสำหรับการเข้าถึงภายในและภายนอก';

  @override
  String get adminNetworkingPublishedUri => 'URI เซิร์ฟเวอร์ที่เผยแพร่';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'แทนที่ URI ที่เซิร์ฟเวอร์แจ้งออกไปตามอินเทอร์เฟซหรือที่อยู่ IP ของไคลเอนต์.';

  @override
  String get adminNetworkingInternalUri => 'URI ภายใน';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI เซิร์ฟเวอร์ที่เผยแพร่สำหรับการเข้าถึงภายใน.';

  @override
  String get adminNetworkingExternalUri => 'URI ภายนอก';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI เซิร์ฟเวอร์ที่เผยแพร่สำหรับการเข้าถึงภายนอก.';

  @override
  String get adminNetworkingOtherPublishedUris => 'URI อื่นที่เผยแพร่';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI สำหรับซับเน็ตหรืออินเทอร์เฟซเดียว โดยเขียนในรูปแบบ subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'สร้างและกู้คืนสแนปช็อตของเซิร์ฟเวอร์ โดยสามารถรวมฐานข้อมูล เมทาดาตา คำบรรยาย และภาพ Trickplay ได้.';

  @override
  String get adminBackupDisclaimer =>
      'การสำรองข้อมูลอาจใช้เวลาสักครู่ขึ้นอยู่กับขนาดคลังสื่อ.';

  @override
  String get adminBackupTasksWarningTitle => 'มีงานตามกำหนดการกำลังทำงานอยู่';

  @override
  String get adminBackupTasksWarning =>
      'หยุดงานเหล่านี้หรือรอให้ทำงานเสร็จก่อนสร้างข้อมูลสำรอง.';

  @override
  String get adminBackupArchiveNotFound =>
      'เซิร์ฟเวอร์ไม่พบไฟล์ข้อมูลสำรองนี้.';

  @override
  String get adminRestoreInProgress => 'กำลังกู้คืนข้อมูล';

  @override
  String get adminRestoreWaitingForServer =>
      'กำลังรอให้เซิร์ฟเวอร์กลับมาทำงาน.';

  @override
  String get adminRestoreSucceeded => 'กู้คืนข้อมูลเสร็จสมบูรณ์';

  @override
  String get adminLogWatch => 'รับชม';

  @override
  String get adminLogStopWatching => 'หยุดดู';

  @override
  String get adminPluginInstallConfirmTitle => 'ยืนยันการติดตั้งปลั๊กอิน';

  @override
  String get adminPluginInstallDisclaimer =>
      'การติดตั้งปลั๊กอินจากบุคคลที่สามมีความเสี่ยง อาจมีโค้ดที่ไม่เสถียรหรือเป็นอันตราย และเปลี่ยนแปลงได้ตลอดเวลา ติดตั้งเฉพาะปลั๊กอินจากผู้พัฒนาที่เชื่อถือได้ และตรวจสอบสิ่งที่ปลั๊กอินทำได้ เช่น เรียกใช้บริการภายนอก ทำให้การสแกนคลังสื่อช้าลง หรือเพิ่มงานเบื้องหลัง.';

  @override
  String get adminGroupOverview => 'ภาพรวม';

  @override
  String get adminGroupLibrary => 'ไลบรารี';

  @override
  String get adminGroupPlayback => 'การเล่น';

  @override
  String get adminGroupPeople => 'ประชากร';

  @override
  String get adminGroupSystem => 'ระบบ';

  @override
  String get adminAreasLabel => 'ส่วนผู้ดูแลระบบ';

  @override
  String get adminPagesLabel => 'หน้า';

  @override
  String get adminPageDescDashboard =>
      'สถานะเซิร์ฟเวอร์ เซสชัน และกิจกรรมล่าสุด';

  @override
  String get adminPageDescAnalytics => 'ขนาดคลังสื่อ โคเดก และรูปแบบไฟล์';

  @override
  String get adminPageDescActivity => 'ทุกกิจกรรมที่เกิดขึ้นบนเซิร์ฟเวอร์';

  @override
  String get adminPageDescTasks => 'การสแกน การล้างข้อมูล และทริกเกอร์';

  @override
  String get adminPageDescLibraries => 'โฟลเดอร์ ตัวสแกน และตัวดึงเมทาดาตา';

  @override
  String get adminPageDescDisplay => 'วิธีแสดงคลังสื่อสำหรับผู้ใช้';

  @override
  String get adminPageDescMetadata => 'ภาษา ประเทศ และรูปภาพเริ่มต้น';

  @override
  String get adminPageDescNfo => 'การอ่านและบันทึกไฟล์ Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'จูนเนอร์ ข้อมูลผังรายการ และรายการที่บันทึก';

  @override
  String get adminPageDescTranscoding =>
      'การเร่งด้วยฮาร์ดแวร์ ตัวเข้ารหัส และการปรับโทนสี';

  @override
  String get adminPageDescResume => 'เกณฑ์นับว่ารายการเริ่มเล่นหรือเล่นแล้ว';

  @override
  String get adminPageDescStreaming => 'ขีดจำกัดบิตเรตระยะไกล';

  @override
  String get adminPageDescTrickplay => 'ภาพขนาดย่อแสดงตัวอย่างเมื่อเลื่อนเวลา';

  @override
  String get adminPageDescUsers => 'บัญชี การเข้าถึง และการควบคุมโดยผู้ปกครอง';

  @override
  String get adminPageDescDevices => 'อุปกรณ์ที่เข้าสู่ระบบและชื่ออุปกรณ์';

  @override
  String get adminPageDescApiKeys => 'คีย์สำหรับแอปและสคริปต์';

  @override
  String get adminPageDescSettings =>
      'ชื่อเซิร์ฟเวอร์ ภาษา เส้นทาง และประสิทธิภาพ';

  @override
  String get adminPageDescBranding =>
      'ข้อความเข้าสู่ระบบ CSS กำหนดเอง และหน้าจอเริ่มต้น';

  @override
  String get adminPageDescNetworking => 'พอร์ต HTTPS, LAN และการเข้าถึงระยะไกล';

  @override
  String get adminPageDescPlugins => 'ปลั๊กอินที่ติดตั้งและแค็ตตาล็อก';

  @override
  String get adminPageDescRepositories => 'แหล่งที่มาของปลั๊กอิน';

  @override
  String get adminPageDescBackups => 'สร้างและกู้คืนข้อมูลสำรองของเซิร์ฟเวอร์';

  @override
  String get adminPageDescLogs => 'ไฟล์บันทึกของเซิร์ฟเวอร์';

  @override
  String adminSearchSettingsHint(int count) {
    return 'ค้นหาการตั้งค่า $count รายการ';
  }

  @override
  String get adminSearchNoResults => 'ไม่พบการตั้งค่าที่ตรงกัน';

  @override
  String get adminSearchClear => 'ล้างการค้นหา';

  @override
  String get adminUnsavedChanges => 'การเปลี่ยนแปลงที่ยังไม่บันทึก';

  @override
  String get adminDiscard => 'ละทิ้ง';

  @override
  String get adminLeaveTitle => 'ละทิ้งการเปลี่ยนแปลงที่ยังไม่บันทึกหรือไม่?';

  @override
  String get adminLeaveMessage => 'การเปลี่ยนแปลงในหน้านี้ยังไม่ได้บันทึก.';

  @override
  String get adminKeepEditing => 'แก้ไขต่อ';

  @override
  String get adminDashboardLoadFailed => 'โหลดแดชบอร์ดไม่สำเร็จ';

  @override
  String get adminMediaOverview => 'ภาพรวมสื่อ';

  @override
  String get adminMediaTotalsError => 'ไม่สามารถโหลดสื่อเซิร์ฟเวอร์ทั้งหมดได้';

  @override
  String get adminMediaOverviewSubtitle =>
      'อ่านอย่างรวดเร็วเกี่ยวกับปริมาณเนื้อหาบนเซิร์ฟเวอร์นี้';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'มีการอัปเดตปลั๊กอิน: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'ปลั๊กอินที่ต้องรีสตาร์ท: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'งานที่กำหนดเวลาไว้ล้มเหลว: $count';
  }

  @override
  String get analyticsMediaDistribution => 'การกระจายสื่อ';

  @override
  String get analyticsVideoCodecs => 'ตัวแปลงสัญญาณวิดีโอ';

  @override
  String get analyticsAudioCodecs => 'ตัวแปลงสัญญาณเสียง';

  @override
  String get analyticsContainers => 'ตู้คอนเทนเนอร์';

  @override
  String get analyticsTopGenres => 'แนวเพลงยอดนิยม';

  @override
  String get analyticsReleaseYears => 'ปีที่วางจำหน่าย';

  @override
  String get analyticsContentRatings => 'การให้คะแนนเนื้อหา';

  @override
  String get analyticsRuntimeBuckets => 'ที่เก็บข้อมูลรันไทม์';

  @override
  String get analyticsFileFormats => 'รูปแบบไฟล์';

  @override
  String get analyticsNoData => 'ไม่มีข้อมูล.';

  @override
  String get adminServerInfo => 'ข้อมูลเซิร์ฟเวอร์';

  @override
  String get adminRestartPending => 'รีสตาร์ทรอดำเนินการ';

  @override
  String get adminServerPaths => 'เส้นทางเซิร์ฟเวอร์';

  @override
  String get adminServerActions => 'การดำเนินการของเซิร์ฟเวอร์';

  @override
  String get adminRestartServer => 'รีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get adminShutdownServer => 'ปิดเซิร์ฟเวอร์';

  @override
  String get adminLibraryScanStarted => 'เริ่มสแกนห้องสมุดแล้ว';

  @override
  String errorGeneric(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get adminServerRebootInProgress => 'เซิร์ฟเวอร์กำลังรีบูต';

  @override
  String get adminServerRebootMessage =>
      'เซิร์ฟเวอร์กำลังรีบูต โปรดรีสตาร์ท Moonfin';

  @override
  String get adminActiveSessions => 'เซสชันที่ใช้งานอยู่';

  @override
  String get adminSessionsLoadFailed => 'โหลดเซสชั่นไม่สำเร็จ';

  @override
  String get adminNoActiveSessions => 'ไม่มีเซสชันที่ใช้งานอยู่';

  @override
  String get adminRecentActivity => 'กิจกรรมล่าสุด';

  @override
  String get adminNoRecentActivity => 'ไม่มีกิจกรรมล่าสุด';

  @override
  String adminCommandFailed(String error) {
    return 'คำสั่งล้มเหลว: $error';
  }

  @override
  String get adminSendMessage => 'ส่งข้อความ';

  @override
  String get adminMessageTextHint => 'ข้อความ';

  @override
  String get adminSetVolume => 'ตั้งระดับเสียง';

  @override
  String get sessionPrev => 'ก่อนหน้า';

  @override
  String get sessionRewind => 'กรอกลับ';

  @override
  String get sessionForward => 'กรอไปข้างหน้า';

  @override
  String get sessionNext => 'ถัดไป';

  @override
  String get sessionVolumeDown => 'เล่ม –';

  @override
  String get sessionVolumeUp => 'เล่ม +';

  @override
  String get uhd4k => '4เค';

  @override
  String get nowPlaying => 'กำลังเล่นอยู่';

  @override
  String get volume => 'ระดับเสียง';

  @override
  String get actions => 'การดำเนินการ';

  @override
  String get videoCodec => 'ตัวแปลงสัญญาณวิดีโอ';

  @override
  String get audioCodec => 'ตัวแปลงสัญญาณเสียง';

  @override
  String get hwAccel => 'เอชดับเบิลยู แอคเซล';

  @override
  String get completion => 'เสร็จสิ้น';

  @override
  String get adminClearDates => 'วันที่ที่ชัดเจน';

  @override
  String get adminActivitySeverityAll => 'ทุกระดับความรุนแรง';

  @override
  String get adminActivityDateRange => 'ช่วงวันที่';

  @override
  String adminActivityLoadFailed(String error) {
    return 'ไม่สามารถโหลดบันทึกกิจกรรม: $error';
  }

  @override
  String get adminNoActivityEntries => 'ไม่มีรายการกิจกรรม';

  @override
  String get adminEditDeviceName => 'แก้ไขชื่ออุปกรณ์';

  @override
  String get adminCustomName => 'ชื่อที่กำหนดเอง';

  @override
  String get adminDeviceNameUpdated => 'อัปเดตชื่ออุปกรณ์แล้ว';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ไม่สามารถอัปเดตอุปกรณ์: $error';
  }

  @override
  String get adminDeleteDevice => 'ลบอุปกรณ์';

  @override
  String get adminDeviceDeleted => 'ลบอุปกรณ์แล้ว';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ไม่สามารถลบอุปกรณ์: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'นำอุปกรณ์ \"$name\" ออกหรือไม่? ผู้ใช้จะต้องลงชื่อเข้าใช้บนอุปกรณ์นี้อีกครั้ง';
  }

  @override
  String get adminDeleteAllDevices => 'ลบอุปกรณ์ทั้งหมด';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'นำอุปกรณ์ $count เครื่องออกหรือไม่? ผู้ใช้ที่ได้รับผลกระทบจะต้องลงชื่อเข้าใช้อีกครั้ง อุปกรณ์ปัจจุบันของคุณจะไม่ได้รับผลกระทบ';
  }

  @override
  String get adminDevicesDeletedAll => 'นำอุปกรณ์ออกแล้ว';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'นำอุปกรณ์ออกบางส่วนแล้ว มี $count เครื่องที่นำออกไม่ได้';
  }

  @override
  String get adminDevicesLoadFailed => 'โหลดอุปกรณ์ไม่สำเร็จ';

  @override
  String get adminSearchDevices => 'ค้นหาอุปกรณ์';

  @override
  String get adminThisDevice => 'อุปกรณ์นี้';

  @override
  String get adminEditName => 'แก้ไขชื่อ';

  @override
  String get adminLibrariesLoadFailed => 'ไม่สามารถโหลดไลบรารี';

  @override
  String get adminNoLibraries => 'ไม่มีการกำหนดค่าไลบรารี';

  @override
  String get adminScanAllLibraries => 'สแกนไลบรารีทั้งหมด';

  @override
  String get adminAddLibrary => 'เพิ่มห้องสมุด';

  @override
  String adminScanFailed(String error) {
    return 'ไม่สามารถเริ่มการสแกน: $error';
  }

  @override
  String get adminRenameLibrary => 'เปลี่ยนชื่อห้องสมุด';

  @override
  String get adminNewName => 'ชื่อใหม่';

  @override
  String adminLibraryRenamed(String name) {
    return 'ห้องสมุดเปลี่ยนชื่อเป็น \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'ไม่สามารถเปลี่ยนชื่อ: $error';
  }

  @override
  String get adminDeleteLibrary => 'ลบไลบรารี';

  @override
  String adminLibraryDeleted(String name) {
    return 'ลบห้องสมุด \"$name\" แล้ว';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ไม่สามารถลบห้องสมุด: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'ไม่สามารถเพิ่มเส้นทาง: $error';
  }

  @override
  String get adminRemovePath => 'ลบเส้นทาง';

  @override
  String adminRemovePathConfirm(String path) {
    return 'ลบ \"$path\" ออกจากห้องสมุดนี้หรือไม่';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'ไม่สามารถลบเส้นทาง: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'โหลดไลบรารี่ไม่สำเร็จ';

  @override
  String get adminNoMediaPaths => 'ไม่มีการกำหนดค่าเส้นทางสื่อ';

  @override
  String get adminAddPath => 'เพิ่มเส้นทาง';

  @override
  String get adminBrowseFilesystem => 'เรียกดูระบบไฟล์เซิร์ฟเวอร์:';

  @override
  String get adminPreferredMetadataLanguage => 'ภาษาเมทาดาทาที่ต้องการ';

  @override
  String get adminMetadataLanguageHint => 'เช่น en, de, fr';

  @override
  String get adminMetadataCountryCode => 'รหัสประเทศของข้อมูลเมตา';

  @override
  String get adminMetadataCountryHint => 'เช่น สหรัฐอเมริกา เยอรมนี ฝรั่งเศส';

  @override
  String get adminLibraryTabPaths => 'เส้นทาง';

  @override
  String get adminLibraryTabOptions => 'ตัวเลือก';

  @override
  String get adminLibraryTabDownloaders => 'ตัวดาวน์โหลด';

  @override
  String get adminLibMetadataSavers => 'ตัวบันทึกข้อมูลเมตา';

  @override
  String get adminLibSubtitleDownloaders => 'ตัวดาวน์โหลดคำบรรยาย';

  @override
  String get adminLibLyricDownloaders => 'ตัวดาวน์โหลดเนื้อเพลง';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'ตัวดาวน์โหลดข้อมูลเมตา: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ตัวดึงรูปภาพ: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'เซิร์ฟเวอร์นี้ไม่มีตัวดาวน์โหลดสำหรับคลังสื่อประเภทนี้';

  @override
  String get adminLibrarySectionGeneral => 'ทั่วไป';

  @override
  String get adminLibrarySectionMetadata => 'ข้อมูลเมตา';

  @override
  String get adminLibrarySectionEmbedded => 'ข้อมูลที่ฝังในไฟล์';

  @override
  String get adminLibrarySectionSubtitles => 'คำบรรยาย';

  @override
  String get adminLibrarySectionImages => 'รูปภาพ';

  @override
  String get adminLibrarySectionSeries => 'ซีรีส์';

  @override
  String get adminLibrarySectionMusic => 'เพลง';

  @override
  String get adminLibrarySectionMovies => 'ภาพยนตร์';

  @override
  String get adminLibRealtimeMonitor => 'เปิดการตรวจสอบแบบเรียลไทม์';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ตรวจจับการเปลี่ยนแปลงของไฟล์และประมวลผลโดยอัตโนมัติ';

  @override
  String get adminLibEnablePhotos => 'แสดงรูปภาพ';

  @override
  String get adminLibSaveLocalMetadata => 'บันทึกภาพปกลงในโฟลเดอร์สื่อ';

  @override
  String get adminLibRefreshInterval => 'รีเฟรชข้อมูลเมตาอัตโนมัติ';

  @override
  String get adminLibRefreshNever => 'ไม่เลย';

  @override
  String get adminLibDefault => 'ค่าเริ่มต้น';

  @override
  String get adminLibDisplayTitle => 'การแสดงผล';

  @override
  String get adminLibDisplaySection => 'การแสดงผลคลังสื่อ';

  @override
  String get adminLibFolderView =>
      'แสดงมุมมองโฟลเดอร์เพื่อดูโฟลเดอร์สื่อแบบธรรมดา';

  @override
  String get adminLibSpecialsInSeasons => 'แสดงตอนพิเศษในซีซันที่ออกอากาศ';

  @override
  String get adminLibGroupMovies => 'จัดกลุ่มภาพยนตร์เป็นคอลเลกชัน';

  @override
  String get adminLibGroupShows => 'จัดกลุ่มรายการเป็นคอลเลกชัน';

  @override
  String get adminLibExternalSuggestions => 'แสดงเนื้อหาภายนอกในรายการแนะนำ';

  @override
  String get adminLibDateAddedSection => 'การกำหนดวันที่เพิ่ม';

  @override
  String get adminLibDateAddedLabel => 'ใช้วันที่เพิ่มจาก';

  @override
  String get adminLibDateAddedImport => 'วันที่สแกนเข้าคลังสื่อ';

  @override
  String get adminLibDateAddedFile => 'วันที่สร้างไฟล์';

  @override
  String get adminLibMetadataTitle => 'ข้อมูลเมตาและรูปภาพ';

  @override
  String get adminLibMetadataLangSection => 'ภาษาของข้อมูลเมตาที่ต้องการ';

  @override
  String get adminLibChaptersSection => 'บท';

  @override
  String get adminLibDummyChapterDuration => 'ความยาวบทจำลอง (วินาที)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'ความยาวของบทที่สร้างขึ้นสำหรับสื่อที่ไม่มีบท ตั้งเป็น 0 เพื่อปิดใช้งาน';

  @override
  String get adminLibChapterImageResolution => 'ความละเอียดรูปภาพของบท';

  @override
  String get adminLibNfoTitle => 'การตั้งค่า NFO';

  @override
  String get adminLibNfoHelp =>
      'ข้อมูลเมตา NFO ใช้ได้กับ Kodi และไคลเอ็นต์ที่คล้ายกัน การตั้งค่านี้มีผลกับทุกคลังสื่อที่บันทึกข้อมูลเมตา NFO';

  @override
  String get adminLibKodiUser => 'ผู้ใช้ที่จะบันทึกข้อมูลการรับชมลงในไฟล์ NFO';

  @override
  String get adminLibSaveImagePaths => 'บันทึกเส้นทางรูปภาพในไฟล์ NFO';

  @override
  String get adminLibPathSubstitution =>
      'เปิดการแทนที่เส้นทางสำหรับเส้นทางรูปภาพใน NFO';

  @override
  String get adminLibExtraThumbs =>
      'คัดลอกรูป extrafanart ไปยังโฟลเดอร์ extrathumbs';

  @override
  String get adminLibNone => 'ไม่มี';

  @override
  String adminLibRefreshDays(int days) {
    return '$days วัน';
  }

  @override
  String get adminLibEmbeddedTitles => 'ใช้ชื่อเรื่องที่ฝังในไฟล์';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'ใช้ชื่อเรื่องที่ฝังในไฟล์สำหรับส่วนเสริม';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'ใช้ข้อมูลตอนที่ฝังในไฟล์';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'อนุญาตคำบรรยายที่ฝังในไฟล์';

  @override
  String get adminLibEmbeddedAllowAll => 'อนุญาตทั้งหมด';

  @override
  String get adminLibEmbeddedAllowText => 'ข้อความเท่านั้น';

  @override
  String get adminLibEmbeddedAllowImage => 'รูปภาพเท่านั้น';

  @override
  String get adminLibEmbeddedAllowNone => 'ไม่มี';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'ข้ามการดาวน์โหลดหากมีคำบรรยายฝังอยู่ในไฟล์แล้ว';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ข้ามการดาวน์โหลดหากแทร็กเสียงตรงกับภาษาที่ดาวน์โหลด';

  @override
  String get adminLibRequirePerfectMatch => 'ต้องการคำบรรยายที่ตรงกันทุกประการ';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'บันทึกคำบรรยายลงในโฟลเดอร์สื่อ';

  @override
  String get adminLibChapterImageExtraction => 'ดึงรูปภาพของบท';

  @override
  String get adminLibChapterImagesDuringScan =>
      'ดึงรูปภาพของบทระหว่างการสแกนคลังสื่อ';

  @override
  String get adminLibTrickplayExtraction => 'เปิดการดึงรูปภาพ Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'ดึงรูปภาพ Trickplay ระหว่างการสแกนคลังสื่อ';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'บันทึกรูปภาพ Trickplay ลงในโฟลเดอร์สื่อ';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'รวมซีรีส์ที่กระจายอยู่หลายโฟลเดอร์โดยอัตโนมัติ';

  @override
  String get adminLibSeasonZeroName => 'ชื่อที่แสดงของซีซัน 0';

  @override
  String get adminLibLufsScan =>
      'เปิดการสแกน LUFS เพื่อปรับระดับเสียงให้สม่ำเสมอ';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ใช้แท็กศิลปินแบบไม่มาตรฐานก่อน';

  @override
  String get adminLibAutoAddToCollection =>
      'เพิ่มภาพยนตร์ลงคอลเลกชันโดยอัตโนมัติ';

  @override
  String get adminLibraryNameRequired => 'ต้องระบุชื่อห้องสมุด';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ไม่สามารถสร้างห้องสมุด: $error';
  }

  @override
  String get adminLibraryName => 'ชื่อห้องสมุด';

  @override
  String get adminSelectedPaths => 'เส้นทางที่เลือก:';

  @override
  String get adminCreateLibrary => 'สร้างห้องสมุด';

  @override
  String get paths => 'เส้นทาง:';

  @override
  String get adminDisableUser => 'ปิดการใช้งานผู้ใช้';

  @override
  String get adminEnableUser => 'เปิดใช้งานผู้ใช้';

  @override
  String adminDisableUserConfirm(String name) {
    return 'ปิดการใช้งาน $name? พวกเขาจะไม่สามารถลงชื่อเข้าใช้ได้';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'เปิดใช้งาน $name หรือไม่ พวกเขาจะสามารถลงชื่อเข้าใช้ได้อีกครั้ง';
  }

  @override
  String adminUserDisabled(String name) {
    return 'ผู้ใช้ \"$name\" ปิดการใช้งาน';
  }

  @override
  String adminUserEnabled(String name) {
    return 'เปิดใช้งานผู้ใช้ \"$name\" แล้ว';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ไม่สามารถอัปเดตนโยบายผู้ใช้: $error';
  }

  @override
  String get adminUsersLoadFailed => 'โหลดผู้ใช้ไม่สำเร็จ';

  @override
  String get adminSearchUsers => 'ค้นหาผู้ใช้';

  @override
  String get adminEditUser => 'แก้ไขผู้ใช้';

  @override
  String get adminAddUser => 'เพิ่มผู้ใช้';

  @override
  String adminUserCreateFailed(String error) {
    return 'ไม่สามารถสร้างผู้ใช้: $error';
  }

  @override
  String get adminCreateUser => 'สร้างผู้ใช้';

  @override
  String get adminPasswordOptional => 'รหัสผ่าน (ไม่จำเป็น)';

  @override
  String get adminUsernameRequired => 'ชื่อผู้ใช้ไม่สามารถเว้นว่างได้';

  @override
  String adminSaveFailed(String error) {
    return 'ไม่สามารถบันทึก: $error';
  }

  @override
  String get adminPasswordsMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String adminFailed(String error) {
    return 'ล้มเหลว: $error';
  }

  @override
  String get adminUserLoadFailed => 'โหลดผู้ใช้ไม่สำเร็จ';

  @override
  String get adminDeleteUser => 'ลบผู้ใช้';

  @override
  String get admin => 'ผู้ดูแลระบบ';

  @override
  String get adminFullAccessWarning =>
      'ผู้ดูแลระบบสามารถเข้าถึงเซิร์ฟเวอร์ได้อย่างสมบูรณ์ ให้ด้วยความระมัดระวัง';

  @override
  String get administrator => 'ผู้ดูแลระบบ';

  @override
  String get adminHiddenUser => 'ผู้ใช้ที่ซ่อนอยู่';

  @override
  String get adminAllowMediaPlayback => 'อนุญาตให้เล่นสื่อ';

  @override
  String get adminAllowAudioTranscoding => 'อนุญาตการแปลงรหัสเสียง';

  @override
  String get adminAllowVideoTranscoding => 'อนุญาตการแปลงรหัสวิดีโอ';

  @override
  String get adminAllowRemuxing => 'อนุญาตให้รีมิกซ์';

  @override
  String get adminForceRemoteTranscoding =>
      'บังคับให้แปลงรหัสแหล่งที่มาระยะไกล';

  @override
  String get adminAllowContentDownloading => 'อนุญาตให้ดาวน์โหลดเนื้อหา';

  @override
  String get adminAllowPublicSharing => 'อนุญาตให้แชร์แบบสาธารณะ';

  @override
  String get adminAllowRemoteControl =>
      'อนุญาตให้มีการควบคุมระยะไกลของผู้ใช้รายอื่น';

  @override
  String get adminAllowSharedDeviceControl =>
      'อนุญาตการควบคุมอุปกรณ์ที่ใช้ร่วมกัน';

  @override
  String get adminAllowRemoteAccess => 'อนุญาตการเข้าถึงระยะไกล';

  @override
  String get adminLeaveEmptyNoLimit => 'เว้นว่างไว้โดยไม่มีขีดจำกัด';

  @override
  String get adminMaxActiveSessions => 'เซสชันที่ใช้งานสูงสุด';

  @override
  String get adminAllowLiveTvAccess =>
      'อนุญาตให้เข้าถึงรายการถ่ายทอดสดทางโทรทัศน์';

  @override
  String get adminAllowLiveTvManagement => 'อนุญาตการจัดการรายการทีวีถ่ายทอดสด';

  @override
  String get adminAllowCollectionManagement => 'อนุญาตให้มีการจัดการคอลเลกชัน';

  @override
  String get adminAllowSubtitleManagement => 'อนุญาตการจัดการคำบรรยาย';

  @override
  String get adminAllowLyricManagement => 'อนุญาตให้มีการจัดการเนื้อเพลง';

  @override
  String get adminEnableAllLibraryAccess =>
      'เปิดใช้งานการเข้าถึงห้องสมุดทั้งหมด';

  @override
  String get adminChangePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get adminNewPassword => 'รหัสผ่านใหม่';

  @override
  String get adminConfirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get adminSetPassword => 'ตั้งรหัสผ่าน';

  @override
  String get adminResetPassword => 'รีเซ็ตรหัสผ่าน';

  @override
  String get adminPasswordReset => 'รีเซ็ตรหัสผ่าน';

  @override
  String get adminPasswordUpdated => 'อัปเดตรหัสผ่านแล้ว';

  @override
  String get adminUserSettings => 'การตั้งค่าผู้ใช้';

  @override
  String get adminLibraryAccess => 'การเข้าถึงห้องสมุด';

  @override
  String get adminEnableAllDevices => 'เปิดใช้งานการเข้าถึงอุปกรณ์ทั้งหมด';

  @override
  String get adminEnableAllChannels => 'เปิดให้เข้าถึงทุกช่องทาง';

  @override
  String get adminParentalControl => 'การควบคุมโดยผู้ปกครอง';

  @override
  String get adminMaxParentalRating => 'เรตผู้ปกครองสูงสุดที่อนุญาต';

  @override
  String get adminMaxParentalRatingHint =>
      'เนื้อหาที่มีเรตสูงกว่านี้จะถูกซ่อนจากผู้ใช้รายนี้';

  @override
  String get adminParentalRatingNone => 'ไม่มี';

  @override
  String get adminBlockUnratedItems =>
      'บล็อกรายการที่ไม่มีข้อมูลเรตหรือมีเรตที่ไม่รู้จัก';

  @override
  String get adminUnratedBook => 'หนังสือ';

  @override
  String get adminUnratedChannelContent => 'ช่อง';

  @override
  String get adminUnratedLiveTvChannel => 'ทีวีสด';

  @override
  String get adminUnratedMovie => 'ภาพยนตร์';

  @override
  String get adminUnratedMusic => 'เพลง';

  @override
  String get adminUnratedTrailer => 'ตัวอย่าง';

  @override
  String get adminUnratedSeries => 'รายการ';

  @override
  String get adminAccessSchedules => 'ตารางการเข้าถึง';

  @override
  String get adminAccessSchedulesHint =>
      'อนุญาตให้เข้าถึงเฉพาะช่วงเวลาที่กำหนดไว้ด้านล่าง หากไม่ได้ตั้งตารางไว้จะเข้าถึงได้ตลอดทั้งวัน';

  @override
  String get adminAddSchedule => 'เพิ่มตาราง';

  @override
  String get adminScheduleDay => 'วัน';

  @override
  String get adminScheduleStart => 'เริ่ม';

  @override
  String get adminScheduleEnd => 'สิ้นสุด';

  @override
  String get adminDayEveryday => 'ทุกวัน';

  @override
  String get adminDayWeekday => 'วันธรรมดา';

  @override
  String get adminDayWeekend => 'วันหยุดสุดสัปดาห์';

  @override
  String get adminDaySunday => 'วันอาทิตย์';

  @override
  String get adminDayMonday => 'วันจันทร์';

  @override
  String get adminDayTuesday => 'วันอังคาร';

  @override
  String get adminDayWednesday => 'วันพุธ';

  @override
  String get adminDayThursday => 'วันพฤหัสบดี';

  @override
  String get adminDayFriday => 'วันศุกร์';

  @override
  String get adminDaySaturday => 'วันเสาร์';

  @override
  String get adminAllowedTags => 'แท็กที่อนุญาต';

  @override
  String get adminAllowedTagsHint =>
      'แสดงเฉพาะเนื้อหาที่มีแท็กเหล่านี้ เว้นว่างไว้เพื่ออนุญาตทั้งหมด';

  @override
  String get adminBlockedTags => 'แท็กที่ถูกบล็อก';

  @override
  String get adminBlockedTagsHint =>
      'เนื้อหาที่มีแท็กเหล่านี้จะถูกซ่อนจากผู้ใช้รายนี้';

  @override
  String get adminAddTag => 'เพิ่มแท็ก';

  @override
  String get adminAuthProvider => 'ผู้ให้บริการการยืนยันตัวตน';

  @override
  String get adminPasswordResetProvider => 'ผู้ให้บริการรีเซ็ตรหัสผ่าน';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'จำนวนครั้งสูงสุดที่เข้าสู่ระบบล้มเหลวก่อนถูกล็อก';

  @override
  String get adminLoginAttemptsHint =>
      'ตั้งเป็น 0 เพื่อใช้ค่าเริ่มต้น หรือ -1 เพื่อปิดการล็อก';

  @override
  String get adminSyncPlayAccess => 'การเข้าถึง SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'อนุญาตให้สร้างและเข้าร่วมกลุ่ม';

  @override
  String get adminSyncPlayJoin => 'อนุญาตให้เข้าร่วมกลุ่ม';

  @override
  String get adminSyncPlayNone => 'ไม่มีสิทธิ์เข้าถึง';

  @override
  String get adminContentDeletionFolders => 'อนุญาตให้ลบเนื้อหาจาก';

  @override
  String get adminResetPasswordWarning =>
      'นี่จะเป็นการลบรหัสผ่าน ผู้ใช้จะสามารถเข้าสู่ระบบได้โดยไม่ต้องใช้รหัสผ่าน';

  @override
  String adminServerReturnedHttp(int status) {
    return 'เซิร์ฟเวอร์ส่งคืน HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $name';
  }

  @override
  String adminUserDeleted(String name) {
    return 'ลบผู้ใช้ \"$name\" แล้ว';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ไม่สามารถลบผู้ใช้: $error';
  }

  @override
  String get adminCreateApiKey => 'สร้างคีย์ API';

  @override
  String get adminAppName => 'ชื่อแอป';

  @override
  String get adminApiKeyCreated => 'สร้างคีย์ API แล้ว';

  @override
  String get adminApiKeyCreatedNoToken =>
      'สร้างคีย์สำเร็จแล้ว เซิร์ฟเวอร์ไม่ได้ส่งคืนโทเค็น ตรวจสอบคีย์ API ของเซิร์ฟเวอร์';

  @override
  String get adminKeyCopied => 'คัดลอกคีย์ไปยังคลิปบอร์ดแล้ว';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'ไม่สามารถสร้างรหัส: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'โทเค็นคีย์หายไปจากการตอบกลับของเซิร์ฟเวอร์';

  @override
  String get adminRevokeApiKey => 'เพิกถอนคีย์ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'เพิกถอนรหัสสำหรับ $name?';
  }

  @override
  String get adminApiKeyRevoked => 'คีย์ API ถูกเพิกถอนแล้ว';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ไม่สามารถเพิกถอนรหัส: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'โหลดคีย์ API ไม่สำเร็จ';

  @override
  String get adminApiKeysTitle => 'คีย์ API';

  @override
  String get adminCreateKey => 'สร้างคีย์';

  @override
  String get adminNoApiKeys => 'ไม่พบคีย์ API';

  @override
  String get adminUnknownApp => 'แอปที่ไม่รู้จัก';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'โทเค็น: $token\\nสร้างแล้ว: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'สร้างข้อมูลสำรอง';

  @override
  String get adminBackupDatabase => 'ฐานข้อมูล';

  @override
  String get adminBackupDatabaseAlways => 'รวมไว้เสมอ';

  @override
  String get adminBackupMetadata => 'ข้อมูลเมตา';

  @override
  String get adminBackupSubtitles => 'คำบรรยาย';

  @override
  String get adminBackupTrickplay => 'รูปภาพ Trickplay';

  @override
  String get adminCreatingBackup => 'กำลังสร้างข้อมูลสำรอง...';

  @override
  String get adminBackupCreated => 'สร้างข้อมูลสำรองเรียบร้อยแล้ว';

  @override
  String adminBackupCreateFailed(String error) {
    return 'ไม่สามารถสร้างข้อมูลสำรอง: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'เส้นทางสำรองขาดหายไปในการตอบกลับของเซิร์ฟเวอร์';

  @override
  String adminBackupManifest(String name) {
    return 'รายการ: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'ไม่สามารถโหลดรายการ: $error';
  }

  @override
  String get adminConfirmRestore => 'ยืนยันการคืนค่า';

  @override
  String get adminRestoringBackup => 'กำลังคืนค่าข้อมูลสำรอง...';

  @override
  String adminRestoreFailed(String error) {
    return 'ไม่สามารถกู้คืนข้อมูลสำรอง: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'โหลดข้อมูลสำรองไม่สำเร็จ';

  @override
  String get adminCreateBackup => 'สร้างข้อมูลสำรอง';

  @override
  String get adminNoBackups => 'ไม่พบข้อมูลสำรอง';

  @override
  String get adminViewDetails => 'ดูรายละเอียด';

  @override
  String get restore => 'คืนค่า';

  @override
  String get adminLogsLoadFailed => 'โหลดบันทึกเซิร์ฟเวอร์ไม่สำเร็จ';

  @override
  String get adminNoLogFiles => 'ไม่พบไฟล์บันทึก';

  @override
  String get adminLogCopied => 'คัดลอกบันทึกไปยังคลิปบอร์ดแล้ว';

  @override
  String get adminSaveLogFile => 'บันทึกไฟล์บันทึก';

  @override
  String adminSavedTo(String path) {
    return 'บันทึกไปที่ $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ไม่สามารถบันทึกไฟล์: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'ไม่สามารถโหลด $fileName';
  }

  @override
  String get adminSearchInLog => 'ค้นหาในบันทึก';

  @override
  String get adminNoMatchingLines => 'ไม่มีบรรทัดที่ตรงกัน';

  @override
  String adminTasksLoadFailed(String error) {
    return 'ไม่สามารถโหลดงาน: $error';
  }

  @override
  String get adminNoScheduledTasks => 'ไม่พบงานที่กำหนดเวลาไว้';

  @override
  String get adminNoTasksMatchFilter => 'ไม่มีงานที่ตรงกับตัวกรองปัจจุบัน';

  @override
  String adminTaskStartFailed(String error) {
    return 'ไม่สามารถเริ่มงาน: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'ไม่สามารถหยุดงาน: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'ไม่สามารถโหลดงาน: $error';
  }

  @override
  String get adminRunNow => 'วิ่งตอนนี้';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ไม่สามารถลบทริกเกอร์: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ไม่สามารถเพิ่มทริกเกอร์: $error';
  }

  @override
  String get adminLastExecution => 'การดำเนินการครั้งสุดท้าย';

  @override
  String get adminTriggers => 'ทริกเกอร์';

  @override
  String get adminAddTrigger => 'เพิ่มทริกเกอร์';

  @override
  String get adminNoTriggers => 'ไม่มีการกำหนดค่าทริกเกอร์';

  @override
  String get adminTriggerType => 'ประเภททริกเกอร์';

  @override
  String get adminNoLimit => 'ไม่มีขีดจำกัด';

  @override
  String adminHours(String hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String get adminDayOfWeek => 'วันในสัปดาห์';

  @override
  String get adminSearchPlugins => 'ค้นหาปลั๊กอิน...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'ไม่สามารถสลับปลั๊กอิน: $error';
  }

  @override
  String get adminUninstallPlugin => 'ถอนการติดตั้งปลั๊กอิน';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการถอนการติดตั้ง \"$name\"';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'ไม่สามารถถอนการติดตั้งปลั๊กอิน: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'ไม่สามารถติดตั้งแพ็คเกจ: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'ไม่สามารถติดตั้งการอัปเดต: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'ไม่สามารถโหลดปลั๊กอิน: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ไม่มีปลั๊กอินที่ตรงกับการค้นหาของคุณ';

  @override
  String get adminNoPluginsInstalled => 'ไม่มีการติดตั้งปลั๊กอิน';

  @override
  String adminInstallUpdate(String version) {
    return 'ติดตั้งการอัปเดต (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'ไม่สามารถโหลดแคตตาล็อก: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'ไม่มีแพ็คเกจที่ตรงกับการค้นหาของคุณ';

  @override
  String get adminNoPackagesAvailable => 'ไม่มีแพ็คเกจให้เลือก';

  @override
  String get adminExperimentalIntegration => 'บูรณาการการทดลอง';

  @override
  String get adminExperimentalWarning =>
      'การรวมการตั้งค่าปลั๊กอินยังอยู่ในช่วงทดลอง หน้าการตั้งค่าบางหน้าอาจแสดงผลไม่ถูกต้อง';

  @override
  String get continueAction => 'ดำเนินการต่อ';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" จะถูกลบออกหลังจากรีสตาร์ทเซิร์ฟเวอร์';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'ไม่สามารถถอนการติดตั้ง: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'กำลังอัปเดต \"$name\" เป็น v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'ไม่สามารถโหลดปลั๊กอิน: $error';
  }

  @override
  String get adminPluginNotFound => 'ไม่พบปลั๊กอิน';

  @override
  String adminPluginVersion(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get adminEnablePlugin => 'เปิดใช้งานปลั๊กอิน';

  @override
  String get adminPluginSettingsPage => 'หน้าการตั้งค่าปลั๊กอิน';

  @override
  String get adminRevisionHistory => 'ประวัติการแก้ไข';

  @override
  String get adminNoChangelog => 'ไม่มีบันทึกการเปลี่ยนแปลง';

  @override
  String get adminRemoveRepository => 'ลบพื้นที่เก็บข้อมูล';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ \"$name\"';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'ไม่สามารถบันทึกที่เก็บข้อมูล: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'ไม่สามารถโหลดที่เก็บข้อมูล: $error';
  }

  @override
  String get adminRepositoryNameHint => 'เช่น Jellyfin มีเสถียรภาพ';

  @override
  String get adminRepositoryUrl => 'URL ที่เก็บ';

  @override
  String get adminAddEntry => 'เพิ่มรายการ';

  @override
  String get adminInvalidUrl => 'URL ไม่ถูกต้อง';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'ไม่สามารถโหลดการตั้งค่าปลั๊กอิน: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'ไม่สามารถเปิด $uri';
  }

  @override
  String get adminOpenInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get adminOpenExternally => 'เปิดจากภายนอก';

  @override
  String get adminGeneralSettings => 'การตั้งค่าทั่วไป';

  @override
  String get adminServerName => 'ชื่อเซิร์ฟเวอร์';

  @override
  String get adminPreferredMetadataCountry => 'ประเทศข้อมูลเมตาที่ต้องการ';

  @override
  String get adminCachePath => 'เส้นทางแคช';

  @override
  String get adminMetadataPath => 'เส้นทางข้อมูลเมตา';

  @override
  String get adminLibraryScanConcurrency => 'การสแกนห้องสมุดพร้อมกัน';

  @override
  String get adminParallelImageEncodingLimit =>
      'ขีดจำกัดการเข้ารหัสรูปภาพแบบขนาน';

  @override
  String get adminSlowResponseThreshold => 'เกณฑ์การตอบสนองช้า (มิลลิวินาที)';

  @override
  String get adminBrandingLoadFailed => 'โหลดการตั้งค่าการสร้างแบรนด์ไม่สำเร็จ';

  @override
  String get adminLoginDisclaimer => 'ข้อจำกัดความรับผิดชอบในการเข้าสู่ระบบ';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML ที่แสดงด้านล่างแบบฟอร์มเข้าสู่ระบบ';

  @override
  String get adminCustomCss => 'CSS ที่กำหนดเอง';

  @override
  String get adminCustomCssHint => 'CSS แบบกำหนดเองนำไปใช้กับเว็บอินเตอร์เฟส';

  @override
  String get adminEnableSplashScreen => 'เปิดใช้งานหน้าจอเริ่มต้น';

  @override
  String get adminStreamingLoadFailed => 'โหลดการตั้งค่าการสตรีมไม่สำเร็จ';

  @override
  String get adminStreamingDescription =>
      'ตั้งค่าขีดจำกัดบิตเรตการสตรีมทั่วโลกสำหรับการเชื่อมต่อระยะไกล';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'ขีดจำกัดบิตเรตไคลเอ็นต์ระยะไกล (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'เว้นว่างไว้หรือ 0 แทนไม่จำกัด';

  @override
  String get adminPlaybackLoadFailed => 'โหลดการตั้งค่าการเล่นไม่สำเร็จ';

  @override
  String get adminHardwareAcceleration => 'การเร่งความเร็วด้วยฮาร์ดแวร์';

  @override
  String get adminVaapiDevice => 'อุปกรณ์ VA-API';

  @override
  String get adminEnableHardwareEncoding => 'เปิดใช้งานการเข้ารหัสฮาร์ดแวร์';

  @override
  String get adminEnableHardwareDecoding =>
      'เปิดใช้งานการถอดรหัสฮาร์ดแวร์สำหรับ:';

  @override
  String get adminEncodingThreads => 'การเข้ารหัสเธรด';

  @override
  String get adminAutomatic => '0 = อัตโนมัติ';

  @override
  String get adminTranscodingTempPath => 'เส้นทางการแปลงรหัสชั่วคราว';

  @override
  String get adminEnableFallbackFont => 'เปิดใช้งานแบบอักษรทางเลือก';

  @override
  String get adminFallbackFontPath => 'เส้นทางแบบอักษรทางเลือก';

  @override
  String get adminAllowSegmentDeletion => 'อนุญาตให้ลบส่วน';

  @override
  String get adminSegmentKeepSeconds => 'แบ่งกลุ่ม (วินาที)';

  @override
  String get adminThrottleBuffering => 'การบัฟเฟอร์คันเร่ง';

  @override
  String get adminTrickplayLoadFailed => 'โหลดการตั้งค่า Trickplay ไม่สำเร็จ';

  @override
  String get adminEnableHardwareAcceleration =>
      'เปิดใช้งานการเร่งด้วยฮาร์ดแวร์';

  @override
  String get adminEnableKeyFrameExtraction =>
      'เปิดใช้งานการแยกคีย์เฟรมเท่านั้น';

  @override
  String get adminKeyFrameSubtitle => 'เร็วกว่าแต่ความแม่นยำต่ำกว่า';

  @override
  String get adminScanBehavior => 'ลักษณะการสแกน';

  @override
  String get adminProcessPriority => 'ลำดับความสำคัญของกระบวนการ';

  @override
  String get adminImageSettings => 'การตั้งค่าภาพ';

  @override
  String get adminIntervalMs => 'ช่วงเวลา (มิลลิวินาที)';

  @override
  String get adminCaptureFrameSubtitle => 'ความถี่ในการจับภาพเฟรม';

  @override
  String get adminWidthResolutions => 'ความละเอียดความกว้าง';

  @override
  String get adminTileWidth => 'ความกว้างของกระเบื้อง';

  @override
  String get adminTileHeight => 'ความสูงของกระเบื้อง';

  @override
  String get adminQualitySubtitle =>
      'ค่าที่ต่ำกว่า = คุณภาพที่ดีขึ้น ไฟล์ที่ใหญ่ขึ้น';

  @override
  String get adminProcessThreads => 'ประมวลผลเธรด';

  @override
  String get adminResumeLoadFailed => 'โหลดการตั้งค่าประวัติต่อไม่สำเร็จ';

  @override
  String get adminResumeDescription =>
      'กำหนดค่าเมื่อควรทำเครื่องหมายเนื้อหาว่าเล่นบางส่วนหรือเล่นทั้งหมด';

  @override
  String get adminMinResumePercentage => 'เปอร์เซ็นต์เรซูเม่ขั้นต่ำ';

  @override
  String get adminMinResumeSubtitle =>
      'เนื้อหาจะต้องเล่นเกินเปอร์เซ็นต์นี้เพื่อบันทึกความคืบหน้า';

  @override
  String get adminMaxResumePercentage => 'เปอร์เซ็นต์เรซูเม่สูงสุด';

  @override
  String get adminMaxResumeSubtitle =>
      'เนื้อหาจะถือว่าเล่นได้เต็มที่หลังจากเปอร์เซ็นต์นี้';

  @override
  String get adminMinResumeDuration => 'ระยะเวลาเรซูเม่ขั้นต่ำ (วินาที)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'รายการที่สั้นกว่านี้ไม่สามารถดำเนินการต่อได้';

  @override
  String get adminMinAudiobookResume =>
      'เปอร์เซ็นต์ประวัติย่อขั้นต่ำของหนังสือเสียง';

  @override
  String get adminMaxAudiobookResume =>
      'เปอร์เซ็นต์ประวัติย่อสูงสุดของหนังสือเสียง';

  @override
  String get adminNetworkingLoadFailed => 'โหลดการตั้งค่าเครือข่ายไม่สำเร็จ';

  @override
  String get adminNetworkingWarning =>
      'การเปลี่ยนแปลงการตั้งค่าเครือข่ายอาจต้องรีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get adminEnableRemoteAccess => 'เปิดใช้งานการเข้าถึงระยะไกล';

  @override
  String get ports => 'พอร์ต';

  @override
  String get adminHttpPort => 'พอร์ต HTTP';

  @override
  String get adminHttpsPort => 'พอร์ต HTTPS';

  @override
  String get adminPublicHttpsPort => 'พอร์ต HTTPS สาธารณะ';

  @override
  String get adminBaseUrl => 'URL ฐาน';

  @override
  String get adminBaseUrlHint => 'เช่น /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'เปิดใช้งาน HTTPS';

  @override
  String get adminLocalNetwork => 'เครือข่ายท้องถิ่น';

  @override
  String get adminLocalNetworkAddresses => 'ที่อยู่เครือข่ายท้องถิ่น';

  @override
  String get adminKnownProxies => 'ผู้รับมอบฉันทะที่รู้จัก';

  @override
  String get adminRemoteIpFilter => 'ตัวกรอง IP ระยะไกล';

  @override
  String get adminRemoteIpFilterEntries => 'ตัวกรอง IP ระยะไกล';

  @override
  String get adminCertificatePath => 'เส้นทางใบรับรอง';

  @override
  String get whitelist => 'ไวท์ลิสต์';

  @override
  String get blacklist => 'บัญชีดำ';

  @override
  String get notSet => 'ไม่ได้ตั้งค่า';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'ไม่สามารถโหลดข้อมูลเมตา: $error';
  }

  @override
  String get adminRefreshMetadata => 'รีเฟรชข้อมูลเมตา';

  @override
  String get recursive => 'ซ้ำ';

  @override
  String get adminReplaceAllMetadata => 'แทนที่ข้อมูลเมตาทั้งหมด';

  @override
  String get adminMetadataRefreshRequested => 'ร้องขอการรีเฟรชข้อมูลเมตา';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'ไม่สามารถรีเฟรชข้อมูลเมตา: $error';
  }

  @override
  String get adminNoRemoteMatches => 'ไม่พบการแข่งขันระยะไกล';

  @override
  String get adminRemoteResults => 'ผลลัพธ์ระยะไกล';

  @override
  String get adminRemoteMetadataApplied => 'ใช้ข้อมูลเมตาระยะไกลแล้ว';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'การค้นหาระยะไกลล้มเหลว: $error';
  }

  @override
  String get adminUpdateContentType => 'อัปเดตประเภทเนื้อหา';

  @override
  String get adminContentType => 'ประเภทเนื้อหา';

  @override
  String get adminContentTypeUpdated => 'อัปเดตประเภทเนื้อหาแล้ว';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'ไม่สามารถอัปเดตประเภทเนื้อหา: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'โหลดตัวแก้ไขข้อมูลเมตาไม่สำเร็จ';

  @override
  String get adminNoPeopleEntries => 'ไม่มีรายการบุคคล';

  @override
  String get adminNoExternalIds => 'ไม่มีรหัสภายนอก';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType อัปเดตรูปภาพแล้ว';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ไม่สามารถดาวน์โหลดภาพ: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'รูปแบบภาพที่ไม่รองรับ';

  @override
  String get adminImageReadFailed => 'ไม่สามารถอ่านรูปภาพที่เลือก';

  @override
  String adminImageUploaded(String imageType) {
    return 'อัปโหลดรูปภาพ $imageType แล้ว';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ไม่สามารถอัปโหลดภาพ: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'ลบรูปภาพ $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'ลบรูปภาพ $imageType แล้ว';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ลบรูปภาพไม่สำเร็จ: $error';
  }

  @override
  String get adminAllProviders => 'ผู้ให้บริการทั้งหมด';

  @override
  String get adminNoRemoteImages => 'ไม่พบภาพระยะไกล';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'การค้นพบจูนเนอร์ล้มเหลว: $error';
  }

  @override
  String get adminTunerTypeM3u => 'จูนเนอร์ M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ไฟล์หรือ URL';

  @override
  String get adminTunerIpAddress => 'ที่อยู่ IP ของจูนเนอร์';

  @override
  String get adminTunerFriendlyName => 'ชื่อที่จดจำง่าย';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'ขีดจำกัดการเชื่อมต่อพร้อมกัน';

  @override
  String get adminTunerCountHelp =>
      'จำนวนสตรีมสูงสุดที่จูนเนอร์รองรับพร้อมกัน ตั้งเป็น 0 เพื่อไม่จำกัด';

  @override
  String get adminTunerFallbackBitrate => 'บิตเรตสตรีมมิงสูงสุดสำรอง';

  @override
  String get adminTunerImportFavoritesOnly => 'นำเข้าเฉพาะช่องรายการโปรด';

  @override
  String get adminTunerAllowHwTranscoding => 'อนุญาตการแปลงสัญญาณด้วยฮาร์ดแวร์';

  @override
  String get adminTunerAllowFmp4 => 'อนุญาตคอนเทนเนอร์แปลงสัญญาณ fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'อนุญาตการแชร์สตรีม';

  @override
  String get adminTunerEnableStreamLooping => 'เปิดการวนซ้ำสตรีม';

  @override
  String get adminTunerIgnoreDts => 'ละเว้น DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'อ่านอินพุตตามอัตราเฟรมดั้งเดิม';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ไฟล์หรือ URL';

  @override
  String get adminXmltvMoviePrefix => 'คำนำหน้าภาพยนตร์';

  @override
  String get adminXmltvMovieCategories => 'หมวดหมู่ภาพยนตร์';

  @override
  String get adminXmltvCategoriesHelp =>
      'คั่นหลายหมวดหมู่ด้วยเครื่องหมายขีดตั้ง (|)';

  @override
  String get adminXmltvKidsCategories => 'หมวดหมู่สำหรับเด็ก';

  @override
  String get adminXmltvNewsCategories => 'หมวดหมู่ข่าว';

  @override
  String get adminXmltvSportsCategories => 'หมวดหมู่กีฬา';

  @override
  String get adminSdUsername => 'ชื่อผู้ใช้';

  @override
  String get adminSdPassword => 'รหัสผ่าน';

  @override
  String get adminSdCountry => 'ประเทศ';

  @override
  String get adminSdCountrySelect => 'เลือกประเทศ';

  @override
  String get adminSdPostalCode => 'รหัสไปรษณีย์';

  @override
  String get adminEnableAllTuners => 'เปิดใช้งานจูนเนอร์ทั้งหมด';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ไม่สามารถลบจูนเนอร์: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ไม่สามารถลบผู้ให้บริการ: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'เส้นทางการบันทึกซีรีส์';

  @override
  String get adminMovieRecordingPath => 'เส้นทางบันทึกภาพยนตร์';

  @override
  String get adminGuideDaysAuto => 'อัตโนมัติ';

  @override
  String get adminRecordingPostProcessor =>
      'เส้นทางแอปพลิเคชันประมวลผลหลังบันทึก';

  @override
  String get adminRecordingPostProcessorArgs =>
      'อาร์กิวเมนต์ของตัวประมวลผลหลังบันทึก';

  @override
  String get adminSaveRecordingNfo => 'บันทึกข้อมูลเมตา NFO ของรายการที่บันทึก';

  @override
  String get adminSaveRecordingImages => 'บันทึกรูปภาพของรายการที่บันทึก';

  @override
  String get adminLiveTvSectionPaths => 'เส้นทางการบันทึก';

  @override
  String get adminLiveTvSectionPostProcessing => 'การประมวลผลหลังบันทึก';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'ไม่สามารถบันทึกการตั้งค่า: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'โหลดการดูแลระบบรายการสดทางทีวีไม่สำเร็จ';

  @override
  String get adminTunerDevices => 'อุปกรณ์จูนเนอร์';

  @override
  String get adminNoTunerHosts => 'ไม่มีโฮสต์จูนเนอร์ที่กำหนดค่าไว้';

  @override
  String get adminGuideProviders => 'ผู้ให้บริการคู่มือ';

  @override
  String get adminGuideRefreshStarted => 'เริ่มรีเฟรชข้อมูลผังรายการแล้ว';

  @override
  String get adminGuideRefreshUnavailable =>
      'งานรีเฟรชผังรายการไม่พร้อมใช้งานบนเซิร์ฟเวอร์นี้';

  @override
  String get adminNoListingProviders =>
      'ไม่มีผู้ให้บริการรายชื่อที่กำหนดค่าไว้';

  @override
  String get adminSettingsSaved => 'บันทึกการตั้งค่าแล้ว';

  @override
  String get adminBackupsNotAvailable =>
      'ไม่มีการสำรองข้อมูลบนเซิร์ฟเวอร์รุ่นนี้';

  @override
  String get adminRestoreWarning1 =>
      'การกู้คืนจะแทนที่ข้อมูลเซิร์ฟเวอร์ปัจจุบันทั้งหมดด้วยข้อมูลที่สำรองไว้';

  @override
  String get adminRestoreWarning2 =>
      'การตั้งค่าเซิร์ฟเวอร์ ผู้ใช้ และข้อมูลไลบรารีปัจจุบันจะถูกเขียนทับ';

  @override
  String get adminRestoreWarning3 => 'เซิร์ฟเวอร์จะรีสตาร์ทหลังจากการคืนค่า';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'กู้คืนข้อมูลสำรอง $name ทันทีหรือไม่';
  }

  @override
  String get adminBackupsTitle => 'การสำรองข้อมูล';

  @override
  String get adminUnknownDate => 'ไม่ทราบวันที่';

  @override
  String get adminUnnamedBackup => 'ข้อมูลสำรองที่ไม่มีชื่อ';

  @override
  String get adminApply => 'นำไปใช้';

  @override
  String get adminLogsTitle => 'บันทึกเซิร์ฟเวอร์';

  @override
  String get adminLogsNewestFirst => 'ใหม่ล่าสุดก่อน';

  @override
  String get adminLogsOldestFirst => 'เก่าแก่ที่สุดก่อน';

  @override
  String get adminLogsJustNow => 'แค่ตอนนี้';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m ที่แล้ว';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h ที่แล้ว';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d ที่แล้ว';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'ไม่สามารถโหลด $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'การแข่งขัน $count';
  }

  @override
  String get adminLogViewerNoMatches => 'ไม่มีบรรทัดที่ตรงกัน';

  @override
  String get adminMetadataEditorTitle => 'ตัวแก้ไขข้อมูลเมตา';

  @override
  String get adminMetadataIdentify => 'ระบุข้อมูล';

  @override
  String get adminMetadataType => 'พิมพ์';

  @override
  String get adminMetadataDetails => 'รายละเอียด';

  @override
  String get adminMetadataExternalIds => 'รหัสภายนอก';

  @override
  String get adminMetadataImages => 'รูปภาพ';

  @override
  String get adminMetadataFieldTitle => 'ชื่อเรื่อง';

  @override
  String get adminMetadataFieldSortTitle => 'เรียงลำดับชื่อเรื่อง';

  @override
  String get adminMetadataFieldOriginalTitle => 'ชื่อเดิม';

  @override
  String get adminMetadataFieldPremiereDate => 'วันที่เข้าฉาย (ปปปป-ดด-วว)';

  @override
  String get adminMetadataFieldEndDate => 'วันที่สิ้นสุด (ปปปป-ดด-วว)';

  @override
  String get adminMetadataFieldProductionYear => 'ปีที่ผลิต';

  @override
  String get adminMetadataFieldOfficialRating => 'การจัดอันดับอย่างเป็นทางการ';

  @override
  String get adminMetadataFieldCommunityRating => 'การให้คะแนนโดยชุมชน';

  @override
  String get adminMetadataFieldCriticRating => 'การให้คะแนนนักวิจารณ์';

  @override
  String get adminMetadataFieldCustomRating => 'เรตอายุกำหนดเอง';

  @override
  String get adminMetadataFieldTagline => 'สโลแกน';

  @override
  String get adminMetadataFieldOverview => 'ภาพรวม';

  @override
  String get adminMetadataFieldDisplayOrder => 'ลำดับการแสดงผล';

  @override
  String get adminMetadataDisplayOrderAired => 'วันออกอากาศ';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'วันออกอากาศเดิม';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'สัมบูรณ์';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'ดิจิทัล';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'เส้นเรื่อง';

  @override
  String get adminMetadataDisplayOrderProduction => 'ลำดับการผลิต';

  @override
  String get adminMetadataDisplayOrderTv => 'ทีวี';

  @override
  String get adminMetadataDisplayOrderAlternate => 'ทางเลือก';

  @override
  String get adminMetadataDisplayOrderRegional => 'ภูมิภาค';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD ทางเลือก';

  @override
  String get adminMetadataDisplayOrderDateModified => 'วันที่แก้ไข';

  @override
  String get adminMetadataDisplayOrderSortName => 'ชื่อสำหรับเรียงลำดับ';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'วันที่เผยแพร่';

  @override
  String get adminMetadataSettings => 'การตั้งค่าข้อมูลเมตา';

  @override
  String get adminMetadataDownloadLanguage => 'ภาษาดาวน์โหลดที่ต้องการ';

  @override
  String get adminMetadataCountryRegion => 'ประเทศ/ภูมิภาค';

  @override
  String get adminMetadataInheritHelp =>
      'คงไว้ที่ค่าเริ่มต้นเพื่อใช้การตั้งค่าจากรายการหลัก หรือค่าเริ่มต้นของเซิร์ฟเวอร์.';

  @override
  String get adminMetadataField3DFormat => 'รูปแบบ 3D';

  @override
  String get adminMetadataPersonKindActor => 'นักแสดง';

  @override
  String get adminMetadataPersonKindDirector => 'ผู้กำกับ';

  @override
  String get adminMetadataPersonKindComposer => 'ผู้ประพันธ์เพลง';

  @override
  String get adminMetadataPersonKindWriter => 'ผู้เขียนบท';

  @override
  String get adminMetadataPersonKindGuestStar => 'นักแสดงรับเชิญ';

  @override
  String get adminMetadataPersonKindProducer => 'ผู้อำนวยการสร้าง';

  @override
  String get adminMetadataPersonKindConductor => 'วาทยกร';

  @override
  String get adminMetadataPersonKindLyricist => 'ผู้แต่งเนื้อร้อง';

  @override
  String get adminMetadataPersonKindArranger => 'ผู้เรียบเรียงดนตรี';

  @override
  String get adminMetadataPersonKindEngineer => 'วิศวกรเสียง';

  @override
  String get adminMetadataPersonKindMixer => 'ผู้มิกซ์เสียง';

  @override
  String get adminMetadataPersonKindRemixer => 'ผู้รีมิกซ์';

  @override
  String get adminMetadataPersonKindCreator => 'ผู้สร้าง';

  @override
  String get adminMetadataPersonKindArtist => 'ศิลปิน';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ศิลปินประจำอัลบั้ม';

  @override
  String get adminMetadataPersonKindAuthor => 'ผู้เขียน';

  @override
  String get adminMetadataPersonKindIllustrator => 'ผู้วาดภาพประกอบ';

  @override
  String get adminMetadataPersonKindPenciller => 'ผู้ร่างลายเส้น';

  @override
  String get adminMetadataPersonKindInker => 'ผู้ตัดเส้นหมึก';

  @override
  String get adminMetadataPersonKindColorist => 'ผู้ลงสี';

  @override
  String get adminMetadataPersonKindLetterer => 'ผู้จัดวางตัวอักษร';

  @override
  String get adminMetadataPersonKindCoverArtist => 'ผู้ออกแบบปก';

  @override
  String get adminMetadataPersonKindEditor => 'บรรณาธิการ';

  @override
  String get adminMetadataPersonKindTranslator => 'ผู้แปล';

  @override
  String get adminMetadataPersonKindNarrator => 'ผู้บรรยาย';

  @override
  String get adminMetadataAirDays => 'วันออกอากาศ';

  @override
  String get adminMetadataLockItem =>
      'ล็อกรายการนี้เพื่อป้องกันการเปลี่ยนแปลงข้อมูลเมตาในอนาคต';

  @override
  String get adminMetadataEnabledFields => 'ฟิลด์ที่เปิดใช้งาน';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ยกเลิกการเลือกฟิลด์เพื่อล็อกและป้องกันไม่ให้ข้อมูลเปลี่ยนแปลง.';

  @override
  String get adminMetadataLockFieldName => 'ชื่อ';

  @override
  String get adminMetadataLockFieldOverview => 'ภาพรวม';

  @override
  String get adminMetadataLockFieldGenres => 'ประเภท';

  @override
  String get adminMetadataLockFieldOfficialRating => 'เรตอายุ';

  @override
  String get adminMetadataLockFieldCast => 'ประชากร';

  @override
  String get adminMetadataLockFieldProductionLocations => 'สถานที่ผลิต';

  @override
  String get adminMetadataLockFieldBirthLocation => 'สถานที่เกิด';

  @override
  String get adminMetadataLockFieldRuntime => 'รันไทม์';

  @override
  String get adminMetadataLockFieldStudios => 'สตูดิโอ';

  @override
  String get adminMetadataLockFieldTags => 'แท็ก';

  @override
  String get adminMetadataGenres => 'ประเภท';

  @override
  String get adminMetadataTags => 'แท็ก';

  @override
  String get adminMetadataStudios => 'สตูดิโอ';

  @override
  String get adminMetadataPeople => 'ประชากร';

  @override
  String get adminMetadataAddGenre => 'เพิ่มประเภท';

  @override
  String get adminMetadataAddTag => 'เพิ่มแท็ก';

  @override
  String get adminMetadataAddStudio => 'เพิ่มสตูดิโอ';

  @override
  String get adminMetadataAddPerson => 'เพิ่มบุคคล';

  @override
  String get adminMetadataEditPerson => 'แก้ไขบุคคล';

  @override
  String get adminMetadataRole => 'บทบาท';

  @override
  String get adminMetadataImagePrimary => 'หลัก';

  @override
  String get adminMetadataImageBackdrop => 'ฉากหลัง';

  @override
  String get adminMetadataImageLogo => 'โลโก้';

  @override
  String get adminMetadataImageBanner => 'แบนเนอร์';

  @override
  String get adminMetadataImageThumb => 'นิ้วหัวแม่มือ';

  @override
  String get adminMetadataProvider => 'ผู้ให้บริการ';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType อัปเดตรูปภาพแล้ว';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'อัปโหลดรูปภาพ $imageType แล้ว';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'ลบรูปภาพ $imageType แล้ว';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ไม่สามารถดาวน์โหลดภาพ: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'ไม่สามารถอ่านรูปภาพที่เลือก';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ไม่สามารถอัปโหลดภาพ: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'ลบรูปภาพ $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'วิธีนี้จะลบรูปภาพปัจจุบันออกจากรายการ';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ไม่สามารถลบภาพ: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'เลือกรูปภาพ $imageType';
  }

  @override
  String get adminMetadataUpload => 'อัปโหลด';

  @override
  String get adminMetadataUpdate => 'อัปเดต';

  @override
  String get adminMetadataRemoteImage => 'ภาพระยะไกล';

  @override
  String get adminPluginsInstalled => 'ติดตั้งแล้ว';

  @override
  String get adminPluginsCatalog => 'แคตตาล็อก';

  @override
  String get adminPluginsActive => 'คล่องแคล่ว';

  @override
  String get adminPluginsRestart => 'รีสตาร์ท';

  @override
  String get adminPluginsRestartRequired => 'ต้องรีสตาร์ท';

  @override
  String get adminPluginsNoSearchResults =>
      'ไม่มีปลั๊กอินที่ตรงกับการค้นหาของคุณ';

  @override
  String get adminPluginsNoneInstalled => 'ไม่มีการติดตั้งปลั๊กอิน';

  @override
  String get adminPluginsNoneActive => 'ไม่มีปลั๊กอินที่ใช้งานอยู่';

  @override
  String get adminPluginsNoneRequireRestart =>
      'ไม่มีปลั๊กอินที่ต้องรีสตาร์ตเซิร์ฟเวอร์';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'มีการอัปเดต: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'อัปเดตพร้อมใช้งาน';

  @override
  String get adminPluginsPendingRemoval => 'รอการลบออกหลังจากรีสตาร์ท';

  @override
  String get adminPluginsChangesPending => 'การเปลี่ยนแปลงที่รอการรีสตาร์ท';

  @override
  String get adminPluginsEnable => 'เปิดใช้งาน';

  @override
  String get adminPluginsDisable => 'ปิดการใช้งาน';

  @override
  String get adminPluginsInstallUpdate => 'ติดตั้งการอัปเดต';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'ติดตั้งการอัปเดต (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ไม่มีแพ็คเกจที่ตรงกับการค้นหาของคุณ';

  @override
  String get adminPluginsCatalogEmpty => 'ไม่มีแพ็คเกจให้เลือก';

  @override
  String adminPluginsInstalling(String name) {
    return 'กำลังติดตั้ง \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'บูรณาการการทดลอง';

  @override
  String get adminPluginDetailExperimentalContent =>
      'การรวมการตั้งค่าปลั๊กอินยังอยู่ในช่วงทดลอง บางช่องหรือเค้าโครงอาจแสดงผลไม่ถูกต้อง';

  @override
  String get adminPluginDetailToggle404 =>
      'ไม่สามารถสลับปลั๊กอินได้ เซิร์ฟเวอร์ไม่พบเวอร์ชันปลั๊กอินนี้ ลองรีเฟรชปลั๊กอินแล้วลองอีกครั้ง';

  @override
  String get adminPluginDetailToggleDioError =>
      'ไม่สามารถสลับปลั๊กอินได้ โปรดตรวจสอบบันทึกเซิร์ฟเวอร์เพื่อดูรายละเอียด';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name การตั้งค่า';
  }

  @override
  String get adminPluginDetailDetails => 'รายละเอียด';

  @override
  String get adminPluginDetailDeveloper => 'นักพัฒนา';

  @override
  String get adminPluginDetailRepository => 'พื้นที่เก็บข้อมูล';

  @override
  String get adminPluginDetailBundled => 'มัดรวม';

  @override
  String get adminPluginDetailEnablePlugin => 'เปิดใช้งานปลั๊กอิน';

  @override
  String get adminPluginDetailRestartRequired =>
      'จำเป็นต้องรีสตาร์ทเซิร์ฟเวอร์เพื่อให้การเปลี่ยนแปลงมีผล';

  @override
  String get adminPluginDetailRemovalPending =>
      'ปลั๊กอินนี้จะถูกลบออกหลังจากรีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get adminPluginDetailMalfunctioned =>
      'ปลั๊กอินนี้ทำงานผิดปกติและอาจทำงานไม่ถูกต้อง';

  @override
  String get adminPluginDetailNotSupported =>
      'ปลั๊กอินนี้ไม่รองรับเซิร์ฟเวอร์เวอร์ชันปัจจุบัน';

  @override
  String get adminPluginDetailSuperseded =>
      'ปลั๊กอินนี้ถูกแทนที่ด้วยเวอร์ชันที่ใหม่กว่า';

  @override
  String adminReposLoadFailed(String error) {
    return 'ไม่สามารถโหลดที่เก็บข้อมูล: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ลบพื้นที่เก็บข้อมูล';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ \"$name\"';
  }

  @override
  String get adminReposRemove => 'นำออก';

  @override
  String adminReposSaveFailed(String error) {
    return 'ไม่สามารถบันทึกที่เก็บข้อมูล: $error';
  }

  @override
  String get adminReposEmpty => 'ไม่มีการกำหนดค่าที่เก็บ';

  @override
  String get adminReposEmptySubtitle =>
      'เพิ่มพื้นที่เก็บข้อมูลเพื่อเรียกดูปลั๊กอินที่มีอยู่';

  @override
  String get adminReposUnnamed => '(ไม่มีชื่อ)';

  @override
  String get adminReposEditTitle => 'แก้ไขพื้นที่เก็บข้อมูล';

  @override
  String get adminReposAddTitle => 'เพิ่มพื้นที่เก็บข้อมูล';

  @override
  String get adminReposUrl => 'URL ที่เก็บ';

  @override
  String get adminReposNameHint => 'เช่น Jellyfin มีเสถียรภาพ';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL ไม่ถูกต้อง';

  @override
  String get adminGeneralSettingsTitle => 'การตั้งค่าทั่วไป';

  @override
  String get adminGeneralMetadataLanguage => 'ภาษาเมทาดาทาที่ต้องการ';

  @override
  String get adminGeneralMetadataLanguageHint => 'เช่น en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'ประเทศข้อมูลเมตาที่ต้องการ';

  @override
  String get adminGeneralMetadataCountryHint =>
      'เช่น สหรัฐอเมริกา เยอรมนี ฝรั่งเศส';

  @override
  String get adminGeneralLibraryScanConcurrency => 'การสแกนห้องสมุดพร้อมกัน';

  @override
  String get adminGeneralImageEncodingLimit =>
      'ขีดจำกัดการเข้ารหัสรูปภาพแบบขนาน';

  @override
  String get adminUnknownError => 'ข้อผิดพลาดที่ไม่รู้จัก';

  @override
  String get adminBrowse => 'เรียกดู';

  @override
  String get adminCloseBrowser => 'ปิดเบราว์เซอร์';

  @override
  String get adminNetworkingTitle => 'เครือข่าย';

  @override
  String get adminNetworkingRestartWarning =>
      'การเปลี่ยนแปลงการตั้งค่าเครือข่ายอาจต้องรีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get adminNetworkingEnableHttps => 'เปิดใช้งาน HTTPS';

  @override
  String get adminNetworkingAddressHint => 'เช่น 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'ผู้รับมอบฉันทะที่รู้จัก';

  @override
  String get adminNetworkingProxyHint => 'เช่น 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ไวท์ลิสต์';

  @override
  String get adminNetworkingBlacklist => 'บัญชีดำ';

  @override
  String get adminNetworkingAddEntry => 'เพิ่มรายการ';

  @override
  String get adminBrandingTitle => 'การสร้างแบรนด์';

  @override
  String get adminBrandingLoginDisclaimer =>
      'ข้อจำกัดความรับผิดชอบในการเข้าสู่ระบบ';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML ที่แสดงด้านล่างแบบฟอร์มเข้าสู่ระบบ';

  @override
  String get adminBrandingCustomCss => 'CSS ที่กำหนดเอง';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS แบบกำหนดเองนำไปใช้กับเว็บอินเตอร์เฟส';

  @override
  String get adminBrandingEnableSplash => 'เปิดใช้งานหน้าจอเริ่มต้น';

  @override
  String get adminBrandingSplashUpload => 'อัปโหลดรูปภาพ';

  @override
  String get adminBrandingSplashUploaded => 'อัปเดตหน้าจอเริ่มต้นแล้ว';

  @override
  String get adminBrandingSplashUploadFailed =>
      'อัปโหลดหน้าจอเริ่มต้นไม่สำเร็จ';

  @override
  String get adminBrandingSplashDeleted => 'นำหน้าจอเริ่มต้นออกแล้ว';

  @override
  String get adminBrandingNoSplash => 'ไม่มีหน้าจอเริ่มต้นที่กำหนดเอง';

  @override
  String get adminPlaybackHwAccel => 'การเร่งความเร็วด้วยฮาร์ดแวร์';

  @override
  String get adminPlaybackHwAccelLabel => 'การเร่งความเร็วด้วยฮาร์ดแวร์';

  @override
  String get adminPlaybackEnableHwEncoding => 'เปิดใช้งานการเข้ารหัสฮาร์ดแวร์';

  @override
  String get adminPlaybackQsvDevice => 'อุปกรณ์ QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'เปิดใช้ตัวถอดรหัส NVDEC แบบปรับปรุง';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'ใช้ตัวถอดรหัสฮาร์ดแวร์ดั้งเดิมของระบบก่อน';

  @override
  String get adminPlaybackColorDepth10Hevc => 'การถอดรหัส HEVC 10 บิต';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'การถอดรหัส VP9 10 บิต';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'การถอดรหัส HEVC RExt 8/10 บิต';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'การถอดรหัส HEVC RExt 12 บิต';

  @override
  String get adminPlaybackHwEncodingSection => 'การเข้ารหัสด้วยฮาร์ดแวร์';

  @override
  String get adminPlaybackAllowHevcEncoding => 'อนุญาตการเข้ารหัส HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'อนุญาตการเข้ารหัส AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'เปิดใช้ตัวเข้ารหัส H.264 แบบประหยัดพลังงานของ Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'เปิดใช้ตัวเข้ารหัส HEVC แบบประหยัดพลังงานของ Intel';

  @override
  String get adminPlaybackToneMapping => 'การแมปโทนสี';

  @override
  String get adminPlaybackEnableTonemapping => 'เปิดการแมปโทนสี';

  @override
  String get adminPlaybackEnableVppTonemapping => 'เปิดการแมปโทนสีแบบ VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'เปิดการแมปโทนสีแบบ VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'อัลกอริทึมการแมปโทนสี';

  @override
  String get adminPlaybackTonemappingMode => 'โหมดการแมปโทนสี';

  @override
  String get adminPlaybackTonemappingRange => 'ช่วงการแมปโทนสี';

  @override
  String get adminPlaybackTonemappingDesat =>
      'การลดความอิ่มตัวสีของการแมปโทนสี';

  @override
  String get adminPlaybackTonemappingPeak => 'ค่าสูงสุดของการแมปโทนสี';

  @override
  String get adminPlaybackTonemappingParam => 'พารามิเตอร์การแมปโทนสี';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'ความสว่างของการแมปโทนสีแบบ VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'คอนทราสต์ของการแมปโทนสีแบบ VPP';

  @override
  String get adminPlaybackEncoderPreset => 'ค่าที่ตั้งไว้ของตัวเข้ารหัส';

  @override
  String get adminPlaybackH264Crf => 'ค่า CRF การเข้ารหัส H.264';

  @override
  String get adminPlaybackH265Crf => 'ค่า CRF การเข้ารหัส H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'วิธีการดีอินเทอร์เลซ';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'เพิ่มอัตราเฟรมเป็นสองเท่าเมื่อดีอินเทอร์เลซ';

  @override
  String get adminPlaybackAudioSection => 'เสียง';

  @override
  String get adminPlaybackEnableAudioVbr => 'เปิดการเข้ารหัสเสียงแบบ VBR';

  @override
  String get adminPlaybackDownmixBoost => 'การเพิ่มระดับเสียงเมื่อดาวน์มิกซ์';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'อัลกอริทึมดาวน์มิกซ์เป็นสเตอริโอ';

  @override
  String get adminPlaybackMaxMuxingQueue => 'ขนาดคิวมักซ์สูงสุด';

  @override
  String get adminPlaybackAutoOption => 'อัตโนมัติ';

  @override
  String get adminPlaybackEncoding => 'การเข้ารหัส';

  @override
  String get adminPlaybackEncodingThreads => 'การเข้ารหัสเธรด';

  @override
  String get adminPlaybackFallbackFont => 'เปิดใช้งานแบบอักษรทางเลือก';

  @override
  String get adminPlaybackFallbackFontPath => 'เส้นทางแบบอักษรทางเลือก';

  @override
  String get adminPlaybackStreaming => 'สตรีมมิ่ง';

  @override
  String get adminResumeVideo => 'วีดีโอ';

  @override
  String get adminResumeAudiobooks => 'หนังสือเสียง';

  @override
  String get adminStreamingBitrateLimit =>
      'ขีดจำกัดบิตเรตไคลเอ็นต์ระยะไกล (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'เว้นว่างไว้หรือ 0 แทนไม่จำกัด';

  @override
  String get adminTrickplayHwAccel => 'เปิดใช้งานการเร่งด้วยฮาร์ดแวร์';

  @override
  String get adminTrickplayHwEncoding => 'เปิดใช้งานการเข้ารหัสฮาร์ดแวร์';

  @override
  String get adminTrickplayKeyFrameOnly => 'เปิดใช้งานการแยกคีย์เฟรมเท่านั้น';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'เร็วกว่าแต่ความแม่นยำต่ำกว่า';

  @override
  String get adminTrickplayNonBlocking => 'ไม่ปิดกั้น';

  @override
  String get adminTrickplayBlocking => 'การปิดกั้น';

  @override
  String get adminTrickplayPriorityHigh => 'สูง';

  @override
  String get adminTrickplayPriorityAboveNormal => 'สูงกว่าปกติ';

  @override
  String get adminTrickplayPriorityNormal => 'ปกติ';

  @override
  String get adminTrickplayPriorityBelowNormal => 'ต่ำกว่าปกติ';

  @override
  String get adminTrickplayPriorityIdle => 'ไม่ได้ใช้งาน';

  @override
  String get adminTrickplayImageSettings => 'การตั้งค่าภาพ';

  @override
  String get adminTrickplayInterval => 'ช่วงเวลา (มิลลิวินาที)';

  @override
  String get adminTrickplayIntervalSubtitle => 'ความถี่ในการจับภาพเฟรม';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'ความกว้างพิกเซลที่คั่นด้วยเครื่องหมายจุลภาค (เช่น 320)';

  @override
  String get adminTrickplayQuality => 'คุณภาพ';

  @override
  String get adminTrickplayQScale => 'ระดับคุณภาพ';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'ค่าที่ต่ำกว่า = คุณภาพที่ดีขึ้น ไฟล์ที่ใหญ่ขึ้น';

  @override
  String get adminTrickplayJpegQuality => 'คุณภาพ JPEG';

  @override
  String get adminTrickplayProcessing => 'กำลังประมวลผล';

  @override
  String get adminTasksEmpty => 'ไม่พบงานที่กำหนดเวลาไว้';

  @override
  String get adminTasksNoFilterMatch => 'ไม่มีงานที่ตรงกับตัวกรองปัจจุบัน';

  @override
  String get adminTaskCancelling => 'กำลังยกเลิก...';

  @override
  String get adminTaskRunning => 'วิ่ง...';

  @override
  String get adminTaskNeverRun => 'ไม่เคยวิ่ง';

  @override
  String get adminTaskStop => 'หยุด';

  @override
  String get adminRunningTasks => 'งานที่กำลังทำงาน';

  @override
  String get adminTaskRun => 'วิ่ง';

  @override
  String get adminTaskDetailLastExecution => 'การดำเนินการครั้งสุดท้าย';

  @override
  String get adminTaskDetailStarted => 'เริ่ม';

  @override
  String get adminTaskDetailEnded => 'สิ้นสุดแล้ว';

  @override
  String get adminTaskDetailDuration => 'ระยะเวลา';

  @override
  String get adminTaskDetailErrorLabel => 'ข้อผิดพลาด:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ทุกวันที่ $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ทุก $day ที่ $time';
  }

  @override
  String get adminTaskTriggerStartup => 'เมื่อเริ่มต้นแอปพลิเคชัน';

  @override
  String get adminTaskTriggerTypeDaily => 'รายวัน';

  @override
  String get adminTaskTriggerTypeWeekly => 'รายสัปดาห์';

  @override
  String get adminTaskTriggerTypeInterval => 'เป็นระยะๆ';

  @override
  String get adminTaskTriggerIntervalLabel => 'ช่วงเวลา';

  @override
  String get adminTaskTriggerEveryHour => 'ทุกชั่วโมง';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมง',
      one: '1 ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'เวลา';

  @override
  String get adminActivityJustNow => 'แค่ตอนนี้';

  @override
  String get adminActivityLastHour => 'ชั่วโมงสุดท้าย';

  @override
  String get adminActivityToday => 'วันนี้';

  @override
  String get adminActivityYesterday => 'เมื่อวาน';

  @override
  String get adminActivityOlder => 'แก่กว่า';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d ที่แล้ว';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h ที่แล้ว';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m ที่แล้ว';
  }

  @override
  String get adminActivityNow => 'ตอนนี้';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes นาที';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ชม.';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days วัน';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'กำหนดค่าการสร้างรูปภาพ Trickplay สำหรับภาพตัวอย่างขณะเลื่อนหา';

  @override
  String get adminNetworkingPublicHttpsPort => 'พอร์ต HTTPS สาธารณะ';

  @override
  String get adminNetworkingBaseUrl => 'URL ฐาน';

  @override
  String get adminNetworkingBaseUrlHint => 'เช่น /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'พอร์ต HTTP สาธารณะ';

  @override
  String get adminNetworkingRequireHttps => 'บังคับใช้ HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'เปลี่ยนเส้นทางคำขอจากระยะไกลทั้งหมดไปยัง HTTPS จะไม่มีผลหากเซิร์ฟเวอร์ไม่มีใบรับรองที่ถูกต้อง';

  @override
  String get adminNetworkingCertPassword => 'รหัสผ่านใบรับรอง';

  @override
  String get adminNetworkingEnableIpv4 => 'เปิดใช้งาน IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'เปิดใช้งาน IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'เครือข่าย LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'ตัวกรอง IP ระยะไกล';

  @override
  String get adminPlaybackVaapiDevice => 'อุปกรณ์ VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = อัตโนมัติ';

  @override
  String get adminPlaybackTranscodeTempPath => 'เส้นทางการแปลงรหัสชั่วคราว';

  @override
  String get adminPlaybackSegmentDeletion => 'อนุญาตให้ลบส่วน';

  @override
  String get adminPlaybackSegmentKeep => 'แบ่งกลุ่ม (วินาที)';

  @override
  String get adminPlaybackThrottleBuffering => 'การบัฟเฟอร์คันเร่ง';

  @override
  String get adminPlaybackThrottleDelay => 'ความหน่วงของการจำกัดอัตรา (วินาที)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'อนุญาตให้ดึงคำบรรยายแบบทันที';

  @override
  String get adminResumeMinPct => 'เปอร์เซ็นต์เรซูเม่ขั้นต่ำ';

  @override
  String get adminResumeMinPctSubtitle =>
      'เนื้อหาจะต้องเล่นเกินเปอร์เซ็นต์นี้เพื่อบันทึกความคืบหน้า';

  @override
  String get adminResumeMaxPct => 'เปอร์เซ็นต์เรซูเม่สูงสุด';

  @override
  String get adminResumeMaxPctSubtitle =>
      'เนื้อหาจะถือว่าเล่นได้เต็มที่หลังจากเปอร์เซ็นต์นี้';

  @override
  String get adminResumeMinDuration => 'ระยะเวลาเรซูเม่ขั้นต่ำ (วินาที)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'รายการที่สั้นกว่านี้ไม่สามารถดำเนินการต่อได้';

  @override
  String get adminTrickplayScanBehavior => 'ลักษณะการสแกน';

  @override
  String get adminTrickplayProcessPriority => 'ลำดับความสำคัญของกระบวนการ';

  @override
  String get adminTrickplayTileWidth => 'ความกว้างของกระเบื้อง';

  @override
  String get adminTrickplayTileHeight => 'ความสูงของกระเบื้อง';

  @override
  String get adminTrickplayProcessThreads => 'ประมวลผลเธรด';

  @override
  String get adminTrickplayWidthResolutions => 'ความละเอียดความกว้าง';

  @override
  String get adminMetadataDefault => 'ค่าเริ่มต้น';

  @override
  String get adminMetadataContentTypeUpdated => 'อัปเดตประเภทเนื้อหาแล้ว';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'ไม่สามารถอัปเดตประเภทเนื้อหา: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'เกณฑ์การตอบสนองช้า (มิลลิวินาที)';

  @override
  String get adminGeneralEnableSlowResponse => 'เปิดคำเตือนเมื่อตอบสนองช้า';

  @override
  String get adminGeneralQuickConnect => 'เปิดใช้งาน Quick Connect';

  @override
  String get adminGeneralSectionServer => 'เซิร์ฟเวอร์';

  @override
  String get adminGeneralSectionMetadata => 'ข้อมูลเมตา';

  @override
  String get adminGeneralSectionPaths => 'เส้นทาง';

  @override
  String get adminGeneralSectionPerformance => 'ประสิทธิภาพ';

  @override
  String get adminGeneralCachePath => 'เส้นทางแคช';

  @override
  String get adminGeneralMetadataPath => 'เส้นทางข้อมูลเมตา';

  @override
  String get adminGeneralServerName => 'ชื่อเซิร์ฟเวอร์';

  @override
  String get adminGeneralDisplayLanguage => 'ภาษาที่ต้องการแสดงผล';

  @override
  String get adminSettingsLoadFailed => 'โหลดการตั้งค่าไม่สำเร็จ';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ไม่สามารถอัปเดตการแมป: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'จำกัดเวลา: $duration';
  }

  @override
  String get folders => 'โฟลเดอร์';

  @override
  String get libraries => 'ไลบรารี';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay ปิดการใช้งาน';

  @override
  String get syncPlayDisabledMessage =>
      'เปิดใช้งาน SyncPlay ในการตั้งค่าเพื่อใช้การเล่นแบบซิงโครไนซ์';

  @override
  String get syncPlayServerUnsupportedTitle => 'เซิร์ฟเวอร์ไม่รองรับ';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay ต้องใช้เซิร์ฟเวอร์ Jellyfin เซิร์ฟเวอร์ปัจจุบันไม่รองรับ';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay กลุ่ม';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay กลุ่ม';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้เข้าร่วม # คน',
      one: 'ผู้เข้าร่วม # คน',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'ละเว้นการรอ';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'อย่าระงับกลุ่มในขณะที่อุปกรณ์นี้บัฟเฟอร์';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ดำเนินการต่อในพื้นที่โดยไม่ต้องรอสมาชิกช้า';

  @override
  String get syncPlayRepeat => 'ทำซ้ำ';

  @override
  String get syncPlayRepeatSubtitle => 'เล่นซ้ำหนึ่งรายการหรือทั้งคิว';

  @override
  String get syncPlayRepeatOne => 'หนึ่ง';

  @override
  String get syncPlayShuffleSubtitle => 'เล่นคิวตามลำดับหรือแบบสุ่ม';

  @override
  String get syncPlayShuffleModeShuffled => 'สับเปลี่ยน';

  @override
  String get syncPlayShuffleModeSorted => 'จัดเรียง';

  @override
  String get syncPlayParticipantYou => 'คุณ';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'ยังไม่มีรายการในคิว';

  @override
  String get syncPlayOthersCanJoinHint =>
      'คนอื่นเข้าร่วมได้จากหน้าจอ SyncPlay ของตัวเองขณะที่กลุ่มนี้ยังอยู่.';

  @override
  String get syncPlaySyncCurrentQueue => 'ซิงค์คิวการเล่นปัจจุบัน';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'แทนที่คิวกลุ่มด้วยสิ่งที่กำลังเล่นอยู่ในเครื่อง';

  @override
  String get syncPlayLeaveGroup => 'ออกจากกลุ่ม';

  @override
  String get syncPlayGroupQueue => 'คิวกลุ่ม';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'รายการ $index';
  }

  @override
  String get syncPlayPlayNow => 'เล่นเลย';

  @override
  String get syncPlayCreateNewGroup => 'สร้างกลุ่มใหม่';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'รับชมไปพร้อมกันกับทุกคนที่เข้าร่วม';

  @override
  String get syncPlayGroupName => 'ชื่อกลุ่ม';

  @override
  String get syncPlayDefaultGroupName => 'กลุ่ม SyncPlay ของฉัน';

  @override
  String get syncPlayCreateGroup => 'สร้างกลุ่ม';

  @override
  String get syncPlayAvailableGroups => 'กลุ่มที่มีอยู่';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'กลุ่มที่เข้าร่วมได้ · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'ไม่มีกลุ่มที่ใช้ได้';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'กลุ่มที่คนอื่นสร้างบนเซิร์ฟเวอร์นี้จะแสดงที่นี่.';

  @override
  String get syncPlayJoinGroupQuestion => 'เข้าร่วมกลุ่ม SyncPlay หรือไม่';

  @override
  String get syncPlayJoinGroupWarning =>
      'การเข้าร่วมกลุ่ม SyncPlay อาจแทนที่คิวการเล่นปัจจุบันของคุณ ดำเนินการต่อ?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'การเข้าร่วมกลุ่มอาจแทนที่คิวการเล่นปัจจุบันของคุณ.';

  @override
  String get syncPlayJoin => 'เข้าร่วม';

  @override
  String get syncPlayStateIdle => 'ไม่ได้ใช้งาน';

  @override
  String get syncPlayStateWaiting => 'ซึ่งรอคอย';

  @override
  String get syncPlayStatePaused => 'หยุดชั่วคราว';

  @override
  String get syncPlayStatePlaying => 'กำลังเล่น';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName เข้าร่วมกลุ่ม SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName ออกจากกลุ่ม SyncPlay แล้ว';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'การเข้าถึง SyncPlay ถูกปฏิเสธ';

  @override
  String get syncPlayAccessDeniedMessage =>
      'คุณไม่มีสิทธิ์เข้าถึงหนึ่งรายการขึ้นไปในกลุ่ม SyncPlay นี้ ขอให้เจ้าของกลุ่มตรวจสอบสิทธิ์ของห้องสมุดหรือเลือกคิวอื่น';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'กำลังซิงค์การเล่นไปที่ $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'การค้นหาด้วยเสียงไม่พร้อมใช้งาน';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision การเล่นโดยตรงล้มเหลว';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'ไม่สามารถเริ่มการเล่นโดยตรงสำหรับสตรีม Dolby Vision นี้ ลองใช้การแปลงเซิร์ฟเวอร์อีกครั้งหรือไม่';

  @override
  String get retryWithTranscode => 'ลองอีกครั้งด้วยการแปลงรหัส';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ไม่รองรับ';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'อุปกรณ์นี้ไม่สามารถถอดรหัสเนื้อหา Dolby Vision ได้โดยตรง ใช้ HDR10 ทางเลือกหรือขอการแปลงรหัสเซิร์ฟเวอร์';

  @override
  String get rememberMyChoice => 'จำตัวเลือกของฉันไว้';

  @override
  String get playHdr10Fallback => 'เล่นทางเลือก HDR10';

  @override
  String get requestTranscode => 'ขอแปลงรหัส';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พบ # แถว',
      one: 'พบ # แถว',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get noItems => 'ไม่มีรายการ';

  @override
  String get switchUser => 'สลับผู้ใช้';

  @override
  String get remoteControl => 'การควบคุมระยะไกล';

  @override
  String get mediaBarLoading => 'กำลังโหลดแถบสื่อ...';

  @override
  String get mediaBarError => 'โหลดแถบสื่อไม่สำเร็จ';

  @override
  String get offlineServerUnavailable =>
      'เชื่อมต่ออินเทอร์เน็ตแล้ว แต่เซิร์ฟเวอร์ปัจจุบันไม่พร้อมใช้งาน';

  @override
  String get offlineNoInternet =>
      'คุณออฟไลน์อยู่ มีเฉพาะเนื้อหาที่ดาวน์โหลดเท่านั้น';

  @override
  String get offlineFileNotAvailable => 'ไฟล์ไม่พร้อมใช้งาน';

  @override
  String get offlineSwitchServer => 'สลับเซิร์ฟเวอร์';

  @override
  String get offlineSavedMedia => 'สื่อที่บันทึกไว้';

  @override
  String get offlineBannerTitle => 'คุณออฟไลน์อยู่';

  @override
  String get offlineBannerSubtitle => 'กำลังแสดงรายการที่ดาวน์โหลดไว้';

  @override
  String get serverUnreachableBannerTitle => 'เชื่อมต่อเซิร์ฟเวอร์ของคุณไม่ได้';

  @override
  String get serverUnreachableBannerSubtitle =>
      'กำลังเล่นจากรายการที่ดาวน์โหลดไว้จนกว่าจะกลับมา';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'การเล่นระยะไกล';

  @override
  String castControlFailed(String error) {
    return 'การควบคุมการส่งล้มเหลว: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind การควบคุม';
  }

  @override
  String get castDeviceVolume => 'ระดับเสียงของอุปกรณ์';

  @override
  String get castVolumeUnavailable => 'ไม่พร้อมใช้งาน';

  @override
  String castStopKind(String kind) {
    return 'หยุด $kind';
  }

  @override
  String get audioLabel => 'เสียง';

  @override
  String get subtitlesLabel => 'คำบรรยาย';

  @override
  String get pinConfirmTitle => 'ยืนยันรหัส PIN';

  @override
  String get pinSetTitle => 'ตั้งค่า PIN';

  @override
  String get pinEnterTitle => 'ป้อนรหัส PIN';

  @override
  String get pinReenterToConfirm => 'ป้อน PIN ของคุณอีกครั้งเพื่อยืนยัน';

  @override
  String pinEnterNDigit(int length) {
    return 'ป้อน $length-PIN หลัก';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ป้อน $length-PIN หลักของคุณ';
  }

  @override
  String get kidsMode => 'โหมดเด็ก';

  @override
  String get kidsModeSubtitle =>
      'ปรับแอปให้ใช้งานง่ายขึ้นและล็อกการออกด้วยรหัส PIN';

  @override
  String get kidsModeExit => 'ออกจากโหมดเด็ก';

  @override
  String get kidsModeExitSubtitle =>
      'ป้อนรหัส PIN เพื่อกลับไปใช้แอปแบบเต็มรูปแบบ';

  @override
  String get kidsModeNoPin =>
      'อุปกรณ์นี้ไม่มี PIN ของโหมดเด็ก โหมดเด็กจึงยังคงเปิดอยู่ การล้างข้อมูลแอปจะช่วยปิดโหมดนี้ได้.';

  @override
  String get kidsShowsTitle => 'ซีรีส์ของฉัน';

  @override
  String get kidsShowsSayIt => 'พูดเลย';

  @override
  String get kidsShowsSpellIt => 'สะกดเลย';

  @override
  String get kidsShowsEmpty => 'ยังไม่มีซีรีส์ที่นี่';

  @override
  String get kidsSpellPickLetter => 'เลือกตัวอักษร';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'ไม่มีเรื่องที่ชื่อ “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'ลองตัวอักษรอื่น หรือเลือกจากเรื่องเหล่านี้';

  @override
  String get kidsMoviesTitle => 'ภาพยนตร์ของฉัน';

  @override
  String get kidsMoviesEmpty => 'ยังไม่มีภาพยนตร์ที่นี่';

  @override
  String get kidsGamesTitle => 'เกมของฉัน';

  @override
  String get kidsGamesEmpty => 'ยังไม่มีเกมที่นี่';

  @override
  String kidsHomeGreeting(String name) {
    return 'สวัสดี $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'ขออนุญาต $names';
  }

  @override
  String get kidsModeAskSubtitle => 'ส่งข้อความขอให้ช่วยปิดโหมดเด็ก';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first หรือ $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'กำลังรอคำตอบจาก $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title บอกว่าได้เลย';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title บอกว่าไว้ทีหลัง';
  }

  @override
  String get kidsModeAskEnded => 'ยังไม่มีใครตอบ ลองขอใหม่อีกครั้งภายหลัง.';

  @override
  String get kidsModeAskFailed => 'ส่งข้อความไม่สำเร็จ ลองอีกครั้ง.';

  @override
  String kidsAskTitle(String name) {
    return '$name ต้องการออกจากโหมดเด็ก';
  }

  @override
  String kidsAskBody(String name) {
    return 'การอนุมัติจะปิดโหมดเด็กบนอุปกรณ์ที่ $name ใช้งานอยู่.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'กำลังปิดโหมดเด็กสำหรับ $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'โหมดเด็กยังเปิดอยู่สำหรับ $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ตอบคำขอแล้ว';
  }

  @override
  String get kidsAskGone => 'คำขอนี้สิ้นสุดลงแล้ว';

  @override
  String get kidsAskInKidsMode =>
      'อุปกรณ์นี้อยู่ในโหมดเด็ก ผู้ใหญ่จึงต้องตอบคำขอบนอุปกรณ์ของตัวเอง.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'ป้อนรหัส PIN ของโหมดเด็กเพื่อสลับไปที่ $name';
  }

  @override
  String get kidsPlayerWords => 'ตัวหนังสือบนจอ';

  @override
  String get kidsPlayerAlmostDone => 'ใกล้จบแล้ว!';

  @override
  String get pinIncorrect => 'PIN ไม่ถูกต้อง';

  @override
  String pinTryAgainIn(String wait) {
    return 'ลองผิดหลายครั้งเกินไป ลองอีกครั้งใน $wait.';
  }

  @override
  String get pinMismatch => 'PIN ไม่ตรงกัน';

  @override
  String get pinForgot => 'ลืมรหัส PIN?';

  @override
  String get pinClear => 'ล้าง';

  @override
  String get pinBackspace => 'แบ็คสเปซ';

  @override
  String get quickConnectAuthorized => 'อนุมัติคำขอ Quick Connect แล้ว';

  @override
  String get quickConnectInvalidOrExpired =>
      'รหัส Quick Connect ไม่ถูกต้องหรือหมดอายุ';

  @override
  String get quickConnectNotSupported =>
      'เซิร์ฟเวอร์นี้ไม่รองรับ Quick Connect';

  @override
  String get quickConnectAuthorizeFailed =>
      'ไม่สามารถให้สิทธิ์รหัส Quick Connect';

  @override
  String get quickConnectDisabled =>
      'Quick Connect ถูกปิดใช้งานบนเซิร์ฟเวอร์นี้';

  @override
  String get quickConnectForbidden =>
      'บัญชีของคุณไม่สามารถอนุญาตคำขอ Quick Connect นี้';

  @override
  String get quickConnectNotFound => 'ไม่พบรหัส Quick Connect ลองใช้รหัสใหม่';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ล้มเหลว: $message';
  }

  @override
  String get quickConnectEnterCode => 'ใส่รหัส';

  @override
  String get quickConnectAuthorize => 'อนุญาต';

  @override
  String remoteCommandFailed(String error) {
    return 'คำสั่งล้มเหลว: $error';
  }

  @override
  String get remoteControlTitle => 'การควบคุมระยะไกล';

  @override
  String get remoteFailedToLoadSessions => 'โหลดเซสชั่นไม่สำเร็จ';

  @override
  String get remoteNoSessions => 'ไม่มีเซสชันที่ควบคุมได้';

  @override
  String get remoteStartPlayback => 'เริ่มเล่นบนอุปกรณ์อื่น';

  @override
  String get unknownUser => 'ไม่ทราบ';

  @override
  String get unknownItem => 'ไม่ทราบ';

  @override
  String get remoteNothingPlaying => 'ไม่มีอะไรเล่นในเซสชั่นนี้';

  @override
  String get castingStarted => 'เริ่มการส่งบนอุปกรณ์ที่เลือก';

  @override
  String castingFailed(String error) {
    return 'ไม่สามารถเริ่มการส่ง: $error';
  }

  @override
  String get noRemoteDevices => 'ไม่มีอุปกรณ์การเล่นระยะไกล';

  @override
  String get noRemoteDevicesIos =>
      'ไม่มีอุปกรณ์การเล่นระยะไกล\n\nบน iOS เป้าหมาย AirPlay อาจไม่พร้อมใช้งานในโปรแกรมจำลอง';

  @override
  String get trackActionPlayNext => 'เล่นถัดไป';

  @override
  String get trackActionViewDetails => 'ดูรายละเอียด';

  @override
  String get trackActionAddToQueue => 'เพิ่มเข้าคิว';

  @override
  String get trackActionAddToPlaylist => 'เพิ่มลงในเพลย์ลิสต์';

  @override
  String get trackActionCancelDownload => 'ยกเลิกการดาวน์โหลด';

  @override
  String get trackActionDeleteFromPlaylist => 'ลบออกจากเพลย์ลิสต์';

  @override
  String get trackActionMoveUp => 'เลื่อนขึ้น';

  @override
  String get trackActionMoveDown => 'เลื่อนลง';

  @override
  String get trackActionRemoveFromFavorites => 'ลบออกจากรายการโปรด';

  @override
  String get trackActionAddToFavorites => 'เพิ่มในรายการโปรด';

  @override
  String get trackActionGoToAlbum => 'ไปที่อัลบั้ม';

  @override
  String get trackActionGoToArtist => 'ไปที่ศิลปิน';

  @override
  String trackActionDownloading(String name) {
    return 'กำลังดาวน์โหลด $name...';
  }

  @override
  String get trackActionDeletedFile => 'ลบไฟล์ที่ดาวน์โหลดแล้ว';

  @override
  String get trackActionDeleteFileFailed => 'ไม่สามารถลบไฟล์ที่ดาวน์โหลดได้';

  @override
  String get shuffleBy => 'สับเปลี่ยนโดย';

  @override
  String get shuffleLibrary => 'ไลบรารี';

  @override
  String get shuffleGenre => 'ประเภท';

  @override
  String get posterDisplayTitle => 'แสดง';

  @override
  String get posterImageType => 'ประเภทรูปภาพ';

  @override
  String get imageTypePoster => 'โปสเตอร์';

  @override
  String get imageTypeThumbnail => 'ภาพขนาดย่อ';

  @override
  String get imageTypeBanner => 'แบนเนอร์';

  @override
  String get playlistAddFailed => 'ไม่สามารถเพิ่มลงในเพลย์ลิสต์';

  @override
  String get playlistCreateFailed => 'ไม่สามารถสร้างเพลย์ลิสต์';

  @override
  String get playlistNew => 'เพลย์ลิสต์ใหม่';

  @override
  String get playlistCreate => 'สร้าง';

  @override
  String get playlistCreateNew => 'สร้างเพลย์ลิสต์ใหม่';

  @override
  String get playlistNoneFound => 'ไม่พบเพลย์ลิสต์';

  @override
  String get addToPlaylist => 'เพิ่มลงในเพลย์ลิสต์';

  @override
  String get removeFromPlaylist => 'นำออกจากเพลย์ลิสต์';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'นำ $item ออกจาก $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'นำออกจากเพลย์ลิสต์ไม่สำเร็จ';

  @override
  String get lyricsNotAvailable => 'ไม่มีเนื้อเพลง';

  @override
  String get upNext => 'ถัดไป';

  @override
  String get playNext => 'เล่นถัดไป';

  @override
  String get stillWatchingContent => 'การเล่นถูกหยุดชั่วคราว คุณยังดูอยู่เหรอ?';

  @override
  String get stillWatchingStop => 'หยุด';

  @override
  String get stillWatchingContinue => 'ดำเนินการต่อ';

  @override
  String skipSegment(String segment) {
    return 'ข้าม $segment';
  }

  @override
  String get liveTv => 'รายการสดทางทีวี';

  @override
  String get continueWatchingAndNextUp => 'ดูต่อ & ต่อไป';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'กำลังดาวน์โหลด $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'กำลังดาวน์โหลด $fileName';
  }

  @override
  String get nextEpisode => 'ตอนต่อไป';

  @override
  String get moreFromThisSeason => 'เพิ่มเติมจากฤดูกาลนี้';

  @override
  String get playerTooltipPlaybackSpeed => 'ความเร็วในการเล่น';

  @override
  String get playerTooltipCastControls => 'การควบคุมการส่ง';

  @override
  String get playerTooltipPlaybackQuality => 'บิตเรต';

  @override
  String get playerTooltipEnterFullscreen => 'เข้าสู่โหมดเต็มหน้าจอ';

  @override
  String get playerTooltipExitFullscreen => 'ออกจากโหมดเต็มหน้าจอ';

  @override
  String get playerTooltipFloatOnTop => 'ลอยอยู่ด้านบน';

  @override
  String get playerTooltipExitFloatOnTop => 'ปิดการใช้งานลอยอยู่ด้านบน';

  @override
  String get playerTooltipPictureInPicture => 'ภาพซ้อนภาพ';

  @override
  String get playerTooltipExitPictureInPicture => 'ออกจากภาพซ้อนภาพ';

  @override
  String get playerPlayingInPictureInPicture => 'กำลังเล่นแบบภาพซ้อนภาพ';

  @override
  String get playerTooltipLockLandscape => 'ล็อคแนวนอน';

  @override
  String get playerTooltipUnlockOrientation => 'อนุญาตให้หมุน';

  @override
  String get playerTooltipPrevious => 'ก่อนหน้า';

  @override
  String get playerTooltipSeekBack => 'กลับไปหา';

  @override
  String get playerTooltipSeekForward => 'แสวงหาไปข้างหน้า';

  @override
  String get playerTooltipMinimize => 'ย่อตัวเล่น';

  @override
  String get miniPlayerOpenPlayer => 'เปิดตัวเล่น';

  @override
  String get contextMenuMarkWatched => 'ทำเครื่องหมายว่าดูแล้ว';

  @override
  String get contextMenuMarkUnwatched => 'ทำเครื่องหมายว่ายังไม่ได้ดู';

  @override
  String get contextMenuAddToFavorites => 'เพิ่มในรายการโปรด';

  @override
  String get contextMenuRemoveFromFavorites => 'ลบออกจากรายการโปรด';

  @override
  String get contextMenuGoToSeason => 'ไปที่ซีซัน';

  @override
  String get contextMenuGoToSeries => 'ไปที่ซีรีส์';

  @override
  String get contextMenuHideFromContinueWatching => 'ซ่อนจากรายการดูต่อ';

  @override
  String get contextMenuHideFromNextUp => 'ซ่อนจากรายการถัดไป';

  @override
  String get contextMenuAddToCollection => 'เพิ่มลงคอลเลกชัน';

  @override
  String get contextMenuRemoveFromCollection => 'นำออกจากคอลเลกชัน';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'นำ $item ออกจาก $collection? รายการนี้จะยังคงอยู่ในคลังสื่อของคุณ.';
  }

  @override
  String get removeFromCollectionFailed => 'นำออกจากคอลเลกชันไม่สำเร็จ';

  @override
  String get settingsAdministrationSubtitle =>
      'เข้าถึงแผงการดูแลระบบเซิร์ฟเวอร์';

  @override
  String get settingsDynamicContent => 'เนื้อหาแบบไดนามิก';

  @override
  String get settingsDynamicContentSubtitle => 'แถบสื่อและการซ้อนทับภาพ';

  @override
  String get settingsAboutSubtitle => 'เวอร์ชันแอป ข้อมูลทางกฎหมาย และเครดิต';

  @override
  String get settingsSortServersBy => 'จัดเรียงเซิร์ฟเวอร์ตาม';

  @override
  String get settingsLastUsed => 'ใช้ล่าสุด';

  @override
  String get settingsAlphabetical => 'ตามตัวอักษร';

  @override
  String get settingsAllowSelfSignedCerts => 'อนุญาตใบรับรองที่ลงนามด้วยตนเอง';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'เชื่อถือเซิร์ฟเวอร์ที่ใช้ใบรับรอง TLS แบบลงนามด้วยตนเองหรือจาก CA ส่วนตัว เปิดใช้เฉพาะกับเซิร์ฟเวอร์ที่คุณควบคุมเท่านั้น การตั้งค่านี้จะปิดการตรวจสอบใบรับรองสำหรับทุกการเชื่อมต่อ';

  @override
  String get untrustedServerCertificate =>
      'ใบรับรองของเซิร์ฟเวอร์นี้ไม่ได้รับการเชื่อถือ หากเป็นเซิร์ฟเวอร์ของคุณเองและใช้ใบรับรองที่ลงนามด้วยตนเองหรือใบรับรองส่วนตัว คุณสามารถอนุญาตได้ที่นี่.';

  @override
  String get clientCertTitle => 'ใบรับรองไคลเอนต์';

  @override
  String clientCertHost(String host) {
    return 'ใบรับรองสำหรับ $host';
  }

  @override
  String get clientCertChooseFile => 'เลือกไฟล์';

  @override
  String get clientCertPassword => 'รหัสผ่านใบรับรอง';

  @override
  String get clientCertStartUpload => 'ส่งจากโทรศัพท์';

  @override
  String get clientCertUploadHint =>
      'สแกนโค้ดนี้ด้วยโทรศัพท์ของคุณ หรือเปิดที่อยู่นี้ในเบราว์เซอร์ แล้วเลือกไฟล์และป้อนรหัสผ่านของไฟล์.';

  @override
  String get clientCertStopUpload => 'หยุดรอ';

  @override
  String get clientCertNoFileData => 'อ่านไฟล์ไม่ได้ ลองอีกครั้ง.';

  @override
  String get clientCertPickFailed => 'เปิดตัวเลือกไฟล์ไม่ได้.';

  @override
  String get clientCertUploadFailed => 'เริ่มหน้าอัปโหลดไม่ได้ ลองอีกครั้ง.';

  @override
  String get clientCertNoSecureStorage =>
      'อุปกรณ์นี้ไม่มีพื้นที่จัดเก็บที่ปลอดภัย จึงไม่สามารถบันทึกใบรับรองได้ บน Linux ให้ติดตั้ง libsecret แล้วลองอีกครั้ง.';

  @override
  String get clientCertDecodeFailed =>
      'อ่านไฟล์นี้เป็นใบรับรองไม่ได้ ตรวจสอบให้แน่ใจว่าเป็นไฟล์ .p12 หรือ .pfx.';

  @override
  String get clientCertWrongPassword => 'รหัสผ่านนี้ปลดล็อกใบรับรองไม่ได้.';

  @override
  String get clientCertRequired =>
      'เซิร์ฟเวอร์นี้ต้องใช้ใบรับรองไคลเอนต์ (mTLS) เพิ่มใบรับรองสำหรับโฮสต์นี้เพื่อดำเนินการต่อ.';

  @override
  String clientCertExpired(String date) {
    return 'ใบรับรองสำหรับเซิร์ฟเวอร์นี้หมดอายุเมื่อ $date เปลี่ยนใบรับรองเพื่อดำเนินการต่อ.';
  }

  @override
  String get clientCertAddButton => 'เพิ่มใบรับรองไคลเอนต์';

  @override
  String get settingsClientCertificates => 'ใบรับรองไคลเอนต์';

  @override
  String get settingsClientCertificatesSubtitle =>
      'ใบรับรองที่แอปนี้ใช้แสดงต่อเซิร์ฟเวอร์ที่ร้องขอ (mTLS)';

  @override
  String get clientCertSubject => 'ชื่อผู้ถือใบรับรอง';

  @override
  String clientCertExpires(String date) {
    return 'หมดอายุ $date';
  }

  @override
  String get clientCertReplace => 'เปลี่ยนใหม่';

  @override
  String get clientCertAdd => 'เพิ่มใบรับรอง';

  @override
  String get clientCertAddHostPrompt => 'โฮสต์เซิร์ฟเวอร์ใดที่ต้องใช้ใบรับรอง?';

  @override
  String get itemBlockedByParentalControls => 'รายการนี้ไม่พร้อมใช้งาน';

  @override
  String get blockedRatingsCeilingHint =>
      'การบล็อกเรตอายุจะบล็อกเนื้อหาที่มีเรตสูงกว่านั้นทั้งหมดด้วย.';

  @override
  String get blockedRatingsUnrankedSection => 'บล็อกเฉพาะเรตนี้';

  @override
  String get settingsHomePage => 'หน้าแรก';

  @override
  String get settingsTwentyFourHourClock => 'นาฬิกาแบบ 24 ชั่วโมง';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ใช้การจัดรูปแบบเวลาแบบ 24 ชั่วโมงทุกที่ที่มีนาฬิกาแสดง';

  @override
  String get settingsDateFormat => 'รูปแบบวันที่';

  @override
  String get settingsDateFormatDescription =>
      'เลือกระหว่างเดือน-วัน วัน-เดือน หรือค่าเริ่มต้นตามภูมิภาคสำหรับปฏิทินและวันที่เผยแพร่';

  @override
  String get dateFormatSystem => 'ค่าเริ่มต้นตามภูมิภาค';

  @override
  String get dateFormatMonthDay => 'เดือน / วัน (พ.ย. 10)';

  @override
  String get dateFormatDayMonth => 'วัน / เดือน (10 พ.ย.)';

  @override
  String get settingsShowShuffleButtonInNavigation => 'แสดงปุ่มสุ่มในแถบนำทาง';

  @override
  String get settingsShowGenresButtonInNavigation => 'แสดงปุ่มประเภทในแถบนำทาง';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'แสดงปุ่มรายการโปรดในแถบนำทาง';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'แสดงปุ่มทีวีสดในแถบนำทางเมื่อเซิร์ฟเวอร์มีคลังสื่อทีวีสด';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'แสดงปุ่มไลบรารีในแถบนำทาง';

  @override
  String get settingsShowSeerrButtonInNavigation => 'แสดงปุ่ม Seerr ในแถบนำทาง';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'แสดงชื่อเมนูในแถบนำทางด้านบนเสมอ';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'สลับการเปิดเผยหน้าแรกต่อห้องสมุด รีสตาร์ท Moonfin เพื่อให้การเปลี่ยนแปลงมีผล';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'แถบสื่อและการแสดงตัวอย่างในท้องถิ่น';

  @override
  String get settingsVisualOverlays => 'ภาพซ้อนทับ';

  @override
  String get settingsSeasonalSurprise => 'ความประหลาดใจตามฤดูกาล';

  @override
  String get useNativeEmulator => 'การจำลองแบบเนทีฟ';

  @override
  String get useNativeEmulatorSubtitle =>
      'เล่นเกมด้วยคอร์แบบเนทีฟแทนตัวเล่นบนเว็บ EmulatorJS';

  @override
  String get emulatorCores => 'คอร์อีมูเลเตอร์';

  @override
  String get emulatorCoresSubtitle => 'ดาวน์โหลดระบบเพื่อเล่นเกมแบบเนทีฟ';

  @override
  String get emulatorCoresDescription =>
      'เลือกระบบที่ต้องการติดตั้ง คอร์เหล่านี้จัดทำโดยโปรเจกต์ libretro และช่วยให้เกมทำงานแบบเนทีฟแทนการเล่นผ่านมุมมองเบราว์เซอร์.';

  @override
  String get emulatorCoreDownloading => 'กำลังดาวน์โหลด';

  @override
  String get emulatorCoreUnavailable => 'ไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get emulatorCoreDownloadFailed =>
      'ดาวน์โหลดคอร์ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'รีเซ็ตการตั้งค่าของ $system เป็นค่าเริ่มต้น';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'รีเซ็ตการตั้งค่าเป็นค่าเริ่มต้นแล้ว.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'รีเซ็ตการตั้งค่าไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง.';

  @override
  String get downloadedGames => 'เกมที่ดาวน์โหลดไว้';

  @override
  String get downloadedGamesSubtitle => 'คืนพื้นที่ว่างที่ใช้เก็บไฟล์เกม';

  @override
  String get downloadedGamesDescription =>
      'เกมจะถูกคัดลอกมายังอุปกรณ์นี้ก่อนเล่น ลบเกมที่เล่นจบแล้วเพื่อเพิ่มพื้นที่ว่าง ข้อมูลเซฟจะถูกเก็บไว้บนเซิร์ฟเวอร์และจะไม่ถูกลบ.';

  @override
  String get downloadedGamesEmpty => 'ยังไม่มีเกมที่ดาวน์โหลดมายังอุปกรณ์นี้.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count เกม, $size';
  }

  @override
  String get removeAllDownloadedGames => 'ลบทั้งหมด';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'ลบ $title ออกจากอุปกรณ์นี้? ระบบจะดาวน์โหลดอีกครั้งเมื่อคุณเล่นในครั้งถัดไป.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'ลบเกมที่ดาวน์โหลดทั้งหมดออกจากอุปกรณ์นี้? ระบบจะดาวน์โหลดอีกครั้งเมื่อคุณเล่นในครั้งถัดไป.';

  @override
  String get settingsHigh => 'สูง';

  @override
  String get settingsLow => 'ต่ำ';

  @override
  String get settingsCustomPath => 'เส้นทางที่กำหนดเอง';

  @override
  String get settingsEnterDownloadFolderPath => 'ป้อนเส้นทางโฟลเดอร์ดาวน์โหลด';

  @override
  String get settingsConcurrentDownloads => 'ดาวน์โหลดพร้อมกัน';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'จำนวนรายการสูงสุดที่จะดาวน์โหลดในครั้งเดียว';

  @override
  String get settingsAppInfo => 'ข้อมูลแอป';

  @override
  String get settingsReportAnIssue => 'รายงานปัญหา';

  @override
  String get settingsReportAnIssueSubtitle => 'เปิดตัวติดตามปัญหาบน GitHub';

  @override
  String get settingsJoinDiscord => 'เข้าร่วม Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'พูดคุยกับชุมชน';

  @override
  String get settingsJoinTheDiscord => 'เข้าร่วม Discord';

  @override
  String get settingsSupportMoonfin => 'สนับสนุน Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'เลี้ยงกาแฟให้นักพัฒนา';

  @override
  String get settingsLegal => 'ถูกกฎหมาย';

  @override
  String get settingsLicenses => 'ใบอนุญาต';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ประกาศเกี่ยวกับใบอนุญาตโอเพ่นซอร์ส';

  @override
  String get settingsPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin จัดการข้อมูลของคุณอย่างไร';

  @override
  String get settingsCheckForUpdates => 'ตรวจสอบการอัปเดต';

  @override
  String get settingsCheckForUpdatesSubtitle => 'ตรวจสอบ Moonfin รุ่นล่าสุด';

  @override
  String get settingsBoth => 'ทั้งคู่';

  @override
  String get settingsShuffleContentTypeFilter => 'สุ่มตัวกรองประเภทเนื้อหา';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'แทร็กเสียง การประมวลผล และตัวเลือกการส่งผ่าน';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'การเล่นและการเรียงลำดับอัตโนมัติ';

  @override
  String get settingsSyncplaySubtitle => 'ตรรกะการซิงโครไนซ์สำหรับเซสชันกลุ่ม';

  @override
  String get settingsSkipIntrosAndOutros => 'ข้ามช่วงแนะนำและส่วนท้ายใช่ไหม';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'ช่วง $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'การนับถอยหลังของช่วงสื่อ';

  @override
  String get settingsProgressBar => 'แถบความคืบหน้า';

  @override
  String get settingsTimer => 'ตัวจับเวลา';

  @override
  String get settingsNone => 'ไม่มี';

  @override
  String get settingsSkipButtonAutoHide => 'ซ่อนปุ่มข้ามอัตโนมัติ';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'ซ่อนปุ่มข้ามอินโทรและช่วงท้ายโดยอัตโนมัติหลังผ่านไปไม่กี่วินาที.';

  @override
  String get settingsPromptUser => 'ผู้ใช้พร้อมท์';

  @override
  String get settingsSkip => 'ข้าม';

  @override
  String get settingsDoNothing => 'ไม่ต้องทำอะไรเลย';

  @override
  String get settingsMaxBitrateDescription =>
      'กำหนดบิตเรตการสตรีม เนื้อหาที่อยู่เหนือเกณฑ์นี้จะถูกแปลงให้เหมาะสม';

  @override
  String get settingsMaxResolutionDescription =>
      'จำกัดความละเอียดสูงสุดที่ผู้เล่นจะร้องขอ เนื้อหาที่มีความละเอียดสูงกว่าจะถูกแปลงรหัสลง';

  @override
  String get settingsPlayerZoomDescription =>
      'วิธีปรับขนาดวิดีโอให้พอดีกับหน้าจอ';

  @override
  String get settingsPlaybackEngineAndroidTv => 'กลไกการเล่น (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'เลือกกลไกการเล่นเริ่มต้นบนอุปกรณ์ Android TV การเปลี่ยนแปลงมีผลกับเซสชันการเล่นครั้งถัดไป';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (แนะนำ)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (ดั้งเดิม)';

  @override
  String get settingsRedetectDisplay => 'ตรวจจับจอแสดงผลอีกครั้ง';

  @override
  String get settingsRedetectDisplayDescription =>
      'ตรวจสอบรูปแบบ HDR ที่ทีวีรองรับอีกครั้ง ใช้ตัวเลือกนี้หากรายการ Dolby Vision หรือ HDR10 ถูกแปลงรหัสหลังจากที่เปิดทีวีหรือเครื่องรับสัญญาณทีหลัง.';

  @override
  String get settingsDisplayIsSdr => 'ทีวีของฉันไม่รองรับ HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'หยุดแจ้งการรองรับ HDR สำหรับจอแสดงผลนี้ ใช้ตัวเลือกนี้เฉพาะเมื่อระบบตรวจจับยังรายงานว่ามี HDR ทั้งที่ทีวีของคุณแสดงผลไม่ได้จริง.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ตรวจจับจอแสดงผลใหม่แล้ว: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'ไม่พบรูปแบบ HDR';

  @override
  String get settingsDisplayMarkedSdr => 'บันทึกจอแสดงผลเป็น SDR แล้ว';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ทางเลือกสำรอง';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'ลักษณะการทำงานสำหรับชื่อ Dolby Vision บนอุปกรณ์ที่ไม่มีการถอดรหัส Dolby Vision';

  @override
  String get settingsAskEachTime => 'ถามทุกครั้ง.';

  @override
  String get settingsPreferHdr10Fallback => 'ต้องการ HDR10 ทางเลือก';

  @override
  String get settingsPreferServerTranscode => 'ต้องการการแปลงรหัสเซิร์ฟเวอร์';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision โปรไฟล์ 7 เล่นโดยตรง';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'ควบคุมว่า Dolby Vision สตรีมเลเยอร์การปรับปรุงโปรไฟล์ 7 ควรควบคุมการเล่นหรือไม่';

  @override
  String get settingsAutoAftkrtEnabled => 'อัตโนมัติ';

  @override
  String get settingsEnabledOnThisDevice => 'เปิดใช้งาน';

  @override
  String get settingsDisabledPreferTranscode => 'ปิด';

  @override
  String get settingsResumeRewindDescription =>
      'เมื่อเล่นต่อ (จาก Continue Watching หรือหน้ารายการสื่อ) ควรกรอย้อนกลับกี่วินาที?';

  @override
  String get settingsUnpauseRewindDescription =>
      'เมื่อกลับมาเล่นต่อหลังจากกดปุ่มหยุดชั่วคราว ควรกรอย้อนกลับกี่วินาที?';

  @override
  String get settingsSkipBackLengthDescription =>
      'กดปุ่มย้อนกลับกี่วินาทีจึงจะกระโดดกลับได้';

  @override
  String get settingsOneSecond => '1 วินาที';

  @override
  String get settingsThreeSeconds => '3 วินาที';

  @override
  String get settingsFortyFiveSeconds => '45 วินาที';

  @override
  String get settingsSixtySeconds => '60 วินาที';

  @override
  String get settingsSkipForwardLengthDescription =>
      'กี่วินาทีที่จะข้ามไปข้างหน้าหลังจากกดปุ่มกรอไปข้างหน้า';

  @override
  String get settingsHideControlsAfter => 'ซ่อนปุ่มควบคุมหลังจาก';

  @override
  String get settingsHideControlsAfterDescription =>
      'ระยะเวลาที่ปุ่มควบคุมตัวเล่นจะแสดงบนหน้าจอหลังจากการกดปุ่ม แตะ หรือเลื่อนเมาส์ครั้งล่าสุด.';

  @override
  String get settingsHdrControlsDimming => 'หรี่แสงปุ่มควบคุมเมื่อเล่น HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'สีขาวจะดูสว่างมากเมื่ออยู่กับวิดีโอ HDR ปุ่มควบคุมจึงจะลดความสว่างลงตามค่านี้ระหว่างเล่น.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 ไปยังตัวถอดรหัสภายนอก';

  @override
  String get settingsCinemaMode => 'โหมดภาพยนตร์';

  @override
  String get settingsCinemaModeSubtitle => 'เล่นตัวอย่าง/ตอนต้นก่อนฟีเจอร์หลัก';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode สำหรับตอนซีรีส์';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'เล่นคลิปเกริ่นนำก่อนเริ่มตอนซีรีส์ด้วย';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended แสดงการ์ดแบบเต็มพร้อมอาร์ตเวิร์กตอนและคำอธิบาย ขั้นต่ำแสดงการซ้อนทับการนับถอยหลังแบบกะทัดรัด ปิดการใช้งานซ่อนพรอมต์ทั้งหมด';

  @override
  String get settingsShort => 'สั้น';

  @override
  String get settingsLong => 'ยาว';

  @override
  String get settingsVeryLong => 'ยาวมาก';

  @override
  String get settingsVideoStartDelay => 'ความล่าช้าในการเริ่มวิดีโอ';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ถ่ายทอดสดทางโทรทัศน์โดยตรง';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'เปิดใช้งานการเล่นโดยตรงสำหรับรายการสดทางทีวี';

  @override
  String get settingsOpenGroups => 'เปิดกลุ่ม';

  @override
  String get settingsOpenGroupsSubtitle =>
      'สร้าง เข้าร่วม หรือจัดการกลุ่ม SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay เปิดใช้งานแล้ว';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'เปิดใช้งานคุณสมบัติการดูเป็นกลุ่ม';

  @override
  String get settingsSyncplayButton => 'SyncPlay ปุ่ม';

  @override
  String get settingsSyncplayButtonSubtitle => 'แสดงปุ่ม SyncPlay บนแถบนำทาง';

  @override
  String get settingsSyncplayAdvancedCorrection => 'การแก้ไขขั้นสูง';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'เปิดใช้งานตรรกะการซิงค์แบบละเอียด';

  @override
  String get settingsSyncplaySyncCorrection => 'การแก้ไขการซิงค์';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ปรับการเล่นโดยอัตโนมัติเพื่อให้ซิงค์กัน';

  @override
  String get settingsSyncplaySpeedToSync => 'ความเร็วในการซิงค์';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ใช้การปรับความเร็วในการเล่นเพื่อซิงค์';

  @override
  String get settingsSyncplaySkipToSync => 'ข้ามไปที่การซิงค์';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'ใช้การค้นหาเพื่อซิงค์';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ความล่าช้าความเร็วขั้นต่ำ';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'ความล่าช้าความเร็วสูงสุด';

  @override
  String get settingsSyncplaySpeedDuration => 'ระยะเวลาความเร็ว';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ความล่าช้าในการข้ามขั้นต่ำ';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay ออฟเซ็ตพิเศษ';

  @override
  String get onNow => 'ตอนนี้';

  @override
  String get collections => 'คอลเลกชัน';

  @override
  String get lastPlayed => 'เล่นล่าสุด';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'ล่าสุด $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName ที่เพิ่งออกฉาย';
  }

  @override
  String get autoplayNextEpisode => 'เล่นอัตโนมัติตอนถัดไป';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'เล่นตอนถัดไปโดยอัตโนมัติเมื่อพร้อมใช้งาน';

  @override
  String get skipSilenceTitle => 'ข้ามความเงียบ';

  @override
  String get skipSilenceSubtitle =>
      'ข้ามส่วนเสียงเงียบโดยอัตโนมัติเมื่อสตรีมรองรับ';

  @override
  String get allowExternalAudioEffectsTitle => 'อนุญาตเอฟเฟกต์เสียงภายนอก';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'อนุญาตให้แอปอีควอไลเซอร์และเอฟเฟกต์ (เช่น Wavelet) แนบกับเซสชันการเล่น Media3';

  @override
  String get disableTunnelingTitle => 'ปิดการใช้งานอุโมงค์';

  @override
  String get disableTunnelingSubtitle =>
      'บังคับให้เล่นแบบไม่มีช่องสัญญาณ มีประโยชน์บนอุปกรณ์ที่มีความไม่ต่อเนื่องของเสียง/วิดีโอแบบทันเนล';

  @override
  String get enableTunnelingTitle => 'เปิดใช้งาน Tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'ขั้นสูง ส่งเสียงและวิดีโอผ่านเส้นทางฮาร์ดแวร์ที่เชื่อมต่อกัน ปิดไว้เป็นค่าเริ่มต้นเพราะทำให้เสียงหรือภาพขาดหายบนอุปกรณ์บางรุ่น';

  @override
  String get mapDolbyVisionP7Title => 'แมป Dolby Vision โปรไฟล์ 7 ไปยัง HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'เล่น Dolby Vision โปรไฟล์ 7 สตรีมเป็น HDR10-เข้ากันได้กับ HEVC บนอุปกรณ์ที่ไม่ใช่ DV';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'เล่น Dolby Vision ที่มี HDR10+ เป็น HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'ตัดเลเยอร์ Dolby Vision ออกจากวิดีโอที่มี HDR10+ ด้วย เปิดใช้ตัวเลือกนี้หากวิดีโอเหล่านี้มีเสียงแต่หน้าจอดำ.';

  @override
  String get subtitlesUseEmbeddedStyles => 'ใช้รูปแบบคำบรรยายแบบฝัง';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'ใส่สี แบบอักษร และตำแหน่งที่ฝังอยู่ในแทร็กคำบรรยาย ปิดใช้งานเพื่อใช้การตั้งค่ารูปแบบคำบรรยายของคุณแทน';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'ใช้ขนาดแบบอักษรคำบรรยายที่ฝังไว้';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'ใช้คำแนะนำขนาดตัวอักษรที่ฝังอยู่ในแทร็กคำบรรยาย ปิดการใช้งานเพื่อใช้ขนาดคำบรรยายจากการตั้งค่าสไตล์ของคุณ';

  @override
  String get showMediaDetailsOnLibraryPage => 'แสดงรายละเอียดสื่อ';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'แสดงรายละเอียดของรายการที่เลือกไว้ด้านบนของหน้าคลังสื่อ';

  @override
  String get libraryCardTitles => 'ชื่อเรื่องใต้โปสเตอร์';

  @override
  String get libraryCardTitlesDescription =>
      'แสดงชื่อและรายละเอียดของแต่ละรายการใต้ภาพปกในตารางคลังสื่อ.';

  @override
  String get useDetailedSubHeadings => 'ใช้หัวข้อย่อยโดยละเอียด';

  @override
  String get useDetailedSubHeadingsDescription =>
      'แสดงรายละเอียดหรือแถวย่อยขั้นต่ำบนหน้าไลบรารี';

  @override
  String get savedThemesDeleteDialogTitle => 'ลบธีมที่บันทึกไว้ใช่ไหม';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'ลบ \"$themeName\" ออกจากแคชอุปกรณ์นี้หรือไม่';
  }

  @override
  String get themeStore => 'ร้านธีม';

  @override
  String get themeStoreSubtitle => 'เรียกดูและบันทึกธีมจากชุมชน';

  @override
  String get themeStoreDescription =>
      'บันทึกธีมเพื่อใช้งานเหมือนธีมอื่นที่คุณบันทึกไว้';

  @override
  String get themeStoreEmpty => 'ยังไม่มีธีมให้ใช้งานในขณะนี้';

  @override
  String get themeStoreLoadFailed =>
      'โหลดร้านธีมไม่สำเร็จ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get themeStoreSave => 'บันทึก';

  @override
  String get themeStoreSaveAndApply => 'บันทึกและใช้งาน';

  @override
  String get themeStoreSaved => 'บันทึกแล้ว';

  @override
  String get themeStoreInvalidMessage => 'โหลดธีมนี้ไม่สำเร็จ';

  @override
  String get themeStoreNetworkErrorMessage =>
      'ดาวน์โหลดธีมนี้ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'บันทึก \"$themeName\" แล้ว';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'ลบ \"$themeName\" ออกจากอุปกรณ์นี้แล้ว';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'ไม่สามารถลบ \"$themeName\" ได้';
  }

  @override
  String get savedThemesTitle => 'ธีมที่บันทึกไว้';

  @override
  String get savedThemesEmpty => 'ไม่พบธีมที่บันทึกไว้สำหรับเซิร์ฟเวอร์นี้';

  @override
  String get savedThemesListDescription =>
      'ธีมจากเซิร์ฟเวอร์ของคุณและธีมที่บันทึกไว้จากร้านค้าธีม ลบได้เฉพาะธีมจากร้านค้าธีมที่นี่เท่านั้น.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • ใช้งานอยู่ในปัจจุบัน';
  }

  @override
  String get savedThemesDeleteTooltip => 'ลบธีมที่บันทึกไว้';

  @override
  String get savedThemesManageSubtitle =>
      'จัดการธีมปลั๊กอินที่ดาวน์โหลดบนอุปกรณ์นี้';

  @override
  String get themePreview => 'ตัวอย่าง';

  @override
  String get themePreviewKeep => 'เก็บ';

  @override
  String get themePreviewRevert => 'คืนค่าเดิม';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName มีเลย์เอาต์ของตัวเอง';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'ใช้เลย์เอาต์นี้บนอุปกรณ์นี้ด้วยหรือไม่? สิ่งที่จะเปลี่ยน: $settings.';
  }

  @override
  String get themeLayoutUse => 'ใช้เลย์เอาต์ของธีมนี้';

  @override
  String get themeLayoutKeepMine => 'ใช้ค่าเดิมของฉัน';

  @override
  String get themeLayoutRestore => 'คืนค่าเลย์เอาต์เดิม';

  @override
  String get themeLayoutScreens => 'เลย์เอาต์หน้ารายละเอียด';

  @override
  String get themeLayoutMediaBar => 'เลย์เอาต์แถบสื่อ';

  @override
  String get themeScreenLayouts => 'ใช้เลย์เอาต์ของธีม';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName จัดเลย์เอาต์แถบสื่อในแบบของตัวเอง แทนที่โหมดด้านบน';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName จัดเลย์เอาต์หน้านี้ในแบบของตัวเอง แทนที่รูปแบบด้านบน';
  }

  @override
  String get themeEditor => 'ตัวแก้ไขธีม';

  @override
  String get themeEditorSubtitle =>
      'เปิด Moonfin Theme Editor ในเบราว์เซอร์ของคุณ';

  @override
  String get homeScreen => 'หน้าจอหลัก';

  @override
  String get bottomBar => 'แถบด้านล่าง';

  @override
  String get homeRowsStyleClassic => 'คลาสสิค';

  @override
  String get homeRowsStyleModern => 'ทันสมัย';

  @override
  String get homeRowsStyleCarousel => 'คารูเซล';

  @override
  String get homeRowsSection => 'แถวบ้าน';

  @override
  String get rowsType => 'ประเภทแถว';

  @override
  String get rowsTypeDescription =>
      'Classic เก็บประเภทรูปภาพต่อแถวและการซ้อนทับข้อมูล สมัยใหม่ใช้แถวแนวตั้งเป็นฉากหลัง';

  @override
  String get modernCardsOnMyMediaRow => 'การ์ดแบบทันสมัยในแถวสื่อของฉัน';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'แสดงโปสเตอร์ที่ปรับแต่งได้ซึ่งจะขยายเมื่อเลือก ปิดไว้เพื่อแสดงภาพขนาดย่อแนวนอนเสมอ.';

  @override
  String get homeRowsAllRows => 'แถวทั้งหมด';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'แถวที่ตั้งเป็นตามแถวทั้งหมดจะใช้ค่านี้';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'ภาพการ์ดสำหรับแถวที่ตั้งเป็นตามแถวทั้งหมด';

  @override
  String get homeRowTypeCarouselDescription => 'แผงรายละเอียดใต้แถว';

  @override
  String get homeRowTypeModernDescription => 'บรรทัดข้อมูลสั้นใต้การ์ด';

  @override
  String get homeRowTypeClassicDescription =>
      'เลือกประเภทภาพ แสดงรายละเอียดด้านบนหน้าแรก';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'การ์ดคงรูปทรงเดิม ไม่มีรายละเอียด';

  @override
  String get homeRowFollowAllRows => 'ตามแถวทั้งหมด';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'ตอนนี้เป็น $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'ตามแถวทั้งหมด ($type)';
  }

  @override
  String get homeRowDetailsOn => 'แสดงรายละเอียด';

  @override
  String get homeRowDetailsOff => 'ซ่อนรายละเอียด';

  @override
  String get homeRowDetailsCarouselDescription =>
      'แสดงรายละเอียดของรายการที่เลือกในแผงใต้แถว';

  @override
  String get homeRowDetailsModernDescription =>
      'แสดงคะแนนและเรื่องย่อของรายการที่เลือกใต้การ์ด';

  @override
  String get homeRowDetailsClassicDescription =>
      'แสดงรายละเอียดของรายการที่เลือกด้านบนหน้าแรก';

  @override
  String get homeRowImageTypeDescription => 'ภาพการ์ดสำหรับแถวนี้';

  @override
  String get homeRowOptions => 'ตัวเลือก';

  @override
  String get homeRowShowOnHome => 'แสดงในหน้าแรก';

  @override
  String get homeRowMusicNote =>
      'แถวเพลงจะใช้ปกสี่เหลี่ยมจัตุรัสและไม่แสดงรายละเอียด จึงไม่มีตัวเลือก Carousel ประเภทภาพ และรายละเอียดที่นี่.';

  @override
  String get homeRowMyMediaNote =>
      'สื่อของฉันจะใช้ไทล์คลังสื่อตามเดิมและไม่แสดงรายละเอียด จึงไม่มีตัวเลือก Carousel ประเภทภาพ และรายละเอียดที่นี่.';

  @override
  String get homeRowMergedNextUpNote =>
      'รวมกับแถวดูต่อแล้ว โดยใช้รูปแบบตามแถวดูต่อ.';

  @override
  String get sortOrder => 'ลำดับการเรียง';

  @override
  String get ascending => 'จากน้อยไปมาก';

  @override
  String get descending => 'จากมากไปน้อย';

  @override
  String get displayFavoritesRows => 'แสดงแถวรายการโปรด';

  @override
  String get displayFavoritesRowsSubtitle =>
      'แสดงภาพยนตร์ ซีรีส์ และแถวโปรดอื่นๆ ที่ชื่นชอบในส่วนหน้าแรก';

  @override
  String get favoritesRowSorting => 'การเรียงลำดับแถวรายการโปรด';

  @override
  String get favoritesRowSortingDescription =>
      'จัดเรียงแถวรายการโปรดตามวันที่เพิ่ม วันที่วางจำหน่าย ตามลำดับตัวอักษร และอื่นๆ';

  @override
  String get favoritesRowSortOrderDescription =>
      'เรียงลำดับแถวรายการโปรดจากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get displayCollectionsRows => 'แสดงแถวคอลเลกชัน';

  @override
  String get displayCollectionsRowsSubtitle => 'แสดงแถวคอลเลกชันในส่วนหน้าแรก';

  @override
  String get collectionsRowSorting => 'การเรียงลำดับแถวของคอลเลกชัน';

  @override
  String get collectionsRowSortingDescription =>
      'จัดเรียงแถวคอลเลกชันตามวันที่เพิ่ม วันที่วางจำหน่าย ตามลำดับตัวอักษร และอื่นๆ';

  @override
  String get collectionsRowSortOrderDescription =>
      'เรียงลำดับแถวคอลเลกชันจากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get collectionsRowShowEpisodes => 'แสดงแต่ละตอนแยกกัน';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'ขยายซีรีส์เพื่อแสดงแต่ละตอนแยกกัน.';

  @override
  String get displayGenresRows => 'แสดงแถวประเภท';

  @override
  String get displayGenresRowsSubtitle => 'แสดงแถวประเภทในส่วนหน้าแรก';

  @override
  String get genresRowSorting => 'การเรียงลำดับแถวประเภท';

  @override
  String get genresRowSortingDescription =>
      'จัดเรียงแถวประเภทตามวันที่เพิ่ม วันที่วางจำหน่าย ตามลำดับตัวอักษร และอื่นๆ';

  @override
  String get genresRowSortOrderDescription =>
      'เรียงลำดับแถวประเภทจากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get genresRowItems => 'รายการแถวประเภท';

  @override
  String get genresRowItemsDescription =>
      'แสดงภาพยนตร์ ซีรีส์ หรือทั้งสองอย่างในแถวประเภท';

  @override
  String get displayStudiosRows => 'แสดงแถวสตูดิโอ';

  @override
  String get displayStudiosRowsSubtitle => 'แสดงแถวสตูดิโอในส่วนหน้าแรก.';

  @override
  String get sinceYouWatched => 'เพราะคุณดู';

  @override
  String get sinceYouWatchedRowTitle => 'เพราะคุณดู';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'เพราะคุณดู \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'แถว \"เพราะคุณดู\" $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'แสดงแถว \"เพราะคุณดู\"';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'แสดงและปรับแต่งแถว \"เพราะคุณดู\" ในส่วนหน้าแรก.';

  @override
  String get sinceYouWatchedSource => 'แหล่งที่มาของคำแนะนำ';

  @override
  String get sinceYouWatchedSourceDescription =>
      'เลือกแหล่งที่มาของคำแนะนำ (Moonfin แนะนำซึ่งใช้อัลกอริทึมในเครื่อง, เซิร์ฟเวอร์แนะนำจากเซิร์ฟเวอร์สื่อของคุณ หรือค่าความคล้ายคลึงของ TMDb หมายเหตุ: คำแนะนำออนไลน์ต้องเชื่อมต่อกับ Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin แนะนำ';

  @override
  String get sinceYouWatchedSourceServer => 'แนะนำจากเซิร์ฟเวอร์';

  @override
  String get sinceYouWatchedSourceOnline => 'ความคล้ายคลึงจาก TMDb';

  @override
  String get sinceYouWatchedSourceType => 'ประเภทแหล่งที่มา';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'เลือกประเภทรายการที่ต้องการแนะนำ';

  @override
  String get sinceYouWatchedSourceItem => 'รายการต้นทาง';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'เลือกรายการต้นทางที่จะใช้อ้างอิงสำหรับคำแนะนำ';

  @override
  String get sinceYouWatchedRecentlyWatched => 'ดูล่าสุด';

  @override
  String get sinceYouWatchedNumRows => 'จำนวนแถวที่ต้องการเพิ่ม';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'เลือกจำนวนแถว \"เพราะคุณดู\" ที่จะแสดง (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'รวมรายการที่เคยดูแล้ว';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'รวมรายการที่ดูแล้วในรายการแนะนำ';

  @override
  String get studiosRowSorting => 'การเรียงลำดับแถวสตูดิโอ';

  @override
  String get studiosRowSortingDescription =>
      'แถวสตูดิโอตามชื่อ, เพิ่มล่าสุด และอื่น ๆ.';

  @override
  String get studiosRowSortOrderDescription =>
      'เลือกการเรียงลำดับจากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get selectStudiosToInclude => 'เลือกสตูดิโอที่ต้องการแสดง';

  @override
  String get selectStudiosToIncludeDescription =>
      'เลือกสตูดิโอที่ต้องการแสดงในแถวหน้าแรก.';

  @override
  String get selectAllStudios => 'เลือกทั้งหมด';

  @override
  String get deselectAllStudios => 'ยกเลิกการเลือกทั้งหมด';

  @override
  String get tvStudiosFilter => 'สตูดิโอทีวี';

  @override
  String get movieStudiosFilter => 'สตูดิโอภาพยนตร์';

  @override
  String get selectedStudiosFilter => 'สตูดิโอที่เลือก';

  @override
  String get unselectedStudiosFilter => 'สตูดิโอที่ไม่ได้เลือก';

  @override
  String get filtersHeader => 'ตัวกรอง';

  @override
  String get showHeader => 'แสดง';

  @override
  String get displayPlaylistsRows => 'แสดงแถวเพลย์ลิสต์';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'แสดงแถวเพลย์ลิสต์ในส่วนของหน้าแรก';

  @override
  String get playlistsRowSorting => 'การเรียงลำดับแถวเพลย์ลิสต์';

  @override
  String get playlistsRowSortingDescription =>
      'เรียงแถวเพลย์ลิสต์ตามวันที่เพิ่ม วันที่ออกฉาย ตามตัวอักษร และอื่นๆ';

  @override
  String get playlistsRowSortOrderDescription =>
      'เรียงลำดับแถวเพลย์ลิสต์จากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get playlistsRowShowEpisodes => 'แสดงแต่ละตอนแยกกัน';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'ขยายซีรีส์เพื่อแสดงแต่ละตอนแยกกัน.';

  @override
  String get displayAudioRows => 'แสดงแถวเสียง';

  @override
  String get displayAudioRowsSubtitle => 'แสดงแถวเสียงในส่วนของหน้าแรก';

  @override
  String get audioRowsSorting => 'การเรียงลำดับแถวเสียง';

  @override
  String get audioRowsSortingDescription =>
      'เรียงแถวเสียงตามวันที่เพิ่ม วันที่ออกฉาย ตามตัวอักษร และอื่นๆ';

  @override
  String get audioRowsSortOrderDescription =>
      'เรียงลำดับแถวเสียงจากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get sorting => 'การเรียงลำดับ';

  @override
  String get imdbRowsSorting => 'การเรียงลำดับแถว IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'เรียงลำดับแถว IMDb ตามชื่อ วันออกฉาย คะแนน และอื่นๆ.';

  @override
  String get imdbRowsSortOrderDescription =>
      'เรียงลำดับแถว IMDb จากน้อยไปมากหรือจากมากไปน้อย.';

  @override
  String get tmdbRowsSorting => 'การเรียงลำดับแถว TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'เรียงลำดับแถว TMDB ตามชื่อ วันที่เผยแพร่ คะแนน และอื่นๆ.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'เรียงลำดับแถว TMDB จากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get seerrRowsSorting => 'การเรียงลำดับแถว Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'เรียงลำดับแถว Seerr ตามชื่อ วันออกฉาย คะแนน และอื่นๆ.';

  @override
  String get seerrRowsSortOrderDescription =>
      'เรียงลำดับแถว Seerr จากน้อยไปมากหรือมากไปน้อย.';

  @override
  String get externalRowSortDefault => 'ค่าเริ่มต้น (ลำดับในลิสต์)';

  @override
  String get externalRowSortName => 'ชื่อ';

  @override
  String get externalRowSortReleaseDate => 'วันที่วางจำหน่าย';

  @override
  String get externalRowSortRating => 'คะแนน';

  @override
  String get externalRowSortPopularity => 'ความนิยม';

  @override
  String get externalRowSortShuffle => 'สุ่มเล่น';

  @override
  String get audioPlaylists => 'เพลย์ลิสต์เสียง';

  @override
  String get appearance => 'รูปลักษณ์';

  @override
  String get layout => 'เลย์เอาต์';

  @override
  String get theme => 'ธีม';

  @override
  String get keyboard => 'แป้นพิมพ์';

  @override
  String get navButtons => 'ปุ่ม';

  @override
  String get rendering => 'การเรนเดอร์';

  @override
  String get mpvConfiguration => 'การกำหนดค่า MPV';

  @override
  String get cardSize => 'ขนาดการ์ด';

  @override
  String get externalPlayerApp => 'แอพเครื่องเล่นภายนอก';

  @override
  String get externalPlayerAppDescription =>
      'ตั้งค่าโปรแกรมเล่นภายนอกเพื่อเปิดใช้ตัวเลือกเล่นแบบกดค้าง';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'แสดงตัวเลือกแอปเมื่อเริ่มเล่น';

  @override
  String get loadingInstalledPlayers => 'กำลังโหลดผู้เล่นที่ติดตั้ง...';

  @override
  String get connection => 'การเชื่อมต่อ';

  @override
  String get locallyDecodedCodecs => 'โคเดกที่ถอดรหัสในเครื่อง';

  @override
  String get transcodeTargetCodecs => 'โคเดกเป้าหมายสำหรับแปลงรหัส';

  @override
  String get passthrough => 'ทะลุผ่าน';

  @override
  String get supportedOnThisDevice => 'รองรับบนอุปกรณ์นี้';

  @override
  String get notSupportedOnThisDevice => 'ไม่รองรับอุปกรณ์นี้';

  @override
  String get mediaPlayerBehavior => 'พฤติกรรมของเครื่องเล่นมีเดีย';

  @override
  String get playbackEnhancements => 'การเพิ่มประสิทธิภาพการเล่น';

  @override
  String get alwaysOn => 'เปิดอยู่เสมอ';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'แทนที่ Skip Outro ด้วย Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'แสดงโอเวอร์เลย์ถัดไปแทนปุ่มข้าม';

  @override
  String get playerRouting => 'เส้นทางผู้เล่น';

  @override
  String get preferSoftwareDecoders => 'ชอบตัวถอดรหัสซอฟต์แวร์';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'ใช้ FFmpeg (เสียง) และ libgav1 (AV1) ก่อนตัวถอดรหัสฮาร์ดแวร์ ปิดใช้งานหากการส่งผ่านเสียง HDMI ขาดหาย';

  @override
  String get hevcSoftwareDirectPlay =>
      'เล่น HEVC โดยตรง (ถอดรหัสด้วยซอฟต์แวร์)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'เล่น HEVC สูงสุด 1080p จากไฟล์ต้นฉบับแทนการให้เซิร์ฟเวอร์แปลงรหัส เนื่องจาก Apple TV เครื่องนี้ถอดรหัสด้วยซอฟต์แวร์ ไฟล์ 10-bit ขนาดใหญ่หรือบิตเรตสูงจึงอาจกระตุกได้.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'เล่น 4K AV1 โดยตรง (ถอดรหัสด้วยซอฟต์แวร์)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'เล่น AV1 ความละเอียดสูงกว่า 1080p รวมถึง HDR10 จากไฟล์ต้นฉบับแทนการให้เซิร์ฟเวอร์แปลงรหัส เนื่องจากอุปกรณ์นี้ถอดรหัส AV1 ด้วยซอฟต์แวร์ ไฟล์ 4K ขนาดใหญ่หรือบิตเรตสูงจึงอาจกระตุกได้.';

  @override
  String get cadenceSlowdown => 'เล่น 24 fps ลื่นไหลบนทีวี 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'เมื่อปิดจับคู่อัตราเฟรม จะเล่นวิดีโอ 24 fps ช้าลง 0.1% เพื่อให้เข้ากับทีวีโดยไม่มีเฟรมตก และจะไม่ใช้งานเมื่อส่งผ่านสัญญาณเสียงโดยตรงไปยังเครื่องรับเสียง.';

  @override
  String get upscaleLowResolutionVideo => 'อัปสเกลวิดีโอที่ต่ำกว่า 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'เพิ่มความคมชัดให้วิดีโอ SD และ 720p พอดีกับหน้าจอ ต้องใช้ iOS, tvOS หรือ macOS 26 และใช้พลังงานมากขึ้น ส่วน HDR และ Dolby Vision จะเล่นตามปกติ.';

  @override
  String get upscaleFullHdVideo => 'อัปสเกลวิดีโอ 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'เพิ่มความคมชัดให้วิดีโอ 1080p บนหน้าจอที่สูงกว่า 1080p เช่น ทีวี 4K ต้องใช้ iOS, tvOS หรือ macOS 26 และใช้พลังงานมากขึ้น บน Apple TV เสียง Dolby Atmos ใน Dolby Digital Plus จะเล่นเป็นเสียงเซอร์ราวด์ทั่วไป.';

  @override
  String get upscaleAnimationLineArt => 'อัปสเกลอนิเมะแบบลายเส้น';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'ใช้ตัวอัปสเกลที่ออกแบบมาสำหรับแอนิเมชันลายเส้นกับรายการแอนิเมชันและเนื้อหาประเภท Anime ความละเอียดสูงสุด 1080p ต้องใช้ iOS, tvOS หรือ macOS 26 และใช้พลังงานมากขึ้น.';

  @override
  String get hdrToneMapping => 'โทนแมปปิง HDR';

  @override
  String get hdrToneMappingDescription =>
      'ตั้งค่าให้ตรงกับความสว่างสูงสุดของหน้าจอ แล้ว Moonfin จะทำโทนแมปปิงให้เนื้อหา HDR10 ที่สว่างกว่านั้นแทนหน้าจอ ต้องใช้ tvOS หรือ macOS 26 ส่วน Dolby Vision และ HDR10+ จะเล่นตามปกติ บน Apple TV เสียง Dolby Atmos ใน Dolby Digital Plus จะเล่นเป็นเสียงเซอร์ราวด์ทั่วไป.';

  @override
  String get binauralHeadphones => 'เสียงไบเนอรอลสำหรับหูฟัง';

  @override
  String get binauralHeadphonesSubtitle =>
      'เล่นเสียง 5.1 และ 7.1 เป็นสเตอริโอ 3 มิติ เพื่อให้เสียงเซอร์ราวด์โอบล้อมรอบตัวคุณ ใช้งานเฉพาะเมื่อเชื่อมต่อหูฟังเท่านั้น.';

  @override
  String get atmosSpeakerLayout => 'รูปแบบลำโพง Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'รักษาเสียง Dolby Atmos ไว้สำหรับวิดีโอที่ Apple TV ถอดรหัสเอง เช่น AV1 เลือกรูปแบบลำโพงของเครื่องรับเสียงหรือซาวด์บาร์ หรือปิดไว้หากไม่รองรับ Atmos.';

  @override
  String get loudnessTarget => 'ระดับความดังเป้าหมาย';

  @override
  String get loudnessTargetDescription =>
      'เร่งเสียงภาพยนตร์และซีรีส์ที่มิกซ์เสียงเบาให้ดังสม่ำเสมอ โดยจะไม่ลดเสียงลง เมื่อเปิดฟีเจอร์นี้ เสียง Atmos จะเล่นเป็นเสียงเซอร์ราวด์ทั่วไป และจะปิดการส่งผ่านโดยตรง.';

  @override
  String get loudnessTargetStandard => 'มาตรฐาน (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'ดัง (-16 LUFS)';

  @override
  String get bufferAhead => 'บัฟเฟอร์ล่วงหน้า';

  @override
  String get bufferAheadDescription =>
      'ระยะเวลาที่โหลดวิดีโอล่วงหน้าขณะเล่น ยิ่งมากยิ่งช่วยได้เมื่อการเชื่อมต่อไม่เสถียร แต่จะใช้พื้นที่จัดเก็บมากขึ้น ไม่มีผลกับทีวีสดและวิดีโอที่แปลงรหัส.';

  @override
  String get bufferAheadWholeVideo => 'ทั้งวิดีโอ';

  @override
  String get cadenceTipTitle => 'เปิดใช้จับคู่อัตราเฟรม';

  @override
  String get cadenceTipMessage =>
      'วิดีโอนี้ไม่สามารถเล่นได้ลื่นไหลที่อัตรารีเฟรชปัจจุบันของทีวี บน Apple TV ให้ไปที่ การตั้งค่า > วิดีโอและเสียง > จับคู่คอนเทนต์ แล้วเปิดจับคู่อัตราเฟรม.';

  @override
  String get cadenceTipSlowdownHint =>
      'หรือเปิด \"เล่น 24 fps ลื่นไหลบนทีวี 60 Hz\" ใน Moonfin ที่ การเล่น > คุณภาพและการถอดรหัส.';

  @override
  String get useExternalPlayer => 'ใช้เครื่องเล่นภายนอก';

  @override
  String get useExternalPlayerSubtitle =>
      'เปิดการเล่นวิดีโอในแอปภายนอกที่คุณเลือกบน Android TV';

  @override
  String get externalPlayerLiveTvOnly => 'ทีวีสดเท่านั้น';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'ใช้เครื่องเล่นภายนอกสำหรับทีวีสด และเล่นเนื้อหาอื่นทั้งหมดด้วยเครื่องเล่นในตัว.';

  @override
  String get automaticQueuing => 'การเข้าคิวอัตโนมัติ';

  @override
  String get preferSdhSubtitles => 'ชอบคำบรรยาย SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'จัดลำดับความสำคัญของแทร็กคำบรรยาย SDH/CC เมื่อเลือกอัตโนมัติ';

  @override
  String get preferTextSubtitles => 'ใช้คำบรรยายแบบข้อความเป็นหลัก';

  @override
  String get preferTextSubtitlesSubtitle =>
      'ให้ความสำคัญกับคำบรรยายแบบข้อความ (SRT, VTT) มากกว่ารูปแบบภาพ (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'ใช้คำบรรยายภายนอกเป็นหลัก';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'ให้ความสำคัญกับไฟล์คำบรรยายภายนอกมากกว่าแทร็กที่ฝังมาในไฟล์.';

  @override
  String get rewindSubtitles => 'แสดงคำบรรยายเมื่อย้อนกลับช่วงสั้น';

  @override
  String get rewindSubtitlesDescription =>
      'เมื่อปิดคำบรรยายอยู่ การย้อนกลับไม่เกิน 30 วินาทีจะแสดงคำบรรยายชั่วคราวจนกว่าจะเล่นถึงตำแหน่งเดิม.';

  @override
  String get quickSubtitleToggle => 'เปิด/ปิดคำบรรยายด่วน';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'กดขึ้นขณะซ่อนแผงควบคุม หรือกดปุ่ม CC บนรีโมตสั้น ๆ เพื่อเปิด/ปิดคำบรรยาย กดปุ่ม CC ค้างไว้เพื่อเลือกแทร็ก.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'แตะปุ่มคำบรรยายเพื่อเปิด/ปิดคำบรรยาย กดค้างไว้เพื่อเลือกแทร็ก.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'กด C หรือคลิกปุ่มคำบรรยายเพื่อเปิด/ปิดคำบรรยาย กดปุ่มค้างไว้เพื่อเลือกแทร็ก.';

  @override
  String get quickSubtitleToggleToast => 'การแจ้งเตือนการเปิด/ปิดคำบรรยาย';

  @override
  String get quickSubtitleToggleToastDescription =>
      'แสดงการแจ้งเตือนสั้น ๆ เมื่อเปิดหรือปิดคำบรรยายแบบด่วน.';

  @override
  String get playerSubtitlesOff => 'คำบรรยาย: ปิด';

  @override
  String playerSubtitlesOn(String track) {
    return 'คำบรรยาย: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'ไม่มีคำบรรยาย';

  @override
  String get webDiagnostics => 'การวินิจฉัยเว็บ';

  @override
  String get webDiagnosticsTitle => 'Moonfin การวินิจฉัยเว็บ';

  @override
  String get webDiagnosticsIntro =>
      'ใช้หน้านี้เพื่อวินิจฉัยปัญหาการเชื่อมต่อเบราว์เซอร์ (CORS, เนื้อหาผสม และการตั้งค่าการค้นพบ)';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'ตรวจพบความล้มเหลวของเนื้อหาผสม';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'ตรวจพบความล้มเหลวของ CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin ตรวจพบหน้า HTTPS ที่พยายามเรียก URL ของเซิร์ฟเวอร์ HTTP เบราว์เซอร์บล็อกคำขอนี้ก่อนที่จะเข้าถึงเซิร์ฟเวอร์ของคุณ';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin ตรวจพบความล้มเหลวของคำขอระดับเบราว์เซอร์ซึ่งโดยทั่วไปมีสาเหตุมาจาก CORS หรือส่วนหัว preflight บนเซิร์ฟเวอร์สื่อหายไป';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL เป้าหมาย: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'รายละเอียด: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'บริบทรันไทม์ปัจจุบัน';

  @override
  String get webDiagnosticsOrigin => 'ต้นทาง';

  @override
  String get webDiagnosticsScheme => 'โครงการ';

  @override
  String get webDiagnosticsPluginMode => 'โหมดปลั๊กอิน';

  @override
  String get webDiagnosticsWebRtcScan => 'การสแกน WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL เซิร์ฟเวอร์บังคับ';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL เซิร์ฟเวอร์เริ่มต้น';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL พร็อกซีการค้นพบ';

  @override
  String get notConfigured => 'ไม่ได้กำหนดค่า';

  @override
  String get webDiagnosticsMixedContent => 'เนื้อหาผสม';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'หน้านี้โหลดผ่าน HTTPS แต่ URL ที่กำหนดค่าอย่างน้อยหนึ่งรายการเป็น HTTP เบราว์เซอร์บล็อกหน้า HTTPS ไม่ให้เรียก HTTP API';

  @override
  String get webDiagnosticsMixedContentFix =>
      'แก้ไข: ให้บริการเซิร์ฟเวอร์สื่อหรือจุดสิ้นสุดพร็อกซีของคุณผ่าน HTTPS หรือโหลด Moonfin ผ่าน HTTP บนเครือข่ายท้องถิ่นที่เชื่อถือได้เท่านั้น';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'ไม่พบการกำหนดค่าเนื้อหาผสมที่ชัดเจนจากการตั้งค่ารันไทม์ปัจจุบัน';

  @override
  String get webDiagnosticsCorsChecklist => 'รายการตรวจสอบ CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• อนุญาตต้นกำเนิดเบราว์เซอร์ใน Access-Control-Allow-Origin';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• รวมการอนุญาต X-Emby-Authorization และ X-Emby-Token ใน Access-Control-Allow-Headers';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• เปิดเผยช่วงเนื้อหาและช่วงการยอมรับสำหรับการสตรีมและการค้นหาพฤติกรรม';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• ส่งคืน 204 ไปที่ OPTIONS คำขอก่อนการบิน';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'ตัวอย่างข้อมูลส่วนหัว (สไตล์ nginx)';

  @override
  String get note => 'บันทึก';

  @override
  String get webDiagnosticsNonWebNote =>
      'เส้นทางการวินิจฉัยนี้มีไว้สำหรับการสร้างเว็บ หากคุณเห็นสิ่งนี้บนแพลตฟอร์มอื่น การตรวจสอบเหล่านี้อาจไม่มีผล';

  @override
  String get backToServerSelect => 'กลับไปที่เซิร์ฟเวอร์ เลือก';

  @override
  String get signOutAllUsers => 'ออกจากระบบผู้ใช้ทั้งหมด';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'การอนุญาตไมโครโฟนถูกปฏิเสธอย่างถาวร เปิดใช้งานในการตั้งค่าระบบ';

  @override
  String get voiceSearchPermissionRequired =>
      'ต้องได้รับอนุญาตจากไมโครโฟนสำหรับการค้นหาด้วยเสียง';

  @override
  String get voiceSearchNoMatch => 'ไม่ได้จับว่า. ลองอีกครั้ง';

  @override
  String get voiceSearchNoSpeechDetected => 'ไม่พบคำพูด';

  @override
  String get voiceSearchMicrophoneError => 'ข้อผิดพลาดของไมโครโฟน';

  @override
  String get voiceSearchNeedsInternet => 'การค้นหาด้วยเสียงต้องใช้อินเทอร์เน็ต';

  @override
  String get voiceSearchServiceBusy => 'บริการเสียงไม่ว่าง ลองอีกครั้ง';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'การอนุญาตไมโครโฟนถูกปฏิเสธอย่างถาวร';

  @override
  String get microphonePermissionDenied => 'การอนุญาตไมโครโฟนถูกปฏิเสธ';

  @override
  String get speechRecognitionUnavailable =>
      'การรู้จำเสียงไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get openIosRoutePicker => 'เปิดตัวเลือกเส้นทาง iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay ตัวเลือกเส้นทางไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get videos => 'วิดีโอ';

  @override
  String get programs => 'โปรแกรม';

  @override
  String get songs => 'เพลง';

  @override
  String get photoAlbums => 'อัลบั้มภาพ';

  @override
  String get photos => 'ภาพถ่าย';

  @override
  String get people => 'ประชากร';

  @override
  String get recentlyReleasedEpisodes => 'ตอนที่ออกล่าสุด';

  @override
  String get watchAgain => 'ดูอีกครั้ง';

  @override
  String get guestAppearances => 'การปรากฏตัวของแขก';

  @override
  String get appearancesSeerr => 'การปรากฏตัว (Seerr)';

  @override
  String get crewContributionsSeerr => 'ผลงานทีมงาน (Seerr)';

  @override
  String get personWebsite => 'เว็บไซต์ทางการ';

  @override
  String get watchWithGroup => 'ดูกับกลุ่ม.';

  @override
  String get watchPartyGroupSubtitles => 'คำบรรยายสำหรับทุกคน';

  @override
  String get watchPartyOwnSubtitles => 'ตามแต่ละคนเลือก';

  @override
  String get watchPartyLobby => 'อยู่ในล็อบบี้';

  @override
  String get watchPartyUpNextLabel => 'รายการถัดไป';

  @override
  String get watchPartyRoomSettings => 'การตั้งค่าห้อง';

  @override
  String get watchPartyCodeOrLink => 'รหัสห้องหรือลิงก์คำเชิญ';

  @override
  String get watchPartyCopyInvite => 'คัดลอกลิงก์คำเชิญ';

  @override
  String get watchPartyInviteCopied => 'คัดลอกลิงก์คำเชิญแล้ว';

  @override
  String get watchPartyLetEveryoneVote => 'ให้ทุกคนโหวตภาพยนตร์ได้';

  @override
  String get watchPartyVoteHelp =>
      'เพิ่มภาพยนตร์ให้ทุกคนโหวต แล้วเล่นเรื่องที่ต้องการ. สำหรับตอนของรายการทีวี คุณยังเป็นคนเลือกเอง.';

  @override
  String get watchPartyGuestVoteHelp =>
      'โหวตเรื่องที่อยากดู. โฮสต์จะเป็นคนเลือกเล่น.';

  @override
  String get watchPartySearchMovies => 'ค้นหาภาพยนตร์';

  @override
  String get watchPartyNoSuggestions => 'ยังไม่มีภาพยนตร์ให้โหวต.';

  @override
  String get watchPartySuggested => 'เพิ่มลงในโหวต Watch Party แล้ว';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count โหวต',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'เซิร์ฟเวอร์นี้ไม่รองรับ Watch Party.';

  @override
  String get watchPartyRoomCode => 'รหัสห้อง';

  @override
  String get watchPartyStart => 'เริ่มปาร์ตี้รับชม';

  @override
  String get watchPartyPickTitle =>
      'เปิดรายการที่ต้องการแล้วเลือก \"ดูเป็นกลุ่ม\" เพื่อเลือกว่าจะให้ทุกคนดูอะไร.';

  @override
  String get watchPartyWaitingForHost => 'กำลังรอโฮสต์เลือกรายการ.';

  @override
  String get watchPartyShareCode =>
      'คนอื่นเข้าร่วมได้ด้วยรหัสนี้จากหน้า Watch Party ของตัวเอง.';

  @override
  String get watchPartyReconnecting => 'กำลังเชื่อมต่อใหม่...';

  @override
  String get watchPartyOffline => 'ออฟไลน์';

  @override
  String get watchPartyStartForEveryone => 'เริ่มให้ทุกคน';

  @override
  String watchPartyResumeAt(String time) {
    return 'เล่นต่อที่ $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'เริ่มตั้งแต่ต้น';

  @override
  String watchPartyResumeWhere(String name) {
    return 'จุดที่ $name ดูค้างไว้ ซึ่งเป็นจุดแรกสุดที่ทุกคนในนี้ดูถึง.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'จุดแรกสุดที่สมาชิกในปาร์ตี้นี้ดูไปถึง.';

  @override
  String get watchPartyResumeYours =>
      'ต่อจากที่ดูค้างไว้ ทุกคนจะเริ่มจากจุดนั้น.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count คนที่ยังไม่ได้เริ่มดู',
      one: 'มี 1 คนที่ยังไม่ได้เริ่มดู',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'กลับไปที่ล็อบบี้';

  @override
  String get watchPartyGuestsCanPause => 'ผู้เข้าร่วมเล่นและหยุดชั่วคราวได้';

  @override
  String get watchPartyEnd => 'ปิดห้องสำหรับทุกคน';

  @override
  String get watchPartyEnded => 'Watch Party สิ้นสุดแล้ว.';

  @override
  String get watchPartyStaged => 'เลือกสำหรับ Watch Party แล้ว';

  @override
  String watchPartyUpNext(String title) {
    return 'รายการถัดไป: $title';
  }

  @override
  String get watchParties => 'SyncPlay เปิดใช้งานแล้ว';

  @override
  String get watchPartyStartWith => 'เริ่มปาร์ตี้ด้วย';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'แชท, รีแอ็กชัน และการโหวต ทำงานบน Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'ฟีเจอร์ของ Jellyfin เอง เพื่อนที่ใช้แอป Jellyfin อื่น ๆ เข้าร่วมได้.';

  @override
  String get watchPartyServiceNote =>
      'คุณเข้าร่วมห้องได้ทั้งสองแบบ การตั้งค่านี้เลือกเฉพาะแบบที่คุณสร้างเท่านั้น.';

  @override
  String get watchPartyDuringParty => 'ระหว่างปาร์ตี้';

  @override
  String get watchPartyChatOverlay => 'แสดงแชตทับวิดีโอ';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'ข้อความใหม่จะแสดงอยู่ไม่กี่วินาที';

  @override
  String get watchPartyAlerts => 'แจ้งเตือนปาร์ตี้';

  @override
  String get watchPartyAlertsSubtitle =>
      'แจ้งเตือนเมื่อมีคนบนเซิร์ฟเวอร์นี้เริ่มปาร์ตี้';

  @override
  String get watchPartyJoinWithCode => 'เข้าร่วมด้วยรหัส';

  @override
  String get watchPartyOnThisServer => 'บนเซิร์ฟเวอร์นี้';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count ห้องบนเซิร์ฟเวอร์นี้';
  }

  @override
  String get watchPartyRoomsHint =>
      'คุณต้องมีสิทธิ์เข้าถึงรายการนี้จึงจะเข้าร่วมได้ ห้องจะปิดเมื่อคนสุดท้ายออก.';

  @override
  String get watchPartyRoomsEmpty =>
      'ปาร์ตี้ที่คุณเข้าร่วมดูได้จะแสดงที่นี่ มีรหัสเชิญแล้วใช่ไหม? เลือกเข้าร่วมด้วยรหัส.';

  @override
  String get watchPartyPasteHint =>
      'วางลิงก์คำเชิญที่นี่ก็ได้เช่นกัน บนโทรศัพท์ ลิงก์จะเปิด Moonfin เข้าสู่ปาร์ตี้ทันที.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังดู $count คน',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'ปาร์ตี้ของ $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'ทุกคนควบคุมได้';

  @override
  String get watchPartyVotingNow => 'กำลังโหวตว่าจะดูอะไร';

  @override
  String get watchPartyNeedsMoonbase =>
      'ปาร์ตี้รับชมต้องใช้ Moonbase บนเซิร์ฟเวอร์นี้';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'ขอให้ผู้ดูแลเซิร์ฟเวอร์ติดตั้งปลั๊กอิน Moonbase ส่วนบน Jellyfin ยังใช้ SyncPlay ได้แม้ไม่มีปลั๊กอินนี้.';

  @override
  String get watchPartyWrongPin => 'รหัส PIN ไม่ถูกต้อง ลองอีกครั้ง.';

  @override
  String get watchPartyTooManyTries => 'ลองหลายครั้งเกินไป รอ 1 นาที.';

  @override
  String get watchPartyFull => 'ปาร์ตี้นี้เต็มแล้ว.';

  @override
  String get watchPartyNoSuchCode => 'ไม่พบห้องที่ใช้รหัสนี้.';

  @override
  String get watchPartyNoAccess =>
      'คุณไม่มีสิทธิ์เข้าถึงรายการที่พวกเขากำลังดู.';

  @override
  String get watchPartyRemoved => 'ผู้จัดนำคุณออกจากปาร์ตี้แล้ว.';

  @override
  String get watchPartyYours => 'ปาร์ตี้รับชมของคุณ';

  @override
  String get watchPartyInviteHint =>
      'วางในแชทใดก็ได้ ลิงก์จะเปิดหน้าเว็บของเซิร์ฟเวอร์นี้พร้อมปุ่ม \"เปิดใน Moonfin\".';

  @override
  String get watchPartySendInvite => 'ส่งคำเชิญ';

  @override
  String get watchPartyScanInvite =>
      'สแกนด้วยโทรศัพท์เพื่อรับลิงก์คำเชิญแล้วส่งต่อจากเครื่อง หรือแชร์รหัสห้องได้เลย.';

  @override
  String get watchPartyStartsTogether =>
      'การเล่นจะรอให้เครื่องเล่นของทุกคนพร้อม สูงสุด 10 วินาที แล้วจะนับถอยหลัง 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'ซิงก์ตรงกัน';

  @override
  String get watchPartyStatusCatchingUp => 'กำลังตามให้ทัน';

  @override
  String get watchPartyStatusBuffering => 'กำลังบัฟเฟอร์';

  @override
  String get watchPartyStatusNotWatching => 'ไม่ได้ดูอยู่';

  @override
  String get watchPartyStatusReady => 'พร้อมแล้ว';

  @override
  String get watchPartyStatusJoining => 'กำลังเข้าร่วม';

  @override
  String get watchPartyHost => 'โฮสต์';

  @override
  String watchPartyWaitingFor(String name) {
    return 'กำลังรอเครื่องเล่นของ $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังรอสมาชิก $count คน',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'จะเริ่มเลยในอีก $seconds วินาที';
  }

  @override
  String get watchPartyStartingTogether => 'กำลังเริ่มพร้อมกัน';

  @override
  String watchPartyToastPaused(String name) {
    return '$name หยุดชั่วคราว';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name เล่นต่อ';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name ข้ามไปที่ $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name เข้าร่วมแล้ว';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name ออกไปแล้ว';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name เปลี่ยนเป็น $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'ตอนนี้คุณเป็นโฮสต์แล้ว';

  @override
  String watchPartyToastNewHost(String name) {
    return 'ตอนนี้ $name เป็นโฮสต์แล้ว';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'ตอนนี้ทุกคนควบคุมการเล่นได้แล้ว';

  @override
  String get watchPartyToastHostControls =>
      'ขณะนี้เฉพาะโฮสต์เท่านั้นที่ควบคุมการเล่น';

  @override
  String get watchPartyOnlyHostControls =>
      'เฉพาะโฮสต์เท่านั้นที่ควบคุมการเล่นได้.';

  @override
  String get watchPartyToastReconnecting =>
      'กำลังเชื่อมต่อกับปาร์ตี้อีกครั้ง...';

  @override
  String get watchPartyToastReconnected => 'กลับเข้าปาร์ตี้แล้ว';

  @override
  String watchPartyToastEnded(String name) {
    return '$name จบปาร์ตี้แล้ว';
  }

  @override
  String get watchPartyChat => 'แชต';

  @override
  String get watchPartySendToParty => 'ส่งข้อความไปยังปาร์ตี้';

  @override
  String get watchPartyBackToClose => 'กดย้อนกลับเพื่อปิด';

  @override
  String get watchPartyType => 'พิมพ์';

  @override
  String get watchPartyReplyHaha => 'ฮ่าๆ';

  @override
  String get watchPartyReplyNoWay => 'ไม่มีทาง';

  @override
  String get watchPartyReplyPausePlease => 'ขอหยุดชั่วคราวหน่อย';

  @override
  String get watchPartyReplyBrb => 'เดี๋ยวมา';

  @override
  String get watchPartyReplyAgain => 'อีกรอบ!';

  @override
  String get watchPartyReactionLove => 'รักเลย';

  @override
  String get watchPartyReactionHaha => 'ฮ่าๆ';

  @override
  String get watchPartyReactionWow => 'ว้าว';

  @override
  String get watchPartyReactionSad => 'เศร้า';

  @override
  String get watchPartyReactionFire => 'ไฟลุก';

  @override
  String get watchPartyReactionPopcorn => 'ป๊อปคอร์น';

  @override
  String get watchPartyMakeHost => 'ตั้งเป็นโฮสต์';

  @override
  String get watchPartyEveryoneControls => 'ทุกคนควบคุมการเล่นได้';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ทุกคนสามารถเล่น หยุดชั่วคราว และข้ามได้';

  @override
  String get watchPartyRoomPin => 'รหัส PIN ห้อง';

  @override
  String get watchPartyRoomPinHint => 'ให้ใส่ PIN ก่อนเข้าร่วม';

  @override
  String get watchPartyPinDigits => 'ตัวเลข 4 ถึง 8 หลัก';

  @override
  String get watchPartyLeave => 'ออกจากปาร์ตี้';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'ออก · $name เป็นโฮสต์';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name เริ่มปาร์ตี้รับชมแล้ว';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · อยู่ในล็อบบี้ $count คน',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'อยู่อันดับแรกในปาร์ตี้รับชมบนหน้าแรก';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'คำเชิญนี้สำหรับเซิร์ฟเวอร์ที่คุณยังไม่ได้เพิ่ม ($address) เพิ่มเซิร์ฟเวอร์และเข้าสู่ระบบเพื่อเข้าร่วม.';
  }

  @override
  String get disk => 'ดิสก์';

  @override
  String get openInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get achievementBadges => 'เหรียญตราความสำเร็จ';

  @override
  String get achievementBadgesSubtitle =>
      'เหรียญตรา อันดับ และภารกิจที่ได้จากสิ่งที่คุณรับชม';

  @override
  String get achievementsBadges => 'เหรียญตรา';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked จาก $total เหรียญตรา';
  }

  @override
  String get achievementsUnlockToasts => 'แจ้งเตือนการปลดล็อก';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'แสดงการแจ้งเตือนเมื่อคุณปลดล็อกเหรียญตรา';

  @override
  String get achievementsUnlockedNotification => 'ปลดล็อกความสำเร็จแล้ว';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ปลดล็อกความสำเร็จ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count เพิ่มเติม';
  }

  @override
  String get achievementsQuests => 'ภารกิจ';

  @override
  String achievementsQuestCount(int count) {
    return 'สำเร็จแล้ว $count ภารกิจ';
  }

  @override
  String get achievementsLeaderboard => 'ตารางอันดับ';

  @override
  String get achievementsLeaderboardSubtitle =>
      'อันดับของคุณเทียบกับผู้ใช้คนอื่นบนเซิร์ฟเวอร์นี้';

  @override
  String get achievementsRecap => 'ตอนสรุป';

  @override
  String get achievementsRecapSubtitle => 'สิ่งที่คุณดูล่าสุด';

  @override
  String get achievementsLibraryCompletion => 'ความคืบหน้าการดูคลังสื่อ';

  @override
  String achievementsLibraryCount(int count) {
    return 'คลังสื่อ $count คลัง';
  }

  @override
  String achievementsScore(int score) {
    return '$score คะแนน';
  }

  @override
  String get achievementsScoreLabel => 'คะแนน';

  @override
  String get achievementsTopRank => 'ถึงอันดับสูงสุดแล้ว';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'อีก $points แต้มจะถึง $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'สถิติต่อเนื่อง $days วัน';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'สูงสุด: $days วัน';
  }

  @override
  String get achievementsShowcase => 'ตู้โชว์';

  @override
  String get achievementsUnlocked => 'ปลดล็อกแล้ว';

  @override
  String get achievementsLocked => 'ล็อกแล้ว';

  @override
  String get achievementsNothingHere => 'ยังไม่มีรายการที่นี่.';

  @override
  String get achievementsHiddenBadge => 'ความสำเร็จที่ซ่อนอยู่';

  @override
  String achievementsUnlockedOn(String date) {
    return 'ปลดล็อกเมื่อ $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points แต้ม';
  }

  @override
  String get achievementsDailyQuests => 'รายวัน';

  @override
  String get achievementsWeeklyQuests => 'รายสัปดาห์';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'สุ่มภารกิจรายวันใหม่';

  @override
  String get achievementsRerollWeekly => 'สุ่มภารกิจรายสัปดาห์ใหม่';

  @override
  String get achievementsRerollOffer => 'สลับชุดนี้เป็นชุดอื่น';

  @override
  String get achievementsRerollSpentDaily =>
      'ใช้ไปแล้ววันนี้ ใช้ได้อีกครั้งเที่ยงคืนเวลา UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'ใช้ไปแล้วสัปดาห์นี้ ใช้ได้อีกครั้งวันจันทร์เวลา UTC';

  @override
  String get achievementsRerollConfirm => 'สุ่มภารกิจเหล่านี้ใหม่?';

  @override
  String get achievementsRerollConfirmBody =>
      'คุณสุ่มเปลี่ยนใหม่ได้วันละ 1 ครั้งและสัปดาห์ละ 1 ครั้ง การดำเนินการนี้จะใช้สิทธิ์ดังกล่าว.';

  @override
  String get achievementsRerollFailed => 'ไม่สามารถสุ่มภารกิจเหล่านั้นใหม่ได้.';

  @override
  String get achievementsSuggested => 'รายการแนะนำให้ดู';

  @override
  String get achievementsNoSuggestions => 'ไม่มีคำแนะนำสำหรับเหรียญตรานี้.';

  @override
  String get achievementsProgressLabel => 'ความคืบหน้า';

  @override
  String get achievementsLoadout => 'คลังไอเทม';

  @override
  String get achievementsLoadoutSubtitle => 'คะแนนที่ใช้ได้และบูสต์ที่คุณมี';

  @override
  String get achievementsAppearance => 'รูปลักษณ์';

  @override
  String get achievementsAppearanceSubtitle =>
      'รูปโปรไฟล์และฉายาบนโปรไฟล์ของคุณ';

  @override
  String get achievementsAvatars => 'อวาตาร์';

  @override
  String get achievementsTitles => 'เรื่อง';

  @override
  String get achievementsEquipped => 'ใช้อยู่';

  @override
  String get achievementsOwned => 'เป็นเจ้าของแล้ว';

  @override
  String achievementsEarnedAt(int score) {
    return 'รับได้เมื่อคะแนนสะสมถึง $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'เซิร์ฟเวอร์นี้ไม่มีรูปโปรไฟล์หรือฉายาให้เลือกใช้.';

  @override
  String get achievementsAppearanceFailed =>
      'ไม่สามารถเปลี่ยนรูปแบบโปรไฟล์ได้.';

  @override
  String get achievementsPowerUps => 'ไอเทมเสริมพลัง';

  @override
  String get achievementsStats => 'สถิติ';

  @override
  String get achievementsStatsSubtitle => 'สถิติของคุณและสถานะของเซิร์ฟเวอร์';

  @override
  String get achievementsStatsWatched => 'ดูแล้ว';

  @override
  String get achievementsStatsBests => 'สถิติสูงสุด';

  @override
  String get achievementsStatsHabits => 'พฤติกรรมการดู';

  @override
  String get achievementsStatsVariety => 'ความหลากหลาย';

  @override
  String get achievementsStatsServer => 'เซิร์ฟเวอร์นี้';

  @override
  String get achievementsStatsClock => 'ช่วงเวลาที่คุณดู';

  @override
  String get achievementsStatItems => 'รายการที่ดูแล้ว';

  @override
  String get achievementsStatMovies => 'ภาพยนตร์ที่ดู';

  @override
  String get achievementsStatSeries => 'ซีรีส์ที่ดูจบแล้ว';

  @override
  String get achievementsStatHours => 'ชั่วโมงที่ดูแล้ว';

  @override
  String get achievementsStatDays => 'วันที่ดู';

  @override
  String get achievementsStatRewatches => 'จำนวนการดูซ้ำ';

  @override
  String get achievementsStatBestWatchStreak => 'สถิติการดูต่อเนื่องสูงสุด';

  @override
  String get achievementsStatBestLoginStreak =>
      'สถิติเข้าสู่ระบบต่อเนื่องสูงสุด';

  @override
  String get achievementsStatMostEpisodes => 'จำนวนตอนสูงสุดใน 1 วัน';

  @override
  String get achievementsStatMostMovies => 'จำนวนภาพยนตร์สูงสุดใน 1 วัน';

  @override
  String get achievementsStatLongestItem => 'รายการเดี่ยวที่ยาวที่สุด';

  @override
  String get achievementsStatBestCombo => 'คอมโบสูงสุด';

  @override
  String get achievementsStatLateNight => 'จำนวนครั้งที่ดูช่วงดึก';

  @override
  String get achievementsStatEarlyMorning => 'การดูช่วงเช้ามืด';

  @override
  String get achievementsStatWeekend => 'การรับชมช่วงสุดสัปดาห์';

  @override
  String get achievementsStatDaysSignedIn => 'วันที่เข้าสู่ระบบ';

  @override
  String get achievementsStatLibraries => 'คลังสื่อที่เข้าชมแล้ว';

  @override
  String get achievementsStatGenres => 'ประเภทที่ดูแล้ว';

  @override
  String get achievementsStatDecades => 'ทศวรรษที่ดู';

  @override
  String get achievementsStatCountries => 'ประเทศที่ดู';

  @override
  String get achievementsStatLanguages => 'ภาษาที่ดูแล้ว';

  @override
  String get achievementsStatUsers => 'ผู้ใช้';

  @override
  String get achievementsStatBadgesUnlocked => 'เหรียญตราที่ปลดล็อก';

  @override
  String get achievementsStatScoreEarned => 'คะแนนที่ได้รับ';

  @override
  String get achievementsStatCommonBadge => 'เหรียญตราที่คนได้รับมากที่สุด';

  @override
  String get achievementsActivity => 'กิจกรรม';

  @override
  String get achievementsActivitySubtitle =>
      'สิ่งที่ปลดล็อกล่าสุดบนเซิร์ฟเวอร์';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user ปลดล็อก $badge แล้ว';
  }

  @override
  String get achievementsShop => 'ร้านค้า';

  @override
  String get achievementsShopSubtitle => 'ใช้คะแนนแลกตัวช่วยเพิ่มเติม';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'ยังไม่มีสินค้าวางจำหน่ายในขณะนี้.';

  @override
  String get achievementsBuyConfirm => 'ซื้อรายการนี้?';

  @override
  String get achievementsBuyConfirmBody =>
      'คะแนนจะถูกหักจากคลังคะแนนของคุณทันที.';

  @override
  String get achievementsBuyFailed => 'ไม่สามารถซื้อรายการนั้นได้.';

  @override
  String get achievementsScoreBank => 'คลังคะแนน';

  @override
  String get achievementsBoost => 'บูสต์ XP';

  @override
  String get achievementsBoostBody =>
      'คูณคะแนนเป็น 2 เท่า นาน 1 ชั่วโมง หากใช้ซ้ำจะเริ่มนับเวลาใหม่.';

  @override
  String get achievementsDoubleCredit => 'นับสองเท่า';

  @override
  String get achievementsDoubleCreditBody =>
      'รายการถัดไปที่คุณดูจบจะนับเป็น 2 เท่าสำหรับเหรียญตรา.';

  @override
  String get achievementsStreakFreeze => 'แช่แข็งสถิติต่อเนื่อง';

  @override
  String get achievementsStreakFreezeBody =>
      'ช่วยรักษาสถิติต่อเนื่องเมื่อพลาดไป 1 วัน เก็บไว้ได้เพียง 1 ชิ้น.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีอยู่ $count ชิ้น',
      one: 'มีอยู่ 1 ชิ้น',
      zero: 'ยังไม่มี',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'กำลังทำงานอยู่';

  @override
  String get achievementsUsePowerUp => 'ใช้พาวเวอร์อัปนี้?';

  @override
  String get achievementsUsePowerUpBody => 'จะถูกใช้ทันทีเมื่อคุณยืนยัน.';

  @override
  String get achievementsPowerUpFailed => 'ไม่สามารถใช้ไอเทมเสริมพลังนั้นได้.';

  @override
  String get achievementsHours => 'ชั่วโมง';

  @override
  String get achievementsStreak => 'สถิติต่อเนื่อง';

  @override
  String get achievementsPeriodWeek => 'สัปดาห์';

  @override
  String get achievementsPeriodMonth => 'เดือน';

  @override
  String get achievementsPeriodYear => 'ปี';

  @override
  String achievementsDaysWatched(int count) {
    return 'ดูแล้ว $count วัน';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'ได้รับเหรียญตรา $count เหรียญ';
  }

  @override
  String get achievementsTopDirectors => 'ผู้กำกับที่ดูมากที่สุด';

  @override
  String get achievementsTopActors => 'นักแสดงที่ดูมากที่สุด';

  @override
  String get achievementsLoadFailed => 'ไม่สามารถโหลดความสำเร็จของคุณได้.';

  @override
  String get friends => 'เพื่อน';

  @override
  String get friendsSubtitle =>
      'ดูว่าใครออนไลน์อยู่และแชตกับคนบนเซิร์ฟเวอร์นี้';

  @override
  String get friendsShowButton => 'แสดงปุ่มเพื่อน';

  @override
  String get friendsShowButtonSubtitle =>
      'เพื่อนและแชตจากปลั๊กอิน Achievement Badges';

  @override
  String get friendsMessages => 'ข้อความ';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยังไม่ได้อ่าน $count ข้อความ',
      one: 'ยังไม่ได้อ่าน 1 ข้อความ',
      zero: 'ไม่มีข้อความที่ยังไม่ได้อ่าน',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'คำขอเป็นเพื่อน';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รอการตอบรับ $count คำขอ',
      one: 'รอการตอบรับ 1 คำขอ',
      zero: 'ไม่มีคำขอที่รออยู่',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'เพิ่มเพื่อน';

  @override
  String get friendsAddSubtitle => 'ค้นหาบุคคลบนเซิร์ฟเวอร์นี้';

  @override
  String get friendsPrivacy => 'ความเป็นส่วนตัว';

  @override
  String get friendsPrivacySubtitle => 'สิ่งที่เพื่อนของคุณมองเห็นได้';

  @override
  String get friendsOnline => 'ออนไลน์';

  @override
  String get friendsOffline => 'ออฟไลน์';

  @override
  String get friendsNone =>
      'ยังไม่มีเพื่อน เพิ่มเพื่อนจากเซิร์ฟเวอร์นี้เพื่อแสดงที่นี่.';

  @override
  String friendsWatching(String title) {
    return 'กำลังดู $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'ดูล่าสุด $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'ออนไลน์ล่าสุด $time';
  }

  @override
  String get friendsLoadFailed =>
      'ไม่สามารถโหลดหน้านี้ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง.';

  @override
  String get friendsActionFailed =>
      'ดำเนินการไม่สำเร็จ ลองอีกครั้งในอีกสักครู่.';

  @override
  String get friendsIncoming => 'รอการตอบรับจากคุณ';

  @override
  String get friendsOutgoing => 'คำขอที่คุณส่ง';

  @override
  String get friendsNoRequests => 'ไม่มีคำขอเป็นเพื่อน.';

  @override
  String get friendsAccept => 'ยอมรับ';

  @override
  String get friendsDecline => 'ปฏิเสธ';

  @override
  String get friendsCancelRequest => 'ยกเลิกคำขอ';

  @override
  String friendsRequestFrom(String name) {
    return '$name ต้องการเป็นเพื่อนกับคุณ';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'ยกเลิกคำขอเป็นเพื่อนที่ส่งถึง $name หรือไม่?';
  }

  @override
  String get friendsSearchHint => 'ค้นหาบุคคล';

  @override
  String get friendsNoMatches => 'ไม่พบบุคคลที่ตรงกับชื่อนั้น.';

  @override
  String friendsRequestSent(String name) {
    return 'ส่งคำขอไปยัง $name แล้ว';
  }

  @override
  String get friendsSendRequest => 'เพิ่มเป็นเพื่อน';

  @override
  String get friendsSendMessage => 'ส่งข้อความ';

  @override
  String friendsOpenItem(String title) {
    return 'เปิด $title';
  }

  @override
  String get friendsRemove => 'ลบเพื่อน';

  @override
  String friendsRemoveBody(String name) {
    return 'ลบ $name ออกจากรายชื่อเพื่อน? คุณสามารถเพิ่มกลับมาได้ภายหลัง.';
  }

  @override
  String get friendsBlock => 'บล็อก';

  @override
  String get friendsUnblock => 'เลิกบล็อก';

  @override
  String friendsBlockBody(String name) {
    return 'บล็อก $name? ทั้งสองฝ่ายจะส่งข้อความส่วนตัวถึงกันไม่ได้ แต่แชตกลุ่มที่อยู่ร่วมกันจะยังคงใช้งานได้.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'เลิกบล็อก $name?';
  }

  @override
  String get friendsBlocked => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String friendsProfileHidden(String name) {
    return '$name ตั้งค่าโปรไฟล์เป็นส่วนตัว.';
  }

  @override
  String get friendsAppearOffline => 'แสดงสถานะออฟไลน์';

  @override
  String get friendsAppearOfflineSubtitle =>
      'เพื่อนจะเห็นสถานะของคุณเป็นออฟไลน์เสมอ';

  @override
  String get friendsHideNowPlaying => 'ซ่อนสิ่งที่กำลังดู';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'เพื่อนยังคงเห็นว่าคุณออนไลน์อยู่ แต่ไม่เห็นว่ากำลังเล่นอะไร';

  @override
  String get friendsHideLastWatched => 'ซ่อนรายการที่ดูล่าสุด';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'เพื่อนจะไม่เห็นสิ่งที่คุณดูล่าสุดขณะออฟไลน์';

  @override
  String get friendsMessageNotifications => 'แจ้งเตือนข้อความ';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'แสดงแบนเนอร์เมื่อเพื่อนส่งข้อความหาคุณ';

  @override
  String get friendsMuteDuringPlayback => 'ปิดแจ้งเตือนขณะเล่น';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'ไม่แสดงแบนเนอร์ข้อความขณะเล่นวิดีโอหรือเกม';

  @override
  String get friendsSaveFailed => 'ไม่สามารถบันทึกการตั้งค่าของคุณได้.';

  @override
  String get chatNew => 'ข้อความใหม่';

  @override
  String get chatNewSubtitle => 'เริ่มแชตกับเพื่อน';

  @override
  String get chatNewGroup => 'กลุ่มใหม่';

  @override
  String get chatNewGroupSubtitle => 'แชตกับเพื่อนหลายคนพร้อมกัน';

  @override
  String get chatNone => 'ยังไม่มีข้อความ.';

  @override
  String get chatYou => 'คุณ';

  @override
  String chatYouSaid(String text) {
    return 'คุณ: $text';
  }

  @override
  String get chatPhoto => 'รูปภาพ';

  @override
  String get chatEmoji => 'อีโมจิ';

  @override
  String get chatEmojiSearch => 'ค้นหาอีโมจิ';

  @override
  String get chatNoRecentEmoji => 'ไม่มีอีโมจิที่ใช้ล่าสุด';

  @override
  String get chatViewPhoto => 'ดูรูปภาพ';

  @override
  String get chatHint => 'เขียนข้อความ';

  @override
  String get chatAttach => 'ส่งรูปภาพ';

  @override
  String get chatEdited => 'แก้ไขแล้ว';

  @override
  String get chatSeen => 'อ่านแล้ว';

  @override
  String get chatSent => 'ส่งแล้ว';

  @override
  String get chatEditing => 'กำลังแก้ไขข้อความ';

  @override
  String get chatMessageOptions => 'ตัวเลือกข้อความ';

  @override
  String get chatDeleteBody => 'ลบข้อความนี้สำหรับทุกคนหรือไม่?';

  @override
  String get chatClear => 'ล้างบทสนทนา';

  @override
  String get chatClearBody => 'ลบข้อความทั้งหมดในแชทนี้สำหรับทุกคนหรือไม่?';

  @override
  String get chatGroupInfo => 'ข้อมูลกลุ่ม';

  @override
  String get chatGroupName => 'ชื่อกลุ่ม';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สมาชิก $count คน',
      one: 'สมาชิก 1 คน',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'เจ้าของ';

  @override
  String get chatAdmin => 'ผู้ดูแลระบบ';

  @override
  String get chatMakeAdmin => 'ตั้งเป็นผู้ดูแล';

  @override
  String get chatRemoveAdmin => 'ถอดสิทธิ์ผู้ดูแล';

  @override
  String get chatRemoveMember => 'นำออกจากกลุ่ม';

  @override
  String get chatAddMember => 'เพิ่มบุคคล';

  @override
  String get chatNobodyToAdd => 'ไม่มีเพื่อนเหลือให้เพิ่มแล้ว.';

  @override
  String get chatLeave => 'ออกจากกลุ่ม';

  @override
  String get chatLeaveBody =>
      'ออกจากกลุ่มนี้ใช่ไหม? หากต้องการเข้าร่วมอีกครั้ง จะต้องมีคนเพิ่มคุณกลับเข้ามา.';

  @override
  String get chatCreate => 'สร้างกลุ่ม';

  @override
  String get chatPickMembers => 'เลือกเพื่อนอย่างน้อย 2 คน';

  @override
  String chatNewMessageFrom(String name) {
    return 'ข้อความใหม่จาก $name';
  }

  @override
  String get chatImageTooLarge => 'รูปภาพนี้มีขนาดเกิน 8 MB.';

  @override
  String get chatImageUnsupported =>
      'ส่งได้เฉพาะรูปภาพ PNG, JPEG, GIF และ WebP เท่านั้น.';

  @override
  String get embeddedBrowserNotAvailable =>
      'เบราว์เซอร์แบบฝังไม่พร้อมใช้งานบนแพลตฟอร์มนี้';

  @override
  String get adminRestartServerConfirmation =>
      'คุณแน่ใจหรือไม่ว่าต้องการรีสตาร์ทเซิร์ฟเวอร์';

  @override
  String get adminShutdownServerConfirmation =>
      'คุณแน่ใจหรือไม่ว่าต้องการปิดเซิร์ฟเวอร์? คุณจะต้องรีสตาร์ทด้วยตนเอง';

  @override
  String get internal => 'ภายใน';

  @override
  String get idle => 'ไม่ได้ใช้งาน';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ไม่พบผู้ใช้';

  @override
  String get adminNoUsersMatchSearch => 'ไม่มีผู้ใช้ที่ตรงกับการค้นหาของคุณ';

  @override
  String get adminNoDevicesFound => 'ไม่พบอุปกรณ์';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'ไม่มีอุปกรณ์ที่ตรงกับตัวกรองปัจจุบัน';

  @override
  String get remoteAccess => 'การเข้าถึงระยะไกล';

  @override
  String get localOnly => 'เฉพาะท้องถิ่นเท่านั้น';

  @override
  String get adminMediaAnalyticsLoadFailed => 'โหลดการวิเคราะห์สื่อไม่สำเร็จ';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'รวมการวิเคราะห์ในไลบรารีสื่อทั้งหมด';

  @override
  String get analyticsTopArtists => 'ศิลปินยอดนิยม';

  @override
  String get analyticsTopAuthors => 'ผู้เขียนยอดนิยม';

  @override
  String get analyticsTopContributors => 'ผู้ร่วมให้ข้อมูลดีเด่น';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คลังสื่อ',
      one: '1 คลังสื่อ',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'ยังไม่มีผลรวมสื่อที่จัดทำดัชนีสำหรับการเลือกนี้';

  @override
  String get analyticsLibraryDetails => 'รายละเอียดห้องสมุด';

  @override
  String get analyticsLibraryBreakdown => 'รายละเอียดห้องสมุด';

  @override
  String get analyticsNoLibrariesAvailable => 'ไม่มีห้องสมุดให้บริการ';

  @override
  String get analyticsLibraryShare => 'สัดส่วนรายการตามคลังสื่อ';

  @override
  String get analyticsTopRating => 'เรตอายุที่พบบ่อยที่สุด';

  @override
  String get analyticsTypicalRuntime => 'ความยาวโดยทั่วไป';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ของรายการ';
  }

  @override
  String get adminServerAdministrationTitle => 'การบริหารเซิร์ฟเวอร์';

  @override
  String get adminServerPathData => 'ข้อมูล';

  @override
  String get adminServerPathImageCache => 'แคชรูปภาพ';

  @override
  String get adminServerPathCache => 'แคช';

  @override
  String get adminServerPathLogs => 'บันทึก';

  @override
  String get adminServerPathMetadata => 'ข้อมูลเมตา';

  @override
  String get adminServerPathTranscode => 'แปลงรหัส';

  @override
  String get adminServerPathWeb => 'เว็บ';

  @override
  String get adminNoServerPathsReturned =>
      'ไม่มีเส้นทางเซิร์ฟเวอร์ที่ส่งคืนโดยเซิร์ฟเวอร์นี้';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ใช้แล้ว';
  }

  @override
  String get userActivity => 'กิจกรรมของผู้ใช้';

  @override
  String get systemEvents => 'เหตุการณ์ของระบบ';

  @override
  String get needsAttention => 'ต้องการความสนใจ';

  @override
  String get homeVideos => 'โฮมวิดีโอ';

  @override
  String get mixedContent => 'เนื้อหาผสม';

  @override
  String get homeVideosAndPhotos => 'หน้าแรก วิดีโอและภาพถ่าย';

  @override
  String get mixedMoviesAndShows => 'ภาพยนตร์และรายการผสม';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'ไม่พบการบันทึก';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'ไม่พบหน้ารูปภาพภายใน .$extension ไฟล์เก็บถาวร';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'ตัวเรนเดอร์แบบฝังล้มเหลว ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'ตัวเรนเดอร์ EPUB ล้มเหลว ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ไฟล์ในเครื่องหายไปสำหรับผู้อ่าน: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status ขณะเปิดข้อมูลหนังสือจาก $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'ไม่มีจุดสิ้นสุดของหนังสือที่สามารถอ่านได้';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'รูปแบบไฟล์เก็บถาวรการ์ตูนที่ไม่รองรับ: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'ปลั๊กอินการแยก CBR ไม่พร้อมใช้งานบนแพลตฟอร์มนี้';

  @override
  String get failedToExtractCbrArchive => 'ไม่สามารถแยกไฟล์เก็บถาวร .cbr';

  @override
  String get cb7ExtractionUnavailable =>
      'การแยก CB7 ไม่พร้อมใช้งานบนแพลตฟอร์มนี้';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'ปลั๊กอินการแยก CB7 ไม่พร้อมใช้งานบนแพลตฟอร์มนี้';

  @override
  String get autoHdrSwitching => 'การสลับ HDR อัตโนมัติ';

  @override
  String get autoHdrSwitchingDescription =>
      'เปิดใช้งาน HDR โดยอัตโนมัติสำหรับการเล่นวิดีโอ HDR และคืนค่าโหมดการแสดงผลเมื่อออก';

  @override
  String get whenFullscreen => 'เมื่อเปิดเต็มจอ';

  @override
  String get changeArtwork => 'เปลี่ยนภาพปก';

  @override
  String get missing => 'ไม่มี';

  @override
  String get clearAllArtworkButton => 'ล้างภาพปกทั้งหมดหรือไม่?';

  @override
  String get clearAllArtworkWarning =>
      'คุณแน่ใจหรือไม่ว่าต้องการล้างภาพปกที่ดาวน์โหลดไว้ทั้งหมด?';

  @override
  String get confirmClear => 'ยืนยันการล้าง';

  @override
  String confirmClearMessage(String itemType) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการล้าง$itemTypeนี้?';
  }

  @override
  String get uploadButton => 'อัปโหลดหรือไม่?';

  @override
  String get resolutionLabel => 'ความละเอียด: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'แสดงเฉพาะภาพปกที่ตรงกับภาษาอินเทอร์เฟซ';

  @override
  String get confirmClearAll => 'ยืนยันการล้างทั้งหมด';

  @override
  String get imageUploadSuccess => 'อัปโหลดรูปภาพสำเร็จ!';

  @override
  String imageUploadFailed(String error) {
    return 'อัปโหลดรูปภาพไม่สำเร็จ: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ตั้งค่ารูปภาพไม่สำเร็จ: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ลบรูปภาพไม่สำเร็จ: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'ล้างภาพปกทั้งหมดไม่สำเร็จ: $error';
  }

  @override
  String get yes => 'ใช่';

  @override
  String get posterCategory => 'โปสเตอร์';

  @override
  String get backdropsCategory => 'ภาพพื้นหลัง';

  @override
  String get bannerCategory => 'แบนเนอร์';

  @override
  String get logoCategory => 'โลโก้';

  @override
  String get thumbnailCategory => 'ภาพขนาดย่อ';

  @override
  String get artCategory => 'ภาพประกอบ';

  @override
  String get discArtCategory => 'ภาพหน้าแผ่น';

  @override
  String get screenshotCategory => 'ภาพหน้าจอ';

  @override
  String get boxCoverCategory => 'ปกกล่อง';

  @override
  String get boxRearCoverCategory => 'ปกหลังกล่อง';

  @override
  String get menuArtCategory => 'ภาพเมนู';

  @override
  String get confirmItemPoster => 'โปสเตอร์';

  @override
  String get confirmItemBackdrop => 'ภาพพื้นหลัง';

  @override
  String get confirmItemBanner => 'แบนเนอร์';

  @override
  String get confirmItemLogo => 'โลโก้';

  @override
  String get confirmItemThumbnail => 'ภาพขนาดย่อ';

  @override
  String get confirmItemArt => 'ภาพประกอบ';

  @override
  String get confirmItemDiscArt => 'ภาพหน้าแผ่น';

  @override
  String get confirmItemScreenshot => 'ภาพหน้าจอ';

  @override
  String get confirmItemBoxCover => 'ปกกล่อง';

  @override
  String get confirmItemBoxRearCover => 'ปกหลังกล่อง';

  @override
  String get confirmItemMenuArt => 'ภาพเมนู';

  @override
  String get resolutionAll => 'ทั้งหมด';

  @override
  String get resolutionHigh => 'สูง (1080p+)';

  @override
  String get resolutionMedium => 'ปานกลาง (720p)';

  @override
  String get resolutionLow => 'ต่ำ (<720p)';

  @override
  String get sources => 'แหล่งที่มา';

  @override
  String get audiobookChapters => 'บท';

  @override
  String get audiobookBookmarks => 'ที่คั่นหนังสือ';

  @override
  String get audiobookNotes => 'บันทึก';

  @override
  String get audiobookQueue => 'คิว';

  @override
  String get audiobookTimeline => 'ไทม์ไลน์';

  @override
  String get audiobookTimelineEmpty => 'ไทม์ไลน์ว่างเปล่า';

  @override
  String get audiobookFocusedTimeline => 'ไทม์ไลน์เฉพาะจุด';

  @override
  String get audiobookFullTimeline => 'ไทม์ไลน์ทั้งหมด';

  @override
  String get audiobookExportBookmarks => 'ส่งออกที่คั่นหนังสือ';

  @override
  String get audiobookExportNotes => 'ส่งออกบันทึก';

  @override
  String get audiobookExportAll => 'ส่งออกทั้งหมด';

  @override
  String audiobookExportSuccess(String path) {
    return 'ส่งออกไปยัง $path แล้ว';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'ส่งออกไม่สำเร็จ: $error';
  }

  @override
  String get audiobookLyrics => 'เนื้อเพลง';

  @override
  String get audiobookAddBookmark => 'เพิ่มที่คั่นหนังสือ';

  @override
  String get audiobookAddNote => 'เพิ่มบันทึก';

  @override
  String get audiobookEditNote => 'แก้ไขบันทึก';

  @override
  String get audiobookNoteHint => 'เขียนบันทึกสำหรับช่วงนี้';

  @override
  String get audiobookSleepTimer => 'ตั้งเวลาปิด';

  @override
  String get audiobookSleepOff => 'ปิด';

  @override
  String get audiobookSleepEndOfChapter => 'จบบท';

  @override
  String get audiobookSleepCustom => 'กำหนดเอง';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'เหลือ $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'ความเร็วในการเล่น';

  @override
  String get audiobookRemainingTime => 'เวลาที่เหลือ';

  @override
  String get audiobookElapsedTime => 'เวลาที่ผ่านไป';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'ถอยหลัง $seconds วิ';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'เดินหน้า $seconds วิ';
  }

  @override
  String get audiobookPreviousChapter => 'บทก่อนหน้า';

  @override
  String get audiobookNextChapter => 'บทถัดไป';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'บทที่ $current จาก $total';
  }

  @override
  String get audiobookNoChapters => 'ไม่มีบท';

  @override
  String get audiobookNoBookmarks => 'ยังไม่มีที่คั่นหนังสือ';

  @override
  String get audiobookNoNotes => 'ยังไม่มีบันทึก';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'เพิ่มที่คั่นหนังสือที่ $position แล้ว';
  }

  @override
  String get audiobookSpeedReset => 'รีเซ็ตเป็น 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'บันทึก';

  @override
  String get audiobookCancel => 'ยกเลิก';

  @override
  String get audiobookDelete => 'ลบ';

  @override
  String get subtitlePreferencesDescription =>
      'เปลี่ยนโหมดคำบรรยาย ภาษาเริ่มต้น รูปลักษณ์ และตัวเลือกการเรนเดอร์';

  @override
  String get subtitleRendering => 'การเรนเดอร์คำบรรยาย';

  @override
  String get displayOptions => 'ตัวเลือกการแสดงผล';

  @override
  String get releaseDateAscending => 'วันที่ออกฉาย (เก่าไปใหม่)';

  @override
  String get releaseDateDescending => 'วันที่ออกฉาย (ใหม่ไปเก่า)';

  @override
  String get groupContributions => 'จัดกลุ่มผลงาน';

  @override
  String get groupMultipleRoles => 'จัดกลุ่มบทบาทหลายบทบาท';

  @override
  String get libraryWriteAccessWarningTitle =>
      'คำเตือนสิทธิ์การเขียนในคลังสื่อ';

  @override
  String get libraryWriteAccessHowToFix => 'วิธีแก้ไข:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. ให้สิทธิ์การเขียนแก่ผู้ใช้ของบริการ Jellyfin (เช่น jellyfin หรือ PUID/PGID ของ Docker) สำหรับโฟลเดอร์คลังสื่อของคุณบนเซิร์ฟเวอร์\n\n2. หรือไปที่แดชบอร์ด Jellyfin -> คลังสื่อ แก้ไขคลังสื่อนี้ แล้วปิด \'Save artwork into media folders\' เพื่อจัดเก็บภาพปกไว้ในฐานข้อมูลภายในของ Jellyfin';

  @override
  String get dismiss => 'ปิด';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'คลังสื่อ \"$libraryName\" ของคุณถูกตั้งค่าให้บันทึกภาพปกลงในโฟลเดอร์สื่อโดยตรง (เปิด \'Save artwork into media folders\' ไว้) แต่ Jellyfin ได้ทดสอบสิทธิ์การเขียนแล้วและไม่มีสิทธิ์เขียนไฟล์ลงในไดเรกทอรีนี้:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'ดูเหมือนว่า Jellyfin จะอัปเดตภาพปกไม่สำเร็จ คลังสื่อของคุณถูกตั้งค่าให้บันทึกภาพปกลงในโฟลเดอร์สื่อโดยตรง (เปิด \'Save artwork into media folders\' ไว้) ข้อผิดพลาดนี้มักเกิดขึ้นเมื่อโปรเซสของเซิร์ฟเวอร์ Jellyfin ไม่มีสิทธิ์เขียนไฟล์ลงในไดเรกทอรีสื่อของคุณ';

  @override
  String get replay => 'เล่นอีกครั้ง';

  @override
  String get fileInformation => 'ข้อมูลไฟล์';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'ขนาด: $size  •  รูปแบบ: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'วันที่เพิ่ม: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'แสดงแทร็กเสียงทั้งหมด ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'แสดงแทร็กคำบรรยายทั้งหมด ($count)';
  }

  @override
  String get checkingDirectPlay => 'กำลังตรวจสอบความสามารถในการเล่นโดยตรง...';

  @override
  String get directPlayCapabilityLabel => 'ความสามารถในการเล่นโดยตรง: ';

  @override
  String get forced => 'บังคับ';

  @override
  String get transcodeContainerNotSupported =>
      'โปรแกรมเล่นไม่รองรับรูปแบบคอนเทนเนอร์นี้';

  @override
  String get transcodeVideoCodecNotSupported =>
      'ไม่รองรับตัวแปลงสัญญาณวิดีโอนี้';

  @override
  String get transcodeAudioCodecNotSupported =>
      'ไม่รองรับตัวแปลงสัญญาณเสียงนี้';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'ไม่รองรับรูปแบบคำบรรยายนี้ (ต้องฝังลงในภาพ)';

  @override
  String get transcodeAudioProfileNotSupported => 'ไม่รองรับโปรไฟล์เสียงนี้';

  @override
  String get transcodeVideoProfileNotSupported => 'ไม่รองรับโปรไฟล์วิดีโอนี้';

  @override
  String get transcodeVideoLevelNotSupported => 'ไม่รองรับระดับวิดีโอนี้';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'อุปกรณ์นี้ไม่รองรับความละเอียดวิดีโอนี้';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'ไม่รองรับความลึกบิตของวิดีโอนี้';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'ไม่รองรับอัตราเฟรมของวิดีโอนี้';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'บิตเรตของไฟล์เกินขีดจำกัดการสตรีมของโปรแกรมเล่น';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'บิตเรตวิดีโอเกินขีดจำกัดการสตรีม';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'บิตเรตเสียงเกินขีดจำกัดการสตรีม';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ไม่รองรับจำนวนช่องสัญญาณเสียงนี้';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ไม่รองรับโคเดกเสียง ($codec) โดยตรง.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'เคล็ดลับ: หากเครื่องรับเสียงหรือซาวด์บาร์ของคุณรองรับ $codec ให้เปิดการส่งผ่านสัญญาณเสียงโดยตรงในการตั้งค่าเสียง.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'จำนวนช่องสัญญาณเสียง (${channels}ch) เกินขีดจำกัดของเครื่องเล่น.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'เคล็ดลับ: ปรับ \'ช่องสัญญาณเสียงสูงสุด\' หรือการดาวน์มิกซ์หลายช่องเสียงในการตั้งค่าเสียง.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'คำบรรยาย ASS/SSA ต้องแปลงรหัสเนื่องจากปิดการเล่นโดยตรงอยู่.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'เคล็ดลับ: เปิด \'เล่นโดยตรงสำหรับ ASS/SSA\' ในการตั้งค่าการเล่น เพื่อเล่นโดยตรงโดยไม่ต้องแปลงรหัส.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'คำบรรยาย PGS ต้องใช้การแปลงรหัสเนื่องจากปิดการเล่นโดยตรงอยู่.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'เคล็ดลับ: เปิด \'เล่นโดยตรงสำหรับ PGS\' ในการตั้งค่าการเล่น เพื่อเล่นโดยตรงโดยไม่ต้องแปลงรหัส.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'ไม่รองรับรูปแบบคำบรรยาย ($codec) โดยตรง และต้องฝังลงในภาพ.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'บิตเรตของไฟล์ ($fileBitrate) เกินขีดจำกัดการสตรีมที่ตั้งไว้ ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'บิตเรตของไฟล์ ($fileBitrate) เกินขีดจำกัดการสตรีมที่ตั้งไว้บนเซิร์ฟเวอร์ ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'เคล็ดลับ: เพิ่ม \'บิตเรตสตรีมมิงสูงสุด\' ในการตั้งค่าการเล่น เพื่อให้สามารถสตรีมโดยตรงได้.';

  @override
  String get transcodeResolutionHint =>
      'เคล็ดลับ: เพิ่ม \'ความละเอียดสูงสุด\' ในการตั้งค่าการเล่น เพื่อให้สามารถสตรีมโดยตรงได้.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'จอแสดงผลนี้ไม่รองรับช่วงไดนามิกของวิดีโอ (เช่น Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'ปิดใช้งานการเล่นโดยตรงสำหรับเลเยอร์เสริมของ Dolby Vision Profile 7.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'เคล็ดลับ: เปิด \'เล่นโดยตรงสำหรับ Dolby Vision Profile 7\' ในการตั้งค่าการเล่น หากหน้าจอของคุณรองรับ.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'เลือกใช้การแปลงรหัสสำหรับโหมดสำรอง Dolby Vision ตามการตั้งค่าผู้ใช้.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'เคล็ดลับ: ตั้งค่า \'โหมดสำรอง Dolby Vision\' เป็น \'เล่นเป็น HDR10\' ในการตั้งค่าการเล่น เพื่อหลีกเลี่ยงการแปลงรหัส.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'หน้าจอที่เชื่อมต่อไม่รายงานว่ารองรับ HDR หรือ Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'หน้าจอที่เชื่อมต่อไม่รองรับ HDR10 ซึ่งจำเป็นสำหรับโหมดสำรอง Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ไม่รองรับอัตราสุ่มตัวอย่างเสียง.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ไม่รองรับความละเอียดบิตของเสียง.';

  @override
  String get transcodeRefFramesNotSupported =>
      'จำนวนเฟรมอ้างอิงของวิดีโอเกินขีดจำกัดของเครื่องเล่น.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'ไม่รองรับวิดีโอแบบแอนามอร์ฟิก.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ไม่รองรับวิดีโอแบบอินเทอร์เลซ.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'สตรีมเสียงรองต้องมีการแปลงรหัส.';

  @override
  String get transcodeDirectPlayError =>
      'ไม่รองรับการเล่นโดยตรงสำหรับรูปแบบสื่อนี้.';

  @override
  String get sortServerOrder => 'ลำดับเซิร์ฟเวอร์';

  @override
  String get sortAlphabetical => 'ตามตัวอักษร';

  @override
  String get sortReleaseAscending => 'ลำดับการออกฉาย (เก่าไปใหม่)';

  @override
  String get sortReleaseDescending => 'ลำดับการออกฉาย (ใหม่ไปเก่า)';

  @override
  String get sortCustomDragDrop => 'กำหนดเอง (ลากและวาง)';

  @override
  String sortCurrent(String option) {
    return 'เรียงลำดับ: $option';
  }

  @override
  String get playlistSortOptions => 'ตัวเลือกการเรียงเพลย์ลิสต์';

  @override
  String playlistSortPill(String sort) {
    return 'เรียงลำดับ: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'ตัวกรอง: $filter';
  }

  @override
  String get resetSort => 'รีเซ็ตการเรียงลำดับ';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'ดูซ้ำ S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'เพลย์ลิสต์ดูซ้ำ';

  @override
  String get noSubtitlesFound => 'ไม่พบคำบรรยาย';

  @override
  String get adminControls => 'การควบคุมของผู้ดูแล';

  @override
  String get impellerRendering => 'เอนจินการเรนเดอร์ (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller คือตัวเรนเดอร์ GPU สมัยใหม่ของ Flutter ที่ให้ภาพเคลื่อนไหวลื่นไหลและกระตุกน้อยลง บนกล่องทีวีบางรุ่นและ GPU รุ่นเก่าอาจทำให้ภาพผิดเพี้ยนหรือวิดีโอเป็นสีดำ หากพบปัญหาให้ปิดไว้ อัตโนมัติจะเลือกค่าที่ดีที่สุดสำหรับอุปกรณ์ของคุณ รีสตาร์ท Moonfin เพื่อใช้งาน';

  @override
  String get impellerAuto => 'อัตโนมัติ';

  @override
  String get impellerOn => 'เปิด';

  @override
  String get impellerOff => 'ปิด';

  @override
  String get impellerRestartTitle => 'ต้องรีสตาร์ท';

  @override
  String get impellerRestartMessage =>
      'Moonfin ต้องรีสตาร์ทเพื่อเปลี่ยนเอนจินการเรนเดอร์ ปิดแอปตอนนี้ แล้วเปิดใหม่เพื่อใช้งาน';

  @override
  String get impellerCloseNow => 'ปิดแอปตอนนี้';

  @override
  String get adminRefreshLibrary => 'รีเฟรชคลังสื่อ';

  @override
  String get adminRefreshAllLibraries => 'รีเฟรชคลังสื่อทั้งหมด';

  @override
  String get adminRepoSortDateOldest => 'วันที่เพิ่ม (เก่าสุดก่อน)';

  @override
  String get adminRepoSortDateNewest => 'วันที่เพิ่ม (ใหม่สุดก่อน)';

  @override
  String get adminRepoSortNameAsc => 'ตามตัวอักษร (A ถึง Z)';

  @override
  String get adminRepoSortNameDesc => 'ตามตัวอักษร (Z ถึง A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'กำลังโหลดข้อมูลวิเคราะห์เซิร์ฟเวอร์... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'ตามต้นฉบับ';

  @override
  String get imdbTop250Movies => 'ภาพยนตร์ 250 อันดับแรกของ IMDb';

  @override
  String get imdbTop250TvShows => 'รายการทีวี 250 อันดับแรกของ IMDb';

  @override
  String get imdbMostPopularMovies => 'ภาพยนตร์ยอดนิยมที่สุดของ IMDb';

  @override
  String get imdbMostPopularTvShows => 'รายการทีวียอดนิยมที่สุดของ IMDb';

  @override
  String get imdbLowestRatedMovies => 'ภาพยนตร์คะแนนต่ำสุดของ IMDb';

  @override
  String get imdbTopEnglishMovies => 'ภาพยนตร์ภาษาอังกฤษคะแนนสูงสุดของ IMDb';

  @override
  String get addToWatchlist => 'เพิ่มลงรายการที่จะดู';

  @override
  String get removeFromWatchlist => 'นำออกจากรายการที่จะดู';

  @override
  String get watchlistUpdateFailed => 'ไม่สามารถอัปเดตรายการที่จะดูได้';

  @override
  String get adminSearchParameters => 'พารามิเตอร์การค้นหา';

  @override
  String get adminCurrentMetadata => 'เมทาดาทาปัจจุบัน';

  @override
  String get adminLabelYear => 'ปี';

  @override
  String get adminReplaceImages => 'แทนที่รูปภาพที่มีอยู่';

  @override
  String get adminBackToSearch => 'กลับไปที่เงื่อนไขการค้นหา';

  @override
  String get grouping => 'การจัดกลุ่ม';

  @override
  String get groupByType => 'จัดกลุ่มตามประเภท';

  @override
  String get playlistTypes => 'ประเภทเพลย์ลิสต์';

  @override
  String get playlistTypeVideo => 'วีดีโอ';

  @override
  String get playlistTypeMusicVideo => 'มิวสิกวิดีโอ';

  @override
  String get playlistTypeAudio => 'เสียง (เพลง)';

  @override
  String get playlistTypeAudiobook => 'หนังสือเสียง';

  @override
  String get playlistTypeBook => 'หนังสือ';

  @override
  String get playlistTypePhoto => 'รูปภาพ';

  @override
  String get playlistTypeMixed => 'ผสม';

  @override
  String get videoPlaylistsSection => 'เพลย์ลิสต์วิดีโอ';

  @override
  String get musicVideoPlaylistsSection => 'เพลย์ลิสต์มิวสิกวิดีโอ';

  @override
  String get audioPlaylistsSection => 'เพลย์ลิสต์เสียง';

  @override
  String get audiobookPlaylistsSection => 'เพลย์ลิสต์หนังสือเสียง';

  @override
  String get bookPlaylistsSection => 'เพลย์ลิสต์หนังสือ';

  @override
  String get photoPlaylistsSection => 'เพลย์ลิสต์รูปภาพ';

  @override
  String get mixedPlaylistsSection => 'เพลย์ลิสต์แบบผสม';

  @override
  String get currentTime => 'เวลาปัจจุบัน';

  @override
  String get playbackTimeDisplay => 'เวลาบนแถบความคืบหน้า';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'เลือกป้ายเวลาที่จะแสดงรอบแถบความคืบหน้าการเล่น.';

  @override
  String get playbackTimeTotal => 'ความยาวทั้งหมด';

  @override
  String get playbackTimeRemaining => 'เวลาที่เหลือ';

  @override
  String get playbackTimeEndsAt => 'จบเวลา';

  @override
  String get playbackTimeElapsed => 'เวลาที่เล่นไป';

  @override
  String get playbackTimeVideoSection => 'เครื่องเล่นวิดีโอ';

  @override
  String get playbackTimeMusicSection => 'เครื่องเล่นเพลง';

  @override
  String get playbackTimeSlotDescription =>
      'เลือกสิ่งที่ต้องการแสดงตรงนี้ หรือซ่อนไว้.';

  @override
  String get playbackTimeAboveBarLeft => 'เหนือแถบ ด้านซ้าย';

  @override
  String get playbackTimeAboveBarCenter => 'เหนือแถบ ตรงกลาง';

  @override
  String get playbackTimeAboveBarRight => 'เหนือแถบ ด้านขวา';

  @override
  String get playbackTimeBelowBarLeft => 'ใต้แถบ ด้านซ้าย';

  @override
  String get playbackTimeBelowBarCenter => 'ใต้แถบ ตรงกลาง';

  @override
  String get playbackTimeBelowBarRight => 'ใต้แถบ ด้านขวา';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'เลือกสิ่งที่ต้องการแสดงทางด้านขวาของแถบความคืบหน้าเพลง.';

  @override
  String get groupByTitle => 'จัดกลุ่มตาม';

  @override
  String get groupByDecade => 'ทศวรรษ (ปี)';

  @override
  String get groupByParentalRating => 'เรตอายุ';

  @override
  String get groupByStudio => 'สตูดิโอ';

  @override
  String get showAlphabeticalFilters => 'แสดงตัวอักษร';

  @override
  String get libraryFolderView => 'มุมมองโฟลเดอร์';

  @override
  String get personalRatingStyle => 'รูปแบบคะแนนส่วนตัว';

  @override
  String get personalRatingThumbs => 'ถูกใจ / ไม่ถูกใจ';

  @override
  String get personalRatingStars => '5 ดาว';

  @override
  String get personalRatingNumeric => 'คะแนนตัวเลขเต็ม 10';

  @override
  String get personalRatingIntervals => 'ช่วงการให้คะแนน';

  @override
  String get personalRatingIntervalWhole => 'จำนวนเต็ม (1)';

  @override
  String get personalRatingIntervalHalf => 'ครึ่ง (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'หนึ่งในสี่ (0.25)';

  @override
  String get rate => 'ให้คะแนน';

  @override
  String get like => 'ถูกใจ';

  @override
  String get dislike => 'ไม่ชอบ';

  @override
  String get personalRatingClear => 'ล้างคะแนน';

  @override
  String get personalRatingRated => 'ให้คะแนนแล้ว';

  @override
  String get personalRatingMine => 'คะแนนของฉัน';

  @override
  String get personalRatingSaveFailed => 'ไม่สามารถบันทึกคะแนนได้';

  @override
  String get increase => 'เพิ่ม';

  @override
  String get decrease => 'ลด';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'กำลังดู';

  @override
  String get filterUnreleased => 'ยังไม่ออกอากาศ';

  @override
  String get filterTrailers => 'ตัวอย่าง';

  @override
  String get filterExtras => 'ส่วนเสริม';

  @override
  String get filterThemeSongs => 'เพลงธีม';

  @override
  String get filterThemeVideos => 'วิดีโอธีม';

  @override
  String get source => 'แหล่งที่มา';

  @override
  String get years => 'ปีที่ฉาย';

  @override
  String get audioLanguage => 'ภาษาเสียง';

  @override
  String get subtitleLanguage => 'ภาษาคำบรรยาย';

  @override
  String get clearFilters => 'ล้างตัวกรอง';

  @override
  String get seerrShortcutsRow => 'เรียกดู Seerr';

  @override
  String get seerrReleased => 'ออกฉายแล้ว';

  @override
  String get seerrMinRating => 'คะแนนขั้นต่ำ';

  @override
  String get seerrMinVotes => 'จำนวนโหวตขั้นต่ำ';

  @override
  String get seerrOriginalLanguage => 'ภาษาต้นฉบับ';

  @override
  String get seerrRuntime => 'รันไทม์';

  @override
  String get seerrStatusReturning => 'ยังไม่จบ';

  @override
  String get seerrStatusPlanned => 'วางแผนแล้ว';

  @override
  String get seerrStatusInProduction => 'อยู่ระหว่างการผลิต';

  @override
  String get seerrStatusCanceled => 'ยกเลิกแล้ว';

  @override
  String get seerrStatusPilot => 'ตอนนำร่อง';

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
  String get subtitleHdrSeparate => 'แยกรูปแบบสำหรับ HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'สีขาวใน HDR สว่างกว่า SDR มาก การเลือกสไตล์ที่สว่างน้อยลงจึงช่วยลดแสงจ้าได้';

  @override
  String get subtitleBold => 'ข้อความตัวหนา';

  @override
  String get subtitleStrokeWidth => 'ความหนาเส้นขอบข้อความ';

  @override
  String get subtitleFont => 'ฟอนต์';

  @override
  String get subtitleFontDescription =>
      'ระบบจะดาวน์โหลดฟอนต์จาก Google Fonts เมื่อคุณเลือกใช้งานครั้งแรก';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'ดาวน์โหลด $font ไม่ได้';
  }

  @override
  String get subtitleShadow => 'เงาข้อความ';

  @override
  String get subtitleShadowIntensity => 'ความเข้มของเงา';

  @override
  String get subtitleShadowOffset => 'ระยะเยื้องเงา';

  @override
  String get subtitleShadowBlur => 'ความฟุ้งของเงา';

  @override
  String get scrollSensitivity => 'ความไวในการเลื่อน';

  @override
  String get scrollSensitivitySubtitle =>
      'ระยะที่หน้าจอจะเลื่อนต่อการหมุนลูกกลิ้งเมาส์ 1 จังหวะ';

  @override
  String get mediaDetailsAndSpoilers => 'รายละเอียดสื่อและสปอยเลอร์';

  @override
  String get openTrailersExternally => 'เปิดตัวอย่างในแอปภายนอก';

  @override
  String get openTrailersExternallySubtitle =>
      'เปิดตัวอย่างในแอป YouTube หรือเบราว์เซอร์แทนเครื่องเล่นในแอป';

  @override
  String get hideDetailsMediaDescription => 'ซ่อนคำอธิบายสื่อ';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'ซ่อนคำอธิบายของภาพยนตร์หรือตอน.';

  @override
  String get toggleMediaDescriptionVisibility => 'สลับการแสดงคำอธิบายสื่อ';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'ซ่อนคำอธิบายสื่อจากหน้ารายละเอียดต่างๆ.';

  @override
  String get mediaDescriptionVisibilityTitle => 'การแสดงคำอธิบายสื่อ';

  @override
  String get hideMediaDescriptionMovie => 'หน้าภาพยนตร์';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'ซ่อนคำอธิบายในหน้ารายละเอียดภาพยนตร์';

  @override
  String get hideMediaDescriptionShow => 'หน้าซีรีส์';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'ซ่อนคำอธิบายในหน้ารายละเอียดซีรีส์';

  @override
  String get hideMediaDescriptionSeason => 'หน้าซีซัน';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'ซ่อนคำอธิบายในหน้ารายละเอียดซีซัน';

  @override
  String get hideMediaDescriptionEpisode => 'หน้าตอน';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'ซ่อนคำอธิบายในหน้ารายละเอียดตอน รายการตอนของซีซัน และแผงเครื่องเล่น';

  @override
  String get hideMediaDescriptionBoxSet => 'หน้าคอลเลกชัน';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'ซ่อนคำอธิบายในหน้าคอลเลกชันและบ็อกซ์เซ็ต';

  @override
  String get detailUseSeriesThumbnails => 'ใช้ภาพขนาดย่อของซีรีส์';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'แทนที่ภาพขนาดย่อทั้งหมดในหน้ารายละเอียดแบบคลาสสิกด้วยภาพขนาดย่อของซีรีส์';

  @override
  String get minimalistEpisodeDetails => 'รายละเอียดตอนแบบมินิมอล';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'แสดงคำอธิบาย ความยาว และความคืบหน้าของแต่ละตอนบนการ์ดตอนในรูปแบบมินิมอล.';

  @override
  String get hideHomeMediaDescription => 'ซ่อนคำอธิบายสื่อ';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'ซ่อนคำอธิบายของภาพยนตร์หรือตอน.';

  @override
  String get hideHomeWatchProgress => 'ซ่อนความคืบหน้าการรับชม';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'ซ่อนแถบความคืบหน้าบนโปสเตอร์ของรายการที่คุณเริ่มดูแล้ว.';

  @override
  String get hideHomeUnwatchedCount => 'ซ่อนจำนวนตอนที่ยังไม่ได้ดู';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'ซ่อนป้ายแสดงจำนวนตอนที่ยังไม่ได้ดู.';

  @override
  String get continueWatchingAndNextUpHeader => 'ดูต่อและรายการถัดไป';

  @override
  String get setupSkip => 'ข้ามการตั้งค่า';

  @override
  String get setupNavbarQuestion => 'ต้องการวางแถบนำทางไว้ที่ไหน?';

  @override
  String get setupMediaBarQuestion => 'ต้องการให้ส่วนบนของหน้าแรกแสดงผลแบบไหน?';

  @override
  String get setupHomeRowsQuestion => 'ต้องการให้แถวรายการแสดงผลแบบไหน?';

  @override
  String get setupDetailQuestion =>
      'ต้องการให้หน้าภาพยนตร์หรือซีรีส์แสดงผลแบบไหน?';

  @override
  String get setupTourQuestion =>
      'ตั้งค่าเสร็จแล้ว มาดูฟีเจอร์อื่นๆ ที่มีให้ใช้งานกัน.';

  @override
  String get setupPlaybackLanguages => 'ภาษาสำหรับการเล่น';

  @override
  String get setupOptional => 'ไม่บังคับ';

  @override
  String get setupStyleClassic => 'คลาสสิก';

  @override
  String get setupStyleModern => 'โมเดิร์น';

  @override
  String get setupRowsClassicHint => 'กะทัดรัด. แสดงแถวบนหน้าจอได้มากขึ้น.';

  @override
  String get setupRowsModernHint => 'การ์ดขนาดใหญ่ขึ้นพร้อมชื่อเรื่องด้านล่าง.';

  @override
  String get setupRowsCarouselHint =>
      'โปสเตอร์พร้อมแผงรายละเอียดขนาดใหญ่ด้านล่าง.';

  @override
  String get setupDetailClassicHint =>
      'จัดวางทุกอย่างไว้ตรงกลางในคอลัมน์เดียว.';

  @override
  String get setupDetailModernHint =>
      'สไตล์โรงภาพยนตร์ พร้อมแท็บนักแสดงและเนื้อหาพิเศษ.';

  @override
  String get setupStyleSpotlight => 'สปอตไลต์';

  @override
  String get setupDetailSpotlightHint =>
      'เน้นภาพเด่นเป็นหลัก พร้อมการ์ดป๊อปอัปสำหรับนักแสดงและเนื้อหาพิเศษ.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'เต็มหน้าจอ โดยจัดวางแต่ละส่วนเรียงต่อกันแทนแท็บ.';

  @override
  String get setupStyleMinimalist => 'มินิมอล';

  @override
  String get setupDetailMinimalistHint =>
      'มีเพียงภาพอาร์ตเวิร์ก ปุ่มเล่นปุ่มเดียว และรายการตอน.';

  @override
  String get setupStyleStage => 'สเตจ';

  @override
  String get setupDetailStageHint =>
      'วางโปสเตอร์ไว้ด้านหน้า มีปุ่มเล่นอยู่ด้านล่าง และรายละเอียดอยู่ด้านข้าง.';

  @override
  String get setupStylePremiere => 'รอบปฐมทัศน์';

  @override
  String get setupDetailPremiereHint =>
      'ชื่อเรื่องอยู่กึ่งกลางบนภาพพื้นหลังแบบเต็มจอ ส่วนข้อมูลที่เหลืออยู่ด้านล่าง.';

  @override
  String get setupStyleQuickLook => 'ดูแบบรวดเร็ว';

  @override
  String get setupDetailQuickLookHint =>
      'แผงซ้อนทับหน้าจอเดิม พร้อมปุ่มเล่นและข้อมูลพื้นฐาน แค่กดครั้งเดียวก็เปิดหน้าเต็มได้.';

  @override
  String get setupStyleFrost => 'กระจกฝ้า';

  @override
  String get setupDetailFrostHint =>
      'ชื่อเรื่องอยู่ในกรอบกระจกบนภาพพื้นหลังแบบเบลอ โดยมีแท็บอยู่ใต้ปุ่ม.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'แท็บประดับไฟเหนือชื่อเรื่อง ปุ่มเล่นรูปตั๋ว และแยกแต่ละส่วนของหน้าไว้ในแท็บของตัวเอง.';

  @override
  String get marqueeNowShowing => 'กำลังฉาย';

  @override
  String get marqueeDirectorsWriters => 'ผู้กำกับและผู้เขียนบท';

  @override
  String get marqueePartOf => 'อยู่ในคอลเลกชัน';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'ตอน $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'ตอน $first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'เล่นโดยตรงบนอุปกรณ์นี้';

  @override
  String get marqueeEpisodeDetails => 'รายละเอียดตอน';

  @override
  String get marqueeOpenSeason => 'เปิดซีซัน';

  @override
  String get marqueeNowReading => 'กำลังอ่าน';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, เล่มที่ $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'บทที่ $number จาก $count';
  }

  @override
  String get marqueePerson => 'บุคคล';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีผลงาน $count เรื่อง',
      one: 'มีผลงาน 1 เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'เร็ว ๆ นี้';

  @override
  String get marqueeNotInLibrary => 'ไม่อยู่ในคลังสื่อของคุณ';

  @override
  String marqueeRequestedOn(String date) {
    return 'ขอเพิ่มเมื่อ $date';
  }

  @override
  String get marqueeArtist => 'ศิลปิน';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ภาพยนตร์ $count เรื่อง',
      one: 'ภาพยนตร์ 1 เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position จาก $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count เรื่องในคลังสื่อของคุณ';
  }

  @override
  String get marqueeDirectPlayNo => 'แปลงรหัสสำหรับอุปกรณ์นี้';

  @override
  String get setupNavbarStyleQuestion => 'ต้องการให้แถบด้านล่างมีรูปแบบใด?';

  @override
  String get setupTopNavbarStyleQuestion => 'ต้องการให้แถบด้านบนแสดงผลแบบไหน?';

  @override
  String get setupSidebarStyleQuestion => 'ต้องการให้แถบด้านข้างแสดงผลแบบไหน?';

  @override
  String get setupNavbarStyleDockHint =>
      'แถบลอยทรงแคปซูลพร้อมป้ายชื่อใต้ทุกแท็บ.';

  @override
  String get setupNavbarStyleSplitHint =>
      'มีปุ่มค้นหาแยกออกมาและแถบจะย่อขนาดลงขณะเลื่อน.';

  @override
  String get setupNavbarStyleStripHint => 'แถบเต็มความกว้างชิดขอบล่าง.';

  @override
  String get setupPickALook => 'เลือกสไตล์ที่ชอบ';

  @override
  String get setupTourMoreHeader => 'ยังมีอีกมากรออยู่ในการตั้งค่า';

  @override
  String get setupTourBulletRequests => 'คำขอ Seerr';

  @override
  String get setupTourBulletThemes => 'ธีมแบบกำหนดเอง';

  @override
  String get setupTourBulletDownloads => 'ดาวน์โหลดไว้ดูออฟไลน์';

  @override
  String get setupTourBulletMore => 'และอื่น ๆ อีกมากมาย';

  @override
  String setupStepOf(int current, int total) {
    return 'ขั้นตอนที่ $current จาก $total';
  }

  @override
  String get setupCurrent => 'ปัจจุบัน';

  @override
  String get setupMoonbaseTitle => 'เพิ่ม Moonbase ลงในเซิร์ฟเวอร์ของคุณ';

  @override
  String get setupMoonbaseHint =>
      'ปลั๊กอินเซิร์ฟเวอร์ฟรีที่ช่วยปลดล็อกฟีเจอร์เพิ่มเติมของ Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ใช้งานได้ฟรีและทำงานบนเซิร์ฟเวอร์ของคุณ เมื่อติดตั้งแล้ว Moonfin จะได้รับ:';

  @override
  String get setupMoonbaseAskAdmin =>
      'เฉพาะผู้ดูแลเซิร์ฟเวอร์เท่านั้นที่ติดตั้งได้ ส่งลิงก์นี้ให้ผู้ดูแล.';

  @override
  String get setupMoonbaseManualSteps =>
      'ต้องดำเนินการติดตั้งบนเซิร์ฟเวอร์ของคุณไม่กี่ขั้นตอน ดูรายละเอียดทั้งหมดได้ที่ลิงก์นี้.';

  @override
  String get setupMoonbaseInstalling => 'กำลังติดตั้ง Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'ติดตั้ง Moonbase แล้ว โดยจะเปิดใช้งานเมื่อรีสตาร์ทเซิร์ฟเวอร์ ซึ่งจะหยุดสิ่งที่กำลังเล่นอยู่ในขณะนี้.';

  @override
  String get setupMoonbaseRestarting =>
      'เซิร์ฟเวอร์กำลังรีสตาร์ต โดย Moonbase จะเปิดใช้งานเมื่อกลับมาทำงานแล้ว.';

  @override
  String get moonbaseFeatureSync => 'ซิงก์การตั้งค่าระหว่างอุปกรณ์ของคุณ';

  @override
  String get moonbaseFeatureRatings => 'คะแนนเพิ่มเติมและรีวิวจาก TMDB';

  @override
  String get moonbaseFeatureRows => 'แถวกำหนดเองจากลิสต์โปรดของคุณ';

  @override
  String get moonbaseFeatureGames => 'เกมเรโทรพร้อมซิงก์ข้อมูลบันทึก';

  @override
  String get moonbaseFeatureCalendar => 'ปฏิทินรายการที่กำลังจะมา';

  @override
  String get moonbaseFeatureCollections => 'จัดลำดับคอลเลกชันแต่ละรายการได้เอง';

  @override
  String get moonbaseFeatureMessages => 'ข้อความจากผู้ดูแลเซิร์ฟเวอร์ของคุณ';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'ติดตั้ง Moonbase ไม่สำเร็จ $error';
  }

  @override
  String get setupTvHint =>
      'ขึ้นลงเพื่อดูตัวอย่าง · OK เพื่อเลือก · ย้อนกลับ 2 ครั้งเพื่อข้าม';

  @override
  String get setupNavbarTopHint => 'แท็บเรียงอยู่ด้านบนของหน้าจอ.';

  @override
  String get setupNavbarLeftHint => 'แถบไอคอนแนวตั้งแบบบางทางด้านซ้าย.';

  @override
  String get setupNavbarBottomHint =>
      'แท็บเรียงตามขอบล่างเพื่อให้แตะด้วยนิ้วโป้งได้ถนัด.';

  @override
  String get setupMediaBarMoonfinHint =>
      'ภาพอาร์ตเวิร์กขนาดใหญ่พร้อมชื่อเรื่อง รายละเอียด และเรื่องย่อซ้อนทับ.';

  @override
  String get setupMediaBarMakdHint =>
      'ภาพอาร์ตเวิร์กขนาดใหญ่พร้อมโลโก้ชื่อเรื่องเด่นชัด.';

  @override
  String get setupMediaBarBookshelfHint =>
      'เรียงแต่ละเรื่องเป็นสันหนังสือบนชั้น โดยหันหน้าเรื่องแนะนำออกมา.';

  @override
  String get setupMediaBarGalleryHint =>
      'แสดงเรื่องแนะนำแบบขยายใหญ่ โดยมีเรื่องถัดไปเรียงอยู่ด้านข้าง.';

  @override
  String get setupMediaBarBannerHint =>
      'แบนเนอร์ขนาดกะทัดรัดเหนือแถวรายการ เพื่อให้แสดงแถวได้มากขึ้นบนหน้าจอ.';

  @override
  String get setupMediaBarAyaHint =>
      'แสดงภาพอาร์ตเวิร์กเด่นในแผงกรอบ โดยมีแถวรายการของคุณอยู่ด้านล่าง.';

  @override
  String get setupMediaBarOffHint =>
      'ไม่มีส่วนแนะนำ หน้าแรกจะเปิดเข้าสู่แถวรายการของคุณทันที.';

  @override
  String get runSetupAgain => 'ตั้งค่าเริ่มต้นใหม่อีกครั้ง';

  @override
  String get serverMessages => 'ข้อความ';

  @override
  String get serverMessagesEmpty => 'ยังไม่มีข้อความจากเซิร์ฟเวอร์ของคุณ';

  @override
  String get serverMessagesMarkAllRead => 'ทำเครื่องหมายว่าอ่านแล้วทั้งหมด';

  @override
  String get serverMessagesShowButton => 'แสดงปุ่มข้อความ';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'เพิ่มปุ่มในเมนูสำหรับข้อความที่ส่งมาจากผู้ดูแลเซิร์ฟเวอร์ของคุณ';

  @override
  String get showBookDiscoverTab => 'แสดงแท็บสำรวจในคลังหนังสือ';

  @override
  String get showBookDiscoverTabDescription =>
      'เลือกดูหนังสือจาก Open Library และ LibriVox ในคลังหนังสือและหนังสือเสียงของคุณ';

  @override
  String get bookFoldersAsSeries => 'ถือว่าโฟลเดอร์หนังสือเป็นซีรีส์';

  @override
  String get bookFoldersAsSeriesDescription =>
      'จัดให้โฟลเดอร์ที่มีหนังสือเป็นซีรีส์ แทนที่จะอิงตามเมตาดาตาของหนังสือแต่ละเล่ม';

  @override
  String get autoDownloadNewEpisodes => 'ดาวน์โหลดตอนใหม่อัตโนมัติ';

  @override
  String get autoDownloadStop => 'หยุดดาวน์โหลดอัตโนมัติ';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดาวน์โหลดตอนใหม่ โดยเก็บตอนที่ยังไม่ได้ดูไว้สูงสุด $count ตอน',
      one: 'ดาวน์โหลดตอนใหม่ โดยเก็บตอนที่ยังไม่ได้ดูไว้สูงสุด 1 ตอน',
      zero: 'ดาวน์โหลดตอนใหม่ทั้งหมด',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'เปิด • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'คุณภาพแบบแปลงรหัสจะดาวน์โหลดได้เฉพาะขณะเปิด Moonfin เท่านั้น ส่วนคุณภาพต้นฉบับจะดาวน์โหลดในพื้นหลังได้ด้วย.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'การดาวน์โหลดแบบแปลงรหัสไม่สามารถดาวน์โหลดต่อได้หากถูกขัดจังหวะและจะเริ่มใหม่ตั้งแต่ต้น ส่วนคุณภาพต้นฉบับสามารถดาวน์โหลดต่อได้.';

  @override
  String get autoDownloadForegroundOnly => 'ดาวน์โหลดเฉพาะขณะเปิด Moonfin';

  @override
  String get autoDownloadQualityTitle => 'คุณภาพการดาวน์โหลดอัตโนมัติ';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'เปิดการดาวน์โหลดอัตโนมัติสำหรับ $title แล้ว';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'หยุดการดาวน์โหลดอัตโนมัติสำหรับ $title แล้ว';
  }

  @override
  String get smartDownloadsSection => 'ดาวน์โหลดอัจฉริยะ';

  @override
  String get smartDownloadsEnable => 'ดาวน์โหลดตอนถัดไป';

  @override
  String get smartDownloadsEnableDescription =>
      'เมื่อคุณดูตอนใดจบในอุปกรณ์ใดก็ตาม Moonfin จะดาวน์โหลดตอนถัดไปให้ ตอนที่ระบบดาวน์โหลดไว้จะถูกลบเมื่อดูจบแล้ว.';

  @override
  String get smartDownloadsKeepReady => 'จำนวนตอนที่ดาวน์โหลดเก็บไว้';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดาวน์โหลด $count ตอนถัดไปเตรียมไว้',
      one: 'ดาวน์โหลดตอนถัดไปเตรียมไว้',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ตอนที่ดาวน์โหลดไว้แล้วจะยังอยู่บนอุปกรณ์ของคุณ จำนวนใหม่นี้จะมีผลกับการดาวน์โหลดครั้งต่อไป.';

  @override
  String get autoDownloadSection => 'ดาวน์โหลดอัตโนมัติ';

  @override
  String get autoDownloadEnable => 'เปิดใช้ดาวน์โหลดอัตโนมัติ';

  @override
  String get autoDownloadEnableSubtitle =>
      'ดาวน์โหลดตอนใหม่ของซีรีส์ที่คุณติดตาม ตอนที่มีอยู่เดิมยังสามารถดาวน์โหลดเองได้.';

  @override
  String get autoDownloadKeepUnwatched => 'เก็บตอนที่ยังไม่ได้ดูไว้';

  @override
  String get autoDownloadKeepAll => 'ทั้งหมด';

  @override
  String get autoDownloadDelete => 'ลบตอนที่ดาวน์โหลดแล้ว';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'กำหนดเวลาลบตอนที่ดาวน์โหลดสำหรับซีรีส์ที่คุณติดตามหลังจากดูจบ';

  @override
  String get removeWatchedDownloads => 'ลบรายการดาวน์โหลดที่ดูแล้ว';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'กำหนดเวลาลบตอนและภาพยนตร์ที่คุณดาวน์โหลดเอง โดยจะลบเฉพาะรายการที่ดูหลังจากเปิดใช้การตั้งค่านี้';

  @override
  String get removeWatchedAsk => 'ถามฉัน';

  @override
  String get deleteFinishedDownloadTitle => 'ลบรายการดาวน์โหลดนี้หรือไม่?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'คุณดู $title จบแล้ว ลบรายการดาวน์โหลดเพื่อเพิ่มพื้นที่ว่าง หรือเก็บไว้และไม่ต้องถามอีก.';
  }

  @override
  String get notNow => 'ไม่ใช่ตอนนี้';

  @override
  String get keepDownloaded => 'เก็บรายการที่ดาวน์โหลดไว้';

  @override
  String get keepDownloadedSubtitle =>
      'ไม่ต้องลบรายการนี้โดยอัตโนมัติหลังจากดูจบ';

  @override
  String get autoDownloadDeleteNever => 'ไม่เคย';

  @override
  String get autoDownloadDeleteImmediately => 'ทันทีหลังดูจบ';

  @override
  String get autoDownloadDeleteAfterDay => '1 วันหลังดูจบ';

  @override
  String get autoDownloadDeleteAfterWeek => '1 สัปดาห์หลังดูจบ';

  @override
  String get autoDownloadBackgroundRefresh => 'ตรวจสอบในพื้นหลัง';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'อนุญาตให้ระบบตรวจสอบตอนใหม่เป็นระยะขณะที่ปิด Moonfin อยู่';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'การดึงข้อมูลแอปอยู่เบื้องหลังถูกปิดใช้งานสำหรับ Moonfin เปิดใช้ได้ในการตั้งค่า iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'การใช้งานในพื้นหลังของ Moonfin ถูกจำกัดในการตั้งค่า Android.';

  @override
  String get autoDownloadCheckNow => 'ตรวจสอบตอนนี้';

  @override
  String get autoDownloadChecking => 'กำลังตรวจสอบ...';

  @override
  String get autoDownloadNeverChecked => 'ยังไม่ได้ตรวจสอบ';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: 'เพิ่มเข้าคิว $queued ตอน',
      one: 'เพิ่มเข้าคิว 1 ตอน',
      zero: 'ไม่มีตอนใหม่',
    );
    return 'ตรวจสอบล่าสุด $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'การตรวจสอบล่าสุด $when ล้มเหลว: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'ซีรีส์ที่ติดตาม';

  @override
  String get autoDownloadNoSubscriptions =>
      'เปิดซีรีส์แล้วเลือก \"ดาวน์โหลดตอนใหม่อัตโนมัติ\" จากเมนูดาวน์โหลด';

  @override
  String get autoDownloadRemove => 'เลิกติดตาม';

  @override
  String get autoDownloadStorageFull => 'พื้นที่จัดเก็บไม่เพียงพอ';

  @override
  String get autoDownloadWaitingForWifi => 'กำลังรอ WiFi';

  @override
  String get downloadNotificationRunning => 'กำลังดาวน์โหลด';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'กำลังดาวน์โหลด ($done/$total)';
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
      other: 'ดาวน์โหลดเสร็จสิ้น',
      one: 'ดาวน์โหลดเสร็จสิ้น',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'บันทึก $name ไว้ดูออฟไลน์แล้ว';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึกแบบออฟไลน์แล้ว $count รายการ',
      one: 'บันทึกแบบออฟไลน์แล้ว 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตอน',
      one: '1 ตอน',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ดาวน์โหลดไม่สำเร็จ';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'ข้อความจากเซิร์ฟเวอร์';

  @override
  String get serverMessagesNotificationReceived => 'ได้รับข้อความแล้ว';

  @override
  String get downloadStorageLimitReached =>
      'ถึงขีดจำกัดพื้นที่จัดเก็บแล้ว เพิ่มพื้นที่ว่างหรือขยายขีดจำกัด.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'พื้นที่จัดเก็บไม่เพียงพอ: ต้องใช้ $needed, ว่าง $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'พื้นที่จัดเก็บไม่เพียงพอสำหรับตอนใหม่';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count ตอนรอพื้นที่ว่าง.',
      one: '$name ต้องใช้พื้นที่ $size.',
    );
    return '$_temp0 เพิ่มพื้นที่ว่างหรือขยายขีดจำกัดการดาวน์โหลด.';
  }

  @override
  String get pageTransitions => 'การเปลี่ยนหน้า';

  @override
  String get pageTransitionsSubtitle =>
      'ปรับระยะเวลาการเฟดเมื่อเปลี่ยนระหว่างหน้า';

  @override
  String get navigationSpeed => 'ความเร็วในการนำทาง';

  @override
  String get navigationSpeedSubtitle =>
      'ปรับความเร็วที่ตัวชี้โฟกัสเคลื่อนที่ระหว่างรายการและแถว';

  @override
  String get modernCardsTransitionSpeed => 'ความเร็วแอนิเมชันการ์ดแบบโมเดิร์น';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ปรับความเร็วแอนิเมชันเมื่อขยายการ์ดแบบโมเดิร์นที่เลือกอยู่';

  @override
  String get animationSpeedExtraSlow => 'ช้ามาก';

  @override
  String get animationSpeedSlow => 'ช้า';

  @override
  String get animationSpeedMedium => 'ปานกลาง';

  @override
  String get animationSpeedFast => 'เร็ว';

  @override
  String get animationSpeedOff => 'ปิด';

  @override
  String get pageTransitionFadeNone => 'ไม่มีเฟด';

  @override
  String get pageTransitionFadeShort => 'เฟดสั้น';

  @override
  String get pageTransitionFadeMedium => 'เฟดปานกลาง';

  @override
  String get pageTransitionFadeLong => 'เฟดยาว';

  @override
  String get siriRemoteSwipeSensitivity => 'ความไวในการปัดทัชแพด';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'ระยะที่โฟกัสเคลื่อนที่ต่อการปัดบนทัชแพดของ Siri Remote แต่ละครั้ง';

  @override
  String get appleTvHomeScreen => 'หน้าจอโฮมของ Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'สิ่งที่หน้าจอโฮมของ Apple TV แสดงเหนือไอคอน Moonfin เมื่อเลือกอยู่ การตั้งค่านี้จะบันทึกไว้บนอุปกรณ์นี้เท่านั้น.';

  @override
  String get topShelfLatestMedia => 'สื่อล่าสุด';

  @override
  String get topShelfAppBanner => 'แบนเนอร์ Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'เว้นพื้นที่วิดีโอไม่ให้ทับ Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'ในแนวนอน ส่วนกล้องจะบังขอบจอข้างหนึ่ง ตัวเลือกนี้จะขยับภาพหลบส่วนนั้น ซึ่งมีผลเฉพาะกับวิดีโอที่กว้างพอจะไปถึงบริเวณดังกล่าว.';

  @override
  String get bottomNavbarStyle => 'รูปแบบแถบด้านล่าง';

  @override
  String get bottomNavbarStyleDock => 'แคปซูลลอย';

  @override
  String get bottomNavbarStyleSplit => 'แยกปุ่ม';

  @override
  String get bottomNavbarStyleStrip => 'แถบเต็ม';

  @override
  String get bottomNavbarTabs => 'แท็บบนแถบด้านล่าง';

  @override
  String get bottomNavbarTabsDescription =>
      'ปักหมุดได้สูงสุด 3 แท็บระหว่างหน้าแรกและคุณ ส่วนที่เหลือทั้งหมดจะอยู่ในฮับแถบด้านล่าง.';

  @override
  String get bottomNavbarTabsAutomatic => 'อัตโนมัติ';

  @override
  String get bottomNavbarTabsPinned => 'ปักหมุดแล้ว';

  @override
  String get bottomNavbarTabsAvailable => 'มีอยู่';

  @override
  String get bottomNavbarTabsReset => 'รีเซ็ตเป็นอัตโนมัติ';

  @override
  String get bottomNavbarTabsLimit =>
      'ปักหมุดได้สูงสุด 3 แท็บ นำแท็บออก 1 รายการเพื่อปักหมุดแท็บอื่น.';

  @override
  String get bottomNavbarTabTurnedOff => 'ปิดอยู่ในการตั้งค่าปุ่ม';

  @override
  String get bottomNavbarSplitSearchNote =>
      'ในรูปแบบแยกปุ่ม ค้นหาจะมีปุ่มแยกของตัวเองเสมอ.';

  @override
  String get bottomNavbarButtonsNote =>
      'ตัวเลือกเหล่านี้กำหนดสิ่งที่จะแสดงในฮับแถบด้านล่างและแท็บที่คุณสามารถปักหมุดได้ แท็บที่อยู่บนแถบแล้วจะไม่แสดงที่นี่.';

  @override
  String get navYou => 'คุณ';

  @override
  String get cinemaSkipPrerolls => 'ปุ่มข้าม Cinema Mode';

  @override
  String get cinemaSkipPrerollsDescription =>
      'แสดงปุ่มข้ามระหว่างตัวอย่าง โฆษณา และวิดีโอก่อนฉายอื่น ๆ ในโหมดโรงภาพยนตร์.';

  @override
  String get detailsPage => 'หน้ารายละเอียด';

  @override
  String get storageAndDownloads => 'พื้นที่จัดเก็บและการดาวน์โหลด';

  @override
  String get integrations => 'บูรณาการ';

  @override
  String get settingsSync => 'การซิงก์การตั้งค่า';

  @override
  String get settingsSyncSubtitle =>
      'ซิงก์ปลั๊กอิน Moonbase และโปรไฟล์การปรับแต่ง';

  @override
  String get navigationBar => 'แถบนำทาง';

  @override
  String get homeRows => 'แถวรายการ';

  @override
  String get arrangeRows => 'จัดเรียงแถว';

  @override
  String get arrangeRowsSubtitle =>
      'เปิดหรือปิดแถวและย้ายตำแหน่งด้วยปุ่มซ้ายและขวา';

  @override
  String get homeRowsSubtitle => 'เปิดหรือปิดแถวและเปลี่ยนลำดับ';

  @override
  String get rowOptions => 'ตัวเลือกแถว';

  @override
  String get rowOptionsSubtitle => 'การเรียงลำดับและเนื้อหาของแต่ละแถว';

  @override
  String get imageTypePerRow => 'ประเภทรูปภาพของแต่ละแถว';

  @override
  String get externalSources => 'แหล่งข้อมูลภายนอก';

  @override
  String get qualityAndDecoding => 'คุณภาพและการถอดรหัส';

  @override
  String get qualityAndDecodingSubtitle =>
      'บิตเรต, ความละเอียด, การถอดรหัส, HDR และ Dolby Vision';

  @override
  String get skippingAndAutoplay => 'การข้ามและการเล่นอัตโนมัติ';

  @override
  String get advancedPlayback => 'การเล่นขั้นสูง';

  @override
  String get advancedPlaybackSubtitle =>
      'การเลือกเครื่องเล่น, เครื่องเล่นภายนอก และ mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'เปิดในเครื่องเล่นภายนอก';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'สตรีมแบบแปลงรหัส: คุณภาพสูง (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'สตรีมแบบแปลงรหัส: คุณภาพปานกลาง (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'สตรีมแบบแปลงรหัส: คุณภาพต่ำ (480p)';

  @override
  String get settingsAccountSubtitle =>
      'การเข้าสู่ระบบ, รหัส PIN, โหมดเด็ก, การควบคุมโดยผู้ปกครอง และการซิงก์การตั้งค่า';

  @override
  String get settingsGeneralSubtitle => 'ภาษา นาฬิกา อินพุต และประสิทธิภาพ';

  @override
  String get settingsAppearanceSubtitle =>
      'การนำทาง หน้าแรก คลังสื่อ หน้ารายละเอียด และธีม';

  @override
  String get settingsHomeScreenSubtitle =>
      'แถวรายการ แถบสื่อ รูปลักษณ์ และแหล่งข้อมูลภายนอก';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'การแสดงผล ลำดับ และหน้าคลังสื่อ';

  @override
  String get settingsDetailsPageSubtitle =>
      'เค้าโครง ปุ่ม ส่วนแสดงผล คะแนน และเพลงประกอบ';

  @override
  String get settingsPlaybackSubtitle =>
      'เครื่องเล่น, คุณภาพ, เสียง, คำบรรยาย, การข้าม และการดูร่วมกัน';

  @override
  String get settingsStorageSubtitle =>
      'การดาวน์โหลด, ตำแหน่งจัดเก็บ และแคชรูปภาพ';

  @override
  String get settingsServicesSubtitle => 'Seerr และเหรียญตราความสำเร็จ';

  @override
  String get settingsSignInSection => 'การเข้าสู่ระบบ';

  @override
  String get settingsFamilySection => 'ครอบครัว';

  @override
  String get settingsServersSection => 'เซิร์ฟเวอร์';

  @override
  String get settingsLanguageSection => 'ภาษา';

  @override
  String get settingsInputSection => 'อินพุต';

  @override
  String get settingsMotionSection => 'การเคลื่อนไหว';

  @override
  String get settingsContentsSection => 'เนื้อหา';

  @override
  String get settingsLooksSection => 'รูปลักษณ์';

  @override
  String get settingsAudioAndSubtitlesSection => 'เสียงและคำบรรยาย';

  @override
  String get settingsSkippingAndQueueSection => 'การข้ามและคิว';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay เปิดใช้งานแล้ว';

  @override
  String get settingsAdvancedSection => 'ขั้นสูง';

  @override
  String get settingsDecodingAndRenderingSection => 'การถอดรหัสและการเรนเดอร์';

  @override
  String get settingsAudioStreamSection => 'สตรีมเสียง';

  @override
  String get settingsAudioOutputSection => 'เอาต์พุตเสียง';

  @override
  String get settingsPassthroughSettingsSection =>
      'การตั้งค่าส่งผ่านสัญญาณเสียงโดยตรง';

  @override
  String get settingsSeerrHomePageRowsSection => 'แถวหน้าแรกของ Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'แถวหน้าแรกแบบกำหนดเองที่บันทึกไว้';

  @override
  String get settingsRewatchSection => 'ดูซ้ำ';

  @override
  String get favoritesSwitchViewSection => 'สลับมุมมอง';

  @override
  String get playerSettingsSubtitle =>
      'ส่วนควบคุม การกรอ ปุ่มเครื่องเล่น และภาพตัวอย่างขณะกรอ';

  @override
  String get siloPasswordChangeTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get siloPasswordChangeMessage =>
      'บัญชีนี้ใช้รหัสผ่านชั่วคราว ตั้งรหัสผ่านใหม่เพื่อเข้าสู่ระบบให้เสร็จสิ้น.';

  @override
  String get siloPasswordChangeNew => 'รหัสผ่านใหม่';

  @override
  String get siloPasswordChangeConfirm => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get siloPasswordChangeSubmit => 'เปลี่ยนรหัสผ่าน';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้อย่างน้อย $count อักขระ',
      one: 'ใช้อย่างน้อย 1 อักขระ',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'รหัสผ่านนี้ยาวเกินไป';

  @override
  String get siloPasswordChangeMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'ตั้งรหัสผ่านใหม่ที่ไม่ซ้ำกับรหัสผ่านชั่วคราว';

  @override
  String get siloPasswordChangeFailed =>
      'เปลี่ยนรหัสผ่านไม่สำเร็จ ลองอีกครั้ง.';

  @override
  String get siloPasswordChangeUnavailable =>
      'บัญชีนี้ใช้รหัสผ่านชั่วคราว และเซิร์ฟเวอร์นี้ไม่อนุญาตให้เปลี่ยนรหัสผ่านที่นี่ เปลี่ยนรหัสผ่านในเว็บแอปของ Silo แล้วเข้าสู่ระบบอีกครั้ง.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'เปลี่ยนรหัสผ่านแล้ว เข้าสู่ระบบด้วยรหัสผ่านใหม่.';

  @override
  String get siloServerRowSubtitle => 'จากเซิร์ฟเวอร์ของคุณ';

  @override
  String get playlistSortReleaseDate => 'วันที่วางจำหน่าย';

  @override
  String get playlistSortCriticRating => 'คะแนนนักวิจารณ์';

  @override
  String get playlistSortRuntime => 'รันไทม์';

  @override
  String get playlistSortLastPlayed => 'เล่นล่าสุด';

  @override
  String get playlistSortPlayCount => 'จำนวนครั้งที่เล่น';

  @override
  String get playlistSortRandom => 'สุ่ม';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้งานอยู่ $count รายการ',
      one: 'ใช้งานอยู่ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'ไม่มีแทร็กที่ตรงกับตัวกรองที่ใช้งานอยู่';

  @override
  String get librarySortPlaylistOrder => 'ลำดับเพลย์ลิสต์';

  @override
  String get librarySortDateAdded => 'วันที่เพิ่ม';

  @override
  String get librarySortDateEpisodeAdded => 'วันที่เพิ่มตอน';

  @override
  String get librarySortParentalRating => 'เรตอายุ';

  @override
  String get librarySortMyRating => 'คะแนนของฉัน';

  @override
  String get librarySortAlbumArtist => 'ศิลปินของอัลบั้ม';

  @override
  String get librarySortAlbum => 'อัลบั้ม';

  @override
  String get librarySortArtist => 'ศิลปิน';

  @override
  String get librarySortTrackNumber => 'หมายเลขแทร็ก';

  @override
  String get librarySortGenre => 'ประเภท';

  @override
  String get librarySortFoldersFirst => 'โฟลเดอร์ขึ้นก่อน';

  @override
  String get librarySortLength => 'ความยาว';

  @override
  String get homeScreenBackdrop => 'ภาพพื้นหลังหน้าแรก';

  @override
  String get homeScreenBackdropFullScreen => 'เต็มหน้าจอ';

  @override
  String get homeScreenBackdropCorner => 'มุมจอ';

  @override
  String get homeScreenBackdropTop => 'ด้านบน';

  @override
  String get detailsScreenBackdrop => 'ภาพพื้นหลังหน้ารายละเอียด';

  @override
  String get shuffleBackdrops => 'สุ่มลำดับภาพพื้นหลัง';

  @override
  String get shuffleBackdropsDescription =>
      'แสดงภาพพื้นหลังตามลำดับของเซิร์ฟเวอร์หรือแบบสุ่ม';

  @override
  String get backdropDuration => 'ระยะเวลาแสดงภาพพื้นหลัง';

  @override
  String get detailsBackdropSize => 'ขนาดภาพพื้นหลัง';

  @override
  String get detailsBackdropFullScreen => 'เต็มหน้าจอ';

  @override
  String get detailsBackdropFit => 'พอดี';

  @override
  String get libraryBackdrops => 'ภาพพื้นหลังคลังสื่อ';

  @override
  String get playbackInfoChannel => 'ช่อง';

  @override
  String get playbackInfoProgram => 'รายการ';

  @override
  String get playbackInfoWhy => 'สาเหตุ';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'การตรวจสอบความเข้ากันได้ของเซิร์ฟเวอร์';

  @override
  String get playbackInfoBitrateUnavailable => 'ไม่มีข้อมูลบิตเรต';

  @override
  String get playbackInfoQualityLimit => 'ขีดจำกัดคุณภาพ';

  @override
  String get playbackInfoFrameRate => 'เฟรมเรต';

  @override
  String get playbackInfoDelivery => 'วิธีการส่ง';

  @override
  String get playbackInfoFile => 'ไฟล์';

  @override
  String get playbackInfoTechnical => 'ข้อมูลทางเทคนิค';

  @override
  String get playbackInfoDevice => 'อุปกรณ์';

  @override
  String get playbackInfoAudioRoute => 'เส้นทางเสียง';

  @override
  String get playbackInfoSurround51 => 'เสียงรอบทิศทาง 5.1';

  @override
  String get playbackInfoSurround71 => 'เสียงรอบทิศทาง 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count แชนเนล';
  }

  @override
  String get playbackInfoBurnedIn => 'ฝังลงในวิดีโอโดยเซิร์ฟเวอร์';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (ต้นฉบับ $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (แปลงจาก $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, แปลงจาก $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'กำลังเล่นไฟล์ต้นฉบับตามเดิม.';

  @override
  String get playbackInfoNoteDirectStream =>
      'เซิร์ฟเวอร์กำลังจัดรูปแบบไฟล์ใหม่โดยไม่แปลงรหัส.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'เซิร์ฟเวอร์กำลังส่งต่อช่องรายการนี้โดยไม่แปลงรหัส.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ส่วนหัวสตรีม';

  @override
  String get playbackInfoRateSourceMeasured => 'ค่าที่วัดได้';

  @override
  String get playbackInfoRateSourceServer => 'เซิร์ฟเวอร์';

  @override
  String get playbackInfoServerFrameRate => 'เฟรมเรตจากเซิร์ฟเวอร์';

  @override
  String get playbackInfoScan => 'การสแกน';

  @override
  String get playbackInfoProgressive => 'โปรเกรสซีฟ';

  @override
  String get playbackInfoInterlaced => 'อินเทอร์เลซ';

  @override
  String get playbackInfoRepeatedFields => 'เทเลซีน (ฟิลด์ซ้ำ)';

  @override
  String get playbackInfoHdmiOutput => 'เอาต์พุต HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'การปรับอัตรารีเฟรช';

  @override
  String get playbackInfoAudioOutput => 'เอาต์พุต';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'ส่งผ่านโดยตรง ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'ถอดรหัสแล้ว ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'เซิร์ฟเวอร์กำลังแปลงวิดีโอเพื่อให้อุปกรณ์นี้เล่นได้.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'เซิร์ฟเวอร์กำลังแปลงเสียงเพื่อให้อุปกรณ์นี้เล่นได้.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'เซิร์ฟเวอร์กำลังแปลงวิดีโอและเสียงเพื่อให้อุปกรณ์นี้เล่นได้.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'เซิร์ฟเวอร์กำลังแปลงไฟล์นี้เพื่อให้อุปกรณ์นี้เล่นได้.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'เซิร์ฟเวอร์กำลังแปลงรหัสวิดีโอเพื่อไม่ให้เกินขีดจำกัดการสตรีม.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'เซิร์ฟเวอร์กำลังแปลงรหัสเสียงเพื่อไม่ให้เกินขีดจำกัดการสตรีม.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'เซิร์ฟเวอร์กำลังแปลงรหัสวิดีโอและเสียงเพื่อไม่ให้เกินขีดจำกัดการสตรีม.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'เซิร์ฟเวอร์กำลังแปลงรหัสไฟล์นี้เพื่อไม่ให้เกินขีดจำกัดการสตรีม.';

  @override
  String get playbackInfoNoteOffline => 'กำลังเล่นสำเนาที่ดาวน์โหลดไว้.';

  @override
  String get playbackInfoWhyForced => 'บังคับแปลงรหัสในการตั้งค่า';

  @override
  String get playbackInfoWhyBitrate => 'บิตเรตสูงกว่าขีดจำกัดการสตรีม';

  @override
  String get playbackInfoWhyContainer =>
      'อุปกรณ์นี้ไม่สามารถเล่นไฟล์ประเภทนี้ได้';

  @override
  String get playbackInfoWhyVideo =>
      'อุปกรณ์นี้ไม่สามารถเล่นรูปแบบวิดีโอนี้ได้';

  @override
  String get playbackInfoWhyHdr => 'อุปกรณ์นี้ไม่รองรับรูปแบบ HDR นี้';

  @override
  String get playbackInfoWhyAudio => 'อุปกรณ์นี้ไม่สามารถเล่นรูปแบบเสียงนี้ได้';

  @override
  String get playbackInfoWhySubtitles => 'กำลังฝังคำบรรยายลงในภาพวิดีโอ';

  @override
  String get playbackInfoWhyOther => 'ไม่สามารถเล่นไฟล์โดยตรงได้';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate สูงกว่าขีดจำกัดการสตรีมที่ $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'อุปกรณ์นี้ไม่สามารถเปิดไฟล์ $container ได้';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอ $codec ได้';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'เซิร์ฟเวอร์ไม่สามารถตรวจสอบโปรไฟล์ $codec ของสตรีมนี้ได้.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอ $codec $profile ได้';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอ $codec ระดับ $level ได้';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอ $bits บิตได้';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอ $resolution ได้';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอ $fps fps ได้';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอแบบอินเทอร์เลซได้';

  @override
  String get playbackInfoWhyAnamorphic =>
      'อุปกรณ์นี้ไม่สามารถเล่นวิดีโอแบบแอนามอร์ฟิกได้';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'อุปกรณ์นี้ไม่รองรับการแสดงผล $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นเสียง $format ได้';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'อุปกรณ์นี้ไม่สามารถเล่น $fullFormat ได้';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นเสียงแบบ $channels ได้';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นเสียง $rate kHz ได้';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'อุปกรณ์นี้ไม่สามารถเล่นเสียง $bits บิตได้';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'แทร็กเสียงอยู่ในไฟล์แยก';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'อุปกรณ์นี้เล่นได้เฉพาะแทร็กเสียงแรกเท่านั้น';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'คำบรรยาย $format กำลังถูกฝังลงในวิดีโอ';
  }

  @override
  String get playbackInfoDroppedFrames => 'เฟรมที่ตก';

  @override
  String get playFromServer => 'เล่นจากเซิร์ฟเวอร์';

  @override
  String get settingsApplePlayerUi => 'เครื่องเล่นวิดีโอ';

  @override
  String get settingsApplePlayerUiStandard => 'มาตรฐาน';

  @override
  String get settingsApplePlayerUiNative => 'สไตล์ Apple แบบเนทีฟ';

  @override
  String get playerTransportPosition => 'ปุ่มเล่น';

  @override
  String get playerTransportPositionDescription =>
      'แสดงปุ่มเล่น ข้าม และเลื่อนตำแหน่งตรงกลางวิดีโอหรือติดไว้ที่แถบด้านล่าง';

  @override
  String get playerTransportOnScreen => 'บนหน้าจอ';

  @override
  String get playerTransportDocked => 'ติดขอบล่าง';

  @override
  String get incompleteRecording => 'ไม่สมบูรณ์';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded จาก $expected นาที';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'กำหนดบันทึกรอบฉบับสมบูรณ์ $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'บันทึกฉบับสมบูรณ์แล้วเมื่อ $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'ไม่พบรอบออกอากาศที่สมบูรณ์';

  @override
  String get keepAsComplete => 'ตั้งเป็นสมบูรณ์';

  @override
  String get keptAsComplete => 'ทำเครื่องหมายว่าเสร็จสมบูรณ์แล้ว';

  @override
  String get unableToKeepAsComplete =>
      'ไม่สามารถทำเครื่องหมายว่าเสร็จสมบูรณ์ได้';

  @override
  String recordPromptTitle(String name) {
    return 'บันทึกรายการ $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'รายการนี้เริ่มไปแล้ว $minutes นาที ทำให้บันทึกช่วงต้นไม่ทัน',
      one: 'รายการนี้เริ่มไปแล้ว 1 นาที ทำให้บันทึกช่วงต้นไม่ทัน',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'บันทึกรายการรอบที่กำลังจะออกอากาศด้วยเพื่อให้ได้รายการที่บันทึกครบถ้วนหรือไม่?';

  @override
  String get recordPromptSearchLater =>
      'บันทึกรายการที่ออกอากาศในอนาคตโดยอัตโนมัติเมื่อพบด้วย เพื่อให้บันทึกได้ครบถ้วนหรือไม่?';

  @override
  String get recordPromptNow => 'ตอนนี้';

  @override
  String get recordPromptLater => 'รอบออกอากาศถัดไป';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ออกอากาศไปแล้ว $minutes นาที',
      one: 'ออกอากาศไปแล้ว 1 นาที',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'จับคู่จากชื่อเรื่องและคำอธิบายเท่านั้น ควรตรวจสอบว่าเป็นรายการเดียวกัน.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'คำอธิบายต่างกัน นี่อาจเป็นรายการอื่น.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'ตอนเดียวกัน (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'ตั้งเวลาบันทึกรายการไว้แล้ว';

  @override
  String get recordPromptTomorrow => 'พรุ่งนี้';

  @override
  String get recordNowOnly => 'บันทึกรายการเฉพาะตอนนี้';

  @override
  String recordNowAnd(String when) {
    return 'บันทึกรายการตอนนี้และ $when';
  }

  @override
  String get recordNowAndLater => 'บันทึกรายการตอนนี้และรอบออกอากาศถัดไป';

  @override
  String recordOnlyLater(String when) {
    return 'บันทึกรายการเฉพาะ $when';
  }

  @override
  String get recordLaterShowingOnly => 'บันทึกรายการเฉพาะรอบออกอากาศถัดไป';

  @override
  String get laterShowingOnlyRequested => 'จะบันทึกรายการรอบออกอากาศถัดไป.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'ไม่สามารถขอตั้งบันทึกรอบฉายในอนาคตได้ จึงจะไม่มีการบันทึกรายการ.';

  @override
  String get laterShowingRequested =>
      'เริ่มการบันทึกแล้ว ระบบจะบันทึกรอบออกอากาศถัดไปให้ด้วย.';

  @override
  String get unableToRequestLaterShowing =>
      'เริ่มการบันทึกแล้ว แต่ขอตั้งบันทึกรอบออกอากาศถัดไปไม่สำเร็จ.';

  @override
  String get siloCodeSignIn => 'เข้าสู่ระบบด้วยรหัส';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'สแกนรหัส QR ด้วยโทรศัพท์ หรือไปที่ $address บนอุปกรณ์ที่เข้าสู่ระบบอยู่ จากนั้นกรอกรหัสนี้:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'กรอกรหัสนี้ใน Silo บนอุปกรณ์ที่คุณเข้าสู่ระบบอยู่:';

  @override
  String get siloCodeSignInOpened =>
      'พบรหัสแล้ว อนุมัติการเข้าสู่ระบบบนอุปกรณ์อีกเครื่องของคุณ.';

  @override
  String get siloCodeSignInDenied => 'การเข้าสู่ระบบนี้ถูกปฏิเสธ.';

  @override
  String get siloCodeSignInNewCode => 'รับรหัสใหม่';

  @override
  String get siloCodeSignInOff => 'เซิร์ฟเวอร์นี้ปิดการเข้าสู่ระบบด้วยรหัสไว้.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'บัญชีนี้ใช้รหัสผ่านชั่วคราว เข้าสู่ระบบด้วยรหัสผ่านหนึ่งครั้งเพื่อเปลี่ยนรหัสผ่าน.';

  @override
  String get siloApproveSignIn => 'อนุมัติการเข้าสู่ระบบ';

  @override
  String get siloApproveSignInHint => 'รหัสที่แสดงบนอุปกรณ์อีกเครื่อง';

  @override
  String get siloApproveSignInApprove => 'อนุมัติ';

  @override
  String get siloApproveSignInDone =>
      'อนุมัติแล้ว อุปกรณ์อีกเครื่องกำลังเข้าสู่ระบบ.';

  @override
  String get siloApproveSignInNoRequest =>
      'ไม่มีคำขอเข้าสู่ระบบที่รออยู่สำหรับรหัสนี้ ตรวจสอบอีกครั้ง หรือรับรหัสใหม่บนอุปกรณ์อีกเครื่อง.';

  @override
  String get siloNativeOfferTitle => 'เชื่อมต่อกับ Silo โดยตรงหรือไม่?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'ที่อยู่นี้เป็นบริการที่รองรับ Jellyfin ของ $serverName โดย Moonfin สามารถเชื่อมต่อกับ Silo โดยตรงได้ที่ $address พร้อมฟีเจอร์เฉพาะของ Silo.';
  }

  @override
  String get siloNativeOfferUse => 'ใช้ Silo';

  @override
  String get siloNativeOfferKeep => 'ใช้ Jellyfin ต่อ';

  @override
  String get siloAppUpdateRequired =>
      'เซิร์ฟเวอร์ Silo นี้ต้องใช้ Moonfin เวอร์ชันใหม่กว่า. อัปเดต Moonfin เพื่อใช้งาน.';

  @override
  String get siloServerUpdateRequired =>
      'เซิร์ฟเวอร์ Silo นี้เก่าเกินไปสำหรับ Moonfin เวอร์ชันนี้. อัปเดต Silo เพื่อใช้งาน.';

  @override
  String get siloTooManyAttempts => 'พยายามมากเกินไป ลองอีกครั้งภายหลัง.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'ลองผิดหลายครั้งเกินไป ลองอีกครั้งใน $wait.';
  }

  @override
  String get siloServerBusy =>
      'เซิร์ฟเวอร์ไม่ว่างหรือกำลังเริ่มต้นทำงาน. ลองอีกครั้งภายหลัง.';

  @override
  String siloServerBusyWait(String wait) {
    return 'เซิร์ฟเวอร์ไม่ว่างหรือกำลังเริ่มต้นทำงาน. ลองอีกครั้งใน $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วินาที',
      one: '1 วินาที',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'ไม่สามารถเล่นบนเซิร์ฟเวอร์ Silo นี้ได้.';

  @override
  String get siloPlaybackUpdateRequired =>
      'เซิร์ฟเวอร์ Silo นี้ต้องใช้ Moonfin เวอร์ชันใหม่กว่าจึงจะเล่นได้.';

  @override
  String get siloPlaybackEndedOnServer => 'การเล่นถูกยุติบนเซิร์ฟเวอร์ Silo.';

  @override
  String get siloPlaybackStoppedOnServer => 'การเล่นถูกหยุดบนเซิร์ฟเวอร์ Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN สำหรับ $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'ปลดล็อก';

  @override
  String get siloPinRemember => 'จดจำ PIN บนอุปกรณ์นี้';

  @override
  String get siloPinWrong => 'PIN ไม่ถูกต้อง.';

  @override
  String get siloPinLocked => 'กรอก PIN ผิดมากเกินไป ลองอีกครั้งภายหลัง.';

  @override
  String siloPinLockedWait(String wait) {
    return 'กรอก PIN ผิดมากเกินไป ลองอีกครั้งใน $wait.';
  }

  @override
  String get siloPinFailed => 'ไม่สามารถตรวจสอบ PIN ได้ ลองอีกครั้ง.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ตัวอย่าง',
      one: '1 ตัวอย่าง',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ตัวอย่าง $number';
  }

  @override
  String get subtitled => 'มีคำบรรยาย';

  @override
  String get rommAccount => 'บัญชี RomM';

  @override
  String get rommAccountIntro =>
      'เชื่อมโยงบัญชี RomM ของคุณเพื่อเล่นจากคลัง RomM ของคุณและเก็บข้อมูลเซฟไว้ใน RomM.';

  @override
  String get rommLinkAccount => 'เชื่อมโยงบัญชี RomM';

  @override
  String get rommLinkInstructions =>
      'เข้าสู่ระบบ RomM แล้วกรอกรหัสนี้เพื่อเชื่อมโยงบัญชีของคุณ.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'สแกนรหัส QR ด้วยโทรศัพท์ หรือไปที่ $url';
  }

  @override
  String get rommOpen => 'เปิด RomM';

  @override
  String get rommWaitingForApproval => 'กำลังรอคุณอนุมัติรหัสใน RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'เชื่อมต่อในชื่อ $username';
  }

  @override
  String get rommLinked => 'เชื่อมโยงบัญชี RomM ของคุณแล้ว.';

  @override
  String get rommUnlinkNote =>
      'การยกเลิกการเชื่อมโยงจะทำให้ Moonfin หยุดใช้คีย์ RomM ของคุณ โดยคีย์จะยังคงอยู่ใน RomM จนกว่าคุณจะลบออกจากโทเค็น API ใน RomM.';

  @override
  String get rommUnlink => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get rommLinkExpired =>
      'รหัสหมดอายุก่อนได้รับการอนุมัติ เชื่อมโยงอีกครั้งเพื่อรับรหัสใหม่.';

  @override
  String get rommLinkDenied => 'การเชื่อมโยงถูกปฏิเสธใน RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin ไม่สามารถเชื่อมต่อกับ RomM ได้ ลองอีกครั้งในอีกสักครู่.';

  @override
  String get rommNotAvailable => 'เซิร์ฟเวอร์นี้ไม่มีคลัง RomM.';

  @override
  String get rommAccountLoadFailed => 'ไม่สามารถโหลดบัญชี RomM ของคุณได้.';

  @override
  String get reviews => 'รีวิว';

  @override
  String get detailSectionReviews => 'รีวิว';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รีวิว',
      one: '1 รีวิว',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'อ่านบน TMDB';

  @override
  String get addServerButtonSubtitle =>
      'ด้วยที่อยู่เซิร์ฟเวอร์ หรือบัญชี Plex หรือ Emby Connect';

  @override
  String get addServerChooseHow => 'เลือกวิธีที่ต้องการเชื่อมต่อ.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby หรือ Silo บนเครือข่ายของคุณหรือออนไลน์';

  @override
  String get addServerPlexChoice => 'ใช้บัญชี Plex ของคุณเพื่อค้นหาเซิร์ฟเวอร์';

  @override
  String get addServerAddressHelp =>
      'ที่อยู่เดียวกับที่ใช้เปิดในเบราว์เซอร์ โดยรวมหมายเลขพอร์ตด้วย.';

  @override
  String get addServerDetectNote =>
      'ใช้ได้กับ Jellyfin, Emby และ Silo. ที่อยู่ Plex จะเปิดหน้าเข้าสู่ระบบของ Plex.';

  @override
  String addServerChecking(String address) {
    return 'กำลังตรวจสอบ $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'ตรวจสอบที่อยู่และพอร์ต รวมถึงตรวจสอบว่าเซิร์ฟเวอร์กำลังทำงานอยู่.';

  @override
  String get addServerFound => 'พบเซิร์ฟเวอร์แล้ว';

  @override
  String get addServerFoundNote => 'ดำเนินการต่อเพื่อเลือกผู้ที่จะเข้าสู่ระบบ.';

  @override
  String get addServerUseDifferentAddress => 'ใช้ที่อยู่อื่น';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ศิลปิน $count ราย',
      one: 'ศิลปิน 1 ราย',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เพลง',
      one: '1 เพลง',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เพลย์ลิสต์',
      one: '1 เพลย์ลิสต์',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เล่น $count ครั้ง',
      one: 'เล่น 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'ศิลปินทั้งหมด';

  @override
  String get libraryZToA => 'Z ถึง A';

  @override
  String get musicSortYear => 'ปี';

  @override
  String get musicFilter => 'กรอง';

  @override
  String get musicGenreFilterTitle => 'กรองตามประเภท';

  @override
  String get openAlbum => 'เปิดอัลบั้ม';

  @override
  String get openPlaylist => 'เปิดเพลย์ลิสต์';

  @override
  String get allSongsAToZ => 'เพลงทั้งหมด A ถึง Z';

  @override
  String get musicMix => 'มิกซ์';

  @override
  String get musicMixEverything => 'ทั้งหมด';

  @override
  String get musicMixEverythingSubtitle => 'สุ่มเพลง 300 เพลง';

  @override
  String get mostPlayed => 'เล่นบ่อยที่สุด';

  @override
  String get musicMixMostPlayedSubtitle => '100 อันดับยอดนิยมของคุณ';

  @override
  String get musicMixFreshArrivals => 'เพลงมาใหม่';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 เพลงใหม่ล่าสุด';

  @override
  String get musicMixRediscover => 'ย้อนฟังเพลงโปรด';

  @override
  String get musicMixRediscoverSubtitle => 'รายการโปรดที่คุณไม่ได้เล่นมานาน';

  @override
  String get musicSortMostAlbums => 'อัลบั้มมากที่สุด';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'เล่มที่ $index จาก $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รายการโปรด $count รายการ',
      one: 'รายการโปรด 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z ถึง A';

  @override
  String get bookSortMostTitles => 'รายการมากที่สุด';

  @override
  String get bookSurpriseMe => 'สุ่มเลือกให้เลย';

  @override
  String get bookShuffleAudiobooks => 'สุ่มเล่นหนังสือเสียง';

  @override
  String get bookStartReading => 'เริ่มอ่าน';

  @override
  String get bookOtherBooks => 'หนังสืออื่น ๆ';

  @override
  String get bookDiscoverSearchBooks => 'ค้นหาใน Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'ค้นหาใน LibriVox';

  @override
  String get bookDiscoverFeatured => 'รายการเด่น';

  @override
  String get bookReaderControlsAutoHide => 'ซ่อนส่วนควบคุมอัตโนมัติ';

  @override
  String get bookReaderControlsStayVisible => 'แสดงส่วนควบคุมไว้ตลอด';

  @override
  String get settingsLivePreview => 'ตัวอย่างสด';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'แสดงในตัวอย่าง $screen';
  }

  @override
  String get settingsPreviewNotShown => 'ไม่แสดงในตัวอย่าง';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'อัลบั้ม ศิลปิน และเพลย์ลิสต์เสียงถูกปิดอยู่ทั้งหมด หากต้องการแสดง ให้ไปที่เมนูแถว เปิด $group ภายใต้ $disabled แล้วเปิดใช้งาน.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'หากต้องการแสดงอัลบั้ม ศิลปิน หรือเพลย์ลิสต์เสียงบนหน้าแรก ให้เปิด $setting ก่อน จากนั้นไปที่เมนูแถว เปิด $group ภายใต้ $disabled แล้วเปิดใช้งานรายการที่ต้องการ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'แถวคอลเลกชันปิดอยู่ หากต้องการแสดง ให้ไปที่หน้าแถว เปิด $group ใต้ $disabled แล้วเปิดใช้งาน.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'หากต้องการแสดงแถวคอลเลกชันบนหน้าแรก ให้เปิดใช้งาน $setting ก่อน จากนั้นไปที่หน้าแถว เปิด $group ใต้ $disabled แล้วเปิดใช้งาน.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'โหมดเด็กจะซ่อนแถวเหล่านี้จากหน้าแรก การตั้งค่านี้จึงไม่มีผล.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'เปิดแถวใน \'แถว\' ภายใต้ $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'เปิด $setting จากนั้นเปิดแถวใน \'แถว\'';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'โหมดเด็กจะซ่อนรายการนี้จากหน้าแรก';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'ไม่มีเพลงที่จะแสดง หน้าแรกจึงซ่อนแถวเหล่านี้ไว้.';

  @override
  String get settingsPreviewRowsEmpty =>
      'ไม่มีรายการให้แสดงในแถวเหล่านี้ หน้าแรกจึงซ่อนไว้.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'ไม่มีคอลเลกชันที่จะแสดง หน้าแรกจึงซ่อนแถวนี้ไว้.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'การตั้งค่านี้มีผลเฉพาะแถวของคอลเลกชันเดี่ยวที่เพิ่มไว้ในหน้าแถวเท่านั้น แถวคอลเลกชันจะยังเหมือนเดิม.';

  @override
  String get settingsPreviewSaved => 'บันทึกแล้ว';

  @override
  String get smartSearch => 'ค้นหาอัจฉริยะ';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'ค้นหาอัจฉริยะบน $seerr';
  }

  @override
  String get calendar => 'ปฏิทิน';

  @override
  String get showCalendarButton => 'แสดงปุ่มปฏิทิน';

  @override
  String get showCalendarButtonSubtitle =>
      'แสดงปฏิทินตอนและภาพยนตร์ที่กำลังจะมาถึงในแถบนำทาง';

  @override
  String get calendarFullCalendar => 'ปฏิทินแบบเต็ม';

  @override
  String get calendarUpcoming => 'กำลังจะมา';

  @override
  String get calendarRecentlyAired => 'ออกอากาศล่าสุด';

  @override
  String get calendarRemindMe => 'เตือนฉัน';

  @override
  String get calendarReminderSet => 'ตั้งเตือนแล้ว';

  @override
  String get calendarReminderFailed => 'บันทึกการแจ้งเตือนไม่สำเร็จ';

  @override
  String get calendarReadyToWatch => 'พร้อมรับชม';

  @override
  String get calendarComingUpThisWeek => 'กำลังจะมาถึงสัปดาห์นี้';

  @override
  String get calendarNothingUpcoming => 'ไม่มีรายการที่กำลังจะมาถึง';

  @override
  String get calendarNothingRecent => 'ไม่มีรายการออกอากาศในช่วงที่ผ่านมา';

  @override
  String get calendarEmptyDay => 'ไม่มีรายการในวันนี้';

  @override
  String get calendarStartsIn => 'เริ่มใน';

  @override
  String get calendarUnitDays => 'วัน';

  @override
  String get calendarUnitHours => 'ชั่วโมง';

  @override
  String get calendarUnitMinutes => 'นาที';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day เวลา $time';
  }

  @override
  String get calendarAllDay => 'ทั้งวัน';

  @override
  String get calendarBadgeSeriesPremiere => 'ตอนแรกของซีรีส์';

  @override
  String get calendarBadgeSeasonPremiere => 'ซีซันใหม่';

  @override
  String get calendarBadgeSeasonFinale => 'ตอนจบ';

  @override
  String get calendarBadgeMidseasonFinale => 'ตอนจบครึ่งซีซัน';

  @override
  String get calendarBadgeSeriesFinale => 'ตอนจบซีรีส์';

  @override
  String get calendarBadgeNew => 'ใหม่';

  @override
  String get calendarStatusInLibrary => 'ในคลังสื่อ';

  @override
  String get calendarNotMonitored => 'ไม่ได้ติดตาม';

  @override
  String get calendarMovieDetails => 'รายละเอียดภาพยนตร์';

  @override
  String get calendarProblemAdminsOnly =>
      'ปฏิทินจำกัดสิทธิ์ไว้เฉพาะผู้ดูแลระบบบนเซิร์ฟเวอร์นี้.';

  @override
  String get calendarProblemNeedsSeerr =>
      'ผู้ดูแลระบบต้องเข้าสู่ระบบ Seerr ใน Moonfin ก่อนจึงจะโหลดปฏิทินได้.';

  @override
  String get calendarProblemNotConfigured =>
      'ยังไม่ได้เชื่อมต่อเซิร์ฟเวอร์ Sonarr หรือ Radarr.';

  @override
  String get calendarProblemFailed => 'ไม่สามารถโหลดปฏิทินได้.';

  @override
  String get calendarSettingsSubtitle => 'รูปแบบ ตัวกรอง และการทำงานของปฏิทิน';

  @override
  String get calendarSettingsView => 'ดู';

  @override
  String get calendarSettingsStyle => 'รูปแบบปฏิทิน';

  @override
  String get calendarSettingsStyleDescription =>
      'หน้าที่ปุ่มปฏิทินจะเปิดขึ้น โดยทั้งสองแบบสามารถกดปุ่มเดียวเพื่อดูแบบเต็มเดือนได้.';

  @override
  String get calendarSettingsStyleAgenda => 'กำหนดการ';

  @override
  String get calendarSettingsStyleCountdown => 'นับถอยหลัง';

  @override
  String get calendarSettingsWeekStart => 'วันเริ่มต้นสัปดาห์';

  @override
  String get calendarSettingsWhatShows => 'รายการที่แสดง';

  @override
  String get calendarSettingsScope => 'แสดง';

  @override
  String get calendarSettingsScopeDescription =>
      'ซีรีส์ของฉันจะแสดงเฉพาะซีรีส์ที่คุณเพิ่มเป็นรายการโปรดหรือเริ่มดูแล้ว';

  @override
  String get calendarSettingsScopeEverything => 'ทั้งหมด';

  @override
  String get calendarSettingsScopeMyShows => 'ซีรีส์ของฉัน';

  @override
  String get calendarSettingsUnmonitored => 'รวมรายการที่ไม่ได้ติดตาม';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'แสดงตอนและภาพยนตร์ที่ไม่ได้ตั้งให้ Sonarr และ Radarr ดาวน์โหลดด้วย';

  @override
  String get calendarSettingsSpecials => 'พิเศษ';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'ตอนในซีซัน 0 เช่น ตอนพิเศษและรายการช่วงวันหยุด';

  @override
  String get calendarSettingsBadges => 'ป้ายกำกับตอนแรกและตอนจบ';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'แสดงป้ายตอนเปิดตัว ตอนจบ และซีซันใหม่';

  @override
  String get calendarSettingsColorBy => 'กำหนดสีตาม';

  @override
  String get calendarSettingsColorByDescription =>
      'ประเภทจะแยกตอนออกจากภาพยนตร์ ส่วนสถานะจะแสดงว่ามีในคลังสื่อ กำลังจะมา หรือยังไม่มี.';

  @override
  String get calendarSettingsColorByType => 'พิมพ์';

  @override
  String get calendarSettingsImageType => 'ภาพบนการ์ด';

  @override
  String get calendarSettingsImageTypeDescription => 'ภาพปกบนแถวนับถอยหลัง';

  @override
  String get calendarSettingsSpoilerSafe => 'ป้องกันสปอยล์';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'ซ่อนชื่อตอนและภาพนิ่งของซีรีส์ที่คุณยังดูไม่ถึง';

  @override
  String get calendarSettingsActions => 'การดำเนินการ';

  @override
  String get calendarSettingsSelectAction => 'เมื่อเลือกรายการ';

  @override
  String get calendarSettingsSelectActionDescription =>
      'การทำงานเมื่อกด OK หรือแตะรายการที่มีอยู่ในคลังสื่อแล้ว';

  @override
  String get calendarSettingsSelectDetails => 'เปิดรายละเอียด';

  @override
  String get calendarSettingsSelectPlay => 'เล่นเมื่อมีในคลังสื่อ';

  @override
  String get calendarSettingsRequestButton => 'ปุ่มขอเพิ่ม';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'แสดงปุ่มขอเพิ่มของ Seerr บนภาพยนตร์และซีซันที่ยังไม่มี';

  @override
  String get calendarSettingsReminders => 'การเตือนความจำ';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'แสดงปุ่มเตือนฉัน เพื่อส่งการแจ้งเตือนเมื่อมีรายการเพิ่มเข้ามาในคลังสื่อของคุณ';

  @override
  String get calendarRowSeeAll => 'การ์ดดูทั้งหมด';

  @override
  String get calendarRowSeeAllSubtitle =>
      'ปิดท้ายแถวที่กำลังจะมาถึงด้วยการ์ดสำหรับเปิดปฏิทิน';

  @override
  String get showNextAirDate => 'แสดงวันออกอากาศตอนถัดไปเมื่อจบตอน';

  @override
  String get showNextAirDateSubtitle =>
      'เมื่อตอนถัดไปยังไม่อยู่ในคลังสื่อ การ์ดท้ายตอนจะแสดงวันที่ออกอากาศ';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'ปลดล็อก After Hours แล้ว';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กดอีก $count ครั้ง',
      one: 'กดอีก 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แตะอีก $count ครั้ง',
      one: 'แตะอีก 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'เล่น';

  @override
  String get afterHoursLeaderboards => 'ตารางอันดับ';

  @override
  String get afterHoursTop3 => '3 อันดับสูงสุด';

  @override
  String afterHoursScoresFrom(String server) {
    return 'คะแนนจาก $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'คะแนนบนอุปกรณ์นี้';

  @override
  String get afterHoursGameOver => 'จบเกม';

  @override
  String afterHoursNewRank(int rank) {
    return 'ติดอันดับ #$rank ใหม่บนตาราง';
  }

  @override
  String get afterHoursPlayAgain => 'เล่นอีกครั้ง';

  @override
  String get afterHoursBackToArcade => 'กลับไปที่อาร์เคด';

  @override
  String get afterHoursArcade => 'อาร์เคด';

  @override
  String get afterHoursLandscapeNote => 'หมุนเป็นแนวนอนขณะเล่น';

  @override
  String get afterHoursTouch => 'สัมผัส';

  @override
  String get afterHoursNewTag => 'ใหม่';

  @override
  String get afterHoursNoScores => 'ยังไม่มีคะแนน';

  @override
  String get afterHoursPerfect => 'เพอร์เฟกต์';

  @override
  String get afterHoursBoxSet => 'บ็อกซ์เซต';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre => 'เกมวิ่งไม่รู้จบแบบสลับแรงโน้มถ่วง';

  @override
  String get afterHoursBufferRunPitch =>
      'นักวิ่งจากหน้าโหลดได้มีที่ไปเสียที กระโดดสองชั้นเพื่อพลิกแรงโน้มถ่วงขึ้นไปบนเพดาน.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK กระโดด กดซ้ำกลางอากาศเพื่อสลับฝั่ง ลงเพื่อสไลด์ บนเพดานปุ่มขึ้นและลงจะสลับกัน.';

  @override
  String get afterHoursBufferRunTouch =>
      'แตะเพื่อกระโดด แตะอีกครั้งกลางอากาศเพื่อพลิกตัว ปัดเข้าหาฝั่งที่วิ่งอยู่เพื่อสไลด์.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'เกมวิ่ง 3 เลน';

  @override
  String get afterHoursFastForwardPitch =>
      'วิ่งซิ่งผ่าน 3 ช่องทางเดินในล็อบบี้ กระโดดข้ามสิ่งกีดขวางเตี้ยๆ และจำไว้ว่ารถเข็นป๊อปคอร์นไม่หลบให้ใคร.';

  @override
  String get afterHoursFastForwardRemote =>
      'ขึ้นและลงเพื่อเปลี่ยนเลน. OK เพื่อกระโดด.';

  @override
  String get afterHoursFastForwardTouch =>
      'ปัดขึ้นหรือลงเพื่อเปลี่ยนเลน แตะเพื่อกระโดด.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'เกมเลื้อยบนตาราง';

  @override
  String get afterHoursCableCrawlPitch =>
      'บังคับสาย HDMI เลื้อยไปด้านหลังตู้ทีวีเพื่อเสียบรับสัญญาณ ทุกขีดสัญญาณจะทำให้สายยาวขึ้น.';

  @override
  String get afterHoursCableCrawlRemote =>
      'ปุ่มลูกศรเพื่อเลี้ยว. สายเคเบิลไม่เคยหยุด.';

  @override
  String get afterHoursCableCrawlTouch => 'ปัดเพื่อเลี้ยว.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'เกมวางซ้อนปุ่มเดียว';

  @override
  String get afterHoursCaseStackPitch =>
      'ซ้อนกล่อง Blu-ray จากเรื่องในคลังสื่อของคุณให้สูงเต็มชั้นวาง ส่วนที่ยื่นเกินขอบจะถูกตัดทิ้ง ต้องวางให้ตรงเป๊ะ.';

  @override
  String get afterHoursCaseStackRemote => 'กด OK เพื่อวางกล่อง.';

  @override
  String get afterHoursCaseStackTouch => 'แตะตรงไหนก็ได้เพื่อปล่อย.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'เกมตีลูกทำลายบล็อก';

  @override
  String get afterHoursPixelPurgePitch =>
      'ภาพที่เข้ารหัสพลาดจนแตกเป็นบล็อกๆ กำลังคืบคลานลงมาทีละนิดทุกวินาที เด้งปุ่มเล่นบนแถบเลื่อนเวลาเพื่อกำจัดให้หมดก่อนจะถึงแถบ.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'ปุ่มซ้ายและขวาเพื่อเลื่อนแถบเวลา ลูกบอลจะออกตัวอัตโนมัติ.';

  @override
  String get afterHoursPixelPurgeTouch => 'ลากเพื่อเลื่อนแถบเวลา.';

  @override
  String get afterHoursHowToPlay => 'วิธีเล่น';

  @override
  String get afterHoursStart => 'เริ่ม';

  @override
  String get afterHoursBackToGame => 'กลับเข้าเกม';

  @override
  String get afterHoursEnemies => 'ศัตรู';

  @override
  String get afterHoursObstacles => 'สิ่งกีดขวาง';

  @override
  String get afterHoursPowerups => 'ไอเทมเสริม';

  @override
  String get afterHoursCastShieldLine => 'โล่ที่รับการชนได้ 1 ครั้ง.';

  @override
  String get afterHoursCastPointsLine => 'ชิ้นละ 25 คะแนน.';

  @override
  String get afterHoursCastLagBat => 'ค้างคาวแล็ก';

  @override
  String get afterHoursCastLagBatLine => 'โฉบระดับศีรษะ. สไลด์หลบด้านล่าง.';

  @override
  String get afterHoursCastGremlin => 'เกรมลินภาพซ่า';

  @override
  String get afterHoursCastGremlinLine => 'เด้งมาตามพื้นหรือเพดาน. กระโดดข้าม.';

  @override
  String get afterHoursCastCable => 'ขดสายเคเบิล';

  @override
  String get afterHoursCastCableLine => 'วางเตี้ยบนพื้นหรือเพดาน. กระโดดข้าม.';

  @override
  String get afterHoursCastBanner => 'แบนเนอร์บัฟเฟอร์';

  @override
  String get afterHoursCastBannerLine =>
      'สไลด์ลอดใต้ป้าย เสาป้ายเป็นกำแพงอีกฝั่ง.';

  @override
  String get afterHoursCastSkipIntro => 'ข้ามอินโทร';

  @override
  String get afterHoursCastSkipIntroLine => 'พุ่งชนทุกอย่างพังได้นาน 3 วินาที.';

  @override
  String get afterHoursCastPopcorn => 'ป๊อปคอร์น';

  @override
  String get afterHoursCastRollingReel => 'ม้วนฟิล์มหลุด';

  @override
  String get afterHoursCastRollingReelLine =>
      'กลิ้งมาในเลนเร็วกว่าคุณวิ่ง กระโดดข้าม.';

  @override
  String get afterHoursCastUsher => 'พนักงานเดินตั๋ว';

  @override
  String get afterHoursCastUsherLine => 'เดินตรงเข้ามาแล้วเปลี่ยนเลน 1 ครั้ง.';

  @override
  String get afterHoursCastVelvetRope => 'เชือกกั้นกำมะหยี่';

  @override
  String get afterHoursCastVelvetRopeLine => 'เตี้ย กระโดดข้ามหรือเปลี่ยนเลน.';

  @override
  String get afterHoursCastPopcornCart => 'รถเข็นป๊อปคอร์น';

  @override
  String get afterHoursCastPopcornCartLine => 'สูงเกินกว่าจะกระโดด เปลี่ยนเลน.';

  @override
  String get afterHoursCastFrontRowPass => 'บัตรผ่านแถวหน้า';

  @override
  String get afterHoursCastMagnet => 'แม่เหล็ก';

  @override
  String get afterHoursCastMagnetLine => 'ดูดตั๋วจากทุกเลนนาน 8 วินาที.';

  @override
  String get afterHoursCastTicket => 'ตั๋ว';

  @override
  String get afterHoursCastBug => 'บั๊กกวนสัญญาณ';

  @override
  String get afterHoursCastBugLine => 'เคลื่อนที่ไปมาแบบสุ่ม.';

  @override
  String get afterHoursCastTangle => 'สายพันกัน';

  @override
  String get afterHoursCastTangleLine => 'ค่อยๆ ไล่ตามปลั๊กของคุณ.';

  @override
  String get afterHoursCastStatic => 'อยู่กับที่';

  @override
  String get afterHoursCastStaticLine => 'ช่องเสีย ปรากฏทุก 3 สัญญาณ.';

  @override
  String get afterHoursCastBrick => 'อะแดปเตอร์ไฟ';

  @override
  String get afterHoursCastBrickLine => 'บล็อกขนาด 2×2 โผล่มาทุก 5 สัญญาณ.';

  @override
  String get afterHoursCastGhost => 'ร่างวิญญาณ';

  @override
  String get afterHoursCastGhostLine => 'ทะลุทุกอย่างได้ 5 วินาที ยกเว้นขอบจอ.';

  @override
  String get afterHoursCastSnip => 'ตัดสาย';

  @override
  String get afterHoursCastSnipLine => 'ตัดสายเหลือครึ่งเดียวเพื่อรับโบนัส.';

  @override
  String get afterHoursCastSignal => 'สัญญาณ';

  @override
  String get afterHoursCastSignalLine => 'ได้คะแนนและเพิ่มความยาวอีก 2 ช่วง.';

  @override
  String get afterHoursCastShelfCat => 'แมวบนชั้น';

  @override
  String get afterHoursCastShelfCatLine =>
      'เขี่ยกล่องที่เลื่อนเข้ามา ทำให้กล่องนั้นเร็วขึ้น.';

  @override
  String get afterHoursCastBluCase => 'กล่อง Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'เรื่องจากคลังสื่อ ส่วนที่ล้นออกจะถูกตัดทิ้ง.';

  @override
  String get afterHoursCastSteelbook => 'กล่อง Steelbook';

  @override
  String get afterHoursCastSteelbookLine => 'มาทุก 10 กล่อง เลื่อนเร็วขึ้นมาก.';

  @override
  String get afterHoursCastPerfect => 'วางตรงเป๊ะ';

  @override
  String get afterHoursCastPerfectLine => 'วางตรงเป๊ะ กองจะกว้างขึ้นเล็กน้อย.';

  @override
  String get afterHoursCastBoxSet => 'Box Set';

  @override
  String get afterHoursCastBoxSetLine =>
      'วางตรงเป๊ะ 3 ครั้งติด จะทำให้กองกว้างขึ้นมาก.';

  @override
  String get afterHoursCastDeadPixel => 'พิกเซลเสีย';

  @override
  String get afterHoursCastDeadPixelLine =>
      'หล่นจากบล็อกที่แตก ถ้ารับไว้แถบเลื่อนจะหดลง.';

  @override
  String get afterHoursCastMacroblock => 'มาโครบล็อก';

  @override
  String get afterHoursCastMacroblockLine => 'ตี 1 ครั้งก็แตก.';

  @override
  String get afterHoursCastKeyframe => 'คีย์เฟรม';

  @override
  String get afterHoursCastKeyframeLine =>
      'ตี 3 ครั้งถึงจะแตก แล้วดรอปไอเทมเสริม.';

  @override
  String get afterHoursCastHdrLine => 'แถบเลื่อนกว้างขึ้น 2 เท่า นาน 8 วินาที.';

  @override
  String get afterHoursCastBufferNet => 'บัฟเฟอร์';

  @override
  String get afterHoursCastBufferNetLine =>
      'ตาข่ายใต้แถบเลื่อน กันพลาดได้ 1 ครั้ง.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'แตะเพื่อกระโดด แตะกลางอากาศเพื่อพลิกฝั่ง ปัดเข้าหาฝั่งที่วิ่งเพื่อสไลด์.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'กดซ้ายและขวาเพื่อขยับแถบเลื่อน.';

  @override
  String get remoteMediaNotificationTitle => 'การแจ้งเตือนการเล่นระยะไกล';

  @override
  String get remoteMediaNotificationSubtitle =>
      'แสดงแถบควบคุมสื่อของระบบเมื่อรับชมบนอุปกรณ์อื่น';

  @override
  String get remoteActivityWatching => 'กำลังดูบน Moonfin';

  @override
  String get remoteActivityListening => 'กำลังฟังบน Moonfin';

  @override
  String get clickpadSeeking => 'อนุญาตให้เลื่อนตำแหน่งด้วยคลิกแพด';

  @override
  String get clickpadSeekingDescription =>
      'กำหนดว่าจะใช้ปุ่มซ้าย ขวา และการปัดบนทัชแพดเพื่อเลื่อนตำแหน่งได้เมื่อใด มิฉะนั้นการกดหรือปัดครั้งแรกจะแสดงแถบควบคุมเท่านั้น.';

  @override
  String get clickpadSeekingControlsVisible => 'เมื่อแสดงแถบควบคุม';

  @override
  String get clickpadSeekingPausedOnly => 'เฉพาะขณะหยุดชั่วคราว';

  @override
  String get topNavbarStyle => 'รูปแบบแถบด้านบน';

  @override
  String get topNavbarStyleClassic => 'คลาสสิก';

  @override
  String get topNavbarStyleTabline => 'แท็บไลน์';

  @override
  String get topNavbarStyleAtlas => 'แอตลาส';

  @override
  String get topNavbarStyleClassicHint => 'แถบมาตรฐาน';

  @override
  String get topNavbarStyleTablineHint =>
      'แท็บข้อความพร้อมเส้นใต้ ไม่มีกรอบทรงแคปซูล';

  @override
  String get topNavbarStyleAtlasHint => 'แท็บจะเปิดแผงทางลัดและภาพประกอบ';

  @override
  String get sidebarStyle => 'รูปแบบแถบด้านข้าง';

  @override
  String get sidebarStyleClassic => 'คลาสสิก';

  @override
  String get sidebarStyleReel => 'รีล';

  @override
  String get sidebarStyleMosaic => 'โมเสก';

  @override
  String get sidebarStyleClassicHint => 'แถบด้านข้างมาตรฐาน';

  @override
  String get sidebarStyleReelHint => 'วงล้อที่หมุนเลื่อนไปยังเมนูปลายทาง';

  @override
  String get sidebarStyleMosaicHint => 'แผงช่องภาพประกอบของคลังสื่อ';

  @override
  String navContinueIn(String section) {
    return 'ดูต่อใน $section';
  }

  @override
  String navFeatured(String title) {
    return 'แนะนำ: $title';
  }

  @override
  String get navOpenMenu => 'เปิดเมนู';

  @override
  String get navReelSwipeHint => 'ปัดเพื่อหมุน แตะตรงกลางเพื่อเลือก';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'เพราะคุณชอบ $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'เพราะคุณดู';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'เพราะคุณดู $title';
  }

  @override
  String get siloSectionForYou => 'สำหรับคุณ';

  @override
  String get siloSectionHiddenGems => 'เรื่องเยี่ยมที่หลายคนมองข้าม';

  @override
  String get siloSectionHighlyRatedInLibrary => 'คะแนนสูงในคลังสื่อของคุณ';

  @override
  String get siloSectionNextInYourSeries => 'ตอนถัดไปในซีรีส์ของคุณ';

  @override
  String get siloSectionPickedFromYourHistory => 'คัดสรรจากประวัติของคุณ';

  @override
  String get siloSectionPopularOnServer => 'ยอดนิยมบนเซิร์ฟเวอร์นี้';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'รายการที่โปรไฟล์คล้ายคุณชื่นชอบ';

  @override
  String get siloSectionRandomPicks => 'สุ่มแนะนำ';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'หนังสือเสียงที่เพิ่มล่าสุด';

  @override
  String get siloSectionRecentlyAddedEbooks => 'อีบุ๊กที่เพิ่มล่าสุด';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'เพิ่มล่าสุดใน $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'มังงะที่เพิ่มล่าสุด';

  @override
  String get siloSectionRecentlyAddedMovies => 'ภาพยนตร์ที่เพิ่มล่าสุด';

  @override
  String get siloSectionRecentlyAddedTv => 'รายการทีวีที่เพิ่มล่าสุด';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'หนังสือเสียงออกใหม่ล่าสุด';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'อีบุ๊กออกใหม่ล่าสุด';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'ตอนออกใหม่ล่าสุดใน $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'ออกใหม่ล่าสุดใน $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'มังงะออกใหม่ล่าสุด';

  @override
  String get siloSectionRecentlyReleasedMovies => 'ภาพยนตร์ออกใหม่ล่าสุด';

  @override
  String get siloSectionRecommendedForYou => 'แนะนำสำหรับคุณ';

  @override
  String get siloSectionReturningShows => 'ซีรีส์ที่กลับมาฉายต่อ';

  @override
  String get siloSectionSeasonalChristmasClassics =>
      'ภาพยนตร์คริสต์มาสสุดคลาสสิก';

  @override
  String get siloSectionSeasonalChristmasComedies => 'ภาพยนตร์ตลกคริสต์มาส';

  @override
  String get siloSectionSeasonalChristmasFamily => 'คริสต์มาสสำหรับครอบครัว';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'รายการโปรดช่วงคริสต์มาส';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'คริสต์มาสสไตล์ Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'โรแมนติกคอมเมดี้คริสต์มาส';

  @override
  String get siloSectionSeasonalEasterFaith => 'เรื่องราวช่วงอีสเตอร์';

  @override
  String get siloSectionSeasonalEasterFamily => 'ภาพยนตร์อีสเตอร์';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'รายการโปรดของครอบครัว';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'คืนภาพยนตร์สำหรับครอบครัว';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'แอนิเมชันฮาโลวีน';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'ฮาโลวีนสำหรับครอบครัว';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'รายการโปรดวันฮาโลวีน';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'สยองขวัญวันฮาโลวีน';

  @override
  String get siloSectionSeasonalHalloweenTv => 'รายการทีวีวันฮาโลวีน';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'ภาพยนตร์ปีใหม่';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'การ์ตูนเช้าวันเสาร์';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'รายการโปรดเช้าวันเสาร์';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties => 'เช้าวันเสาร์ยุค 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ภาพยนตร์ไอริช';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'รายการทีวีไอริช';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'ภาพยนตร์ฟอร์มยักษ์รับฤดูร้อน';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'ภาพยนตร์ฤดูร้อนสุดคลาสสิก';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'ย้อนวันวานฤดูร้อน';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'ภาพยนตร์วันขอบคุณพระเจ้า';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'รายการโปรดสุดอบอุ่นใจ';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'รายการโปรดวันวาเลนไทน์';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'เรื่องรักสุดคลาสสิก';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'ดราม่าโรแมนติก';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'รอมคอมวันวาเลนไทน์';

  @override
  String get siloSectionSeasonalPicks => 'คัดสรรตามฤดูกาล';

  @override
  String siloSectionTopGenre(String genre) {
    return '$genre ยอดนิยม';
  }

  @override
  String get siloSectionTopPicksToday => 'รายการแนะนำวันนี้';

  @override
  String get siloSectionTopRated => 'คะแนนสูงสุด';

  @override
  String get siloSectionTopRatedMovies => 'ภาพยนตร์คะแนนสูงสุด';

  @override
  String get siloSectionTopRatedTv => 'รายการทีวีคะแนนสูงสุด';

  @override
  String get siloSectionTrendingOnServer => 'กำลังมาแรงบนเซิร์ฟเวอร์';

  @override
  String get siloSectionTrendingThisWeek => 'กำลังมาแรงสัปดาห์นี้';

  @override
  String get recordingsScopeMine => 'ของฉัน';

  @override
  String get recordingsScopeEveryone => 'ทุกคน';

  @override
  String get myRecordings => 'รายการที่บันทึกของฉัน';

  @override
  String get myRecordingsEmpty => 'รายการที่คุณตั้งเวลาบันทึกไว้จะแสดงที่นี่.';

  @override
  String get addToMyRecordings => 'เพิ่มไปยังรายการที่บันทึกของฉัน';

  @override
  String get addedToMyRecordings => 'เพิ่มไปยังรายการที่บันทึกของฉันแล้ว';

  @override
  String get addSeriesToMyRecordings => 'เพิ่มซีรีส์ไปยังรายการที่บันทึกของฉัน';

  @override
  String ownerRecordingOne(String name) {
    return '$name กำลังบันทึกรายการนี้';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first และ $second กำลังบันทึกรายการนี้';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้ใช้คนอื่นอีก $count คนกำลังบันทึกรายการนี้',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name กำลังรอรายการนี้อยู่เช่นกัน';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first และ $second กำลังรอรายการนี้อยู่เช่นกัน';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้ใช้คนอื่นอีก $count คนกำลังรอรายการนี้เช่นกัน',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name มีรายการนี้ในรายการที่บันทึกของฉันเช่นกัน การยกเลิกจะหยุดการบันทึกสำหรับทุกคน.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first และ $second มีรายการนี้ในรายการที่บันทึกของฉันเช่นกัน การยกเลิกจะหยุดการบันทึกสำหรับทุกคน.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ผู้ใช้คนอื่นอีก $count คนมีรายการนี้อยู่ใน “รายการที่บันทึกของฉัน” เช่นกัน การยกเลิกจะหยุดการบันทึกสำหรับทุกคน',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name มีรายการนี้อยู่ใน \"รายการที่บันทึกของฉัน\" ด้วย การลบจะนำออกสำหรับทุกคน.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first และ $second มีรายการนี้อยู่ใน \"รายการที่บันทึกของฉัน\" ด้วย การลบจะนำออกสำหรับทุกคน.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ผู้ใช้คนอื่นอีก $count คนมีรายการนี้อยู่ใน “รายการที่บันทึกของฉัน” เช่นกัน การลบจะนำรายการนี้ออกสำหรับทุกคน',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'เก็บ';

  @override
  String get sharedCancelForEveryone => 'ยกเลิกสำหรับทุกคน';

  @override
  String get sharedDeleteForEveryone => 'ลบสำหรับทุกคน';

  @override
  String get sharedSeriesChange =>
      'ผู้ใช้คนอื่นบันทึกซีรีส์นี้ไว้ด้วย การเปลี่ยนแปลงจะมีผลกับทุกคน.';

  @override
  String get sharedKeepAsIs => 'คงไว้ตามเดิม';

  @override
  String get sharedChangeForEveryone => 'เปลี่ยนสำหรับทุกคน';

  @override
  String get showOriginalTitle => 'แสดงชื่อเรื่องต้นฉบับ';

  @override
  String get showOriginalTitleDetailsDescription =>
      'แสดงชื่อเรื่องต้นฉบับบนหน้ารายละเอียดเมื่อแตกต่างจากชื่อเรื่องภาษาท้องถิ่น';

  @override
  String get showOriginalTitleLibraryDescription =>
      'แสดงชื่อเรื่องต้นฉบับบนรายการในคลังสื่อเมื่อแตกต่างจากชื่อเรื่องภาษาท้องถิ่น';

  @override
  String get originalTitleModeOff => 'ปิด';

  @override
  String get originalTitleModeReplace => 'แสดงชื่อเรื่องต้นฉบับ';

  @override
  String get originalTitleModeSubtitle => 'แสดงเป็นชื่อรอง';

  @override
  String get originalTitleModeParentheses => 'แสดงในวงเล็บ';

  @override
  String get readerLayoutSingle => 'หน้าเดียว';

  @override
  String get readerLayoutTwoPage => 'หน้าคู่';

  @override
  String get readerLayoutVertical => 'แนวตั้ง';

  @override
  String get readerRightToLeft => 'ขวาไปซ้าย (มังงะ)';

  @override
  String get readerLeftToRight => 'ซ้ายไปขวา';

  @override
  String get readerThumbnails => 'ภาพขนาดย่อ';

  @override
  String get readerHighlight => 'ไฮไลต์';

  @override
  String get readerHighlightSaved => 'บันทึกไฮไลต์แล้ว';

  @override
  String get readerTextSelected => 'เลือกข้อความแล้ว';

  @override
  String get readerSearchInDocument => 'ค้นหาในเอกสาร';

  @override
  String get readerContents => 'เนื้อหา';

  @override
  String get readerHighlights => 'ไฮไลต์';

  @override
  String get readerNoHighlights => 'ยังไม่มีไฮไลต์';

  @override
  String get readerSettings => 'การตั้งค่าการอ่าน';

  @override
  String get readerThemeOriginal => 'ต้นฉบับ';

  @override
  String get readerThemePaper => 'กระดาษ';

  @override
  String get readerThemeQuiet => 'สงบ';

  @override
  String get readerThemeCalm => 'สงบ';

  @override
  String get readerThemeNight => 'กลางคืน';

  @override
  String get readerFontSystem => 'ระบบ';

  @override
  String get readerFontSerif => 'มีเชิง';

  @override
  String get readerFontSans => 'ไม่มีเชิง';

  @override
  String get readerFontMono => 'โมโน';

  @override
  String get readerJustify => 'จัดชิดขอบ';

  @override
  String get readerBold => 'ตัวหนา';

  @override
  String get readerScroll => 'เลื่อนอ่าน';

  @override
  String get readerInvertColors => 'กลับสี';

  @override
  String get readerMarkRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get readerReload => 'โหลดใหม่';

  @override
  String get readerFontBook => 'หนังสือ';

  @override
  String get readerLinkFailed => 'เปิดลิงก์นี้ไม่ได้';

  @override
  String get readerFitPage => 'พอดีหน้า';

  @override
  String get readerFitWidth => 'พอดีความกว้าง';

  @override
  String get readerFitHeight => 'พอดีความสูง';

  @override
  String get readerZoom => 'ซูม';

  @override
  String get readerReadNextIssue => 'อ่านฉบับถัดไป';

  @override
  String get readerPdfWrongPassword => 'รหัสผ่านนี้ใช้เปิดไฟล์ PDF ไม่ได้';

  @override
  String get shufflePickBadge => 'ช่วยเลือกหน่อย';

  @override
  String shufflePickProgress(int current, int total) {
    return 'คำถามที่ $current จาก $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current จาก $total';
  }

  @override
  String get shufflePickYourAnswers => 'คำตอบของคุณ';

  @override
  String get shufflePickChange => 'เปลี่ยน';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'คำถามที่ $number';
  }

  @override
  String get shufflePickTypeTitle => 'ภาพยนตร์หรือซีรีส์?';

  @override
  String get shufflePickTypeSub =>
      'เลือกอย่างใดอย่างหนึ่ง หรือเลือกได้ทั้งคู่.';

  @override
  String get shufflePickMovie => 'ภาพยนตร์';

  @override
  String get shufflePickShow => 'ซีรีส์';

  @override
  String get shufflePickEither => 'ได้ทั้งคู่';

  @override
  String get shufflePickAnythingGoes => 'แบบไหนก็ดูได้';

  @override
  String get shufflePickMovieOrShow => 'ภาพยนตร์หรือซีรีส์';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ภาพยนตร์ $countString เรื่อง',
      one: 'ภาพยนตร์ 1 เรื่อง',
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
      other: 'ซีรีส์ $countString เรื่อง',
      one: 'ซีรีส์ 1 เรื่อง',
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
      other: '$countString เรื่อง',
      one: '1 เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'เลือกคลังสื่อไหนดี?';

  @override
  String get shufflePickLibrarySubMovies =>
      'แสดงเฉพาะคลังสื่อที่มีภาพยนตร์เท่านั้น.';

  @override
  String get shufflePickLibrarySubShows =>
      'แสดงเฉพาะคลังสื่อที่มีซีรีส์เท่านั้น.';

  @override
  String get shufflePickLibrarySubBoth =>
      'แสดงเฉพาะคลังสื่อที่มีภาพยนตร์หรือซีรีส์เท่านั้น.';

  @override
  String get shufflePickAllLibraries => 'ทุกคลังสื่อ';

  @override
  String get shufflePickGenreTitle => 'อยากดูประเภทไหน?';

  @override
  String get shufflePickGenreSub => 'เลือกหนึ่งประเภท หรือเว้นไว้ไม่ระบุก็ได้.';

  @override
  String get shufflePickAnyGenre => 'ทุกประเภท';

  @override
  String get shufflePickTimeTitle => 'มีเวลาแค่ไหน?';

  @override
  String get shufflePickTimeSub =>
      'เราจะเลือกเฉพาะภาพยนตร์ที่พอดีกับเวลาของคุณ.';

  @override
  String get shufflePickTimeShort => 'ไม่เกิน 90 นาที';

  @override
  String get shufflePickTimeShortHint => 'สั้นกระชับ ดูจบไว';

  @override
  String get shufflePickTimeNormal => 'ประมาณ 2 ชั่วโมง';

  @override
  String get shufflePickTimeNormalHint => 'กำลังพอดีสำหรับคืนดูภาพยนตร์';

  @override
  String get shufflePickTimeLong => 'เรื่องยาวจุใจ';

  @override
  String get shufflePickTimeLongHint => 'ดูเรื่องยาวได้สบาย';

  @override
  String get shufflePickDoesntMatter => 'แบบไหนก็ได้';

  @override
  String get shufflePickAnyLength => 'ความยาวเท่าไรก็ได้';

  @override
  String get shufflePickSeenTitle => 'เคยดูมาก่อนไหม?';

  @override
  String get shufflePickSeenSub =>
      'เน้นเรื่องใหม่ หรือย้อนกลับไปดูเรื่องโปรดเรื่องเดิม.';

  @override
  String get shufflePickSomethingNew => 'เรื่องใหม่';

  @override
  String get shufflePickSomethingNewHint => 'ยังไม่ได้ดู';

  @override
  String get shufflePickRewatch => 'ดูซ้ำ';

  @override
  String get shufflePickRewatchHint => 'เรื่องโปรดเรื่องเดิม';

  @override
  String get shufflePickSeenOrNot => 'ดูแล้วหรือยังก็ได้';

  @override
  String get shufflePickProgressTitle => 'เรื่องใหม่หรือดูต่อดี?';

  @override
  String get shufflePickProgressSub =>
      'เริ่มซีรีส์ใหม่ หรือกลับไปดูเรื่องที่ค้างไว้.';

  @override
  String get shufflePickStartNew => 'เริ่มเรื่องใหม่';

  @override
  String get shufflePickStartNewHint => 'ซีรีส์ที่ยังไม่เคยเริ่มดู';

  @override
  String get shufflePickKeepWatching => 'ดูต่อ';

  @override
  String get shufflePickKeepWatchingHint => 'ดูต่อจากที่ค้างไว้';

  @override
  String get shufflePickNewOrStarted => 'เรื่องใหม่หรือเริ่มแล้วก็ได้';

  @override
  String get shufflePickSurprise => 'สุ่มแนะนำ';

  @override
  String get shufflePickPicked => 'เลือกมาเพื่อคุณ';

  @override
  String get shufflePickClosest => 'ใกล้เคียงที่สุด';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ไม่พบรายการที่ตรงกับทุกคำตอบ จึงเลือกโดยข้ามคำตอบ $answers ของคุณ',
      one: 'ไม่พบรายการที่ตรงกับทุกคำตอบ จึงเลือกโดยข้ามคำตอบ $answers ของคุณ',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'การเคยดู';

  @override
  String get shufflePickRelaxProgress => 'ใหม่หรือเริ่มแล้ว';

  @override
  String get shufflePickRelaxTime => 'เวลา';

  @override
  String get shufflePickRelaxGenre => 'ประเภท';

  @override
  String get shufflePickRelaxLibrary => 'คลังสื่อ';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first และ $second';
  }

  @override
  String get shufflePickMoreInfo => 'ข้อมูลเพิ่มเติม';

  @override
  String get shufflePickNotThisOne => 'ไม่ใช่เรื่องนี้';

  @override
  String get shufflePickShuffleAgain => 'สุ่มอีกครั้ง';

  @override
  String get shufflePickStartOver => 'เริ่มใหม่';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'ตัวเลือกที่ $current จาก $totalString รายการที่ตรงกัน',
      one: 'ตัวเลือกที่ $current จาก 1 รายการที่ตรงกัน',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'รายการอื่นที่ตรงกัน';

  @override
  String get shufflePickInProgress => 'กำลังดูอยู่';

  @override
  String get shufflePickNothing => 'ไม่มีรายการให้เลือก';

  @override
  String get shufflePickLoadFailed => 'โหลดข้อมูลจากเซิร์ฟเวอร์ไม่ได้.';

  @override
  String get subtitleSyncTitle => 'ซิงก์กับเสียง';

  @override
  String get subtitleSyncAction => 'ซิงก์';

  @override
  String get subtitleSyncReset => 'รีเซ็ตจังหวะเวลา';

  @override
  String get subtitleSyncOriginalTiming => 'จังหวะเวลาเดิม';

  @override
  String get subtitleSyncHint =>
      'เซิร์ฟเวอร์จะวิเคราะห์เสียงและปรับเวลาคำบรรยายให้ตรงกัน หากเป็นวิดีโอที่ยาวอาจใช้เวลาไม่กี่นาที.';

  @override
  String get subtitleSyncQueued => 'กำลังรอเซิร์ฟเวอร์';

  @override
  String get subtitleSyncAnalyzing => 'กำลังฟังเสียง';

  @override
  String get subtitleSyncMatching => 'กำลังจับคู่คำบรรยาย';

  @override
  String get subtitleSyncAlreadySynced => 'คำบรรยายตรงกับเสียงอยู่แล้ว.';

  @override
  String get subtitleSyncNoMatch =>
      'คำบรรยายนี้ไม่ตรงกับเสียง อาจเป็นไฟล์สำหรับเวอร์ชันอื่น.';

  @override
  String get subtitleSyncNoAudio =>
      'เซิร์ฟเวอร์ไม่สามารถอ่านเสียงของวิดีโอนี้ได้.';

  @override
  String get subtitleSyncUnavailable =>
      'เซิร์ฟเวอร์ไม่สามารถซิงก์คำบรรยายได้ในขณะนี้ ลองอีกครั้งภายหลัง.';

  @override
  String get subtitleSyncChanged =>
      'คำบรรยายมีการเปลี่ยนแปลงระหว่างการซิงก์ ลองอีกครั้ง.';

  @override
  String get subtitleSyncFailed => 'ไม่สามารถซิงก์คำบรรยายได้.';

  @override
  String get subtitleSyncResetDone => 'คืนค่าจังหวะเวลาเดิมแล้ว.';

  @override
  String get subtitleSyncError =>
      'เชื่อมต่อระบบซิงก์คำบรรยายของเซิร์ฟเวอร์ไม่ได้.';

  @override
  String get subtitleSyncForbidden => 'บัญชีนี้ไม่สามารถซิงก์คำบรรยายได้.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'ซิงก์แล้ว ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'เซิร์ฟเวอร์ยังซิงก์อยู่ เวลาใหม่จะแสดงเมื่อโหลดคำบรรยายครั้งถัดไป.';

  @override
  String get favoriteMoviesRow => 'ภาพยนตร์โปรด';

  @override
  String get favoriteSeriesRow => 'ซีรีส์โปรด';

  @override
  String get favoriteEpisodesRow => 'ตอนโปรด';

  @override
  String get favoritePeopleRow => 'บุคคลโปรด';

  @override
  String get favoriteArtistsRow => 'ศิลปินโปรด';

  @override
  String get favoriteMusicVideosRow => 'มิวสิกวิดีโอโปรด';

  @override
  String get favoriteAlbumsRow => 'อัลบั้มโปรด';

  @override
  String get favoriteSongsRow => 'เพลงโปรด';

  @override
  String get imdbListsTitle => 'รายการ IMDb';

  @override
  String get imdbListsSubtitle => 'เรียงลำดับแถวชาร์ต IMDb.';

  @override
  String get tmdbListsTitle => 'รายการ TMDB';

  @override
  String get tmdbListsSubtitle => 'เรียงลำดับแถวชาร์ต TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'ต้องกำหนดค่าคีย์ TMDB API ในการตั้งค่า Moonbase เพื่อใช้ฟีเจอร์นี้.';

  @override
  String get seerrRowsTitle => 'แถว Seerr';

  @override
  String get seerrRowsSubtitle => 'ตั้งค่าแถวสำรวจของ Seerr.';

  @override
  String get customRowsTitle => 'แถวกำหนดเอง';

  @override
  String get customRowsSubtitle =>
      'ขั้นสูง: ตั้งค่าแถวหน้าแรกแบบกำหนดเองจากหลากหลายแหล่งข้อมูล.';

  @override
  String get mediaTypeBadgesTitle => 'ป้ายประเภทสื่อ';

  @override
  String get mediaTypeBadgesSubtitle =>
      'แสดงป้าย MOVIE / SERIES บนการ์ดในแถวหน้าแรกจากแหล่งภายนอก';

  @override
  String get refreshCustomRowsTitle => 'รีเฟรชแถวกำหนดเอง';

  @override
  String get refreshCustomRowsSubtitle =>
      'บังคับอัปเดตแคชของแถวกำหนดเองทั้งหมด.';

  @override
  String get refreshCustomRowsProgressTitle => 'กำลังรีเฟรชแถวกำหนดเอง';

  @override
  String get refreshCustomRowsProgressBody =>
      'กำลังรีเฟรชแถวกำหนดเองและอัปเดตแคช...';

  @override
  String get refreshCustomRowsDone => 'รีเฟรชแถวกำหนดเองแล้ว.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'รีเฟรชแถวกำหนดเองไม่สำเร็จ: $detail';
  }

  @override
  String get rewatchRowTitle => 'ดูซ้ำ';

  @override
  String get displayRewatchRow => 'แสดงแถวดูซ้ำ';

  @override
  String get displayRewatchRowSubtitle => 'แสดงแถวดูซ้ำในส่วนหน้าแรก.';

  @override
  String get rewatchSortDescription =>
      'เลือกวิธีเรียงลำดับสำหรับรายการที่ดูจบแล้ว';

  @override
  String get rewatchSortRecentlyWatched => 'ดูล่าสุด';

  @override
  String get rewatchSortRandom => 'สุ่ม';

  @override
  String get rewatchIncludeMovies => 'รวมภาพยนตร์';

  @override
  String get rewatchIncludeMoviesSubtitle => 'แสดงภาพยนตร์ที่ดูแล้วในแถวดูซ้ำ';

  @override
  String get rewatchIncludeShows => 'รวมซีรีส์';

  @override
  String get rewatchIncludeShowsSubtitle => 'แสดงรายการทีวีที่ดูแล้วในแถวดูซ้ำ';

  @override
  String get rewatchIncludeCollections => 'รวมคอลเลกชัน';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'แสดงคอลเลกชันที่ดูแล้วในแถวดูซ้ำ';

  @override
  String get homeRowKindCollections => 'แถวคอลเลกชัน';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'แถวคอลเลกชันจาก $server';
  }

  @override
  String get homeRowKindGenres => 'แถวประเภท';

  @override
  String get homeRowKindPlaylists => 'แถวเพลย์ลิสต์';

  @override
  String get homeRowKindAudio => 'แถวรายการเสียง';

  @override
  String get stillWatchingPromptDescription =>
      'แสดงคำถามเพื่อดูต่อหลังจากเล่นต่อเนื่องครบ X ตอน.';

  @override
  String get audioRedetectTitle => 'ตรวจจับใหม่และใช้ค่าที่แนะนำ';

  @override
  String get audioRedetectSubtitle =>
      'ตรวจจับระบบเสียงอีกครั้งและรีเซ็ตเป็นค่าที่แนะนำ.';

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
