// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Филлер';

  @override
  String get animeMarkerMixed => 'Холимог';

  @override
  String get animeMarkerAnimeCanon => 'Аниме канон';

  @override
  String get animeMarkerMangaCanon => 'Манга канон';

  @override
  String get animeMarkerSubbed => 'Хадмалтай';

  @override
  String get animeMarkerDubbed => 'Дуу оруулалттай';

  @override
  String get animeMarkerSubbedAndDubbed => 'Хадмалтай/Дуу оруулалттай';

  @override
  String get animeMarkerSubbedShort => 'Хадмал';

  @override
  String get animeMarkerDubbedShort => 'Дубляж';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Хадмал/Дубляж';

  @override
  String get animeMarkerPending => 'Хүлээгдэж байна';

  @override
  String get animeMarkerRecap => 'Тойм';

  @override
  String get interfaceLanguage => 'Интерфейсийн хэл';

  @override
  String get systemLanguageDefault => 'Системийн үндсэн';

  @override
  String get signIn => 'Нэвтрэх';

  @override
  String get signingIn => 'Нэвтэрч байна...';

  @override
  String get empty => 'Хоосон';

  @override
  String connectingToServer(String serverName) {
    return '$serverName-д холбогдож байна';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Нууц үг';

  @override
  String get username => 'Хэрэглэгчийн нэр';

  @override
  String get email => 'Имэйл';

  @override
  String get quickConnectInstruction =>
      'Энэ кодыг серверийнхээ вэб хяналтын самбарт оруулна уу:';

  @override
  String get quickConnectScanHint =>
      'Эсвэл сервертээ нэвтэрсэн утсаараа үүнийг уншуулна уу';

  @override
  String get quickConnectTapOrScanHint =>
      'Хөтөч дээрээ баталгаажуулахын тулд товшино уу, эсвэл өөр төхөөрөмжөөр уншуулна уу';

  @override
  String get timesUpTitle => 'Хугацаа дууслаа';

  @override
  String get timesUpMessage =>
      'Энэ бүртгэлийг одоогоор ашиглах боломжгүй байна.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name хэрэглэгчийн бүртгэл одоогоор боломжгүй байна.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минутын дараа нээгдэнэ',
      one: '1 минутын дараа нээгдэнэ',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Та үүнийг өнөөдөр $time цагт дахин ашиглах боломжтой.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Та үүнийг маргааш $time цагт дахин ашиглах боломжтой.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Та үүнийг $day $time цагт дахин ашиглах боломжтой.';
  }

  @override
  String get waitingForAuthorization => 'Зөвшөөрөл хүлээж байна...';

  @override
  String get back => 'Буцах';

  @override
  String get serverUnavailable => 'Сервер боломжгүй байна';

  @override
  String get loginFailed => 'Нэвтэрч чадсангүй';

  @override
  String get loginForbidden =>
      'Энэ бүртгэлээр одоогоор нэвтрэх боломжгүй байна. Зөвшөөрөгдсөн цагаас гадуур, түгжигдсэн эсвэл идэвхгүй болгосон байж болзошгүй. Дараа дахин оролдох эсвэл администраторт хандана уу.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect боломжгүй: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect боломжгүй ($status): $detail';
  }

  @override
  String get whosWatching => 'Хэн харж байна вэ?';

  @override
  String get signedInOnThisDevice => 'Энэ төхөөрөмж дээр нэвтэрсэн';

  @override
  String get pinRequired => 'PIN шаардлагатай';

  @override
  String get passwordRequired => 'Нууц үг шаардлагатай';

  @override
  String continueAsUser(String name) {
    return '$name профайлаар үргэлжлүүлэх';
  }

  @override
  String switchToUser(String name) {
    return '$name бүртгэл рүү шилжих';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server серверт $user бүртгэлээр нэвтэрсэн';
  }

  @override
  String get accountActive => 'Идэвхтэй';

  @override
  String get profilePictureChange => 'Зураг солих';

  @override
  String get profilePictureRemove => 'Зураг устгах';

  @override
  String get profilePictureEditHint => 'Профайл зураг солих';

  @override
  String profilePictureUnsupported(String server) {
    return 'Энэ зургийг $server дээр профайл зургаар ашиглах боломжгүй';
  }

  @override
  String get profilePictureFailed => 'Профайлын зургийг шинэчилж чадсангүй';

  @override
  String get avatarPickerTitle => 'Аватар сонгох';

  @override
  String get avatarPickerSubtitle =>
      'Энэ нь тус сервер дээрх таны профайл зураг болно.';

  @override
  String get avatarPickerPeople => 'Хүмүүс';

  @override
  String get avatarPickerAnimals => 'Амьтад';

  @override
  String get avatarPickerUse => 'Энэ аватарыг ашиглах';

  @override
  String get avatarPickerUpdated => 'Профайлын зураг шинэчлэгдлээ';

  @override
  String get avatarPickerUploadPhoto => 'Зураг байршуулах';

  @override
  String get avatarPickerNow => 'Одоо';

  @override
  String get avatarPickerNew => 'Шинэ';

  @override
  String get avatarPickerYourPicture => 'Таны одоогийн зураг';

  @override
  String get avatarPickerKeepCurrent => 'Одоогийн зургийг хэвээр үлдээх';

  @override
  String get addUser => 'Хэрэглэгч нэмэх';

  @override
  String get selectServer => 'Серверийг сонгоно уу';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin хувилбар $version';
  }

  @override
  String get savedServers => 'Хадгалсан серверүүд';

  @override
  String get discoveredServers => 'Олдсон серверүүд';

  @override
  String get noneFound => 'Олдсонгүй';

  @override
  String get unableToConnectToServer => 'Сервертэй холбогдох боломжгүй байна';

  @override
  String get addServer => 'Сервер нэмэх';

  @override
  String get embyConnect => 'Emby Холбох';

  @override
  String get removeServer => 'Серверийг устгах';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\"-г серверээсээ устгах уу?';
  }

  @override
  String get cancel => 'Цуцлах';

  @override
  String get remove => 'Хасах';

  @override
  String get connectToServer => 'Сервертэй холбогдоно уу';

  @override
  String get serverAddress => 'Серверийн хаяг';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Холбох';

  @override
  String get secureStorageUnavailable => 'Аюулгүй хадгалах сан боломжгүй';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin таны системийн түлхүүрт нэвтэрч чадсангүй. Нэвтрэхийг үргэлжлүүлж болох ч түлхүүрийн оосорыг нээх хүртэл аюулгүй жетон хадгалах боломжгүй байж магадгүй.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Апп-ын сэдэв';

  @override
  String get detailScreenStyle => 'Дэлгэрэнгүй дэлгэцийн хэв маяг';

  @override
  String get detailScreenStyleSubtitle =>
      'Сонгодог нь Moonfin-ий анхны төвлөрсөн байрлал. Орчин үеийн нь дэлгэцэд зохицдог кино маягийн байрлал.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName загварын байрлал идэвхтэй үед хөгжим, ном болон тоглуулах жагсаалтад ашиглагдана';
  }

  @override
  String get detailScreenStyleMoonfin => 'Сонгодог';

  @override
  String get detailScreenStyleModern => 'Орчин үеийн';

  @override
  String get detailScreenStyleSpotlight => 'Онцлох';

  @override
  String get spotlightMoreActions => 'Бусад үйлдэл';

  @override
  String get spotlightCastCrewStudios => 'Жүжигчид, бүтээлч баг ба студиуд';

  @override
  String get spotlightChaptersExtras => 'Бүлгүүд ба нэмэлтүүд';

  @override
  String get spotlightFileDetails => 'Файлын дэлгэрэнгүй';

  @override
  String get spotlightSimilarRecommendations =>
      'Төстэй ба санал болгох бүтээлүүд';

  @override
  String get spotlightSeasonsEpisodes => 'Улирлууд ба ангиуд';

  @override
  String get spotlightMoreEpisodes => 'Бусад ангиуд';

  @override
  String get spotlightFilmography => 'Бүтээлүүд';

  @override
  String get spotlightCollectionsCard => 'Цуглуулга';

  @override
  String get spotlightPlaylistOrder => 'Тоглуулах жагсаалтын дараалал';

  @override
  String get spotlightMoviesAndShows => 'Кино ба цуврал';

  @override
  String get spotlightSimilarSeerr => 'Төстэй (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Санал болгож буй (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хүн',
      one: '1 хүн',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count баримт',
      one: '1 баримт',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шошго',
      one: '1 шошго',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студи',
      one: '1 студи',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бүлэг',
      one: '1 бүлэг',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нэмэлт',
      one: '1 нэмэлт',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count улирал',
      one: '1 улирал',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count анги',
      one: '1 анги',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кино',
      one: '1 кино',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цуврал',
      one: '1 цуврал',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудио зам',
      one: '1 аудио зам',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зүйл',
      one: '1 зүйл',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цомог',
      one: '1 цомог',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цуглуулга',
      one: '1 цуглуулга',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бүтээл',
      one: '1 бүтээл',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Минималист';

  @override
  String get detailScreenStyleStage => 'Тайз';

  @override
  String get detailScreenStylePremiere => 'Нээлтийн үзүүлбэр';

  @override
  String get detailScreenStyleQuickLook => 'Хурдан харах';

  @override
  String get detailScreenStyleFrost => 'Царцсан';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Бүтэн хуудсаар нээх';

  @override
  String get quickLookBackToClose => 'Буцах товч дарж хаана';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played / $total';
  }

  @override
  String get expandedTabs => 'Дэлгэсэн табууд';

  @override
  String get expandedTabsSubtitle =>
      'Табуудыг үзэж байхад агуулгыг нь автоматаар харуулна. Унтраавал таб бүрийг гараар нээж хаана.';

  @override
  String get showTechnicalDetails => 'Техникийн дэлгэрэнгүйг харуулах уу?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Кодек, нягтрал, урсгалын мэдээллийг баннерын хураангуйд харуулна';

  @override
  String get detailShowFullDate => 'Бүтэн огноо харуулах';

  @override
  String get detailShowFullDateSubtitle =>
      'Дэлгэрэнгүй хуудсанд зөвхөн оныг бус, нээлтийн болон цацагдсан бүтэн огноог харуулах';

  @override
  String get recommendationSystem => 'Зөвлөмжийн систем';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends дотоод сангийн алгоритм эсвэл онлайн TMDb-ийн ижил төстэй байдлын хэмжүүрийг ашиглана. Тэмдэглэл: Онлайн зөвлөмжид Seerr холболт шаардлагатай.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Серверийн санал';

  @override
  String get recommendationSystemTmdb => 'TMDb-ийн ижил төстэй байдал';

  @override
  String get recommendationSystemHybrid => 'Хосолсон';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Насны ангиллын хязгаар тавих уу?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moonfin Recommends-ийн саналыг сонгосон медиагийн насны ангиллаар хязгаарлана';

  @override
  String get interfaceStyle => 'Интерфейсийн хэв маяг';

  @override
  String get interfaceStyleSubtitle =>
      'Автомат нь таны төхөөрөмжид тохирно. Тодорхой хэлбэрийг албадахыг хүсвэл Apple эсвэл Material-ыг сонгоно уу.';

  @override
  String get appIcon => 'Аппын дүрс';

  @override
  String get appIconClassic => 'Сонгодог';

  @override
  String get appIconDeepSea => 'Гүн далай';

  @override
  String get appIconPearl => 'Сувд';

  @override
  String get appIconAurora => 'Туйлын туяа';

  @override
  String get appIconDusk => 'Бүрэнхий';

  @override
  String get appIconEmber => 'Цог';

  @override
  String get appIconLagoon => 'Лагун';

  @override
  String get appIconGilded => 'Алтмал';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconBlossom => 'Дэлбээ';

  @override
  String get appIconStarlight => 'Оддын туяа';

  @override
  String get appIconAndroidCloses =>
      'Дүрсээ солихын тулд Moonfin хаагдана. Шинэ дүрсээр нь дахин нээнэ үү.';

  @override
  String get interfaceStyleAutomatic => 'Автомат';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Интерфейсийн байрлал';

  @override
  String get interfaceLayoutSubtitle =>
      'Энэ төхөөрөмжийг буруу таньсан бол байрлалыг өөрөө сонгож болно. Өөрчлөлтийг идэвхжүүлэхийн тулд Moonfin аппыг дахин эхлүүлнэ үү.';

  @override
  String get interfaceLayoutAutomatic => 'Автомат';

  @override
  String get interfaceLayoutTv => 'ТВ';

  @override
  String get interfaceLayoutDesktop => 'Ширээний компьютер';

  @override
  String get interfaceLayoutPhone => 'Утас';

  @override
  String get glassQuality => 'Шилэн эффектийн чанар';

  @override
  String get oledMode => 'OLED горим';

  @override
  String get oledModeSubtitle =>
      'Хар өнгийг гүнзгийрүүлж, зургийг илүү тод баялаг болгоно. OLED дэлгэц дээр хамгийн сайн харагдана.';

  @override
  String get oledModeSubtle => 'Зөөлөн';

  @override
  String get oledModeVivid => 'Тод';

  @override
  String get glassQualitySubtitle =>
      'Авто нь энэ төхөөрөмжид тохирох шилэн эффектийг сонгоно. Бүрэн нь жинхэнэ бүдгэрүүлэлтийг албадана; Багасгасан нь GPU-ийн хүчийг хэмнэх хөнгөн шил ашиглана.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Бүрэн';

  @override
  String get glassQualityReduced => 'Багасгасан';

  @override
  String get performanceMode => 'Гүйцэтгэл';

  @override
  String get performanceModeSubtitle =>
      'Автомат горим нь энэ төхөөрөмжийн үзүүлэлтийг шалгаж, санах ой багатай үед цөөн зураг хадгалж, трейлерүүдийг хөдөлгөөнгүй зургаар харуулна. Дараагийн удаа нээхэд бүрэн хэрэгжинэ.';

  @override
  String get performanceModeAuto => 'Авто';

  @override
  String get performanceModeStandard => 'Стандарт';

  @override
  String get performanceModeReduced => 'Багасгасан';

  @override
  String get rendererMode => 'График боловсруулагч';

  @override
  String get rendererModeSubtitle =>
      'Автомат горим нь жигд ажиллуулдаг төхөөрөмж дээр Impeller, бусад төхөөрөмж дээр Skia ашиглана. Хөдөлгөөн эсвэл видео буруу харагдвал Skia-г сонгоно уу. Дараагийн удаа нээхэд хэрэгжинэ.';

  @override
  String get rendererModeAuto => 'Авто';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Энэ төхөөрөмжийн гүйцэтгэлийг Бууруулсан гэж тохируулсан тул унтраасан';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Програмыг дахин эхлүүлэхгүйгээр Moonfin болон Neon Pulse хооронд сэлгэнэ үү';

  @override
  String get customThemeTitle => 'Захиалгат загвар';

  @override
  String get customThemeSubtitle =>
      'Захиалгат загвар нь Moonfin даяарх харагдах байдлыг өөрчилнө. Өөрийн хэв маягт тохирох нэгийг сонгоно уу.';

  @override
  String get keyboardStyle => 'Гарны загвар';

  @override
  String get keyboardStyleDescription =>
      '«Системийн» нь таны ТВ-ийн өөрийн гарыг ашиглана. «Сонгодог» нь Moonfin-ий анхны гар юм. «Шилэн» нь том товчлуур бүхий бүрсгэр самбар байна. «Бэхэлсэн» нь дэлгэцийн доод хэсгийг дүүргэж, бичиж буй зүйлийг товчлуурын дээр харуулна.';

  @override
  String get keyboardStyleNative => 'Системийн';

  @override
  String get keyboardStyleClassic => 'Сонгодог';

  @override
  String get keyboardStyleGlass => 'Шил';

  @override
  String get keyboardStyleDocked => 'Бэхлэгдсэн';

  @override
  String get keyboardSpace => 'зай';

  @override
  String get keyboardHoldForAccents => 'удаан дарж өргөлт сонгох';

  @override
  String get keyboardClose => 'хаах';

  @override
  String get controller => 'Удирдлага';

  @override
  String get gamepadNavigation => 'Геймпадаар удирдах';

  @override
  String get gamepadNavigationDescription =>
      'Холбогдсон тоглоомын удирдлагаар фокус шилжүүлж, сонголт хийх боломж олгоно';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Одоогийн Moonfin та бүгд дурласан харагдана';

  @override
  String get themeNeonPulse => 'Неон импульс';

  @override
  String get themeNeonPulseSubtitle =>
      'Нил ягаан өнгийн туяа, хөх өнгийн текст, илүү хүчтэй хром тодосгогч бүхий Synthwave загвар';

  @override
  String get themeGlass => 'Шил';

  @override
  String get themeGlassSubtitle =>
      'Хөвөгч градиент дэвсгэр, бүрхэг гадаргуу, Apple-ийн цэнхэр өргөлттэй шингэн шилэн хэв маяг';

  @override
  String get theme8BitHero => '8-bit баатар';

  @override
  String get theme8BitHeroSubtitle =>
      'Бүдүүн өнгөний палитр, дөрвөлжин хүрээ, хатуу сүүдэр, пиксел фонттой ретро пиксел-арт хэв маяг';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby Connect бүртгэлээрээ нэвтэрнэ үү';

  @override
  String get emailOrUsername => 'Имэйл эсвэл хэрэглэгчийн нэр';

  @override
  String get selectAServer => 'Сервер сонгоно уу';

  @override
  String get tryAgain => 'Дахин оролдоно уу';

  @override
  String get noLinkedServers =>
      'Энэ Emby Холбох бүртгэлтэй холбогдоогүй сервер алга';

  @override
  String get invalidEmbyConnectCredentials =>
      'Хүчингүй Emby Итгэмжлэлийг холбоно уу';

  @override
  String get invalidEmbyConnectLogin =>
      'Буруу Emby Хэрэглэгчийн нэр эсвэл нууц үгээ холбоно уу';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер Emby Холболтын солилцоог дэмждэггүй';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect эсвэл сонгосон сервертэй холбогдох үед сүлжээний алдаа гарлаа';

  @override
  String get signInWithPlex => 'Plex-ээр нэвтрэх';

  @override
  String get plexLinkInstructions =>
      'Дурын төхөөрөмж дээр plex.tv/link хаягаар орж энэ кодыг оруулна уу';

  @override
  String get plexOpenLink => 'plex.tv/link нээх';

  @override
  String get plexWaitingForApproval =>
      'Таныг код баталгаажуулахыг хүлээж байна...';

  @override
  String get plexSignInWithPassword => 'Нууц үгээр нэвтрэх';

  @override
  String get plexVerificationCode => 'Баталгаажуулах код';

  @override
  String get plexNoServers => 'Энэ бүртгэл дээр Plex сервер олдсонгүй';

  @override
  String get loadingLinkedServers => 'Холбогдсон серверүүдийг ачаалж байна...';

  @override
  String get connectingToServerEllipsis => 'Сервертэй холбогдож байна...';

  @override
  String get noReachableAddress => 'Холбогдох хаяг байхгүй';

  @override
  String get invalidServerExchangeResponse =>
      'Серверийн солилцооны эцсийн цэгээс буруу хариулт';

  @override
  String unableToConnectTo(String target) {
    return '$target-д холбогдох боломжгүй байна';
  }

  @override
  String get exitApp => 'Moonfin гарах уу?';

  @override
  String get exitAppConfirmation => 'Та гарахдаа итгэлтэй байна уу?';

  @override
  String get exit => 'Гарах';

  @override
  String get gameMenu => 'Цэс';

  @override
  String get gamePaused => 'Түр зогссон';

  @override
  String get gameSaveState => 'Төлөв хадгалах';

  @override
  String get games => 'Тоглоомууд';

  @override
  String get gameLoadState => 'Төлөв ачаалах';

  @override
  String get gameFastForward => 'Хурдан урагшлуулах';

  @override
  String get gameOrientation => 'Тоглоомын дэлгэцийн чиглэл';

  @override
  String get gameOrientationSubtitle => 'Тоглоом тоглох үеийн дэлгэцийн чиглэл';

  @override
  String get landscape => 'Хэвтээ';

  @override
  String get portrait => 'Босоо';

  @override
  String get gameEmulatorSettings => 'Эмуляторын тохиргоо';

  @override
  String get gameNoCoreOptions => 'Энэ цөмд тохируулах сонголт байхгүй.';

  @override
  String get gameHoldToOpenMenu => 'Цэс нээхийн тулд удаан дарна уу';

  @override
  String get gameKeepPlaying => 'Үргэлжлүүлэн тоглох';

  @override
  String get gameSaveAndExit => 'Хадгалаад гарах';

  @override
  String get gameExitGame => 'Тоглоомоос гарах';

  @override
  String get gameSavingBeforeExit => 'Хадгалж байна…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Явцыг хадгалж чадсангүй. Тоглоом үргэлжилсээр байна.';

  @override
  String get gamePlaybackUnsupported =>
      'Энэ төхөөрөмж дээр тоглоом тоглуулахыг хараахан дэмжээгүй байна.';

  @override
  String get noHomeRowsLoaded => 'Нүүр хуудасны мөрийг ачаалж чадсангүй';

  @override
  String get noHomeRowsHint =>
      'Идэвхтэй гэрийн хэсгүүдийг сэргээж эсвэл багасгаж үзээрэй.';

  @override
  String get retryHomeRows => 'Нүүр хуудасны мөрүүдийг дахин оролдоно уу';

  @override
  String get guide => 'Хөтөч';

  @override
  String get recordings => 'Бичлэгүүд';

  @override
  String get schedule => 'Хуваарь';

  @override
  String get series => 'Цуврал';

  @override
  String get noItemsFound => 'Ямар ч зүйл олдсонгүй';

  @override
  String get home => 'Нүүр';

  @override
  String get browseAll => 'Бүгдийг үзэх';

  @override
  String get genres => 'Төрөл';

  @override
  String get collectionPlaceholder => 'Цуглуулгын зүйлс энд харагдах болно';

  @override
  String get browseByLetter => 'Үсгээр хайх';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Цагаан толгойн дарааллаар хайх энд гарч ирнэ';

  @override
  String get suggestions => 'Саналууд';

  @override
  String get suggestionsPlaceholder =>
      'Санал болгож буй зүйлс энд харагдах болно';

  @override
  String get failedToLoadLibraries => 'Номын санг ачаалж чадсангүй';

  @override
  String get noLibrariesFound => 'Номын сан олдсонгүй';

  @override
  String get library => 'Медиа сан';

  @override
  String get displaySettings => 'Дэлгэцийн тохиргоо';

  @override
  String get allGenres => 'Бүх төрөл';

  @override
  String get noGenresFound => 'Төрөл олдсонгүй';

  @override
  String failedToLoadFolderError(String error) {
    return 'Фолдерыг ачаалж чадсангүй: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Энэ хавтас хоосон байна';

  @override
  String itemCountLabel(int count) {
    return '$count зүйлс';
  }

  @override
  String get failedToLoadFavorites => 'Дуртай зүйлсийг ачаалж чадсангүй';

  @override
  String get retry => 'Дахин оролдоно уу';

  @override
  String get noFavoritesYet => 'Одоогоор дуртай зүйл алга';

  @override
  String get favorites => 'Дуртай';

  @override
  String totalCountItems(int count) {
    return '$count Зүйлс';
  }

  @override
  String get continuing => 'Үргэлжлүүлж байна';

  @override
  String get ended => 'Дууслаа';

  @override
  String get seriesStatusUnreleased => 'Гараагүй';

  @override
  String get sortAndFilter => 'Эрэмбэлэх, шүүх';

  @override
  String get type => 'Төрөл';

  @override
  String get sortBy => 'Эрэмбэлэх';

  @override
  String get display => 'Дэлгэц';

  @override
  String get imageType => 'Зургийн төрөл';

  @override
  String get posterSize => 'Зурагт хуудасны хэмжээ';

  @override
  String get small => 'Жижиг';

  @override
  String get medium => 'Дунд зэрэг';

  @override
  String get large => 'Том';

  @override
  String get extraLarge => 'Хэт том';

  @override
  String get uiScaleGrandparents => 'Өвөө эмээ';

  @override
  String get uiScaleGreatGrandparents => 'Элэнц өвөө, эмээ';

  @override
  String get scrollDirection => 'Гүйлгэх чиглэл';

  @override
  String get scrollDirectionVertical => 'Босоо';

  @override
  String get scrollDirectionHorizontal => 'Хэвтээ';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Төрөл';
  }

  @override
  String get views => 'Үзсэн тоо';

  @override
  String get albums => 'Цомгууд';

  @override
  String get albumArtists => 'Цомгийн уран бүтээлчид';

  @override
  String get artists => 'Уран бүтээлчид';

  @override
  String get bookmarks => 'Хавчуурга';

  @override
  String get noSavedBookmarks =>
      'Энэ гарчигт хадгалагдсан хавчуурга хараахан алга.';

  @override
  String get openBook => 'Нээлттэй ном';

  @override
  String get chapter => 'Бүлэг';

  @override
  String get page => 'Хуудас';

  @override
  String get bookmark => 'Хавчуурга';

  @override
  String get justNow => 'Яг одоо';

  @override
  String minutesAgo(int count) {
    return '$count м өмнө';
  }

  @override
  String hoursAgo(int count) {
    return '$count цагийн өмнө';
  }

  @override
  String daysAgo(int count) {
    return '${count}d өмнө';
  }

  @override
  String get discoverySubjects => 'Нээлтийн сэдвүүд';

  @override
  String get apply => 'Хэрэглэх';

  @override
  String get openLink => 'Холбоосыг нээх';

  @override
  String get scanWithYourPhone => 'Утсаараа сканнердах';

  @override
  String get audiobookGenres => 'Аудио номын төрөл';

  @override
  String get scrollLeft => 'Зүүн тийш гүйлгэх';

  @override
  String get scrollRight => 'Баруун тийш гүйлгэх';

  @override
  String get scrollToTop => 'Хамгийн дээш гүйлгэх';

  @override
  String get couldNotLoadGenre => 'Энэ жанрыг яг одоо ачаалж чадсангүй.';

  @override
  String get continueReading => 'Үргэлжлүүлэн унших';

  @override
  String get savedHighlights => 'Хадгалсан онцлох үйл явдлууд';

  @override
  String get continueListening => 'Үргэлжлүүлэн сонсох';

  @override
  String get listen => 'Сонсооч';

  @override
  String get resume => 'Үргэлжлүүлэх';

  @override
  String get failedToLoadLibrary => 'Номын санг ачаалж чадсангүй';

  @override
  String get popularNow => 'Одоо алдартай';

  @override
  String get savedForLater => 'Дараа нь хадгалсан';

  @override
  String get topListens => 'Шилдэг сонсогч';

  @override
  String get unreadDiscoveries => 'Уншаагүй нээлтүүд';

  @override
  String get pickUpAgain => 'Дахин авах';

  @override
  String get bookHighlightsDescription =>
      'Таны онцлох зүйл, дуртай эсвэл уншсан явцтай номнууд.';

  @override
  String get handPickedFromLibrary => 'Таны номын сангаас гар аргаар сонгов.';

  @override
  String get handPickedFromListeningQueue =>
      'Таны сонсох дарааллаас гараар сонгосон.';

  @override
  String get booksWithHighlights => 'Онцлох, дуртай, унших явцтай номууд.';

  @override
  String get jumpBackNarration =>
      'Өөрийн байрыг хайхгүйгээр хүүрнэл рүү буцна уу.';

  @override
  String get unreadBooksReady =>
      'Уншаагүй номнууд дараагийн чимээгүй цагт бэлэн байна.';

  @override
  String get quickAccessFavorites =>
      'Та байнга эргэж ирдэг номнууддаа хурдан хандах боломжтой.';

  @override
  String get searchAudiobooks => 'Аудио ном хайх';

  @override
  String get searchYourLibrary => 'Номын сангаа хай';

  @override
  String get pickUpStory => 'Түүхээ орхисон газраасаа үргэлжлүүлээрэй';

  @override
  String get savedPlacesChapters =>
      'Таны хадгалсан газрууд болон дуусаагүй бүлгүүд';

  @override
  String authorsCount(int count) {
    return '$count зохиогчид';
  }

  @override
  String genresCount(int count) {
    return '$count төрөл';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% дууссан';
  }

  @override
  String get readyWhenYouAre => 'Чамайг байхад бэлэн';

  @override
  String get details => 'Дэлгэрэнгүй мэдээлэл';

  @override
  String get listeningRoom => 'Сонсох өрөө';

  @override
  String get bookmarksAndProgress => 'Хавчуурга ба явц';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count гарчигуудыг эхлээд уншихад зориулагдсан.';
  }

  @override
  String get titles => 'Гарчиг';

  @override
  String get allTitles => 'Бүх гарчиг';

  @override
  String get authors => 'Зохиогчид';

  @override
  String get browseByAuthor => 'Зохиогчоор нь үзэх';

  @override
  String get browseByGenre => 'Төрөлөөр нь үзэх';

  @override
  String get discover => 'Танилцах';

  @override
  String get noBookmarkedItems => 'Одоогоор хавчуурга тэмдэглэсэн зүйл алга';

  @override
  String get nothingMatchesSection =>
      'Одоогоор энэ хэсэгт тохирох зүйл алга. Номын сангийн синхрончлол дууссаны дараа өөр табыг оролдох эсвэл буцаж ирнэ үү.';

  @override
  String get audiobooks => 'Аудио номууд';

  @override
  String noLabelFound(String label) {
    return '$label олдсонгүй';
  }

  @override
  String get folder => 'Хавтас';

  @override
  String get filters => 'Шүүлтүүр';

  @override
  String get readingStatus => 'Унших байдал';

  @override
  String get playedStatus => 'Тоглосон байдал';

  @override
  String get readStatus => 'Унших';

  @override
  String get watched => 'Үзсэн';

  @override
  String get unread => 'Уншаагүй';

  @override
  String get unwatched => 'Үзээгүй';

  @override
  String get seriesStatus => 'Цуврал статус';

  @override
  String get allLibraries => 'Бүх номын сан';

  @override
  String get books => 'Номууд';

  @override
  String get latestBooks => 'Шинэ номууд';

  @override
  String get latestAudiobooks => 'Шинэ аудио номууд';

  @override
  String get latestComics => 'Шинэ комикууд';

  @override
  String get comics => 'Комиксууд';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ном',
      one: '1 ном',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Ном';

  @override
  String get bookFormatAudiobook => 'Аудио ном';

  @override
  String get bookFormatComic => 'Комикс';

  @override
  String get noBooksFound => 'Энэ зохиолчийн ном олдсонгүй.';

  @override
  String get noBooksFoundDescription =>
      'Энэ санд одоогоор ном, аудио ном эсвэл комик байхгүй байна.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% уншсан';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time үлдсэн';
  }

  @override
  String get bookHeroRead => 'Унших';

  @override
  String get bookHeroListen => 'Сонсох';

  @override
  String get author => 'Зохиогч';

  @override
  String get unknownAuthor => 'Үл мэдэгдэх Зохиогч';

  @override
  String get uncategorized => 'Ангилалгүй';

  @override
  String get overview => 'Тойм';

  @override
  String get noLibrivoxDescription =>
      'Энэ гарчигтай холбоотой тайлбарыг LibriVox хараахан өгөөгүй байна.';

  @override
  String get readers => 'Уншигчид';

  @override
  String get openLinks => 'Холбоосуудыг нээх';

  @override
  String get librivoxPage => 'LibriVox хуудас';

  @override
  String get internetArchive => 'Интернет архив';

  @override
  String get rssFeed => 'RSS хангамж';

  @override
  String get downloadZip => 'Zip татаж авах';

  @override
  String sectionCountLabel(int count) {
    return '$count хэсгүүд';
  }

  @override
  String firstPublished(int year) {
    return 'Анх нийтэлсэн $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Open Library-с энэ гарчигтай холбоотой тойм одоогоор алга.';

  @override
  String get subjects => 'Сэдвүүд';

  @override
  String get all => 'Бүгд';

  @override
  String booksCount(int count) {
    return '$count ном';
  }

  @override
  String get couldNotLoadSubject => 'Энэ сэдвийг яг одоо ачаалж чадсангүй.';

  @override
  String get audiobookDetails => 'Аудио номын дэлгэрэнгүй мэдээлэл';

  @override
  String authorsCountTitle(int count) {
    return '$count Зохиогчид';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудио ном',
      one: '1 аудио ном',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Дууны жагсаалт';

  @override
  String get itemListPlaceholder => 'Зүйлийн жагсаалт энд гарч ирнэ';

  @override
  String get failedToLoad => 'Ачааж чадсангүй';

  @override
  String get delete => 'Устгах';

  @override
  String get save => 'Хадгалах';

  @override
  String get moreLikeThis => 'Илүү үүнтэй төстэй';

  @override
  String get castAndCrew => 'Жүжигчид ба багийнхан';

  @override
  String get collection => 'Цуглуулга';

  @override
  String get episodes => 'Ангиуд';

  @override
  String get nextUp => 'Дараагийн';

  @override
  String get seasons => 'Улирлууд';

  @override
  String get chapters => 'Бүлгүүд';

  @override
  String get features => 'Онцлогууд';

  @override
  String get movies => 'Кино';

  @override
  String get musicVideos => 'Хөгжмийн видео';

  @override
  String get other => 'Бусад';

  @override
  String get discography => 'Дискографи';

  @override
  String get similarArtists => 'Ижил төстэй уран бүтээлчид';

  @override
  String get tableOfContents => 'Агуулга';

  @override
  String get tracklist => 'Дууны жагсаалт';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Намтар';

  @override
  String get authorDetails => 'Зохиогчийн дэлгэрэнгүй мэдээлэл';

  @override
  String get noOverviewAvailable =>
      'Энэ гарчигтай холбоотой тойм хараахан байхгүй байна.';

  @override
  String get noBiographyAvailable => 'Энэ зохиолчийн намтар байхгүй.';

  @override
  String get unableToLoadAuthorDetails =>
      'Зохиогчийн мэдээллийг яг одоо ачаалах боломжгүй байна.';

  @override
  String published(int year) {
    return 'Нийтэлсэн $year';
  }

  @override
  String get publicationDateUnknown => 'Нийтэлсэн огноо тодорхойгүй';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Улирал',
      one: '1 Улирал',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time-д дуусна';
  }

  @override
  String get items => 'Зүйлс';

  @override
  String get extras => 'Нэмэлтүүд';

  @override
  String get additionalParts => 'Нэмэлт хэсгүүд';

  @override
  String get behindTheScenes => 'Хөшигний ард';

  @override
  String get deletedScenes => 'Хасагдсан үзэгдлүүд';

  @override
  String get featurettes => 'Богино баримтат';

  @override
  String get interviews => 'Ярилцлага';

  @override
  String get scenes => 'Үзэгдлүүд';

  @override
  String get shorts => 'Богино кино';

  @override
  String get trailers => 'Трейлерүүд';

  @override
  String timeRemaining(String time) {
    return '$time үлдсэн';
  }

  @override
  String endsIn(String time) {
    return '$time-ийн дараа дуусна';
  }

  @override
  String get view => 'Харах';

  @override
  String get resumeReading => 'Уншихыг үргэлжлүүлэх';

  @override
  String get read => 'Унших';

  @override
  String resumeFrom(String position) {
    return '$position-с анкет';
  }

  @override
  String get play => 'Тоглуулах';

  @override
  String get startOver => 'Дахин эхлүүлэх';

  @override
  String get restart => 'Дахин эхлүүлэх';

  @override
  String get readOffline => 'Офлайнаар уншина уу';

  @override
  String get playOffline => 'Офлайнаар тогло';

  @override
  String get audio => 'Аудио';

  @override
  String get subtitles => 'Хадмал орчуулга';

  @override
  String get version => 'Хувилбар';

  @override
  String get cast => 'Дамжуулах';

  @override
  String get castMembers => 'Дамжуулах';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Дууслаа';

  @override
  String get favorited => 'Дуртай';

  @override
  String get favorite => 'Дуртай';

  @override
  String get playlist => 'Тоглуулах жагсаалт';

  @override
  String get downloaded => 'Татаж авсан';

  @override
  String get finalizingDownload => 'Дуусгаж байна…';

  @override
  String get queuedDownload => 'Дараалалд байгаа';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дараалалд өөр $count зүйл',
      one: 'Дараалалд өөр 1 зүйл',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Бүгдийг татаж авах';

  @override
  String get download => 'Татаж авах';

  @override
  String get deleteDownloaded => 'Татаж авсан устгах';

  @override
  String get goToSeries => 'Цуврал руу оч';

  @override
  String get goToAlbum => 'Цомог руу оч';

  @override
  String get goToArtist => 'Зураач руу оч';

  @override
  String get goToAlbumOrArtist => 'Цомог эсвэл уран бүтээлч рүү очих';

  @override
  String get editMetadata => 'Мета өгөгдлийг засах';

  @override
  String get less => 'Бага';

  @override
  String get more => 'Илүү';

  @override
  String get deleteItem => 'Зүйлийг устгах';

  @override
  String get deletePlaylist => 'Тоглуулах жагсаалтыг устгах';

  @override
  String get deletePlaylistMessage =>
      'Энэ тоглуулах жагсаалтыг серверээс устгах уу?';

  @override
  String get deleteItemMessage => 'Энэ зүйлийг серверээс устгах уу?';

  @override
  String get failedToDeletePlaylist => 'Тоглуулах жагсаалтыг устгаж чадсангүй';

  @override
  String get failedToDeleteItem => 'Зүйлийг устгаж чадсангүй';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Устгах үйлдэл дараах алдаагаар амжилтгүй боллоо: $error';
  }

  @override
  String get renamePlaylist => 'Тоглуулах жагсаалтын нэрийг өөрчлөх';

  @override
  String get playlistName => 'Тоглуулах жагсаалтын нэр';

  @override
  String get deleteDownloadedAlbum => 'Татаж авсан цомгийг устгах';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\"-д татагдсан дуунуудыг устгах уу?';
  }

  @override
  String get downloadedTracksDeleted => 'Татаж авсан дуунуудыг устгасан';

  @override
  String get downloadedTracksDeleteFailed =>
      'Татаж авсан зарим дууг устгаж чадсангүй';

  @override
  String get noTracksLoaded => 'Ачаалагдсан зам алга';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel ачаалагдсангүй';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title ($count зүйл) татаж авч байна...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Та \"$name\"-г серверээс устгахдаа итгэлтэй байна уу? Энэ үйлдлийг буцаах боломжгүй.';
  }

  @override
  String get itemDeleted => 'Зүйлийг устгасан';

  @override
  String get noPlayableTrailerFound => 'Тоглуулах боломжтой трейлер олдсонгүй.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Дэмжигдээгүй номын формат: .$extension';
  }

  @override
  String get audioTrack => 'Аудио зам';

  @override
  String get noOtherAudioTracks => 'Өөр аудио зам байхгүй';

  @override
  String get subtitleTrack => 'Хадмал орчуулга';

  @override
  String get none => 'Байхгүй';

  @override
  String get downloadSubtitlesLabel => 'Хадмал орчуулгыг татаж авах...';

  @override
  String get searchOpenSubtitlesPlugin => 'OpenSubtitles залгаасыг ашиглан хай';

  @override
  String get downloadSubtitles => 'Хадмал орчуулгыг татаж авах';

  @override
  String get searchingSubtitles => 'Хадмал орчуулга хайж байна…';

  @override
  String get fetchingSubtitles => 'Хадмал орчуулга татаж байна';

  @override
  String get downloadingSubtitle => 'Хадмал орчуулга татаж байна…';

  @override
  String get selectedSubtitleInvalid => 'Сонгосон хадмал орчуулга буруу байна.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Хадмалыг татаж аваад сонгосон: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Хадмал татаж авсан. Jellyfin тухайн зүйлийг шинэчлэх үед гарч ирэхэд хэсэг хугацаа зарцуулагдаж магадгүй.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language-д алсын хадмал олдсонгүй.';
  }

  @override
  String get selectVersion => 'Хувилбарыг сонгоно уу';

  @override
  String versionNumber(int number) {
    return 'Хувилбар $number';
  }

  @override
  String get downloadAllQuality => 'Бүгдийг татаж авах - Чанартай';

  @override
  String get downloadQuality => 'Чанарыг татаж авах';

  @override
  String get downloadQualityHigh => 'Өндөр';

  @override
  String get downloadQualityMedium => 'Дунд зэрэг';

  @override
  String get downloadQualityLow => 'Бага';

  @override
  String get downloadQualityMobile => 'Гар утас';

  @override
  String get originalFileNoReencoding => 'Эх файл, дахин кодчилолгүй';

  @override
  String get originalFilesNoReencoding => 'Эх файлууд, дахин кодчилолгүй';

  @override
  String get noEpisodesLoaded => 'Ямар ч анги ачаалагдсангүй';

  @override
  String get downloadScopeTitle => 'Татах зүйлс';

  @override
  String get downloadAllEpisodes => 'Бүх анги';

  @override
  String get downloadUnwatchedEpisodes => 'Үзээгүй бүх анги';

  @override
  String get downloadAllMovies => 'Бүх кино';

  @override
  String get downloadUnwatchedMovies => 'Үзээгүй бүх кино';

  @override
  String get downloadAllItems => 'Бүх зүйл';

  @override
  String get downloadUnwatchedItems => 'Үзээгүй бүх зүйл';

  @override
  String get downloadScopeLoading => 'Зүйлсийг ачаалж байна...';

  @override
  String get downloadScopeLoadFailed => 'Татах зүйлсийг ачаалж чадсангүй';

  @override
  String downloadEstimateTotal(String size) {
    return 'Нийт ~$size';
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
    return 'Нийт $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count тодорхойгүй';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name ($quality) татаж байна...';
  }

  @override
  String get deleteDownloadedFiles => 'Татаж авсан файлуудыг устгах';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel-н дотоод файлуудыг устгах уу?\n\nЭнэ нь хадгалах зайг чөлөөлнө. Та дараа дахин татаж авах боломжтой.';
  }

  @override
  String get downloadedFilesDeleted => 'Татаж авсан файлуудыг устгасан';

  @override
  String get failedToDeleteFiles => 'Файлуудыг устгаж чадсангүй';

  @override
  String get deleteFiles => 'Файлуудыг устгах';

  @override
  String get director => 'ЗАХИРАЛ';

  @override
  String get starring => 'ГОЛ ДҮРД';

  @override
  String get directors => 'НАЙРУУЛАГЧИД';

  @override
  String get writer => 'ЗОХИОЛЧ';

  @override
  String get writers => 'ЗОХИОЛЧИД';

  @override
  String get episodeDirector => 'Ангийн найруулагч';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Ангийн найруулагч)';
  }

  @override
  String get episodeWriter => 'Ангийн зохиолч';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Ангийн зохиолч)';
  }

  @override
  String get guestStar => 'Зочин жүжигчин';

  @override
  String guestStarWithRole(String role) {
    return '$role (Зочин жүжигчин)';
  }

  @override
  String get studio => 'СТУДО';

  @override
  String studioMoreCount(int count) {
    return '+$count бусад';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Ангиуд';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Анги $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Бүлэг $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дуу',
      one: '1 дуу',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бүлэг',
      one: '1 бүлэг',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Төрсөн $date';
  }

  @override
  String died(String date) {
    return 'Нас барсан $date';
  }

  @override
  String age(int age) {
    return 'Нас $age';
  }

  @override
  String get showLess => 'Бага харуулах';

  @override
  String get readMore => 'Дэлгэрэнгүй унших';

  @override
  String get shuffle => 'Холих';

  @override
  String get shuffleAll => 'Бүгдийг холих';

  @override
  String get shuffleAllMusic => 'Бүх хөгжмийг холих';

  @override
  String get carSignInPrompt => 'Утсан дээрээ Moonfin-д нэвтэрнэ үү';

  @override
  String get carServerUnreachable => 'Таны сервертэй холбогдож чадсангүй';

  @override
  String get carListenNow => 'Одоо сонсох';

  @override
  String get carRecentlyPlayed => 'Саяхан тоглуулсан';

  @override
  String get carInstantMix => 'Шууд микс';

  @override
  String downloadsCount(int count) {
    return '$count татагдсан';
  }

  @override
  String get perfectMatch => 'Төгс тохирох';

  @override
  String get aiTranslated => 'AI-аар орчуулсан';

  @override
  String get machineTranslated => 'Машинаар орчуулсан';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Алсын хадмал $action нь энэ хэрэглэгчээс Jellyfin хадмал орчуулгын удирдлагын зөвшөөрөл шаарддаг.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Энэ зүйлийг $action алсын хадмал орчуулгын серверээс олж чадсангүй.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Алсын хадмал $action амжилтгүй болсон: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Алсын хадмал $action амжилтгүй болсон (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return '$action алсаас хадмал орчуулга хийж чадсангүй.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\"-н татаж авсан бүх анги';
  }

  @override
  String get deleteSeasonFiles => 'Энэ улирлын татаж авсан бүх анги';

  @override
  String get stillWatching => 'Үзсээр л байна уу?';

  @override
  String get unableToLoadTrailerStream => 'Чиргүүл урсгалыг ачаалах боломжгүй.';

  @override
  String get trailerTimedOut => 'Чиргүүл ачаалах явцад хугацаа хэтэрсэн.';

  @override
  String get playbackFailedForTrailer => 'Энэ трейлерийг тоглуулж чадсангүй.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Офлайн тоглуулах үед дамжуулах боломжгүй.';

  @override
  String castActionFailed(String label, String error) {
    return '$label үйлдэл амжилтгүй болсон: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Дамжуулах дууны хэмжээг тохируулж чадсангүй: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Удирдлага';
  }

  @override
  String get deviceVolume => 'Төхөөрөмжийн эзлэхүүн';

  @override
  String get unavailable => 'Боломжгүй';

  @override
  String get pause => 'Түр зогсоох';

  @override
  String get syncPosition => 'Синк байрлал';

  @override
  String stopCast(String label) {
    return 'Зогс $label';
  }

  @override
  String get playerQueue => 'Тоглуулах дараалал';

  @override
  String get playerPreviousQueueItem => 'Дарааллын өмнөх зүйл';

  @override
  String get playerNextQueueItem => 'Дарааллын дараагийн зүйл';

  @override
  String get queueIsEmpty => 'Дараалал хоосон байна';

  @override
  String trackNumber(int number) {
    return '$number-р дуу';
  }

  @override
  String get remotePlayback => 'Алсын тоглуулах';

  @override
  String get castingToGoogleCast => 'Google Cast руу дамжуулж байна';

  @override
  String get castingViaAirPlay => 'AirPlay-р дамжуулж байна';

  @override
  String get castingViaDlna => 'DLNA-р дамжуулж байна';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Түгжээг тайлахын тулд удаан дарна уу';

  @override
  String get off => 'Унтраах';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Аудио саатал';

  @override
  String delayMinusMs(int value) {
    return '-$valueмс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$valueмс';
  }

  @override
  String get subtitleDelay => 'Хадмал орчуулгын саатал';

  @override
  String get reset => 'Дахин тохируулах';

  @override
  String get unknown => 'Тодорхойгүй';

  @override
  String get unknownSize => 'Хэмжээ тодорхойгүй';

  @override
  String get unknownCodec => 'Тодорхойгүй кодек';

  @override
  String get playbackInformation => 'Тоглуулах мэдээлэл';

  @override
  String get showMpvStats => 'mpv статистик харуулах (Shift+I)';

  @override
  String get hideMpvStats => 'mpv статистик нуух (Shift+I)';

  @override
  String get showPlaybackStats => 'Тоглуулалтын статистик харуулах';

  @override
  String get hidePlaybackStats => 'Тоглуулалтын статистик нуух';

  @override
  String get playbackStatsNetworkActivity => 'Сүлжээний идэвхжил';

  @override
  String get playbackStatsBufferHealth => 'Буферийн төлөв';

  @override
  String get playbackStatsBufferMemory => 'Буферийн санах ой';

  @override
  String get playbackStatsRebuffers => 'Дахин буферлэлт';

  @override
  String get keyboardShortcutsTitle => 'Гарын товчлолууд';

  @override
  String get keyboardShortcutsSubtitle =>
      'Апп, видео тоглуулагч болон уншигчийн товчлуурууд';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Видео тоглож байхад тоглуулагчаас гаралгүйгээр энэ жагсаалтыг харахын тулд ? эсвэл F1 товчийг дарна уу.';

  @override
  String get keyboardShortcutsSectionApp => 'Хаа сайгүй';

  @override
  String get keyboardShortcutsSectionAppScope => 'Аль ч дэлгэц дээр';

  @override
  String get keyboardShortcutsSectionPlayer => 'Видео тоглуулагч';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Видео нээлттэй, тоглож эсвэл түр зогссон үед';

  @override
  String get keyboardShortcutsSectionReader => 'Ном болон комик уншигч';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Ном эсвэл комик уншиж байх үед';

  @override
  String get keyNameArrowKeys => 'Сумтай товчнууд';

  @override
  String get keyNameSpace => 'Зай';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Устгах';

  @override
  String get keyNameDelete => 'Устгах';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Нүүр';

  @override
  String get keyNameEnd => 'Дуусах';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Гүйлгэх дугуй';

  @override
  String get shortcutMoveFocus => 'Зүйлсийн хооронд шилжих';

  @override
  String get shortcutActivate => 'Сонгосон зүйлийг нээх';

  @override
  String get shortcutGoBack => 'Буцах';

  @override
  String get shortcutToggleFullscreen => 'Бүтэн дэлгэц болгох эсвэл гарах';

  @override
  String get shortcutQuit => 'Moonfin-ээс гарах';

  @override
  String get shortcutPlayPause => 'Тоглуулах эсвэл түр зогсоох';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Удирдлага харуулах, харагдаж байвал тоглуулах/түр зогсоох';

  @override
  String get shortcutSeekBack => 'Ухраах (удаан дарвал илүү хол шилжинэ)';

  @override
  String get shortcutSeekForward =>
      'Урагшлуулах (удаан дарвал илүү хол шилжинэ)';

  @override
  String get shortcutVolumeUp => 'Дуу чангалах';

  @override
  String get shortcutVolumeDown => 'Дуу багасгах';

  @override
  String get shortcutMute => 'Дуу хаах эсвэл нээх';

  @override
  String get shortcutToggleSubtitles => 'Хадмал орчуулга асаах эсвэл унтраах';

  @override
  String get shortcutSlower => 'Удаашруулах';

  @override
  String get shortcutFaster => 'Хурдасгах';

  @override
  String get shortcutPlaybackInfo => 'Тоглуулалтын мэдээлэл харуулах';

  @override
  String get shortcutMpvStats => 'mpv статистик асаах эсвэл унтраах';

  @override
  String get shortcutRecropBlackBars => 'Хар хүрээг дахин тайрах';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Бүтэн дэлгэцээс гарах, үгүй бол зогсоох';

  @override
  String get shortcutHideControls => 'Удирдлага нуух';

  @override
  String get shortcutStopPlayback => 'Тоглуулахыг зогсоох';

  @override
  String get shortcutNextItem => 'Дараагийн зүйл';

  @override
  String get shortcutPreviousItem => 'Өмнөх зүйл';

  @override
  String get shortcutSkipSegment => 'Гарч ирсэн үед эхлэл эсвэл титр алгасах';

  @override
  String get shortcutShowShortcuts => 'Энэ жагсаалтыг харуулах';

  @override
  String get shortcutNextPage => 'Дараагийн хуудас';

  @override
  String get shortcutPreviousPage => 'Өмнөх хуудас';

  @override
  String get shortcutScrollPage => 'Хуудас гүйлгэх (цахим ном)';

  @override
  String get shortcutFirstPage => 'Эхний хуудас, эсвэл бүлгийн эхлэл';

  @override
  String get shortcutLastPage => 'Сүүлийн хуудас, эсвэл бүлгийн төгсгөл';

  @override
  String get shortcutZoom => 'Томруулах эсвэл жижигрүүлэх (комикс)';

  @override
  String get shortcutResetZoom => 'Томруулалт сэргээх (комикс)';

  @override
  String get playback => 'Тоглуулах';

  @override
  String get playMethod => 'Тоглоомын арга';

  @override
  String get directPlay => 'Шууд тоглох';

  @override
  String get directStream => 'Шууд дамжуулалт';

  @override
  String get transcoding => 'Код хувиргах';

  @override
  String get transcodeReasons => 'Код хувиргах шалтгаанууд';

  @override
  String get player => 'Тоглуулагч';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Битийн хурд';

  @override
  String get video => 'Видео';

  @override
  String get resolution => 'Шийдвэр';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Видео дүрслэгч';

  @override
  String get videoRendererDescription =>
      'Тусдаа цонх нь хамгийн жигд хөдөлгөөн өгч, HDR дохиог дэлгэцэд өөрчлөлтгүй дамжуулна. Видео хэвийн тоглохгүй бол өөр сонголт туршиж үзнэ үү.';

  @override
  String get videoRendererNativeWindow => 'Тусдаа цонх (санал болгох)';

  @override
  String get videoRendererNativeHdrOnly => 'Зөвхөн HDR үед тусдаа цонх';

  @override
  String get videoRendererInApp => 'Апп дотор (хуучин)';

  @override
  String get track => 'Трек';

  @override
  String get channels => 'Сувгууд';

  @override
  String get format => 'Формат';

  @override
  String get external => 'Гадаад';

  @override
  String get embedded => 'Суулгасан';

  @override
  String castSessionError(String protocol) {
    return '$protocol сессийн алдаа';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Номын дэлгэрэнгүйг ачаалж чадсангүй: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Энэ платформ дээр апп доторх EPUB дүрслэл хараахан боломжгүй байна.';

  @override
  String get bookReadingUnavailableTitle => 'Apple TV дээр ном унших боломжгүй';

  @override
  String get bookReadingUnavailableMessage =>
      'Уншихын тулд утас, таблет эсвэл компьютер дээрх Moonfin-ээр нээнэ үү. Аудио номыг энд тоглуулж болно.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Энэ форматыг (.$extension) одоохондоо апп дотор харуулах боломжгүй.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Энэ платформ дээр суулгагдсан баримт бичгийг үзүүлэх боломжгүй.';

  @override
  String get couldNotOpenExternalViewer => 'Гадаад үзэгчийг нээж чадсангүй.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Апп-доторх уншигчийг нээж чадсангүй: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Хавчуурга $label дээр аль хэдийн хадгалагдсан.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Хавчуурга нэмсэн: $label';
  }

  @override
  String get noBookmarksYet =>
      'Одоогоор хавчуурга алга.\nУншиж байхдаа хавчуургын дүрс дээр товшоод байрлалаа хадгална уу.';

  @override
  String get noTableOfContentsAvailable => 'Агуулгын хүснэгт байхгүй';

  @override
  String pageLabel(int number) {
    return 'Хуудас $number';
  }

  @override
  String get position => 'Албан тушаал';

  @override
  String get bookReader => 'Ном уншигч';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% уншсан';
  }

  @override
  String get updating => 'Шинэчилж байна...';

  @override
  String get markUnread => 'Уншаагүй гэж тэмдэглэ';

  @override
  String get markAsRead => 'Уншсан гэж тэмдэглэх';

  @override
  String get reloadReader => 'Уншигчийг дахин ачаална уу';

  @override
  String get noPagesFound => 'Ямар ч хуудас олдсонгүй.';

  @override
  String get failedToDecodePageImage => 'Хуудасны зургийг тайлж чадсангүй.';

  @override
  String resetZoom(String zoom) {
    return 'Томруулахыг дахин тохируулах (${zoom}x)';
  }

  @override
  String get singlePage => 'Нэг хуудас';

  @override
  String get twoPageSpread => 'Хоёр хуудасны тархалт';

  @override
  String get addBookmark => 'Хавчуурга нэмэх';

  @override
  String get bookmarksEllipsis => 'Хавчуурга...';

  @override
  String get markedAsRead => 'Уншсан гэж тэмдэглэсэн';

  @override
  String get markedAsUnread => 'Уншаагүй гэж тэмдэглэсэн';

  @override
  String failedToUpdateReadState(String error) {
    return 'Уншсан төлөвийг шинэчилж чадсангүй: $error';
  }

  @override
  String get themeSystem => 'Сэдэв: Систем';

  @override
  String get themeLight => 'Сэдэв: Гэрэл';

  @override
  String get themeDark => 'Сэдэв: Харанхуй';

  @override
  String get themeSepia => 'Сэдэв: Сепиа';

  @override
  String get invertColorsFixedLayout => 'Өнгө хувиргах (тогтмол байршил)';

  @override
  String get invertColorsPdf => 'Өнгө хувиргах (PDF)';

  @override
  String get preparingInAppReader => 'Апп-доторх уншигч бэлтгэж байна...';

  @override
  String get pdfDataNotAvailable => 'PDF өгөгдөл байхгүй байна.';

  @override
  String get readerFallbackModeActive =>
      'Уншигчийн нөхөн сэргээх горим идэвхтэй байна';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Энэ платформ нь $extension файлд суулгагдсан баримт бичгийн системийг байршуулах боломжгүй.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Дэмжигдсэн платформ (Android, iOS, macOS) руу шилжсэний дараа Reload Reader ашиглана уу.';

  @override
  String get openExternally => 'Гаднах байдлаар нээх';

  @override
  String get noEpubChaptersFound => 'EPUB бүлэг олдсонгүй.';

  @override
  String get readerNotReady => 'Уншигч бэлэн биш байна.';

  @override
  String get seriesRecordings => 'Цуврал бичлэгүүд';

  @override
  String get now => 'Одоо';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Мэдээ';

  @override
  String get kids => 'Хүүхдүүд';

  @override
  String get premiere => 'Нээлтийн үзүүлбэр';

  @override
  String get guideRepeatBadge => 'Давт';

  @override
  String get guideTimeline => 'Хөтөч он цагийн хэлхээс';

  @override
  String failedToLoadGuide(String error) {
    return 'Удирдамжийг ачаалж чадсангүй: $error';
  }

  @override
  String get noChannelsFound => 'Суваг олдсонгүй';

  @override
  String get noProgramData => 'Хөтөлбөрийн мэдээлэл байхгүй';

  @override
  String get liveBadge => 'ШУУД';

  @override
  String get liveTvJumpToLive => 'Шууд руу шилжих';

  @override
  String guideNextProgram(String time, String title) {
    return 'Дараах: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesм үлдсэн';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursц үлдсэн';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursц $minutesм үлдсэн';
  }

  @override
  String get movie => 'Кино';

  @override
  String get removedFromFavoriteChannels => 'Дуртай сувгуудаас хасагдсан';

  @override
  String get addedToFavoriteChannels => 'Дуртай сувгууддаа нэмсэн';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Дуртай сувгийг шинэчилж чадсангүй';

  @override
  String get unfavoriteChannel => 'Дургүй суваг';

  @override
  String get favoriteChannel => 'Дуртай суваг';

  @override
  String get record => 'Бичих';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Дараагийн цуврал бичлэг: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Цувралын бичлэг товлогдсон ч хөтөлбөрт удахгүй гарах анги алга байна';

  @override
  String get seriesRecordingSkipsShowing =>
      'Цувралын бичлэг энэ гаралтыг алгасна';

  @override
  String get seriesRecordingEpisodesQuestion => 'Аль ангиудыг бичих вэ?';

  @override
  String get seriesRecordingAllEpisodes => 'Бүх анги';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Давталтын хамт бүх гаралт';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Өмнө нь бичээгүй ангиуд';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Санд байгаа ангиудыг алгасаж, анги бүрийг нэг удаа бичнэ';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Зөвхөн шинэ ангиуд';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Давталтгүй, зөвхөн анхны гаралт';

  @override
  String get seriesRecordingSettings => 'Цувралын тохиргоо';

  @override
  String get seriesRecordingUpdated => 'Цувралын бичлэг шинэчлэгдлээ';

  @override
  String get failedToUpdateSeriesRecording =>
      'Цувралын бичлэгийг шинэчилж чадсангүй';

  @override
  String get recordCurrentEpisode => 'Энэ ангийг бичих';

  @override
  String get recordCurrentProgram => 'Энэ нэвтрүүлгийг бичих';

  @override
  String get cancelCurrentRecording => 'Энэ бичлэгийг цуцлах';

  @override
  String get cancelRecordingAction => 'Бичлэгийг цуцлах';

  @override
  String get programSetToRecord => 'Програмыг бичихээр тохируулсан';

  @override
  String get recordingCancelled => 'Бичлэгийг цуцалсан';

  @override
  String get unableToCreateRecording => 'Бичлэг үүсгэх боломжгүй';

  @override
  String get recordSeries => 'Цуврал бичих';

  @override
  String get seriesSetToRecord => 'Цувралыг бичихээр тохирууллаа';

  @override
  String get seriesRecordingCancelled => 'Цувралын бичлэгийг цуцаллаа';

  @override
  String get unableToCreateSeriesRecording =>
      'Цувралын бичлэг үүсгэж чадсангүй';

  @override
  String get watch => 'Үзэх';

  @override
  String get watchChannelLive => 'Сувгийг шууд үзэх';

  @override
  String get liveTvWatchFromStart => 'Эхнээс нь үзэх';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Энэ нэвтрүүлгийг бичиж байгаа тул эхнээс нь үзэх боломжтой.';

  @override
  String get close => 'Хаах';

  @override
  String failedToPlayChannel(String name) {
    return '$name тоглож чадсангүй';
  }

  @override
  String get playbackStreamLost => 'Тоглуулалт зогссон тул сэргээж чадсангүй.';

  @override
  String get playbackVideoUnsupported =>
      'Энэ төхөөрөмж уг видеоны форматыг тоглуулж чадахгүй байна. Гаднын тоглуулагч туршиж үзнэ үү.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Дахин холбогдож байна… ($attempt/$total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Дэлгэцийг $fps fps-д тааруулж байна…';
  }

  @override
  String get playerLoadingStream => 'Урсгал ачаалж байна...';

  @override
  String get playerStoppingPrevious => 'Өмнөх тоглуулалтыг зогсоож байна...';

  @override
  String get playerRestoringPosition => 'Зогссон хэсэг рүү шилжиж байна...';

  @override
  String get failedToLoadRecordings => 'Бичлэгүүдийг ачаалж чадсангүй';

  @override
  String get scheduledInNext24Hours => 'Дараагийн 24 цагийн хуваарь';

  @override
  String get recentRecordings => 'Сүүлийн үеийн бичлэгүүд';

  @override
  String get tvSeries => 'Телевизийн цуврал';

  @override
  String get failedToLoadSchedule => 'Хуваарийг ачаалж чадсангүй';

  @override
  String get noScheduledRecordings => 'Төлөвлөсөн бичлэг байхгүй';

  @override
  String get cancelRecording => 'Бичлэгийг цуцлах уу?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\"-н төлөвлөсөн бичлэгийг цуцлах уу?';
  }

  @override
  String get no => 'Үгүй';

  @override
  String get yesCancel => 'Тийм ээ, Цуцлах';

  @override
  String get failedToCancelRecording => 'Бичлэгийг цуцалж чадсангүй';

  @override
  String get failedToLoadSeriesRecordings =>
      'Цуврал бичлэгүүдийг ачаалж чадсангүй';

  @override
  String get noSeriesRecordings => 'Цуврал бичлэг байхгүй';

  @override
  String get cancelSeriesRecording => 'Цуврал бичлэгийг цуцлах';

  @override
  String get cancelSeriesRecordingQuestion => 'Цуврал бичлэгийг цуцлах уу?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" бичлэгийг зогсоох уу?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Цуврал бичлэгийг цуцалж чадсангүй';

  @override
  String get searchThisLibrary => 'Энэ номын сангаас хайх...';

  @override
  String get searchEllipsis => 'Хайх...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\"-н илэрц олдсонгүй';
  }

  @override
  String searchFailedError(String error) {
    return 'Хайлт амжилтгүй болсон: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Хайсаар байна: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr бүртгэлийн төрөл';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Орон нутгийн';

  @override
  String get savedMedia => 'Хадгалсан медиа';

  @override
  String get tvShows => 'ТВ шоунууд';

  @override
  String get music => 'Хөгжим';

  @override
  String get musicAlbums => 'Хөгжмийн цомгууд';

  @override
  String get noMediaInFilter => 'Энэ шүүлтүүрт медиа байхгүй байна';

  @override
  String get noDownloadedMediaYet => 'Татаж авсан медиа хараахан алга';

  @override
  String get browseLibrary => 'Номын санг үзэх';

  @override
  String get deleteDownload => 'Татаж авахыг устгах';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" болон түүний файлуудыг устгах уу?';
  }

  @override
  String tracksCount(int count) {
    return '$count замууд';
  }

  @override
  String get album => 'Цомог';

  @override
  String get playAlbum => 'Цомог тоглох';

  @override
  String failedToLoadAlbum(String error) {
    return 'Цомгийг ачаалж чадсангүй: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name-д татагдсан дуу олдсонгүй.';
  }

  @override
  String get season => 'Улирал';

  @override
  String get errorLoadingEpisodes => 'Ангиудыг ачаалахад алдаа гарлаа';

  @override
  String get noDownloadedEpisodes => 'Татаж авсан анги байхгүй';

  @override
  String get deleteEpisode => 'Ангийг устгах';

  @override
  String removeName(String name) {
    return '\"$name\"-г устгах уу?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'У$season:А$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Анги $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return '$first-$last-р анги';
  }

  @override
  String get seriesNotFound => 'Цуврал олдсонгүй';

  @override
  String get errorLoadingSeries => 'Цувралыг ачаалахад алдаа гарлаа';

  @override
  String get downloadedEpisodes => 'Татаж авсан ангиуд';

  @override
  String seasonNumber(int number) {
    return 'Улирал $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Онцгой';

  @override
  String get deleteSeason => 'Улирлыг устгах';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season-д татагдсан бүх ангийг устгах уу?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count анги',
      one: '1 анги',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Хадгалалтын менежмент';

  @override
  String get storageBreakdown => 'Хадгалалтын задаргаа';

  @override
  String get downloadedItems => 'Татаж авсан зүйлс';

  @override
  String get activeDownloads => 'Идэвхтэй таталтууд';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зүйл',
      one: '1 зүйл',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used / $limit';
  }

  @override
  String get savedMediaSelectItems => 'Зүйлс сонгох';

  @override
  String get savedMediaNoDownloads => 'Одоогоор хадгалсан зүйл алга';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Эхлүүлсэн таталтууд энд гарч ирэх бөгөөд холболтгүй үед ч тоглуулах боломжтой.';

  @override
  String get savedMediaNoActiveDownloads => 'Одоогоор татаж буй зүйл алга';

  @override
  String get savedMediaNoResults => 'Энэ хайлтад тохирох таталт алга';

  @override
  String get savedMediaPlayFromStart => 'Эхнээс нь тоглуулах';

  @override
  String get savedMediaGoToDetails => 'Дэлгэрэнгүй рүү очих';

  @override
  String get savedMediaDeleteDownload => 'Таталт устгах';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season устгах';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count анги устгах',
      one: '1 анги устгах',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Цуврал нээх';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Дараагийн үзээгүй ангийг тоглуулах';

  @override
  String get savedMediaRead => 'Унших';

  @override
  String get savedMediaCancelDownload => 'Таталт цуцлах';

  @override
  String get sortBySize => 'Хэмжээ';

  @override
  String get sortByName => 'Нэр';

  @override
  String get sortByDateAdded => 'Нэмсэн огноо';

  @override
  String get storageLimit => 'Хадгалах хязгаар';

  @override
  String get noLimit => 'Хязгааргүй';

  @override
  String get deleteAllDownloads => 'Бүх таталтыг устгана уу';

  @override
  String get deleteAllDownloadsWarning =>
      'Энэ нь татаж авсан бүх медиа файлыг устгах бөгөөд буцаах боломжгүй.';

  @override
  String get deleteAll => 'Бүгдийг устгах';

  @override
  String get deleteSelected => 'Сонгосоныг устгах';

  @override
  String deleteSelectedCount(int count) {
    return '$count татаж авсан зүйлсийг устгах уу?';
  }

  @override
  String get musicAndAudiobooks => 'Хөгжим ба аудио ном';

  @override
  String get images => 'Зураг';

  @override
  String get database => 'Өгөгдлийн сан';

  @override
  String ofStorageLimit(String limit) {
    return '$limit хязгаарын';
  }

  @override
  String get settings => 'Тохиргоо';

  @override
  String get settingsSearchHint => 'Тохиргоо хайх';

  @override
  String get authentication => 'Баталгаажуулалт';

  @override
  String get autoLoginServerManagement =>
      'Автоматаар нэвтрэх, серверийн удирдлага';

  @override
  String get pinCode => 'ПИН код';

  @override
  String get setUpPinCodeProtection => 'ПИН кодын хамгаалалтыг тохируулна уу';

  @override
  String get parentalControls => 'Эцэг эхийн хяналт';

  @override
  String get contentRatingRestrictions => 'Агуулгын үнэлгээний хязгаарлалт';

  @override
  String get bitRateResolutionBehavior => 'Битийн хурд, нягтрал, зан төлөв';

  @override
  String get languageSizeAppearance => 'Хэл, хэмжээ, гадаад төрх';

  @override
  String get qualityStorage => 'Чанар, хадгалалт';

  @override
  String get mediaRequestIntegration => 'Хэвлэл мэдээллийн хүсэлтийг нэгтгэх';

  @override
  String get switchServer => 'Сервер солих';

  @override
  String get signOut => 'Гарах';

  @override
  String get versionLicenses => 'Хувилбар, лиценз';

  @override
  String get account => 'Данс';

  @override
  String get signInAndSecurity => 'Нэвтрэх ба аюулгүй байдал';

  @override
  String get administration => 'Захиргаа';

  @override
  String get serverSettingsUsersLibraries =>
      'Серверийн тохиргоо, хэрэглэгчид, номын сан';

  @override
  String get customization => 'Тохируулга';

  @override
  String get themeAndLayout => 'Сэдэв ба зохион байгуулалт';

  @override
  String get videoAndSubtitles => 'Видео болон хадмал орчуулга';

  @override
  String get pluginAndRequests => 'Plugin болон хүсэлтүүд';

  @override
  String get customizeAccountPlaybackInterface =>
      'Бүртгэл, тоглуулах болон интерфэйсийн үйлдлийг өөрчлөх';

  @override
  String optionsCount(int count) {
    return '$count сонголтууд';
  }

  @override
  String get themeAndAppearance => 'Сэдэв ба харагдах байдал';

  @override
  String get focusBorderColor => 'Фокус хүрээний өнгө';

  @override
  String get focusColorThemeDefault => 'Загварын үндсэн өнгө';

  @override
  String get watchedIndicators => 'Үзсэн үзүүлэлтүүд';

  @override
  String get showPosterLabels => 'Постерын шошго';

  @override
  String get showPosterLabelsSubtitle =>
      'Постер дээр 4K, HDR зэрэг тэмдэглэгээ харуулна.';

  @override
  String get always => 'Үргэлж';

  @override
  String get mixedRowsOnly => 'Зөвхөн холимог эгнээнд';

  @override
  String get hideUnwatched => 'Үзээгүй нуух';

  @override
  String get episodesOnly => 'Зөвхөн ангиуд';

  @override
  String get never => 'Хэзээ ч үгүй';

  @override
  String get focusExpansionAnimation => 'Фокус өргөтгөх хөдөлгөөнт дүрс';

  @override
  String get desktopUiScale => 'Ширээний UI масштаб';

  @override
  String get scaleFocusedCards =>
      'Төвлөрсөн эсвэл дээш өргөгдсөн картууд болон хавтангуудыг масштабаар тохируулна уу';

  @override
  String get seriesThumbnails => 'Цуврал өнгөц зураг';

  @override
  String get seriesThumbnailsDescription =>
      'Зөвхөн анги: мөр тус бүрийн зургийн төрөлд тохирсон цуврал урлагийн бүтээлийг ашиглана уу';

  @override
  String get homeRowInfoOverlay => 'Нүүр хуудасны эгнээний мэдээллийн давхарга';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Нүүр мөрийг үзэх үед гарчиг болон мета өгөгдлийг харуул';

  @override
  String get clockDisplay => 'Цагны дэлгэц';

  @override
  String get inMenus => 'Цэс дотор';

  @override
  String get inVideo => 'Видеонд';

  @override
  String get seasonalEffects => 'Улирлын нөлөө';

  @override
  String get seasonalEffectsDescription => 'Визуал эффект, улирлын чимэглэл';

  @override
  String get loadingAnimation => 'Ачаалах анимэйшн';

  @override
  String get loadingAnimationDescription =>
      'Moonfin даяар ашиглах ачаалах хөдөлгөөнт дүрсийг тохируулах';

  @override
  String get loadingAnimationConfiguration => 'Ачаалах анимэйшний тохиргоо';

  @override
  String get loadingAnimationImage => 'Зураг';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin лого';

  @override
  String get loadingAnimationImageSpinner => 'Эргэлдэгч';

  @override
  String get loadingAnimationImageRunner => 'Гүйгч';

  @override
  String get loadingAnimationImageMoonPhases => 'Сарны фаз';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'Анимэйшний хэмжээ';

  @override
  String get loadingAnimationSizeThumbnail => 'Өнгөц зураг';

  @override
  String get loadingAnimationSizeSmall => 'Жижиг';

  @override
  String get loadingAnimationSizeMedium => 'Дунд зэрэг';

  @override
  String get loadingAnimationSizeLarge => 'Том';

  @override
  String get loadingAnimationPosition => 'Анимэйшний байрлал';

  @override
  String get loadingAnimationPositionTopLeft => 'Зүүн дээд';

  @override
  String get loadingAnimationPositionTopCenter => 'Дээд төв';

  @override
  String get loadingAnimationPositionTopRight => 'Баруун дээд';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Зүүн дунд';

  @override
  String get loadingAnimationPositionMiddle => 'Дунд';

  @override
  String get loadingAnimationPositionMiddleRight => 'Баруун дунд';

  @override
  String get loadingAnimationPositionBottomLeft => 'Зүүн доод';

  @override
  String get loadingAnimationPositionBottomCenter => 'Доод төв';

  @override
  String get loadingAnimationPositionBottomRight => 'Баруун доод';

  @override
  String get loadingAnimationPositionBouncing => 'Үсрэх';

  @override
  String get loadingAnimationSpeed => 'Анимэйшний хурд';

  @override
  String get loadingAnimationSpeedSlow => 'Удаан';

  @override
  String get loadingAnimationSpeedModerate => 'Дунд зэрэг';

  @override
  String get loadingAnimationSpeedFast => 'Хурдан';

  @override
  String get loadingAnimationSpeedUltra => 'Хэт хурдан';

  @override
  String get showLoadingAnimationText => 'Текст харуулах';

  @override
  String get loadingAnimationPreview => 'Урьдчилан харах';

  @override
  String get snow => 'Цас';

  @override
  String get fireworks => 'Галын наадам';

  @override
  String get confetti => 'Конфетти';

  @override
  String get fallingLeaves => 'Унаж буй навчис';

  @override
  String get seasonalChristmas => 'Зул сар';

  @override
  String get seasonalPetals => 'Хаврын дэлбээ';

  @override
  String get seasonalFireflies => 'Гэрэлт цох';

  @override
  String get seasonalHalloween => 'Хэллоуин';

  @override
  String get seasonalDensity => 'Нягт';

  @override
  String get seasonalDensityLight => 'Хөнгөн';

  @override
  String get seasonalDensityNormal => 'Ердийн';

  @override
  String get seasonalDensityHeavy => 'Өтгөн';

  @override
  String get seasonalFollower => 'Сонголт дагагч';

  @override
  String get seasonalFollowerDescription =>
      'Нүүр дээр сонгосон зүйлийг Хэллоуины төлгийн заагч зэрэг баярын дүрс дагана';

  @override
  String get seasonalFollowerPointerDescription =>
      'Нүүр хуудсан дээр Хэллоуины самбарын заагч зэрэг баярын дүрс хулганы заагчийг орлоно';

  @override
  String get seasonalRow => 'Улирлын эгнээ';

  @override
  String get seasonalRowDescription =>
      'Таны сан дахь баярын кинонуудаас эгнээ үүсгэж, боломжтой үед Seerr-ээс санал болгоно.';

  @override
  String get seasonalRowSubtitle => 'Улирлын';

  @override
  String get seasonalRowCountry => 'Улс';

  @override
  String get seasonalRowCountryAuto => 'Автомат';

  @override
  String get countryUnitedStates => 'Америкийн Нэгдсэн Улс';

  @override
  String get countryCanada => 'Канад';

  @override
  String get seasonalRowCountryOther => 'Бусад';

  @override
  String get seasonalRowHolidays => 'Баярын өдрүүд';

  @override
  String get seasonalRowHolidaysHint =>
      'Тухайн баярын мөрийг нуухын тулд тэмдэглэгээг нь авна уу.';

  @override
  String get seasonalRowAllYear => 'Жилийн турш харуулах';

  @override
  String get seasonalRowAllYearDescription =>
      'Баярын өдрөөс бусад үед ч баярын мөрийг харуулах бөгөөд өдөр бүр сонгосон өөр баяр харагдана.';

  @override
  String get holidayNewYear => 'Шинэ жил';

  @override
  String get holidayValentines => 'Гэгээн Валентины өдөр';

  @override
  String get holidayEaster => 'Улаан өндөгний баяр';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Хэллоуин';

  @override
  String get holidayThanksgiving => 'Талархлын баяр';

  @override
  String get holidayChristmas => 'Зул сарын кинонууд';

  @override
  String get holidayLunarNewYear => 'Сар шинийн баяр';

  @override
  String get holidayDiwali => 'Дивали';

  @override
  String get themeMusic => 'Сэдвийн хөгжим';

  @override
  String get playThemeMusicOnDetailPages =>
      'Дэлгэрэнгүй хуудсууд дээр сэдэвчилсэн хөгжмийг тоглуулаарай';

  @override
  String get themeMusicVolume => 'Сэдвийн хөгжмийн хэмжээ';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Гэрийн эгнээнд сэдэвчилсэн хөгжим';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Үндсэн дэлгэцийг үзэх үед тоглуулаарай';

  @override
  String get loopThemeMusic => 'Сэдвийн хөгжмийг давтах';

  @override
  String get loopThemeMusicSubtitle =>
      'Нэг удаа тоглуулахын оронд дууг давтана';

  @override
  String get detailsBackgroundBlur =>
      'Дэлгэрэнгүй мэдээлэл Дэвсгэр бүдгэрүүлэх';

  @override
  String get detailsBackgroundOpacity => 'Дэвсгэрийн тунгалаг бус байдал';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Арын дэвсгэрийг бүдгэрүүлэх';

  @override
  String get maxStreamingBitrate => 'Хамгийн их урсгалын битийн хурд';

  @override
  String get maxResolution => 'Хамгийн их нарийвчлал';

  @override
  String get playerZoomMode => 'Тоглогчийн томруулах горим';

  @override
  String get settingsScrollWheelAction => 'Хулганы гүйлгэх дугуй';

  @override
  String get settingsScrollWheelActionDescription =>
      'Тоглуулж байх үед видеон дээр хулганы дугуйг гүйлгэхэд юу хийхийг сонгоно уу.';

  @override
  String get scrollWheelActionOff => 'Унтраах';

  @override
  String get scrollWheelActionSeek => 'Гүйлгэх (урагш / хойш)';

  @override
  String get scrollWheelActionVolume => 'Дууны хэмжээ';

  @override
  String get playerTooltipVolume => 'Дууны хэмжээ';

  @override
  String get fit => 'Тохиромжтой';

  @override
  String get autoCrop => 'Автомат тайрах';

  @override
  String get cropBlackBars => 'Хар хүрээ тайрах';

  @override
  String get settingsCropBlackBarsDescription =>
      'Тоглуулж эхэлсний дараа дүрсэнд суулгасан хар хүрээг илрүүлж тайран, дэлгэц дүүргэнэ. Тоглуулагчийн томруулах товчоор дахин тайрч болно.';

  @override
  String get cropBlackBarsRecropInterval => 'Дахин тайрах давтамж';

  @override
  String get cropBlackBarsOnce => 'Эхлэхэд нэг удаа';

  @override
  String get cropBlackBarsEverySecond => 'Секунд тутам';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Тоглуулах явцад дэлгэцийн харьцааны өөрчлөлтийг дагана.';

  @override
  String get playerRecroppingBlackBars => 'Хар хүрээг дахин тайрч байна';

  @override
  String get playerBlackBarsCropped => 'Хар хүрээг тайрлаа';

  @override
  String get playerNoBlackBarsFound => 'Хар хүрээ олдсонгүй';

  @override
  String get playerBlackBarsNotDetected =>
      'Хар хүрээ илрүүлж чадсангүй. Илүү гэрэлтэй хэсэгт дахин оролдоно уу';

  @override
  String get stretch => 'Сунгах';

  @override
  String get refreshRateSwitching => 'Сэргээх хурдыг өөрчлөх';

  @override
  String get disabled => 'Идэвхгүй';

  @override
  String get manual => 'Гар аргаар';

  @override
  String get autoDetect => 'Автоматаар таних';

  @override
  String get scaleOnTv => 'Зурагтаар масштаблах';

  @override
  String get scaleOnDevice => 'Төхөөрөмж дээрх масштаб';

  @override
  String get trickPlay => 'Трик тоглох';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Хайх үед урьдчилан харах өнгөц зургийг харуул';

  @override
  String get trickplayDisplayStyleSingle => 'Дан жижиг зураг';

  @override
  String get trickplayDisplayStyleStrip => 'Хальсан тууз';

  @override
  String get trickplayModeFull => 'Бүтэн дэлгэц';

  @override
  String get trickplaySettingsPreviewHint =>
      'Гүйлгэж урьдчилан харахын тулд гулсуурыг чирнэ үү';

  @override
  String get trickplayPreviewScale => 'Урьдчилан харах хэмжээ';

  @override
  String get trickplayVerticalOffset => 'Гүйлгэх зурааснаас зай';

  @override
  String get trickplayFollowScrubPosition => 'Гүйлгэсэн байрлалыг дагах';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Урьдчилан харах зураг голд тогтохгүй, гүйлгэх мөрний дагуу хамт гулсана';

  @override
  String get trickplayPauseWhileScrubbing => 'Гүйлгэх үед түр зогсоох';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Гүйлгэх үед тоглуулалт түр зогсож, тоглуулах товч дарахад үргэлжилнэ. Тасралтгүй тоглуулж шууд шинэ хэсэг рүү шилжихийн тулд үүнийг унтраана уу';

  @override
  String get showDescriptionOnPause => 'Түр зогсолт дээр тайлбарыг харуулах';

  @override
  String get dimVideoShowOverview =>
      'Түр зогсоох үед видеог бүдгэрүүлж, тойм текстийг харуул';

  @override
  String get showChapterMarkers => 'Бүлгийн тэмдэглэгээ';

  @override
  String get showChapterMarkersDescription =>
      'Гүйлгэх мөр дээр бүлэг бүрийн эхлэлийг тэмдэглэх';

  @override
  String get osdLockButton => 'OSD түгжээний товчлуур';

  @override
  String get osdLockButtonDescription =>
      'Удаан дарах хүртэл мэдрэгчтэй оролтыг блоклодог түгжих товчлуурыг харуул';

  @override
  String get playerSwipeGestures => 'Дуу, гэрэл шударч тохируулах';

  @override
  String get playerSwipeGesturesDescription =>
      'Тоглуулагч дээр зүүн талд гэрэл, баруун талд дууг өөрчлөхийн тулд дээш эсвэл доош шударна уу';

  @override
  String get playerSwipeSeek => 'Шударч гүйлгэх';

  @override
  String get playerSwipeSeekDescription =>
      'Удирдлага нуугдсан үед ухраах эсвэл урагшлуулахын тулд тоглуулагч дээр зүүн эсвэл баруун тийш шударна уу';

  @override
  String get invertGestureIndicators => 'Дохионы заагчийн байрлалыг солих';

  @override
  String get invertGestureIndicatorsDescription =>
      'Гэрэл болон дууны харагдах заагчийг шударсан талтай ижил эсвэл эсрэг талд байрлуулна';

  @override
  String get gestureIndicatorSame => 'Ижил';

  @override
  String get gestureIndicatorInverted => 'Эсрэг';

  @override
  String get osdButtons => 'Тоглуулагчийн товчнууд';

  @override
  String get osdButtonsDescription => 'Тоглуулагчид харуулах товчуудыг сонгох';

  @override
  String get osdButtonsSectionDescription =>
      'Тоглуулах удирдлага үргэлж харагдана. Доорх зүйлсийг өөрийнхөөрөө тохируулах боломжтой бөгөөд төхөөрөмжийн төрөл бүр тусдаа жагсаалт хадгална.';

  @override
  String get detailButtons => 'Үйлдлийн товчнууд';

  @override
  String get detailButtonsDescription =>
      'Дэлгэрэнгүй дэлгэцэд харуулах товчуудыг сонгох';

  @override
  String get detailButtonsSectionDescription =>
      'Тоглуулах товч үргэлж эхэнд, түгжигдсэн товчнууд үргэлж харагдана. Бусдыг нь өөрийнхөөрөө тохируулах боломжтой бөгөөд төхөөрөмжийн төрөл бүр тусдаа жагсаалт хадгална.';

  @override
  String get actionButtonsOnScreen => 'Дэлгэц дэх үйлдлийн товчнууд';

  @override
  String get actionButtonsOnScreenDescription =>
      '\"Бусад үйлдэл\" цэс рүү хураагдахаас өмнө хэдэн үйлдлийн товч харагдахыг тохируулна.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage дээд тал нь 5 товч, Quick Look 6, харин Frost дэлгэцээс хамааран 5 эсвэл 6 товч харуулна. Үлдсэн нь Бусад хэсэгт байна.';

  @override
  String get actionButtonsOnScreenAuto => 'Автомат (Загварын өгөгдмөл)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Зөвхөн тоглуулах)';

  @override
  String get actionButtonsOnScreenAll => 'Бүгд (Хэвтээ гүйлгэлт)';

  @override
  String get detailMetadata => 'Мета өгөгдлийн мөр';

  @override
  String get detailMetadataDescription =>
      'Дэлгэрэнгүй дэлгэцэд харуулах мета мэдээллийг сонгож, дарааллыг нь өөрчлөх';

  @override
  String get detailMetadataSectionDescription =>
      'Мета өгөгдлийн зүйлсийг асааж эсвэл унтрааж, дэлгэрэнгүй дэлгэцэд харагдах дарааллыг тохируулна уу. Төхөөрөмжийн төрөл бүр тусдаа жагсаалт хадгална.';

  @override
  String get detailMetadataYear => 'Гарсан он';

  @override
  String get detailMetadataParentalRating => 'Насны ангилал';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Үргэлжлэх хугацаа ба улирал';

  @override
  String get detailMetadataStatus => 'Цуврал статус';

  @override
  String get detailMetadataStatusSubtitle =>
      'Цуврал үргэлжилж байгаа, дууссан эсвэл эргэн ирэх эсэхийг харуулна';

  @override
  String get detailMetadataGenres => 'Төрөл';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr бэлэн байдал';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr-ээс хүсэлт болон медиа бэлэн эсэхийг харуулна';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Удахгүй гарах ангиуд';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Удахгүй гарах огноог харуулахын тулд Sonarr болон TMDB ашиглана';

  @override
  String get detailSections => 'Хэсгүүд';

  @override
  String get detailSectionsDescription =>
      'Дэлгэрэнгүй дэлгэцийн харуулах хэсгүүдийг сонгох';

  @override
  String get detailSectionsScreenDescription =>
      'Зөвхөн одоогийн Дэлгэрэнгүй хуудасны хэв маягт харуулах боломжтой хэсгүүд жагсаагдсан. Аль нэгийг нь нуувал уг хэсэгтэй бүх хэв маягт нуугдана.';

  @override
  String get detailSectionGroupHeader => 'Толгой хэсэг';

  @override
  String get detailSectionGroupSections => 'Хэсгүүд';

  @override
  String get detailSectionGroupPerson => 'Уран бүтээлчийн хуудсууд';

  @override
  String get detailSectionGroupCollection => 'Цуглуулгын хуудсууд';

  @override
  String get detailSectionGroupOther => 'Бусад';

  @override
  String get detailSectionLogo => 'Лого';

  @override
  String get detailSectionLogoSubtitle =>
      'Унтраалттай үед нэрийг текстээр харуулна';

  @override
  String get detailSectionTagline => 'Шилдэг үг';

  @override
  String get detailSectionPoster => 'Зурагт хуудас';

  @override
  String get detailSectionVersionBadge => 'Хувилбарын тэмдэг';

  @override
  String get detailSectionUpNext => 'Дараагийн';

  @override
  String get detailSectionLyrics => 'Дууны үг';

  @override
  String get detailSectionCast => 'Дамжуулах';

  @override
  String get detailSectionCastSubtitle => 'Цуглуулгын хуудсанд мөн харуулах';

  @override
  String get detailSectionCrew => 'Найруулагчид ба зохиолчид';

  @override
  String get detailSectionStudios => 'Студиуд';

  @override
  String get detailSectionChapters => 'Бүлгүүд';

  @override
  String get detailSectionExtras => 'Нэмэлтүүд';

  @override
  String get detailSectionCollections => 'Цуглуулга';

  @override
  String get detailSectionMoreLikeThis => 'Илүү үүнтэй төстэй';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Мөн төстэй цомог, уран бүтээлчид';

  @override
  String get detailSectionMoreEpisodes => 'Бусад ангиуд';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Ангийн хуудас дээр';

  @override
  String get detailSectionMediaInfo => 'Медиа мэдээлэл';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Файл, урсгалууд болон Шууд тоглуулах шалгалт';

  @override
  String get detailSectionSeerrGenresTags => 'Төрөл ба шошго';

  @override
  String get detailSectionSeerrStats => 'Үзүүлэлтүүд';

  @override
  String get detailSectionSeerrStreaming => 'Стрийминг үйлчилгээнүүд';

  @override
  String get seerrStreamingOn => 'Цацагдаж буй платформууд';

  @override
  String get detailSectionSeerrRecommendations => 'Зөвлөмж';

  @override
  String get detailSectionSeerrSimilar => 'Төстэй бүтээлүүд';

  @override
  String get detailSectionSeerrCollection => 'Цуглуулгын баннер';

  @override
  String get detailSectionSeerrPersonAppearances => 'Оролцоо';

  @override
  String get detailSectionSeerrPersonCrew => 'Бүтээлч багийн бүтээлүүд';

  @override
  String get detailSectionPersonPagesSubtitle => 'Уран бүтээлчийн хуудас дээр';

  @override
  String get detailSectionBiography => 'Намтар';

  @override
  String get detailSectionBirthplace => 'Төрсөн газар';

  @override
  String get detailSectionPersonLinks => 'Холбоосууд';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB болон нийгмийн сүлжээ';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist загвараас Spotlight загварт шилжүүлдэг хуудсанд харагдана';

  @override
  String get detailSectionGuestAppearances => 'Зочноор оролцсон';

  @override
  String get detailSectionMusicVideos => 'Хөгжмийн клипүүд';

  @override
  String get detailSectionPlaylistOrder => 'Тоглуулах жагсаалтын дараалал';

  @override
  String get detailSectionBookGenres => 'Номын төрлүүд';

  @override
  String get detailSectionPhotoExif => 'Зургийн дэлгэрэнгүй';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Дараагийнх: $date (У$season:А$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Өнөөдөр';

  @override
  String get upcomingEpisodeTomorrow => 'Маргааш';

  @override
  String get radarrCalendarRow => 'Удахгүй гарах кинонууд (Radarr)';

  @override
  String get sonarrCalendarRow => 'Удахгүй гарах цувралууд (Sonarr)';

  @override
  String get mergedCalendarRow => 'Удахгүй гарах бүтээлүүд';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr болон Sonarr хуанли';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr хуанли';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr хуанли';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days хоногийн дараа',
      one: 'Маргааш',
      zero: 'Өнөөдөр',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Кино театр';

  @override
  String get calendarReleaseDigital => 'Дижитал';

  @override
  String get calendarReleasePhysical => 'Биет';

  @override
  String get upcomingCalendars => 'Удахгүй гарах хуанлиуд';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr болон Sonarr мөрүүдэд юу харуулахыг сонгоно уу.';

  @override
  String get radarrCalendarShowCinema => 'Удахгүй кино театрт гарахыг харуулах';

  @override
  String get radarrCalendarShowDigital =>
      'Удахгүй цахим хувилбараар гарахыг харуулах';

  @override
  String get radarrCalendarShowPhysical =>
      'Удахгүй биет хувилбараар гарахыг харуулах';

  @override
  String get calendarShowReleaseDate => 'Нүүр дэлгэцэд гарах огноо харуулах';

  @override
  String get radarrCalendarHideDownloaded =>
      'Сервер дээр байгаа кинонуудыг нуух';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Ангийн мэдээлэл харуулах';

  @override
  String get sonarrCalendarHideDownloaded => 'Сервер дээр байгаа ангиудыг нуух';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr болон Radarr хуанлийг нэгтгэх';

  @override
  String get moveUp => 'Дээш хөдөл';

  @override
  String get moveDown => 'Доош хөдөлнө';

  @override
  String get buttonOrderHint =>
      'Дарааллыг өөрчлөхийн тулд сумнуудыг ашиглана уу. Удирдлагаар зүүн, баруун дарж сонгосон товчийг зөөнө. Аль нэгийг нь унтраахад бусдынхаа доор шилжинэ.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Зөвхөн хамт үзэх өрөөнд байх үед харагдана';

  @override
  String get orientationLock => 'Дэлгэцийн чиглэл түгжих';

  @override
  String get fullscreen => 'Бүтэн дэлгэц';

  @override
  String get audioBehavior => 'Аудио зан үйл';

  @override
  String get downmixToStereo => 'Стерео руу буулгах';

  @override
  String get defaultAudioLanguage => 'Өгөгдмөл аудио хэл';

  @override
  String get fallbackAudioLanguage => 'Нөөц аудио хэл';

  @override
  String get preferDefaultAudioTrack => 'Үндсэн аудио замыг эрхэмлэх';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Хэл тааруулахаас өмнө файлд үндсэн гэж тэмдэглэсэн замыг сонгоно.';

  @override
  String get preferAudioDescription => 'Аудио тайлбарын замыг эрхэмлэх';

  @override
  String get preferAudioDescriptionDescription =>
      'Энгийн замаас илүү аудио тайлбарын замыг эрхэмлэнэ.';

  @override
  String get autoServerDefault => 'Автомат (Серверийн өгөгдмөл)';

  @override
  String get english => 'Англи';

  @override
  String get spanish => 'Испани';

  @override
  String get french => 'Франц';

  @override
  String get german => 'Герман';

  @override
  String get italian => 'итали';

  @override
  String get portuguese => 'португал';

  @override
  String get japanese => 'Япон';

  @override
  String get korean => 'Солонгос';

  @override
  String get chinese => 'Хятад';

  @override
  String get russian => 'орос';

  @override
  String get arabic => 'Араб';

  @override
  String get hindi => 'Хинди';

  @override
  String get dutch => 'Голланд';

  @override
  String get swedish => 'швед';

  @override
  String get norwegian => 'Норвеги';

  @override
  String get danish => 'Дани';

  @override
  String get finnish => 'Финланд';

  @override
  String get polish => 'Польш';

  @override
  String get ac3Passthrough => 'AC3 дамжуулалт';

  @override
  String get dtsPassthrough => 'DTS дамжуулалт';

  @override
  String get trueHdSupport => 'TrueHD дэмжлэг';

  @override
  String get enableDtsPassthrough =>
      'DTS дууг зөвхөн AVR руу дамжуулах; хүлээн авагчийн дэмжлэг болон DTS эх сурвалжийн замыг шаарддаг';

  @override
  String get settingsAudioFallbackCodec => 'Аудио буцаах кодлогч';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Эх урсгалыг шууд тоглуулах буюу дамжуулах боломжгүй үед олон сувгийн аудиог хөрвүүлэх зорилтот форматыг сонгоно уу.';

  @override
  String get transcodeAudioCodecs => 'Хөрвүүлэх аудио кодекууд';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сервер эдгээр форматын аудиог шууд дамжуулахын оронд хөрвүүлдэг.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автоматаар илрүүлэх\n(Зөвлөмжтэй)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Үндсэн)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Зөвхөн стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Үр ашигтай)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Алдагдалгүй)';

  @override
  String get settingsMaxAudioChannels => 'Аудио сувгийн дээд хязгаар';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Аудио тохируулгынхаа сувгийн дээд хязгаарыг тохируулна уу. Энэ хязгаараас хэтэрсэн олон сувгийн урсгалыг буулгах буюу хөрвүүлнэ.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автоматаар илрүүлэх\n(Тоног төхөөрөмжийн үндсэн)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Орчны дуу';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрафоник';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Орчны дуу';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Орчны дуу';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Орчны дуу';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Орчны дуу';

  @override
  String get settingsAudioPassthroughAdvanced => 'Дамжуулах (Дэвшилтэт)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec дамжуулалт';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Зөвхөн AVR эсвэл HDMI угаалтуур дэмждэг форматыг идэвхжүүлнэ үү.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 дамжуулалт';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core дамжуулалт';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA дамжуулалт';

  @override
  String get settingsAudioPassthroughMode => 'Дамжуулах';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Шахсан олон сувгийн дуу таны зурагт эсвэл ресиверт хэрхэн дамжихыг тохируулна.';

  @override
  String get settingsAudioDelayDecoded => 'Аудио саатал (Задалсан)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Энэ төхөөрөмж аудиог өөрөө задлах үед бүх видеонд үйлчилнэ. Сөрөг утга оруулбал дуу түрүүлж гарна.';

  @override
  String get settingsAudioDelayPassthrough => 'Аудио саатал (Шууд дамжуулалт)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Аудиог ТВ эсвэл хүлээн авагч руу шууд дамжуулах үед бүх видеонд үйлчилнэ. Сөрөг утга оруулбал дуу түрүүлж гарна.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Идэвхгүй (үргэлж энэ төхөөрөмж дээр код тайлна)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Автомат (төхөөрөмжийн дэмжлэгт тааруулах)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Гараар (доорх форматуудаас сонгох)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Таны Apple төхөөрөмж ямар аудиог хүлээн авагч руу өөрчлөлтгүй дамжуулахаа өөрөө шийднэ. DTS болон TrueHD аудиог үргэлж эхлээд төхөөрөмж дээр задална.';

  @override
  String get settingsAudioPassthroughOutput => 'Шууд дамжуулалтын гаралт';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI холболтын бит урсгалыг юу багцлахыг сонгоно. Энэ төхөөрөмж дээр шууд дамжуулалт дуугүй эсвэл гацалттай байвал аппын багцлагчийг туршаад үзээрэй.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Автомат, системийн багцлагч (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Аппын багцлагч (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Апп (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Зөвхөн TrueHD-д зориулсан аппын багцлагч';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Апп (зөвхөн TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Ихэнх ТВ болон хүлээн авагчтай ажиллана. Эндээс эхлээрэй.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Автомат горимд шууд дамжуулалт дуугүй эсвэл гацалттай байвал үүнийг туршаарай.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Автомат горимд TrueHD нь Atmos-гүй тоглож, харин бусад формат аппын багцлагчтай эхлэхгүй байвал үүнийг туршаарай.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Шууд дамжуулалт дуугүй үед декодлох';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Гаралт шууд дамжуулалтын замыг тоглуулж чадалгүй дуугүй байвал оронд нь энэ төхөөрөмж дээр декодлоно.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Декод хийсэн бүх аудиог хоёр суваг болгон нэгтгэнэ.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) аудиог оролцуулан E-AC-3 битстрим дамжуулах.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X-ийг оролцуулан DTS-HD битстрим дамжуулах.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos-ыг оролцуулан TrueHD битстрим дамжуулах.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD дамжуулалт';

  @override
  String get settingsDetectedAudioCapabilities => 'Илрүүлсэн аудио чадавхи';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Одоогоор ажиллах цагийн боломжийн агшин зураг байхгүй байна.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Код тайлах';

  @override
  String get settingsAudioPassthroughLabel => 'Дамжуулах';

  @override
  String get settingsAudioHdRoute => 'HD аудио зам';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Илтгэгч';

  @override
  String get settingsAudioRouteHeadphones => 'Чихэвч';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count суваг PCM';
  }

  @override
  String get nightMode => 'Шөнийн горим';

  @override
  String get compressDynamicRange => 'Динамик хүрээг шахах';

  @override
  String get advancedMpv => 'Нарийвчилсан mpv';

  @override
  String get enableCustomMpvConf => 'Custom mpv.conf-г идэвхжүүлнэ үү';

  @override
  String get applyMpvConfBeforePlayback =>
      'Дахин тоглуулахаас өмнө хэрэглэгчийн тодорхойлсон mpv.conf-г ашиглана уу.';

  @override
  String get unsafeAdvancedMpvOptions => 'Аюулгүй Нарийвчилсан mpv Сонголтууд';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv илүү өргөн сонголтуудыг зөвшөөрөх. Тоглуулах горимыг эвдэж болзошгүй.';

  @override
  String get hardwareDecoding => 'Техник хангамжийн код тайлах';

  @override
  String get hardwareDecodingSubtitle =>
      'Гүйцэтгэлийг сайжруулж болох ч зарим төхөөрөмж дээр тоглуулах асуудал үүсгэж болзошгүй.';

  @override
  String get nextUpAndQueuing => 'Дараагийн болон дараалал';

  @override
  String get nextUpDisplay => 'Дараагийн дэлгэц';

  @override
  String get extended => 'Өргөтгөсөн';

  @override
  String get minimal => 'Хамгийн бага';

  @override
  String get nextUpTimeout => 'Дараагийн хугацаа дуусах';

  @override
  String secondsValue(int value) {
    return '$valueс';
  }

  @override
  String get mediaQueuing => 'Хэвлэл мэдээллийн дараалал';

  @override
  String get autoQueueNextEpisodes =>
      'Дараагийн ангиудыг автоматаар дараалалд оруулах';

  @override
  String get stillWatchingPrompt => 'Мэдээллийг үзэж байна';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes ангиудын дараа / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Үргэлжлүүлэх, алгасах';

  @override
  String get resumeRewind => 'Дахин эргүүлэх';

  @override
  String get unpauseRewind => 'Ухраахыг түр зогсоох';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Буцах уртыг алгасах';

  @override
  String get skipForwardLength => 'Урагш уртыг алгасах';

  @override
  String get customMpvConfPath => 'Захиалгат mpv.conf Зам';

  @override
  String get notSetMpvConf =>
      'Тохируулаагүй. Moonfin апп/өгөгдлийн хавтсанд өгөгдмөл mpv.conf-г оролдох болно.';

  @override
  String get selectMpvConf => 'mpv.conf-г сонгоно уу';

  @override
  String get pathToMpvConf => '/зам/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Загварын тохиргоо (хэмжээ, өнгө, офсет) нь текстэд суурилсан хадмал орчуулгад (SRT, VTT, TTML) хамаарна. ASS/SSA хадмал орчуулга нь \"ASS/SSA Direct Play\"-г унтраагаагүй л бол өөрсдийн суулгасан хэв маягийг ашигладаг. Bitmap хадмал орчуулгыг (PGS, DVB, VobSub) өөрчлөх боломжгүй.';

  @override
  String get defaultSubtitleLanguage => 'Өгөгдмөл хадмал орчуулгын хэл';

  @override
  String get subtitleDownloadLanguages => 'Хадмал орчуулга татах хэлнүүд';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Хадмал орчуулга татахдаа хайх хэлнүүд (5 хүртэл). Авто сонголт нь таны анхдагч хадмал орчуулгын хэл эсвэл видеоноос нэг хэл сонгож хайна.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Илүүд үзэх хоёрдогч хадмал орчуулгын хэл';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Хоёр дахь хадмал орчуулгын замыг зэрэг харуулна. Үүний дараа хадмал орчуулгын цэс эхлээд үндсэн эсвэл хоёрдогч замыг сонгохыг асууна';

  @override
  String get defaultToNoSubtitles => 'Өгөгдмөл нь хадмал орчуулгагүй';

  @override
  String get turnOffSubtitlesByDefault =>
      'Анхдагч байдлаар хадмал орчуулгыг унтраа';

  @override
  String get subtitleSize => 'Хадмал орчуулгын хэмжээ';

  @override
  String get primarySubtitleSlot => 'Үндсэн зам';

  @override
  String get secondarySubtitleSlot => 'Хоёрдогч зам';

  @override
  String get secondarySubtitleTrack => 'Хоёрдогч хадмал орчуулга';

  @override
  String get secondaryDelayAdjustment => 'Хоёрдогч хоцролтын тохируулга';

  @override
  String decreaseValue(String setting) {
    return '$setting утгыг багасгах';
  }

  @override
  String increaseValue(String setting) {
    return '$setting утгыг нэмэгдүүлэх';
  }

  @override
  String get textFillColor => 'Текст дүүргэх өнгө';

  @override
  String get backgroundColor => 'Арын өнгө';

  @override
  String get textStrokeColor => 'Текстийн зураасны өнгө';

  @override
  String get subtitleCustomization => 'Хадмал орчуулга';

  @override
  String get subtitleCustomizationDescription =>
      'Хадмал орчуулгын харагдах байдлыг өөрчлөх';

  @override
  String get subtitleMode => 'Хадмалын горим';

  @override
  String get subtitleModeFlagged => 'Тэмдэглэгдсэн';

  @override
  String get subtitleModeAlways => 'Үргэлж';

  @override
  String get subtitleModeForeign => 'Гадаад';

  @override
  String get subtitleModeForced => 'Албадсан';

  @override
  String get subtitleModeFlaggedDescription =>
      'Медиа файлын мета өгөгдөлд \"default\" эсвэл \"forced\" гэж тэмдэглэсэн замыг тоглуулна.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Видео эхлэх бүрд хадмалыг автоматаар ачаалж харуулна.';

  @override
  String get subtitleModeForeignDescription =>
      'Үндсэн аудио зам гадаад хэл дээр байвал хадмалыг автоматаар асаана.';

  @override
  String get subtitleModeForcedDescription =>
      'Зөвхөн forced мета тэмдэгтэй хадмалыг ачаална.';

  @override
  String get subtitleModeNoneDescription =>
      'Хадмалыг автоматаар ачаалахыг бүрэн унтраана.';

  @override
  String get fallbackSubtitleLanguage => 'Нөөц хадмалын хэл';

  @override
  String get subtitleStream => 'Хадмалын урсгал';

  @override
  String get subtitlePreviewText =>
      'Хурдан бор үнэг залхуу нохойн дээгүүр үсэрнэ';

  @override
  String get verticalOffset => 'Босоо тэнхлэг';

  @override
  String get pgsDirectPlay => 'PGS шууд тоглох';

  @override
  String get directPlayPgsSubtitles => 'PGS хадмал орчуулгыг шууд тоглуулах';

  @override
  String get assSsaDirectPlay => 'ASS/SSA шууд тоглох';

  @override
  String get directPlayAssSsaSubtitles => 'ASS/SSA хадмал орчуулгыг шууд тогло';

  @override
  String get white => 'Цагаан';

  @override
  String get black => 'Хар';

  @override
  String get yellow => 'Шар';

  @override
  String get green => 'Ногоон';

  @override
  String get cyan => 'Цэнхэр';

  @override
  String get red => 'Улаан';

  @override
  String get transparent => 'Ил тод';

  @override
  String get semiTransparentBlack => 'Хагас тунгалаг хар';

  @override
  String get semiTransparentWhite => 'Хагас тунгалаг цагаан';

  @override
  String get lightGray => 'Цайвар саарал';

  @override
  String get darkGray => 'Бараан саарал';

  @override
  String get blue => 'Цэнхэр';

  @override
  String get magenta => 'Мажента';

  @override
  String get global => 'Глобал';

  @override
  String get desktop => 'Ширээний компьютер';

  @override
  String get mobile => 'Гар утас';

  @override
  String get tv => 'ТВ';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile профайлын тохиргоог ачааллаа.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile профайлын тохиргоог ачаалж чадсангүй.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Орон нутгийн тохиргоог $profile профайл руу синк хийсэн.';
  }

  @override
  String get syncing => 'Синк хийж байна...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile профайлыг анхны төлөвт оруулах уу?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Ингэснээр $profile профайлыг серверээс устгаж, энэ төхөөрөмжийн синхрончлогдсон бүх тохиргоог анхны төлөвт нь оруулна.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Ингэснээр хадгалсан бүх профайлыг серверээс устгаж, энэ төхөөрөмжийн синхрончлогдсон бүх тохиргоог анхны төлөвт нь оруулна.';

  @override
  String profileReset(String profile) {
    return '$profile профайлыг анхны төлөвт орууллаа.';
  }

  @override
  String get resetRatingsTitle =>
      'Үнэлгээний тохиргоог анхны төлөвт оруулах уу?';

  @override
  String get resetRatingsDescription =>
      'Ингэснээр аль эх сурвалж харагдах болон тэдгээрийн дараалал зэрэг үнэлгээний бүх тохиргоо анхны төлөвтөө орно.';

  @override
  String get ratingsReset => 'Үнэлгээний тохиргоог анхны төлөвт орууллаа.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile профайлыг анхны төлөвт оруулж чадсангүй.';
  }

  @override
  String get profileSyncHidden => 'Профайлын синкийг нуусан';

  @override
  String get enablePluginSyncDescription =>
      'Профайлын хяналтыг энд харуулахын тулд Plugin тохиргоонд Серверийн залгаасын синкийг идэвхжүүлнэ үү.';

  @override
  String get quality => 'Чанартай';

  @override
  String get defaultDownloadQuality => 'Өгөгдмөл татаж авах чанар';

  @override
  String get network => 'Сүлжээ';

  @override
  String get wifiOnlyDownloads => 'Зөвхөн WiFi-аар татагдсан файлууд';

  @override
  String get tvOfflineDownloads => 'Офлайн таталтыг идэвхжүүлэх';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Бүтээлийн хуудсан дээр татах үйлдэл харуулах';

  @override
  String get reportDownloadsActivity => 'Татаж авалтыг сервер дээр харуулах';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Серверийн админд таны хөрвүүлсэн татаж авалтыг хяналтын самбараас харах боломж олгоно';

  @override
  String get onlyDownloadOnWifi => 'Зөвхөн WiFi-д холбогдсон үед л татна';

  @override
  String get storage => 'Хадгалах';

  @override
  String get storageUsed => 'Ашигласан хадгалалт';

  @override
  String get manage => 'Удирдах';

  @override
  String get calculating => 'Тооцож байна...';

  @override
  String get downloadLocation => 'Байршлыг татаж авах';

  @override
  String get defaultLabel => 'Өгөгдмөл';

  @override
  String get sdCard => 'SD карт';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android нь Moonfin-д зөвхөн өөрийн эзэмшлийн хавтсанд бичихийг зөвшөөрдөг бөгөөд энэ төхөөрөмжид салгадаг санах ой байхгүй. Татсан зүйлсээ бусад аппаас хандах боломжтой газарт хадгалахын тулд дээрх «Таталт хавтаст хадгалах» сонголтыг идэвхжүүлнэ үү.';

  @override
  String get saveToDownloadsFolder => 'Татаж авсан файлд хадгална уу';

  @override
  String get downloadsVisibleToOtherApps =>
      'Татаж авах/Moonfin — бусад апп-д харагдана';

  @override
  String get dangerZone => 'Аюултай бүс';

  @override
  String get clearAllDownloads => 'Бүх таталтыг арилгах';

  @override
  String get original => 'Жинхэнэ';

  @override
  String get changeDownloadLocation => 'Татаж авах байршлыг өөрчлөх';

  @override
  String get changeDownloadLocationDescription =>
      'Шинэ татагдсан файлууд сонгосон хавтсанд хадгалагдах болно. Одоо байгаа татан авалтууд нь одоогийн байршилдаа үлдэх бөгөөд Хадгалах сангийн тохиргооноос удирдах боломжтой.';

  @override
  String get confirm => 'Баталгаажуулах';

  @override
  String get cannotWriteToFolder =>
      'Сонгосон хавтас руу бичих боломжгүй. Өөр байршил сонгох эсвэл хадгалах зөвшөөрлийг олгоно уу.';

  @override
  String get saveToDownloadsFolderQuestion => 'Татаж авсан файлд хадгалах уу?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Татаж авсан медиа таны төхөөрөмж дээрх Татаж авсан файлууд/Moonfin хэсэгт хадгалагдах болно. Эдгээр файлууд нь таны галерей эсвэл хөгжим тоглуулагч зэрэг бусад програмуудад харагдах болно.\n\nОдоо байгаа татан авалтууд одоогийн байршилдаа хэвээр үлдэнэ.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Хөрвүүлэлт: Үлдсэн хугацаа тодорхойгүй';

  @override
  String get enable => 'Идэвхжүүлэх';

  @override
  String get clearAllDownloadsWarning =>
      'Энэ нь татаж авсан бүх медиаг устгах бөгөөд буцаах боломжгүй.';

  @override
  String get clearAll => 'Бүгдийг арилгах';

  @override
  String get navigationStyle => 'Навигацийн хэв маяг';

  @override
  String get topBar => 'Дээд баар';

  @override
  String get leftSidebar => 'Зүүн талын самбар';

  @override
  String get showShuffleButton => 'Холимог товчлуурыг харуулах';

  @override
  String get showGenresButton => 'Төрөлүүдийг харуулах товч';

  @override
  String get showFavoritesButton => 'Дуртайг харуулах товч';

  @override
  String get showLiveTvButton => 'Шууд ТВ товч харуулах';

  @override
  String get showDownloadsButton => 'Таталтын товч харуулах';

  @override
  String get showLibrariesInButton => 'Хэрэгслийн самбарт номын санг харуулах';

  @override
  String get showLibrariesIndividually => 'Сангуудыг тусад нь харуулах';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Сан тус бүрийг Сангууд цэсэнд бус, навигацийн мөрөнд тусдаа товчоор харуулна';

  @override
  String get navbarAlwaysExpanded => 'Навигацийн самбарын шошгыг үргэлж дэлгэх';

  @override
  String get showSeerrButton => 'Seerr товчийг харуулах';

  @override
  String get navbarOpacity => 'Navbar-ийн тунгалаг байдал';

  @override
  String get navbarColor => 'Navbar өнгө';

  @override
  String get mediaBarOverlayColor => 'Давхаргын өнгө';

  @override
  String get mediaBarOverlayOpacity => 'Давхаргын тод байдал';

  @override
  String get gray => 'Саарал';

  @override
  String get darkBlue => 'Хар хөх';

  @override
  String get purple => 'Нил ягаан';

  @override
  String get teal => 'Цайвар';

  @override
  String get navy => 'Тэнгисийн цэргийн флот';

  @override
  String get charcoal => 'Нүүрс';

  @override
  String get brown => 'Бор';

  @override
  String get darkRed => 'Хар улаан';

  @override
  String get darkGreen => 'Хар ногоон';

  @override
  String get slate => 'Шифер';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Номын сангийн дэлгэц';

  @override
  String get posterLabel => 'Зурагт хуудас';

  @override
  String get thumbnailLabel => 'Өнгөц зураг';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get overridePerLibrarySettings =>
      'Номын сангийн тохиргоог хүчингүй болгох';

  @override
  String get applyImageTypeToAllLibraries =>
      'Зургийн төрлийг бүх номын санд хэрэглээрэй';

  @override
  String get multiServerLibraries => 'Олон серверийн номын сангууд';

  @override
  String get showLibrariesFromAllServers =>
      'Холбогдсон бүх серверийн сангуудыг харуулах';

  @override
  String get mergeLibrariesByType => 'Кино болон цувралын санг нэгтгэх';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Олон серверийн сан идэвхтэй үед бүх серверийн «Кино» болон «Цуврал» санг тус бүр нэгээр харуулна. Хэд хэдэн серверт байгаа бүтээл нэг л удаа жагсаагдана.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сервер дээр',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Өөрчлөгдсөнгүй: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Саяхан нэмэгдсэн болон гарсан';

  @override
  String get hideWatchedInRecentRows => 'Үзсэнийг нуух';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Саяхан нэмэгдсэн болон саяхан гарсан нүүр мөрүүдээс үзсэн бүтээлүүдийг нуух.';

  @override
  String get mergeRecentRowsByType => 'Сүүлийн мөрүүдийг төрлөөр нэгтгэх';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Нүүр дэлгэцийн \"Саяхан нэмэгдсэн\" болон \"Саяхан гарсан\" мөрүүдэд ижил төрлийн тусдаа сангуудыг нэгтгэнэ.';

  @override
  String get libraryView => 'Сангийн харагдац';

  @override
  String get libraryStyle => 'Видео сангийн хэв маяг';

  @override
  String get libraryStyleDescription =>
      'Сонгодог нь дүрс товчтой анхны толгой хэсэг. Орчин үеийн нь хайлт болон нэртэй эрэмбэлэх, бүлэглэх, шүүх товчнуудыг нэг мөрөнд байрлуулна. Бэхэлсэн нь удирдлага болон үсгүүдийг хажуугийн самбар руу шилжүүлнэ.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Сонгодог нь дүрс товчтой анхны толгой хэсэг. Орчин үеийн нь хайлтын доор нэртэй эрэмбэлэх, бүлэглэх, шүүх товчнуудыг нэмнэ. Бэхэлсэн нь удирдлагуудыг дэлгэцийн доод талын мөрөнд байрлуулна.';

  @override
  String get libraryStyleClassic => 'Сонгодог';

  @override
  String get libraryStyleModern => 'Орчин үеийн';

  @override
  String get libraryStyleDocked => 'Бэхлэгдсэн';

  @override
  String get bookLibraryStyle => 'Номын сангийн харагдац';

  @override
  String get bookLibraryStyleDescription =>
      'Сонгодог нь онцолсон бүтээлийн доорх анхны тавиурууд юм. Уншлагын өрөө нь таны уншиж буй бүтээлийг том карт дээр түрүүнд харуулдаг. Номын дэлгүүр нь бүх санг сүлжээ хэлбэрээр харуулдаг.';

  @override
  String get bookLibraryStyleClassic => 'Сонгодог';

  @override
  String get bookLibraryStyleReadingRoom => 'Уншлагын танхим';

  @override
  String get bookLibraryStyleBookstore => 'Номын дэлгүүр';

  @override
  String get musicLibraryStyle => 'Хөгжмийн сангийн харагдац';

  @override
  String get musicLibraryStyleDescription =>
      'Сонгодог нь \"Буцаж орох\" картын доорх анхны мөрүүд юм. Шуурхай хандалт нь сүүлийн цомог, тоглуулах жагсаалтын сүлжээгээр эхэлдэг. Бүрэн автуулах нь таны яг одоо сонсож буй цомгийг түрүүнд харуулдаг.';

  @override
  String get musicLibraryStyleClassic => 'Сонгодог';

  @override
  String get musicLibraryStyleQuickAccess => 'Хурдан хандалт';

  @override
  String get musicLibraryStyleImmersive => 'Дэлгэц дүүрэн';

  @override
  String get jumpBackIn => 'Үргэлжлүүлэн сонсох';

  @override
  String get yourPlaylists => 'Таны тоглуулах жагсаалтууд';

  @override
  String get fromThisAlbum => 'Энэ цомгоос';

  @override
  String get searchMusic => 'Хөгжим хайх';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цуврал',
      one: '1 цуврал',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count үргэлжилж буй';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Бүх $count бүтээлийг үзэх',
      one: '1 бүтээл үзэх',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Ном хайх';

  @override
  String get libraryShowLabel => 'Харуулах';

  @override
  String get libraryAToZ => 'А–Я';

  @override
  String get libraryJumpToLetter => 'Үсгээр шилжих';

  @override
  String get groupItemsIntoCollections => 'Зүйлсийг цуглуулгад бүлэглэх';

  @override
  String get hideCollectionAssociatedItems =>
      'Сан үзэж байхад цуглуулгад хамаарах зүйлсийг нуух';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Сан бүлэглэх тухай мэдэгдэл';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Энэ тохиргоог ашиглахын тулд Jellyfin эсвэл Emby сервер дээрх сангийнхаа Дэлгэцийн тохиргоонд \"Кинонуудыг цуглуулгад бүлэглэх\" болон/эсвэл \"Цувралуудыг цуглуулгад бүлэглэх\" гэсэн сангийн тохиргоог идэвхжүүлсэн эсэхийг шалгана уу.';

  @override
  String get libraryVisibility => 'Номын сангийн харагдах байдал';

  @override
  String get libraryVisibilityDescription =>
      'Номын сан бүрийн нүүр хуудасны харагдах байдлыг асаах/унтраах. Өөрчлөлтүүд хүчин төгөлдөр болохын тулд Moonfin-г дахин эхлүүлнэ үү.';

  @override
  String get showInNavigation => 'Навигацид харуулах';

  @override
  String get showInLatestMedia =>
      'Сүүлийн үеийн хэвлэл мэдээллийн хэрэгслээр харуулах';

  @override
  String get libraryOrder => 'Сангийн дараалал';

  @override
  String get libraryOrderSubtitle => 'Сангуудынхаа дарааллыг сонгох';

  @override
  String get libraryOrderDescription =>
      'Таны сангууд Миний медиа, саяхан нэмэгдсэн мөрүүд болон удирдлагын самбарт энэ дарааллаар харагдана. Дараалал нь таны серверийн бүртгэлд хадгалагддаг тул нэвтэрсэн бусад апп ч мөн ашиглана.';

  @override
  String get libraryOrderTvHint =>
      'Тодруулсан санг зөөхийн тулд зүүн эсвэл баруун товч дарна уу.';

  @override
  String get libraryOrderSaveFailed => 'Сангийн дарааллыг хадгалж чадсангүй';

  @override
  String get sourceLibraries => 'Эх сурвалжийн сангууд';

  @override
  String get sourceCollections => 'Эх сурвалжийн цуглуулга';

  @override
  String get excludedGenres => 'Оруулсан төрөл';

  @override
  String get selectAll => 'Бүгдийг сонгоно уу';

  @override
  String itemsSelected(int count) {
    return '$count сонгосон';
  }

  @override
  String get mediaBar => 'Медиа самбар';

  @override
  String get mediaSources => 'Хэвлэл мэдээллийн эх сурвалж';

  @override
  String get behavior => 'Зан төлөв';

  @override
  String get seconds => 'секунд';

  @override
  String get mediaBarMode => 'Хэвлэл мэдээллийн самбарын хэв маяг';

  @override
  String get mediaBarModeDescription =>
      'Төрөл бүрийн медиа самбарын хэв маягаас сонгох эсвэл медиа мөрийг унтраа';

  @override
  String get peekHomeRows => 'Нүүрний мөрүүдийг цухуйлгах';

  @override
  String get peekHomeRowsDescription =>
      'Медиа мөрний доод хэсэгт эхний мөрний дээд хагасыг харуулах';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Унтраах';

  @override
  String get mediaBarModeBookshelf => 'Номын тавиур';

  @override
  String get mediaBarModeGallery => 'Галерей';

  @override
  String get mediaBarModeBanner => 'Баннер';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Медиа мөрийг идэвхжүүлнэ үү';

  @override
  String get showFeaturedContentSlideshow =>
      'Онцолсон контентын слайд шоуг гэртээ харуул';

  @override
  String get contentType => 'Агуулгын төрөл';

  @override
  String get mediaBarSourceType => 'Эх сурвалж';

  @override
  String get mediaBarSourceRandom => 'Санамсаргүй';

  @override
  String get mediaBarSortOrder => 'Эрэмбэлэх дараалал';

  @override
  String get mediaBarSortOrderDescription =>
      'Сонгосон медиа самбарын слайдууд харагдах дараалал';

  @override
  String get mediaBarSortDefault => 'Эх үүсвэрийн анхдагч';

  @override
  String get mediaBarSortRandom => 'Санамсаргүй';

  @override
  String get mediaBarSortDateAddedNewest => 'Нэмсэн огноо (шинээс)';

  @override
  String get mediaBarSortDateAddedOldest => 'Нэмсэн огноо (хуучнаас)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Гарсан огноо (шинэ нь эхэнд)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Гарсан огноо (хуучин нь эхэнд)';

  @override
  String get mediaBarNewReleaseBanner => 'Шинэ гаралтын баннер';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Анги цацагдсанаас хойш хэр удаан шинэ гэж тооцох хугацаа.';

  @override
  String get mediaBarNewSeries => 'Шинэ цуврал';

  @override
  String get mediaBarNewSeason => 'Шинэ улирал';

  @override
  String get mediaBarNewEpisode => 'Шинэ анги';

  @override
  String get mediaBarNewEpisodes => 'Шинэ ангиуд';

  @override
  String get mediaBarNewMovie => 'Шинэ кино';

  @override
  String get mediaBarNewReleasesSection => 'Шинэ бүтээлүүд';

  @override
  String get mediaBarSourceNewReleasesAll => 'Шинэ бүтээлүүд';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Шинэ цуврал, улирал, анги болон киног тэмдэглэх.';

  @override
  String get mediaBarNewReleaseKinds => 'Шошго';

  @override
  String get mediaBarNewEpisodeDays => 'Шинэ ангийн хугацаа';

  @override
  String get mediaBarNewMovieDays => 'Шинэ киноны хугацаа';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Кино гарснаас хойш хэр удаан шинэ гэж харагдахыг тохируулна. Театрт гарсан кино нээлтээс хойш хэсэг хугацааны дараа серверт ордог тул ангийнхаас урт хугацаа тохируулаарай.';

  @override
  String get mediaBarNewMovieDetail => 'Уриа үг харуулах';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '«Шинэ кино» шошгоны доор киноны уриа үгийг харуулна. Уриа үг байхгүй бол зөвхөн шошго харагдана.';

  @override
  String get mediaBarFollowedFirst => 'Дагасан цувралыг эхэнд';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Эхлүүлсэн эсвэл дуртай гэж тэмдэглэсэн цувралууд эхэнд харагдана.';

  @override
  String get moviesAndTvShows => 'Кино, ТВ шоу';

  @override
  String get moviesOnly => 'Зөвхөн кино';

  @override
  String get tvShowsOnly => 'Зөвхөн ТВ шоунууд';

  @override
  String get itemCount => 'Барааны тоо';

  @override
  String get noneSelected => 'Аль нь ч сонгогдоогүй';

  @override
  String get noneExcluded => 'Аль нь ч хасагдаагүй';

  @override
  String get autoAdvance => 'Автомат урагшлуулах';

  @override
  String get autoAdvanceSlides => 'Дараагийн слайд руу автоматаар шилжих';

  @override
  String get autoAdvanceInterval => 'Автомат урагшлах интервал';

  @override
  String get trailerPreview => 'Трейлерийг урьдчилан үзэх';

  @override
  String get autoPlayTrailers =>
      '3 секундын дараа медиа талбарт трейлерүүдийг автоматаар тоглуулах';

  @override
  String get trailerAudio => 'Трейлерийн дуу';

  @override
  String get enableTrailerAudio =>
      'Медиа самбар дахь трейлерийн дууг идэвхжүүлэх';

  @override
  String get trailerVolume => 'Трейлерийн дууны түвшин';

  @override
  String get trailerVolumeDescription =>
      'Медиа самбарын трейлерийн дууны түвшин';

  @override
  String get trailerCaptions => 'Трейлерийн хадмал орчуулга';

  @override
  String get trailerCaptionsDescription =>
      'YouTube трейлер дээр хадмал орчуулга харуулах';

  @override
  String get episodePreview => 'Ангийг урьдчилан үзэх';

  @override
  String get mediaPreview => 'Хэвлэл мэдээллийн урьдчилан харах';

  @override
  String get episodePreviewDescription =>
      'Анхаарал хандуулсан, хулганаа тавьсан эсвэл удаан дарсан картууд дээр 30 секундын шугамаар урьдчилан үзэх боломжтой.';

  @override
  String get mediaPreviewDescription =>
      'Анхаарал хандуулсан, хулганаар тавьсан эсвэл удаан дарсан картууд дээр 30 секундын шугамаар урьдчилан үзэх боломжтой.';

  @override
  String get previewAudio => 'Аудиог урьдчилан үзэх';

  @override
  String get enablePreviewAudio =>
      'Чиргүүл болон ангиудыг урьдчилан үзэхийн тулд аудиог идэвхжүүлнэ үү';

  @override
  String get previewVolume => 'Урьдчилсан үзвэрийн дууны түвшин';

  @override
  String get previewVolumeDescription =>
      'Карт дээрх медиа урьдчилсан үзвэрийн дууны түвшин';

  @override
  String get latestMedia => 'Хамгийн сүүлийн үеийн хэвлэл мэдээллийн хэрэгсэл';

  @override
  String get recentlyReleased => 'Саяхан гарсан';

  @override
  String get recentlyReleasedSeriesType => 'Саяхан гарсан цувралын эрэмбэ';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Нүүр дэлгэцийн саяхан гарсан цувралын мөрүүдийг цуврал, сүүлийн улирал эсвэл сүүлийн ангийн гарсан огноогоор эрэмбэлэх';

  @override
  String get myMedia => 'Миний медиа';

  @override
  String get myMediaSmall => 'Миний медиа (жижиг)';

  @override
  String get continueWatching => 'Үргэлжлүүлэн үзэх';

  @override
  String get resumeAudio => 'Аудио үргэлжлүүлэх';

  @override
  String get resumeBooks => 'Үргэлжлүүлэн унших';

  @override
  String get activeRecordings => 'Идэвхтэй бичлэгүүд';

  @override
  String get playlists => 'Тоглуулах жагсаалт';

  @override
  String get liveTV => 'Шууд ТВ';

  @override
  String get favoriteChannels => 'Дуртай сувгууд';

  @override
  String get resetToDefaults => 'Өгөгдмөл рүү дахин тохируулах';

  @override
  String get homeRowPosterSize =>
      'Нүүр хуудасны эгнээний зурагт хуудасны хэмжээ';

  @override
  String get configureImageTypeForEachRow =>
      'Идэвхжүүлсэн нүүр мөр бүрийн зургийн төрлийг тохируулна уу';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Үргэлжлүүлэн үзэж, дараа нь нэгтгэнэ үү';

  @override
  String get combineBothRows => 'Хоёр мөрийг нэг гэрийн хэсэг болгон нэгтгэнэ';

  @override
  String get continueWatchingDefaultAction => 'Үндсэн үйлдэл';

  @override
  String get continueWatchingDefaultActionDescription =>
      '«Үргэлжлүүлэн үзэх» эсвэл «Дараагийн анги» хэсгийн бүтээлийг сонгоход гүйцэтгэх үйлдэл';

  @override
  String get goToDetailsScreen => 'Дэлгэрэнгүй рүү очих';

  @override
  String get playImmediately => 'Яг одоо тоглуулах';

  @override
  String get nextUpMaxDays => 'Дараагийн ангид харуулах дээд хоног';

  @override
  String get nextUpMaxDaysDescription =>
      'Сүүлд үзсэнээс хойш цуврал \"Дараагийн анги\" хэсэгт хэр удаан харагдах хугацаа';

  @override
  String daysValue(int days) {
    return '$days хоног';
  }

  @override
  String get fullScreenRows => 'Дэлгэсэн нүүр эгнээ';

  @override
  String get fullScreenRowsDescription =>
      'Нэг дэлгэцэд нүүр хуудасны 1 эгнээ харуулна';

  @override
  String get homeRowsPadding => 'Эгнээний зай';

  @override
  String get homeRowsPaddingDescription =>
      'Нүүр дэлгэцийн мөрүүдийн хоорондох зайг тохируулах';

  @override
  String get homeRowsPaddingClassic => 'Сонгодог эгнээний зай';

  @override
  String get homeRowsPaddingModern => 'Орчин үеийн эгнээний зай';

  @override
  String get homeRowsGenresAndStudios => 'Төрөл ба студи';

  @override
  String get homeRowsExternalLists => 'Гадаад жагсаалт';

  @override
  String get homeRowsStreamingServices => 'Стриминг үйлчилгээ';

  @override
  String get perRowSettings => 'Мөр бүрийн тохиргоо';

  @override
  String get autoLogin => 'Автоматаар нэвтрэх';

  @override
  String get lastUser => 'Сүүлийн хэрэглэгч';

  @override
  String get currentUser => 'Одоогийн хэрэглэгч';

  @override
  String get alwaysAuthenticate => 'Үргэлж баталгаажуулах';

  @override
  String get requirePasswordWithToken =>
      'Хадгалсан жетонтой ч гэсэн нууц үг шаардана';

  @override
  String get confirmExit => 'Гарахыг баталгаажуул';

  @override
  String get showConfirmationBeforeExiting =>
      'Гарахаас өмнө баталгаажуулалтыг харуул';

  @override
  String get blockContentWithRatings =>
      'Дараах үнэлгээ бүхий контентыг блоклох:';

  @override
  String get noContentRatingsFound =>
      'Энэ сервер дээр контентын үнэлгээ хараахан олдсонгүй.';

  @override
  String get couldNotLoadServerRatings =>
      'Серверийн үнэлгээг ачаалж чадсангүй. Зөвхөн хадгалсан үнэлгээг харуулж байна.';

  @override
  String get couldNotRefreshRatings =>
      'Серверийн үнэлгээг сэргээж чадсангүй. Хадгалсан үнэлгээг харуулж байна.';

  @override
  String get enablePinCode => 'ПИН кодыг идэвхжүүлнэ үү';

  @override
  String get pinSynced => 'PIN синхрончлогдсон';

  @override
  String get pinResetFailed =>
      'Сервер дээрх PIN-ийг арилгаж чадсангүй. Хэрэв тохируулагдсан хэвээр байгаа бол серверийн админаас устгаж өгөхийг хүснэ үү.';

  @override
  String get requirePinToAccess =>
      'Бүртгэлдээ нэвтрэхийн тулд ПИН код шаардана уу';

  @override
  String get changePin => 'ПИН код солих';

  @override
  String get setNewPinCode => 'Шинэ PIN код тохируулна уу';

  @override
  String get removePin => 'ПИН кодыг устгана уу';

  @override
  String get removePinProtection => 'ПИН кодын хамгаалалтыг устгана уу';

  @override
  String get screensaver => 'Дэлгэц амраагч';

  @override
  String get inAppScreensaver => 'Апп доторх дэлгэц амраагч';

  @override
  String get enableBuiltInScreensaver =>
      'Суулгасан дэлгэц амраагчийг идэвхжүүлнэ үү';

  @override
  String get mode => 'Горим';

  @override
  String get libraryArt => 'Номын сангийн урлаг';

  @override
  String get logo => 'Лого';

  @override
  String get clock => 'Цаг';

  @override
  String get timeout => 'Хугацаа хэтэрсэн';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Бүдгэрэх түвшин';

  @override
  String get screensaverDuringAudio =>
      'Хөгжим, аудио ном тоглуулах үед харуулах';

  @override
  String get screensaverDuringAudioDescription =>
      'Аудио тоглуулж байх үед дэлгэц амраагчийг ажиллуулснаар хавтасны зураг дэлгэцэд олон цагаар үлдэхгүй.';

  @override
  String get sleepAfterIdle => 'ТВ амрах хүртэлх хугацаа';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Товч дарахгүй ийм хугацаа өнгөрвөл ТВ-ийн өөрийн дэлгэц амраагч болон унтах цаг хэмжигч ажиллахын тулд Moonfin хаагдана. Түр зогсоосон бүхэн эхлээд зогсох тул үргэлжлүүлэх цэг нь хадгалагдана.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Энэ хугацаанд товч дараагүй бол дэлгэцийг Apple TV-ийн өөрийн дэлгэц амраагч болон унтах тохиргоонд шилжүүлнэ. Moonfin нээлттэй хэвээр үлдэх тул зогссон газраасаа шууд үргэлжлүүлнэ.';

  @override
  String get maxAgeRating => 'Хамгийн дээд насны үнэлгээ';

  @override
  String get any => 'Ямар ч';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Насны үнэлгээ шаардлагатай';

  @override
  String get onlyShowRatedContent => 'Зөвхөн үнэлгээтэй контентыг харуулах';

  @override
  String get displayClockDuringScreensaver =>
      'Дэлгэц амраах үед цагийг харуулах';

  @override
  String get clockModeStatic => 'Тогтмол';

  @override
  String get clockModeBouncing => 'Үсрэх';

  @override
  String get screensaverGeneralSettings => 'Ерөнхий тохиргоо';

  @override
  String get screensaverVisualComponents => 'Харагдах элементүүд';

  @override
  String get screensaverLibraryContent => 'Сангийн агуулга';

  @override
  String get screensaverBackdrop => 'Арын дэвсгэр';

  @override
  String get screensaverBackdropBlack => 'Хар';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Тайван';

  @override
  String get screensaverBackdropNeonPulse => 'Неон импульс';

  @override
  String get screensaverBackdropAurora => 'Туйлын туяа';

  @override
  String get screensaverAdditionalComponent => 'Нэмэлт бүрэлдэхүүн';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin лого';

  @override
  String get screensaverComponentRunner => 'Гүйгч';

  @override
  String get screensaverComponentMovement => 'Элементийн хөдөлгөөн';

  @override
  String get screensaverComponentPosition => 'Элементийн байрлал';

  @override
  String get screensaverComponentSize => 'Элементийн хэмжээ';

  @override
  String get screensaverSourceLibrariesDefault => 'Бүгд (Өгөгдмөл)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Шүүмжлэгчид)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Үзэгчид)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритик';

  @override
  String get metacriticUser => 'Метакритик (Хэрэглэгч)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Захидлын хайрцагd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'АниЛист';

  @override
  String get communityRating => 'Олон нийтийн үнэлгээ';

  @override
  String get ratings => 'Үнэлгээ';

  @override
  String get additionalRatings => 'Нэмэлт үнэлгээ';

  @override
  String get mdblistWatchingNow => 'MDBList дээр үзэж буй';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count үзэж байна';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users хүн одоо үзэж байна · $movies кино · $shows цуврал';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users хүн өнөөдөр үзсэн · $movies кино · $shows цуврал';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList болон TMDB үнэлгээг харуулах';

  @override
  String get ratingLabels => 'Үнэлгээний шошго';

  @override
  String get showLabelsNextToIcons => 'Үнэлгээний дүрсний хажууд шошгыг харуул';

  @override
  String get ratingBadges => 'Үнэлгээний тэмдэг';

  @override
  String get showDecorativeBadges =>
      'Үнэлгээний ард гоёл чимэглэлийн тэмдгийг харуулах';

  @override
  String get episodeRatings => 'Ангиудын үнэлгээ';

  @override
  String get showRatingsOnEpisodes => 'Тус тусдаа ангиудын үнэлгээг харуулах';

  @override
  String get ratingSources => 'Үнэлгээний эх сурвалжууд';

  @override
  String get ratingSourcesDescription =>
      'Аппликешн дээр харуулсан үнэлгээний эх сурвалжийг идэвхжүүлж, дахин эрэмбэлээрэй';

  @override
  String get pluginDetected => 'Plugin илэрсэн';

  @override
  String get pluginNotDetected => 'Plugin илэрсэнгүй';

  @override
  String get pluginNotDetectedDescription =>
      'Серверийн залгаас одоогоор илрээгүй байна. Орон нутгийн тохиргоонууд хадгалсан утгууд эсвэл суулгасан өгөгдмөлүүдийг ашигладаг хэвээр байна.';

  @override
  String get moonbaseAddress => 'Moonbase хаяг';

  @override
  String get pluginConnected => 'Холбогдсон';

  @override
  String pluginConnectedVersion(String version) {
    return 'Холбогдсон, хувилбар $version';
  }

  @override
  String get pluginSyncOn => 'Синхрончлол асаалттай';

  @override
  String get pluginSyncOff => 'Синхрончлол унтраалттай';

  @override
  String get syncProfileDescription =>
      'Өөр профайл сонгох хүртэл энэ төхөөрөмж таны сонгосон профайлтай синхрончлогдоно.';

  @override
  String get profileAppliesEverywhere => 'Бүх хэсэгт үйлчилнэ';

  @override
  String get profileOverridesGlobal => 'Ерөнхий тохиргоог орлоно';

  @override
  String get profileThisDevice => 'Энэ төхөөрөмж';

  @override
  String get profileLoad => 'Ачаалах';

  @override
  String get profileLoadSubtitle => 'Серверээс энэ төхөөрөмж рүү';

  @override
  String get profileSaveSubtitle => 'Энэ төхөөрөмжөөс сервер рүү';

  @override
  String resetNamedProfile(String profile) {
    return '$profile профайлыг дахин тохируулах';
  }

  @override
  String get recentRequests => 'Сүүлийн үеийн хүсэлтүүд';

  @override
  String get recentlyAdded => 'Саяхан нэмэгдсэн';

  @override
  String get trending => 'Тренд';

  @override
  String get popularMovies => 'Алдартай кинонууд';

  @override
  String get movieGenres => 'Киноны төрлүүд';

  @override
  String get upcomingMovies => 'Удахгүй гарах кинонууд';

  @override
  String get studios => 'Студиуд';

  @override
  String get popularSeries => 'Алдартай цуврал';

  @override
  String get seriesGenres => 'Цуврал жанрууд';

  @override
  String get upcomingSeries => 'Удахгүй гарах цуврал';

  @override
  String get networks => 'Сүлжээ';

  @override
  String get tags => 'Шошго';

  @override
  String get genresAndTags => 'Төрөл ба шошго';

  @override
  String get seerrDiscoveryRows => 'Seerr-ийн танилцах эгнээ';

  @override
  String get seerrDiscoverSliders => 'Seerr-ийн Сонирхох мөрүүд';

  @override
  String get yourWatchlist => 'Таны үзэх жагсаалт';

  @override
  String get resetRowsToDefaults =>
      'Мөрүүдийг өгөгдмөл болгож дахин тохируулна уу';

  @override
  String get enableSeerr => 'Seerr-г идэвхжүүл';

  @override
  String get showSeerrInNavigation =>
      'Навигацид Seerr харуулах (серверийн залгаас шаардлагатай)';

  @override
  String get seerrUnavailable =>
      'Серверийн залгаасын Seerr дэмжлэг идэвхгүй болсон тул боломжгүй байна.';

  @override
  String get nsfwFilter => 'NSFW шүүлтүүр';

  @override
  String get hideAdultContent =>
      'Үр дүнд нь насанд хүрэгчдэд зориулсан контентыг нуу';

  @override
  String get showMissingCollectionItems =>
      'Цуглуулгын дутуу контентыг харуулах';

  @override
  String get showMissingCollectionItemsDesc =>
      'Цуглуулгын хуудсанд дутуу бүтээлүүдийг оруулна';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr-ийн бэлэн байдлын тэмдэг харуулах';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Апп даяарх постер болон улирлууд дээр Seerr-ийн төлөвийг харуулна';

  @override
  String get seerrBadgeStyle => 'Тэмдгийн загвар';

  @override
  String get seerrBadgeStyleDescription =>
      'Тэмдэг нь Seerr-ийн цэгийг буланд байрлуулна. Баннер нь төлөвийг постерын дээд хэсэгт хөндлөн харуулна.';

  @override
  String get seerrBadgeStyleBadge => 'Тэмдэг';

  @override
  String get seerrNotificationsSection => 'Мэдэгдэл';

  @override
  String get seerrNotifyNewRequestsTitle => 'Шинэ хүсэлтийн мэдэгдэл';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Хэн нэгэн хүсэлт илгээхэд надад мэдэгдэнэ';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Хүсэлтийн шинэчлэл';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Зөвшөөрсөн, татгалзсан, санд нэмэгдсэн';

  @override
  String get seerrNotifyIssuesTitle => 'Асуудлын шинэчлэл';

  @override
  String get seerrNotifyIssuesSubtitle => 'Шинэ асуудал, хариу, шийдвэрлэлт';

  @override
  String get seerrNotifyNewMediaTitle => 'Шинэ медиа нэмэгдсэн';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Серверийн санд шинээр нэмэгдсэн бүх зүйл';

  @override
  String get seerrTestNotification => 'Туршилтын мэдэгдэл илгээх';

  @override
  String get seerrTestNotificationDesc =>
      'Апп доторх болон арын горимын push мэдэгдэл хүрч буйг шалгах';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString төхөөрөмжид',
      one: '1 төхөөрөмжид',
    );
    return '$_temp0 илгээгдлээ.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Апп доторх мэдэгдэл илгээгдлээ. Серверийн push мэдэгдэл идэвхгүй байна.';

  @override
  String get seerrTestNotificationFailed =>
      'Туршилтын мэдэгдэл илгээж чадсангүй';

  @override
  String get seerrPushServerStatus => 'Серверийн push';

  @override
  String get seerrPushDeviceStatus => 'Төхөөрөмжийн push';

  @override
  String get seerrPushDeviceRegistered => 'Бүртгэгдсэн';

  @override
  String get seerrPushDeviceNotRegistered => 'Бүртгэгдээгүй';

  @override
  String get notificationsTitle => 'Мэдэгдэл';

  @override
  String get notificationsSettingsSubtitle =>
      'Серверийн мэдэгдэл, нам гүм цаг болон түүх';

  @override
  String get notificationsSeerrLink =>
      'Хүсэлт, асуудал, сангийн аль мэдэгдлийг авахыг сонгох';

  @override
  String get notificationsLibrarySection => 'Медиа сан';

  @override
  String get notificationsNewEpisodes => 'Шинэ ангиуд';

  @override
  String get notificationsNewEpisodesDescription =>
      'Кинонууд үргэлж мэдэгдэнэ. Таны үздэг цуврал гэдэгт дуртай гэж тэмдэглэсэн эсвэл эхлүүлсэн цувралууд орно.';

  @override
  String get notificationsNewEpisodesAll => 'Бүх цуврал';

  @override
  String get notificationsNewEpisodesWatching => 'Зөвхөн миний үздэг цувралууд';

  @override
  String get notificationsRecordings => 'Бичлэгүүд';

  @override
  String get notificationsRecordingsSubtitle =>
      'Товлосон бичлэг дуусах эсвэл амжилтгүй болох үед';

  @override
  String get notificationsOtherSection => 'Бусад';

  @override
  String get quietHours => 'Нам гүм цаг';

  @override
  String get quietHoursSubtitle =>
      'Утасны мэдэгдлийг түр хадгалаад, дуусахад нь нэгтгэн илгээх';

  @override
  String get quietHoursStart => 'Эхлэх';

  @override
  String get quietHoursEnd => 'Дуусах';

  @override
  String get notificationHistory => 'Мэдэгдлийн түүх';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString уншаагүй',
      one: '1 уншаагүй',
      zero: 'Уншаагүй алга',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Одоогоор мэдэгдэл байхгүй';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString төхөөрөмжид',
      one: '1 төхөөрөмжид',
    );
    return '$_temp0 илгээлээ.';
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
      other: '$countString төхөөрөмж бүртгэлгүй болсон тул хаслаа.',
      one: '1 төхөөрөмж бүртгэлгүй болсон тул хаслаа.',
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
      other: '$countString төхөөрөмжтэй холбогдож чадсангүй.',
      one: '1 төхөөрөмжтэй холбогдож чадсангүй.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Апп доторх мэдэгдэл илгээгдлээ. Push мэдэгдэл хүлээн авах төхөөрөмж бүртгэгдээгүй байна.';

  @override
  String get notificationChannelGeneral => 'Ерөнхий';

  @override
  String get notificationChannelRequests => 'Шинэ хүсэлтүүд';

  @override
  String get notificationChannelRequestUpdates => 'Хүсэлтийн шинэчлэлт';

  @override
  String get notificationChannelIssues => 'Асуудлууд';

  @override
  String get notificationChannelNewMedia => 'Шинэ медиа';

  @override
  String get notificationChannelReminders => 'Сануулга';

  @override
  String get notificationChannelMessages => 'Серверийн зурвас';

  @override
  String get notificationChannelWatchParty => 'Хамтын үзвэр';

  @override
  String get notificationChannelRecordings => 'Бичлэгүүд';

  @override
  String loggedInAs(String username) {
    return 'Нэвтэрсэн: $username';
  }

  @override
  String get discoverRows => 'Seerr-ийн танилцах хуудас';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr-ийн үндсэн хуудсанд харуулах эгнээг идэвхжүүлнэ. Чирж эрэмбийг өөрчилнө. Захиалгат эрэмбэ Moonbase-тэй синк болно.';

  @override
  String get discoverRowsDescription =>
      'Seerr-ийн үндсэн хуудсанд харуулах эгнээг идэвхжүүлнэ. Чирж эрэмбийг өөрчилнө. Захиалгат эрэмбэ Moonbase-тэй синк болно.';

  @override
  String get enabled => 'Идэвхтэй';

  @override
  String get hidden => 'Нуугдсан';

  @override
  String get aboutTitle => 'тухай';

  @override
  String versionValue(String version) {
    return 'Хувилбар $version';
  }

  @override
  String get openSourceLicenses => 'Нээлттэй эхийн лицензүүд';

  @override
  String get sourceCode => 'Эх код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Шинэчлэлтүүдийг одоо шалгана уу';

  @override
  String get checksLatestDesktopRelease =>
      'Энэ платформын хамгийн сүүлийн үеийн ширээний хувилбарыг шалгана';

  @override
  String get youAreUpToDate => 'Та шинэчлэгдсэн байна.';

  @override
  String get couldNotCheckForUpdates =>
      'Яг одоо шинэчлэлтүүдийг шалгаж чадсангүй.';

  @override
  String get noCompatibleUpdate =>
      'Энэ платформд тохирох шинэчлэлтийн багц олдсонгүй.';

  @override
  String get updateChecksNotSupported =>
      'Энэ платформ дээр шинэчлэлтийн шалгалтыг дэмждэггүй.';

  @override
  String get updateNotificationsDisabled =>
      'Шинэчлэх мэдэгдлийг идэвхгүй болгосон.';

  @override
  String get pleaseWaitBeforeChecking => 'Дахин шалгахын өмнө түр хүлээнэ үү.';

  @override
  String get latestUpdateAlreadyShown =>
      'Хамгийн сүүлийн үеийн шинэчлэлтийг аль хэдийн харуулсан.';

  @override
  String get updateAvailable => 'Шинэчлэлт боломжтой.';

  @override
  String updateAvailableVersion(String version) {
    return 'Шинэчлэлт боломжтой: v$version';
  }

  @override
  String get updateNotifications => 'Мэдэгдлийг шинэчлэх';

  @override
  String get showWhenUpdatesAvailable => 'Шинэчлэлт боломжтой үед харуулах';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Боломжтой';
  }

  @override
  String get readReleaseNotes => 'Хувилбарын тэмдэглэлийг уншина уу';

  @override
  String get downloadingUpdate => 'Шинэчлэлтийг татаж байна...';

  @override
  String get updateDownloadFailed =>
      'Шинэчлэлтийг татаж чадсангүй. Дахин оролдоно уу.';

  @override
  String get openReleasesPage => 'Хувилбарын хуудсыг нээнэ үү';

  @override
  String get navigation => 'Навигац';

  @override
  String get watchedIndicatorsBackdrops => 'Үзсэн үзүүлэлтүүд, дэвсгэр зураг';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Анхаарал хандуулсан өнгө, үзсэн үзүүлэлт, дэвсгэр';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar хэв маяг, хэрэгслийн товчлуурууд, харагдах байдал';

  @override
  String get featuredContentAppearance => 'Онцлох агуулга, гадаад төрх';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Зургийн кэшийн хязгаар';

  @override
  String get clearImageCache => 'Зургийн кэшийг цэвэрлэх';

  @override
  String get imageCacheCleared => 'Зургийн кэшийг цэвэрлэлээ';

  @override
  String get clear => 'Цэвэрлэх';

  @override
  String get browse => 'Үзэх';

  @override
  String get noResults => 'Үр дүн алга';

  @override
  String get seerrAvailableStatus => 'Боломжтой';

  @override
  String get seerrRequestedStatus => 'Хүссэн';

  @override
  String get seerrDownloading => 'Татаж байна';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Татаж байна · $done / $total';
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
    return 'Татаж байна · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импортлож байна';

  @override
  String get seerrWaitingForImport => 'Татаж дууссан, импорт хүлээж байна';

  @override
  String get seerrDownloadStalled => 'Гацсан';

  @override
  String get seerrDownloadFailed => 'Татаж чадсангүй';

  @override
  String get seerrImportBlocked => 'Импорт хориглогдсон';

  @override
  String get seerrNotFoundYet => 'Хараахан олдоогүй';

  @override
  String get seerrSearchingIndexers => 'Индексерүүдээс хайж байна';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Хараахан олдсонгүй · $when хайсан';
  }

  @override
  String get seerrNotAvailableYet => 'Хараахан бэлэн болоогүй';

  @override
  String seerrAvailableOn(String date) {
    return 'Бэлэн болох: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Дараагийн анги: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Өөр хувилбар авах';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service нь татах програмаас $release хувилбарыг устгаж, дахин татахгүйгээр хориглоод өөр хувилбар хайна.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Устгалаа. $service өөр хувилбар хайж байна.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Таталтыг устгаж чадсангүй';

  @override
  String itemsCount(int count) {
    return '$count Зүйлс';
  }

  @override
  String get seerrSettings => 'Seerr тохиргоо';

  @override
  String get requestMore => 'Илүү ихийг хүсэх';

  @override
  String get requestMore4k => 'Нэмэлт 4K хүсэлт илгээх';

  @override
  String get request => 'Хүсэлт';

  @override
  String get request4k => '4K хүсэлт илгээх';

  @override
  String get requested4k => '4K хүсэлт илгээсэн';

  @override
  String get cancelRequest => 'Хүсэлтийг цуцлах';

  @override
  String get cancelRequest4k => '4K хүсэлт цуцлах';

  @override
  String get playInMoonfin => 'Moonfin дээр тоглох';

  @override
  String get requestedByLabel => 'Хүсэлт илгээсэн';

  @override
  String requestedByName(String name) {
    return 'Хүссэн $name';
  }

  @override
  String get manageRequests => 'Хүсэлт удирдах';

  @override
  String get watchlist => 'Үзэх жагсаалт';

  @override
  String get onWatchlist => 'Үзэх жагсаалтад';

  @override
  String get approve => 'Зөвшөөрөх';

  @override
  String get declineAction => 'Татгалзах';

  @override
  String get similar => 'Үүнтэй төстэй';

  @override
  String get recommendations => 'Зөвлөмж';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\"-н хүсэлтийг цуцлах уу?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\"-ын $count хүсэлтийг цуцлах уу?';
  }

  @override
  String get keep => 'Хадгалах';

  @override
  String get removeRequest => 'Хүсэлт устгах';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Таны \"$title\" бүтээлийн амжилтгүй хүсэлт устгагдана. Та дараа нь дахин хүсэлт илгээх боломжтой.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Хүсэлтийг устгаж чадсангүй. Дахин оролдсон эсвэл зарим хэсэг нь ирсэн байна.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name хэрэглэгчийн \"$title\" бүтээлийн амжилтгүй хүсэлт устгагдана. Дараа нь дахин хүсэлт илгээх боломжтой.';
  }

  @override
  String get removeFailedRequestError =>
      'Хүсэлтийг устгаж чадсангүй. Дахин оролдоно уу.';

  @override
  String get itemNotFoundInLibrary =>
      'Таны Moonfin номын сангаас зүйл олдсонгүй';

  @override
  String get errorSearchingLibrary => 'Номын санг хайхад алдаа гарлаа';

  @override
  String budgetAmount(String amount) {
    return 'Төсөв: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Орлого: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Хүсэлт $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type хүсэлт илгээх';
  }

  @override
  String get submitRequest => 'Хүсэлт илгээх';

  @override
  String get allSeasons => 'Бүх улирал';

  @override
  String get seerrSeriesContinuing =>
      'Цуврал үргэлжилж байна · Дараагийн улирлуудад хүсэлт илгээх боломжтой';

  @override
  String get seerrSeriesMatchDescription =>
      'Энэ цувралыг автоматаар тохируулж чадсангүй. Доороос зөвийг нь сонгоно уу.';

  @override
  String get seerrSeriesNoMatch =>
      'Энэ цувралд тохирох илэрц олдсонгүй тул хүсэлт илгээх боломжгүй.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr энэ цувралд тохирох илэрц олсонгүй эсвэл холбогдож чадсангүй. Дахин оролдох эсвэл Seerr дээр уг цувралыг шалгана уу.';

  @override
  String get advancedOptions => 'Нарийвчилсан сонголтууд';

  @override
  String get noServiceServersConfigured =>
      'Үйлчилгээний серверүүдийг тохируулаагүй байна';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Чанарын профайл';

  @override
  String get rootFolder => 'Үндэс хавтас';

  @override
  String get showMore => 'Илүү харуулах';

  @override
  String get appearances => 'Оролцоо';

  @override
  String get crewSection => 'Экипаж';

  @override
  String get noRequests => 'Хүсэлт байхгүй';

  @override
  String get pendingStatus => 'Хүлээгдэж байна';

  @override
  String get declinedStatus => 'Татгалзсан';

  @override
  String get partiallyAvailable => 'Хэсэгчилсэн боломжтой';

  @override
  String get downloadingStatus => 'Татаж байна';

  @override
  String get approvedStatus => 'Зөвшөөрсөн';

  @override
  String get notRequestedStatus => 'Хүсээгүй';

  @override
  String get blocklistedStatus => 'Блоклосон';

  @override
  String get deletedStatus => 'Устгасан';

  @override
  String get failedStatus => 'Амжилтгүй';

  @override
  String get processingStatus => 'Боловсруулж байна';

  @override
  String modifiedByName(String name) {
    return '$name өөрчилсөн';
  }

  @override
  String get completedStatus => 'Дууссан';

  @override
  String get requestErrorDuplicate =>
      'Энэ гарчигт аль хэдийн хүсэлт гаргасан байна';

  @override
  String get requestErrorQuota => 'Хүсэлтийн хязгаарт хүрсэн';

  @override
  String get requestErrorBlocklisted => 'Энэ гарчиг хар жагсаалтад байна';

  @override
  String get requestErrorNoSeasons => 'Хүсэлт гаргах улирал үлдээгүй';

  @override
  String get requestErrorPermission => 'Танд энэ хүсэлтийг гаргах эрх байхгүй';

  @override
  String get seerrRequestsTitle => 'Хүсэлтүүд';

  @override
  String get seerrIssuesTitle => 'Асуудлууд';

  @override
  String get sortNewest => 'Хамгийн шинэ';

  @override
  String get sortLastModified => 'Сүүлд өөрчилсөн';

  @override
  String get noIssues => 'Асуудал байхгүй';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit киноны хүсэлтээс $remaining үлдсэн';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit улирлын хүсэлтээс $remaining үлдсэн';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name-ийн нэг хэсэг';
  }

  @override
  String get viewCollection => 'Цуглуулгыг үзэх';

  @override
  String get requestCollection => 'Цуглуулгыг хүсэх';

  @override
  String requestMoviesCount(int count) {
    return '$count кино хүсэх';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total-аас $current дахийг хүсэж байна...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count кино хүслээ';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total киноноос $ok-ийг хүслээ';
  }

  @override
  String get reportIssue => 'Асуудал мэдэгдэх';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Аудио';

  @override
  String get issueTypeMetadata => 'Мэдээлэл эсвэл зураг';

  @override
  String get issueTypeVersion => 'Буруу хувилбар эсвэл хэвлэл';

  @override
  String get issueDetailsOptional => 'Дэлгэрэнгүй (заавал биш)';

  @override
  String get issueDetailsRequiredHint =>
      'Бусад ангиллаар мэдээлэхийн тулд асуудлаа тайлбарлана уу.';

  @override
  String issueDetailsTooLong(int max) {
    return '$max эсвэл түүнээс цөөн тэмдэгт оруулна уу.';
  }

  @override
  String get issueReportPrivate =>
      'Таны мэдээллийг зөвхөн та болон админууд харна.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo-д таны мэдээллийг зөвхөн та болон админууд харна. Мөн таны нэртэй хамт админуудын ашигладаг асуудал бүртгэх систем рүү илгээгдэнэ.';

  @override
  String get issueReported => 'Асуудлыг мэдээллээ';

  @override
  String get issueStatusDismissed => 'Хэрэгсээгүй';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хүн мэдээлсэн',
      one: '1 хүн мэдээлсэн',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name болон өөр $count хүн мэдээлсэн';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Сэтгэгдэл нь серверийн админуудын ашигладаг асуудал бүртгэх систем рүү мөн илгээгдэнэ.';

  @override
  String get withdrawIssueAction => 'Асуудлаа буцаан татах';

  @override
  String get withdrawIssueConfirm =>
      'Энэ асуудлыг буцаан татах уу? Таны мэдээлэл болон сэтгэгдлүүд устгагдана.';

  @override
  String get deleteSiloIssueConfirm =>
      'Энэ асуудлыг устгах уу? Мэдээлэл болон үйл явцын түүх нь устгагдана. Асуудал хянах систем дэх хуулбар нь үлдэнэ.';

  @override
  String get issueReportDisabled =>
      'Энэ сервер дээр асуудал мэдээлэх боломж унтраалттай байна.';

  @override
  String get issueReportUnavailable =>
      'Энэ бүтээлийг та одоо үзэх боломжгүй болсон байна.';

  @override
  String get issueReportQuota =>
      'Танд хэт олон нээлттэй асуудал байна. Зарим нь шийдэгдсэний дараа дахин мэдээлэх боломжтой.';

  @override
  String get issueReportLater =>
      'Одоогоор дахин асуудал мэдээлэх боломжгүй. Дараа дахин оролдоно уу.';

  @override
  String get issueReportFailed =>
      'Энэ асуудлыг мэдээлж чадсангүй. Дахин оролдоно уу.';

  @override
  String get issueActionFailed =>
      'Энэ асуудлыг шинэчилж чадсангүй. Дахин оролдоно уу.';

  @override
  String get whatsWrong => 'Юу буруу байна?';

  @override
  String get allEpisodes => 'Бүх анги';

  @override
  String get episode => 'Анги';

  @override
  String get openStatus => 'Нээлттэй';

  @override
  String get resolvedStatus => 'Шийдэгдсэн';

  @override
  String get resolveAction => 'Шийдвэрлэх';

  @override
  String get reopenAction => 'Дахин нээх';

  @override
  String reportedByName(String name) {
    return '$name мэдэгдсэн';
  }

  @override
  String commentsCount(int count) {
    return '$count сэтгэгдэл';
  }

  @override
  String get addComment => 'Сэтгэгдэл нэмэх';

  @override
  String get deleteIssueConfirm => 'Энэ асуудлыг устгах уу?';

  @override
  String get submitReport => 'Мэдэгдэл илгээх';

  @override
  String get tmdbScore => 'TMDB оноо';

  @override
  String get releaseDateLabel => 'Гарсан огноо';

  @override
  String get firstAirDateLabel => 'Анхны эфирийн огноо';

  @override
  String get revenueLabel => 'Орлого';

  @override
  String get runtimeLabel => 'Ажиллах цаг';

  @override
  String get budgetLabel => 'Төсөв';

  @override
  String get originalLanguageLabel => 'Жинхэнэ хэл';

  @override
  String get seasonsLabel => 'Улирлууд';

  @override
  String get episodesLabel => 'Ангиуд';

  @override
  String get access => 'Хандалт';

  @override
  String get add => 'Нэмэх';

  @override
  String get address => 'Хаяг';

  @override
  String get analytics => 'Аналитик';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Агуулга';

  @override
  String get copy => 'Хуулбарлах';

  @override
  String get create => 'Үүсгэх';

  @override
  String get disable => 'Идэвхгүй болгох';

  @override
  String get done => 'Болсон';

  @override
  String get edit => 'Засах';

  @override
  String get encoding => 'Кодлох';

  @override
  String get error => 'Алдаа';

  @override
  String get forward => 'Урагш';

  @override
  String get general => 'Ерөнхий';

  @override
  String get go => 'Яв';

  @override
  String get install => 'Суулгах';

  @override
  String get installed => 'Суулгасан';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Нэр';

  @override
  String get networking => 'Сүлжээ';

  @override
  String get next => 'Дараагийн';

  @override
  String get path => 'Зам';

  @override
  String get paused => 'Түр зогсоосон';

  @override
  String get permissions => 'Зөвшөөрөл';

  @override
  String get processing => 'Боловсруулж байна';

  @override
  String get profile => 'Профайл';

  @override
  String get provider => 'Үйлчилгээ үзүүлэгч';

  @override
  String get refresh => 'Сэргээх';

  @override
  String get remote => 'Алсын удирдлага';

  @override
  String get rename => 'Нэрээ өөрчлөх';

  @override
  String get revoke => 'Хүчингүй болгох';

  @override
  String get role => 'Үүрэг';

  @override
  String get root => 'Үндэс';

  @override
  String get run => 'Гүй';

  @override
  String get search => 'Хайх';

  @override
  String get select => 'Сонго';

  @override
  String get send => 'Илгээх';

  @override
  String get sessions => 'Хурал';

  @override
  String get set => 'Тохируулах';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Зогсоох';

  @override
  String get streaming => 'Дамжуулж байна';

  @override
  String get time => 'Цаг хугацаа';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Устгах';

  @override
  String get up => 'Дээшээ';

  @override
  String get update => 'Шинэчлэх';

  @override
  String get upload => 'Байршуулах';

  @override
  String get unmute => 'Дууг нээх';

  @override
  String get mute => 'Дууг хаах';

  @override
  String get branding => 'Брэнд хийх';

  @override
  String get adminDrawerDashboard => 'Хяналтын самбар';

  @override
  String get adminDrawerAnalytics => 'Аналитик';

  @override
  String get adminDrawerSettings => 'Тохиргоо';

  @override
  String get adminDrawerBranding => 'Брэнд хийх';

  @override
  String get adminDrawerUsers => 'Хэрэглэгчид';

  @override
  String get adminDrawerLibraries => 'Медиа сангууд';

  @override
  String get adminDrawerDisplay => 'Дэлгэц';

  @override
  String get adminDrawerMetadata => 'Мета өгөгдөл';

  @override
  String get adminDrawerNfo => 'NFO тохиргоо';

  @override
  String get adminDrawerTranscoding => 'Код хувиргах';

  @override
  String get adminDrawerResume => 'Үргэлжлүүлэх';

  @override
  String get adminDrawerStreaming => 'Дамжуулж байна';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Төхөөрөмжүүд';

  @override
  String get adminDrawerActivity => 'Үйл ажиллагаа';

  @override
  String get adminDrawerNetworking => 'Сүлжээ';

  @override
  String get adminDrawerApiKeys => 'API түлхүүрүүд';

  @override
  String get adminDrawerBackups => 'Нөөцлөлт';

  @override
  String get adminDrawerLogs => 'Бүртгэл';

  @override
  String get adminDrawerScheduledTasks => 'Төлөвлөсөн ажлууд';

  @override
  String get adminDrawerPlugins => 'Залгаасууд';

  @override
  String get adminDrawerRepositories => 'Хадгалах газрууд';

  @override
  String get adminDrawerLiveTv => 'Шууд ТВ';

  @override
  String get adminExitTooltip => 'Админаас гарах';

  @override
  String get adminPremiereNoteLiveTv =>
      'Шууд ТВ-д Emby Premiere шаардлагатай. Үүнгүйгээр сервер суваг импортлохгүй, мөн бичлэг хийхгүй.';

  @override
  String get adminPremiereNoteBackups =>
      'Нөөцлөх ба сэргээхэд туршилтын хугацаа дууссаны дараа Emby Premiere шаардлагатай.';

  @override
  String get adminGeneralRunAtStartup => 'Эхлэх үед серверийг ажиллуулах';

  @override
  String get adminGeneralLaunchWebApp =>
      'Сервер эхлэхэд вэб аппыг хөтчөөр нээх';

  @override
  String get adminGeneralBannerText => 'Нүүр дэлгэцийн баннерын текст';

  @override
  String get adminGeneralBannerTextHelp =>
      'Хэрэглэгч бүрийн нүүр дэлгэц дээр харагдана';

  @override
  String get adminGeneralSectionMaintenance => 'Засварын горим';

  @override
  String get adminGeneralMaintenanceMode => 'Серверийг засварын горимд оруулах';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Хэрэглэгчид зөвхөн засварын мэдэгдлийг харна.';

  @override
  String get adminGeneralMaintenanceMessage => 'Засварын мэдэгдэл';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Хэрэглэгч бүрийн хэл дээр ерөнхий мэдэгдэл харуулах бол хоосон үлдээнэ үү.';

  @override
  String get adminGeneralSectionUpdates => 'Автомат шинэчлэлт';

  @override
  String get adminGeneralAutoUpdate => 'Серверийг автоматаар шинэчлэх';

  @override
  String get adminGeneralAutoRestart =>
      'Шинэчлэлт хэрэгжүүлэхийн тулд автоматаар дахин эхлүүлэх';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Сервер зөвхөн идэвхтэй хэрэглэгчгүй үед дахин эхэлнэ.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Системийн үйл явдлын дараа ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 хоногийн үнэгүй туршилтын дараа Emby Premiere шаардлагатай';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby нь «Нөөцлөх ба сэргээх» нэмэлтээрээ нөөцлөлт хийдэг.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      '«Нөөцлөх ба сэргээх» нэмэлт суугаагүй байна. Энэ серверийг нөөцлөхийн тулд нэмэлтийн каталогоос суулгана уу.';

  @override
  String get adminEmbyBackupNow => 'Одоо нөөцлөх';

  @override
  String get adminEmbyFullBackup => 'Бүрэн нөөцлөлт';

  @override
  String get adminEmbyLightBackups => 'Өгөгдлийн сангийн нөөцлөлтүүд';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name нөөцлөлтийг сэргээх үү? Тус серверийн сангууд, тохиргоо, хэрэглэгчид болон нууц үгсийг орлох бөгөөд дууссаны дараа сервер унтарна. Та өөрөө дахин эхлүүлэх шаардлагатай болж магадгүй.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Серверийн ID-г сэргээх';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Нэг нөөцлөлтийг нэгээс олон серверт сэргээх үед үүнийг унтраана уу.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Сэргээлт дууссан тул сервер унтарч байна. Өөрөө дахин эхлэхгүй бол гараар эхлүүлнэ үү.';

  @override
  String get adminHiddenRemotely =>
      'Алсаас холбогдсон үед нэвтрэх дэлгэцээс нуух';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Урьд нь нэвтэрч байгаагүй төхөөрөмжийн нэвтрэх дэлгэцээс нуух';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Энэ хэрэглэгч нэг дор хэдэн видео тоглуулж болохыг хязгаарлана.';

  @override
  String get adminUnlimited => 'Хязгааргүй';

  @override
  String get adminAutoRemoteQuality => 'Алсын автомат чанар (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Тоглуулагч автомат чанар дээр байх үед алсаас холбогдоход ашиглана. Автоматаар тодорхойлох бол хоосон үлдээнэ үү.';

  @override
  String get adminAllowCameraUpload => 'Камераас байршуулахыг зөвшөөрөх';

  @override
  String get adminAllowSubtitleDownloading =>
      'Хадмал орчуулга татахыг зөвшөөрөх';

  @override
  String get adminAllowMediaConversion => 'Медиа хөрвүүлэхийг зөвшөөрөх';

  @override
  String get adminAllowSyncTranscoding =>
      'Хөрвүүлэх шаардлагатай таталтыг зөвшөөрөх';

  @override
  String get adminAllowSharingPersonalItems =>
      'Тоглуулах жагсаалтыг бусад хэрэглэгчтэй хуваалцахыг зөвшөөрөх';

  @override
  String get adminAllowPreferenceAccess =>
      'Өөрийн нууц үг болон профайлын зургийг солихыг зөвшөөрөх';

  @override
  String get adminTagMode => 'Шошгоны горим';

  @override
  String get adminEmbyConnect => 'Emby Холбох';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect хэрэглэгчийн нэр эсвэл имэйл';

  @override
  String get adminEmbyConnectHelp =>
      'Энэ хэрэглэгчид серверийн хаягийг мэдэхгүйгээр аль ч Emby аппаас нэвтрэх боломж олгоно.';

  @override
  String get adminEmbyConnectLink => 'Холбох';

  @override
  String get adminEmbyConnectUnlink => 'Холболт салгах';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect-тэй холбогдсон';

  @override
  String get adminEmbyConnectPending =>
      'Урилга илгээсэн. Зөвшөөрсний дараа холбогдоно.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect холболтыг салгасан';

  @override
  String get adminEmbyConnectNotFound =>
      'Ийм хэрэглэгчийн нэр эсвэл имэйлтэй Emby Connect бүртгэл олдсонгүй.';

  @override
  String get adminLibImportPlaylists => 'Тоглуулах жагсаалтын файл импортлох';

  @override
  String get adminLibExcludeFromSearch => 'Ерөнхий хайлтаас хасах';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Зөвхөн заавал харуулах хадмал орчуулга татах';

  @override
  String get adminLibImportCollections =>
      'Метадата татагчаас цуглуулга импортлох';

  @override
  String get adminLibThumbnailInterval => 'Жижиг зураг үүсгэх завсар';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return '$count секунд тутамд';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Бүлгийн тэмдэглэгээ дээр';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Жижиг зургуудыг медиа хавтсанд хадгалах';

  @override
  String get adminLibrarySectionMarkers => 'Эхлэлийн тэмдэглэгээ';

  @override
  String get adminLibIntroDetection => 'Эхлэл илрүүлэх';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Сан скан хийх үед эхлэл илрүүлэх';

  @override
  String get adminProviderEmbyGuide => 'Emby хөтөлбөрийн өгөгдөл';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Сувгийн багц сонгоно уу. Жагсаалтад байхгүй бол шуудангийн кодоо шалгана уу. Багц ашиглахад Emby Premiere шаардлагатай.';

  @override
  String get adminLiveTvWakeServer => 'Бичлэг хийхэд серверийг сэрээх';

  @override
  String get adminDrawerLiveTvChannels => 'Шууд ТВ-ийн сувгууд';

  @override
  String get adminPageDescLiveTvChannels =>
      'Сувгуудыг асаах, унтраах болон дарааллыг тохируулах';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Одоогоор суваг алга. Тюнер тохируулж, сервер сувгуудыг нь импортлосны дараа энд харагдана.';

  @override
  String get adminTranscodingHwaAdvanced => 'Дэвшилтэт';

  @override
  String get adminTranscodingHwaHelp =>
      'Нарийвчилсан горимд техник хангамжийн кодекуудыг сонгож, дарааллыг тохируулах боломжтой.';

  @override
  String get adminTranscodingHwDecoders =>
      'Тэргүүлэх техник хангамжийн декодерууд';

  @override
  String get adminTranscodingHwEncoders =>
      'Тэргүүлэх техник хангамжийн энкодерууд';

  @override
  String get adminTranscodingTempPathHelp =>
      'Хөрвүүлэгчийн ажлын файлуудыг хадгалах хавтас. Серверийн өгөгдлийн хавтсыг ашиглах бол хоосон орхино уу.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Хангалттай буфер хийгдмэгц CPU-ийн ачааллыг бууруулахын тулд хөрвүүлэлтийг удаашруулна.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Аудиог суваг бууруулан холиход дууны түвшинг нэмэгдүүлнэ. 1 байвал анхны дууг хэвээр хадгална.';

  @override
  String get adminTranscodingFontExtraction => 'Фонтыг шууд задлахыг зөвшөөрөх';

  @override
  String get adminTranscodingMaxResolution => 'Хөрвүүлэх дээд нягтрал';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Апп ямар ч чанар хүссэн бай бүх хөрвүүлэлтэд үйлчлэх хязгаар.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Програм хангамжийн хөрвүүлэлтийн өнгөний зураглал';

  @override
  String get adminTranscodingToneMapHardware =>
      'Техник хангамжийн хөрвүүлэлтийн өнгөний зураглал';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR видеог хөрвүүлэх үед бүүдгэр, өнгө алдсан харагдахаас сэргийлнэ.';

  @override
  String get adminNetworkingLocalAddress => 'Дотоод IP хаяг';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Серверээс аппуудад өгөх дотоод хаяг. Автоматаар таних бол хоосон орхино уу.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS холболтыг урвуу прокси хариуцна';

  @override
  String get adminNetworkingExternalDomain => 'Гадаад домэйн';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Протокол, портгүйгээр бичсэн алсын холболтын домэйн эсвэл динамик DNS нэр. Тусгай сертификат ашиглахад шаардлагатай.';

  @override
  String get adminNetworkingUpnp => 'Автомат порт зураглал идэвхжүүлэх';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ашиглан гадаад портыг дотоод порттой холбохыг оролдоно. Зарим роутер үүнийг дэмждэггүй.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Клиентийн хаягийг прокси толгойгоос унших';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Клиент бүрийн хаягийг олохын тулд X-Forwarded-For зэрэг толгой мэдээллийг ашиглана. Зөвхөн урвуу проксигийн ард байгаа үед асаана уу.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Зөвхөн алсын хаяг агуулсан үед';

  @override
  String get adminNetworkingIpv4Only => 'Гарах хүсэлтэд IPv4 ашиглах';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Метадата нийлүүлэгч болон бусад үйлчилгээ рүү IPv6 сүлжээгээр холбогдож чадахгүй үед зориулагдсан.';

  @override
  String get adminOnePerLine => 'Мөр бүрд нэг';

  @override
  String get adminStreamingStreamLimit =>
      'Зэрэг тоглуулах видео урсгалын дээд тоо';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Сервер дээр нэгэн зэрэг тоглуулж болох видеоны тоо. 0 бол хязгааргүй.';

  @override
  String get adminSyncJobsConversions => 'Хөрвүүлэлтийн ажлууд';

  @override
  String get adminSyncJobsDownloads => 'Таталтын ажлууд';

  @override
  String get adminSyncJobsEmpty => 'Ажил алга';

  @override
  String get adminSyncJobCancel => 'Ажил цуцлах';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name-г цуцалж, жагсаалтаас хасах уу?';
  }

  @override
  String get adminSyncJobConverting => 'Хөрвүүлж байна';

  @override
  String get adminSyncJobReady => 'Дамжуулахад бэлэн';

  @override
  String get adminSyncJobTransferring => 'Дамжуулж байна';

  @override
  String get adminSyncJobCompletedWithError => 'Алдаатай дууссан';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зүйл',
      one: '1 зүйл',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Өгөгдлийн сан';

  @override
  String get adminPageDescDatabase => 'Кэшийн хэмжээ ба арчилгаа';

  @override
  String get adminDatabaseWarning =>
      'Эдгээр нь нарийвчилсан тохиргоо юм. Өөрчлөх шалтгаан байхгүй бол анхдагч утгаар нь үлдээнэ үү.';

  @override
  String get adminDatabaseCacheSize => 'Өгөгдлийн сангийн кэшийн хэмжээ (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Сервер өгөгдлийн сангийн файл бүрийн хэдий хэрийг санах ойд хадгалахыг заана. Ихэсгэхэд сервер хурдан ажиллах боломжтой. Дахин эхлүүлсний дараа үйлчилнэ.';

  @override
  String get adminDatabaseOptimize =>
      'Сервер унтрах үед өгөгдлийн санг оновчлох';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Ихэнхдээ юу ч хийдэггүй ч үе үе серверийн асуулгыг оновчлох шинжилгээ ажиллуулдаг. Унтрахад илүү удаж болно.';

  @override
  String get adminDatabaseAnalysisLimit => 'Шинжилгээний мөрийн хязгаар';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Оновчлох үед индекс бүрээс ойролцоогоор хэдэн мөр уншихыг заана. Мөр их байх тусам үр дүнтэй ч унтрах хугацаа удааширч болно.';

  @override
  String get adminDatabaseVacuum =>
      'Дараа эхлэхэд өгөгдлийн санг цэгцлэн нягтруулах';

  @override
  String get adminDatabaseVacuumHelp =>
      'Багтаамжийг хамгийн бага болгохын тулд өгөгдлийн сангийн файлыг дахин бүтээдэг бөгөөд энэ нь гүйцэтгэлийг сайжруулж болно. Ажиллах явцад серверийг ашиглах боломжгүй бөгөөд явц харагдахгүй тул хүчээр хааж болохгүй. Уг эхлэлтийн дараа автоматаар унтарна.';

  @override
  String get adminDrawerCinemaIntros => 'Киноны эхлэл';

  @override
  String get adminPageDescCinemaIntros => 'Тоглуулахын өмнөх трейлер ба эхлэл';

  @override
  String get adminCinemaIntrosPlayBefore => 'Юуны өмнө эхлэл тоглуулах';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Шинэ болон удахгүй гарах киноны трейлер оруулах';

  @override
  String get adminCinemaIntrosOlder => 'Хуучин киноны трейлер оруулах';

  @override
  String get adminCinemaIntrosLibrary =>
      'Миний сан дахь киноны трейлер оруулах';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Дотоод трейлер тохируулсан байх шаардлагатай.';

  @override
  String get adminCinemaIntrosCount => 'Тоглуулах трейлерийн тоо';

  @override
  String get adminCinemaIntrosParental => 'Ухаалаг эцэг эхийн хяналт';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Зөвхөн үзэж буй контенттой ижил эсвэл доогуур зэрэглэлтэй трейлер сонгоно.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Зөвхөн үзээгүй контентын өмнө эхлэл тоглуулах';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Зөвхөн үзэж буй контенттой төстэй трейлер тоглуулах';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Ижил төрөл, шошго, студи зэрэгт үндэслэнэ.';

  @override
  String get adminCinemaIntrosCustom => 'Тусгай эхлэл';

  @override
  String get adminCinemaIntrosCustomPath => 'Тусгай эхлэлийн хавтас';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Видео файл агуулсан хавтас. Трейлерүүдийн дараа нэгийг нь санамсаргүйгээр сонгон тоглуулна.';

  @override
  String get adminCinemaIntrosCodecPath => 'Кодекийн эхлэлийн хавтас';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Видео файл агуулсан хавтас. Файлын нэр нь видео кодек, аудио кодек, аудио профайл эсвэл шошготой таарсан нэг видеог үндсэн бүтээлийн өмнө тоглуулна.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To ба DLNA сервер';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To идэвхжүүлэх';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby таны сүлжээнд байгаа төхөөрөмжүүдийг олж, алсаас удирдах боломжтой.';

  @override
  String get adminDlnaServer => 'DLNA сервер идэвхжүүлэх';

  @override
  String get adminDlnaServerHelp =>
      'Серверээс DLNA төхөөрөмж рүү медиа дамжуулах боломж олгоно.';

  @override
  String get adminDlnaDefaultUser => 'Анхдагч хэрэглэгч';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Холбогдсон төхөөрөмжүүд хэний санг харахыг заана. Төхөөрөмжийн профайл үүнийг дарж өөрчилж болно.';

  @override
  String get adminDlnaDebugLog => 'DLNA дибаг лог идэвхжүүлэх';

  @override
  String get adminDlnaDebugLogHelp =>
      'Том хэмжээний лог файл үүсгэнэ. Зөвхөн алдаа шалгах үедээ асаана уу.';

  @override
  String get adminDrawerCameraUpload => 'Камерын байршуулалт';

  @override
  String get adminPageDescCameraUpload => 'Утасны зургуудыг хадгалах байршил';

  @override
  String get adminCameraUploadPath => 'Камерын байршуулалтын хавтас';

  @override
  String get adminCameraUploadPathHelp =>
      'Анхдагч хавтсыг ашиглах бол хоосон орхино уу. Тусгай хавтас ашиглах бол санд мөн нэмэх шаардлагатай.';

  @override
  String get adminCameraUploadSubfolders => 'Төхөөрөмж бүрд дэд хавтас үүсгэх';

  @override
  String get adminDrawerConversions => 'Хөрвүүлэлт';

  @override
  String get adminPageDescConversions => 'Хөрвүүлсэн медиа болон таталтууд';

  @override
  String get adminConversionsTempPath => 'Түр файлын хавтас';

  @override
  String get adminConversionsTempPathHelp =>
      'Медиаг хөрвүүлж байх үед хадгалах хавтас.';

  @override
  String get adminConversionsFullSpeed => 'Бүрэн хурдаар хөрвүүлэх';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Ачааллыг бага байлгахын тулд хөрвүүлэлт анхдагчаар удаан ажилладаг.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Лицензийн төлөв ба түлхүүр';

  @override
  String get adminPremiereActive => 'Энэ сервер дээр Premiere идэвхтэй байна.';

  @override
  String get adminPremiereInactive => 'Энэ серверт Premiere түлхүүр алга.';

  @override
  String get adminPremiereKeyInvalid =>
      'Түлхүүр оруулсан боловч идэвхгүй байна. Буруу бичигдсэн эсвэл хугацаа нь дууссан байж болно.';

  @override
  String get adminPremiereCurrentKey => 'Одоогийн түлхүүр';

  @override
  String get adminPremiereNewKey => 'Шинэ түлхүүр';

  @override
  String get adminPremiereNewKeyHint =>
      'Emby Premiere имэйл дэх түлхүүрээ буулгана уу.';

  @override
  String get adminPremiereSaveKey => 'Түлхүүр хадгалах';

  @override
  String get adminPremiereRemoveKey => 'Түлхүүр хасах';

  @override
  String get adminPremiereKeyRejected =>
      'Emby түлхүүрийг хадгалсан ч хүлээн авсангүй.';

  @override
  String get adminPremiereLoadFailed => 'Premiere төлөвийг ачаалж чадсангүй';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere шаардлагатай';

  @override
  String get embyPremiereRequiredBody =>
      'Үүнд сервер дээр идэвхтэй Emby Premiere захиалга шаардлагатай.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Үүнд идэвхтэй Emby Premiere захиалга шаардлагатай. Emby энэ тохиргоог хадгалах боловч Premiere идэвхтэй болох хүртэл ашиглахгүй.';

  @override
  String get embyPremiereLearnMore => 'Дэлгэрэнгүй';

  @override
  String get embyPremiereSaveAnyway => 'Ямар ч байсан хадгалах';

  @override
  String get embyPremiereEnterKey => 'Түлхүүр оруулах';

  @override
  String get adminPremiereNote =>
      'Emby Premiere шаардлагатай. Сервер энэ тохиргоог хадгалах боловч Premiere идэвхтэй болох хүртэл ашиглахгүй.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Уран бүтээлч';

  @override
  String get adminExternalIdTypeArtist => 'Уран бүтээлч';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Цомгийн уран бүтээлч';

  @override
  String get adminExternalIdTypeOtherArtist => 'Бусад уран бүтээлч';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Гаргалтын бүлэг';

  @override
  String get adminExternalIdTypeBook => 'Ном';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Техник хангамжийн хурдасгал зарим системд тогтворгүй ажиллаж болзошгүй. Үйлдлийн систем болон видео драйверуудаа шинэчилж, видео тоглохоо боливол үүнийг буцаан «Байхгүй» болгоно уу.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Мета өгөгдлийн тохиргооны өөрчлөлт нь шинэ контентод үйлчилнэ. Одоо байгаа контентыг шинэчлэхийн тулд тухайн дэлгэрэнгүй хуудаснаас нь шинэчлэх эсвэл санг шинэчилнэ үү.';

  @override
  String get adminLibFetcherSettings => 'Татагчийн тохиргоо';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Зургийн сонголтууд: $type';
  }

  @override
  String get adminLibFetchImages => 'Зураг татах';

  @override
  String get adminLibMaxBackdrops => 'Нэг контентын арын зургийн дээд тоо';

  @override
  String get adminLibMinBackdropWidth =>
      'Татах арын зургийн хамгийн бага өргөн';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Хайрцаг';

  @override
  String get adminImageTypeBoxRear => 'Хайрцаг (ар тал)';

  @override
  String get adminImageTypeDisc => 'Диск';

  @override
  String get adminImageTypeMenu => 'Цэс';

  @override
  String get adminActivityMediaDetails => 'Медиа мэдээлэл';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'ж.нь: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Эх хэл';

  @override
  String get adminMetadataFieldDateAdded => 'Нэмсэн огноо';

  @override
  String get adminMetadataFieldArtists => 'Уран бүтээлчид';

  @override
  String get adminMetadataFieldAlbumArtists => 'Цомгийн уран бүтээлчид';

  @override
  String get adminMetadataFieldAlbum => 'Цомог';

  @override
  String get adminMetadataFieldSeriesName => 'Цувралын нэр';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Ангийн дугаар';

  @override
  String get adminMetadataFieldSeasonNumber => 'Улирлын дугаар';

  @override
  String get adminMetadataFieldTrackNumber => 'Дууны дугаар';

  @override
  String get adminMetadataFieldDiscNumber => 'Дискийн дугаар';

  @override
  String get adminMetadataFieldAirTime => 'Эфирт гарах цаг';

  @override
  String get adminMetadataFieldRuntime => 'Үргэлжлэх хугацаа (минут)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Төрсөн газар';

  @override
  String get adminMetadataFieldBirthDate => 'Төрсөн огноо';

  @override
  String get adminMetadataFieldBirthYear => 'Төрсөн он';

  @override
  String get adminMetadataFieldDeathDate => 'Нас барсан огноо';

  @override
  String get adminMetadataFieldAspectRatio => 'Зургийн эх харьцаа';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Аль улирлын өмнө гарах';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Аль улирлын дараа гарах';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Аль ангийн өмнө гарах';

  @override
  String get adminMetadataNamesHelp =>
      'Олон нэрийг цэгтэй таслалаар (;) тусгаарлана уу.';

  @override
  String get adminMetadataSectionRatings => 'Үнэлгээ';

  @override
  String get adminMetadataItemLocked =>
      'Энэ контентын мета өгөгдөл түгжигдсэн байна. Тодорхойлохын өмнө түгжээг нь тайлна уу.';

  @override
  String get adminMetadataNameOrIdRequired => 'Нэр эсвэл гадаад ID оруулна уу.';

  @override
  String get adminLibMetadataReaders => 'Мета өгөгдөл уншигчид';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Төстэй контентын эх үүсвэрүүд: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Медиа хэсгийн нийлүүлэгчид';

  @override
  String get adminLibEnableLibrary => 'Санг идэвхжүүлэх';

  @override
  String get adminLibEnableLibraryHelp =>
      'Санг идэвхгүй болговол бүх хэрэглэгчийн харагдацаас нуугдана.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Дууны үгийг медиа хавтаст хадгалах';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Тусгай шошго тусгаарлагч ашиглах';

  @override
  String get adminLibCustomTagDelimiters => 'Тусгай шошго тусгаарлагч';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Шошгыг хооронд нь тусгаарлах тэмдэгтүүд.';

  @override
  String get adminLibDelimiterWhitelist => 'Тусгаарлахгүй үлдээх жагсаалт';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Шошго хуваах үед тусгаарлахгүй үлдээх утгууд, мөр бүрд нэг.';

  @override
  String get adminLibDownloadLanguages => 'Татах хэлнүүд';

  @override
  String get adminLibraryFolderRequired =>
      'Энэ санд дор хаяж нэг хавтас нэмнэ үү.';

  @override
  String get adminRenameLibraryWarning =>
      'Сангийн нэрийг өөрчилбөл бүх мета өгөгдөл нь устана. Болгоомжтой үргэлжлүүлнэ үү.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" санг хасах уу? Диск дээрх файлууд устахгүй.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Дараах медиа байршлуудыг сангаас хасна:';

  @override
  String get adminRefreshMode => 'Шинэчлэх горим';

  @override
  String get adminRefreshModeScan => 'Шинэ болон шинэчлэгдсэн файл хайх';

  @override
  String get adminRefreshModeMissing => 'Дутуу мета өгөгдөл хайх';

  @override
  String get adminReplaceTrickplayImages =>
      'Одоо байгаа trickplay зургуудыг солих';

  @override
  String get adminRefreshDialogHelp =>
      'Мета өгөгдлийг хяналтын самбарт идэвхжүүлсэн тохиргоо болон интернэт үйлчилгээнүүдэд тулгуурлан шинэчилнэ.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown / $total';
  }

  @override
  String get adminLiveTvTabSources => 'Тюнер болон хөтөлбөр';

  @override
  String get adminLiveTvTabRecordings => 'Бичлэгүүд';

  @override
  String get adminLiveTvAddTuner => 'Тюнер төхөөрөмж нэмэх';

  @override
  String get adminLiveTvEditTuner => 'Тюнер төхөөрөмж засах';

  @override
  String get adminLiveTvTunerType => 'Тюнерийн төрөл';

  @override
  String get adminLiveTvDetectDevices => 'Төхөөрөмжүүдээ илрүүлэх';

  @override
  String get adminLiveTvNoNewDevices => 'Шинэ төхөөрөмж олдсонгүй';

  @override
  String get adminLiveTvDrmNote => 'DRM хамгаалалттай сувгуудыг оруулахгүй.';

  @override
  String get adminLiveTvTunerSaved => 'Тюнер хадгалагдлаа';

  @override
  String get adminLiveTvDeleteTuner => 'Тюнер төхөөрөмж устгах';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Энэ тюнер төхөөрөмжийг устгахдаа итгэлтэй байна уу?';

  @override
  String get adminLiveTvDeleteProvider => 'Хөтөлбөр нийлүүлэгч устгах';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Энэ хөтөлбөр нийлүүлэгчийг устгахдаа итгэлтэй байна уу?';

  @override
  String get adminLiveTvProviderSaved => 'Хөтөлбөр нийлүүлэгч хадгалагдлаа';

  @override
  String get adminLiveTvAddProvider => 'Нийлүүлэгч нэмэх';

  @override
  String get adminLiveTvRefreshGuide => 'Хөтөлбөрийн өгөгдөл шинэчлэх';

  @override
  String get adminLiveTvMapChannels => 'Суваг холбох';

  @override
  String get adminLiveTvNoTunerChannels => 'Тюнерийн суваг олдсонгүй';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV файлын зам эсвэл URL. Сервер энэ файлыг уншиж, шинэчлэлт байгаа эсэхийг шалгана. Файлыг үүсгэх болон шинэчлэх үүргийг та хариуцна.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url хаягаар бүртгэл үүсгэнэ үү';
  }

  @override
  String get adminLiveTvSdSignIn => 'Нэвтрэх';

  @override
  String get adminLiveTvSdLineup => 'Сувгийн багц';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Сувгийн багц сонгоно уу. Хэрэв жагсаалт хоосон байвал хэрэглэгчийн нэр, нууц үг болон шуудангийн кодоо шалгана уу.';

  @override
  String get adminLiveTvGuideDays => 'Хөтөлбөрийн өгөгдөл татах хоногийн тоо';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Илүү олон хоног сонговол цаашдын хуваарийг эртнээс төлөвлөж, илүү их хөтөлбөр харах боломжтой боловч татах хугацаа уртасна. «Автомат» нь сувгийн тоонд тулгуурлан утгыг өөрөө сонгоно.';

  @override
  String get adminLiveTvRecordingPath => 'Бичлэг хадгалах үндсэн зам';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Бичлэгүүдийг хадгалах байршил. Хоосон орхивол серверийн программын өгөгдлийн хавтсыг ашиглана.';

  @override
  String get adminLiveTvStartWhenPossible => 'Боломжтой үед эхлүүлэх';

  @override
  String get adminLiveTvStopWhenPossible => 'Боломжтой үед зогсоох';

  @override
  String get adminLiveTvMinutesBefore => 'минутын өмнө';

  @override
  String get adminLiveTvMinutesAfter => 'минутын дараа';

  @override
  String get adminLiveTvSectionGuide => 'Хөтөлбөрийн өгөгдөл';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Бичлэгийн үндсэн тохиргоо';

  @override
  String get adminLiveTvSectionMetadata => 'Бичлэгийн мета өгөгдөл';

  @override
  String adminUserLastActivity(String time) {
    return 'Сүүлийн идэвх $time';
  }

  @override
  String get adminCurrentPassword => 'Одоогийн нууц үг';

  @override
  String get adminChannelAccess => 'Сувгийн хандалт';

  @override
  String get adminDeviceAccess => 'Төхөөрөмжийн хандалт';

  @override
  String get adminDeleteFromAllLibraries => 'Бүх сан';

  @override
  String get adminUserDisabledBanner =>
      'Энэ хэрэглэгчийг идэвхгүй болгосон байна. Дахин нэвтрүүлэхийн тулд Эрхүүд хэсгийн «Идэвхгүй» тохиргоог унтраана уу.';

  @override
  String get adminNewPasswordEmpty => 'Шинэ нууц үг хоосон байж болохгүй';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Эхлэх цаг нь дуусах цагаас өмнө байх ёстой';

  @override
  String get adminDashboardAlerts => 'Сэрэмжлүүлэг';

  @override
  String get adminSessionGoHome => 'Нүүр дэлгэц рүү очих';

  @override
  String get adminPlayMethodRemux => 'Дахин багцлалт';

  @override
  String get adminPlayMethodDirectStream => 'Шууд дамжуулалт';

  @override
  String get adminPlayMethodDirectPlay => 'Шууд тоглуулалт';

  @override
  String get adminLogLevelTrace => 'Мөрдөлт';

  @override
  String get adminLogLevelDebug => 'Дибаг';

  @override
  String get adminLogLevelInformation => 'Мэдээлэл';

  @override
  String get adminLogLevelWarning => 'Анхааруулга';

  @override
  String get adminLogLevelError => 'Алдаа';

  @override
  String get adminLogLevelCritical => 'Ноцтой';

  @override
  String get adminLogLevelNone => 'Байхгүй';

  @override
  String get adminActivityAllUsers => 'Бүх хэрэглэгч';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Сүүлд ажилласан: $time, $duration үргэлжилсэн.';
  }

  @override
  String get adminTaskResultFailed => 'Амжилтгүй';

  @override
  String get adminTaskResultCancelled => 'Цуцлагдсан';

  @override
  String get adminTaskResultAborted => 'Сервер унтарсан тул тасалдсан';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$secondsс';
  }

  @override
  String get adminDeleteTaskTrigger => 'Ажлын өдөөгч устгах';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Энэ ажлын өдөөгчийг устгахдаа итгэлтэй байна уу?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return '$minutes минут тутам';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return '$hours цаг тутам';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes минут';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours цаг';
  }

  @override
  String get adminTimeLimitHours => 'Хугацааны хязгаар (цаг)';

  @override
  String get adminTranscodingDecodingFor =>
      'Техник хангамжаар код тайлахыг идэвхжүүлэх';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Хөрвүүлэлтэд ашиглах дээд урсгалын тоо. Цөөн урсгал нь CPU ачааллыг бууруулах ч жигд тоглуулахад хэт удаан байж болзошгүй.';

  @override
  String get adminTranscodingThreadMax => 'Дээд';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg зам';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Серверийн ашиглах FFmpeg. Үүнийг энд бус сервер дээр тохируулна.';

  @override
  String get adminTranscodingAudioSeek => 'Аудио гүйлгэх горим';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS урсгал дээр гүйлгэх үед сервер аудиог хэрхэн боловсруулахыг заана.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Хуулсан аудиог тайрах';

  @override
  String get adminTranscodingTranscodeAudio => 'Аудио хөрвүүлэх';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Аудио ном үргэлжлүүлэх доод хугацаа (минут)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Энэ хугацаанаас өмнө зогсоосон аудио номыг сонсоогүйд тооцно.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Аудио номыг үргэлжлүүлэх үлдсэн хугацаа (минут)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Үлдсэн хугацаа нь үүнээс бага байхад зогсоосон аудио номыг сонссонд тооцно.';

  @override
  String get adminBrandingSplashSection => 'Эхлэх дэлгэц';

  @override
  String get adminBrandingSectionWebClient => 'Вэб клиент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Өөрийн зураг нь 16x9 харьцаатай, дор хаяж 1920x1080 хэмжээтэй байх шаардлагатай.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Серверийн хаягийн тохиргоо';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS тохиргоо';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Алсаас хандах тохиргоо';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP протоколууд';

  @override
  String get adminNetworkingSectionDiscovery => 'Сүлжээний илрүүлэлт';

  @override
  String get adminNetworkingSectionFirewall => 'Галт хана ба прокси тохиргоо';

  @override
  String get adminNetworkingLocalHttpPort => 'Дотоод HTTP портын дугаар';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP серверийн TCP портын дугаар.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS порт дээр холболт хүлээн авна. Үүнийг ажиллуулахын тулд хүчинтэй гэрчилгээ тохируулсан байх шаардлагатай.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Дотоод HTTPS портын дугаар';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS серверийн TCP портын дугаар.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Серверийн URL-д дэд зам нэмнэ, жишээ нь https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Дотоод сүлжээний хаягт холбох';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP серверийн дотоод IP хаягийг дарж тохируулна. Бүх хаягт холбох бол хоосон үлдээнэ үү. Өөрчлөлт оруулсны дараа дахин асаах шаардлагатай.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Зурвасын өргөн болон алсын хандалтын хязгаарлалтад дотоод гэж тооцох сүлжээний IP хаяг эсвэл IP/netmask утгууд. Бүх RFC1918 хаягийг дотоод гэж үзэх бол хоосон үлдээнэ үү.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Энэ серверийн өмнө байрлах прокси серверүүдийн IP хаяг эсвэл хост нэрс. X-Forwarded-For толгой мэдээллийг уншихад шаардлагатай. Өөрчлөлт оруулсны дараа дахин асаах шаардлагатай.';

  @override
  String get adminNetworkingCustomCertPath => 'Өөрийн SSL гэрчилгээний зам';

  @override
  String get adminNetworkingCertPathHelp =>
      'Тусгай домэйн дээр TLS ашиглахад зориулсан гэрчилгээ болон хувийн түлхүүртэй PKCS #12 файлын зам.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Гэрчилгээ нууц үг шаарддаг бол оруулна уу.';

  @override
  String get adminNetworkingAllowRemote =>
      'Энэ сервер рүү алсаас холбогдохыг зөвшөөрөх';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Унтраасан үед бүх алсын холболтыг хаана.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Алсын сүлжээнүүдийн IP хаяг эсвэл IP/netmask утгууд. Бүх алсын хаягийг зөвшөөрөх бол хоосон үлдээнэ үү.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Алсын IP хаягийн шүүлтүүрийн горим';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Дотоод HTTP порт руу чиглүүлсэн гадаад порт.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Дотоод HTTPS порт руу чиглүүлсэн гадаад порт.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Автомат илрүүлэлтийг идэвхжүүлэх';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Аппууд энэ серверийг UDP 7359 портоор олох боломж олгоно.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Дотоод болон гадаад хандалтад серверийн ижил нийтэлсэн URI ашиглах';

  @override
  String get adminNetworkingPublishedUri => 'Серверийн нийтэлсэн URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Сүлжээний интерфейс эсвэл клиентийн IP хаягаас хамааруулан серверийн өгөх URI-г дарж тохируулна.';

  @override
  String get adminNetworkingInternalUri => 'Дотоод URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Дотоод хандалтад зориулсан серверийн нийтэлсэн URI.';

  @override
  String get adminNetworkingExternalUri => 'Гадаад URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Гадаад хандалтад зориулсан серверийн нийтэлсэн URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Бусад нийтэлсэн URI-ууд';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Нэг дэд сүлжээ эсвэл интерфейст зориулсан URI-ууд (subnet=URI хэлбэрээр бичнэ).';

  @override
  String get adminBackupsHelp =>
      'Серверийнхээ нөөц хуулбарыг үүсгэх болон сэргээх боломжтой. Үүнд өгөгдлийн сан, мета өгөгдөл, хадмал орчуулга болон гүйлгэх үеийн жижиг зургууд багтаж болно.';

  @override
  String get adminBackupDisclaimer =>
      'Сангийн хэмжээнээс хамааран нөөцлөлт багагүй хугацаа авч магадгүй.';

  @override
  String get adminBackupTasksWarningTitle => 'Төлөвлөсөн ажлууд ажиллаж байна';

  @override
  String get adminBackupTasksWarning =>
      'Нөөцлөлт үүсгэхээс өмнө эдгээр ажлыг зогсоох эсвэл дуусахыг нь хүлээнэ үү.';

  @override
  String get adminBackupArchiveNotFound =>
      'Сервер энэ нөөцлөлтийн архивыг олсонгүй.';

  @override
  String get adminRestoreInProgress => 'Сэргээж байна';

  @override
  String get adminRestoreWaitingForServer =>
      'Сервер дахин асахыг хүлээж байна.';

  @override
  String get adminRestoreSucceeded => 'Сэргээлт дууслаа';

  @override
  String get adminLogWatch => 'Үзэх';

  @override
  String get adminLogStopWatching => 'Үзэхээ зогсоох';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Залгаас суулгахыг баталгаажуулах';

  @override
  String get adminPluginInstallDisclaimer =>
      'Гуравдагч талын залгаас суулгах нь эрсдэлтэй. Энэ нь тогтворгүй эсвэл хортой код агуулж болох бөгөөд хэзээ ч өөрчлөгдөх боломжтой. Зөвхөн итгэдэг хөгжүүлэгчийн залгаасыг суулгаж, гадаад үйлчилгээ рүү хүсэлт илгээх, сангийн скан удаашруулах, ард ажил нэмэх зэрэг үйлдэл хийж болзошгүйг анхаарна уу.';

  @override
  String get adminGroupOverview => 'Тойм';

  @override
  String get adminGroupLibrary => 'Медиа сан';

  @override
  String get adminGroupPlayback => 'Тоглуулах';

  @override
  String get adminGroupPeople => 'Хүмүүс';

  @override
  String get adminGroupSystem => 'Системийн';

  @override
  String get adminAreasLabel => 'Админ хэсгүүд';

  @override
  String get adminPagesLabel => 'Хуудсууд';

  @override
  String get adminPageDescDashboard =>
      'Серверийн төлөв, сессүүд ба сүүлийн үйл ажиллагаа';

  @override
  String get adminPageDescAnalytics => 'Сангийн хэмжээ, кодек ба форматууд';

  @override
  String get adminPageDescActivity => 'Сервер дээр болсон бүх үйл явдал';

  @override
  String get adminPageDescTasks => 'Скан, цэвэрлэгээ ба тэдгээрийн өдөөгч';

  @override
  String get adminPageDescLibraries => 'Хавтас, сканнер ба мета өгөгдөл татагч';

  @override
  String get adminPageDescDisplay => 'Сангийн хэрэглэгчдэд харагдах байдал';

  @override
  String get adminPageDescMetadata => 'Үндсэн хэл, улс ба зургууд';

  @override
  String get adminPageDescNfo => 'Kodi NFO унших ба хадгалах';

  @override
  String get adminPageDescLiveTv => 'Тюнер, хөтөлбөрийн өгөгдөл ба бичлэгүүд';

  @override
  String get adminPageDescTranscoding =>
      'Техник хангамжийн хурдасгуур, кодлогч, өнгөний зураглал';

  @override
  String get adminPageDescResume =>
      'Агуулгыг хэзээ эхэлсэн эсвэл үзсэнд тооцох';

  @override
  String get adminPageDescStreaming => 'Алсын битийн хурдны хязгаар';

  @override
  String get adminPageDescTrickplay => 'Гүйлгэж харах жижиг зургууд';

  @override
  String get adminPageDescUsers => 'Бүртгэл, хандалт ба эцэг эхийн хяналт';

  @override
  String get adminPageDescDevices =>
      'Нэвтэрсэн төхөөрөмжүүд ба тэдгээрийн нэрс';

  @override
  String get adminPageDescApiKeys => 'Апп болон скриптэд зориулсан түлхүүрүүд';

  @override
  String get adminPageDescSettings => 'Серверийн нэр, хэл, зам, гүйцэтгэл';

  @override
  String get adminPageDescBranding =>
      'Нэвтрэх мессеж, өөрийн CSS, эхлэх дэлгэц';

  @override
  String get adminPageDescNetworking => 'Порт, HTTPS, LAN ба алсын хандалт';

  @override
  String get adminPageDescPlugins => 'Суулгасан залгаасууд ба каталог';

  @override
  String get adminPageDescRepositories => 'Залгаасын эх сурвалжууд';

  @override
  String get adminPageDescBackups => 'Серверийн нөөцлөлт үүсгэх ба сэргээх';

  @override
  String get adminPageDescLogs => 'Серверийн лог файлууд';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count тохиргооноос хайх';
  }

  @override
  String get adminSearchNoResults => 'Тохирох тохиргоо олдсонгүй';

  @override
  String get adminSearchClear => 'Хайлт цэвэрлэх';

  @override
  String get adminUnsavedChanges => 'Хадгалаагүй өөрчлөлтүүд';

  @override
  String get adminDiscard => 'Хаях';

  @override
  String get adminLeaveTitle => 'Хадгалаагүй өөрчлөлтүүдээ хаях уу?';

  @override
  String get adminLeaveMessage =>
      'Энэ хуудсан дээрх өөрчлөлтүүд хараахан хадгалагдаагүй байна.';

  @override
  String get adminKeepEditing => 'Үргэлжлүүлэн засах';

  @override
  String get adminDashboardLoadFailed => 'Хяналтын самбарыг ачаалж чадсангүй';

  @override
  String get adminMediaOverview => 'Хэвлэл мэдээллийн тойм';

  @override
  String get adminMediaTotalsError =>
      'Серверийн медиа нийлбэрийг ачаалж чадсангүй.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Энэ сервер дээр хэр их контент байгааг хурдан уншина уу.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Plugin шинэчлэлтүүд боломжтой: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Дахин эхлүүлэх шаардлагатай залгаасууд: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Амжилтгүй төлөвлөсөн ажлууд: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Хэвлэл мэдээллийн түгээлт';

  @override
  String get analyticsVideoCodecs => 'Видео кодлогч';

  @override
  String get analyticsAudioCodecs => 'Аудио кодлогч';

  @override
  String get analyticsContainers => 'Контейнер';

  @override
  String get analyticsTopGenres => 'Шилдэг жанрууд';

  @override
  String get analyticsReleaseYears => 'Гарсан он жилүүд';

  @override
  String get analyticsContentRatings => 'Агуулгын үнэлгээ';

  @override
  String get analyticsRuntimeBuckets => 'Үргэлжлэх хугацааны бүлгүүд';

  @override
  String get analyticsFileFormats => 'Файлын форматууд';

  @override
  String get analyticsNoData => 'Өгөгдөл байхгүй.';

  @override
  String get adminServerInfo => 'Серверийн мэдээлэл';

  @override
  String get adminRestartPending => 'Дахин эхлүүлэх хүлээгдэж байна';

  @override
  String get adminServerPaths => 'Серверийн замууд';

  @override
  String get adminServerActions => 'Серверийн үйлдлүүд';

  @override
  String get adminRestartServer => 'Серверийг дахин эхлүүлэх';

  @override
  String get adminShutdownServer => 'Серверийг унтраах';

  @override
  String get adminLibraryScanStarted => 'Номын сангийн хайлт эхэлсэн';

  @override
  String errorGeneric(String error) {
    return 'Алдаа: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Серверийг дахин ачаалж байна';

  @override
  String get adminServerRebootMessage =>
      'Серверийг дахин ачаалж байна, дахин эхлүүлнэ үү Moonfin';

  @override
  String get adminActiveSessions => 'Идэвхтэй сессүүд';

  @override
  String get adminSessionsLoadFailed => 'Сешнүүдийг ачаалж чадсангүй';

  @override
  String get adminNoActiveSessions => 'Идэвхтэй сесс байхгүй';

  @override
  String get adminRecentActivity => 'Сүүлийн үеийн үйл ажиллагаа';

  @override
  String get adminNoRecentActivity => 'Саяхны үйл ажиллагаа алга';

  @override
  String adminCommandFailed(String error) {
    return 'Тушаал амжилтгүй боллоо: $error';
  }

  @override
  String get adminSendMessage => 'Мессеж илгээх';

  @override
  String get adminMessageTextHint => 'Мессежийн текст';

  @override
  String get adminSetVolume => 'Дууны хэмжээг тохируулах';

  @override
  String get sessionPrev => 'Өмнөх';

  @override
  String get sessionRewind => 'Ухраах';

  @override
  String get sessionForward => 'Урагш';

  @override
  String get sessionNext => 'Дараагийн';

  @override
  String get sessionVolumeDown => 'Боть –';

  @override
  String get sessionVolumeUp => 'Боть +';

  @override
  String get uhd4k => '4К';

  @override
  String get nowPlaying => 'Одоо тоглож байна';

  @override
  String get volume => 'Дууны хэмжээ';

  @override
  String get actions => 'Үйлдлүүд';

  @override
  String get videoCodec => 'Видео кодлогч';

  @override
  String get audioCodec => 'Аудио кодлогч';

  @override
  String get hwAccel => 'Техник хурдасгалт';

  @override
  String get completion => 'Дуусгах';

  @override
  String get adminClearDates => 'Огноог арилгах';

  @override
  String get adminActivitySeverityAll => 'Бүх түвшин';

  @override
  String get adminActivityDateRange => 'Огнооны хязгаар';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Үйл ажиллагааны бүртгэлийг ачаалж чадсангүй: $error';
  }

  @override
  String get adminNoActivityEntries => 'Үйл ажиллагааны бичилт байхгүй';

  @override
  String get adminEditDeviceName => 'Төхөөрөмжийн нэрийг засах';

  @override
  String get adminCustomName => 'Тусгай нэр';

  @override
  String get adminDeviceNameUpdated => 'Төхөөрөмжийн нэрийг шинэчилсэн';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Төхөөрөмжийг шинэчилж чадсангүй: $error';
  }

  @override
  String get adminDeleteDevice => 'Төхөөрөмжийг устгах';

  @override
  String get adminDeviceDeleted => 'Төхөөрөмж устгагдсан';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Төхөөрөмжийг устгаж чадсангүй: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" төхөөрөмжийг устгах уу? Хэрэглэгч энэ төхөөрөмж дээр дахин нэвтрэх шаардлагатай болно.';
  }

  @override
  String get adminDeleteAllDevices => 'Бүх төхөөрөмжийг устгах';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count төхөөрөмжийг устгах уу? Холбогдох хэрэглэгчид дахин нэвтрэх шаардлагатай болно. Таны одоогийн төхөөрөмжид нөлөөлөхгүй.';
  }

  @override
  String get adminDevicesDeletedAll => 'Төхөөрөмжүүдийг устгалаа';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Зарим төхөөрөмжийг устгалаа; $count-ийг устгаж чадсангүй.';
  }

  @override
  String get adminDevicesLoadFailed => 'Төхөөрөмжүүдийг ачаалж чадсангүй';

  @override
  String get adminSearchDevices => 'Төхөөрөмж хайх';

  @override
  String get adminThisDevice => 'Энэ төхөөрөмж';

  @override
  String get adminEditName => 'Нэрийг засах';

  @override
  String get adminLibrariesLoadFailed => 'Номын санг ачаалж чадсангүй';

  @override
  String get adminNoLibraries => 'Ямар ч номын сан тохируулаагүй байна';

  @override
  String get adminScanAllLibraries => 'Бүх номын сангуудыг сканнердах';

  @override
  String get adminAddLibrary => 'Номын сан нэмэх';

  @override
  String adminScanFailed(String error) {
    return 'Скан хийж чадсангүй: $error';
  }

  @override
  String get adminRenameLibrary => 'Номын сангийн нэрийг өөрчлөх';

  @override
  String get adminNewName => 'Шинэ нэр';

  @override
  String adminLibraryRenamed(String name) {
    return 'Номын сангийн нэрийг \"$name\" болгон өөрчилсөн';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Нэрийг нь өөрчилж чадсангүй: $error';
  }

  @override
  String get adminDeleteLibrary => 'Номын санг устгах';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" номын санг устгасан';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Номын санг устгаж чадсангүй: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Зам нэмж чадсангүй: $error';
  }

  @override
  String get adminRemovePath => 'Замыг арилгах';

  @override
  String adminRemovePathConfirm(String path) {
    return '\"$path\"-г энэ сангаас хасах уу?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Замыг устгаж чадсангүй: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Номын санг ачаалж чадсангүй';

  @override
  String get adminNoMediaPaths => 'Медиа замыг тохируулаагүй байна';

  @override
  String get adminAddPath => 'Зам нэмэх';

  @override
  String get adminBrowseFilesystem => 'Серверийн файлын системийг үзэх:';

  @override
  String get adminPreferredMetadataLanguage => 'Сонгосон мета өгөгдлийн хэл';

  @override
  String get adminMetadataLanguageHint => 'жишээ нь en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Мета өгөгдлийн улсын код';

  @override
  String get adminMetadataCountryHint => 'жишээ нь АНУ, DE, ФР';

  @override
  String get adminLibraryTabPaths => 'Замууд';

  @override
  String get adminLibraryTabOptions => 'Сонголтууд';

  @override
  String get adminLibraryTabDownloaders => 'Татагчид';

  @override
  String get adminLibMetadataSavers => 'Мета өгөгдөл хадгалагчид';

  @override
  String get adminLibSubtitleDownloaders => 'Хадмал татагчид';

  @override
  String get adminLibLyricDownloaders => 'Дууны үг татагчид';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Мета өгөгдөл татагчид: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Зураг татагчид: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Энэ сервер нь сангийн энэ төрөлд татагч санал болгохгүй байна.';

  @override
  String get adminLibrarySectionGeneral => 'Ерөнхий';

  @override
  String get adminLibrarySectionMetadata => 'Мета өгөгдөл';

  @override
  String get adminLibrarySectionEmbedded => 'Суулгагдсан мэдээлэл';

  @override
  String get adminLibrarySectionSubtitles => 'Хадмал';

  @override
  String get adminLibrarySectionImages => 'Зургууд';

  @override
  String get adminLibrarySectionSeries => 'Цуврал';

  @override
  String get adminLibrarySectionMusic => 'Хөгжим';

  @override
  String get adminLibrarySectionMovies => 'Кино';

  @override
  String get adminLibRealtimeMonitor => 'Бодит цагийн хяналтыг идэвхжүүлэх';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Файлын өөрчлөлтийг илрүүлж автоматаар боловсруулна.';

  @override
  String get adminLibEnablePhotos => 'Гэрэл зургийг харуулах';

  @override
  String get adminLibSaveLocalMetadata => 'Зургийг медиа хавтсанд хадгалах';

  @override
  String get adminLibRefreshInterval => 'Мета өгөгдлийн автомат шинэчлэл';

  @override
  String get adminLibRefreshNever => 'Хэзээ ч үгүй';

  @override
  String get adminLibDefault => 'Үндсэн';

  @override
  String get adminLibDisplayTitle => 'Дэлгэц';

  @override
  String get adminLibDisplaySection => 'Сангийн дэлгэц';

  @override
  String get adminLibFolderView =>
      'Энгийн медиа хавтсыг харуулах хавтасны харагдацыг гаргах';

  @override
  String get adminLibSpecialsInSeasons =>
      'Тусгай ангиудыг гарсан улиралд нь харуулах';

  @override
  String get adminLibGroupMovies => 'Кинонуудыг цуглуулгад бүлэглэх';

  @override
  String get adminLibGroupShows => 'Цувралуудыг цуглуулгад бүлэглэх';

  @override
  String get adminLibExternalSuggestions => 'Саналд гадаад контентыг харуулах';

  @override
  String get adminLibDateAddedSection => 'Нэмсэн огнооны үйлдэл';

  @override
  String get adminLibDateAddedLabel => 'Нэмсэн огноог эндээс авах';

  @override
  String get adminLibDateAddedImport => 'Санд сканнердсан огноо';

  @override
  String get adminLibDateAddedFile => 'Файл үүсгэсэн огноо';

  @override
  String get adminLibMetadataTitle => 'Мета өгөгдөл ба зураг';

  @override
  String get adminLibMetadataLangSection => 'Мета өгөгдлийн сонгосон хэл';

  @override
  String get adminLibChaptersSection => 'Бүлгүүд';

  @override
  String get adminLibDummyChapterDuration =>
      'Түр бүлгийн үргэлжлэх хугацаа (секунд)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Бүлэггүй медиад үүсгэх бүлгийн урт. Унтраахын тулд 0 болгоно уу.';

  @override
  String get adminLibChapterImageResolution => 'Бүлгийн зургийн нягтрал';

  @override
  String get adminLibNfoTitle => 'NFO тохиргоо';

  @override
  String get adminLibNfoHelp =>
      'NFO мета өгөгдөл нь Kodi болон түүнтэй төстэй клиентүүдтэй нийцнэ. Тохиргоо нь NFO мета өгөгдөл хадгалдаг бүх санд үйлчилнэ.';

  @override
  String get adminLibKodiUser =>
      'NFO файлд үзсэн өгөгдлийг нь хадгалах хэрэглэгч';

  @override
  String get adminLibSaveImagePaths => 'Зургийн замыг NFO файлд хадгалах';

  @override
  String get adminLibPathSubstitution =>
      'NFO зургийн замд зам орлуулахыг идэвхжүүлэх';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart зургийг extrathumbs хавтсанд хуулах';

  @override
  String get adminLibNone => 'Байхгүй';

  @override
  String adminLibRefreshDays(int days) {
    return '$days хоног';
  }

  @override
  String get adminLibEmbeddedTitles => 'Суулгагдсан гарчгийг ашиглах';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Нэмэлтэд суулгагдсан гарчгийг ашиглах';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Суулгагдсан ангийн мэдээллийг ашиглах';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Суулгагдсан хадмалыг зөвшөөрөх';

  @override
  String get adminLibEmbeddedAllowAll => 'Бүгдийг зөвшөөрөх';

  @override
  String get adminLibEmbeddedAllowText => 'Зөвхөн текст';

  @override
  String get adminLibEmbeddedAllowImage => 'Зөвхөн зураг';

  @override
  String get adminLibEmbeddedAllowNone => 'Байхгүй';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Суулгагдсан хадмал байвал татахыг алгасах';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Аудио зам татах хэлтэй таарвал татахыг алгасах';

  @override
  String get adminLibRequirePerfectMatch => 'Хадмал яг таарахыг шаардах';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Хадмалыг медиа хавтсанд хадгалах';

  @override
  String get adminLibChapterImageExtraction => 'Бүлгийн зургийг задлах';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Сан сканнердах үед бүлгийн зургийг задлах';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay зураг задлахыг идэвхжүүлэх';

  @override
  String get adminLibTrickplayDuringScan =>
      'Сан сканнердах үед Trickplay зургийг задлах';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay зургийг медиа хавтсанд хадгалах';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Олон хавтсанд тархсан цувралыг автоматаар нэгтгэх';

  @override
  String get adminLibSeasonZeroName => 'Тэг улирлын харагдах нэр';

  @override
  String get adminLibLufsScan => 'Аудио нормчлолын LUFS сканыг идэвхжүүлэх';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Стандарт бус уран бүтээлчийн шошгыг эрхэмлэх';

  @override
  String get adminLibAutoAddToCollection =>
      'Кинонуудыг цуглуулгад автоматаар нэмэх';

  @override
  String get adminLibraryNameRequired => 'Номын сангийн нэр шаардлагатай';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Номын сан үүсгэж чадсангүй: $error';
  }

  @override
  String get adminLibraryName => 'Номын сангийн нэр';

  @override
  String get adminSelectedPaths => 'Сонгосон замууд:';

  @override
  String get adminCreateLibrary => 'Номын сан үүсгэх';

  @override
  String get paths => 'Замууд:';

  @override
  String get adminDisableUser => 'Хэрэглэгчийг идэвхгүй болгох';

  @override
  String get adminEnableUser => 'Хэрэглэгчийг идэвхжүүлэх';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name-г идэвхгүй болгох уу? Тэд нэвтрэх боломжгүй болно.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name-г идэвхжүүлэх үү? Тэд дахин нэвтрэх боломжтой болно.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Хэрэглэгч \"$name\" идэвхгүй болсон';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Хэрэглэгч \"$name\" идэвхжсэн';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Хэрэглэгчийн бодлогыг шинэчилж чадсангүй: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Хэрэглэгчдийг ачаалж чадсангүй';

  @override
  String get adminSearchUsers => 'Хэрэглэгч хайх';

  @override
  String get adminEditUser => 'Хэрэглэгчийг засах';

  @override
  String get adminAddUser => 'Хэрэглэгч нэмэх';

  @override
  String adminUserCreateFailed(String error) {
    return 'Хэрэглэгчийг үүсгэж чадсангүй: $error';
  }

  @override
  String get adminCreateUser => 'Хэрэглэгч үүсгэх';

  @override
  String get adminPasswordOptional => 'Нууц үг (заавал биш)';

  @override
  String get adminUsernameRequired => 'Хэрэглэгчийн нэр хоосон байж болохгүй';

  @override
  String adminSaveFailed(String error) {
    return 'Хадгалж чадсангүй: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Нууц үг таарахгүй байна';

  @override
  String adminFailed(String error) {
    return 'Амжилтгүй: $error';
  }

  @override
  String get adminUserLoadFailed => 'Хэрэглэгчийг ачаалж чадсангүй';

  @override
  String get adminDeleteUser => 'Хэрэглэгчийг устгах';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Администраторууд серверт бүрэн нэвтрэх эрхтэй. Болгоомжтой өгөөрэй.';

  @override
  String get administrator => 'Админ';

  @override
  String get adminHiddenUser => 'Нуугдсан хэрэглэгч';

  @override
  String get adminAllowMediaPlayback => 'Медиа тоглуулахыг зөвшөөрөх';

  @override
  String get adminAllowAudioTranscoding => 'Аудио кодлохыг зөвшөөрөх';

  @override
  String get adminAllowVideoTranscoding => 'Видео кодыг хөрвүүлэхийг зөвшөөрөх';

  @override
  String get adminAllowRemuxing => 'Ремукс хийхийг зөвшөөр';

  @override
  String get adminForceRemoteTranscoding =>
      'Алсын эх сурвалжийн кодыг хүчээр өөрчлөх';

  @override
  String get adminAllowContentDownloading => 'Контент татаж авахыг зөвшөөрөх';

  @override
  String get adminAllowPublicSharing => 'Олон нийтэд хуваалцахыг зөвшөөрөх';

  @override
  String get adminAllowRemoteControl =>
      'Бусад хэрэглэгчдийг алсаас удирдахыг зөвшөөрөх';

  @override
  String get adminAllowSharedDeviceControl =>
      'Хуваалцсан төхөөрөмжийн хяналтыг зөвшөөрөх';

  @override
  String get adminAllowRemoteAccess => 'Алсын хандалтыг зөвшөөрөх';

  @override
  String get adminLeaveEmptyNoLimit => 'Хязгааргүй хоосон орхи';

  @override
  String get adminMaxActiveSessions => 'Хамгийн их идэвхтэй сесс';

  @override
  String get adminAllowLiveTvAccess => 'Шууд ТВ-д хандахыг зөвшөөрөх';

  @override
  String get adminAllowLiveTvManagement => 'Шууд ТВ-ийн менежментийг зөвшөөрөх';

  @override
  String get adminAllowCollectionManagement =>
      'Цуглуулгын менежментийг зөвшөөрөх';

  @override
  String get adminAllowSubtitleManagement =>
      'Хадмал орчуулгыг удирдахыг зөвшөөрөх';

  @override
  String get adminAllowLyricManagement => 'Дууны үгийг удирдахыг зөвшөөрөх';

  @override
  String get adminEnableAllLibraryAccess =>
      'Бүх номын санд хандах эрхийг идэвхжүүлнэ';

  @override
  String get adminChangePassword => 'Нууц үг солих';

  @override
  String get adminNewPassword => 'Шинэ нууц үг';

  @override
  String get adminConfirmPassword => 'Нууц үгээ баталгаажуулна уу';

  @override
  String get adminSetPassword => 'Нууц үг тохируулах';

  @override
  String get adminResetPassword => 'Нууц үгээ дахин тохируулах';

  @override
  String get adminPasswordReset => 'Нууц үг шинэчлэх';

  @override
  String get adminPasswordUpdated => 'Нууц үг шинэчлэгдсэн';

  @override
  String get adminUserSettings => 'Хэрэглэгчийн тохиргоо';

  @override
  String get adminLibraryAccess => 'Номын санд нэвтрэх';

  @override
  String get adminEnableAllDevices =>
      'Бүх төхөөрөмжид хандах хандалтыг идэвхжүүлэх';

  @override
  String get adminEnableAllChannels =>
      'Бүх суваг руу нэвтрэх эрхийг идэвхжүүлнэ';

  @override
  String get adminParentalControl => 'Эцэг эхийн хяналт';

  @override
  String get adminMaxParentalRating => 'Зөвшөөрөх насны ангиллын дээд хязгаар';

  @override
  String get adminMaxParentalRatingHint =>
      'Үүнээс өндөр ангилалтай контентыг энэ хэрэглэгчээс нуух болно.';

  @override
  String get adminParentalRatingNone => 'Байхгүй';

  @override
  String get adminBlockUnratedItems =>
      'Ангиллын мэдээлэлгүй эсвэл танигдаагүй зүйлсийг хориглох';

  @override
  String get adminUnratedBook => 'Номууд';

  @override
  String get adminUnratedChannelContent => 'Сувгууд';

  @override
  String get adminUnratedLiveTvChannel => 'Шууд ТВ';

  @override
  String get adminUnratedMovie => 'Кино';

  @override
  String get adminUnratedMusic => 'Хөгжим';

  @override
  String get adminUnratedTrailer => 'Трейлерүүд';

  @override
  String get adminUnratedSeries => 'Цуврал';

  @override
  String get adminAccessSchedules => 'Хандалтын хуваарь';

  @override
  String get adminAccessSchedulesHint =>
      'Зөвхөн доорх хуваарийн цагт хандалтыг зөвшөөрнө. Хуваарь тохируулаагүй бол өдөржин хандах боломжтой.';

  @override
  String get adminAddSchedule => 'Хуваарь нэмэх';

  @override
  String get adminScheduleDay => 'Өдөр';

  @override
  String get adminScheduleStart => 'Эхлэх';

  @override
  String get adminScheduleEnd => 'Дуусах';

  @override
  String get adminDayEveryday => 'Өдөр бүр';

  @override
  String get adminDayWeekday => 'Ажлын өдөр';

  @override
  String get adminDayWeekend => 'Амралтын өдөр';

  @override
  String get adminDaySunday => 'Ням';

  @override
  String get adminDayMonday => 'Даваа';

  @override
  String get adminDayTuesday => 'Мягмар';

  @override
  String get adminDayWednesday => 'Лхагва';

  @override
  String get adminDayThursday => 'Пүрэв';

  @override
  String get adminDayFriday => 'Баасан';

  @override
  String get adminDaySaturday => 'Бямба';

  @override
  String get adminAllowedTags => 'Зөвшөөрсөн шошго';

  @override
  String get adminAllowedTagsHint =>
      'Зөвхөн эдгээр шошготой контентыг харуулна. Бүгдийг зөвшөөрөхийн тулд хоосон орхино уу.';

  @override
  String get adminBlockedTags => 'Хориглосон шошго';

  @override
  String get adminBlockedTagsHint =>
      'Эдгээр шошготой контентыг энэ хэрэглэгчээс нууна.';

  @override
  String get adminAddTag => 'Шошго нэмэх';

  @override
  String get adminAuthProvider => 'Баталгаажуулалтын үйлчилгээ үзүүлэгч';

  @override
  String get adminPasswordResetProvider => 'Нууц үг сэргээх үйлчилгээ үзүүлэгч';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Түгжихээс өмнөх амжилтгүй нэвтрэлтийн дээд хязгаар';

  @override
  String get adminLoginAttemptsHint =>
      'Үндсэн утгад 0, түгжээг унтраахад -1 гэж тохируулна уу.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay хандалт';

  @override
  String get adminSyncPlayCreateAndJoin => 'Бүлэг үүсгэх, нэгдэхийг зөвшөөрөх';

  @override
  String get adminSyncPlayJoin => 'Бүлэгт нэгдэхийг зөвшөөрөх';

  @override
  String get adminSyncPlayNone => 'Хандалтгүй';

  @override
  String get adminContentDeletionFolders => 'Контент устгахыг эндээс зөвшөөрөх';

  @override
  String get adminResetPasswordWarning =>
      'Энэ нь нууц үгийг устгах болно. Хэрэглэгч нууц үггүйгээр нэвтрэх боломжтой болно.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер HTTP буцаасан $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Та $name-г устгахдаа итгэлтэй байна уу?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" хэрэглэгчийг устгасан';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Хэрэглэгчийг устгаж чадсангүй: $error';
  }

  @override
  String get adminCreateApiKey => 'API түлхүүр үүсгэх';

  @override
  String get adminAppName => 'Апп нэр';

  @override
  String get adminApiKeyCreated => 'API түлхүүр үүсгэсэн';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Түлхүүрийг амжилттай үүсгэсэн. Сервер жетоныг буцааж өгөөгүй. Серверийн API түлхүүрүүдийг шалгана уу.';

  @override
  String get adminKeyCopied => 'Түлхүүрийг санах ой руу хуулсан';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Түлхүүрийг үүсгэж чадсангүй: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Серверийн хариуд түлхүүрийн токен дутуу байна';

  @override
  String get adminRevokeApiKey => 'API түлхүүрийг хүчингүй болгох';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name-н түлхүүрийг хүчингүй болгох уу?';
  }

  @override
  String get adminApiKeyRevoked => 'API түлхүүрийг хүчингүй болгосон';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Түлхүүрийг хүчингүй болгож чадсангүй: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API түлхүүрүүдийг ачаалж чадсангүй';

  @override
  String get adminApiKeysTitle => 'API түлхүүрүүд';

  @override
  String get adminCreateKey => 'Түлхүүр үүсгэх';

  @override
  String get adminNoApiKeys => 'API түлхүүр олдсонгүй';

  @override
  String get adminUnknownApp => 'Үл мэдэгдэх програм';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nҮүсгэсэн: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Нөөцлөлт үүсгэх';

  @override
  String get adminBackupDatabase => 'Өгөгдлийн сан';

  @override
  String get adminBackupDatabaseAlways => 'Үргэлж багтана';

  @override
  String get adminBackupMetadata => 'Мета өгөгдөл';

  @override
  String get adminBackupSubtitles => 'Хадмал';

  @override
  String get adminBackupTrickplay => 'Trickplay зураг';

  @override
  String get adminCreatingBackup => 'Нөөцлөлт үүсгэж байна...';

  @override
  String get adminBackupCreated => 'Нөөцлөлтийг амжилттай үүсгэсэн';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Нөөцлөлтийг үүсгэж чадсангүй: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Серверийн хариуд нөөц зам байхгүй байна';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Манифестыг ачаалж чадсангүй: $error';
  }

  @override
  String get adminConfirmRestore => 'Сэргээхийг баталгаажуулна уу';

  @override
  String get adminRestoringBackup => 'Нөөцлөлтийг сэргээж байна...';

  @override
  String adminRestoreFailed(String error) {
    return 'Нөөцлөлтийг сэргээж чадсангүй: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Нөөцлөлтийг ачаалж чадсангүй';

  @override
  String get adminCreateBackup => 'Нөөцлөлт үүсгэх';

  @override
  String get adminNoBackups => 'Нөөц олдсонгүй';

  @override
  String get adminViewDetails => 'Дэлгэрэнгүйг харах';

  @override
  String get restore => 'Сэргээх';

  @override
  String get adminLogsLoadFailed => 'Серверийн бүртгэлийг ачаалж чадсангүй';

  @override
  String get adminNoLogFiles => 'Лог файл олдсонгүй';

  @override
  String get adminLogCopied => 'Бүртгэлийг санах ой руу хуулсан';

  @override
  String get adminSaveLogFile => 'Лог файлыг хадгалах';

  @override
  String adminSavedTo(String path) {
    return '$path-д хадгалсан';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Файлыг хадгалж чадсангүй: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName-г ачаалж чадсангүй';
  }

  @override
  String get adminSearchInLog => 'Бүртгэлээс хайх';

  @override
  String get adminNoMatchingLines => 'Тохирох шугам байхгүй';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Даалгавруудыг ачаалж чадсангүй: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Төлөвлөсөн ажил олдсонгүй';

  @override
  String get adminNoTasksMatchFilter =>
      'Одоогийн шүүлтүүртэй тохирох ажил алга';

  @override
  String adminTaskStartFailed(String error) {
    return 'Ажлыг эхлүүлж чадсангүй: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Даалгаврыг зогсоож чадсангүй: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Даалгаврыг ачаалж чадсангүй: $error';
  }

  @override
  String get adminRunNow => 'Одоо ажиллуул';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Өдөөгчийг устгаж чадсангүй: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Триггер нэмж чадсангүй: $error';
  }

  @override
  String get adminLastExecution => 'Сүүлийн гүйцэтгэл';

  @override
  String get adminTriggers => 'Өдөөгч';

  @override
  String get adminAddTrigger => 'Trigger нэмнэ үү';

  @override
  String get adminNoTriggers => 'Ямар ч триггер тохируулаагүй байна';

  @override
  String get adminTriggerType => 'Триггерийн төрөл';

  @override
  String get adminNoLimit => 'Хязгааргүй';

  @override
  String adminHours(String hours) {
    return '$hours цаг(ууд)';
  }

  @override
  String get adminDayOfWeek => 'Долоо хоногийн өдөр';

  @override
  String get adminSearchPlugins => 'Plugins хайх...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Залгаасыг асааж чадсангүй: $error';
  }

  @override
  String get adminUninstallPlugin => 'Plugin-ийг устгана уу';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Та \"$name\"-г устгахдаа итгэлтэй байна уу?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Залгаасыг устгаж чадсангүй: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Багцыг суулгаж чадсангүй: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Шинэчлэлтийг суулгаж чадсангүй: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Нэмэлтүүдийг ачаалж чадсангүй: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Таны хайлтад тохирох нэмэлт өргөтгөл байхгүй байна';

  @override
  String get adminNoPluginsInstalled => 'Ямар ч залгаас суулгаагүй байна';

  @override
  String adminInstallUpdate(String version) {
    return 'Шинэчлэлтийг суулгах (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Каталогийг ачаалж чадсангүй: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Таны хайлтад тохирох багц алга';

  @override
  String get adminNoPackagesAvailable => 'Багц байхгүй';

  @override
  String get adminExperimentalIntegration => 'Туршилтын интеграци';

  @override
  String get adminExperimentalWarning =>
      'Plugin тохиргоог нэгтгэх нь туршилтын хэвээр байна. Зарим тохиргооны хуудсууд зөв харагдахгүй байж магадгүй.';

  @override
  String get continueAction => 'Үргэлжлүүлэх';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Серверийг дахин эхлүүлсний дараа \"$name\" устгагдах болно';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Устгаж чадсангүй: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\"-г v$version руу шинэчилж байна...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Залгаасыг ачаалж чадсангүй: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin олдсонгүй';

  @override
  String adminPluginVersion(String version) {
    return 'Хувилбар $version';
  }

  @override
  String get adminEnablePlugin => 'Plugin-г идэвхжүүлнэ үү';

  @override
  String get adminPluginSettingsPage => 'Plugin тохиргооны хуудас';

  @override
  String get adminRevisionHistory => 'Хяналтын түүх';

  @override
  String get adminNoChangelog => 'Өөрчлөлтийн бүртгэл байхгүй байна.';

  @override
  String get adminRemoveRepository => 'Repository устгах';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Та \"$name\"-г устгахдаа итгэлтэй байна уу?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Хадгалах газрыг хадгалж чадсангүй: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Хадгалах газрыг ачаалж чадсангүй: $error';
  }

  @override
  String get adminRepositoryNameHint => 'жишээ нь Jellyfin Тогтвортой';

  @override
  String get adminRepositoryUrl => 'Хадгалах URL';

  @override
  String get adminAddEntry => 'Оруулга нэмэх';

  @override
  String get adminInvalidUrl => 'Хүчингүй URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Plugin тохиргоог ачаалах боломжгүй: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri-г нээж чадсангүй';
  }

  @override
  String get adminOpenInBrowser => 'Хөтөч дээр нээх';

  @override
  String get adminOpenExternally => 'Гаднаас нээх';

  @override
  String get adminGeneralSettings => 'Ерөнхий тохиргоо';

  @override
  String get adminServerName => 'Серверийн нэр';

  @override
  String get adminPreferredMetadataCountry => 'Сонгосон мета өгөгдлийн улс';

  @override
  String get adminCachePath => 'Кэш зам';

  @override
  String get adminMetadataPath => 'Мета өгөгдлийн зам';

  @override
  String get adminLibraryScanConcurrency => 'Номын санг скан хийх зэрэг';

  @override
  String get adminParallelImageEncodingLimit => 'Зэрэгцээ зураг кодлох хязгаар';

  @override
  String get adminSlowResponseThreshold => 'Удаан хариу өгөх босго (мс)';

  @override
  String get adminBrandingLoadFailed => 'Брэндийн тохиргоог ачаалж чадсангүй';

  @override
  String get adminLoginDisclaimer => 'Нэвтрэхээс татгалзах мэдэгдэл';

  @override
  String get adminLoginDisclaimerHint => 'Нэвтрэх маягтын доор HTML харагдана';

  @override
  String get adminCustomCss => 'Захиалгат CSS';

  @override
  String get adminCustomCssHint => 'Вэб интерфэйс дээр тусгай CSS ашигласан';

  @override
  String get adminEnableSplashScreen => 'Нээлтийн дэлгэцийг идэвхжүүлэх';

  @override
  String get adminStreamingLoadFailed =>
      'Дамжуулалтын тохиргоог ачаалж чадсангүй';

  @override
  String get adminStreamingDescription =>
      'Алсын холболтод дэлхийн урсгалын битийн хурдны хязгаарыг тохируулна уу.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Алсын хэрэглэгчийн битийн хурдны хязгаар (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Хоосон эсвэл хязгааргүй бол 0 үлдээгээрэй';

  @override
  String get adminPlaybackLoadFailed => 'Тоглуулах тохиргоог ачаалж чадсангүй';

  @override
  String get adminHardwareAcceleration => 'Техник хангамжийн хурдатгал';

  @override
  String get adminVaapiDevice => 'VA-API төхөөрөмж';

  @override
  String get adminEnableHardwareEncoding =>
      'Техник хангамжийн кодчилолыг идэвхжүүлнэ үү';

  @override
  String get adminEnableHardwareDecoding =>
      'Техник хангамжийн код тайлахыг идэвхжүүлэх:';

  @override
  String get adminEncodingThreads => 'Сэдвүүдийг кодлох';

  @override
  String get adminAutomatic => '0 = автомат';

  @override
  String get adminTranscodingTempPath => 'Түр зуурын замыг хөрвүүлэх';

  @override
  String get adminEnableFallbackFont => 'Нөөц фонтыг идэвхжүүлэх';

  @override
  String get adminFallbackFontPath => 'Буцах үсгийн зам';

  @override
  String get adminAllowSegmentDeletion => 'Сегмент устгахыг зөвшөөрөх';

  @override
  String get adminSegmentKeepSeconds => 'Сегмент хадгалах (секунд)';

  @override
  String get adminThrottleBuffering => 'Тохируулагч буфер';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay тохиргоог ачаалж чадсангүй';

  @override
  String get adminEnableHardwareAcceleration =>
      'Техник хангамжийн хурдатгалыг идэвхжүүлэх';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Зөвхөн түлхүүрийн хүрээг задлахыг идэвхжүүлнэ';

  @override
  String get adminKeyFrameSubtitle => 'Илүү хурдан боловч нарийвчлал багатай';

  @override
  String get adminScanBehavior => 'Зан төлөвийг сканнердах';

  @override
  String get adminProcessPriority => 'Процессын тэргүүлэх чиглэл';

  @override
  String get adminImageSettings => 'Зургийн тохиргоо';

  @override
  String get adminIntervalMs => 'Интервал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Хүрээг хэр олон удаа авах вэ';

  @override
  String get adminWidthResolutions => 'Өргөн нарийвчлалууд';

  @override
  String get adminTileWidth => 'Хавтангийн өргөн';

  @override
  String get adminTileHeight => 'Хавтангийн өндөр';

  @override
  String get adminQualitySubtitle => 'Доод утга = илүү чанартай, том файлууд';

  @override
  String get adminProcessThreads => 'Урсгалуудыг боловсруулах';

  @override
  String get adminResumeLoadFailed => 'Үргэлжлүүлэх тохиргоог ачаалж чадсангүй';

  @override
  String get adminResumeDescription =>
      'Хэзээ контентыг хэсэгчлэн тоглуулсан эсвэл бүрэн тоглуулсан гэж тэмдэглэхийг тохируулна уу.';

  @override
  String get adminMinResumePercentage => 'Анкетийн хамгийн бага хувь';

  @override
  String get adminMinResumeSubtitle =>
      'Явцыг хадгалахын тулд контентыг энэ хувиас хэтрүүлсэн байх ёстой';

  @override
  String get adminMaxResumePercentage => 'Анкетын хамгийн их хувь';

  @override
  String get adminMaxResumeSubtitle =>
      'Энэ хувийн дараа контент бүрэн тоглосон гэж үзнэ';

  @override
  String get adminMinResumeDuration =>
      'Үргэлжлүүлэх хамгийн бага хугацаа (секунд)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Үүнээс богино зүйлсийг үргэлжлүүлэх боломжгүй';

  @override
  String get adminMinAudiobookResume =>
      'Аудио номыг үргэлжлүүлэх хамгийн бага хувь';

  @override
  String get adminMaxAudiobookResume =>
      'Аудио номын үргэлжлүүлэлтийн дээд хувь';

  @override
  String get adminNetworkingLoadFailed =>
      'Сүлжээний тохиргоог ачаалж чадсангүй';

  @override
  String get adminNetworkingWarning =>
      'Сүлжээний тохиргоонд өөрчлөлт оруулахад серверийг дахин эхлүүлэх шаардлагатай байж магадгүй.';

  @override
  String get adminEnableRemoteAccess => 'Алсын хандалтыг идэвхжүүлэх';

  @override
  String get ports => 'Портууд';

  @override
  String get adminHttpPort => 'HTTP порт';

  @override
  String get adminHttpsPort => 'HTTPS порт';

  @override
  String get adminPublicHttpsPort => 'Нийтийн HTTPS порт';

  @override
  String get adminBaseUrl => 'Үндсэн URL';

  @override
  String get adminBaseUrlHint => 'жишээ нь /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS-г идэвхжүүлнэ үү';

  @override
  String get adminLocalNetwork => 'Орон нутгийн сүлжээ';

  @override
  String get adminLocalNetworkAddresses => 'Дотоод сүлжээний хаягууд';

  @override
  String get adminKnownProxies => 'Мэдэгдэж буй прокси';

  @override
  String get adminRemoteIpFilter => 'Алсын IP шүүлтүүр';

  @override
  String get adminRemoteIpFilterEntries => 'Алсын IP шүүлтүүр';

  @override
  String get adminCertificatePath => 'Гэрчилгээний зам';

  @override
  String get whitelist => 'Цагаан жагсаалт';

  @override
  String get blacklist => 'Хар жагсаалт';

  @override
  String get notSet => 'Тохируулаагүй';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Мета өгөгдлийг ачаалж чадсангүй: $error';
  }

  @override
  String get adminRefreshMetadata => 'Мета өгөгдлийг сэргээх';

  @override
  String get recursive => 'Рекурсив';

  @override
  String get adminReplaceAllMetadata => 'Бүх мета өгөгдлийг солих';

  @override
  String get adminMetadataRefreshRequested =>
      'Мета өгөгдлийг шинэчлэх хүсэлт тавьсан';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Мета өгөгдлийг сэргээж чадсангүй: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Алсын тохирох зүйл олдсонгүй';

  @override
  String get adminRemoteResults => 'Алсын үр дүн';

  @override
  String get adminRemoteMetadataApplied => 'Алсын мета өгөгдлийг ашигласан';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Алсын хайлт амжилтгүй болсон: $error';
  }

  @override
  String get adminUpdateContentType => 'Агуулгын төрлийг шинэчлэх';

  @override
  String get adminContentType => 'Агуулгын төрөл';

  @override
  String get adminContentTypeUpdated => 'Агуулгын төрлийг шинэчилсэн';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Агуулгын төрлийг шинэчилж чадсангүй: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Мета өгөгдөл засварлагчийг ачаалж чадсангүй';

  @override
  String get adminNoPeopleEntries => 'Хүн оруулахгүй';

  @override
  String get adminNoExternalIds => 'Гадаад ID байхгүй';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType зураг шинэчлэгдсэн';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Зургийг татаж авч чадсангүй: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Дэмжигдээгүй зургийн формат';

  @override
  String get adminImageReadFailed => 'Сонгосон зургийг уншиж чадсангүй';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType зураг байршуулсан';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Зургийг байршуулж чадсангүй: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType зургийг устгана уу';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType зургийг устгасан';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Зургийг устгаж чадсангүй: $error';
  }

  @override
  String get adminAllProviders => 'Бүх үйлчилгээ үзүүлэгчид';

  @override
  String get adminNoRemoteImages => 'Алсын зураг олдсонгүй';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Таалагч илрүүлж чадсангүй: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U тюнер';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл эсвэл URL';

  @override
  String get adminTunerIpAddress => 'Тюнерийн IP хаяг';

  @override
  String get adminTunerFriendlyName => 'Ойлгомжтой нэр';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Зэрэг холболтын хязгаар';

  @override
  String get adminTunerCountHelp =>
      'Тюнерийн зэрэг зөвшөөрөх урсгалын дээд тоо. Хязгааргүй бол 0 гэж тохируулна уу.';

  @override
  String get adminTunerFallbackBitrate => 'Нөөц дамжуулалтын дээд битрэйт';

  @override
  String get adminTunerImportFavoritesOnly => 'Зөвхөн дуртай сувгийг импортлох';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Техник хангамжийн хөрвүүлэлтийг зөвшөөрөх';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 хөрвүүлэлтийн савыг зөвшөөрөх';

  @override
  String get adminTunerAllowStreamSharing => 'Урсгал хуваалцахыг зөвшөөрөх';

  @override
  String get adminTunerEnableStreamLooping => 'Урсгалыг давтахыг идэвхжүүлэх';

  @override
  String get adminTunerIgnoreDts => 'DTS-ийг үл хэрэгсэх';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Оролтыг үндсэн кадрын давтамжаар унших';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл эсвэл URL';

  @override
  String get adminXmltvMoviePrefix => 'Киноны угтвар';

  @override
  String get adminXmltvMovieCategories => 'Киноны ангилал';

  @override
  String get adminXmltvCategoriesHelp =>
      'Олон ангиллыг босоо зураасаар тусгаарлана уу.';

  @override
  String get adminXmltvKidsCategories => 'Хүүхдийн ангилал';

  @override
  String get adminXmltvNewsCategories => 'Мэдээний ангилал';

  @override
  String get adminXmltvSportsCategories => 'Спортын ангилал';

  @override
  String get adminSdUsername => 'Хэрэглэгчийн нэр';

  @override
  String get adminSdPassword => 'Нууц үг';

  @override
  String get adminSdCountry => 'Улс';

  @override
  String get adminSdCountrySelect => 'Улс сонгоно уу';

  @override
  String get adminSdPostalCode => 'Шуудангийн код';

  @override
  String get adminEnableAllTuners => 'Бүх тюнерийг идэвхжүүлэх';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Тюнер устгаж чадсангүй: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Үйлчилгээ үзүүлэгчийг устгаж чадсангүй: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Цуврал бичлэг хийх зам';

  @override
  String get adminMovieRecordingPath => 'Кино бичлэгийн зам';

  @override
  String get adminGuideDaysAuto => 'Автомат';

  @override
  String get adminRecordingPostProcessor =>
      'Дараах боловсруулалтын програмын зам';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Дараах боловсруулагчийн аргумент';

  @override
  String get adminSaveRecordingNfo => 'Бичлэгийн NFO мета өгөгдлийг хадгалах';

  @override
  String get adminSaveRecordingImages => 'Бичлэгийн зургийг хадгалах';

  @override
  String get adminLiveTvSectionPaths => 'Бичлэгийн замууд';

  @override
  String get adminLiveTvSectionPostProcessing => 'Дараах боловсруулалт';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Тохиргоог хадгалж чадсангүй: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Шууд ТВ-ийн удирдлагыг ачаалж чадсангүй';

  @override
  String get adminTunerDevices => 'Тохируулагч төхөөрөмж';

  @override
  String get adminNoTunerHosts => 'Тохируулсан тааруулагч хост байхгүй байна';

  @override
  String get adminGuideProviders => 'Хөтөч үйлчилгээ үзүүлэгчид';

  @override
  String get adminGuideRefreshStarted =>
      'Хөтөлбөрийн өгөгдлийн шинэчлэл эхэллээ';

  @override
  String get adminGuideRefreshUnavailable =>
      'Энэ сервер дээр хөтөлбөр шинэчлэх ажил боломжгүй байна.';

  @override
  String get adminNoListingProviders =>
      'Жагсаалтын үйлчилгээ үзүүлэгчийг тохируулаагүй байна';

  @override
  String get adminSettingsSaved => 'Тохиргоог хадгалсан';

  @override
  String get adminBackupsNotAvailable =>
      'Энэ серверийн бүтэц дээр нөөцлөлт хийх боломжгүй.';

  @override
  String get adminRestoreWarning1 =>
      'Сэргээх нь одоогийн БҮХ серверийн өгөгдлийг нөөц мэдээллээр солих болно.';

  @override
  String get adminRestoreWarning2 =>
      'Одоогийн серверийн тохиргоо, хэрэглэгчид болон номын сангийн өгөгдлийг дарж бичих болно.';

  @override
  String get adminRestoreWarning3 =>
      'Сэргээлтийн дараа сервер дахин асах болно.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name нөөцийг одоо сэргээх үү?';
  }

  @override
  String get adminBackupsTitle => 'Нөөцлөлт';

  @override
  String get adminUnknownDate => 'Тодорхойгүй огноо';

  @override
  String get adminUnnamedBackup => 'Нэргүй нөөцлөлт';

  @override
  String get adminApply => 'Хэрэглэх';

  @override
  String get adminLogsTitle => 'Серверийн бүртгэл';

  @override
  String get adminLogsNewestFirst => 'Хамгийн шинэ Эхний';

  @override
  String get adminLogsOldestFirst => 'Хамгийн эртний Эхний';

  @override
  String get adminLogsJustNow => 'Яг одоо';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes м өмнө';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours цагийн өмнө';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d өмнө';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName-г ачаалж чадсангүй';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count таарч байна';
  }

  @override
  String get adminLogViewerNoMatches => 'Тохирох шугам байхгүй';

  @override
  String get adminMetadataEditorTitle => 'Мета өгөгдөл засварлагч';

  @override
  String get adminMetadataIdentify => 'Таних';

  @override
  String get adminMetadataType => 'Төрөл';

  @override
  String get adminMetadataDetails => 'Дэлгэрэнгүй мэдээлэл';

  @override
  String get adminMetadataExternalIds => 'Гадаад ID';

  @override
  String get adminMetadataImages => 'Зураг';

  @override
  String get adminMetadataFieldTitle => 'Гарчиг';

  @override
  String get adminMetadataFieldSortTitle => 'Гарчиг эрэмбэлэх';

  @override
  String get adminMetadataFieldOriginalTitle => 'Жинхэнэ гарчиг';

  @override
  String get adminMetadataFieldPremiereDate => 'Нээлтийн огноо (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Дуусах огноо (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Үйлдвэрлэсэн жил';

  @override
  String get adminMetadataFieldOfficialRating => 'Албан ёсны үнэлгээ';

  @override
  String get adminMetadataFieldCommunityRating => 'Олон нийтийн үнэлгээ';

  @override
  String get adminMetadataFieldCriticRating => 'Шүүмжлэгчийн үнэлгээ';

  @override
  String get adminMetadataFieldCustomRating => 'Тусгай үнэлгээ';

  @override
  String get adminMetadataFieldTagline => 'Шилдэг үг';

  @override
  String get adminMetadataFieldOverview => 'Тойм';

  @override
  String get adminMetadataFieldDisplayOrder => 'Харуулах дараалал';

  @override
  String get adminMetadataDisplayOrderAired => 'Цацагдсан';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Анх цацагдсан огноо';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Үнэмлэхүй';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Дижитал';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Үйл явдлын шугам';

  @override
  String get adminMetadataDisplayOrderProduction => 'Үйлдвэрлэлийн';

  @override
  String get adminMetadataDisplayOrderTv => 'ТВ';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Өөр хувилбар';

  @override
  String get adminMetadataDisplayOrderRegional => 'Бүс нутгийн';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Өөр DVD хувилбар';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Өөрчилсөн огноо';

  @override
  String get adminMetadataDisplayOrderSortName => 'Эрэмбэлэх нэр';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Гарсан огноо';

  @override
  String get adminMetadataSettings => 'Мета өгөгдлийн тохиргоо';

  @override
  String get adminMetadataDownloadLanguage => 'Татаж авах давуу хэл';

  @override
  String get adminMetadataCountryRegion => 'Улс/Бүс нутаг';

  @override
  String get adminMetadataInheritHelp =>
      'Эх зүйл эсвэл серверийн анхдагч тохиргоог өвлөн авах бол үүнийг «Анхдагч» дээр үлдээнэ үү.';

  @override
  String get adminMetadataField3DFormat => '3D формат';

  @override
  String get adminMetadataPersonKindActor => 'Жүжигчин';

  @override
  String get adminMetadataPersonKindDirector => 'Найруулагч';

  @override
  String get adminMetadataPersonKindComposer => 'Хөгжмийн зохиолч';

  @override
  String get adminMetadataPersonKindWriter => 'Зохиолч';

  @override
  String get adminMetadataPersonKindGuestStar => 'Зочин жүжигчин';

  @override
  String get adminMetadataPersonKindProducer => 'Продюсер';

  @override
  String get adminMetadataPersonKindConductor => 'Удирдаач';

  @override
  String get adminMetadataPersonKindLyricist => 'Дууны үг зохиогч';

  @override
  String get adminMetadataPersonKindArranger => 'Хөгжмийн найруулагч';

  @override
  String get adminMetadataPersonKindEngineer => 'Инженер';

  @override
  String get adminMetadataPersonKindMixer => 'Микс найруулагч';

  @override
  String get adminMetadataPersonKindRemixer => 'Ремиксер';

  @override
  String get adminMetadataPersonKindCreator => 'Бүтээгч';

  @override
  String get adminMetadataPersonKindArtist => 'Уран бүтээлч';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Цомгийн уран бүтээлч';

  @override
  String get adminMetadataPersonKindAuthor => 'Зохиогч';

  @override
  String get adminMetadataPersonKindIllustrator => 'Зураг чимэглэгч';

  @override
  String get adminMetadataPersonKindPenciller => 'Харандаа зураач';

  @override
  String get adminMetadataPersonKindInker => 'Хүрээ зураач';

  @override
  String get adminMetadataPersonKindColorist => 'Өнгө зураач';

  @override
  String get adminMetadataPersonKindLetterer => 'Бичвэр зураач';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Хавтасны зураач';

  @override
  String get adminMetadataPersonKindEditor => 'Редактор';

  @override
  String get adminMetadataPersonKindTranslator => 'Орчуулагч';

  @override
  String get adminMetadataPersonKindNarrator => 'Өгүүлэгч';

  @override
  String get adminMetadataAirDays => 'Гарах өдрүүд';

  @override
  String get adminMetadataLockItem =>
      'Цаашид мета өгөгдөл өөрчлөгдөхөөс сэргийлж энэ зүйлийг түгжих';

  @override
  String get adminMetadataEnabledFields => 'Идэвхжүүлсэн талбарууд';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Талбарыг түгжиж өгөгдлийг нь өөрчлөгдөхөөс сэргийлэхийн тулд сонголтыг нь арилгана уу.';

  @override
  String get adminMetadataLockFieldName => 'Нэр';

  @override
  String get adminMetadataLockFieldOverview => 'Тойм';

  @override
  String get adminMetadataLockFieldGenres => 'Төрөл';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Насны ангилал';

  @override
  String get adminMetadataLockFieldCast => 'Хүмүүс';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Бүтээсэн газрууд';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Төрсөн газар';

  @override
  String get adminMetadataLockFieldRuntime => 'Ажиллах цаг';

  @override
  String get adminMetadataLockFieldStudios => 'Студиуд';

  @override
  String get adminMetadataLockFieldTags => 'Шошго';

  @override
  String get adminMetadataGenres => 'Төрөл';

  @override
  String get adminMetadataTags => 'Шошго';

  @override
  String get adminMetadataStudios => 'Студиуд';

  @override
  String get adminMetadataPeople => 'Хүмүүс';

  @override
  String get adminMetadataAddGenre => 'Төрөл нэмэх';

  @override
  String get adminMetadataAddTag => 'Шошго нэмэх';

  @override
  String get adminMetadataAddStudio => 'Студи нэмэх';

  @override
  String get adminMetadataAddPerson => 'Хүн нэмэх';

  @override
  String get adminMetadataEditPerson => 'Хүн засах';

  @override
  String get adminMetadataRole => 'Үүрэг';

  @override
  String get adminMetadataImagePrimary => 'Үндсэн';

  @override
  String get adminMetadataImageBackdrop => 'Арын дэвсгэр';

  @override
  String get adminMetadataImageLogo => 'Лого';

  @override
  String get adminMetadataImageBanner => 'Баннер';

  @override
  String get adminMetadataImageThumb => 'Эрхий хуруу';

  @override
  String get adminMetadataProvider => 'Үйлчилгээ үзүүлэгч';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType зураг шинэчлэгдсэн';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType зураг байршуулсан';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType зургийг устгасан';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Зургийг татаж авч чадсангүй: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'Сонгосон зургийг уншиж чадсангүй';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Зургийг байршуулж чадсангүй: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType зургийг устгана уу';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Энэ нь тухайн зүйлээс одоогийн зургийг устгана.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Зургийг устгаж чадсангүй: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType зургийг сонгоно уу';
  }

  @override
  String get adminMetadataUpload => 'Байршуулах';

  @override
  String get adminMetadataUpdate => 'Шинэчлэх';

  @override
  String get adminMetadataRemoteImage => 'Алсын зураг';

  @override
  String get adminPluginsInstalled => 'Суулгасан';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Идэвхтэй';

  @override
  String get adminPluginsRestart => 'Дахин эхлүүлэх';

  @override
  String get adminPluginsRestartRequired => 'Дахин эхлүүлэх шаардлагатай';

  @override
  String get adminPluginsNoSearchResults =>
      'Таны хайлтад тохирох нэмэлт өргөтгөл байхгүй байна';

  @override
  String get adminPluginsNoneInstalled => 'Ямар ч залгаас суулгаагүй байна';

  @override
  String get adminPluginsNoneActive => 'Идэвхтэй плагин байхгүй';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Сервер дахин эхлүүлэх шаардлагатай плагин байхгүй';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Шинэчлэлт боломжтой: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Шинэчлэлт боломжтой';

  @override
  String get adminPluginsPendingRemoval =>
      'Дахин эхлүүлсний дараа устгахыг хүлээж байна';

  @override
  String get adminPluginsChangesPending =>
      'Дахин эхлүүлэх хүлээгдэж буй өөрчлөлтүүд';

  @override
  String get adminPluginsEnable => 'Идэвхжүүлэх';

  @override
  String get adminPluginsDisable => 'Идэвхгүй болгох';

  @override
  String get adminPluginsInstallUpdate => 'Шинэчлэлтийг суулгана уу';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Шинэчлэлтийг суулгах (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Таны хайлтад тохирох багц алга';

  @override
  String get adminPluginsCatalogEmpty => 'Багц байхгүй';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\"-г суулгаж байна...';
  }

  @override
  String get adminPluginDetailExperimental => 'Туршилтын интеграци';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Plugin тохиргоог нэгтгэх нь туршилтын хэвээр байна. Зарим талбар эсвэл бүдүүвч хараахан зөв харагдахгүй байж магадгүй.';

  @override
  String get adminPluginDetailToggle404 =>
      'Залгаасыг асааж чадсангүй. Сервер энэ залгаасын хувилбарыг олж чадсангүй. Залгаасуудыг сэргээж үзээд дахин оролдоно уу.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Залгаасыг асааж чадсангүй. Дэлгэрэнгүй мэдээллийг серверийн бүртгэлээс шалгана уу.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Тохиргоо';
  }

  @override
  String get adminPluginDetailDetails => 'Дэлгэрэнгүй мэдээлэл';

  @override
  String get adminPluginDetailDeveloper => 'Хөгжүүлэгч';

  @override
  String get adminPluginDetailRepository => 'Хадгалах газар';

  @override
  String get adminPluginDetailBundled => 'Багцалсан';

  @override
  String get adminPluginDetailEnablePlugin => 'Plugin-г идэвхжүүлнэ үү';

  @override
  String get adminPluginDetailRestartRequired =>
      'Өөрчлөлтүүд хүчин төгөлдөр болохын тулд серверийг дахин эхлүүлэх шаардлагатай.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Серверийг дахин эхлүүлсний дараа энэ залгаасыг устгах болно.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Энэ залгаас буруу ажилласан бөгөөд зөв ажиллахгүй байж магадгүй.';

  @override
  String get adminPluginDetailNotSupported =>
      'Энэ залгаасыг одоогийн серверийн хувилбар дэмждэггүй.';

  @override
  String get adminPluginDetailSuperseded =>
      'Энэ залгаасыг шинэ хувилбараар сольсон.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Хадгалах газрыг ачаалж чадсангүй: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Repository устгах';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Та \"$name\"-г устгахдаа итгэлтэй байна уу?';
  }

  @override
  String get adminReposRemove => 'Хасах';

  @override
  String adminReposSaveFailed(String error) {
    return 'Хадгалах газрыг хадгалж чадсангүй: $error';
  }

  @override
  String get adminReposEmpty => 'Ямар ч хадгалах газар тохируулаагүй байна';

  @override
  String get adminReposEmptySubtitle =>
      'Боломжтой залгаасуудыг үзэхийн тулд репозитор нэмнэ үү';

  @override
  String get adminReposUnnamed => '(нэргүй)';

  @override
  String get adminReposEditTitle => 'Хадгалах газрыг засах';

  @override
  String get adminReposAddTitle => 'Хадгалах газар нэмэх';

  @override
  String get adminReposUrl => 'Хадгалах URL';

  @override
  String get adminReposNameHint => 'жишээ нь Jellyfin Тогтвортой';

  @override
  String get adminPluginSettingsInvalidUrl => 'Хүчингүй URL';

  @override
  String get adminGeneralSettingsTitle => 'Ерөнхий тохиргоо';

  @override
  String get adminGeneralMetadataLanguage => 'Сонгосон мета өгөгдлийн хэл';

  @override
  String get adminGeneralMetadataLanguageHint => 'жишээ нь en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Сонгосон мета өгөгдлийн улс';

  @override
  String get adminGeneralMetadataCountryHint => 'жишээ нь АНУ, DE, ФР';

  @override
  String get adminGeneralLibraryScanConcurrency => 'Номын санг скан хийх зэрэг';

  @override
  String get adminGeneralImageEncodingLimit => 'Зэрэгцээ зураг кодлох хязгаар';

  @override
  String get adminUnknownError => 'Үл мэдэгдэх алдаа';

  @override
  String get adminBrowse => 'Үзэх';

  @override
  String get adminCloseBrowser => 'Хөтөчийг хаах';

  @override
  String get adminNetworkingTitle => 'Сүлжээ';

  @override
  String get adminNetworkingRestartWarning =>
      'Сүлжээний тохиргоонд өөрчлөлт оруулахад серверийг дахин эхлүүлэх шаардлагатай байж магадгүй.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS-г идэвхжүүлнэ үү';

  @override
  String get adminNetworkingAddressHint => 'жишээ нь 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Мэдэгдэж буй прокси';

  @override
  String get adminNetworkingProxyHint => 'жишээ нь 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Цагаан жагсаалт';

  @override
  String get adminNetworkingBlacklist => 'Хар жагсаалт';

  @override
  String get adminNetworkingAddEntry => 'Оруулга нэмэх';

  @override
  String get adminBrandingTitle => 'Брэнд хийх';

  @override
  String get adminBrandingLoginDisclaimer => 'Нэвтрэхээс татгалзах мэдэгдэл';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'Нэвтрэх маягтын доор HTML харагдана';

  @override
  String get adminBrandingCustomCss => 'Захиалгат CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Вэб интерфэйс дээр тусгай CSS ашигласан';

  @override
  String get adminBrandingEnableSplash => 'Нээлтийн дэлгэцийг идэвхжүүлэх';

  @override
  String get adminBrandingSplashUpload => 'Зураг байршуулах';

  @override
  String get adminBrandingSplashUploaded => 'Эхлэлийн дэлгэцийг шинэчиллээ';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Эхлэлийн дэлгэцийг байршуулж чадсангүй';

  @override
  String get adminBrandingSplashDeleted => 'Эхлэлийн дэлгэцийг устгалаа';

  @override
  String get adminBrandingNoSplash => 'Захиалгат эхлэлийн дэлгэц байхгүй';

  @override
  String get adminPlaybackHwAccel => 'Техник хангамжийн хурдатгал';

  @override
  String get adminPlaybackHwAccelLabel => 'Техник хангамжийн хурдатгал';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Техник хангамжийн кодчилолыг идэвхжүүлнэ үү';

  @override
  String get adminPlaybackQsvDevice => 'QSV төхөөрөмж';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Сайжруулсан NVDEC задлагчийг идэвхжүүлэх';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Системийн уугуул техник задлагчийг эрхэмлэх';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-бит HEVC задлалт';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-бит VP9 задлалт';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-бит задлалт';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-бит задлалт';

  @override
  String get adminPlaybackHwEncodingSection => 'Техник кодчилол';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC кодчилолыг зөвшөөрөх';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 кодчилолыг зөвшөөрөх';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel-ийн бага чадлын H.264 кодлогчийг идэвхжүүлэх';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel-ийн бага чадлын HEVC кодлогчийг идэвхжүүлэх';

  @override
  String get adminPlaybackToneMapping => 'Тон зураглал';

  @override
  String get adminPlaybackEnableTonemapping => 'Тон зураглалыг идэвхжүүлэх';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP тон зураглалыг идэвхжүүлэх';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox тон зураглалыг идэвхжүүлэх';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Тон зураглалын алгоритм';

  @override
  String get adminPlaybackTonemappingMode => 'Тон зураглалын горим';

  @override
  String get adminPlaybackTonemappingRange => 'Тон зураглалын хүрээ';

  @override
  String get adminPlaybackTonemappingDesat => 'Тон зураглалын өнгө сулралт';

  @override
  String get adminPlaybackTonemappingPeak => 'Тон зураглалын оргил';

  @override
  String get adminPlaybackTonemappingParam => 'Тон зураглалын параметр';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP тон зураглалын гэрэлтэлт';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP тон зураглалын тодрол';

  @override
  String get adminPlaybackEncoderPreset => 'Кодлогчийн урьдчилсан тохиргоо';

  @override
  String get adminPlaybackH264Crf => 'H.264 кодчилолын CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) кодчилолын CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Деинтерлэйс арга';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Деинтерлэйс хийхэд кадрын давтамжийг хоёр дахин нэмэгдүүлэх';

  @override
  String get adminPlaybackAudioSection => 'Аудио';

  @override
  String get adminPlaybackEnableAudioVbr => 'Аудио VBR кодчилолыг идэвхжүүлэх';

  @override
  String get adminPlaybackDownmixBoost => 'Аудио буулгалтын өсгөлт';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Стерео буулгалтын алгоритм';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Муксинг дарааллын дээд хэмжээ';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодлох';

  @override
  String get adminPlaybackEncodingThreads => 'Сэдвүүдийг кодлох';

  @override
  String get adminPlaybackFallbackFont => 'Нөөц фонтыг идэвхжүүлэх';

  @override
  String get adminPlaybackFallbackFontPath => 'Буцах үсгийн зам';

  @override
  String get adminPlaybackStreaming => 'Дамжуулж байна';

  @override
  String get adminResumeVideo => 'Видео';

  @override
  String get adminResumeAudiobooks => 'Аудио номууд';

  @override
  String get adminStreamingBitrateLimit =>
      'Алсын хэрэглэгчийн битийн хурдны хязгаар (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Хоосон эсвэл хязгааргүй бол 0 үлдээгээрэй';

  @override
  String get adminTrickplayHwAccel =>
      'Техник хангамжийн хурдатгалыг идэвхжүүлэх';

  @override
  String get adminTrickplayHwEncoding =>
      'Техник хангамжийн кодчилолыг идэвхжүүлнэ үү';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Зөвхөн түлхүүрийн хүрээг задлахыг идэвхжүүлнэ';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Илүү хурдан боловч нарийвчлал багатай';

  @override
  String get adminTrickplayNonBlocking => 'Блоклохгүй';

  @override
  String get adminTrickplayBlocking => 'Блоклох';

  @override
  String get adminTrickplayPriorityHigh => 'Өндөр';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Хэвийн хэмжээнээс дээш';

  @override
  String get adminTrickplayPriorityNormal => 'Ердийн';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Хэвийн доор';

  @override
  String get adminTrickplayPriorityIdle => 'Сул зогсолт';

  @override
  String get adminTrickplayImageSettings => 'Зургийн тохиргоо';

  @override
  String get adminTrickplayInterval => 'Интервал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Хүрээг хэр олон удаа авах вэ';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Таслалаар тусгаарласан пикселийн өргөн (жишээ нь 320)';

  @override
  String get adminTrickplayQuality => 'Чанартай';

  @override
  String get adminTrickplayQScale => 'Чанарын хэмжүүр';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Доод утга = илүү чанартай, том файлууд';

  @override
  String get adminTrickplayJpegQuality => 'JPEG чанар';

  @override
  String get adminTrickplayProcessing => 'Боловсруулж байна';

  @override
  String get adminTasksEmpty => 'Төлөвлөсөн ажил олдсонгүй';

  @override
  String get adminTasksNoFilterMatch =>
      'Одоогийн шүүлтүүртэй тохирох ажил алга';

  @override
  String get adminTaskCancelling => 'Цуцалж байна...';

  @override
  String get adminTaskRunning => 'Гүйж байна...';

  @override
  String get adminTaskNeverRun => 'Хэзээ ч гүйхгүй';

  @override
  String get adminTaskStop => 'Зогсоох';

  @override
  String get adminRunningTasks => 'Ажиллаж буй ажлууд';

  @override
  String get adminTaskRun => 'Гүй';

  @override
  String get adminTaskDetailLastExecution => 'Сүүлийн гүйцэтгэл';

  @override
  String get adminTaskDetailStarted => 'Эхэлсэн';

  @override
  String get adminTaskDetailEnded => 'Дууслаа';

  @override
  String get adminTaskDetailDuration => 'Үргэлжлэх хугацаа';

  @override
  String get adminTaskDetailErrorLabel => 'Алдаа:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Өдөр бүр $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return '$day бүр $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Аппликешн эхлүүлэх үед';

  @override
  String get adminTaskTriggerTypeDaily => 'Өдөр бүр';

  @override
  String get adminTaskTriggerTypeWeekly => 'Долоо хоног бүр';

  @override
  String get adminTaskTriggerTypeInterval => 'Интервал дээр';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Цаг бүр';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цаг',
      one: '1 цаг',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Цаг хугацаа';

  @override
  String get adminActivityJustNow => 'Яг одоо';

  @override
  String get adminActivityLastHour => 'Сүүлийн цаг';

  @override
  String get adminActivityToday => 'Өнөөдөр';

  @override
  String get adminActivityYesterday => 'Өчигдөр';

  @override
  String get adminActivityOlder => 'Хуучин';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d өмнө';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours цагийн өмнө';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes м өмнө';
  }

  @override
  String get adminActivityNow => 'одоо';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesм';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursц';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysө';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Гүйлгэх урьдчилсан харагдацын зурагт зориулсан Trickplay зураг үүсгэлтийг тохируулна.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Нийтийн HTTPS порт';

  @override
  String get adminNetworkingBaseUrl => 'Үндсэн URL';

  @override
  String get adminNetworkingBaseUrlHint => 'жишээ нь /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Нийтийн HTTP порт';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS шаардах';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Алсын бүх хүсэлтийг HTTPS руу чиглүүлнэ. Серверт хүчинтэй гэрчилгээ байхгүй бол нөлөөгүй.';

  @override
  String get adminNetworkingCertPassword => 'Гэрчилгээний нууц үг';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4-ийг идэвхжүүлэх';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6-г идэвхжүүлэх';

  @override
  String get adminNetworkingLocalSubnets => 'LAN сүлжээ';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Алсын IP шүүлтүүр';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API төхөөрөмж';

  @override
  String get adminPlaybackAutomatic => '0 = автомат';

  @override
  String get adminPlaybackTranscodeTempPath => 'Түр зуурын замыг хөрвүүлэх';

  @override
  String get adminPlaybackSegmentDeletion => 'Сегмент устгахыг зөвшөөрөх';

  @override
  String get adminPlaybackSegmentKeep => 'Сегмент хадгалах (секунд)';

  @override
  String get adminPlaybackThrottleBuffering => 'Тохируулагч буфер';

  @override
  String get adminPlaybackThrottleDelay => 'Хязгаарлалтын саатал (секунд)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Хадмалыг шууд задлахыг зөвшөөрөх';

  @override
  String get adminResumeMinPct => 'Анкетийн хамгийн бага хувь';

  @override
  String get adminResumeMinPctSubtitle =>
      'Явцыг хадгалахын тулд контентыг энэ хувиас хэтрүүлсэн байх ёстой';

  @override
  String get adminResumeMaxPct => 'Анкетын хамгийн их хувь';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Энэ хувийн дараа контент бүрэн тоглосон гэж үзнэ';

  @override
  String get adminResumeMinDuration =>
      'Үргэлжлүүлэх хамгийн бага хугацаа (секунд)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Үүнээс богино зүйлсийг үргэлжлүүлэх боломжгүй';

  @override
  String get adminTrickplayScanBehavior => 'Зан төлөвийг сканнердах';

  @override
  String get adminTrickplayProcessPriority => 'Процессын тэргүүлэх чиглэл';

  @override
  String get adminTrickplayTileWidth => 'Хавтангийн өргөн';

  @override
  String get adminTrickplayTileHeight => 'Хавтангийн өндөр';

  @override
  String get adminTrickplayProcessThreads => 'Урсгалуудыг боловсруулах';

  @override
  String get adminTrickplayWidthResolutions => 'Өргөн нарийвчлалууд';

  @override
  String get adminMetadataDefault => 'Өгөгдмөл';

  @override
  String get adminMetadataContentTypeUpdated => 'Агуулгын төрлийг шинэчилсэн';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Агуулгын төрлийг шинэчилж чадсангүй: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Удаан хариу өгөх босго (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Удаан хариултын сануулгыг идэвхжүүлэх';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect-ийг идэвхжүүлэх';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Мета өгөгдөл';

  @override
  String get adminGeneralSectionPaths => 'Замууд';

  @override
  String get adminGeneralSectionPerformance => 'Гүйцэтгэл';

  @override
  String get adminGeneralCachePath => 'Кэш зам';

  @override
  String get adminGeneralMetadataPath => 'Мета өгөгдлийн зам';

  @override
  String get adminGeneralServerName => 'Серверийн нэр';

  @override
  String get adminGeneralDisplayLanguage => 'Сонгосон харуулах хэл';

  @override
  String get adminSettingsLoadFailed => 'Тохиргоог ачаалж чадсангүй';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Зураглалыг шинэчилж чадсангүй: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Цагийн хязгаар: $duration';
  }

  @override
  String get folders => 'Хавтас';

  @override
  String get libraries => 'Медиа сангууд';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay идэвхгүй';

  @override
  String get syncPlayDisabledMessage =>
      'Синхрон тоглуулахыг ашиглахын тулд Тохиргоо дотроос SyncPlay-г идэвхжүүлнэ үү.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер дэмжигдээгүй';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay нь Jellyfin сервер шаарддаг. Одоогийн сервер үүнийг дэмждэггүй.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Групп';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay бүлэг';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# оролцогч',
      one: '# оролцогч',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Хүлээхийг үл тоомсорлох';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Энэ төхөөрөмжийг буферлэх үед бүлгийг бүү барь';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Удаан гишүүдийг хүлээхгүйгээр орон нутагтаа үргэлжлүүлээрэй';

  @override
  String get syncPlayRepeat => 'Давт';

  @override
  String get syncPlayRepeatSubtitle =>
      'Нэг зүйл эсвэл бүх дарааллыг дахин тоглуулах';

  @override
  String get syncPlayRepeatOne => 'Нэг';

  @override
  String get syncPlayShuffleSubtitle =>
      'Дарааллыг дэс дараагаар нь эсвэл хольж тоглуулах';

  @override
  String get syncPlayShuffleModeShuffled => 'Холимог';

  @override
  String get syncPlayShuffleModeSorted => 'Эрэмбэлэгдсэн';

  @override
  String get syncPlayParticipantYou => 'Та';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'одоогоор дараалалд юм алга';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Энэ бүлэг байх хугацаанд бусад хүмүүс өөрийн SyncPlay дэлгэцээс нэгдэх боломжтой.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Одоогийн тоглуулах дарааллыг синк хийх';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Бүлгийн дарааллыг орон нутагт тоглож байгаа зүйлээр солино уу';

  @override
  String get syncPlayLeaveGroup => 'Бүлгээс гарах';

  @override
  String get syncPlayGroupQueue => 'Бүлгийн дараалал';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Зүйл $index';
  }

  @override
  String get syncPlayPlayNow => 'Одоо тогло';

  @override
  String get syncPlayCreateNewGroup => 'Шинэ бүлэг үүсгэх';

  @override
  String get syncPlayCreateGroupSubtitle => 'Нэгдсэн бүх хүнтэй хамтдаа үзэх';

  @override
  String get syncPlayGroupName => 'Бүлгийн нэр';

  @override
  String get syncPlayDefaultGroupName => 'Миний SyncPlay групп';

  @override
  String get syncPlayCreateGroup => 'Бүлэг үүсгэх';

  @override
  String get syncPlayAvailableGroups => 'Боломжтой бүлгүүд';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Боломжтой бүлгүүд · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Бүлэг байхгүй байна';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Энэ сервер дээр бусдын үүсгэсэн бүлгүүд энд харагдана.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay группт нэгдэх үү?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay бүлэгт элсэх нь таны одоогийн тоглуулах дарааллыг сольж болзошгүй. Үргэлжлүүлэх үү?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Бүлэгт нэгдсэнээр одоогийн тоглуулах дараалал тань солигдож болзошгүй.';

  @override
  String get syncPlayJoin => 'Нэгдэх';

  @override
  String get syncPlayStateIdle => 'Сул зогсолт';

  @override
  String get syncPlayStateWaiting => 'Хүлээж байна';

  @override
  String get syncPlayStatePaused => 'Түр зогсоосон';

  @override
  String get syncPlayStatePlaying => 'Тоглож байна';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay бүлэгт нэгдсэн';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay группээс гарсан';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay хандалтыг хориглосон';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Та энэ SyncPlay бүлгийн нэг буюу хэд хэдэн зүйлд хандах эрхгүй. Бүлэг эзэмшигчээс номын сангийн зөвшөөрлийг баталгаажуулахыг хүс эсвэл өөр дараалал сонгоно уу.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName руу тоглуулахыг синк хийж байна';
  }

  @override
  String get voiceSearchUnavailable => 'Дуут хайлт боломжгүй.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Шууд тоглуулах амжилтгүй боллоо';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Энэ Dolby Vision дамжуулалтыг шууд тоглуулж чадсангүй. Серверийн хөрвүүлэлтийг ашиглан дахин оролдох уу?';

  @override
  String get retryWithTranscode => 'Код хувиргаж дахин оролдоно уу';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Дэмжигдээгүй';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Энэ төхөөрөмж Dolby Vision контентыг шууд тайлах боломжгүй. HDR10 нөөцийг ашиглах эсвэл серверийн кодыг өөрчлөх хүсэлт гаргах.';

  @override
  String get rememberMyChoice => 'Миний сонголтыг санаарай';

  @override
  String get playHdr10Fallback => 'HDR10 нөөцөөр тогло';

  @override
  String get requestTranscode => 'Код хувиргах хүсэлт гаргах';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# эгнээ олдлоо',
      one: '# эгнээ олдлоо',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Бүгдийг харах';

  @override
  String get noItems => 'Ямар ч зүйл алга';

  @override
  String get switchUser => 'Хэрэглэгч солих';

  @override
  String get remoteControl => 'Алсын удирдлага';

  @override
  String get mediaBarLoading => 'Медиа мөрийг ачаалж байна...';

  @override
  String get mediaBarError => 'Медиа мөрийг ачаалж чадсангүй';

  @override
  String get offlineServerUnavailable =>
      'Интернэтэд холбогдсон боловч одоогийн сервер ажиллах боломжгүй байна.';

  @override
  String get offlineNoInternet =>
      'Та офлайн байна. Зөвхөн татаж авсан контент боломжтой.';

  @override
  String get offlineFileNotAvailable => 'Файл боломжгүй байна';

  @override
  String get offlineSwitchServer => 'Сервер солих';

  @override
  String get offlineSavedMedia => 'Хадгалсан медиа';

  @override
  String get offlineBannerTitle => 'Та офлайн байна';

  @override
  String get offlineBannerSubtitle => 'Таны татсан зүйлсийг харуулж байна';

  @override
  String get serverUnreachableBannerTitle =>
      'Таны сервертэй холбогдож чадсангүй';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Сэргэх хүртэл татсан зүйлсээс тоглуулж байна';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Алсын тоглуулах';

  @override
  String castControlFailed(String error) {
    return 'Дамжуулах хяналт амжилтгүй боллоо: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Удирдлага';
  }

  @override
  String get castDeviceVolume => 'Төхөөрөмжийн эзлэхүүн';

  @override
  String get castVolumeUnavailable => 'Боломжгүй';

  @override
  String castStopKind(String kind) {
    return 'Зогс $kind';
  }

  @override
  String get audioLabel => 'Аудио';

  @override
  String get subtitlesLabel => 'Хадмал орчуулга';

  @override
  String get pinConfirmTitle => 'ПИН кодоо баталгаажуулна уу';

  @override
  String get pinSetTitle => 'ПИН кодоо тохируулна уу';

  @override
  String get pinEnterTitle => 'ПИН кодоо оруулна уу';

  @override
  String get pinReenterToConfirm =>
      'Баталгаажуулахын тулд PIN кодоо дахин оруулна уу';

  @override
  String pinEnterNDigit(int length) {
    return '$length оронтой ПИН оруулна уу';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return '$length оронтой ПИН кодоо оруулна уу';
  }

  @override
  String get kidsMode => 'Хүүхдийн горим';

  @override
  String get kidsModeSubtitle =>
      'Аппыг хялбарчилж, гарах хэсгийг PIN кодоор түгжинэ';

  @override
  String get kidsModeExit => 'Хүүхдийн горимоос гарах';

  @override
  String get kidsModeExitSubtitle =>
      'Аппыг бүхлээр нь сэргээхийн тулд PIN кодоо оруулна уу';

  @override
  String get kidsModeNoPin =>
      'Энэ төхөөрөмж дээр Хүүхдийн горимын PIN байхгүй тул Хүүхдийн горим асаалттай хэвээр үлдэнэ. Аппын өгөгдлийг цэвэрлэвэл унтарна.';

  @override
  String get kidsShowsTitle => 'Миний цувралууд';

  @override
  String get kidsShowsSayIt => 'Хэлээрэй';

  @override
  String get kidsShowsSpellIt => 'Үсэглээрэй';

  @override
  String get kidsShowsEmpty => 'Энд одоогоор цуврал алга';

  @override
  String get kidsSpellPickLetter => 'Үсэг сонгоорой';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” нэртэй юм алга';
  }

  @override
  String get kidsSpellTryAnother =>
      'Өөр үсэг туршаад үзээрэй, эсвэл эдгээрээс сонгоорой';

  @override
  String get kidsMoviesTitle => 'Миний кинонууд';

  @override
  String get kidsMoviesEmpty => 'Энд одоогоор кино алга';

  @override
  String get kidsGamesTitle => 'Миний тоглоомууд';

  @override
  String get kidsGamesEmpty => 'Энд одоогоор тоглоом алга';

  @override
  String kidsHomeGreeting(String name) {
    return 'Сайн уу, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names-аас асуух';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Хүүхдийн горимыг унтраах тухай зурвас илгээнэ';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first эсвэл $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names хариулахыг хүлээж байна';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title зөвшөөрлөө';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title одоохондоо болохгүй гэж хэллээ';
  }

  @override
  String get kidsModeAskEnded => 'Хэн ч хариулсангүй. Дараа дахин асуугаарай.';

  @override
  String get kidsModeAskFailed =>
      'Зурвас илгээгдсэнгүй. Дахин оролдоод үзээрэй.';

  @override
  String kidsAskTitle(String name) {
    return '$name Хүүхдийн горимоос гарахыг хүсэж байна';
  }

  @override
  String kidsAskBody(String name) {
    return 'Зөвшөөрвөл $name ашиглаж буй төхөөрөмж дээр Хүүхдийн горим унтарна.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name хэрэглэгчийн Хүүхдийн горим унтарч байна';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name хэрэглэгчийн Хүүхдийн горим асаалттай хэвээр байна';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title аль хэдийн хариулсан байна';
  }

  @override
  String get kidsAskGone => 'Энэ хүсэлт дууссан байна';

  @override
  String get kidsAskInKidsMode =>
      'Энэ төхөөрөмж Хүүхдийн горимд байгаа тул насанд хүрсэн хүн өөрийн төхөөрөмжөөс хариулах шаардлагатай.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name хэрэглэгч рүү шилжихийн тулд Хүүхдийн горимын PIN код оруулна уу';
  }

  @override
  String get kidsPlayerWords => 'Дэлгэц дээрх үгс';

  @override
  String get kidsPlayerAlmostDone => 'Бараг дууслаа!';

  @override
  String get pinIncorrect => 'ПИН код буруу';

  @override
  String pinTryAgainIn(String wait) {
    return 'Хэт олон удаа оролдлоо. $wait дараа дахин оролдоно уу.';
  }

  @override
  String get pinMismatch => 'ПИН код таарахгүй байна';

  @override
  String get pinForgot => 'ПИН кодоо мартсан уу?';

  @override
  String get pinClear => 'Цэвэрлэх';

  @override
  String get pinBackspace => 'Устгах';

  @override
  String get quickConnectAuthorized => 'Quick Connect хүсэлтийг зөвшөөрлөө.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect код буруу эсвэл хугацаа нь дууссан байна.';

  @override
  String get quickConnectNotSupported =>
      'Энэ сервер дээр Quick Connect дэмжигдэхгүй.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect кодыг зөвшөөрч чадсангүй.';

  @override
  String get quickConnectDisabled =>
      'Энэ сервер дээр Quick Connect идэвхгүй байна.';

  @override
  String get quickConnectForbidden =>
      'Таны бүртгэл энэ Quick Connect хүсэлтийг зөвшөөрөх боломжгүй.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect код олдсонгүй. Шинэ код оролдоно уу.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect амжилтгүй боллоо: $message';
  }

  @override
  String get quickConnectEnterCode => 'Код оруулна уу';

  @override
  String get quickConnectAuthorize => 'Зөвшөөрөх';

  @override
  String remoteCommandFailed(String error) {
    return 'Тушаал амжилтгүй боллоо: $error';
  }

  @override
  String get remoteControlTitle => 'Алсын удирдлага';

  @override
  String get remoteFailedToLoadSessions => 'Сешнүүдийг ачаалж чадсангүй';

  @override
  String get remoteNoSessions => 'Хянах боломжтой сесс байхгүй';

  @override
  String get remoteStartPlayback => 'Өөр төхөөрөмж дээр тоглуулж эхэлнэ үү';

  @override
  String get unknownUser => 'Тодорхойгүй';

  @override
  String get unknownItem => 'Тодорхойгүй';

  @override
  String get remoteNothingPlaying => 'Энэ сесс дээр юу ч тоглоогүй';

  @override
  String get castingStarted => 'Сонгосон төхөөрөмж дээр дамжуулж эхэлсэн';

  @override
  String castingFailed(String error) {
    return 'Дамжуулахыг эхлүүлж чадсангүй: $error';
  }

  @override
  String get noRemoteDevices => 'Алсын тоглуулах төхөөрөмж байхгүй.';

  @override
  String get noRemoteDevicesIos =>
      'Алсын тоглуулах төхөөрөмж байхгүй.\n\niOS дээр AirPlay зорилтууд симулятор дээр боломжгүй байж магадгүй.';

  @override
  String get trackActionPlayNext => 'Дараа нь тоглуул';

  @override
  String get trackActionViewDetails => 'Дэлгэрэнгүйг харах';

  @override
  String get trackActionAddToQueue => 'Дараалалд нэмэх';

  @override
  String get trackActionAddToPlaylist => 'Тоглуулах жагсаалтад нэмэх';

  @override
  String get trackActionCancelDownload => 'Татаж авахыг цуцлах';

  @override
  String get trackActionDeleteFromPlaylist => 'Тоглуулах жагсаалтаас устгах';

  @override
  String get trackActionMoveUp => 'Дээш хөдөл';

  @override
  String get trackActionMoveDown => 'Доош хөдөлнө';

  @override
  String get trackActionRemoveFromFavorites => 'Дуртай хэсгээс устгана уу';

  @override
  String get trackActionAddToFavorites => 'Дуртай зүйлд нэмнэ үү';

  @override
  String get trackActionGoToAlbum => 'Цомог руу оч';

  @override
  String get trackActionGoToArtist => 'Зураач руу оч';

  @override
  String trackActionDownloading(String name) {
    return 'Татаж авч байна $name...';
  }

  @override
  String get trackActionDeletedFile => 'Татаж авсан файлыг устгасан';

  @override
  String get trackActionDeleteFileFailed =>
      'Татаж авсан файлыг устгаж чадсангүй';

  @override
  String get shuffleBy => 'Холимог';

  @override
  String get shuffleLibrary => 'Медиа сан';

  @override
  String get shuffleGenre => 'Төрөл';

  @override
  String get posterDisplayTitle => 'Дэлгэц';

  @override
  String get posterImageType => 'Зургийн төрөл';

  @override
  String get imageTypePoster => 'Зурагт хуудас';

  @override
  String get imageTypeThumbnail => 'Өнгөц зураг';

  @override
  String get imageTypeBanner => 'Баннер';

  @override
  String get playlistAddFailed => 'Тоглуулах жагсаалтад нэмж чадсангүй';

  @override
  String get playlistCreateFailed => 'Тоглуулах жагсаалт үүсгэж чадсангүй';

  @override
  String get playlistNew => 'Шинэ тоглуулах жагсаалт';

  @override
  String get playlistCreate => 'Үүсгэх';

  @override
  String get playlistCreateNew => 'Шинэ тоглуулах жагсаалт үүсгэх';

  @override
  String get playlistNoneFound => 'Тоглуулах жагсаалт олдсонгүй';

  @override
  String get addToPlaylist => 'Тоглуулах жагсаалтад нэмэх';

  @override
  String get removeFromPlaylist => 'Тоглуулах жагсаалтаас хасах';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist тоглуулах жагсаалтаас $item-г хасах уу?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Тоглуулах жагсаалтаас хасаж чадсангүй';

  @override
  String get lyricsNotAvailable => 'Дууны үг байхгүй';

  @override
  String get upNext => 'Дараа нь';

  @override
  String get playNext => 'Дараа нь тоглуул';

  @override
  String get stillWatchingContent =>
      'Тоглуулахыг түр зогсоосон. Та үзэж байгаа хэвээр байна уу?';

  @override
  String get stillWatchingStop => 'Зогсоох';

  @override
  String get stillWatchingContinue => 'Үргэлжлүүлэх';

  @override
  String skipSegment(String segment) {
    return 'Алгасах $segment';
  }

  @override
  String get liveTv => 'Шууд ТВ';

  @override
  String get continueWatchingAndNextUp => 'Үргэлжлүүлэн үзэх ба дараа нь';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Татаж авч байна $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Татаж авч байна $fileName';
  }

  @override
  String get nextEpisode => 'Дараагийн анги';

  @override
  String get moreFromThisSeason => 'Энэ улирлын дэлгэрэнгүй';

  @override
  String get playerTooltipPlaybackSpeed => 'Тоглуулах хурд';

  @override
  String get playerTooltipCastControls => 'Дамжуулах удирдлага';

  @override
  String get playerTooltipPlaybackQuality => 'Битийн хурд';

  @override
  String get playerTooltipEnterFullscreen => 'Бүтэн дэлгэцээр оруулна уу';

  @override
  String get playerTooltipExitFullscreen => 'Бүтэн дэлгэцээс гарах';

  @override
  String get playerTooltipFloatOnTop => 'Дээрээс нь хөвөх';

  @override
  String get playerTooltipExitFloatOnTop => 'Дээр нь хөвөхийг идэвхгүй болгох';

  @override
  String get playerTooltipPictureInPicture => 'Зураг доторх зураг';

  @override
  String get playerTooltipExitPictureInPicture => 'Зураг доторх зургаас гарах';

  @override
  String get playerPlayingInPictureInPicture =>
      'Зураг доторх зураг горимд тоглож байна';

  @override
  String get playerTooltipLockLandscape => 'Ландшафтыг түгжих';

  @override
  String get playerTooltipUnlockOrientation => 'Эргүүлэхийг зөвшөөрөх';

  @override
  String get playerTooltipPrevious => 'Өмнөх';

  @override
  String get playerTooltipSeekBack => 'Эргэж хайх';

  @override
  String get playerTooltipSeekForward => 'Урагшаа хайх';

  @override
  String get playerTooltipMinimize => 'Тоглуулагчийг хураах';

  @override
  String get miniPlayerOpenPlayer => 'Тоглуулагчийг нээх';

  @override
  String get contextMenuMarkWatched => 'Үзсэн гэж тэмдэглэ';

  @override
  String get contextMenuMarkUnwatched => 'Үзээгүй гэж тэмдэглэ';

  @override
  String get contextMenuAddToFavorites => 'Дуртай зүйлд нэмнэ үү';

  @override
  String get contextMenuRemoveFromFavorites => 'Дуртай хэсгээс устгана уу';

  @override
  String get contextMenuGoToSeason => 'Улирал руу очих';

  @override
  String get contextMenuGoToSeries => 'Цуврал руу оч';

  @override
  String get contextMenuHideFromContinueWatching => 'Үргэлжлүүлэн үзэхээс нуух';

  @override
  String get contextMenuHideFromNextUp => 'Дараагийн хэсгээс нуух';

  @override
  String get contextMenuAddToCollection => 'Цуглуулгад нэмэх';

  @override
  String get contextMenuRemoveFromCollection => 'Цуглуулгаас хасах';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$item бүтээлийг $collection цуглуулгаас хасах уу? Энэ нь таны санд хэвээр үлдэнэ.';
  }

  @override
  String get removeFromCollectionFailed => 'Цуглуулгаас хасаж чадсангүй';

  @override
  String get settingsAdministrationSubtitle =>
      'Серверийн удирдлагын самбарт хандах';

  @override
  String get settingsDynamicContent => 'Динамик контент';

  @override
  String get settingsDynamicContentSubtitle => 'Медиа мөр ба визуал давхаргууд';

  @override
  String get settingsAboutSubtitle =>
      'Апп хувилбар, хууль эрх зүйн мэдээлэл, кредит';

  @override
  String get settingsSortServersBy => 'Серверүүдийг ангилах';

  @override
  String get settingsLastUsed => 'Сүүлд ашигласан';

  @override
  String get settingsAlphabetical => 'Цагаан толгойн дарааллаар';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Өөрөө гарын үсэг зурсан гэрчилгээг зөвшөөрөх';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Өөрөө гарын үсэг зурсан эсвэл хувийн CA-ийн TLS гэрчилгээ хэрэглэдэг серверт итгэнэ. Зөвхөн өөрийн хянадаг серверт идэвхжүүлнэ үү. Энэ нь бүх холболтын гэрчилгээний шалгалтыг унтраана.';

  @override
  String get untrustedServerCertificate =>
      'Энэ серверийн гэрчилгээ итгэмжлэгдээгүй байна. Хэрэв энэ нь өөрийн тань сервер бөгөөд өөрөө гарын үсэг зурсан эсвэл хувийн гэрчилгээ ашигладаг бол энд зөвшөөрч болно.';

  @override
  String get clientCertTitle => 'Клиентийн гэрчилгээ';

  @override
  String clientCertHost(String host) {
    return '$host хаягийн гэрчилгээ';
  }

  @override
  String get clientCertChooseFile => 'Файл сонгох';

  @override
  String get clientCertPassword => 'Гэрчилгээний нууц үг';

  @override
  String get clientCertStartUpload => 'Утаснаас илгээх';

  @override
  String get clientCertUploadHint =>
      'Энэ кодыг утсаараа уншуулж эсвэл хаягийг хөтчөөр нь нээгээд, файлаа сонгож нууц үгийг нь оруулна уу.';

  @override
  String get clientCertStopUpload => 'Хүлээхээ зогсоох';

  @override
  String get clientCertNoFileData =>
      'Файлыг уншиж чадсангүй. Дахин оролдоно уу.';

  @override
  String get clientCertPickFailed => 'Файл сонгогчийг нээж чадсангүй.';

  @override
  String get clientCertUploadFailed =>
      'Байршуулах хуудсыг эхлүүлж чадсангүй. Дахин оролдоно уу.';

  @override
  String get clientCertNoSecureStorage =>
      'Энэ төхөөрөмжид аюулгүй хадгалах сан байхгүй тул гэрчилгээг хадгалах боломжгүй. Linux дээр libsecret суулгаад дахин оролдоно уу.';

  @override
  String get clientCertDecodeFailed =>
      'Энэ файлыг гэрчилгээ болгон уншиж чадсангүй. .p12 эсвэл .pfx файл мөн эсэхийг шалгана уу.';

  @override
  String get clientCertWrongPassword =>
      'Уг нууц үгээр энэ гэрчилгээг тайлж чадсангүй.';

  @override
  String get clientCertRequired =>
      'Энэ сервер клиентийн гэрчилгээ (mTLS) шаарддаг. Үргэлжлүүлэхийн тулд энэ хаягт гэрчилгээ нэмнэ үү.';

  @override
  String clientCertExpired(String date) {
    return 'Энэ серверийн гэрчилгээний хугацаа дууссан ($date). Үргэлжлүүлэхийн тулд солино уу.';
  }

  @override
  String get clientCertAddButton => 'Клиентийн гэрчилгээ нэмэх';

  @override
  String get settingsClientCertificates => 'Клиентийн гэрчилгээнүүд';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Гэрчилгээ шаарддаг серверүүдэд энэ аппаас илгээх гэрчилгээнүүд (mTLS)';

  @override
  String get clientCertSubject => 'Эзэмшигч';

  @override
  String clientCertExpires(String date) {
    return 'Дуусах огноо: $date';
  }

  @override
  String get clientCertReplace => 'Солих';

  @override
  String get clientCertAdd => 'Гэрчилгээ нэмэх';

  @override
  String get clientCertAddHostPrompt =>
      'Аль серверийн хаягт гэрчилгээ шаардлагатай вэ?';

  @override
  String get itemBlockedByParentalControls => 'Энэ нь боломжгүй байна';

  @override
  String get blockedRatingsCeilingHint =>
      'Аль нэг насны үнэлгээг хаахад түүнээс дээш бүх үнэлгээ хамт хаагдана.';

  @override
  String get blockedRatingsUnrankedSection => 'Зөвхөн өөрийг нь хаана';

  @override
  String get settingsHomePage => 'Нүүр хуудас';

  @override
  String get settingsTwentyFourHourClock => '24 цагийн цаг';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Цаг харагдаж байгаа газар бүрт 24 цагийн форматыг ашиглана уу';

  @override
  String get settingsDateFormat => 'Огнооны формат';

  @override
  String get settingsDateFormatDescription =>
      'Хуанли болон гарсан огноонд сар-өдөр, өдөр-сар эсвэл бүсийн анхдагч форматыг сонгоно уу';

  @override
  String get dateFormatSystem => 'Бүсийн анхдагч';

  @override
  String get dateFormatMonthDay => 'Сар / Өдөр (11-р сар 10)';

  @override
  String get dateFormatDayMonth => 'Өдөр / Сар (10 11-р сар)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Навигацийн талбарт холих товчлуурыг харуул';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Навигацийн талбарт жанрын товчлуурыг харуул';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Навигацийн талбарт дуртай товчлууруудыг харуул';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Серверт Шууд ТВ сан байгаа үед навигацийн мөрөнд Шууд ТВ товчийг харуулна';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Навигацийн талбар дахь номын сангийн товчийг харуул';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Навигацийн самбарт Seerr товчийг харуулах';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Дээд навигацийн самбарт текст шошгыг үргэлж харуулах';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Номын сан бүрийн нүүр хуудасны харагдах байдлыг асаах/унтраах. Өөрчлөлтүүд хүчин төгөлдөр болохын тулд Moonfin-г дахин эхлүүлнэ үү.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медиа талбар ба орон нутгийн урьдчилан үзэх';

  @override
  String get settingsVisualOverlays => 'Визуал давхаргууд';

  @override
  String get settingsSeasonalSurprise => 'Улирлын гэнэтийн бэлэг';

  @override
  String get useNativeEmulator => 'Натив эмуляц';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS вэб тоглуулагчийн оронд тоглоомыг натив цөмөөр тоглох';

  @override
  String get emulatorCores => 'Эмуляторын цөмүүд';

  @override
  String get emulatorCoresSubtitle =>
      'Тоглоомыг нативаар тоглох системүүдийг татах';

  @override
  String get emulatorCoresDescription =>
      'Суулгах системүүдээ сонгоно уу. Цөмүүдийг libretro төсөл хангадаг бөгөөд тоглоомыг хөтчид бус натив горимд ажиллуулах боломж олгоно.';

  @override
  String get emulatorCoreDownloading => 'Татаж байна';

  @override
  String get emulatorCoreUnavailable => 'Энэ төхөөрөмжид боломжгүй';

  @override
  String get emulatorCoreDownloadFailed =>
      'Цөмийг татаж чадсангүй. Холболтоо шалгаад дахин оролдоно уу.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system тохиргоог анхдагч болгож шинэчлэх';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Тохиргоог анхдагч болгож шинэчиллээ.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Тохиргоог шинэчилж чадсангүй. Холболтоо шалгаад дахин оролдоно уу.';

  @override
  String get downloadedGames => 'Татсан тоглоомууд';

  @override
  String get downloadedGamesSubtitle =>
      'Тоглоомын файлуудын эзэлсэн багтаамжийг чөлөөлөх';

  @override
  String get downloadedGamesDescription =>
      'Тоглоомууд тоглохын өмнө энэ төхөөрөмжид хуулагддаг. Багтаамж чөлөөлөхийн тулд дуусгасан тоглоомуудаа устгана уу. Хадгалсан явц сервер дээр үлдэх бөгөөд устахгүй.';

  @override
  String get downloadedGamesEmpty =>
      'Энэ төхөөрөмжид одоогоор тоглоом татаагүй байна.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count тоглоом, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Бүгдийг устгах';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Энэ төхөөрөмжөөс $title тоглоомыг устгах уу? Дараагийн удаа тоглоход дахин татагдана.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Татсан бүх тоглоомыг энэ төхөөрөмжөөс устгах уу? Дараагийн удаа тоглоход дахин татагдана.';

  @override
  String get settingsHigh => 'Өндөр';

  @override
  String get settingsLow => 'Бага';

  @override
  String get settingsCustomPath => 'Захиалгат зам';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Татаж авах фолдерын замыг оруулна уу';

  @override
  String get settingsConcurrentDownloads => 'Нэгэн зэрэг татаж авах';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Нэг удаад татаж авах хамгийн дээд тоо.';

  @override
  String get settingsAppInfo => 'АПП-ЫН МЭДЭЭ';

  @override
  String get settingsReportAnIssue => 'Асуудлыг мэдээлэх';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub дээр асуудал хянагчийг нээнэ үү.';

  @override
  String get settingsJoinDiscord => 'Discord-д нэгдээрэй';

  @override
  String get settingsJoinDiscordSubtitle => 'Нийгэмлэгтэй чатлах';

  @override
  String get settingsJoinTheDiscord => 'Discord-д нэгдээрэй';

  @override
  String get settingsSupportMoonfin => 'Дэмжлэг Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Хөгжүүлэгчид кофе хандивлах';

  @override
  String get settingsLegal => 'ХУУЛЬ ЗҮЙН';

  @override
  String get settingsLicenses => 'Лицензүүд';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Нээлттэй эхийн лицензийн мэдэгдэл';

  @override
  String get settingsPrivacyPolicy => 'Нууцлалын бодлого';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin таны өгөгдлийг хэрхэн зохицуулдаг вэ';

  @override
  String get settingsCheckForUpdates => 'Шинэчлэлтүүдийг шалгана уу';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Хамгийн сүүлийн үеийн Moonfin хувилбарыг шалгана уу';

  @override
  String get settingsBoth => 'Хоёулаа';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Агуулгын төрлийн шүүлтүүрийг холих';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудио бичлэг, боловсруулалт, дамжуулалтын сонголтууд';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматаар тоглуулах, дараалал тогтоох';

  @override
  String get settingsSyncplaySubtitle =>
      'Бүлгийн хуралдааны синхрончлолын логик';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Танилцуулга болон гадуурх хэсгийг алгасах уу?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment хэсгүүд';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Медиа сегментийн тоолол';

  @override
  String get settingsProgressBar => 'Явцын мөр';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsNone => 'Байхгүй';

  @override
  String get settingsSkipButtonAutoHide => 'Алгасах товчийг автоматаар нуух';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Хэдэн секундийн дараа эхлэл болон төгсгөл алгасах товчийг автоматаар нууна.';

  @override
  String get settingsPromptUser => 'Шуурхай хэрэглэгч';

  @override
  String get settingsSkip => 'Алгасах';

  @override
  String get settingsDoNothing => 'Юу ч хийхгүй';

  @override
  String get settingsMaxBitrateDescription =>
      'Дамжуулалтын хурдыг хязгаарлах. Энэ босгоос дээш агуулгыг тааруулахын тулд кодчилно.';

  @override
  String get settingsMaxResolutionDescription =>
      'Тоглогчийн хүсэх хамгийн дээд нарийвчлалыг хязгаарлаарай. Илүү өндөр нягтралтай контентыг хөрвүүлэх болно.';

  @override
  String get settingsPlayerZoomDescription =>
      'Дэлгэцэнд тохируулахын тулд видеог хэрхэн томруулах ёстой.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Тоглуулах систем (Андройд ТВ)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV төхөөрөмж дээр тоглуулах өгөгдмөл системийг сонгоно уу. Өөрчлөлтүүд дараагийн тоглуулах сессэд хамаарна.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (санал болгосон)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (хуучин)';

  @override
  String get settingsRedetectDisplay => 'Дэлгэцийг дахин таних';

  @override
  String get settingsRedetectDisplayDescription =>
      'ТВ ямар HDR формат дэмждэгийг дахин шалгах. ТВ эсвэл ресиверийг хожуу асаасны дараа Dolby Vision эсвэл HDR10 контент хөрвүүлэгдэж байвал үүнийг ашиглана уу.';

  @override
  String get settingsDisplayIsSdr => 'Миний ТВ HDR биш';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Энэ дэлгэцийг HDR дэмждэг гэж мэдээлэхээ зогсоох. Таны ТВ үнэндээ харуулж чадахгүй HDR форматыг илрүүлэлт байнга заасаар байвал л үүнийг ашиглана уу.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Дэлгэцийг дахин танилаа: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR формат илэрсэнгүй';

  @override
  String get settingsDisplayMarkedSdr => 'Дэлгэцийг SDR болгон хадгаллаа';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Буцах';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision кодыг тайлахгүй төхөөрөмжүүд дээрх Dolby Vision гарчигийн үйлдэл.';

  @override
  String get settingsAskEachTime => 'Тэр болгонд нь асуу';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 нөөцийг илүүд үзнэ үү';

  @override
  String get settingsPreferServerTranscode => 'Серверийн кодыг илүүд үзнэ үү';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профайл 7 Шууд тоглох';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision профайл 7 сайжруулалтын давхаргын дамжуулалтыг шууд тоглуулах эсэхийг хянадаг.';

  @override
  String get settingsAutoAftkrtEnabled => 'Авто';

  @override
  String get settingsEnabledOnThisDevice => 'Идэвхтэй';

  @override
  String get settingsDisabledPreferTranscode => 'Унтраах';

  @override
  String get settingsResumeRewindDescription =>
      'Дахин тоглуулахдаа (Үргэлжлүүлэн үзэх эсвэл медиа зүйлийн хуудаснаас) хэдэн секундын хугацааг дахин эргүүлэх ёстой вэ?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Түр зогсоох товчийг дарсны дараа дахин дахин тоглуулахдаа хэдэн секундын турш эргүүлэх ёстой вэ?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Буцах товчийг дарсны дараа хэдэн секунд ухрах вэ.';

  @override
  String get settingsOneSecond => '1 секунд';

  @override
  String get settingsThreeSeconds => '3 секунд';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Хурдан урагшлах товчийг дарсны дараа хэдэн секунд урагшлах вэ.';

  @override
  String get settingsHideControlsAfter => 'Удирдлагыг нуух хугацаа';

  @override
  String get settingsHideControlsAfterDescription =>
      'Хамгийн сүүлд товч дарах, дэлгэцэнд хүрэх эсвэл хулгана хөдөлгөснөөс хойш тоглуулагчийн удирдлага дэлгэц дээр хэр удаан харагдахыг тохируулна.';

  @override
  String get settingsHdrControlsDimming => 'HDR үед удирдлагыг бүдгэрүүлэх';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR видеоны хажууд цагаан өнгө хамаагүй тод харагддаг тул тоглуулах үед удирдлагыг ийм хэмжээгээр бүдгэрүүлнэ.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'AC3 битийн урсгалыг гадаад декодер руу шилжүүлнэ';

  @override
  String get settingsCinemaMode => 'Кино горим';

  @override
  String get settingsCinemaModeSubtitle =>
      'Үндсэн функцээс өмнө трейлер/урьдчилсан үзүүлбэрүүдийг тоглуул';

  @override
  String get settingsCinemaModeEpisodes => 'Ангиудад зориулсан Cinema Mode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Цувралын анги эхлэхээс өмнө угтвар бичлэг мөн тоглуулах';

  @override
  String get settingsNextUpDisplayDescription =>
      'Өргөтгөсөн нь ангийн уран зураг, тайлбар бүхий бүтэн картыг харуулж байна. Хамгийн бага нь нягт тооллогын давхаргыг харуулдаг. Идэвхгүй болгосон нь сануулгыг бүхэлд нь нуудаг.';

  @override
  String get settingsShort => 'Богино';

  @override
  String get settingsLong => 'Урт';

  @override
  String get settingsVeryLong => 'Маш урт';

  @override
  String get settingsVideoStartDelay => 'Видео эхлэх саатал';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Шууд ТВ';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Шууд ТВ-д шууд тоглуулахыг идэвхжүүлнэ үү';

  @override
  String get settingsOpenGroups => 'Бүлгүүдийг нээх';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay групп үүсгэх, нэгдэх эсвэл удирдах';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Идэвхжүүлсэн';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Бүлэг үзэх онцлогуудыг идэвхжүүлнэ';

  @override
  String get settingsSyncplayButton => 'SyncPlay Товчлуур';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Навигацийн талбар дээрх SyncPlay товчийг харуул';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Нарийвчилсан залруулга';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Нарийн синхрончлолын логикийг идэвхжүүл';

  @override
  String get settingsSyncplaySyncCorrection => 'Синхрончлолын залруулга';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Синхрончлолд үлдэхийн тулд тоглуулахыг автоматаар тохируулна уу';

  @override
  String get settingsSyncplaySpeedToSync => 'Синк хийх хурд';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Синхрончлохын тулд тоглуулах хурдны тохируулгыг ашиглана уу';

  @override
  String get settingsSyncplaySkipToSync => 'Синк рүү алгасах';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Синк хийхдээ хайлтыг ашиглана уу';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Хамгийн бага хурдны саатал';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Хамгийн их хурдны саатал';

  @override
  String get settingsSyncplaySpeedDuration => 'Хурдны үргэлжлэх хугацаа';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Алгасах хамгийн бага саатал';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Нэмэлт офсет';

  @override
  String get onNow => 'Одоо дээр';

  @override
  String get collections => 'Цуглуулга';

  @override
  String get lastPlayed => 'Хамгийн сүүлд тоглосон';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Хамгийн сүүлийн үеийн $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Саяхан гарсан $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Дараагийн ангийг автоматаар тоглуулах';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Боломжтой үед дараагийн ангийг автоматаар тоглуулаарай.';

  @override
  String get skipSilenceTitle => 'Чимээгүй алгасах';

  @override
  String get skipSilenceSubtitle =>
      'Дамжуулалт дэмжигдсэн үед чимээгүй аудио сегментүүдийг автоматаар алгасах.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Гадаад аудио эффектийг зөвшөөрөх';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Media3 тоглуулах сешнүүдэд эквалайзер болон эффектийн програмуудыг (жишээ нь Wavelet) хавсаргахыг зөвшөөрнө үү.';

  @override
  String get disableTunnelingTitle => 'Туннелийг идэвхгүй болгох';

  @override
  String get disableTunnelingSubtitle =>
      'Хонгилгүй тоглуулахыг албадах. Аудио/видео тасалдалтай төхөөрөмжүүдэд хэрэгтэй.';

  @override
  String get enableTunnelingTitle => 'Туннелийг идэвхжүүлэх';

  @override
  String get enableTunnelingSubtitle =>
      'Дэвшилтэт. Аудио, видеог хосолсон техник хангамжийн замаар дамжуулна. Зарим төхөөрөмж дээр аудио/видео тасалдал үүсгэдэг тул үндсэндээ унтраалттай.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision профайлыг 7-г HEVC рүү буулгана уу';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision профайлыг DV бус төхөөрөмж дээр HDR10 нийцтэй HEVC хэлбэрээр тоглуулаарай.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'HDR10+ бүхий Dolby Vision видеог HDR10+ форматаар тоглуулах';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ давхар агуулсан видеоноос Dolby Vision давхаргыг хасах. Ийм видео дуу нь гардаг ч дэлгэц нь хар байвал үүнийг асаана уу.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Суулгасан хадмал орчуулгын хэв маягийг ашиглана уу';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Хадмал орчуулгад суулгасан өнгө, фонт, байршлыг ашиглана уу. Оронд нь тайлбарын хэв маягийн тохиргоог ашиглахыг идэвхгүй болго.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Оруулсан хадмал үсгийн хэмжээг ашиглана уу';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Хадмал орчуулгад суулгасан үсгийн хэмжээтэй зөвлөмжийг ашиглана уу. Загварын сонголтоос хадмал орчуулгын хэмжээг ашиглахыг идэвхгүй болго.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Медиагийн дэлгэрэнгүйг харуулах';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Сангийн хуудасны дээд хэсэгт сонгосон зүйлийн дэлгэрэнгүйг харуулна.';

  @override
  String get libraryCardTitles => 'Постер доорх нэр';

  @override
  String get libraryCardTitlesDescription =>
      'Сангийн сүлжээнд бүтээл бүрийн нэр, мэдээллийг зургийн доор харуулна.';

  @override
  String get useDetailedSubHeadings => 'Нарийвчилсан дэд гарчгийг ашиглана уу';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Номын сангийн хуудсан дээр нарийвчилсан эсвэл хамгийн бага дэд мөрийг харуулах.';

  @override
  String get savedThemesDeleteDialogTitle => 'Хадгалсан загварыг устгах уу?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Энэ төхөөрөмжийн кэшээс \"$themeName\"-г устгах уу?';
  }

  @override
  String get themeStore => 'Загварын дэлгүүр';

  @override
  String get themeStoreSubtitle => 'Нийгэмлэгийн загваруудыг үзэж хадгална';

  @override
  String get themeStoreDescription =>
      'Загварыг хадгалснаар бусад хадгалсан загварынхаа адил ашиглана.';

  @override
  String get themeStoreEmpty => 'Одоогоор боломжтой загвар байхгүй байна.';

  @override
  String get themeStoreLoadFailed =>
      'Загварын дэлгүүрийг ачаалж чадсангүй. Холболтоо шалгаад дахин оролдоно уу.';

  @override
  String get themeStoreSave => 'Хадгалах';

  @override
  String get themeStoreSaveAndApply => 'Хадгалж хэрэглэх';

  @override
  String get themeStoreSaved => 'Хадгалсан';

  @override
  String get themeStoreInvalidMessage => 'Энэ загварыг ачаалж чадсангүй.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Энэ загварыг татаж чадсангүй. Холболтоо шалгаад дахин оролдоно уу.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\"-ийг хадгаллаа.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Энэ төхөөрөмжөөс \"$themeName\"-г устгасан.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\"-г устгаж чадсангүй.';
  }

  @override
  String get savedThemesTitle => 'Хадгалсан загварууд';

  @override
  String get savedThemesEmpty => 'Энэ серверт хадгалсан загвар олдсонгүй.';

  @override
  String get savedThemesListDescription =>
      'Таны сервер дээрх болон Загварын дэлгүүрээс хадгалсан загварууд. Эндээс зөвхөн Загварын дэлгүүрийн загварыг л устгах боломжтой.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Одоогоор идэвхтэй байна';
  }

  @override
  String get savedThemesDeleteTooltip => 'Хадгалсан загварыг устгах';

  @override
  String get savedThemesManageSubtitle =>
      'Татаж авсан залгаасын загваруудыг энэ төхөөрөмж дээр удирдаарай';

  @override
  String get themePreview => 'Урьдчилан харах';

  @override
  String get themePreviewKeep => 'Хадгалах';

  @override
  String get themePreviewRevert => 'Буцаах';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName нь өөрийн зохион байгуулалттай';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Энэ төхөөрөмж дээр ч түүний зохион байгуулалтыг ашиглах уу? Өөрчлөгдөх тохиргоо: $settings.';
  }

  @override
  String get themeLayoutUse => 'Байршлыг нь ашиглах';

  @override
  String get themeLayoutKeepMine => 'Минийхийг хадгалах';

  @override
  String get themeLayoutRestore => 'Өмнөх байрлалаа сэргээх';

  @override
  String get themeLayoutScreens => 'Дэлгэрэнгүй хуудасны байршил';

  @override
  String get themeLayoutMediaBar => 'Медиа самбарын байршил';

  @override
  String get themeScreenLayouts => 'Загварын байршлыг ашиглах';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName нь дээрх горимын оронд медиа мөрийг өөрийнхөөрөө зохион байгуулна';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName нь дээрх хэв маягийн оронд энэ хуудсыг өөрийнхөөрөө зохион байгуулна';
  }

  @override
  String get themeEditor => 'Сэдвийн редактор';

  @override
  String get themeEditorSubtitle =>
      'Хөтөч дээрээ Moonfin загвар засварлагчийг нээнэ үү';

  @override
  String get homeScreen => 'Үндсэн дэлгэц';

  @override
  String get bottomBar => 'Доод баар';

  @override
  String get homeRowsStyleClassic => 'Сонгодог';

  @override
  String get homeRowsStyleModern => 'Орчин үеийн';

  @override
  String get homeRowsStyleCarousel => 'Карусель';

  @override
  String get homeRowsSection => 'Нүүр хуудас';

  @override
  String get rowsType => 'Мөрийн төрөл';

  @override
  String get rowsTypeDescription =>
      'Сонгодог нь мөр бүрийн зургийн төрөл болон мэдээллийн давхаргыг хадгалдаг. Орчин үеийн загвар нь хөрөгөөс дэвсгэр рүү чиглэсэн мөрүүдийг ашигладаг.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Миний медиа эгнээний орчин үеийн картууд';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Фокус очиход томордог, тохируулах боломжтой постер харуулна. Хэвтээ жижиг зургийг байнга харуулахын тулд унтраана уу.';

  @override
  String get homeRowsAllRows => 'Бүх мөр';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '“Бүх мөрийг дагах” гэж тохируулсан мөрүүд үүнийг ашиглана';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '“Бүх мөрийг дагах” гэж тохируулсан мөрүүдийн картын зураг';

  @override
  String get homeRowTypeCarouselDescription =>
      'Мөрийн доорх дэлгэрэнгүй самбар';

  @override
  String get homeRowTypeModernDescription => 'Картын доорх товч мэдээллийн мөр';

  @override
  String get homeRowTypeClassicDescription =>
      'Зургийн төрөл сонгох, дэлгэрэнгүй нь Нүүр хуудасны дээд хэсэгт';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Картууд хэлбэрээ хадгална, дэлгэрэнгүй харуулахгүй';

  @override
  String get homeRowFollowAllRows => 'Бүх мөрийг дагах';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Одоогоор $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Бүх мөрийг дагах ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Дэлгэрэнгүй асаалттай';

  @override
  String get homeRowDetailsOff => 'Дэлгэрэнгүй унтраалттай';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Сонгосон зүйлийн дэлгэрэнгүйг мөрийн доорх самбарт харуулах';

  @override
  String get homeRowDetailsModernDescription =>
      'Сонгосон зүйлийн үнэлгээ болон товч тайлбарыг картын доор харуулах';

  @override
  String get homeRowDetailsClassicDescription =>
      'Сонгосон зүйлийн дэлгэрэнгүйг Нүүр хуудасны дээд хэсэгт харуулах';

  @override
  String get homeRowImageTypeDescription => 'Энэ мөрийн картын зураг';

  @override
  String get homeRowOptions => 'Сонголтууд';

  @override
  String get homeRowShowOnHome => 'Нүүр хуудсанд харуулах';

  @override
  String get homeRowMusicNote =>
      'Хөгжмийн мөрүүд дөрвөлжин хавтастай бөгөөд дэлгэрэнгүй харуулдаггүй тул Карусель, Зургийн төрөл болон Дэлгэрэнгүй тохиргоо энд байхгүй.';

  @override
  String get homeRowMyMediaNote =>
      'Миний медиа нь сангийн картуудаа хадгалдаг бөгөөд дэлгэрэнгүй харуулдаггүй тул Карусель, Зургийн төрөл болон Дэлгэрэнгүй тохиргоо энд байхгүй.';

  @override
  String get homeRowMergedNextUpNote =>
      'Үргэлжлүүлэн үзэх мөртэй нэгтгэсэн тул харагдах байдлыг нь тэндээс тохируулна.';

  @override
  String get sortOrder => 'Эрэмбэлэх дараалал';

  @override
  String get ascending => 'Өсөхөөр';

  @override
  String get descending => 'Буурах';

  @override
  String get displayFavoritesRows => 'Дуртай мөрүүдийг харуулах';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Нүүр хуудас хэсэгт дуртай кино, цуврал болон бусад дуртай мөрүүдийг харуул.';

  @override
  String get favoritesRowSorting => 'Дуртай мөр эрэмбэлэх';

  @override
  String get favoritesRowSortingDescription =>
      'Дуртай мөрүүдийг нэмсэн огноо, гарсан огноо, цагаан толгойн үсгийн дарааллаар эрэмбэлэх.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Дуртай мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлнэ.';

  @override
  String get displayCollectionsRows => 'Цуглуулгын мөрүүдийг харуулах';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Нүүр хуудасны цуглуулгын мөрүүдийг харуулах.';

  @override
  String get collectionsRowSorting => 'Цуглуулгын мөр эрэмбэлэх';

  @override
  String get collectionsRowSortingDescription =>
      'Цуглуулгын мөрүүдийг нэмсэн огноо, гарсан огноо, цагаан толгойн үсгийн дарааллаар эрэмбэлэх.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Цуглуулгын мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлнэ.';

  @override
  String get collectionsRowShowEpisodes => 'Ангиудыг тус тусад нь харуулах';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Цувралуудыг дэлгэж, анги бүрийг тусад нь харуулах.';

  @override
  String get displayGenresRows => 'Төрөл бүрийн мөрүүдийг харуулах';

  @override
  String get displayGenresRowsSubtitle =>
      'Нүүр хуудас хэсэгт Төрөл бүрийн мөрүүдийг харуулах.';

  @override
  String get genresRowSorting => 'Төрөлүүдийн эгнээ эрэмбэлэх';

  @override
  String get genresRowSortingDescription =>
      'Төрөл бүрийн мөрүүдийг нэмсэн огноо, гарсан огноо, цагаан толгойн үсгийн дарааллаар болон бусад зүйлээр эрэмбэлэх.';

  @override
  String get genresRowSortOrderDescription =>
      'Төрлийн мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлнэ.';

  @override
  String get genresRowItems => 'Төрөл мөрийн зүйлүүд';

  @override
  String get genresRowItemsDescription =>
      'Төрөл бүрийн мөрөнд Кино, Цуврал эсвэл хоёуланг нь харуул.';

  @override
  String get displayStudiosRows => 'Студийн мөр харуулах';

  @override
  String get displayStudiosRowsSubtitle => 'Нүүр хэсэгт Студи мөрийг харуулна.';

  @override
  String get sinceYouWatched => 'Таны үзсэнээс';

  @override
  String get sinceYouWatchedRowTitle => 'Үзсэнтэй тань холбоотой';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return '\"$title\" үзсэн тул';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Үзсэнд тулгуурласан мөр $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Үзсэнд тулгуурласан мөрүүдийг харуулах';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Нүүр хэсэгт үзсэнд тулгуурласан мөрүүдийг харуулах, тохируулах.';

  @override
  String get sinceYouWatchedSource => 'Санал болгох эх сурвалж';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Санал болгох эх сурвалжийг сонгоно уу (Moonfin-ийн санал болгох дотоод тусгай алгоритм, таны медиа серверийн санал болгох горим, эсвэл TMDb-ийн төстэй байдлын үзүүлэлт. Тайлбар: Онлайн санал болгоход Seerr холболт шаардлагатай).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Серверийн санал';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-ийн ижил төстэй байдал';

  @override
  String get sinceYouWatchedSourceType => 'Эх сурвалжийн төрөл';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Санал болгох бүтээлийн төрлийг сонгох';

  @override
  String get sinceYouWatchedSourceItem => 'Эх зүйл';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Санал болгох эх бүтээлийг сонгох';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Саяхан үзсэн';

  @override
  String get sinceYouWatchedNumRows => 'Нэмэх мөрийн тоо';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Харуулах үзсэнд тулгуурласан мөрийн тоог сонгоно уу (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Өмнө үзсэнийг оруулах';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Зөвлөмжид үзсэн бүтээлүүдийг оруулах';

  @override
  String get studiosRowSorting => 'Студийн мөрийн эрэмбэлэлт';

  @override
  String get studiosRowSortingDescription =>
      'Нэр, саяхан нэмэгдсэн болон бусад ангиллаар студийн мөр харуулна.';

  @override
  String get studiosRowSortOrderDescription =>
      'Өсөх эсвэл буурах эрэмбэ сонгоно уу.';

  @override
  String get selectStudiosToInclude => 'Оруулах студиудыг сонгох';

  @override
  String get selectStudiosToIncludeDescription =>
      'Нүүр дэлгэцийн мөрөнд аль студиудыг оруулахаа сонгоно уу.';

  @override
  String get selectAllStudios => 'Бүгдийг сонгоно уу';

  @override
  String get deselectAllStudios => 'Бүх сонголтыг цуцлах';

  @override
  String get tvStudiosFilter => 'ТВ студиуд';

  @override
  String get movieStudiosFilter => 'Кино студиуд';

  @override
  String get selectedStudiosFilter => 'Сонгосон студиуд';

  @override
  String get unselectedStudiosFilter => 'Сонгоогүй студиуд';

  @override
  String get filtersHeader => 'Шүүлтүүр';

  @override
  String get showHeader => 'Харуулах';

  @override
  String get displayPlaylistsRows => 'Тоглуулах жагсаалтын эгнээг харуулах';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Нүүр хэсгүүдэд тоглуулах жагсаалтын эгнээг харуулна.';

  @override
  String get playlistsRowSorting => 'Тоглуулах жагсаалтын эгнээний эрэмбэ';

  @override
  String get playlistsRowSortingDescription =>
      'Тоглуулах жагсаалтын эгнээг нэмсэн огноо, гарсан огноо, цагаан толгойн дараалал болон бусад байдлаар эрэмбэлнэ.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Тоглуулах жагсаалтын мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлнэ.';

  @override
  String get playlistsRowShowEpisodes => 'Ангиудыг тус тусад нь харуулах';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Цувралуудыг дэлгэж, анги бүрийг тусад нь харуулах.';

  @override
  String get displayAudioRows => 'Аудио эгнээг харуулах';

  @override
  String get displayAudioRowsSubtitle =>
      'Нүүр хэсгүүдэд аудио эгнээг харуулна.';

  @override
  String get audioRowsSorting => 'Аудио эгнээний эрэмбэ';

  @override
  String get audioRowsSortingDescription =>
      'Аудио эгнээг нэмсэн огноо, гарсан огноо, цагаан толгойн дараалал болон бусад байдлаар эрэмбэлнэ.';

  @override
  String get audioRowsSortOrderDescription =>
      'Аудио мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлнэ.';

  @override
  String get sorting => 'Эрэмбэлэлт';

  @override
  String get imdbRowsSorting => 'IMDb мөрийн эрэмбэлэлт';

  @override
  String get imdbRowsSortingDescription =>
      'IMDb мөрүүдийг нэр, гарсан огноо, үнэлгээ зэргээр эрэмбэлэх.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлэх.';

  @override
  String get tmdbRowsSorting => 'TMDB мөр эрэмбэлэлт';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB мөрүүдийг нэр, гарсан огноо, үнэлгээ зэргээр эрэмбэлнэ.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлнэ.';

  @override
  String get seerrRowsSorting => 'Seerr мөрийн эрэмбэлэлт';

  @override
  String get seerrRowsSortingDescription =>
      'Seerr мөрүүдийг нэр, гарсан огноо, үнэлгээ зэргээр эрэмбэлэх.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr мөрүүдийг өсөх эсвэл буурах дарааллаар эрэмбэлэх.';

  @override
  String get externalRowSortDefault => 'Анхдагч (жагсаалтын дараалал)';

  @override
  String get externalRowSortName => 'Нэр';

  @override
  String get externalRowSortReleaseDate => 'Гарсан огноо';

  @override
  String get externalRowSortRating => 'Үнэлгээ';

  @override
  String get externalRowSortPopularity => 'Алдартай байдал';

  @override
  String get externalRowSortShuffle => 'Холих';

  @override
  String get audioPlaylists => 'Аудио тоглуулах жагсаалт';

  @override
  String get appearance => 'Харагдах байдал';

  @override
  String get layout => 'Байрлал';

  @override
  String get theme => 'Загвар';

  @override
  String get keyboard => 'Гар';

  @override
  String get navButtons => 'Товчнууд';

  @override
  String get rendering => 'Дүрслэл';

  @override
  String get mpvConfiguration => 'MPV тохиргоо';

  @override
  String get cardSize => 'Картын хэмжээ';

  @override
  String get externalPlayerApp => 'Гадаад тоглуулагчийн програм';

  @override
  String get externalPlayerAppDescription =>
      'Удаан дарж тоглуулах сонголтыг идэвхжүүлэхийн тулд гадаад тоглуулагч тохируулна уу';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Дахин тоглуулах үед програм сонгогчийг харуул.';

  @override
  String get loadingInstalledPlayers =>
      'Суулгасан тоглуулагчдыг ачаалж байна...';

  @override
  String get connection => 'Холболт';

  @override
  String get locallyDecodedCodecs => 'Дотооддоо тайлах кодекууд';

  @override
  String get transcodeTargetCodecs => 'Хөрвүүлэх зорилтот кодекууд';

  @override
  String get passthrough => 'Дамжуулах';

  @override
  String get supportedOnThisDevice => 'Энэ төхөөрөмж дээр дэмжигдсэн';

  @override
  String get notSupportedOnThisDevice => 'Энэ төхөөрөмж дээр дэмжигдээгүй';

  @override
  String get mediaPlayerBehavior => 'Медиа тоглуулагчийн зан байдал';

  @override
  String get playbackEnhancements => 'Тоглуулах сайжруулалт';

  @override
  String get alwaysOn => 'Үргэлж асаалттай.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Skip Outro-г дараагийн дэлгэцээр солино уу';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Skip Outro товчлуурын оронд Next Up давхаргыг харуул.';

  @override
  String get playerRouting => 'Тоглогчийн чиглүүлэлт';

  @override
  String get preferSoftwareDecoders =>
      'Програм хангамжийн декодеруудыг илүүд үздэг';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Техник хангамжийн декодчилогчийн өмнө FFmpeg (аудио) болон libgav1 (AV1) ашиглана уу. HDMI аудио дамжуулалт тасарсан тохиолдолд идэвхгүй болгох.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC шууд тоглуулах (Програм хангамжаар тайлах)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Серверээр хөрвүүлүүлэхийн оронд 1080p хүртэлх HEVC видеог эх файлаас нь шууд тоглуулна. Энэхүү Apple TV нь програм хангамжаар тайлдаг тул хүнд 10-bit эсвэл битийн хурд өндөртэй файлууд гацаж болзошгүй.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 шууд тоглуулах (Програм хангамжаар тайлах)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Серверээр хөрвүүлүүлэхийн оронд HDR10 зэрэг 1080p-ээс дээш нягтралтай AV1 видеог эх файлаас нь шууд тоглуулна. Энэ төхөөрөмж AV1-ийг програм хангамжаар тайлдаг тул хүнд 4K эсвэл битийн хурд өндөртэй файлууд гацаж болзошгүй.';

  @override
  String get cadenceSlowdown => '60 Hz ТВ дээр 24 fps жигд тоглуулах';

  @override
  String get cadenceSlowdownSubtitle =>
      'Кадрын давтамж тааруулах унтраалттай үед кадр алдахгүйгээр ТВ-д тааруулахын тулд 24 fps видеог 0.1%-иар удаан тоглуулна. Аудиог хүлээн авагч руу шууд дамжуулж байгаа үед ашиглахгүй.';

  @override
  String get upscaleLowResolutionVideo =>
      '1080p-ээс доош видеоны нягтрал өсгөх';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'SD болон 720p видеог дэлгэцэд тааруулан тодруулна. iOS, tvOS эсвэл macOS 26 шаардлагатай бөгөөд илүү их эрчим хүч зарцуулна. HDR болон Dolby Vision хэвийн тоглогдоно.';

  @override
  String get upscaleFullHdVideo => '1080p видеоны нягтрал өсгөх';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K ТВ зэрэг 1080p-ээс дээш нягтралтай дэлгэц дээр 1080p видеог тодруулна. iOS, tvOS эсвэл macOS 26 шаардлагатай бөгөөд илүү их эрчим хүч зарцуулна. Apple TV дээр Dolby Digital Plus дахь Dolby Atmos энгийн орчны дуугаар тоглогдоно.';

  @override
  String get upscaleAnimationLineArt => 'Анимегийн зураасыг тодруулан өсгөх';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      '1080p хүртэлх анимэйшн цуврал болон Anime төрлийн бүтээлд зураасан дүрслэлд зориулсан өсгөгч ашиглана. iOS, tvOS эсвэл macOS 26 шаардлагатай бөгөөд илүү их эрчим хүч зарцуулна.';

  @override
  String get hdrToneMapping => 'HDR тон хувиргалт';

  @override
  String get hdrToneMappingDescription =>
      'Үүнийг дэлгэцийнхээ хамгийн их гэрэлтүүлэгт тааруулахад, түүнээс илүү гэрэлтүүлэгтэй HDR10 бүтээлүүдийг дэлгэц бус Moonfin өөрөө тон хувиргалт хийн тоглуулна. tvOS эсвэл macOS 26 шаардлагатай. Dolby Vision болон HDR10+ хэвийн тоглогдоно. Apple TV дээр Dolby Digital Plus дахь Dolby Atmos энгийн орчны дуугаар тоглогдоно.';

  @override
  String get binauralHeadphones => 'Чихэвчний бинаурал аудио';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 болон 7.1 аудиог 3D стерео болгон тоглуулснаар орчны дуу таны эргэн тойрноос сонсогдоно. Зөвхөн чихэвч холбогдсон үед ашиглана.';

  @override
  String get atmosSpeakerLayout => 'Atmos чанга яригчийн байрлал';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 зэрэг Apple TV өөрөө тайлдаг видеонууд дээр Dolby Atmos-ыг хэвээр хадгална. Хүлээн авагч эсвэл саундбарынхаа чанга яригчийн байрлалыг сонгох, эсвэл Atmos дэмждэггүй бол унтраалттай үлдээнэ үү.';

  @override
  String get loudnessTarget => 'Зорилтот дууны түвшин';

  @override
  String get loudnessTargetDescription =>
      'Сул дуугаралттай кино, цувралын дууг жигд түвшинд өсгөнө. Дууг хэзээ ч багасгахгүй. Энэ тохиргоо асаалттай үед Atmos энгийн орчны дуугаар тоглогдож, шууд дамжуулалт унтарна.';

  @override
  String get loudnessTargetStandard => 'Стандарт (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Чанга (-16 LUFS)';

  @override
  String get bufferAhead => 'Урьдчилан ачаалах';

  @override
  String get bufferAheadDescription =>
      'Видеог тоглуулах үед хэр хол урьдчилан ачаалахыг тохируулна. Их байх нь сул холболтод тустай ч санах ой илүү эзэлнэ. Шууд ТВ болон хөрвүүлсэн видеонуудад нөлөөлөхгүй.';

  @override
  String get bufferAheadWholeVideo => 'Бүх видео';

  @override
  String get cadenceTipTitle => 'Кадрын давтамж тааруулахыг асаах';

  @override
  String get cadenceTipMessage =>
      'Энэ видео таны ТВ-ийн одоогийн шинэчлэлтийн давтамжид жигд тоглогдох боломжгүй байна. Apple TV дээрээ Тохиргоо > Видео ба аудио > Контент тааруулах цэс рүү орж, Кадрын давтамж тааруулахыг асаана уу.';

  @override
  String get cadenceTipSlowdownHint =>
      'Эсвэл Moonfin-ийн Тоглуулалт > Чанар ба тайлалт хэсгээс \"60 Hz ТВ дээр 24 fps жигд тоглуулах\"-ыг асаана уу.';

  @override
  String get useExternalPlayer => 'Гадаад тоглуулагч ашиглах';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV дээрх сонгосон гадаад програмдаа видео тоглуулахыг нээ.';

  @override
  String get externalPlayerLiveTvOnly => 'Зөвхөн Шууд ТВ';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Шууд ТВ-д гаднын тоглуулагч ашиглаж, бусад бүх контентыг дотоод тоглуулагчаар тоглуулна.';

  @override
  String get automaticQueuing => 'Автомат дараалал';

  @override
  String get preferSdhSubtitles => 'SDH хадмал орчуулгыг илүүд үзнэ үү';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Автоматаар сонгохдоо SDH/CC хадмал орчуулгыг эрэмбэлэх.';

  @override
  String get preferTextSubtitles => 'Текст хадмал орчуулга илүүд үзэх';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Зургийн форматаас (PGS, VobSub) илүү текстэд суурилсан хадмал орчуулгыг (SRT, VTT) тэргүүлэн сонгоно.';

  @override
  String get preferExternalSubtitles => 'Гаднын хадмал орчуулга илүүд үзэх';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Дотор нь агуулагдсан замуудаас илүү гаднын хадмал орчуулгын файлуудыг тэргүүлэн сонгоно.';

  @override
  String get rewindSubtitles => 'Богино ухраах үед хадмал харуулах';

  @override
  String get rewindSubtitlesDescription =>
      'Хадмал орчуулга унтарсан үед 30 секунд ба түүнээс бага хугацаагаар ухраахад өмнөх хэсгийг гүйцэтэл харуулна.';

  @override
  String get quickSubtitleToggle => 'Хадмал орчуулга хурдан сэлгэх';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Тоглуулагчийн товчнууд нуугдсан үед Дээш дарах эсвэл удирдлагын CC товчийг богино дарж хадмал орчуулгыг асааж, унтраана. Зам сонгохын тулд CC товчийг удаан дарна уу.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Хадмал орчуулгыг асааж, унтраахын тулд хадмал товчийг товшино уу. Зам сонгохын тулд удаан дарна уу.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Хадмал орчуулгыг асааж, унтраахын тулд C товчийг дарах эсвэл хадмал товч дээр дарна уу. Зам сонгохын тулд товчийг удаан дарна уу.';

  @override
  String get quickSubtitleToggleToast => 'Хадмал орчуулга сэлгэх мэдэгдэл';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Хадмал орчуулгыг хурдан сэлгэх үед товч мэдэгдэл харуулах.';

  @override
  String get playerSubtitlesOff => 'Хадмал: Унтраалттай';

  @override
  String playerSubtitlesOn(String track) {
    return 'Хадмал: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Хадмал орчуулга байхгүй';

  @override
  String get webDiagnostics => 'Вэб оношлогоо';

  @override
  String get webDiagnosticsTitle => 'Moonfin Вэб оношилгоо';

  @override
  String get webDiagnosticsIntro =>
      'Энэ хуудсыг хөтчийн холболтын асуудлыг оношлоход ашиглана уу (CORS, холимог контент болон нээлтийн тохиргоо).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Холимог агуулгын алдаа илэрсэн';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Илэрсэн CORS/Нислэгийн өмнөх алдаа';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin HTTP серверийн URL руу залгахыг оролдож буй HTTPS хуудсыг илрүүллээ. Хөтөчүүд энэ хүсэлтийг таны серверт хүрэхээс өмнө блоклодог.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin хөтчийн түвшний хүсэлтийн алдаа илрүүллээ. Энэ нь ихэвчлэн медиа сервер дээр CORS эсвэл preflight толгой дутуугаас үүсдэг.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Зорилтот URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Дэлгэрэнгүй: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Одоогийн ажиллах орчин';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Схем';

  @override
  String get webDiagnosticsPluginMode => 'Залгаасын горим';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC скан';

  @override
  String get webDiagnosticsForcedServerUrl => 'Албадсан серверийн URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Үндсэн серверийн URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Илрүүлэлтийн прокси URL';

  @override
  String get notConfigured => 'тохируулаагүй';

  @override
  String get webDiagnosticsMixedContent => 'Холимог контент';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Энэ хуудсыг HTTPS-ээр ачаалсан боловч тохируулсан нэг буюу хэд хэдэн URL нь HTTP байна. Хөтчүүд HTTPS хуудсыг HTTP API дуудахыг хориглодог.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Засвар: медиа сервер эсвэл прокси цэгээ HTTPS-ээр нийлүүлнэ үү, эсвэл Moonfin-ийг зөвхөн итгэмжлэгдсэн дотоод сүлжээнд HTTP-ээр ачаална уу.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Одоогийн ажиллах тохиргооноос холимог контентын илэрхий тохиргоо илрээгүй.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS шалгах жагсаалт';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin-д хөтчийн origin-ыг зөвшөөрнө үү.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers-д Authorization, X-Emby-Authorization, X-Emby-Token-ыг оруулна уу.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Дамжуулалт болон гүйлгэх үйлдэлд Content-Range, Accept-Ranges-ыг ил гаргана уу.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight хүсэлтэд 204 буцаана уу.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Толгойн жишээ хэсэг (nginx маягийн)';

  @override
  String get note => 'Тэмдэглэл';

  @override
  String get webDiagnosticsNonWebNote =>
      'Энэ оношилгооны хуудас нь вэб хувилбарт зориулагдсан. Хэрэв та үүнийг өөр платформ дээр харж байгаа бол эдгээр шалгалт хамаарахгүй байж болно.';

  @override
  String get backToServerSelect => 'Сервер сонголт руу буцах';

  @override
  String get signOutAllUsers => 'Бүх хэрэглэгчийг гаргах';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Микрофоны зөвшөөрлийг бүрмөсөн татгалзсан байна. Системийн тохиргооноос идэвхжүүлнэ үү.';

  @override
  String get voiceSearchPermissionRequired =>
      'Дуут хайлтад микрофоны зөвшөөрөл шаардлагатай.';

  @override
  String get voiceSearchNoMatch => 'Ойлгосонгүй. Дахин оролдоно уу.';

  @override
  String get voiceSearchNoSpeechDetected => 'Яриа илрээгүй.';

  @override
  String get voiceSearchMicrophoneError => 'Микрофоны алдаа.';

  @override
  String get voiceSearchNeedsInternet => 'Дуут хайлтад интернэт шаардлагатай.';

  @override
  String get voiceSearchServiceBusy =>
      'Дуут үйлчилгээ завгүй байна. Дахин оролдоно уу.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Микрофоны зөвшөөрлийг бүрмөсөн татгалзсан байна.';

  @override
  String get microphonePermissionDenied =>
      'Микрофоны зөвшөөрлийг татгалзсан байна.';

  @override
  String get speechRecognitionUnavailable =>
      'Энэ төхөөрөмж дээр яриа таних боломжгүй.';

  @override
  String get openIosRoutePicker => 'iOS-ийн гаралт сонгогчийг нээх';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Энэ төхөөрөмж дээр AirPlay гаралт сонгогч боломжгүй.';

  @override
  String get videos => 'Видеонууд';

  @override
  String get programs => 'Нэвтрүүлгүүд';

  @override
  String get songs => 'Дуунууд';

  @override
  String get photoAlbums => 'Зургийн цомог';

  @override
  String get photos => 'Гэрэл зураг';

  @override
  String get people => 'Хүмүүс';

  @override
  String get recentlyReleasedEpisodes => 'Саяхан гарсан ангиуд';

  @override
  String get watchAgain => 'Дахин үзэх';

  @override
  String get guestAppearances => 'Зочны оролцоо';

  @override
  String get appearancesSeerr => 'Оролцоо (Seerr)';

  @override
  String get crewContributionsSeerr => 'Багийн оролцоо (Seerr)';

  @override
  String get personWebsite => 'Албан ёсны вэбсайт';

  @override
  String get watchWithGroup => 'Бүлгээр үзэх';

  @override
  String get watchPartyGroupSubtitles => 'Бүгдийн хадмал орчуулга';

  @override
  String get watchPartyOwnSubtitles => 'Хүн бүрийн сонголт';

  @override
  String get watchPartyLobby => 'Хүлээлгийн өрөөнд';

  @override
  String get watchPartyUpNextLabel => 'Дараагийнх';

  @override
  String get watchPartyRoomSettings => 'Өрөөний тохиргоо';

  @override
  String get watchPartyCodeOrLink => 'Өрөөний код эсвэл урилгын холбоос';

  @override
  String get watchPartyCopyInvite => 'Урилгын холбоос хуулах';

  @override
  String get watchPartyInviteCopied => 'Урилгын холбоосыг хууллаа';

  @override
  String get watchPartyLetEveryoneVote => 'Бүгдээрээ кинонд санал өгөх';

  @override
  String get watchPartyVoteHelp =>
      'Бүгдийн санал өгөх кинонуудыг нэмээд, хүссэнээ тоглуулна уу. Цувралын ангиудыг та өөрөө сонгоно.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Үзэхийг хүссэн зүйлдээ санал өгнө үү. Зохион байгуулагч нэгийг нь тоглуулна.';

  @override
  String get watchPartySearchMovies => 'Кино хайх';

  @override
  String get watchPartyNoSuggestions => 'Санал өгөх кино одоогоор алга.';

  @override
  String get watchPartySuggested => 'Хамтдаа үзэх санал хураалтад нэмэгдлээ';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count санал',
      one: '$count санал',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Хамтдаа үзэх';

  @override
  String get watchPartyUnavailable =>
      'Энэ серверт Хамтдаа үзэх боломж байхгүй.';

  @override
  String get watchPartyRoomCode => 'Өрөөний код';

  @override
  String get watchPartyStart => 'Хамт үзэх өрөө нээх';

  @override
  String get watchPartyPickTitle =>
      'Контент нээгээд «Хамт үзэх» дээр дарж, бүгдийн үзэх зүйлийг сонгоно уу.';

  @override
  String get watchPartyWaitingForHost =>
      'Зохион байгуулагч контент сонгохыг хүлээж байна.';

  @override
  String get watchPartyShareCode =>
      'Бусад нь Хамтдаа үзэх дэлгэцээсээ энэ кодоор нэгдэнэ.';

  @override
  String get watchPartyReconnecting => 'Дахин холбогдож байна...';

  @override
  String get watchPartyOffline => 'офлайн';

  @override
  String get watchPartyStartForEveryone => 'Бүгдэд эхлүүлэх';

  @override
  String watchPartyResumeAt(String time) {
    return '$time хэсгээс үргэлжлүүлэх';
  }

  @override
  String get watchPartyStartFromBeginning => 'Эхнээс нь эхлүүлэх';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name гишүүний зогссон хэсэг (энд байгаа хүмүүсээс хамгийн бага үзсэн цэг).';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Оролцогчдын хүрсэн хамгийн эхний хэсэг.';

  @override
  String get watchPartyResumeYours =>
      'Таны зогссон хэсэг. Бүгд тэндээс эхэлнэ.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хүн хараахан үзэж эхлээгүй байна.',
      one: '1 хүн хараахан үзэж эхлээгүй байна.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Хүлээлгийн өрөө рүү буцах';

  @override
  String get watchPartyGuestsCanPause =>
      'Зочид тоглуулах, түр зогсоох боломжтой';

  @override
  String get watchPartyEnd => 'Бүгдэд нь дуусгах';

  @override
  String get watchPartyEnded => 'Хамтдаа үзэх дууслаа.';

  @override
  String get watchPartyStaged => 'Хамтдаа үзэхээр сонгогдлоо';

  @override
  String watchPartyUpNext(String title) {
    return 'Дараагийнх: $title';
  }

  @override
  String get watchParties => 'SyncPlay Идэвхжүүлсэн';

  @override
  String get watchPartyStartWith => 'Хамт үзэх өрөөний төрөл';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Чат, хариу үйлдэл болон санал хураалт. Moonbase дээр ажиллана.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin-ийн өөрийнх. Бусад Jellyfin апп дээрх найзууд нэгдэх боломжтой.';

  @override
  String get watchPartyServiceNote =>
      'Та хоёр төрлийн аль ч өрөөнд нэгдэх боломжтой. Энэ нь зөвхөн таны эхлүүлэх төрлийг сонгоно.';

  @override
  String get watchPartyDuringParty => 'Хамтын үзлэгийн үеэр';

  @override
  String get watchPartyChatOverlay => 'Видео дээр чат харуулах';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Шинэ зурвасууд хэдхэн секунд харагдана';

  @override
  String get watchPartyAlerts => 'Хамтдаа үзэх мэдэгдэл';

  @override
  String get watchPartyAlertsSubtitle =>
      'Энэ сервер дээр хэн нэгэн эхлүүлбэл мэдэгдэх';

  @override
  String get watchPartyJoinWithCode => 'Кодоор нэгдэх';

  @override
  String get watchPartyOnThisServer => 'Энэ сервер дээр';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Энэ сервер дээр $count өрөө';
  }

  @override
  String get watchPartyRoomsHint =>
      'Нэгдэхийн тулд танд тухайн контентод хандах эрх байх шаардлагатай. Сүүлийн хүн гарахад өрөө хаагдана.';

  @override
  String get watchPartyRoomsEmpty =>
      'Хамтдаа үзэх боломжтой өрөөнүүд энд харагдана. Код авсан бол «Кодоор нэгдэх»-ийг сонгоно уу.';

  @override
  String get watchPartyPasteHint =>
      'Урилгын холбоосыг энд буулгасан ч болно. Утсан дээр уг холбоос Moonfin-ийг нээж, шууд хамтын үзлэг рүү оруулна.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хүн үзэж байна',
      one: '$count хүн үзэж байна',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Хамтын үзлэг ($name)';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Бүгд удирдана';

  @override
  String get watchPartyVotingNow => 'Юу үзэх талаар санал хурааж байна';

  @override
  String get watchPartyNeedsMoonbase =>
      'Хамт үзэхийн тулд энэ серверт Moonbase шаардлагатай';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Сервер хариуцагчаас Moonbase нэмэлтийг суулгахыг хүснэ үү. Jellyfin дээр SyncPlay үүнгүйгээр ч ажиллана.';

  @override
  String get watchPartyWrongPin => 'PIN код буруу байна. Дахин оролдоно уу.';

  @override
  String get watchPartyTooManyTries =>
      'Хэт олон удаа оролдлоо. Нэг минут хүлээнэ үү.';

  @override
  String get watchPartyFull => 'Хамт үзэх өрөө дүүрсэн байна.';

  @override
  String get watchPartyNoSuchCode => 'Тийм кодтой өрөө олдсонгүй.';

  @override
  String get watchPartyNoAccess =>
      'Тэдний үзэж байгаа контентод танд хандах эрх байхгүй байна.';

  @override
  String get watchPartyRemoved =>
      'Өрөөний эзэн таныг хамт үзэх өрөөнөөс хаслаа.';

  @override
  String get watchPartyYours => 'Таны хамт үзэх өрөө';

  @override
  String get watchPartyInviteHint =>
      'Аль ч чатад буулгана уу. Энэ нь уг сервер дээрх \"Moonfin дээр нээх\" товчтой хуудсыг нээнэ.';

  @override
  String get watchPartySendInvite => 'Урилга илгээх';

  @override
  String get watchPartyScanInvite =>
      'Утсаараа уншуулж урилгын холбоосыг аваад, тэндээсээ илгээнэ үү. Эсвэл зүгээр л кодоо хуваалцана уу.';

  @override
  String get watchPartyStartsTogether =>
      'Тоглуулалт бүх оролцогчийн тоглуулагчийг дээд тал нь 10 секунд хүлээгээд 3, 2, 1 гэж тоолж эхэлнэ.';

  @override
  String get watchPartyStatusInSync => 'Синхрон';

  @override
  String get watchPartyStatusCatchingUp => 'Гүйцэж байна';

  @override
  String get watchPartyStatusBuffering => 'Ачаалж байна';

  @override
  String get watchPartyStatusNotWatching => 'Үзэхгүй байна';

  @override
  String get watchPartyStatusReady => 'Бэлэн';

  @override
  String get watchPartyStatusJoining => 'Нэгдэж байна';

  @override
  String get watchPartyHost => 'Зохион байгуулагч';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name гишүүний тоглуулагчийг хүлээж байна';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тоглуулагчийг хүлээж байна',
      one: '$count тоглуулагчийг хүлээж байна',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return '$seconds секундийн дараа шууд эхэлнэ';
  }

  @override
  String get watchPartyStartingTogether => 'Хамтдаа эхэлж байна';

  @override
  String watchPartyToastPaused(String name) {
    return '$name түр зогсоолоо';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name үргэлжлүүллээ';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time хэсэг рүү шилжлээ';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name нэгдлээ';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name гарлаа';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name $title бүтээл рүү шилжлээ';
  }

  @override
  String get watchPartyToastYouAreHost => 'Та одоо зохион байгуулагч боллоо';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name одоо зохион байгуулагч боллоо';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Одоо бүгд тоглуулалтыг удирдаж болно';

  @override
  String get watchPartyToastHostControls =>
      'Одоо зөвхөн зохион байгуулагч тоглуулалтыг удирдана';

  @override
  String get watchPartyOnlyHostControls =>
      'Зөвхөн зохион байгуулагч тоглуулалтыг удирдах боломжтой.';

  @override
  String get watchPartyToastReconnecting => 'Өрөөнд дахин холбогдож байна...';

  @override
  String get watchPartyToastReconnected => 'Өрөөндөө буцаж холбогдлоо';

  @override
  String watchPartyToastEnded(String name) {
    return '$name хамтын үзлэгийг дуусгалаа';
  }

  @override
  String get watchPartyChat => 'Чат';

  @override
  String get watchPartySendToParty => 'Өрөөнд илгээх';

  @override
  String get watchPartyBackToClose => 'Буцах товч дарж хаана';

  @override
  String get watchPartyType => 'Төрөл';

  @override
  String get watchPartyReplyHaha => 'Хаха';

  @override
  String get watchPartyReplyNoWay => 'Үгүй байлгүй дээ';

  @override
  String get watchPartyReplyPausePlease => 'Түр зогсооно уу';

  @override
  String get watchPartyReplyBrb => 'Одоохон ирье';

  @override
  String get watchPartyReplyAgain => 'Дахиад!';

  @override
  String get watchPartyReactionLove => 'Хайр';

  @override
  String get watchPartyReactionHaha => 'Хаха';

  @override
  String get watchPartyReactionWow => 'Хөөх';

  @override
  String get watchPartyReactionSad => 'Гунигтай';

  @override
  String get watchPartyReactionFire => 'Гал';

  @override
  String get watchPartyReactionPopcorn => 'Попкорн';

  @override
  String get watchPartyMakeHost => 'Хөтлөгч болгох';

  @override
  String get watchPartyEveryoneControls => 'Бүгд тоглуулалтыг удирдаж болно';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Хэн ч тоглуулах, түр зогсоох, алгасах боломжтой';

  @override
  String get watchPartyRoomPin => 'Өрөөний PIN';

  @override
  String get watchPartyRoomPinHint => 'Нэгдэхээс өмнө PIN асуух';

  @override
  String get watchPartyPinDigits => '4-8 оронтой тоо';

  @override
  String get watchPartyLeave => 'Гарах';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Гарах · $name удирдана';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name хамт үзэх өрөө нээлээ';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count хүн хүлээлгийн өрөөнд байна',
      one: '$title · $count хүн хүлээлгийн өрөөнд байна',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Нүүр хуудасны Хамт үзэх хэсгийн эхэнд байна';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Энэ урилга таны хараахан нэмээгүй байгаа $address серверт хамаарна. Нэгдэхийн тулд нэмээд нэвтэрнэ үү.';
  }

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Хөтчөөр нээх';

  @override
  String get achievementBadges => 'Амжилтын тэмдгүүд';

  @override
  String get achievementBadgesSubtitle =>
      'Үзсэнээсээ цуглуулах тэмдэг, чансаа, даалгаврууд';

  @override
  String get achievementsBadges => 'Тэмдгүүд';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total тэмдгээс $unlocked';
  }

  @override
  String get achievementsUnlockToasts => 'Нээсэн тэмдгийн мэдэгдэл';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Тэмдэг нээхэд мэдэгдэл харуулах';

  @override
  String get achievementsUnlockedNotification => 'Амжилт нээгдлээ';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count амжилт нээгдлээ',
      one: '$count амжилт нээгдлээ',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count бусад';
  }

  @override
  String get achievementsQuests => 'Даалгаврууд';

  @override
  String achievementsQuestCount(int count) {
    return '$count дууссан';
  }

  @override
  String get achievementsLeaderboard => 'Тэргүүлэгчдийн самбар';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Энэ серверийн бусад хэрэглэгчидтэй харьцуулсан үзүүлэлт';

  @override
  String get achievementsRecap => 'Тойм';

  @override
  String get achievementsRecapSubtitle => 'Таны саяхан үзсэн бүтээлүүд';

  @override
  String get achievementsLibraryCompletion => 'Сангийн явц';

  @override
  String achievementsLibraryCount(int count) {
    return '$count сан';
  }

  @override
  String achievementsScore(int score) {
    return '$score оноо';
  }

  @override
  String get achievementsScoreLabel => 'Оноо';

  @override
  String get achievementsTopRank => 'Дээд чансаанд хүрлээ';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier зэрэглэлд хүрэхэд $points оноо дутуу';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days дараалсан өдөр';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Дээд амжилт: $days өдөр';
  }

  @override
  String get achievementsShowcase => 'Онцлох тэмдгүүд';

  @override
  String get achievementsUnlocked => 'Тайлагдсан';

  @override
  String get achievementsLocked => 'Түгжээтэй';

  @override
  String get achievementsNothingHere => 'Одоогоор энд юу ч алга.';

  @override
  String get achievementsHiddenBadge => 'Нууц амжилт';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Нээгдсэн: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points оноо';
  }

  @override
  String get achievementsDailyQuests => 'Өдөр бүр';

  @override
  String get achievementsWeeklyQuests => 'Долоо хоног бүр';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Өдрийн даалгавруудыг солих';

  @override
  String get achievementsRerollWeekly => 'Долоо хоногийн даалгавруудыг солих';

  @override
  String get achievementsRerollOffer => 'Энэ багцыг өөр багцаар солих';

  @override
  String get achievementsRerollSpentDaily =>
      'Өнөөдөр ашигласан, шөнө дунд UTC цагаар сэргэнэ';

  @override
  String get achievementsRerollSpentWeekly =>
      'Энэ долоо хоногт ашигласан, даваа гарагт UTC цагаар сэргэнэ';

  @override
  String get achievementsRerollConfirm => 'Эдгээр даалгаврыг солих уу?';

  @override
  String get achievementsRerollConfirmBody =>
      'Танд өдөрт нэг, долоо хоногт нэг дахин солих эрх байдаг бөгөөд энэ үйлдэл уг эрхийг ашиглана.';

  @override
  String get achievementsRerollFailed =>
      'Тэдгээр даалгаврыг дахин сольж чадсангүй.';

  @override
  String get achievementsSuggested => 'Үзэхэд санал болгох зүйлс';

  @override
  String get achievementsNoSuggestions =>
      'Энэ тэмдгийн хувьд санал болгох зүйл алга.';

  @override
  String get achievementsProgressLabel => 'Явц';

  @override
  String get achievementsLoadout => 'Тоноглол';

  @override
  String get achievementsLoadoutSubtitle =>
      'Зарцуулах оноо болон таны өсгөгчүүд';

  @override
  String get achievementsAppearance => 'Харагдах байдал';

  @override
  String get achievementsAppearanceSubtitle =>
      'Профайл дээрх таны аватар ба цол';

  @override
  String get achievementsAvatars => 'Аватарууд';

  @override
  String get achievementsTitles => 'Гарчиг';

  @override
  String get achievementsEquipped => 'Ашиглаж буй';

  @override
  String get achievementsOwned => 'Эзэмшсэн';

  @override
  String achievementsEarnedAt(int score) {
    return 'Нийт $score оноонд хүрэхэд авна';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Энэ серверт ашиглах аватар эсвэл цол байхгүй байна.';

  @override
  String get achievementsAppearanceFailed =>
      'Профайлын харагдах байдлыг өөрчилж чадсангүй.';

  @override
  String get achievementsPowerUps => 'Хүч нэмэгдүүлэгч';

  @override
  String get achievementsStats => 'Үзүүлэлтүүд';

  @override
  String get achievementsStatsSubtitle =>
      'Таны дээд амжилтууд болон серверийн үзүүлэлтүүд';

  @override
  String get achievementsStatsWatched => 'Үзсэн';

  @override
  String get achievementsStatsBests => 'Дээд амжилтууд';

  @override
  String get achievementsStatsHabits => 'Зуршил';

  @override
  String get achievementsStatsVariety => 'Олон талт байдал';

  @override
  String get achievementsStatsServer => 'Энэ сервер';

  @override
  String get achievementsStatsClock => 'Таны үздэг цаг';

  @override
  String get achievementsStatItems => 'Үзсэн бүтээл';

  @override
  String get achievementsStatMovies => 'Үзсэн кинонууд';

  @override
  String get achievementsStatSeries => 'Дуусгасан цуврал';

  @override
  String get achievementsStatHours => 'Үзсэн цаг';

  @override
  String get achievementsStatDays => 'Үзсэн өдрүүд';

  @override
  String get achievementsStatRewatches => 'Дахин үзэлт';

  @override
  String get achievementsStatBestWatchStreak => 'Дараалан үзсэн дээд амжилт';

  @override
  String get achievementsStatBestLoginStreak =>
      'Дараалан нэвтэрсэн дээд амжилт';

  @override
  String get achievementsStatMostEpisodes => 'Өдөрт үзсэн хамгийн олон анги';

  @override
  String get achievementsStatMostMovies => 'Өдөрт үзсэн хамгийн олон кино';

  @override
  String get achievementsStatLongestItem => 'Хамгийн урт нэг бүтээл';

  @override
  String get achievementsStatBestCombo => 'Шилдэг комбо';

  @override
  String get achievementsStatLateNight => 'Шөнө оройн үзэлт';

  @override
  String get achievementsStatEarlyMorning => 'Өглөө эрт үзсэн удаа';

  @override
  String get achievementsStatWeekend => 'Амралтын өдрийн үзэлтүүд';

  @override
  String get achievementsStatDaysSignedIn => 'Нэвтэрсэн өдрүүд';

  @override
  String get achievementsStatLibraries => 'Зочилсон сан';

  @override
  String get achievementsStatGenres => 'Үзсэн төрөл';

  @override
  String get achievementsStatDecades => 'Үзсэн арван жил';

  @override
  String get achievementsStatCountries => 'Үзсэн орнууд';

  @override
  String get achievementsStatLanguages => 'Үзсэн хэл';

  @override
  String get achievementsStatUsers => 'Хэрэглэгчид';

  @override
  String get achievementsStatBadgesUnlocked => 'Нээгдсэн тэмдгүүд';

  @override
  String get achievementsStatScoreEarned => 'Цуглуулсан оноо';

  @override
  String get achievementsStatCommonBadge => 'Хамгийн түгээмэл тэмдэг';

  @override
  String get achievementsActivity => 'Үйл ажиллагаа';

  @override
  String get achievementsActivitySubtitle =>
      'Сервер дээр саяхан нээгдсэн зүйлс';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user «$badge» тэмдгийг нээлээ';
  }

  @override
  String get achievementsShop => 'Дэлгүүр';

  @override
  String get achievementsShopSubtitle => 'Оноогоо нэмэлт бонуст зарцуулах';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Одоогоор худалдаанд юу ч алга.';

  @override
  String get achievementsBuyConfirm => 'Үүнийг худалдаж авах уу?';

  @override
  String get achievementsBuyConfirmBody =>
      'Энэ нь таны онооны сангаас шууд хасагдана.';

  @override
  String get achievementsBuyFailed => 'Үүнийг худалдан авч чадсангүй.';

  @override
  String get achievementsScoreBank => 'Үлдэгдэл оноо';

  @override
  String get achievementsBoost => 'XP өсгөгч';

  @override
  String get achievementsBoostBody =>
      'Нэг цагийн турш оноог хоёр дахин нэмнэ. Дахин ашиглавал хугацаа шинээр эхэлнэ.';

  @override
  String get achievementsDoubleCredit => 'Давхар оноо';

  @override
  String get achievementsDoubleCreditBody =>
      'Таны дараагийн дуусгах зүйл тэмдэг авахад хоёр дахин тооцогдоно.';

  @override
  String get achievementsStreakFreeze => 'Дараалсан өдрийн хамгаалалт';

  @override
  String get achievementsStreakFreezeBody =>
      'Өнжсөн нэг өдрийг нөхнө. Зөвхөн нэгийг нөөцлөх боломжтой.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байна',
      one: '1 байна',
      zero: 'Байхгүй',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Одоо идэвхтэй';

  @override
  String get achievementsUsePowerUp => 'Энэ хүч нэмэгдүүлэгчийг ашиглах уу?';

  @override
  String get achievementsUsePowerUpBody =>
      'Баталгаажуулмагц шууд зарцуулагдана.';

  @override
  String get achievementsPowerUpFailed =>
      'Тухайн нэмэлт хүчийг ашиглаж чадсангүй.';

  @override
  String get achievementsHours => 'Цаг';

  @override
  String get achievementsStreak => 'Дараалсан өдөр';

  @override
  String get achievementsPeriodWeek => 'Долоо хоног';

  @override
  String get achievementsPeriodMonth => 'Сар';

  @override
  String get achievementsPeriodYear => 'Жил';

  @override
  String achievementsDaysWatched(int count) {
    return '$count өдөр үзсэн';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count тэмдэг авсан';
  }

  @override
  String get achievementsTopDirectors => 'Хамгийн их үзсэн найруулагчид';

  @override
  String get achievementsTopActors => 'Хамгийн их үзсэн жүжигчид';

  @override
  String get achievementsLoadFailed => 'Таны амжилтуудыг ачаалж чадсангүй.';

  @override
  String get friends => 'Найзууд';

  @override
  String get friendsSubtitle =>
      'Энэ сервер дээр хэн онлайн байгааг харж, хүмүүстэй чатлах';

  @override
  String get friendsShowButton => 'Найзууд товч харуулах';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges нэмэлтийн найзууд болон чат';

  @override
  String get friendsMessages => 'Зурвасууд';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уншаагүй зурвас',
      one: '1 уншаагүй зурвас',
      zero: 'Уншаагүй зурвас алга',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Найзын хүсэлтүүд';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хүсэлт хүлээгдэж байна',
      one: '1 хүсэлт хүлээгдэж байна',
      zero: 'Хүлээгдэж буй хүсэлт алга',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Найз нэмэх';

  @override
  String get friendsAddSubtitle => 'Энэ серверээс хүмүүс олох';

  @override
  String get friendsPrivacy => 'Нууцлал';

  @override
  String get friendsPrivacySubtitle => 'Таны найзуудын харж болох мэдээлэл';

  @override
  String get friendsOnline => 'Онлайн';

  @override
  String get friendsOffline => 'Офлайн';

  @override
  String get friendsNone =>
      'Одоогоор найз алга. Энд харахын тулд энэ серверээс хүмүүс нэмнэ үү.';

  @override
  String friendsWatching(String title) {
    return '$title үзэж байна';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Сүүлд үзсэн: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Сүүлд идэвхтэй: $time';
  }

  @override
  String get friendsLoadFailed =>
      'Үүнийг ачаалж чадсангүй. Холболтоо шалгаад дахин оролдоно уу.';

  @override
  String get friendsActionFailed =>
      'Амжилтгүй боллоо. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String get friendsIncoming => 'Таны хариуг хүлээж буй';

  @override
  String get friendsOutgoing => 'Таны илгээсэн';

  @override
  String get friendsNoRequests => 'Найзын хүсэлт алга.';

  @override
  String get friendsAccept => 'Зөвшөөрөх';

  @override
  String get friendsDecline => 'Татгалзах';

  @override
  String get friendsCancelRequest => 'Хүсэлт цуцлах';

  @override
  String friendsRequestFrom(String name) {
    return '$name тантай найз болохыг хүсэж байна';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name-д илгээсэн хүсэлтээ цуцлах уу?';
  }

  @override
  String get friendsSearchHint => 'Хүн хайх';

  @override
  String get friendsNoMatches => 'Ийм нэртэй хүн олдсонгүй.';

  @override
  String friendsRequestSent(String name) {
    return '$name хэрэглэгчид хүсэлт илгээлээ';
  }

  @override
  String get friendsSendRequest => 'Найзаар нэмэх';

  @override
  String get friendsSendMessage => 'Мессеж илгээх';

  @override
  String friendsOpenItem(String title) {
    return '$title нээх';
  }

  @override
  String get friendsRemove => 'Найзаас хасах';

  @override
  String friendsRemoveBody(String name) {
    return '$name хэрэглэгчийг найзаасаа хасах уу? Дараа нь дахин нэмж болно.';
  }

  @override
  String get friendsBlock => 'Хаах';

  @override
  String get friendsUnblock => 'Блок тайлах';

  @override
  String friendsBlockBody(String name) {
    return '$name хэрэглэгчийг хаах уу? Та хоёр бие бие рүүгээ шууд зурвас илгээх боломжгүй болно. Хамтын бүлэг чатууд нээлттэй хэвээр үлдэнэ.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name хэрэглэгчийн блокыг тайлах уу?';
  }

  @override
  String get friendsBlocked => 'Хаасан хэрэглэгчид';

  @override
  String friendsProfileHidden(String name) {
    return '$name профайлаа нууцалсан байна.';
  }

  @override
  String get friendsAppearOffline => 'Офлайн харагдах';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Найзуудад та үргэлж офлайн харагдана';

  @override
  String get friendsHideNowPlaying => 'Үзэж байгаагаа нуух';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Найзууд таныг онлайн гэж харах боловч юу үзэж байгааг тань харахгүй';

  @override
  String get friendsHideLastWatched => 'Сүүлд үзсэнээ нуух';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Офлайн байх үед тань найзууд таны хамгийн сүүлд юу үзсэнийг харахгүй';

  @override
  String get friendsMessageNotifications => 'Зурвасын мэдэгдэл';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Найз тань мессеж бичихэд баннер харуулах';

  @override
  String get friendsMuteDuringPlayback => 'Тоглуулах үед мэдэгдэл хаах';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Видео үзэх эсвэл тоглоом тоглох үед зурвасын мэдэгдэл харуулахгүй';

  @override
  String get friendsSaveFailed => 'Таны тохиргоог хадгалж чадсангүй.';

  @override
  String get chatNew => 'Шинэ зурвас';

  @override
  String get chatNewSubtitle => 'Найзтайгаа чат эхлүүлэх';

  @override
  String get chatNewGroup => 'Шинэ бүлэг';

  @override
  String get chatNewGroupSubtitle => 'Хэд хэдэн найзтайгаа зэрэг чатлах';

  @override
  String get chatNone => 'Одоогоор зурвас алга.';

  @override
  String get chatYou => 'Та';

  @override
  String chatYouSaid(String text) {
    return 'Та: $text';
  }

  @override
  String get chatPhoto => 'Зураг';

  @override
  String get chatEmoji => 'Эможи';

  @override
  String get chatEmojiSearch => 'Эможи хайх';

  @override
  String get chatNoRecentEmoji => 'Саяхан ашигласан эможи алга';

  @override
  String get chatViewPhoto => 'Зураг харах';

  @override
  String get chatHint => 'Зурвас бичих';

  @override
  String get chatAttach => 'Зураг илгээх';

  @override
  String get chatEdited => 'зассан';

  @override
  String get chatSeen => 'Харсан';

  @override
  String get chatSent => 'Илгээсэн';

  @override
  String get chatEditing => 'Зурвас засаж байна';

  @override
  String get chatMessageOptions => 'Зурвасын сонголт';

  @override
  String get chatDeleteBody => 'Энэ зурвасыг хүн бүрд устгах уу?';

  @override
  String get chatClear => 'Харилцан яриаг цэвэрлэх';

  @override
  String get chatClearBody => 'Энэ чатын бүх зурвасыг оролцогч бүрд устгах уу?';

  @override
  String get chatGroupInfo => 'Бүлгийн мэдээлэл';

  @override
  String get chatGroupName => 'Бүлгийн нэр';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гишүүн',
      one: '1 гишүүн',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Эзэмшигч';

  @override
  String get chatAdmin => 'Админ';

  @override
  String get chatMakeAdmin => 'Админ болгох';

  @override
  String get chatRemoveAdmin => 'Админ эрх хасах';

  @override
  String get chatRemoveMember => 'Бүлгээс хасах';

  @override
  String get chatAddMember => 'Хүн нэмэх';

  @override
  String get chatNobodyToAdd => 'Нэмэх хүн үлдсэнгүй.';

  @override
  String get chatLeave => 'Бүлгээс гарах';

  @override
  String get chatLeaveBody =>
      'Энэ бүлгээс гарах уу? Дахин нэгдэхийн тулд хэн нэгэн таныг буцааж нэмэх шаардлагатай.';

  @override
  String get chatCreate => 'Бүлэг үүсгэх';

  @override
  String get chatPickMembers => 'Хамгийн багадаа хоёр найз сонгоно уу';

  @override
  String chatNewMessageFrom(String name) {
    return 'Шинэ зурвас: $name';
  }

  @override
  String get chatImageTooLarge => 'Энэ зураг 8 MB-аас том байна.';

  @override
  String get chatImageUnsupported =>
      'Зөвхөн PNG, JPEG, GIF болон WebP зураг илгээх боломжтой.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Энэ платформ дээр суулгагдсан хөтөч боломжгүй.';

  @override
  String get adminRestartServerConfirmation =>
      'Серверийг дахин эхлүүлэхдээ итгэлтэй байна уу?';

  @override
  String get adminShutdownServerConfirmation =>
      'Серверийг унтраахдаа итгэлтэй байна уу? Та үүнийг гараар дахин эхлүүлэх шаардлагатай болно.';

  @override
  String get internal => 'Дотоод';

  @override
  String get idle => 'Сул';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Хэрэглэгч олдсонгүй';

  @override
  String get adminNoUsersMatchSearch => 'Таны хайлтад тохирох хэрэглэгч алга';

  @override
  String get adminNoDevicesFound => 'Төхөөрөмж олдсонгүй';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Одоогийн шүүлтүүрт тохирох төхөөрөмж алга';

  @override
  String get remoteAccess => 'Алсын хандалт';

  @override
  String get localOnly => 'Зөвхөн дотоод';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Медиа аналитикийг ачаалж чадсангүй';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Бүх медиа сангийн нэгдсэн аналитик.';

  @override
  String get analyticsTopArtists => 'Шилдэг уран бүтээлчид';

  @override
  String get analyticsTopAuthors => 'Шилдэг зохиолчид';

  @override
  String get analyticsTopContributors => 'Шилдэг оролцогчид';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Сан',
      one: '1 Сан',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Энэ сонголтод индексжүүлсэн медиагийн нийлбэр хараахан байхгүй байна.';

  @override
  String get analyticsLibraryDetails => 'Сангийн дэлгэрэнгүй';

  @override
  String get analyticsLibraryBreakdown => 'Сангийн задаргаа';

  @override
  String get analyticsNoLibrariesAvailable => 'Боломжтой сан байхгүй байна.';

  @override
  String get analyticsLibraryShare => 'Сан тус бүр дэх контентын хувь';

  @override
  String get analyticsTopRating => 'Хамгийн түгээмэл үнэлгээ';

  @override
  String get analyticsTypicalRuntime => 'Ердийн үргэлжлэх хугацаа';

  @override
  String analyticsShareOfItems(String percent) {
    return 'Нийт контентын $percent%';
  }

  @override
  String get adminServerAdministrationTitle => 'Серверийн удирдлага';

  @override
  String get adminServerPathData => 'Өгөгдөл';

  @override
  String get adminServerPathImageCache => 'Зургийн кэш';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Логууд';

  @override
  String get adminServerPathMetadata => 'Мета өгөгдөл';

  @override
  String get adminServerPathTranscode => 'Хөрвүүлэлт';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Энэ сервер серверийн зам буцаасангүй.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ашигласан';
  }

  @override
  String get userActivity => 'Хэрэглэгчийн үйл ажиллагаа';

  @override
  String get systemEvents => 'Системийн үйл явдал';

  @override
  String get needsAttention => 'Анхаарал шаардлагатай';

  @override
  String get homeVideos => 'Гэрийн видео';

  @override
  String get mixedContent => 'Холимог контент';

  @override
  String get homeVideosAndPhotos => 'Гэрийн видео ба гэрэл зураг';

  @override
  String get mixedMoviesAndShows => 'Холимог кино ба цуврал';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Бичлэг олдсонгүй';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension архиваас зургийн хуудас олдсонгүй.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Суулгагдсан дүрслэгч алдаа гаргалаа ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB дүрслэгч алдаа гаргалаа ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Уншигчид дотоод файл алга: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri-аас номын өгөгдөл нээх үед HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable => 'Уншиж болох номын цэг байхгүй';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Дэмжигдээгүй комик архивын формат: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Энэ платформ дээр CBR задлах залгаас боломжгүй.';

  @override
  String get failedToExtractCbrArchive => '.cbr архивыг задалж чадсангүй.';

  @override
  String get cb7ExtractionUnavailable =>
      'Энэ платформ дээр CB7 задлалт боломжгүй.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Энэ платформ дээр CB7 задлах залгаас боломжгүй.';

  @override
  String get autoHdrSwitching => 'Автомат HDR шилжилт';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR видео тоглуулахад HDR-ийг автоматаар идэвхжүүлж, гарахад дэлгэцийн горимыг сэргээнэ.';

  @override
  String get whenFullscreen => 'Бүрэн дэлгэцэд байхад';

  @override
  String get changeArtwork => 'Зургийг солих';

  @override
  String get missing => 'Дутуу';

  @override
  String get clearAllArtworkButton => 'Бүх зургийг цэвэрлэх үү?';

  @override
  String get clearAllArtworkWarning =>
      'Татсан бүх зургийг цэвэрлэхдээ итгэлтэй байна уу?';

  @override
  String get confirmClear => 'Цэвэрлэхийг баталгаажуулах';

  @override
  String confirmClearMessage(String itemType) {
    return 'Энэ $itemType-ийг цэвэрлэхдээ итгэлтэй байна уу?';
  }

  @override
  String get uploadButton => 'Байршуулах уу?';

  @override
  String get resolutionLabel => 'Нягтрал: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Зөвхөн интерфейсийн хэл дээрх зургийг харуулах';

  @override
  String get confirmClearAll => 'Бүгдийг цэвэрлэхийг баталгаажуулах';

  @override
  String get imageUploadSuccess => 'Зургийг амжилттай байршууллаа!';

  @override
  String imageUploadFailed(String error) {
    return 'Зураг байршуулж чадсангүй: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Зураг тохируулж чадсангүй: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Зураг устгаж чадсангүй: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Бүх зургийг цэвэрлэж чадсангүй: $error';
  }

  @override
  String get yes => 'Тийм';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Дэвсгэр зураг';

  @override
  String get bannerCategory => 'Баннер';

  @override
  String get logoCategory => 'Лого';

  @override
  String get thumbnailCategory => 'Товч зураг';

  @override
  String get artCategory => 'Арт';

  @override
  String get discArtCategory => 'Дискний арт';

  @override
  String get screenshotCategory => 'Дэлгэцийн зураг';

  @override
  String get boxCoverCategory => 'Хайрцгийн нүүр';

  @override
  String get boxRearCoverCategory => 'Хайрцгийн ар тал';

  @override
  String get menuArtCategory => 'Цэсний арт';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'дэвсгэр зураг';

  @override
  String get confirmItemBanner => 'баннер';

  @override
  String get confirmItemLogo => 'лого';

  @override
  String get confirmItemThumbnail => 'товч зураг';

  @override
  String get confirmItemArt => 'арт';

  @override
  String get confirmItemDiscArt => 'дискний арт';

  @override
  String get confirmItemScreenshot => 'дэлгэцийн зураг';

  @override
  String get confirmItemBoxCover => 'хайрцгийн нүүр';

  @override
  String get confirmItemBoxRearCover => 'хайрцгийн ар тал';

  @override
  String get confirmItemMenuArt => 'цэсний арт';

  @override
  String get resolutionAll => 'Бүгд';

  @override
  String get resolutionHigh => 'Өндөр (1080p+)';

  @override
  String get resolutionMedium => 'Дунд (720p)';

  @override
  String get resolutionLow => 'Бага (<720p)';

  @override
  String get sources => 'Эх сурвалж';

  @override
  String get audiobookChapters => 'Бүлгүүд';

  @override
  String get audiobookBookmarks => 'Хавчуургууд';

  @override
  String get audiobookNotes => 'Тэмдэглэл';

  @override
  String get audiobookQueue => 'Дараалал';

  @override
  String get audiobookTimeline => 'Цагийн шугам';

  @override
  String get audiobookTimelineEmpty => 'Цагийн шугам хоосон байна';

  @override
  String get audiobookFocusedTimeline => 'Төвлөрсөн цагийн шугам';

  @override
  String get audiobookFullTimeline => 'Бүрэн он дараалал';

  @override
  String get audiobookExportBookmarks => 'Хавчуургыг экспортлох';

  @override
  String get audiobookExportNotes => 'Тэмдэглэлийг экспортлох';

  @override
  String get audiobookExportAll => 'Бүгдийг экспортлох';

  @override
  String audiobookExportSuccess(String path) {
    return '$path руу экспортлолоо';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Экспорт амжилтгүй боллоо: $error';
  }

  @override
  String get audiobookLyrics => 'Дууны үг';

  @override
  String get audiobookAddBookmark => 'Хавчуурга нэмэх';

  @override
  String get audiobookAddNote => 'Тэмдэглэл нэмэх';

  @override
  String get audiobookEditNote => 'Тэмдэглэл засах';

  @override
  String get audiobookNoteHint => 'Энэ агшинд тэмдэглэл бичих';

  @override
  String get audiobookSleepTimer => 'Унтах таймер';

  @override
  String get audiobookSleepOff => 'Унтраах';

  @override
  String get audiobookSleepEndOfChapter => 'Бүлгийн төгсгөл';

  @override
  String get audiobookSleepCustom => 'Захиалгат';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining үлдсэн';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      one: '1 мин',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Тоглуулах хурд';

  @override
  String get audiobookRemainingTime => 'Үлдсэн';

  @override
  String get audiobookElapsedTime => 'Өнгөрсөн';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$secondsс ухраах';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$secondsс урагшлуулах';
  }

  @override
  String get audiobookPreviousChapter => 'Өмнөх бүлэг';

  @override
  String get audiobookNextChapter => 'Дараагийн бүлэг';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total-аас $current-р бүлэг';
  }

  @override
  String get audiobookNoChapters => 'Бүлэг байхгүй';

  @override
  String get audiobookNoBookmarks => 'Одоогоор хавчуурга байхгүй';

  @override
  String get audiobookNoNotes => 'Одоогоор тэмдэглэл байхгүй';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position-д хавчуурга нэмлээ';
  }

  @override
  String get audiobookSpeedReset => '1.0x болгож сэргээх';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Хадгалах';

  @override
  String get audiobookCancel => 'Цуцлах';

  @override
  String get audiobookDelete => 'Устгах';

  @override
  String get subtitlePreferencesDescription =>
      'Хадмалын горим, үндсэн хэл, харагдах байдал, дүрслэлийн сонголтыг өөрчилнө.';

  @override
  String get subtitleRendering => 'Хадмалын дүрслэл';

  @override
  String get displayOptions => 'Харуулах сонголтууд';

  @override
  String get releaseDateAscending => 'Гарсан огноо (өсөхөөр)';

  @override
  String get releaseDateDescending => 'Гарсан огноо (буурахаар)';

  @override
  String get groupContributions => 'Оролцоог бүлэглэх';

  @override
  String get groupMultipleRoles => 'Олон дүрийг бүлэглэх';

  @override
  String get libraryWriteAccessWarningTitle => 'Санд бичих эрхийн сануулга';

  @override
  String get libraryWriteAccessHowToFix => 'Үүнийг хэрхэн засах вэ:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Сервер дээрх медиа сангийнхаа хавтсуудад Jellyfin үйлчилгээний хэрэглэгчид (жишээ нь jellyfin эсвэл Docker PUID/PGID) бичих эрх олгоно уу.\n\n2. Эсвэл Jellyfin-ий Хяналтын самбар -> Сангууд руу орж, энэ санг засаад, зургийг Jellyfin-ий дотоод өгөгдлийн санд хадгалахын тулд \'Зургийг медиа хавтсанд хадгалах\' тохиргоог унтраана уу.';

  @override
  String get dismiss => 'Хаах';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Таны \"$libraryName\" сан нь зургийг медиа хавтсанд шууд хадгалахаар тохируулагдсан байна (\'Зургийг медиа хавтсанд хадгалах\' идэвхтэй). Гэвч Jellyfin бичих эрхийг шалгасан бөгөөд энэ хавтсанд файл бичих зөвшөөрөлгүй байна:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin зургийг шинэчилж чадаагүй бололтой. Таны сан нь зургийг медиа хавтсанд шууд хадгалахаар тохируулагдсан байна (\'Зургийг медиа хавтсанд хадгалах\' идэвхтэй). Энэ алдаа нь ихэвчлэн Jellyfin серверийн процесс таны медиа хавтсанд файл бичих зөвшөөрөлгүй үед гардаг.';

  @override
  String get replay => 'Дахин тоглуулах';

  @override
  String get fileInformation => 'Файлын мэдээлэл';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Хэмжээ: $size  •  Формат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Нэмэгдсэн огноо: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Бүх ($count) аудио замыг харуулах';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Бүх ($count) хадмал замыг харуулах';
  }

  @override
  String get checkingDirectPlay => 'Шууд тоглуулах боломжийг шалгаж байна...';

  @override
  String get directPlayCapabilityLabel => 'Шууд тоглуулах боломж: ';

  @override
  String get forced => 'Албадсан';

  @override
  String get transcodeContainerNotSupported =>
      'Тоглуулагч савны форматыг дэмждэггүй.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видео кодек дэмжигдэхгүй.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудио кодек дэмжигдэхгүй.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Хадмалын формат дэмжигдэхгүй (шатаах шаардлагатай).';

  @override
  String get transcodeAudioProfileNotSupported => 'Аудио профайл дэмжигдэхгүй.';

  @override
  String get transcodeVideoProfileNotSupported => 'Видео профайл дэмжигдэхгүй.';

  @override
  String get transcodeVideoLevelNotSupported => 'Видео түвшин дэмжигдэхгүй.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Энэ төхөөрөмж видеоны нягтралыг дэмждэггүй.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Видеоны битийн гүн дэмжигдэхгүй.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Видеоны кадрын давтамж дэмжигдэхгүй.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Файлын битрэйт тоглуулагчийн дамжуулалтын хязгаараас хэтэрсэн.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Видеоны битрэйт дамжуулалтын хязгаараас хэтэрсэн.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Аудионы битрэйт дамжуулалтын хязгаараас хэтэрсэн.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Аудио сувгийн тоо дэмжигдэхгүй.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудио кодек ($codec) шууд дэмжигдэхгүй.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Зөвлөгөө: Хэрэв таны аудио хүлээн авагч эсвэл саундбар $codec дэмждэг бол Аудио тохиргооноос \"Аудио шууд дамжуулалт\"-ыг идэвхжүүлнэ үү.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Аудио сувгийн тоо (${channels}ch) тоглуулагчийн хязгаараас хэтэрсэн байна.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Зөвлөгөө: Аудио тохиргооноос \'Аудио сувгийн дээд тоо\' эсвэл олон сувгийн дууг бууруулан нэгтгэх тохиргоог өөрчилнө үү.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Шууд тоглуулахыг унтраасан тул ASS/SSA хадмал орчуулгыг хөрвүүлэх шаардлагатай.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Зөвлөгөө: Хөрвүүлэхгүйгээр шууд тоглуулахын тулд Тоглуулах тохиргооноос \'ASS/SSA шууд тоглуулах\'-ыг идэвхжүүлнэ үү.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Шууд тоглуулах унтарсан тул PGS хадмал орчуулгыг хөрвүүлэн тоглуулах шаардлагатай.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Зөвлөгөө: Хөрвүүлэхгүйгээр шууд тоглуулахын тулд Тоглуулах тохиргооноос \'PGS шууд тоглуулах\'-ыг идэвхжүүлнэ үү.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Хадмал орчуулгын формат ($codec) шууд дэмжигдэхгүй тул дүрсэнд суулгах шаардлагатай.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Файлын битийн хурд ($fileBitrate) тохируулсан дамжуулалтын хязгаараас ($maxBitrate) давж байна.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Файлын битийн хурд ($fileBitrate) серверт тохируулсан дамжуулалтын хязгаараас ($maxBitrate) хэтэрч байна.';
  }

  @override
  String get transcodeBitrateHint =>
      'Зөвлөгөө: Шууд дамжуулан тоглуулахыг зөвшөөрөхийн тулд Тоглуулах тохиргооноос \'Дамжуулах дээд битийн хурд\'-ыг нэмэгдүүлнэ үү.';

  @override
  String get transcodeResolutionHint =>
      'Зөвлөгөө: Шууд дамжуулан тоглуулахыг зөвшөөрөхийн тулд Тоглуулах тохиргооноос \'Дээд нягтрал\'-ыг нэмэгдүүлнэ үү.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Энэ дэлгэц видеоны динамик хүрээг (жишээ нь: Dolby Vision / HDR) дэмждэггүй.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 сайжруулсан давхаргыг шууд тоглуулахыг идэвхгүй болгосон байна.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Зөвлөгөө: Хэрэв таны дэлгэц дэмждэг бол Тоглуулах тохиргооноос \'Dolby Vision Profile 7 шууд тоглуулах\'-ыг идэвхжүүлнэ үү.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Хэрэглэгчийн тохиргооны дагуу Dolby Vision нөөц горимд хөрвүүлэлтийг илүүд үзэж байна.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Зөвлөгөө: Хөрвүүлэхээс зайлсхийхийн тулд Тоглуулах тохиргооноос \'Dolby Vision нөөц горим\'-ыг \'HDR10-аар тоглуулах\' болгож тохируулна уу.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Холбогдсон дэлгэц HDR эсвэл Dolby Vision дэмждэг талаар мэдээлэл ирүүлэхгүй байна.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Холбогдсон дэлгэцэд Dolby Vision нөөц горимд шаардлагатай HDR10 дэмжлэг байхгүй байна.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Аудио түүвэрлэлтийн давтамж дэмжигдэхгүй.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Аудио битийн гүн дэмжигдэхгүй.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Видеоны лавлагаа кадр (reference frame) тоглуулагчийн хязгаараас хэтэрсэн байна.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфик видео дэмжигдэхгүй.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Interlaced видео дэмжигдэхгүй.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Хоёрдогч аудио урсгалд хөрвүүлэлт шаардлагатай.';

  @override
  String get transcodeDirectPlayError =>
      'Энэ медиа форматад шууд тоглуулах горим дэмжигдэхгүй.';

  @override
  String get sortServerOrder => 'Серверүүдийн эрэмбэ';

  @override
  String get sortAlphabetical => 'Цагаан толгойн дарааллаар';

  @override
  String get sortReleaseAscending => 'Гарсан дараалал (өсөхөөр)';

  @override
  String get sortReleaseDescending => 'Гарсан дараалал (буурахаар)';

  @override
  String get sortCustomDragDrop => 'Захиалгат (чирж буулгах)';

  @override
  String sortCurrent(String option) {
    return 'Эрэмбэ: $option';
  }

  @override
  String get playlistSortOptions => 'Тоглуулах жагсаалтын эрэмбийн сонголт';

  @override
  String playlistSortPill(String sort) {
    return 'Эрэмбэ: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Шүүлтүүр: $filter';
  }

  @override
  String get resetSort => 'Эрэмбийг сэргээх';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode-г дахин үзэх';
  }

  @override
  String get rewatchPlaylist => 'Тоглуулах жагсаалтыг дахин үзэх';

  @override
  String get noSubtitlesFound => 'Хадмал олдсонгүй.';

  @override
  String get adminControls => 'Админы удирдлага';

  @override
  String get impellerRendering => 'Дүрслэлийн хөдөлгүүр (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller бол илүү жигд хөдөлгөөн, бага доголдолтой байхад зориулсан Flutter-ийн орчин үеийн GPU дүрслэгч юм. Зарим ТВ хайрцаг болон хуучин GPU дээр гажилт эсвэл хар дэлгэц үүсгэж болзошгүй; тийм зүйл харвал Унтраах болгоно уу. Автомат нь таны төхөөрөмжид тохирох үндсэн утгыг сонгоно. Хэрэглэхийн тулд Moonfin-ийг дахин эхлүүлнэ үү.';

  @override
  String get impellerAuto => 'Автомат';

  @override
  String get impellerOn => 'Асаах';

  @override
  String get impellerOff => 'Унтраах';

  @override
  String get impellerRestartTitle => 'Дахин эхлүүлэх шаардлагатай';

  @override
  String get impellerRestartMessage =>
      'Дүрслэлийн хөдөлгүүрийг солихын тулд Moonfin дахин эхлэх шаардлагатай. Аппыг одоо хаагаад дахин нээж хэрэглэнэ үү.';

  @override
  String get impellerCloseNow => 'Аппыг одоо хаах';

  @override
  String get adminRefreshLibrary => 'Санг шинэчлэх';

  @override
  String get adminRefreshAllLibraries => 'Бүх санг шинэчлэх';

  @override
  String get adminRepoSortDateOldest => 'Нэмсэн огноо (хуучнаас)';

  @override
  String get adminRepoSortDateNewest => 'Нэмсэн огноо (шинээс)';

  @override
  String get adminRepoSortNameAsc => 'Цагаан толгойн дараалал (А-аас Я)';

  @override
  String get adminRepoSortNameDesc => 'Цагаан толгойн дараалал (Я-гаас А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Серверийн аналитикийг ачаалж байна... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Эх сурвалжтай тааруулах';

  @override
  String get imdbTop250Movies => 'IMDb-ийн шилдэг 250 кино';

  @override
  String get imdbTop250TvShows => 'IMDb-ийн шилдэг 250 ТВ цуврал';

  @override
  String get imdbMostPopularMovies => 'IMDb-ийн хамгийн алдартай кино';

  @override
  String get imdbMostPopularTvShows => 'IMDb-ийн хамгийн алдартай ТВ цуврал';

  @override
  String get imdbLowestRatedMovies => 'IMDb-ийн хамгийн бага үнэлгээтэй кино';

  @override
  String get imdbTopEnglishMovies => 'IMDb-ийн шилдэг үнэлгээтэй англи кино';

  @override
  String get addToWatchlist => 'Үзэх жагсаалтад нэмэх';

  @override
  String get removeFromWatchlist => 'Үзэх жагсаалтаас хасах';

  @override
  String get watchlistUpdateFailed => 'Үзэх жагсаалтыг шинэчилж чадсангүй';

  @override
  String get adminSearchParameters => 'Хайлтын параметрүүд';

  @override
  String get adminCurrentMetadata => 'Одоогийн мета өгөгдөл';

  @override
  String get adminLabelYear => 'Жил';

  @override
  String get adminReplaceImages => 'Одоогийн зургуудыг солих';

  @override
  String get adminBackToSearch => 'Хайлтын шалгуур руу буцах';

  @override
  String get grouping => 'Бүлэглэлт';

  @override
  String get groupByType => 'Төрлөөр бүлэглэх';

  @override
  String get playlistTypes => 'Тоглуулах жагсаалтын төрлүүд';

  @override
  String get playlistTypeVideo => 'Видео';

  @override
  String get playlistTypeMusicVideo => 'Хөгжмийн клип';

  @override
  String get playlistTypeAudio => 'Аудио (Хөгжим)';

  @override
  String get playlistTypeAudiobook => 'Аудио ном';

  @override
  String get playlistTypeBook => 'Ном';

  @override
  String get playlistTypePhoto => 'Зураг';

  @override
  String get playlistTypeMixed => 'Холимог';

  @override
  String get videoPlaylistsSection => 'Видео тоглуулах жагсаалтууд';

  @override
  String get musicVideoPlaylistsSection =>
      'Хөгжмийн клипийн тоглуулах жагсаалтууд';

  @override
  String get audioPlaylistsSection => 'Аудио тоглуулах жагсаалт';

  @override
  String get audiobookPlaylistsSection => 'Аудио номын тоглуулах жагсаалтууд';

  @override
  String get bookPlaylistsSection => 'Номын тоглуулах жагсаалтууд';

  @override
  String get photoPlaylistsSection => 'Зургийн тоглуулах жагсаалтууд';

  @override
  String get mixedPlaylistsSection => 'Холимог тоглуулах жагсаалтууд';

  @override
  String get currentTime => 'Одоогийн цаг';

  @override
  String get playbackTimeDisplay => 'Явцын мөрний цаг';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Тоглуулалтын явцын мөрийн орчимд харуулах цагийн тэмдэглэгээг сонгоно уу.';

  @override
  String get playbackTimeTotal => 'Нийт хугацаа';

  @override
  String get playbackTimeRemaining => 'Үлдсэн хугацаа';

  @override
  String get playbackTimeEndsAt => 'Дуусах цаг';

  @override
  String get playbackTimeElapsed => 'Өнгөрсөн хугацаа';

  @override
  String get playbackTimeVideoSection => 'Видео тоглуулагч';

  @override
  String get playbackTimeMusicSection => 'Хөгжим тоглуулагч';

  @override
  String get playbackTimeSlotDescription =>
      'Энд юу харуулахаа сонгох эсвэл нуух боломжтой.';

  @override
  String get playbackTimeAboveBarLeft => 'Зураасны дээр, зүүн талд';

  @override
  String get playbackTimeAboveBarCenter => 'Зураасны дээр, төвд';

  @override
  String get playbackTimeAboveBarRight => 'Зураасны дээр, баруун талд';

  @override
  String get playbackTimeBelowBarLeft => 'Зураасны доор, зүүн талд';

  @override
  String get playbackTimeBelowBarCenter => 'Зураасны доор, төвд';

  @override
  String get playbackTimeBelowBarRight => 'Зураасны доор, баруун талд';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Хөгжмийн явцын мөрийн баруун талд юу харуулахаа сонгоно уу.';

  @override
  String get groupByTitle => 'Бүлэглэх';

  @override
  String get groupByDecade => 'Арван жил (Он)';

  @override
  String get groupByParentalRating => 'Насны ангилал';

  @override
  String get groupByStudio => 'Студи';

  @override
  String get showAlphabeticalFilters => 'Цагаан толгой харуулах';

  @override
  String get libraryFolderView => 'Хавтасны харагдац';

  @override
  String get personalRatingStyle => 'Хувийн үнэлгээний хэв маяг';

  @override
  String get personalRatingThumbs => 'Таалагдлаа / таалагдсангүй';

  @override
  String get personalRatingStars => '5 од';

  @override
  String get personalRatingNumeric => '10 онооны тоон үнэлгээ';

  @override
  String get personalRatingIntervals => 'Үнэлгээний алхам';

  @override
  String get personalRatingIntervalWhole => 'Бүхэл (1)';

  @override
  String get personalRatingIntervalHalf => 'Хагас (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Дөрөвний нэг (0.25)';

  @override
  String get rate => 'Үнэлэх';

  @override
  String get like => 'Таалагдлаа';

  @override
  String get dislike => 'Таалагдаагүй';

  @override
  String get personalRatingClear => 'Үнэлгээ цэвэрлэх';

  @override
  String get personalRatingRated => 'Үнэлсэн';

  @override
  String get personalRatingMine => 'Миний үнэлгээ';

  @override
  String get personalRatingSaveFailed => 'Үнэлгээг хадгалж чадсангүй';

  @override
  String get increase => 'Нэмэгдүүлэх';

  @override
  String get decrease => 'Бууруулах';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Үзэж буй';

  @override
  String get filterUnreleased => 'Гараагүй';

  @override
  String get filterTrailers => 'Трейлерүүд';

  @override
  String get filterExtras => 'Нэмэлтүүд';

  @override
  String get filterThemeSongs => 'Сэдвийн дуунууд';

  @override
  String get filterThemeVideos => 'Сэдвийн видеонууд';

  @override
  String get source => 'Эх сурвалж';

  @override
  String get years => 'Онууд';

  @override
  String get audioLanguage => 'Аудио хэл';

  @override
  String get subtitleLanguage => 'Хадмал орчуулгын хэл';

  @override
  String get clearFilters => 'Шүүлтүүр цэвэрлэх';

  @override
  String get seerrShortcutsRow => 'Seerr сонирхох';

  @override
  String get seerrReleased => 'Гарсан';

  @override
  String get seerrMinRating => 'Хамгийн бага үнэлгээ';

  @override
  String get seerrMinVotes => 'Хамгийн бага саналын тоо';

  @override
  String get seerrOriginalLanguage => 'Жинхэнэ хэл';

  @override
  String get seerrRuntime => 'Ажиллах цаг';

  @override
  String get seerrStatusReturning => 'Дахин гарах';

  @override
  String get seerrStatusPlanned => 'Төлөвлөсөн';

  @override
  String get seerrStatusInProduction => 'Бүтээгдэж байгаа';

  @override
  String get seerrStatusCanceled => 'Цуцлагдсан';

  @override
  String get seerrStatusPilot => 'Пилот';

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
  String get subtitleHdrSeparate => 'Тусдаа HDR загвар';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR горимд цагаан өнгө SDR горимынхоос хамаагүй тод харагддаг тул энд илүү бүдэг хэв маяг сонговол нүд гялбахаас сэргийлнэ';

  @override
  String get subtitleBold => 'Тод текст';

  @override
  String get subtitleStrokeWidth => 'Текстийн хүрээний зузаан';

  @override
  String get subtitleFont => 'Фонт';

  @override
  String get subtitleFontDescription =>
      'Фонтуудыг анх сонгоход Google Fonts-оос татна';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font фонтыг татаж чадсангүй';
  }

  @override
  String get subtitleShadow => 'Текстийн сүүдэр';

  @override
  String get subtitleShadowIntensity => 'Сүүдрийн эрчим';

  @override
  String get subtitleShadowOffset => 'Сүүдрийн шилжилт';

  @override
  String get subtitleShadowBlur => 'Сүүдрийн бүдгэрэлт';

  @override
  String get scrollSensitivity => 'Гүйлгэх мэдрэмж';

  @override
  String get scrollSensitivitySubtitle =>
      'Хулганы дугуй нэг алхам эргэхэд гүйлгэх зай';

  @override
  String get mediaDetailsAndSpoilers => 'Медиа мэдээлэл ба спойлер';

  @override
  String get openTrailersExternally => 'Трейлерүүдийг гадны аппад нээх';

  @override
  String get openTrailersExternallySubtitle =>
      'Трейлерүүд дотоод тоглуулагчийн оронд YouTube апп эсвэл хөтөч дээр нээгдэнэ';

  @override
  String get hideDetailsMediaDescription => 'Медиа тайлбарыг нуух';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Кино эсвэл ангийн тайлбар текстийг нууна.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Медиа тайлбарын харагдах байдлыг тохируулах';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Янз бүрийн дэлгэрэнгүй хуудсаас медиа тайлбарыг нуух.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Медиа тайлбарын харагдах байдал';

  @override
  String get hideMediaDescriptionMovie => 'Киноны хуудсууд';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Киноны дэлгэрэнгүй хуудасны тайлбарыг нуух';

  @override
  String get hideMediaDescriptionShow => 'Цувралын хуудас';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Цувралын дэлгэрэнгүй хуудасны тайлбарыг нуух';

  @override
  String get hideMediaDescriptionSeason => 'Улирлын хуудас';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Улирлын дэлгэрэнгүй хуудасны тайлбарыг нуух';

  @override
  String get hideMediaDescriptionEpisode => 'Ангийн хуудас';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Ангийн дэлгэрэнгүй хуудас, улирлын ангийн жагсаалт болон тоглуулагчийн самбар дахь тайлбарыг нуух';

  @override
  String get hideMediaDescriptionBoxSet => 'Цуглуулгын хуудас';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Цуглуулга болон багцын хуудасны тайлбарыг нуух';

  @override
  String get detailUseSeriesThumbnails => 'Цувралын жижиг зураг ашиглах';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Сонгодог дэлгэрэнгүй хуудасны бүх жижиг зургийг цувралын жижиг зургаар солих';

  @override
  String get minimalistEpisodeDetails => 'Минималист загварын ангийн мэдээлэл';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Минималист загварын ангийн карт дээр анги бүрийн тайлбар, үргэлжлэх хугацаа болон явцыг харуулна.';

  @override
  String get hideHomeMediaDescription => 'Медиа тайлбарыг нуух';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Кино эсвэл ангийн тайлбар текстийг нууна.';

  @override
  String get hideHomeWatchProgress => 'Үзсэн явцыг нуух';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Үзэж эхэлсэн постерууд дээрх явцын мөрийг нууна.';

  @override
  String get hideHomeUnwatchedCount => 'Үзээгүй ангийн тоог нуух';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Үзээгүй үлдсэн ангийн тоог харуулах тэмдгийг нууна.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Үргэлжлүүлэн үзэх болон Дараагийн анги';

  @override
  String get setupSkip => 'Тохиргоог алгасах';

  @override
  String get setupNavbarQuestion => 'Цэсийн мөрийг хаана байрлуулах вэ?';

  @override
  String get setupMediaBarQuestion =>
      'Нүүр дэлгэцийн дээд хэсэг хэрхэн харагдах вэ?';

  @override
  String get setupHomeRowsQuestion => 'Мөрүүд хэрхэн харагдах вэ?';

  @override
  String get setupDetailQuestion =>
      'Кино эсвэл цувралыг нээхэд хэрхэн харагдах вэ?';

  @override
  String get setupTourQuestion =>
      'Бүгд бэлэн боллоо. Бусад боломжуудтай эндээс танилцаарай.';

  @override
  String get setupPlaybackLanguages => 'Тоглуулах хэлүүд';

  @override
  String get setupOptional => 'Заавал биш';

  @override
  String get setupStyleClassic => 'Сонгодог';

  @override
  String get setupStyleModern => 'Орчин үеийн';

  @override
  String get setupRowsClassicHint =>
      'Авсаархан. Нэг дор дэлгэцэд илүү олон мөр багтана.';

  @override
  String get setupRowsModernHint => 'Доор нь гарчигтай илүү том картууд.';

  @override
  String get setupRowsCarouselHint =>
      'Доор нь дэлгэрэнгүй мэдээллийн том самбартай постерууд.';

  @override
  String get setupDetailClassicHint => 'Бүгдийг нэг дор, төвд нь байрлуулна.';

  @override
  String get setupDetailModernHint =>
      'Кино мэт өнгө төрхтэй, жүжигчид болон нэмэлт контентын табтай.';

  @override
  String get setupStyleSpotlight => 'Онцлох';

  @override
  String get setupDetailSpotlightHint =>
      'Том зураг давамгайлсан бөгөөд жүжигчид болон нэмэлт мэдээллийг хөвөх картаар харуулна.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Дэлгэц дүүрэн, табын оронд хэсгүүдийг дараалуулан харуулна.';

  @override
  String get setupStyleMinimalist => 'Минималист';

  @override
  String get setupDetailMinimalistHint =>
      'Зураг, нэг тоглуулах товч болон ангиуд.';

  @override
  String get setupStyleStage => 'Тайз';

  @override
  String get setupDetailStageHint =>
      'Постер урдаа, доор нь тоглуулах товч, хажууд нь дэлгэрэнгүй мэдээлэл байрлана.';

  @override
  String get setupStylePremiere => 'Нээлтийн үзүүлбэр';

  @override
  String get setupDetailPremiereHint =>
      'Бүтэн дэлгэцийн арын зураг дээр нэр нь голд, бусад бүх мэдээлэл доор нь байрлана.';

  @override
  String get setupStyleQuickLook => 'Хурдан харах';

  @override
  String get setupDetailQuickLookHint =>
      'Байгаа дэлгэц дээр тань тоглуулах болон үндсэн мэдээлэлтэй гулсах самбар нээгдэж, бүрэн хуудас руу нэг даралтаар шилжинэ.';

  @override
  String get setupStyleFrost => 'Царцсан';

  @override
  String get setupDetailFrostHint =>
      'Бүдгэрүүлсэн зураг дээрх шилэн цонхонд нэр нь, товчнуудын доор табууд байрлана.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Гарчгийн дээр гэрэлтсэн табууд, тасалбар хэлбэрийн Тоглуулах товчтой бөгөөд хуудасны хэсэг бүр өөрийн табд байна.';

  @override
  String get marqueeNowShowing => 'Одоо гарч буй';

  @override
  String get marqueeDirectorsWriters => 'Найруулагч, зохиолчид';

  @override
  String get marqueePartOf => 'Багтсан цуглуулга';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'А$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Энэ төхөөрөмжид шууд тоглуулах';

  @override
  String get marqueeEpisodeDetails => 'Ангийн дэлгэрэнгүй';

  @override
  String get marqueeOpenSeason => 'Улирал нээх';

  @override
  String get marqueeNowReading => 'Одоо уншиж буй';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, $number-р ном';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Бүлэг $number/$count';
  }

  @override
  String get marqueePerson => 'Уран бүтээлч';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бүтээлд',
      one: '1 бүтээлд',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Удахгүй гарах';

  @override
  String get marqueeNotInLibrary => 'Таны санд байхгүй';

  @override
  String marqueeRequestedOn(String date) {
    return 'Хүсэлт илгээсэн: $date';
  }

  @override
  String get marqueeArtist => 'Уран бүтээлч';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зүйл',
      one: '1 зүйл',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кино',
      one: '1 кино',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'Таны санд $count байна';
  }

  @override
  String get marqueeDirectPlayNo => 'Энэ төхөөрөмжид хөрвүүлнэ';

  @override
  String get setupNavbarStyleQuestion => 'Доод самбар ямар харагдах вэ?';

  @override
  String get setupTopNavbarStyleQuestion => 'Дээд самбар хэрхэн харагдах вэ?';

  @override
  String get setupSidebarStyleQuestion => 'Хажуугийн цэс хэрхэн харагдах вэ?';

  @override
  String get setupNavbarStyleDockHint =>
      'Таб бүрийн доор нэртэй хөвөгч капсул.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Хайх нь тусдаа товчтой бөгөөд гүйлгэх үед самбар жижгэрнэ.';

  @override
  String get setupNavbarStyleStripHint =>
      'Доод ирмэгийн дагуу бүтэн өргөнөөр байрлах самбар.';

  @override
  String get setupPickALook => 'Загвараа сонгоно уу';

  @override
  String get setupTourMoreHeader => 'Тохиргоонд илүү их боломж бий';

  @override
  String get setupTourBulletRequests => 'Seerr хүсэлтүүд';

  @override
  String get setupTourBulletThemes => 'Тусгай загварууд';

  @override
  String get setupTourBulletDownloads => 'Офлайн таталтууд';

  @override
  String get setupTourBulletMore => 'Мөн өөр олон боломж';

  @override
  String setupStepOf(int current, int total) {
    return 'Алхам $current/$total';
  }

  @override
  String get setupCurrent => 'Одоогийн';

  @override
  String get setupMoonbaseTitle => 'Сервертээ Moonbase нэмэх';

  @override
  String get setupMoonbaseHint =>
      'Moonfin-ий илүү олон боломжийг нээх серверийн үнэгүй нэмэлт';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase нь үнэгүй бөгөөд таны сервер дээр ажиллана. Ингэснээр Moonfin дараах боломжтой болно:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Зөвхөн серверийн админ суулгах боломжтой. Энэ холбоосыг түүнд илгээнэ үү.';

  @override
  String get setupMoonbaseManualSteps =>
      'Сервер дээрээ суулгахын тулд хэд хэдэн алхам хийх шаардлагатай. Бүх заавар энэ холбоос дээр байна.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase суулгаж байна...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase суулгагдлаа. Серверийг дахин эхлүүлэхэд идэвхжих бөгөөд энэ үед одоо тоглож буй бүх зүйл зогсоно.';

  @override
  String get setupMoonbaseRestarting =>
      'Сервер дахин асаж байна. Буцаж асмагц Moonbase идэвхжинэ.';

  @override
  String get moonbaseFeatureSync =>
      'Таны төхөөрөмжүүд дээр синхрончлогдсон тохиргоо';

  @override
  String get moonbaseFeatureRatings => 'Нэмэлт үнэлгээ болон TMDB сэтгэгдэл';

  @override
  String get moonbaseFeatureRows =>
      'Дуртай жагсаалтаасаа үүсгэсэн тусгай мөрүүд';

  @override
  String get moonbaseFeatureGames =>
      'Синхрончлогдсон хадгалалттай ретро тоглоомууд';

  @override
  String get moonbaseFeatureCalendar => 'Удахгүй гарах бүтээлүүдийн хуанли';

  @override
  String get moonbaseFeatureCollections => 'Цуглуулга бүрд өөрийн эрэмбэ';

  @override
  String get moonbaseFeatureMessages => 'Серверийн админаас ирэх зурвасууд';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase суулгаж чадсангүй. $error';
  }

  @override
  String get setupTvHint =>
      'Дээш, доош дарж урьдчилан харах · OK дарж сонгох · Буцах товчийг хоёр дарж алгасах';

  @override
  String get setupNavbarTopHint => 'Дэлгэцийн дээд хэсэгт байрлах табууд.';

  @override
  String get setupNavbarLeftHint =>
      'Зүүн талд байрлах дүрс бүхий нарийн багана.';

  @override
  String get setupNavbarBottomHint =>
      'Эрхий хуруунд хялбар хүрэхээр доод ирмэг дагуу байрлах табууд.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Гарчиг, мэдээлэл, тайлбарыг дээр нь байрлуулсан том зураг.';

  @override
  String get setupMediaBarMakdHint =>
      'Том гарчгийн лого давамгайлсан өргөн зураг.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Бүтээлүүд номын нуруу шиг тавиурт өрөгдөж, онцолсон нь нүүрээрээ харагдана.';

  @override
  String get setupMediaBarGalleryHint =>
      'Онцолсон бүтээл том харагдаж, дараагийн хэд нь хажууд нь эгнэж байрлана.';

  @override
  String get setupMediaBarBannerHint =>
      'Эгнээнүүдийн дээрх илүү намхан баннер тул дэлгэцэд олон эгнээ багтана.';

  @override
  String get setupMediaBarAyaHint =>
      'Хүрээтэй самбарт зураг голлож, таны эгнээнүүд яг доор нь байрлана.';

  @override
  String get setupMediaBarOffHint =>
      'Онцлох хэсэг байхгүй. Нүүр дэлгэц шууд таны мөрүүдээс нээгдэнэ.';

  @override
  String get runSetupAgain => 'Анхны тохиргоог дахин эхлүүлэх';

  @override
  String get serverMessages => 'Зурвасууд';

  @override
  String get serverMessagesEmpty => 'Серверээс одоогоор зурвас ирээгүй байна';

  @override
  String get serverMessagesMarkAllRead => 'Бүгдийг уншсанаар тэмдэглэх';

  @override
  String get serverMessagesShowButton => 'Зурвас товч харуулах';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Серверийн админаас ирсэн зурвасуудын товчийг цэсэд нэмнэ';

  @override
  String get showBookDiscoverTab => 'Номын сангийн Сонирхох хэсгийг харуулах';

  @override
  String get showBookDiscoverTabDescription =>
      'Ном болон аудио номын сандаа Open Library, LibriVox-ын бүтээлүүдийг сонирхох';

  @override
  String get bookFoldersAsSeries => 'Номын хавтсыг цуврал гэж үзэх';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Ном бүрийн мета өгөгдлийн оронд ном агуулсан хавтсуудыг цуврал гэж үзнэ';

  @override
  String get autoDownloadNewEpisodes => 'Шинэ ангиудыг автоматаар татах';

  @override
  String get autoDownloadStop => 'Автомат таталтыг зогсоох';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Шинэ анги татахдаа нэг дор хамгийн ихдээ $count үзээгүй анги байлгана',
      one: 'Шинэ анги татахдаа нэг дор хамгийн ихдээ 1 үзээгүй анги байлгана',
      zero: 'Шинэ анги бүрийг татна',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Идэвхтэй • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Хөрвүүлсэн чанарыг зөвхөн Moonfin нээлттэй үед татна. Эх чанарыг арын горимд ч татна.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Хөрвүүлсэн таталт тасалдвал үргэлжлүүлэх боломжгүй бөгөөд эхнээс нь дахин татна. Эх чанарыг үргэлжлүүлэх боломжтой.';

  @override
  String get autoDownloadForegroundOnly =>
      'Зөвхөн Moonfin нээлттэй үед татагдана';

  @override
  String get autoDownloadQualityTitle => 'Автомат таталтын чанар';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Автомат таталт идэвхжлээ: $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Автомат таталт зогслоо: $title';
  }

  @override
  String get smartDownloadsSection => 'Ухаалаг таталт';

  @override
  String get smartDownloadsEnable => 'Дараагийн ангиудыг татах';

  @override
  String get smartDownloadsEnableDescription =>
      'Аль ч төхөөрөмж дээр анги дуусгахад Moonfin дараагийн ангиудыг татна. Ингэж татсан ангиудыг үзсэний дараа устгана.';

  @override
  String get smartDownloadsKeepReady => 'Татаж хадгалах ангийн тоо';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дараагийн $count ангийг татаж бэлэн байлгана',
      one: 'Дараагийн ангийг татаж бэлэн байлгана',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Татсан ангиуд төхөөрөмж дээр үлдэнэ. Шинэ тоо зөвхөн цаашид татах ангиудад үйлчилнэ.';

  @override
  String get autoDownloadSection => 'Автомат таталт';

  @override
  String get autoDownloadEnable => 'Автомат таталтыг идэвхжүүлэх';

  @override
  String get autoDownloadEnableSubtitle =>
      'Дагасан цувралын шинэ ангиудыг татна. Өмнөх ангиудыг гараар татах боломжтой.';

  @override
  String get autoDownloadKeepUnwatched => 'Хадгалах үзээгүй ангийн тоо';

  @override
  String get autoDownloadKeepAll => 'Бүгд';

  @override
  String get autoDownloadDelete => 'Татсан ангиудыг устгах';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Дагасан цувралын татсан ангиудыг үзсэний дараа хэзээ устгахыг тохируулна';

  @override
  String get removeWatchedDownloads => 'Үзсэн таталтуудыг устгах';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Өөрөө татсан кино болон ангиудыг хэзээ устгахыг тохируулна. Зөвхөн үүнийг асааснаас хойш үзсэн нь устгагдана';

  @override
  String get removeWatchedAsk => 'Надаас асуух';

  @override
  String get deleteFinishedDownloadTitle => 'Энэ таталтыг устгах уу?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Та $title контентыг үзэж дууслаа. Зай чөлөөлөхийн тулд татсан файлыг нь устгах, эсвэл хадгалаад дахин асуухгүй байхаар сонгоно уу.';
  }

  @override
  String get notNow => 'Одоо биш';

  @override
  String get keepDownloaded => 'Татсан хэвээр хадгалах';

  @override
  String get keepDownloadedSubtitle =>
      'Үзсэний дараа автоматаар хэзээ ч устгахгүй';

  @override
  String get autoDownloadDeleteNever => 'Хэзээ ч үгүй';

  @override
  String get autoDownloadDeleteImmediately => 'Үзсэний дараа шууд';

  @override
  String get autoDownloadDeleteAfterDay => 'Үзсэнээс 1 өдрийн дараа';

  @override
  String get autoDownloadDeleteAfterWeek => 'Үзсэнээс 1 долоо хоногийн дараа';

  @override
  String get autoDownloadBackgroundRefresh => 'Арын горимд шалгах';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin хаалттай үед шинэ ангиудыг тогтмол шалгахыг системд зөвшөөрөх';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin-ий арын горимын шинэчлэлт идэвхгүй байна. iOS Тохиргооноос идэвхжүүлнэ үү.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android Тохиргоонд Moonfin-ий арын горимын ажиллагааг хязгаарласан байна.';

  @override
  String get autoDownloadCheckNow => 'Одоо шалгах';

  @override
  String get autoDownloadChecking => 'Шалгаж байна...';

  @override
  String get autoDownloadNeverChecked => 'Хараахан шалгаагүй';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued анги дараалалд нэмэгдсэн',
      one: '1 анги дараалалд нэмэгдсэн',
      zero: 'шинэ зүйл алга',
    );
    return 'Сүүлийн шалгалт $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Сүүлийн шалгалт ($when) амжилтгүй: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Дагасан цувралууд';

  @override
  String get autoDownloadNoSubscriptions =>
      'Цуврал нээж, татах цэснээс \"Шинэ ангиудыг автоматаар татах\" гэснийг сонгоно уу';

  @override
  String get autoDownloadRemove => 'Дагахаа болих';

  @override
  String get autoDownloadStorageFull => 'Хадгалах зай хүрэлцэхгүй';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi хүлээж байна';

  @override
  String get downloadNotificationRunning => 'Татаж байна';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Татаж байна ($done/$total)';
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
      other: 'Татаж дууслаа',
      one: 'Татаж дууслаа',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name офлайн хадгалагдлаа';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зүйл офлайн хадгалагдлаа',
      one: '1 зүйл офлайн хадгалагдлаа',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count анги',
      one: '1 анги',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Татаж чадсангүй';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Алсын мессеж';

  @override
  String get serverMessagesNotificationReceived => 'Зурвас ирлээ';

  @override
  String get downloadStorageLimitReached =>
      'Хадгалах багтаамжийн хязгаарт хүрлээ. Зай чөлөөлөх эсвэл хязгаарыг нэмэгдүүлнэ үү.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Хадгалах зай хүрэлцэхгүй: $needed шаардлагатай, $free сул байна';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Шинэ анги татахад зай хүрэлцэхгүй';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count анги сул зай хүлээж байна.',
      one: '$name ангийг татахад $size зай шаардлагатай.',
    );
    return '$_temp0 Зай чөлөөлөх эсвэл татах хязгаараа нэмнэ үү.';
  }

  @override
  String get pageTransitions => 'Хуудасны шилжилт';

  @override
  String get pageTransitionsSubtitle =>
      'Хуудас хооронд шилжих үеийн уусалтын хугацааг тохируулна';

  @override
  String get navigationSpeed => 'Шилжих хурд';

  @override
  String get navigationSpeedSubtitle =>
      'Фокусын заагч элемент болон мөр хооронд хэр хурдан шилжихийг тохируулна';

  @override
  String get modernCardsTransitionSpeed => 'Орчин үеийн картын шилжилтийн хурд';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Онцолсон орчин үеийн карт томрох үеийн хөдөлгөөний хурдыг тохируулна';

  @override
  String get animationSpeedExtraSlow => 'Маш удаан';

  @override
  String get animationSpeedSlow => 'Удаан';

  @override
  String get animationSpeedMedium => 'Дунд зэрэг';

  @override
  String get animationSpeedFast => 'Хурдан';

  @override
  String get animationSpeedOff => 'Унтраах';

  @override
  String get pageTransitionFadeNone => 'Уусалтгүй';

  @override
  String get pageTransitionFadeShort => 'Богино уусалт';

  @override
  String get pageTransitionFadeMedium => 'Дунд уусалт';

  @override
  String get pageTransitionFadeLong => 'Урт уусалт';

  @override
  String get siriRemoteSwipeSensitivity => 'Мэдрэгч хавтангийн шудрах мэдрэмж';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote удирдлагын мэдрэгч хавтан дээр нэг шудрахад фокус шилжих зай';

  @override
  String get appleTvHomeScreen => 'Apple TV нүүр дэлгэц';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Moonfin дүрсийг сонгоход Apple TV нүүр дэлгэцийн дээд хэсэгт юу харуулахыг тохируулна. Энэ тохиргоо зөвхөн энэ төхөөрөмжид хадгалагдана.';

  @override
  String get topShelfLatestMedia => 'Сүүлийн үеийн контент';

  @override
  String get topShelfAppBanner => 'Moonfin баннер';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Видеог Dynamic Island-аас зайтай харуулах';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Хэвтээ горимд камерын хэсэг дэлгэцийн нэг ирмэгийг халхалдаг. Энэ тохиргоо зургийг тэндээс зайтай байлгах бөгөөд зөвхөн дэлгэцийн тэр ирмэг хүрдэг өргөн видеонд нөлөөлнө.';

  @override
  String get bottomNavbarStyle => 'Доод самбарын загвар';

  @override
  String get bottomNavbarStyleDock => 'Хөвөгч';

  @override
  String get bottomNavbarStyleSplit => 'Салангид';

  @override
  String get bottomNavbarStyleStrip => 'Тууз';

  @override
  String get bottomNavbarTabs => 'Доод самбарын табууд';

  @override
  String get bottomNavbarTabsDescription =>
      'Нүүр болон Та хоёрын хооронд 3 хүртэлх таб бэхлэх боломжтой. Бусад нь доод самбарын цэсэнд байна.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автомат';

  @override
  String get bottomNavbarTabsPinned => 'Бэхэлсэн';

  @override
  String get bottomNavbarTabsAvailable => 'Боломжтой';

  @override
  String get bottomNavbarTabsReset => 'Автомат болгож сэргээх';

  @override
  String get bottomNavbarTabsLimit =>
      '3 хүртэлх таб бэхлэх боломжтой. Өөр таб бэхлэхийн тулд нэгийг хасна уу.';

  @override
  String get bottomNavbarTabTurnedOff => 'Товчууд хэсгээс унтраасан';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Салангид загварт Хайх үргэлж тусдаа товчтой байна.';

  @override
  String get bottomNavbarButtonsNote =>
      'Эдгээр нь доод самбарын цэсэнд юу харагдах болон доод самбарт аль табыг бэхлэх боломжтойг тодорхойлно. Самбар дээр байгаа табуудыг энд харуулахгүй.';

  @override
  String get navYou => 'Та';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode алгасах товч';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Cinema Mode үеийн трейлер, сурталчилгаа болон бусад оршил бичлэгүүд дээр \"Алгасах\" товч харуулах.';

  @override
  String get detailsPage => 'Дэлгэрэнгүй хуудас';

  @override
  String get storageAndDownloads => 'Хадгалалт ба таталт';

  @override
  String get integrations => 'Интеграци';

  @override
  String get settingsSync => 'Тохиргооны синхрончлол';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase залгаасны синхрончлол болон тохиргооны профайлууд';

  @override
  String get navigationBar => 'Чиглүүлэгч самбар';

  @override
  String get homeRows => 'Эгнээнүүд';

  @override
  String get arrangeRows => 'Мөрүүдийг цэгцлэх';

  @override
  String get arrangeRowsSubtitle =>
      'Мөрүүдийг асаах, унтраах болон Зүүн, Баруун товчоор зөөх';

  @override
  String get homeRowsSubtitle =>
      'Мөрүүдийг асаах, унтраах болон дарааллыг нь өөрчлөх';

  @override
  String get rowOptions => 'Эгнээний сонголтууд';

  @override
  String get rowOptionsSubtitle => 'Мөр бүрийн эрэмбэлэлт ба агуулга';

  @override
  String get imageTypePerRow => 'Мөр бүрийн зургийн төрөл';

  @override
  String get externalSources => 'Гадаад эх сурвалжууд';

  @override
  String get qualityAndDecoding => 'Чанар ба код тайлалт';

  @override
  String get qualityAndDecodingSubtitle =>
      'Битийн хурд, нягтрал, код тайлалт, HDR болон Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Алгасах ба автоматаар тоглуулах';

  @override
  String get advancedPlayback => 'Нарийвчилсан тоглуулалт';

  @override
  String get advancedPlaybackSubtitle =>
      'Тоглуулагчийн чиглүүлэлт, гадны тоглуулагч болон mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Гадны тоглуулагчаар нээх';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Урсгал хөрвүүлэх: Өндөр чанар (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Урсгал хөрвүүлэх: Дунд чанар (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Урсгал хөрвүүлэх: Бага чанар (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Нэвтрэлт, PIN код, Хүүхдийн горим, эцэг эхийн хяналт болон тохиргооны синхрончлол';

  @override
  String get settingsGeneralSubtitle => 'Хэл, цаг, оролт болон гүйцэтгэл';

  @override
  String get settingsAppearanceSubtitle =>
      'Чиглүүлэлт, нүүр дэлгэц, сангууд, дэлгэрэнгүй хуудас болон загварууд';

  @override
  String get settingsHomeScreenSubtitle =>
      'Эгнээнүүд, медиа самбар, харагдац ба гадаад эх сурвалжууд';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Сангийн харагдац, дараалал болон сангийн хуудсууд';

  @override
  String get settingsDetailsPageSubtitle =>
      'Байрлал, товчлуур, хэсэг, үнэлгээ болон үндсэн ая';

  @override
  String get settingsPlaybackSubtitle =>
      'Тоглуулагч, чанар, аудио, хадмал орчуулга, алгасалт болон хамтын үзвэр';

  @override
  String get settingsStorageSubtitle =>
      'Таталт, хадгалах байршил болон зургийн кэш';

  @override
  String get settingsServicesSubtitle => 'Seerr ба амжилтын тэмдгүүд';

  @override
  String get settingsSignInSection => 'Нэвтрэлт';

  @override
  String get settingsFamilySection => 'Гэр бүл';

  @override
  String get settingsServersSection => 'Серверүүд';

  @override
  String get settingsLanguageSection => 'Хэл';

  @override
  String get settingsInputSection => 'Оролт';

  @override
  String get settingsMotionSection => 'Хөдөлгөөн';

  @override
  String get settingsContentsSection => 'Агуулга';

  @override
  String get settingsLooksSection => 'Харагдац';

  @override
  String get settingsAudioAndSubtitlesSection => 'Аудио ба хадмал орчуулга';

  @override
  String get settingsSkippingAndQueueSection => 'Алгасах ба дараалал';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Идэвхжүүлсэн';

  @override
  String get settingsAdvancedSection => 'Дэвшилтэт';

  @override
  String get settingsDecodingAndRenderingSection => 'Код тайлалт ба дүрслэл';

  @override
  String get settingsAudioStreamSection => 'Аудио урсгал';

  @override
  String get settingsAudioOutputSection => 'Аудио гаралт';

  @override
  String get settingsPassthroughSettingsSection => 'Шууд дамжуулалтын тохиргоо';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Seerr-ийн нүүр хуудасны мөрүүд';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Нүүрний хадгалсан тусгай мөрүүд';

  @override
  String get settingsRewatchSection => 'Дахин үзэх';

  @override
  String get favoritesSwitchViewSection => 'Харагдац солих';

  @override
  String get playerSettingsSubtitle =>
      'Удирдлага, гүйлгэх, тоглуулагчийн товчлуур болон хурдан гүйлгэлтийн зураг';

  @override
  String get siloPasswordChangeTitle => 'Шинэ нууц үг сонгох';

  @override
  String get siloPasswordChangeMessage =>
      'Энэ бүртгэл түр нууц үгтэй байна. Нэвтэрч дуусгахын тулд шинэ нууц үг сонгоно уу.';

  @override
  String get siloPasswordChangeNew => 'Шинэ нууц үг';

  @override
  String get siloPasswordChangeConfirm => 'Шинэ нууц үг баталгаажуулах';

  @override
  String get siloPasswordChangeSubmit => 'Нууц үг солих';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Хамгийн багадаа $count тэмдэгт оруулна уу',
      one: 'Хамгийн багадаа 1 тэмдэгт оруулна уу',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Нууц үг хэт урт байна';

  @override
  String get siloPasswordChangeMismatch => 'Нууц үг хоорондоо таарахгүй байна';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Түр нууц үгээс өөр нууц үг сонгоно уу';

  @override
  String get siloPasswordChangeFailed =>
      'Нууц үг сольж чадсангүй. Дахин оролдоно уу.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Энэ бүртгэл түр нууц үгтэй бөгөөд энэ сервер эндээс солихыг зөвшөөрдөггүй. Silo-ийн вэб апп дээр сольж, дахин нэвтэрнэ үү.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Нууц үг солигдлоо. Шинэ нууц үгээрээ нэвтэрнэ үү.';

  @override
  String get siloServerRowSubtitle => 'Таны серверээс';

  @override
  String get playlistSortReleaseDate => 'Гарсан огноо';

  @override
  String get playlistSortCriticRating => 'Шүүмжлэгчдийн үнэлгээ';

  @override
  String get playlistSortRuntime => 'Ажиллах цаг';

  @override
  String get playlistSortLastPlayed => 'Хамгийн сүүлд тоглосон';

  @override
  String get playlistSortPlayCount => 'Тоглуулсан тоо';

  @override
  String get playlistSortRandom => 'Санамсаргүй';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count идэвхтэй',
      one: '1 идэвхтэй',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Идэвхтэй шүүлтүүрт тохирох дуу олдсонгүй';

  @override
  String get librarySortPlaylistOrder => 'Тоглуулах жагсаалтын дараалал';

  @override
  String get librarySortDateAdded => 'Нэмсэн огноо';

  @override
  String get librarySortDateEpisodeAdded => 'Анги нэмсэн огноо';

  @override
  String get librarySortParentalRating => 'Насны ангилал';

  @override
  String get librarySortMyRating => 'Миний үнэлгээ';

  @override
  String get librarySortAlbumArtist => 'Цомгийн уран бүтээлч';

  @override
  String get librarySortAlbum => 'Цомог';

  @override
  String get librarySortArtist => 'Уран бүтээлч';

  @override
  String get librarySortTrackNumber => 'Дууны дугаар';

  @override
  String get librarySortGenre => 'Төрөл';

  @override
  String get librarySortFoldersFirst => 'Хавтас эхэнд';

  @override
  String get librarySortLength => 'Хугацаа';

  @override
  String get homeScreenBackdrop => 'Нүүр дэлгэцийн арын зураг';

  @override
  String get homeScreenBackdropFullScreen => 'Бүтэн дэлгэц';

  @override
  String get homeScreenBackdropCorner => 'Булан';

  @override
  String get homeScreenBackdropTop => 'Дээд хэсэг';

  @override
  String get detailsScreenBackdrop => 'Дэлгэрэнгүй хуудасны арын зураг';

  @override
  String get shuffleBackdrops => 'Арын зураг холих';

  @override
  String get shuffleBackdropsDescription =>
      'Арын зургийг серверийн эсвэл санамсаргүй дарааллаар харуулах';

  @override
  String get backdropDuration => 'Арын зураг солигдох хугацаа';

  @override
  String get detailsBackdropSize => 'Арын зургийн хэмжээ';

  @override
  String get detailsBackdropFullScreen => 'Бүтэн дэлгэц';

  @override
  String get detailsBackdropFit => 'Тохиромжтой';

  @override
  String get libraryBackdrops => 'Сангийн арын зураг';

  @override
  String get playbackInfoChannel => 'Суваг';

  @override
  String get playbackInfoProgram => 'Хөтөлбөр';

  @override
  String get playbackInfoWhy => 'Шалтгаан';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Серверийн нийцтэй байдлын шалгалт';

  @override
  String get playbackInfoBitrateUnavailable => 'Битийн хурд боломжгүй';

  @override
  String get playbackInfoQualityLimit => 'Чанарын хязгаар';

  @override
  String get playbackInfoFrameRate => 'Кадрын хурд';

  @override
  String get playbackInfoDelivery => 'Дамжуулалт';

  @override
  String get playbackInfoFile => 'Файл';

  @override
  String get playbackInfoTechnical => 'Техникийн мэдээлэл';

  @override
  String get playbackInfoDevice => 'Төхөөрөмж';

  @override
  String get playbackInfoAudioRoute => 'Аудио гаралт';

  @override
  String get playbackInfoSurround51 => '5.1 хүрээлэх дуу';

  @override
  String get playbackInfoSurround71 => '7.1 хүрээлэх дуу';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count суваг';
  }

  @override
  String get playbackInfoBurnedIn => 'Серверээр дүрсэнд суулгасан';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (эх $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source эхээс хөрвүүлсэн)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source эхээс хөрвүүлсэн)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Эх файлыг өөрчлөлгүйгээр шууд тоглуулж байна.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сервер файлыг хөрвүүлэлгүйгээр дахин багцалж байна.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сервер сувгийг хөрвүүлэлгүйгээр шууд дамжуулж байна.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'урсгалын толгой';

  @override
  String get playbackInfoRateSourceMeasured => 'хэмжсэн';

  @override
  String get playbackInfoRateSourceServer => 'сервер';

  @override
  String get playbackInfoServerFrameRate => 'Серверийн кадрын хурд';

  @override
  String get playbackInfoScan => 'Скан';

  @override
  String get playbackInfoProgressive => 'Дэвшилтэт';

  @override
  String get playbackInfoInterlaced => 'Сөөлжилсөн';

  @override
  String get playbackInfoRepeatedFields => 'Телесин (давтагдсан талбарууд)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI гаралт';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Давтамжийн засвар';

  @override
  String get playbackInfoAudioOutput => 'Гаралт';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Шууд дамжуулалт ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Код тайлсан ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Энэ төхөөрөмжид тохируулан сервер видеог хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Энэ төхөөрөмжид тохируулан сервер аудиог хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Энэ төхөөрөмжид тохируулан сервер видео болон аудиог хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Энэ төхөөрөмжид тохируулан сервер энэ файлыг хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Дамжуулалтын хязгаараас хэтрүүлэхгүйн тулд сервер видеог хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Дамжуулалтын хязгаараас хэтрүүлэхгүйн тулд сервер аудиог хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Дамжуулалтын хязгаараас хэтрүүлэхгүйн тулд сервер видео болон аудиог хөрвүүлж байна.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Дамжуулалтын хязгаараас хэтрүүлэхгүйн тулд сервер энэ файлыг хөрвүүлж байна.';

  @override
  String get playbackInfoNoteOffline => 'Татаж авсан хуулбарыг тоглуулж байна.';

  @override
  String get playbackInfoWhyForced =>
      'Тохиргоонд хөрвүүлэн тоглуулахыг албадсан байна';

  @override
  String get playbackInfoWhyBitrate =>
      'Битийн хурд дамжуулах хязгаараас хэтэрсэн байна';

  @override
  String get playbackInfoWhyContainer =>
      'Энэ төхөөрөмж энэ төрлийн файлыг тоглуулж чадахгүй';

  @override
  String get playbackInfoWhyVideo =>
      'Энэ төхөөрөмж энэ видео форматыг тоглуулж чадахгүй';

  @override
  String get playbackInfoWhyHdr =>
      'Энэ төхөөрөмж энэ HDR форматыг харуулж чадахгүй';

  @override
  String get playbackInfoWhyAudio =>
      'Энэ төхөөрөмж энэ аудио форматыг тоглуулж чадахгүй';

  @override
  String get playbackInfoWhySubtitles =>
      'Хадмал орчуулгыг видеонд шингээж байна';

  @override
  String get playbackInfoWhyOther => 'Файлыг шууд тоглуулж чадсангүй';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate нь дамжуулалтын $limit хязгаараас хэтэрсэн байна';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Энэ төхөөрөмж $container файлуудыг нээж чадахгүй';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Энэ төхөөрөмж $codec видео тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Сервер энэ урсгалын $codec профайлыг баталгаажуулж чадсангүй.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Энэ төхөөрөмж $codec $profile видео тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Энэ төхөөрөмж $level түвшний $codec видео тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Энэ төхөөрөмж $bits-бит видео тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Энэ төхөөрөмж $resolution видео тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Энэ төхөөрөмж $fps fps видео тоглуулж чадахгүй';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Энэ төхөөрөмж мөр сөөлжүүлсэн видео тоглуулж чадахгүй';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Энэ төхөөрөмж анаморфик видеог тоглуулж чадахгүй';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Энэ төхөөрөмж $range форматыг харуулж чадахгүй';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Энэ төхөөрөмж $format аудио тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Энэ төхөөрөмж $fullFormat тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Энэ төхөөрөмж $channels аудио тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Энэ төхөөрөмж $rate kHz аудио тоглуулж чадахгүй';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Энэ төхөөрөмж $bits-бит аудио тоглуулж чадахгүй';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Аудио зам тусдаа файлд байна';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Энэ төхөөрөмж зөвхөн эхний аудио замыг тоглуулж чадна';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format хадмал орчуулгыг видеонд шууд шингээж байна';
  }

  @override
  String get playbackInfoDroppedFrames => 'Алгассан кадр';

  @override
  String get playFromServer => 'Серверээс тоглуулах';

  @override
  String get settingsApplePlayerUi => 'Видео тоглуулагч';

  @override
  String get settingsApplePlayerUiStandard => 'Стандарт';

  @override
  String get settingsApplePlayerUiNative => 'Apple-ийн үндсэн загвар';

  @override
  String get playerTransportPosition => 'Тоглуулах товчууд';

  @override
  String get playerTransportPositionDescription =>
      'Тоглуулах, алгасах, гүйлгэх товчуудыг видеоны голд эсвэл доод самбарт харуулах';

  @override
  String get playerTransportOnScreen => 'Дэлгэц дээр';

  @override
  String get playerTransportDocked => 'Бэхлэгдсэн';

  @override
  String get incompleteRecording => 'Дутуу';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded / $expected мин';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Бүрэн нэвтрүүлэг товлогдсон: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Бүрэн хувилбар бичигдсэн: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Бүрэн дамжуулалт олдсонгүй';

  @override
  String get keepAsComplete => 'Бүрэн гэж үлдээх';

  @override
  String get keptAsComplete => 'Дууссанаар тэмдэглэлээ';

  @override
  String get unableToKeepAsComplete => 'Дууссанаар тэмдэглэж чадсангүй';

  @override
  String recordPromptTitle(String name) {
    return 'Бичих: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Энэ нэвтрүүлэг $minutes минутын өмнө эхэлсэн тул бичлэгт эхлэл нь орохгүй.',
      one:
          'Энэ нэвтрүүлэг 1 минутын өмнө эхэлсэн тул бичлэгт эхлэл нь орохгүй.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Бүрэн бичлэг авахын тулд дараагийн гаралтыг мөн бичих үү?';

  @override
  String get recordPromptSearchLater =>
      'Бүрэн бичлэгтэй болохын тулд дараагийн гаралт олдмогц мөн автоматаар бичих үү?';

  @override
  String get recordPromptNow => 'Одоо';

  @override
  String get recordPromptLater => 'Дараагийн гаралт';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин цацагдсан',
      one: '1 мин цацагдсан',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Зөвхөн гарчиг, тайлбараар таарсан. Ижил хөтөлбөр мөн эсэхийг шалгана уу.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Тайлбар нь өөр байгаа тул өөр нэвтрүүлэг байж магадгүй.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Ижил анги (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Бичихээр аль хэдийн товлогдсон';

  @override
  String get recordPromptTomorrow => 'Маргааш';

  @override
  String get recordNowOnly => 'Зөвхөн одоогийнхыг бичих';

  @override
  String recordNowAnd(String when) {
    return 'Одоо ба дараагийн гаралтыг ($when) бичих';
  }

  @override
  String get recordNowAndLater => 'Одоо ба дараагийн гаралтыг бичих';

  @override
  String recordOnlyLater(String when) {
    return 'Зөвхөн дараагийн гаралтыг ($when) бичих';
  }

  @override
  String get recordLaterShowingOnly => 'Зөвхөн дараагийн гаралтыг бичих';

  @override
  String get laterShowingOnlyRequested => 'Дараагийн цацалтыг бичнэ.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Дараагийн гаралтад хүсэлт илгээж чадсангүй тул юу ч бичигдэхгүй.';

  @override
  String get laterShowingRequested =>
      'Бичлэг эхэллээ. Дараагийн гаралтыг мөн бичнэ.';

  @override
  String get unableToRequestLaterShowing =>
      'Бичлэг эхэлсэн ч дараагийн гаралтыг бичих хүсэлт илгээж чадсангүй.';

  @override
  String get siloCodeSignIn => 'Кодоор нэвтрэх';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Утсаараа QR кодыг уншуулах эсвэл нэвтэрсэн дурын төхөөрөмжөөр $address хаяг руу орж энэ кодыг оруулна уу:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Нэвтэрсэн төхөөрөмж дээрх Silo-д энэ кодыг оруулна уу:';

  @override
  String get siloCodeSignInOpened =>
      'Код олдлоо. Нөгөө төхөөрөмж дээрээ нэвтрэлтийг зөвшөөрнө үү.';

  @override
  String get siloCodeSignInDenied => 'Энэ нэвтрэлтээс татгалзлаа.';

  @override
  String get siloCodeSignInNewCode => 'Шинэ код авах';

  @override
  String get siloCodeSignInOff =>
      'Энэ сервер дээр кодоор нэвтрэхийг унтраасан байна.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Энэ бүртгэл түр нууц үгтэй байна. Солихын тулд нууц үгээрээ нэг удаа нэвтэрнэ үү.';

  @override
  String get siloApproveSignIn => 'Нэвтрэлт зөвшөөрөх';

  @override
  String get siloApproveSignInHint => 'Нөгөө төхөөрөмж дээрх код';

  @override
  String get siloApproveSignInApprove => 'Зөвшөөрөх';

  @override
  String get siloApproveSignInDone =>
      'Зөвшөөрлөө. Нөгөө төхөөрөмж нэвтэрч байна.';

  @override
  String get siloApproveSignInNoRequest =>
      'Уг кодоор хүлээгдэж буй нэвтрэлт алга. Кодоо шалгах эсвэл нөгөө төхөөрөмж дээрээ шинэ код авна уу.';

  @override
  String get siloNativeOfferTitle => 'Silo-д шууд холбогдох уу?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Энэ хаяг нь $serverName серверийн Jellyfin-тэй нийцтэй үйлчилгээ байна. Moonfin нь $address хаягаар Silo-д шууд холбогдож, Silo-ийн өөрийн боломжуудыг ашиглаж болно.';
  }

  @override
  String get siloNativeOfferUse => 'Silo ашиглах';

  @override
  String get siloNativeOfferKeep => 'Jellyfin хэвээр үлдээх';

  @override
  String get siloAppUpdateRequired =>
      'Энэ Silo серверт Moonfin-ий илүү шинэ хувилбар шаардлагатай. Ашиглахын тулд Moonfin-ийг шинэчилнэ үү.';

  @override
  String get siloServerUpdateRequired =>
      'Энэ Silo сервер Moonfin-ий энэ хувилбарт хэт хуучирсан байна. Ашиглахын тулд Silo-г шинэчилнэ үү.';

  @override
  String get siloTooManyAttempts =>
      'Хэт олон удаа оролдлоо. Дараа дахин оролдоно уу.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Хэт олон удаа оролдлоо. $wait дараа дахин оролдоно уу.';
  }

  @override
  String get siloServerBusy =>
      'Сервер ачаалалтай эсвэл асаж байна. Дараа дахин оролдоно уу.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сервер ачаалалтай эсвэл асаж байна. $wait хүлээгээд дахин оролдоно уу.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунд',
      one: '1 секунд',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут',
      one: '1 минут',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Энэ Silo сервер дээр тоглуулах боломжгүй.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Тоглуулахын тулд энэ Silo серверт Moonfin-ий илүү шинэ хувилбар шаардлагатай.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo серверээс тоглуулалтыг зогсоолоо.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Тоглуулалтыг Silo сервер дээр зогсоосон.';

  @override
  String siloPinTitle(String name) {
    return '$name профайлын PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Түгжээ тайлах';

  @override
  String get siloPinRemember => 'Энэ төхөөрөмж дээр PIN санах';

  @override
  String get siloPinWrong => 'Оруулсан PIN буруу байна.';

  @override
  String get siloPinLocked =>
      'PIN-ийг хэт олон удаа буруу орууллаа. Дараа дахин оролдоно уу.';

  @override
  String siloPinLockedWait(String wait) {
    return 'PIN-ийг хэт олон удаа буруу орууллаа. $wait дараа дахин оролдоно уу.';
  }

  @override
  String get siloPinFailed => 'PIN-ийг шалгаж чадсангүй. Дахин оролдоно уу.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трейлер',
      one: '1 трейлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трейлер $number';
  }

  @override
  String get subtitled => 'Хадмалтай';

  @override
  String get rommAccount => 'RomM бүртгэл';

  @override
  String get rommAccountIntro =>
      'Өөрийн RomM сангаас тоглож, хадгалалтаа RomM-д хадгалахын тулд RomM бүртгэлээ холбоно уу.';

  @override
  String get rommLinkAccount => 'RomM бүртгэл холбох';

  @override
  String get rommLinkInstructions =>
      'Бүртгэлээ холбохын тулд RomM-д нэвтэрч, энэ кодыг оруулна уу.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Утсаараа QR кодыг уншуулах эсвэл $url хаяг руу орно уу';
  }

  @override
  String get rommOpen => 'RomM нээх';

  @override
  String get rommWaitingForApproval =>
      'RomM-д кодыг зөвшөөрөхийг хүлээж байна...';

  @override
  String rommLinkedAs(String username) {
    return '$username нэрээр холбогдсон';
  }

  @override
  String get rommLinked => 'Таны RomM бүртгэл холбогдлоо.';

  @override
  String get rommUnlinkNote =>
      'Холболтыг салгаснаар Moonfin таны RomM түлхүүрийг ашиглахаа болино. Түлхүүр нь RomM дахь API токенуудаасаа устгах хүртэл тэнд үлдэнэ.';

  @override
  String get rommUnlink => 'Холболт салгах';

  @override
  String get rommLinkExpired =>
      'Кодыг зөвшөөрөхөөс өмнө хугацаа нь дууслаа. Шинэ код авахын тулд дахин холбоно уу.';

  @override
  String get rommLinkDenied => 'RomM-д холбох хүсэлтээс татгалзлаа.';

  @override
  String get rommUnreachable =>
      'Moonfin нь RomM-той холбогдож чадсангүй. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String get rommNotAvailable => 'Энэ серверт RomM сан байхгүй байна.';

  @override
  String get rommAccountLoadFailed => 'RomM бүртгэлийг ачаалж чадсангүй.';

  @override
  String get reviews => 'Шүүмжүүд';

  @override
  String get detailSectionReviews => 'Шүүмжүүд';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шүүмж',
      one: '1 шүүмж',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB дээр унших';

  @override
  String get addServerButtonSubtitle =>
      'Хаягаар эсвэл Plex, Emby Connect бүртгэлээр';

  @override
  String get addServerChooseHow => 'Холбогдох аргаа сонгоно уу.';

  @override
  String get addServerAddressChoice =>
      'Таны сүлжээнд эсвэл онлайн байгаа Jellyfin, Emby, Silo';

  @override
  String get addServerPlexChoice => 'Plex бүртгэлээрээ серверүүдийг нь олох';

  @override
  String get addServerAddressHelp =>
      'Хөтөч дээр нээдэгтэй ижил хаяг (портын хамт).';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby болон Silo-той ажиллана. Plex хаяг оруулбал Plex нэвтрэх цонх нээгдэнэ.';

  @override
  String addServerChecking(String address) {
    return '$address хаягийг шалгаж байна';
  }

  @override
  String get addServerUnreachableDetail =>
      'Хаяг, порт болон сервер ажиллаж байгаа эсэхийг шалгана уу.';

  @override
  String get addServerFound => 'Сервер олдлоо';

  @override
  String get addServerFoundNote =>
      'Нэвтрэх хэрэглэгчээ сонгохын тулд үргэлжлүүлнэ үү.';

  @override
  String get addServerUseDifferentAddress => 'Өөр хаяг ашиглах';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уран бүтээлч',
      one: '1 уран бүтээлч',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дуу',
      one: '1 дуу',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тоглуулах жагсаалт',
      one: '1 тоглуулах жагсаалт',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удаа тоглуулсан',
      one: '1 удаа тоглуулсан',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Бүх уран бүтээлчид';

  @override
  String get libraryZToA => 'Z-ээс A хүртэл';

  @override
  String get musicSortYear => 'Жил';

  @override
  String get musicFilter => 'Шүүх';

  @override
  String get musicGenreFilterTitle => 'Төрлөөр шүүх';

  @override
  String get openAlbum => 'Цомог нээх';

  @override
  String get openPlaylist => 'Тоглуулах жагсаалт нээх';

  @override
  String get allSongsAToZ => 'Бүх дуу А–Я';

  @override
  String get musicMix => 'Микс';

  @override
  String get musicMixEverything => 'Бүгд';

  @override
  String get musicMixEverythingSubtitle => 'Санамсаргүй 300 дуу';

  @override
  String get mostPlayed => 'Хамгийн их тоглуулсан';

  @override
  String get musicMixMostPlayedSubtitle => 'Таны шилдэг 100';

  @override
  String get musicMixFreshArrivals => 'Шинээр нэмэгдсэн';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Хамгийн шинэ 100 дуу';

  @override
  String get musicMixRediscover => 'Эргэн сонсох';

  @override
  String get musicMixRediscoverSubtitle =>
      'Сүүлийн үед тоглуулаагүй дуртай дуунууд';

  @override
  String get musicSortMostAlbums => 'Хамгийн олон цомогтой';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Ном $index/$total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дуртай бүтээл',
      one: '1 дуртай бүтээл',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z-ээс A хүртэл';

  @override
  String get bookSortMostTitles => 'Хамгийн олон номтой';

  @override
  String get bookSurpriseMe => 'Санамсаргүй сонгох';

  @override
  String get bookShuffleAudiobooks => 'Аудио ном холих';

  @override
  String get bookStartReading => 'Уншиж эхлэх';

  @override
  String get bookOtherBooks => 'Бусад номууд';

  @override
  String get bookDiscoverSearchBooks => 'Open Library дотор хайх';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox-оос хайх';

  @override
  String get bookDiscoverFeatured => 'Онцлох';

  @override
  String get bookReaderControlsAutoHide => 'Удирдлага автоматаар нуугдана';

  @override
  String get bookReaderControlsStayVisible =>
      'Удирдлага харагдсан хэвээр байна';

  @override
  String get settingsLivePreview => 'Шууд урьдчилан харах';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen урьдчилсан харагдацад харагдана';
  }

  @override
  String get settingsPreviewNotShown => 'Урьдчилсан харагдацад харагдахгүй';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Цомог, Уран бүтээлч болон Аудио тоглуулах жагсаалт бүгд унтарсан байна. Аль нэгийг нь харуулахын тулд Мөрүүд хэсэг рүү орж, $disabled доорх $group хэсгийг нээгээд асаана уу.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Нүүр хуудсанд Цомог, Уран бүтээлч эсвэл Аудио тоглуулах жагсаалтыг харуулахын тулд эхлээд $setting тохиргоог асаана уу. Дараа нь Мөрүүд хэсэг рүү орж, $disabled доорх $group хэсгийг нээгээд аль нэгийг нь асаана уу.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Цуглуулга мөр унтраалттай байна. Харуулахын тулд Мөрүүд хэсэг рүү орж, $disabled доторх $group хэсгийг нээгээд асаана уу.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Нүүр дээр Цуглуулга мөрийг харахын тулд эхлээд $setting тохиргоог асаана уу. Дараа нь Мөрүүд хэсэг рүү орж, $disabled доторх $group хэсгийг нээгээд асаана уу.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Хүүхдийн горим эдгээр мөрийг Нүүр хуудаснаас нуудаг тул эдгээр тохиргоо өөрчлөлт оруулахгүй.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Мөрүүд хэсэгт $disabled доорх аль нэг мөрийг асаана уу';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting тохиргоог асаагаад, Мөрүүд хэсэгт аль нэг мөрийг асаана уу';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Хүүхдийн горим үүнийг Нүүр хуудаснаас нуудаг';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Харуулах хөгжим байхгүй тул Нүүр хуудас эдгээр мөрийг харуулахгүй.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Эдгээр мөрөнд харуулах зүйл байхгүй тул Нүүр дээр харуулахгүй.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Харуулах цуглуулга байхгүй тул Нүүр хуудас энэ мөрийг харуулахгүй.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Энэ нь зөвхөн Мөрүүд хэсэгт нэмсэн дан цуглуулгын мөрийг л өөрчилнө. Цуглуулга мөр хэвээрээ харагдана.';

  @override
  String get settingsPreviewSaved => 'Хадгалсан';

  @override
  String get smartSearch => 'Ухаалаг хайлт';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr дээрх ухаалаг хайлт';
  }

  @override
  String get calendar => 'Хуанли';

  @override
  String get showCalendarButton => 'Хуанлийн товч харуулах';

  @override
  String get showCalendarButtonSubtitle =>
      'Удахгүй гарах анги, киноны хуанлийг цэсний мөрөнд харуулах';

  @override
  String get calendarFullCalendar => 'Бүрэн хуанли';

  @override
  String get calendarUpcoming => 'Удахгүй гарах';

  @override
  String get calendarRecentlyAired => 'Саяхан цацагдсан';

  @override
  String get calendarRemindMe => 'Сануулах';

  @override
  String get calendarReminderSet => 'Сануулга тохируулсан';

  @override
  String get calendarReminderFailed => 'Сануулгыг хадгалж чадсангүй';

  @override
  String get calendarReadyToWatch => 'Үзэхэд бэлэн';

  @override
  String get calendarComingUpThisWeek => 'Энэ долоо хоногт гарах';

  @override
  String get calendarNothingUpcoming => 'Удахгүй гарах зүйл алга';

  @override
  String get calendarNothingRecent => 'Саяхан гарсан зүйл алга';

  @override
  String get calendarEmptyDay => 'Энэ өдөр юу ч алга';

  @override
  String get calendarStartsIn => 'Эхлэхэд';

  @override
  String get calendarUnitDays => 'өдөр';

  @override
  String get calendarUnitHours => 'цаг';

  @override
  String get calendarUnitMinutes => 'мин';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time цагт';
  }

  @override
  String get calendarAllDay => 'Бүтэн өдөр';

  @override
  String get calendarBadgeSeriesPremiere => 'Цувралын нээлт';

  @override
  String get calendarBadgeSeasonPremiere => 'Шинэ улирал';

  @override
  String get calendarBadgeSeasonFinale => 'Төгсгөлийн анги';

  @override
  String get calendarBadgeMidseasonFinale => 'Улирлын дундын төгсгөл';

  @override
  String get calendarBadgeSeriesFinale => 'Цувралын төгсгөл';

  @override
  String get calendarBadgeNew => 'ШИНЭ';

  @override
  String get calendarStatusInLibrary => 'Санд байгаа';

  @override
  String get calendarNotMonitored => 'Хянагдаагүй';

  @override
  String get calendarMovieDetails => 'Киноны дэлгэрэнгүй';

  @override
  String get calendarProblemAdminsOnly =>
      'Энэ сервер дээр хуанлийг зөвхөн админууд ашиглах боломжтой.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Хуанлийг ачаалахын тулд админ эхлээд Moonfin дэх Seerr-т нэвтрэх шаардлагатай.';

  @override
  String get calendarProblemNotConfigured =>
      'Sonarr эсвэл Radarr сервер одоогоор холбогдоогүй байна.';

  @override
  String get calendarProblemFailed => 'Хуанлийг ачаалж чадсангүй.';

  @override
  String get calendarSettingsSubtitle =>
      'Хуанлийн харагдац, шүүлтүүр болон үйлдлүүд';

  @override
  String get calendarSettingsView => 'Харах';

  @override
  String get calendarSettingsStyle => 'Хуанлийн харагдац';

  @override
  String get calendarSettingsStyleDescription =>
      'Хуанли товч юу нээхийг тохируулна. Аль алинд нь бүтэн сарыг нэг товчоор нээж болно.';

  @override
  String get calendarSettingsStyleAgenda => 'Хуваарь';

  @override
  String get calendarSettingsStyleCountdown => 'Буцаан тоолол';

  @override
  String get calendarSettingsWeekStart => 'Долоо хоног эхлэх өдөр';

  @override
  String get calendarSettingsWhatShows => 'Харуулах зүйлс';

  @override
  String get calendarSettingsScope => 'Харуулах';

  @override
  String get calendarSettingsScopeDescription =>
      '«Миний цувралууд» нь таны дуртайгаар тэмдэглэсэн эсвэл үзэж эхэлсэн цувралуудыг харуулна';

  @override
  String get calendarSettingsScopeEverything => 'Бүгд';

  @override
  String get calendarSettingsScopeMyShows => 'Миний цувралууд';

  @override
  String get calendarSettingsUnmonitored => 'Хянагдаагүйг оруулах';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr, Radarr дээр татахаар тохируулаагүй анги, киног мөн жагсаалтад оруулах';

  @override
  String get calendarSettingsSpecials => 'Онцгой';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0-р улирлын ангиуд, тухайлбал нэмэлт ба баярын тусгай дугаарууд';

  @override
  String get calendarSettingsBadges => 'Нээлт болон төгсгөлийн шошго';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Нээлт, төгсгөлийн анги болон шинэ улирлыг тэмдэглэх';

  @override
  String get calendarSettingsColorBy => 'Өнгөөр ялгах';

  @override
  String get calendarSettingsColorByDescription =>
      'Төрөл нь ангийг киноноос ялгана. Төлөв нь таны санд байгаа, удахгүй гарах эсвэл дутуу байгааг харуулна.';

  @override
  String get calendarSettingsColorByType => 'Төрөл';

  @override
  String get calendarSettingsImageType => 'Картын зураг';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Хугацаа тоолох мөрүүдийн зураг';

  @override
  String get calendarSettingsSpoilerSafe => 'Спойлергүй';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Үзэж амжаагүй цувралын ангийн гарчиг болон зургийг нуух';

  @override
  String get calendarSettingsActions => 'Үйлдлүүд';

  @override
  String get calendarSettingsSelectAction => 'Бүтээл сонгохдоо';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Таны санд аль хэдийн байгаа зүйл дээр OK дарах эсвэл товших үед хийх үйлдэл';

  @override
  String get calendarSettingsSelectDetails => 'Дэлгэрэнгүй нээх';

  @override
  String get calendarSettingsSelectPlay => 'Санд байвал тоглуулах';

  @override
  String get calendarSettingsRequestButton => 'Хүсэлт илгээх товч';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Байхгүй кино болон улирал дээр Seerr-ийн хүсэлт илгээх товчийг харуулах';

  @override
  String get calendarSettingsReminders => 'Сануулга';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Бүтээл санд нэмэгдэх үед мэдэгдэл илгээх \"Сануулах\" товчийг харуулах';

  @override
  String get calendarRowSeeAll => '\"Бүгдийг харах\" карт';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Удахгүй гарах мөрүүдийн төгсгөлд хуанли нээх карт нэмэх';

  @override
  String get showNextAirDate => 'Төгсгөлд дараагийн анги гарах огноо';

  @override
  String get showNextAirDateSubtitle =>
      'Дараагийн анги таны санд хараахан байхгүй үед ангийн төгсгөлийн картад гарах огноог харуулна';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours нээгдлээ';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дахин $count удаа дарна уу',
      one: 'Дахин 1 удаа дарна уу',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дахин $count удаа товшино уу',
      one: 'Дахин 1 удаа товшино уу',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Тоглуулах';

  @override
  String get afterHoursLeaderboards => 'Чансааны самбар';

  @override
  String get afterHoursTop3 => 'Шилдэг 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server дээрх оноо';
  }

  @override
  String get afterHoursScoresOnDevice => 'Энэ төхөөрөмж дээрх оноо';

  @override
  String get afterHoursGameOver => 'Тоглоом дууслаа';

  @override
  String afterHoursNewRank(int rank) {
    return 'Самбарт шинэ #$rank байр';
  }

  @override
  String get afterHoursPlayAgain => 'Дахин тоглох';

  @override
  String get afterHoursBackToArcade => 'Тоглоомын цэс рүү буцах';

  @override
  String get afterHoursArcade => 'Аркад';

  @override
  String get afterHoursLandscapeNote => 'Тоглох үед хэвтээ горимд шилжинэ';

  @override
  String get afterHoursTouch => 'Мэдрэгчтэй';

  @override
  String get afterHoursNewTag => 'ШИНЭ';

  @override
  String get afterHoursNoScores => 'Одоогоор оноо алга';

  @override
  String get afterHoursPerfect => 'ТӨГС';

  @override
  String get afterHoursBoxSet => 'ЦУГЛУУЛГА';

  @override
  String get afterHoursBufferRun => 'Буфер гүйлт';

  @override
  String get afterHoursBufferRunGenre =>
      'Таталцлын хүч эргүүлдэг төгсгөлгүй гүйлт';

  @override
  String get afterHoursBufferRunPitch =>
      'Ачаалах дэлгэцийн гүйгч маань эцэст нь очих газартай боллоо. Давхар үсрэлтээр татах хүчийг эргүүлж, таазан дээр гараарай.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: үсрэх, агаарт дахин дарж тал солих. Доош: гулсах. Таазанд Дээш, Доош солигдоно.';

  @override
  String get afterHoursBufferRunTouch =>
      'Товшиж үсэрнэ, агаарт дахин товшиж эргүүлнэ. Гүйж буй тал руугаа шударч гулгана.';

  @override
  String get afterHoursFastForward => 'Хурдан гүйлгэлт';

  @override
  String get afterHoursFastForwardGenre => 'Гурван эгнээт гүйлт';

  @override
  String get afterHoursFastForwardPitch =>
      'Кино театрын гурван эгнээгээр хурдлан гүйгээрэй. Намхан саад дээгүүр харай, харин попкорны тэрэг хэнд ч зам тавьж өгөхгүй шүү.';

  @override
  String get afterHoursFastForwardRemote =>
      'Дээш, Доош товчоор эгнээ солино. OK дарж үсэрнэ.';

  @override
  String get afterHoursFastForwardTouch =>
      'Эгнээ солихын тулд дээш эсвэл доош шударна. Товшиж үсэрнэ.';

  @override
  String get afterHoursCableCrawl => 'Кабель мөлхөлт';

  @override
  String get afterHoursCableCrawlGenre => 'Хүснэгтэн мөлхөгч';

  @override
  String get afterHoursCableCrawlPitch =>
      'HDMI кабелийг ТВ шүүгээний ардуур чиглүүлж, дохионд залгаарай. Дохионы зураас бүр кабелийг уртасгана.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Сум товчоор эргэнэ. Кабель хэзээ ч зогсохгүй.';

  @override
  String get afterHoursCableCrawlTouch => 'Шударч эргэнэ.';

  @override
  String get afterHoursCaseStack => 'Хайрцаг өрөлт';

  @override
  String get afterHoursCaseStackGenre => 'Нэг товчит өрөгч';

  @override
  String get afterHoursCaseStackPitch =>
      'Өөрийн сан дахь бүтээлүүдийн Blu-ray хайрцгаар тавиур шиг өндөр цамхаг босгоорой. Ирмэгээс илүү гарсан хэсэг тайрагдах тул яг тааруулж буулгаарай.';

  @override
  String get afterHoursCaseStackRemote => 'OK дарж хайрцгийг буулгана.';

  @override
  String get afterHoursCaseStackTouch => 'Дурын газар товшиж унагаана.';

  @override
  String get afterHoursPixelPurge => 'Пиксель цэвэрлэгээ';

  @override
  String get afterHoursPixelPurgeGenre => 'Цохиурт тоосго хагалагч';

  @override
  String get afterHoursPixelPurgePitch =>
      'Муу хөрвүүлэлтийн улмаас дүрс дөрвөлжин эвдрэлээр дүүрч, секунд тутамд бага багаар доошилж байна. Гүйлгэх мөрөнд хүрэхээс нь өмнө тоглуулах товчийг ойлгож арилгаарай.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Зүүн, Баруун товчоор гүйлгэх мөрийг гулгуулна. Бөмбөг өөрөө хөөрнө.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Гүйлгэх мөрийг гулгуулахын тулд чирнэ.';

  @override
  String get afterHoursHowToPlay => 'Тоглох заавар';

  @override
  String get afterHoursStart => 'Эхлэх';

  @override
  String get afterHoursBackToGame => 'Тоглоом руу буцах';

  @override
  String get afterHoursEnemies => 'Дайснууд';

  @override
  String get afterHoursObstacles => 'Саадууд';

  @override
  String get afterHoursPowerups => 'Нэмэлт хүч';

  @override
  String get afterHoursCastShieldLine => 'Нэг цохилтыг хаах бамбай.';

  @override
  String get afterHoursCastPointsLine => 'Тус бүр нь 25 оноо.';

  @override
  String get afterHoursCastLagBat => 'Лаг багваахай';

  @override
  String get afterHoursCastLagBatLine =>
      'Толгойн өндрөөр шунгина. Доогуур нь гулга.';

  @override
  String get afterHoursCastGremlin => 'Шуугиант гремлин';

  @override
  String get afterHoursCastGremlinLine =>
      'Шал эсвэл таазаар дэгдэн ирнэ. Дээгүүр нь үсэр.';

  @override
  String get afterHoursCastCable => 'Кабелийн ороомог';

  @override
  String get afterHoursCastCableLine =>
      'Шал эсвэл таазанд нам байна. Дээгүүр нь үсэр.';

  @override
  String get afterHoursCastBanner => 'Буферийн баннер';

  @override
  String get afterHoursCastBannerLine =>
      'Самбар доогуур гулс. Тулгуур нь нөгөө талдаа хана болно.';

  @override
  String get afterHoursCastSkipIntro => 'Эхлэл алгасах';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Бүхнийг бут цохих 3 секундын дайралт.';

  @override
  String get afterHoursCastPopcorn => 'Попкорн';

  @override
  String get afterHoursCastRollingReel => 'Сул дамар';

  @override
  String get afterHoursCastRollingReelLine =>
      'Таны гүйхээс хурдан өнхөрнө. Дээгүүр нь үсэр.';

  @override
  String get afterHoursCastUsher => 'Заалны ажилтан';

  @override
  String get afterHoursCastUsherLine => 'Өөдөөс алхаж, нэг удаа зам солино.';

  @override
  String get afterHoursCastVelvetRope => 'Хилэн олс';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Намхан. Дээгүүр нь үсэр эсвэл зам соль.';

  @override
  String get afterHoursCastPopcornCart => 'Попкорны тэрэг';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Үсэрч давахад хэт өндөр. Зам соль.';

  @override
  String get afterHoursCastFrontRowPass => 'Эхний эгнээний эрх';

  @override
  String get afterHoursCastMagnet => 'Соронз';

  @override
  String get afterHoursCastMagnetLine =>
      '8 секундийн турш бүх замаас тасалбар татна.';

  @override
  String get afterHoursCastTicket => 'Тасалбар';

  @override
  String get afterHoursCastBug => 'Саатлын цох';

  @override
  String get afterHoursCastBugLine => 'Санамсаргүй тэнүүчилнэ.';

  @override
  String get afterHoursCastTangle => 'Орооцолдсон кабель';

  @override
  String get afterHoursCastTangleLine => 'Залгуурыг тань аажмаар хөөнө.';

  @override
  String get afterHoursCastStatic => 'Тогтмол';

  @override
  String get afterHoursCastStaticLine => 'Үхмэл нүд. 3 дохио тутамд нэг гарна.';

  @override
  String get afterHoursCastBrick => 'Тэжээлийн блок';

  @override
  String get afterHoursCastBrickLine => '5 дохио тутамд 2×2 блок гарна.';

  @override
  String get afterHoursCastGhost => 'Сүнс';

  @override
  String get afterHoursCastGhostLine =>
      '5 секундийн турш ирмэгээс бусдыг нэвтэлнэ.';

  @override
  String get afterHoursCastSnip => 'Хайчлах';

  @override
  String get afterHoursCastSnipLine =>
      'Кабелийг таллан хайчилж нэмэлт оноо авна.';

  @override
  String get afterHoursCastSignal => 'Дохио';

  @override
  String get afterHoursCastSignalLine => 'Оноо болон нэмэлт 2 хэсэг.';

  @override
  String get afterHoursCastShelfCat => 'Тавиурын муур';

  @override
  String get afterHoursCastShelfCatLine =>
      'Орж ирэх хайрцгийг савардаж, илүү хурдан гулсуулна.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray хайрцаг';

  @override
  String get afterHoursCastBluCaseLine =>
      'Сангаас тань авсан бүтээл. Илүү гарсан нь тайрагдана.';

  @override
  String get afterHoursCastSteelbook => 'Металл хайрцаг';

  @override
  String get afterHoursCastSteelbookLine =>
      '10 хайрцаг тутамд. Хамаагүй хурдан гулсана.';

  @override
  String get afterHoursCastPerfect => 'Төгс буулт';

  @override
  String get afterHoursCastPerfectLine =>
      'Яг тааруулж буулгавал өрөлт арай өргөн болно.';

  @override
  String get afterHoursCastBoxSet => 'Хайрцагтай багц';

  @override
  String get afterHoursCastBoxSetLine =>
      'Дараалан 3 төгс буулт хийвэл өрөлт нэлээд өргөснө.';

  @override
  String get afterHoursCastDeadPixel => 'Үхсэн пиксел';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Арилсан блокоос унана. Баривал гүйлгэх мөр богиносно.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Нэг цохилтоор арилна.';

  @override
  String get afterHoursCastKeyframe => 'Түлхүүр кадр';

  @override
  String get afterHoursCastKeyframeLine => '3 цохилт дааж, нэмэлт хүч унагана.';

  @override
  String get afterHoursCastHdrLine =>
      '8 секундийн турш гүйлгэх мөр 2 дахин өргөснө.';

  @override
  String get afterHoursCastBufferNet => 'Буфер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Гүйлгэх мөрийн доор нэг алдаанаас аврах тор.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Товшиж үсэрнэ, агаарт дахин товшиж тал солино. Өөрийн тал руу шударч гулгана.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Зүүн, Баруун товчоор гүйлгэх мөрийг гулсуулна.';

  @override
  String get remoteMediaNotificationTitle => 'Алсын тоглуулалтын мэдэгдэл';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Өөр төхөөрөмж дээр үзэж байх үед системийн медиа удирдлагыг харуулах';

  @override
  String get remoteActivityWatching => 'Moonfin дээр үзэж байна';

  @override
  String get remoteActivityListening => 'Moonfin дээр сонсож байна';

  @override
  String get clickpadSeeking => 'Clickpad-аар гүйлгэхийг зөвшөөрөх';

  @override
  String get clickpadSeekingDescription =>
      'Зүүн, Баруун болон мэдрэгчтэй хавтангийн шудралтаар хэзээ гүйлгэхийг тохируулна. Бусад үед эхний үйлдэл удирдлагыг харуулна.';

  @override
  String get clickpadSeekingControlsVisible => 'Удирдлага харагдаж байхад';

  @override
  String get clickpadSeekingPausedOnly => 'Зөвхөн түр зогсоосон үед';

  @override
  String get topNavbarStyle => 'Дээд самбарын загвар';

  @override
  String get topNavbarStyleClassic => 'Сонгодог';

  @override
  String get topNavbarStyleTabline => 'Шугаман таб';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандарт самбар';

  @override
  String get topNavbarStyleTablineHint =>
      'Хүрээгүй, доогуур зураастай текст табууд';

  @override
  String get topNavbarStyleAtlasHint =>
      'Таб дээр дарахад хурдан холбоос, зурагтай самбар нээгдэнэ';

  @override
  String get sidebarStyle => 'Хажуугийн самбарын загвар';

  @override
  String get sidebarStyleClassic => 'Сонгодог';

  @override
  String get sidebarStyleReel => 'Хүрд';

  @override
  String get sidebarStyleMosaic => 'Мозайк';

  @override
  String get sidebarStyleClassicHint => 'Стандарт хажуугийн самбар';

  @override
  String get sidebarStyleReelHint => 'Хэсгүүдээр эргэлдэх хүрд';

  @override
  String get sidebarStyleMosaicHint => 'Сангийн зурагтай хавтангуудын самбар';

  @override
  String navContinueIn(String section) {
    return '$section хэсгээс үргэлжлүүлэх';
  }

  @override
  String navFeatured(String title) {
    return 'Онцлох: $title';
  }

  @override
  String get navOpenMenu => 'Цэс нээх';

  @override
  String get navReelSwipeHint => 'Шударч эргүүл, орох бол голд нь товш';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Танд таалагддаг: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Таны үзсэнд тулгуурлан';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Таны үзсэнд тулгуурлан: $title';
  }

  @override
  String get siloSectionForYou => 'Танд зориулав';

  @override
  String get siloSectionHiddenGems => 'Нуугдмал эрдэнэс';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Таны сан дахь өндөр үнэлгээтэй бүтээлүүд';

  @override
  String get siloSectionNextInYourSeries => 'Цувралын дараагийн анги';

  @override
  String get siloSectionPickedFromYourHistory => 'Таны үзсэн түүхээс сонгосон';

  @override
  String get siloSectionPopularOnServer => 'Энэ серверийн алдартай бүтээлүүд';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Тантай төстэй профайлуудын таалсан';

  @override
  String get siloSectionRandomPicks => 'Санамсаргүй сонголт';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Шинээр нэмэгдсэн аудио номууд';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Шинээр нэмэгдсэн цахим номууд';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library санд шинээр нэмэгдсэн';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Шинээр нэмэгдсэн манга';

  @override
  String get siloSectionRecentlyAddedMovies => 'Шинээр нэмэгдсэн кинонууд';

  @override
  String get siloSectionRecentlyAddedTv => 'Шинээр нэмэгдсэн цувралууд';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Саяхан гарсан аудио номууд';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Саяхан гарсан цахим номууд';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library санд саяхан гарсан ангиуд';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library санд саяхан гарсан';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Саяхан гарсан манга';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Саяхан гарсан кинонууд';

  @override
  String get siloSectionRecommendedForYou => 'Танд санал болгох';

  @override
  String get siloSectionReturningShows => 'Эргэн ирсэн цувралууд';

  @override
  String get siloSectionSeasonalChristmasClassics =>
      'Зул сарын сонгодог кинонууд';

  @override
  String get siloSectionSeasonalChristmasComedies =>
      'Зул сарын инээдмийн кинонууд';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Гэр бүлийн Зул сар';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Зул сарын дуртай кинонууд';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Зул сар';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Зул сарын романтик инээдмийн кинонууд';

  @override
  String get siloSectionSeasonalEasterFaith => 'Улаан өндөгний баярын түүхүүд';

  @override
  String get siloSectionSeasonalEasterFamily =>
      'Улаан өндөгний баярын кинонууд';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Гэр бүлийн дуртай кинонууд';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Гэр бүлийн киноны үдэш';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Хэллоуины анимэйшн';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Гэр бүлийн Хэллоуин';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Хэллоуины дуртай бүтээлүүд';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Хэллоуины аймшиг';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Хэллоуины цуврал';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Шинэ жилийн кинонууд';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Бямба гарагийн өглөөний хүүхэлдэйн кинонууд';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Бямба гарагийн өглөөний дуртай бүтээлүүд';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-ээд оны бямба гаргийн өглөө';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ирланд кино';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ирланд ТВ';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Зуны хит кинонууд';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Зуны сонгодог кинонууд';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Зуны дурсамж';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Талархлын баярын кинонууд';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Сэтгэл сэргээх дуртай бүтээлүүд';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Валентины дуртай бүтээлүүд';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Сонгодог хайрын түүхүүд';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Романтик драмууд';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Валентины романтик инээдэм';

  @override
  String get siloSectionSeasonalPicks => 'Улирлын сонголт';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Шилдэг $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Өнөөдрийн шилдэг сонголт';

  @override
  String get siloSectionTopRated => 'Өндөр үнэлгээтэй';

  @override
  String get siloSectionTopRatedMovies => 'Өндөр үнэлгээтэй кинонууд';

  @override
  String get siloSectionTopRatedTv => 'Өндөр үнэлгээтэй цувралууд';

  @override
  String get siloSectionTrendingOnServer => 'Сервер дэх тренд';

  @override
  String get siloSectionTrendingThisWeek => 'Энэ долоо хоногийн тренд';

  @override
  String get recordingsScopeMine => 'Минийх';

  @override
  String get recordingsScopeEveryone => 'Бүгдийнх';

  @override
  String get myRecordings => 'Миний бичлэгүүд';

  @override
  String get myRecordingsEmpty => 'Таны товлосон бичлэгүүд энд харагдана.';

  @override
  String get addToMyRecordings => 'Миний бичлэгүүдэд нэмэх';

  @override
  String get addedToMyRecordings => 'Миний бичлэгүүдэд нэмэгдлээ';

  @override
  String get addSeriesToMyRecordings => 'Цувралыг миний бичлэгүүдэд нэмэх';

  @override
  String ownerRecordingOne(String name) {
    return '$name үүнийг бичиж байна';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first болон $second үүнийг бичиж байна';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Өөр $count хэрэглэгч үүнийг бичиж байна',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name бас үүнийг хүлээж байна';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first болон $second бас үүнийг хүлээж байна';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Өөр $count хэрэглэгч мөн үүнийг хүлээж байна',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Энэ нь $name хэрэглэгчийн Миний бичлэгүүд хэсэгт бас байна. Цуцалбал хүн бүрийн хувьд зогсоно.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Энэ нь $first, $second хоёрын Миний бичлэгүүд хэсэгт бас байна. Цуцалбал хүн бүрийн хувьд зогсоно.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Өөр $count хэрэглэгчийн \"Миний бичлэгүүд\" хэсэгт энэ мөн бий. Цуцалбал бүх хүний бичлэг зогсоно.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name мөн үүнийг Миний бичлэгүүд жагсаалтад нэмсэн байна. Устгавал бүх хэрэглэгчдээс хасагдана.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first болон $second мөн үүнийг Миний бичлэгүүд жагсаалтад нэмсэн байна. Устгавал бүх хэрэглэгчдээс хасагдана.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Өөр $count хэрэглэгчийн \"Миний бичлэгүүд\" хэсэгт энэ мөн бий. Устгавал бүх хүнээс хасагдана.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Хадгалах';

  @override
  String get sharedCancelForEveryone => 'Бүх хэрэглэгчдэд цуцлах';

  @override
  String get sharedDeleteForEveryone => 'Бүх хэрэглэгчдэд устгах';

  @override
  String get sharedSeriesChange =>
      'Бусад хэрэглэгчид мөн энэ цувралыг бичиж байна. Өөрчлөлт бүгдэд үйлчилнэ.';

  @override
  String get sharedKeepAsIs => 'Хэвээр үлдээх';

  @override
  String get sharedChangeForEveryone => 'Бүх хэрэглэгчдэд өөрчлөх';

  @override
  String get showOriginalTitle => 'Эх нэр харуулах';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Орчуулсан нэрээс өөр бол дэлгэрэнгүй хуудсанд эх нэрийг харуулах';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Орчуулсан нэрээс өөр бол сангийн бүтээлүүдэд эх нэрийг харуулах';

  @override
  String get originalTitleModeOff => 'Унтраах';

  @override
  String get originalTitleModeReplace => 'Эх нэр харуулах';

  @override
  String get originalTitleModeSubtitle => 'Дэд гарчиг хэлбэрээр харуулах';

  @override
  String get originalTitleModeParentheses => 'Хаалтад харуулах';

  @override
  String get readerLayoutSingle => 'Нэг хуудас';

  @override
  String get readerLayoutTwoPage => 'Хоёр хуудас';

  @override
  String get readerLayoutVertical => 'Босоо';

  @override
  String get readerRightToLeft => 'Баруунаас зүүн тийш (манга)';

  @override
  String get readerLeftToRight => 'Зүүнээс баруун тийш';

  @override
  String get readerThumbnails => 'Жижиг зургууд';

  @override
  String get readerHighlight => 'Тодруулах';

  @override
  String get readerHighlightSaved => 'Тодруулга хадгалагдлаа';

  @override
  String get readerTextSelected => 'Текст сонгогдлоо';

  @override
  String get readerSearchInDocument => 'Баримтаас хайх';

  @override
  String get readerContents => 'Агуулга';

  @override
  String get readerHighlights => 'Тодруулгууд';

  @override
  String get readerNoHighlights => 'Одоогоор тодруулга алга';

  @override
  String get readerSettings => 'Унших тохиргоо';

  @override
  String get readerThemeOriginal => 'Жинхэнэ';

  @override
  String get readerThemePaper => 'Цаас';

  @override
  String get readerThemeQuiet => 'Нам гүм';

  @override
  String get readerThemeCalm => 'Тайван';

  @override
  String get readerThemeNight => 'Шөнө';

  @override
  String get readerFontSystem => 'Системийн';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'Хоёр талд тэгшлэх';

  @override
  String get readerBold => 'Тод';

  @override
  String get readerScroll => 'Гүйлгэх';

  @override
  String get readerInvertColors => 'Өнгө урвуулах';

  @override
  String get readerMarkRead => 'Уншсанаар тэмдэглэх';

  @override
  String get readerReload => 'Дахин ачаалах';

  @override
  String get readerFontBook => 'Ном';

  @override
  String get readerLinkFailed => 'Энэ холбоосыг нээж чадсангүй';

  @override
  String get readerFitPage => 'Хуудас багтаах';

  @override
  String get readerFitWidth => 'Өргөнд тааруулах';

  @override
  String get readerFitHeight => 'Өндөрт тааруулах';

  @override
  String get readerZoom => 'Томруулах';

  @override
  String get readerReadNextIssue => 'Дараагийн дугаарыг унших';

  @override
  String get readerPdfWrongPassword =>
      'Энэ нууц үгээр PDF файлыг нээж чадсангүй';

  @override
  String get shufflePickBadge => 'СОНГОХОД ТУСЛАХ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Асуулт $current/$total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current/$total';
  }

  @override
  String get shufflePickYourAnswers => 'ТАНЫ ХАРИУЛТУУД';

  @override
  String get shufflePickChange => 'Өөрчлөх';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'АСУУЛТ $number';
  }

  @override
  String get shufflePickTypeTitle => 'Кино юу, цуврал уу?';

  @override
  String get shufflePickTypeSub =>
      'Нэгийг нь сонгоно уу, эсвэл аль нь ч болно.';

  @override
  String get shufflePickMovie => 'Кино';

  @override
  String get shufflePickShow => 'Цуврал';

  @override
  String get shufflePickEither => 'Аль нь ч болно';

  @override
  String get shufflePickAnythingGoes => 'Юу ч байсан болно';

  @override
  String get shufflePickMovieOrShow => 'Кино эсвэл цуврал';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString кино',
      one: '1 кино',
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
      other: '$countString цуврал',
      one: '1 цуврал',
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
      other: '$countString бүтээл',
      one: '1 бүтээл',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Аль сангаас вэ?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Зөвхөн кинотой сангуудыг харуулж байна.';

  @override
  String get shufflePickLibrarySubShows =>
      'Зөвхөн цувралтай сангуудыг харуулж байна.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Зөвхөн кино эсвэл цувралтай сангуудыг харуулж байна.';

  @override
  String get shufflePickAllLibraries => 'Бүх сан';

  @override
  String get shufflePickGenreTitle => 'Сонирхож буй төрөл байна уу?';

  @override
  String get shufflePickGenreSub =>
      'Нэгийг нь сонгоно уу, эсвэл нээлттэй үлдээж болно.';

  @override
  String get shufflePickAnyGenre => 'Ямар ч төрөл';

  @override
  String get shufflePickTimeTitle => 'Танд хэр их цаг байна вэ?';

  @override
  String get shufflePickTimeSub => 'Зөвхөн цагт таарсан кино санал болгоно.';

  @override
  String get shufflePickTimeShort => '90 минутаас богино';

  @override
  String get shufflePickTimeShortHint => 'Богинохон үзвэр';

  @override
  String get shufflePickTimeNormal => '2 цаг орчим';

  @override
  String get shufflePickTimeNormalHint => 'Ердийн кино үдэш';

  @override
  String get shufflePickTimeLong => 'Урт кино';

  @override
  String get shufflePickTimeLongHint => 'Урт кино ч болно';

  @override
  String get shufflePickDoesntMatter => 'Хамаагүй';

  @override
  String get shufflePickAnyLength => 'Хугацаа хамаагүй';

  @override
  String get shufflePickSeenTitle => 'Өмнө нь үзсэн үү?';

  @override
  String get shufflePickSeenSub =>
      'Шинэ бүтээл сонгож эсвэл хуучин дуртайгаа дахин үзэж болно.';

  @override
  String get shufflePickSomethingNew => 'Шинэ бүтээл';

  @override
  String get shufflePickSomethingNewHint => 'Өмнө нь үзээгүй';

  @override
  String get shufflePickRewatch => 'Дахин үзэх';

  @override
  String get shufflePickRewatchHint => 'Хуучин дуртай бүтээл';

  @override
  String get shufflePickSeenOrNot => 'Үзсэн эсэх хамаагүй';

  @override
  String get shufflePickProgressTitle =>
      'Шинэ цуврал уу, эсвэл үргэлжлүүлэн үзэх үү?';

  @override
  String get shufflePickProgressSub =>
      'Шинэ цуврал эхлүүлж эсвэл үзэж байснаа үргэлжлүүлж болно.';

  @override
  String get shufflePickStartNew => 'Шинэ цуврал эхлүүлэх';

  @override
  String get shufflePickStartNewHint => 'Эхлүүлээгүй цувралууд';

  @override
  String get shufflePickKeepWatching => 'Үргэлжлүүлэн үзэх';

  @override
  String get shufflePickKeepWatchingHint => 'Орхисон хэсгээсээ үргэлжлүүлэх';

  @override
  String get shufflePickNewOrStarted => 'Шинэ эсвэл эхлүүлсэн';

  @override
  String get shufflePickSurprise => 'Гэнэтийн сонголт';

  @override
  String get shufflePickPicked => 'ТАНД ЗОРИУЛАН СОНГОСОН';

  @override
  String get shufflePickClosest => 'ХАМГИЙН ОЙР ТОХИРОЛ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Бүх хариултад тохирох зүйл олдсонгүй, тиймээс $answers гэсэн хариултуудыг алгасаж сонголоо.',
      one:
          'Бүх хариултад тохирох зүйл олдсонгүй, тиймээс $answers гэсэн хариултыг алгасаж сонголоо.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'үзсэн эсэх';

  @override
  String get shufflePickRelaxProgress => 'шинэ эсвэл эхлүүлсэн';

  @override
  String get shufflePickRelaxTime => 'хугацаа';

  @override
  String get shufflePickRelaxGenre => 'төрөл';

  @override
  String get shufflePickRelaxLibrary => 'сан';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first болон $second';
  }

  @override
  String get shufflePickMoreInfo => 'Дэлгэрэнгүй';

  @override
  String get shufflePickNotThisOne => 'Энэ биш';

  @override
  String get shufflePickShuffleAgain => 'Дахин холих';

  @override
  String get shufflePickStartOver => 'Дахин эхлэх';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Тохирох $totalString бүтээлээс $current-р сонголт',
      one: 'Тохирох 1 бүтээлээс $current-р сонголт',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'МӨН ТОХИРОХ БҮТЭЭЛҮҮД';

  @override
  String get shufflePickInProgress => 'Үзэж байгаа';

  @override
  String get shufflePickNothing => 'Сонгох бүтээл алга';

  @override
  String get shufflePickLoadFailed => 'Серверээс ачаалж чадсангүй.';

  @override
  String get subtitleSyncTitle => 'Аудиотой синхрончлох';

  @override
  String get subtitleSyncAction => 'Синхрончлох';

  @override
  String get subtitleSyncReset => 'Цагийн тааруулалт сэргээх';

  @override
  String get subtitleSyncOriginalTiming => 'Анхны цагийн тааруулалт';

  @override
  String get subtitleSyncHint =>
      'Сервер аудиог сонсож, хадмал орчуулгын цагийг тааруулна. Урт видео дээр хэдэн минут зарцуулж магадгүй.';

  @override
  String get subtitleSyncQueued => 'Серверийг хүлээж байна';

  @override
  String get subtitleSyncAnalyzing => 'Аудио сонсож байна';

  @override
  String get subtitleSyncMatching => 'Хадмал орчуулга тааруулж байна';

  @override
  String get subtitleSyncAlreadySynced =>
      'Хадмал орчуулга аудиотой аль хэдийн таарч байна.';

  @override
  String get subtitleSyncNoMatch =>
      'Энэ хадмал орчуулга аудиотой таарахгүй байна. Өөр хувилбарынх байх магадлалтай.';

  @override
  String get subtitleSyncNoAudio =>
      'Сервер энэ видеоны аудиог уншиж чадахгүй байна.';

  @override
  String get subtitleSyncUnavailable =>
      'Сервер одоогоор хадмал орчуулга синхрончлох боломжгүй байна. Дараа дахин оролдоно уу.';

  @override
  String get subtitleSyncChanged =>
      'Синхрончлох явцад хадмал орчуулга өөрчлөгдсөн байна. Дахин оролдоно уу.';

  @override
  String get subtitleSyncFailed => 'Хадмал орчуулгыг синхрончилж чадсангүй.';

  @override
  String get subtitleSyncResetDone => 'Анхны цагийн тааруулалтыг сэргээлээ.';

  @override
  String get subtitleSyncError =>
      'Серверийн хадмал орчуулгын синхрончлолтой холбогдож чадсангүй.';

  @override
  String get subtitleSyncForbidden =>
      'Энэ бүртгэлээр хадмал орчуулга синхрончлох боломжгүй.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Синхрончлогдсон ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сервер синхрончилсоор байна. Шинэ цагийн тааруулга дараагийн удаа хадмал орчуулга ачаалахад харагдана.';

  @override
  String get favoriteMoviesRow => 'Дуртай кинонууд';

  @override
  String get favoriteSeriesRow => 'Дуртай цувралууд';

  @override
  String get favoriteEpisodesRow => 'Дуртай ангиуд';

  @override
  String get favoritePeopleRow => 'Дуртай хүмүүс';

  @override
  String get favoriteArtistsRow => 'Дуртай уран бүтээлчид';

  @override
  String get favoriteMusicVideosRow => 'Дуртай хөгжмийн клипүүд';

  @override
  String get favoriteAlbumsRow => 'Дуртай цомгууд';

  @override
  String get favoriteSongsRow => 'Дуртай дуунууд';

  @override
  String get imdbListsTitle => 'IMDb жагсаалтууд';

  @override
  String get imdbListsSubtitle => 'IMDb чартын мөрүүдийг эрэмбэлэх.';

  @override
  String get tmdbListsTitle => 'TMDB жагсаалтууд';

  @override
  String get tmdbListsSubtitle => 'TMDB чартын мөрүүдийг эрэмбэлэх.';

  @override
  String get tmdbListsNeedsKey =>
      'Энэ боломжийг ашиглахын тулд Moonbase тохиргоонд TMDB API түлхүүрийг тохируулсан байх шаардлагатай.';

  @override
  String get seerrRowsTitle => 'Seerr мөрүүд';

  @override
  String get seerrRowsSubtitle =>
      'Seerr-ийн \"Сонирхох\" мөрүүдийг тохируулах.';

  @override
  String get customRowsTitle => 'Тусгай мөрүүд';

  @override
  String get customRowsSubtitle =>
      'АХИСАН: Төрөл бүрийн эх сурвалжаас нүүр хуудасны тусгай мөрүүдийг тохируулах.';

  @override
  String get mediaTypeBadgesTitle => 'Медиа төрлийн шошго';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Нүүр дэлгэцийн гадаад мөрийн картууд дээр КИНО / ЦУВРАЛ шошго харуулах';

  @override
  String get refreshCustomRowsTitle => 'Тусгай мөрүүдийг шинэчлэх';

  @override
  String get refreshCustomRowsSubtitle =>
      'Тусгай мөрүүдийн кэшийг албадан бүрэн шинэчлэх.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Тусгай мөрүүдийг шинэчилж байна';

  @override
  String get refreshCustomRowsProgressBody =>
      'Тусгай мөрүүд болон тэдгээрийн кэшийг шинэчилж байна...';

  @override
  String get refreshCustomRowsDone => 'Тусгай мөрүүдийг шинэчиллээ.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Тусгай мөрүүдийг шинэчилж чадсангүй: $detail';
  }

  @override
  String get rewatchRowTitle => 'Дахин үзэх';

  @override
  String get displayRewatchRow => 'Дахин үзэх мөр харуулах';

  @override
  String get displayRewatchRowSubtitle =>
      'Нүүр хэсэгт Дахин үзэх мөрийг харуулна.';

  @override
  String get rewatchSortDescription =>
      'Үзэж дууссан бүтээлүүдийг эрэмбэлэх аргыг сонгох';

  @override
  String get rewatchSortRecentlyWatched => 'Саяхан үзсэн';

  @override
  String get rewatchSortRandom => 'Санамсаргүй';

  @override
  String get rewatchIncludeMovies => 'Кино оруулах';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Дахин үзэх мөрөнд үзсэн кинонуудыг харуулна';

  @override
  String get rewatchIncludeShows => 'Цуврал оруулах';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Дахин үзэх мөрөнд үзсэн цувралуудыг харуулна';

  @override
  String get rewatchIncludeCollections => 'Цуглуулга оруулах';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Дахин үзэх мөрөнд үзсэн цуглуулгуудыг харуулна';

  @override
  String get homeRowKindCollections => 'Цуглуулгын мөр';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server серверийн цуглуулгын мөр';
  }

  @override
  String get homeRowKindGenres => 'Төрлийн мөр';

  @override
  String get homeRowKindPlaylists => 'Тоглуулах жагсаалтын мөр';

  @override
  String get homeRowKindAudio => 'Аудио мөр';

  @override
  String get stillWatchingPromptDescription =>
      'X анги дараалан үзсэний дараа Үргэлжлүүлэн үзэх эсэхийг асууна.';

  @override
  String get audioRedetectTitle => 'Дахин илрүүлж, санал болгосныг хэрэглэх';

  @override
  String get audioRedetectSubtitle =>
      'Аудио илрүүлэлтийг дахин хийж, санал болгосон тохиргоо руу буцаах.';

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
