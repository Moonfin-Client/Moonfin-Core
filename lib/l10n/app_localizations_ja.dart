// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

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
  String get animeMarkerPending => '保留中';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => '表示言語';

  @override
  String get systemLanguageDefault => 'システムのデフォルト';

  @override
  String get signIn => 'サインイン';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => '空';

  @override
  String connectingToServer(String serverName) {
    return '$serverName に接続しています';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'パスワード';

  @override
  String get username => 'ユーザー名';

  @override
  String get email => '電子メール';

  @override
  String get quickConnectInstruction => 'サーバーの Web ダッシュボードに次のコードを入力します。';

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
  String get waitingForAuthorization => '承認を待っています...';

  @override
  String get back => '戻る';

  @override
  String get serverUnavailable => 'サーバーが利用できません';

  @override
  String get loginFailed => 'ログインに失敗しました';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect を利用できません: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect を利用できません ($status): $detail';
  }

  @override
  String get whosWatching => '誰が見てるの？';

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
  String get accountActive => 'アクティブ';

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
  String get avatarPickerPeople => '人々';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => '今';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'ユーザーの追加';

  @override
  String get selectServer => 'サーバーの選択';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin バージョン $version';
  }

  @override
  String get savedServers => '保存されたサーバー';

  @override
  String get discoveredServers => '検出されたサーバー';

  @override
  String get noneFound => '何も見つかりませんでした';

  @override
  String get unableToConnectToServer => 'サーバーに接続できません';

  @override
  String get addServer => 'サーバーの追加';

  @override
  String get embyConnect => 'Emby 接続';

  @override
  String get removeServer => 'サーバーの削除';

  @override
  String removeServerConfirmation(String serverName) {
    return '「$serverName」をサーバー一覧から削除しますか?';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get remove => '削除';

  @override
  String get connectToServer => 'サーバーに接続する';

  @override
  String get serverAddress => 'サーバーアドレス';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => '接続する';

  @override
  String get secureStorageUnavailable => '安全なストレージが使用不可';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin はシステム キーリングにアクセスできませんでした。ログインは続行できますが、キーリングのロックが解除されるまで安全なトークン ストレージを利用できなくなる可能性があります。';

  @override
  String get ok => 'わかりました';

  @override
  String get settingsAppearanceTheme => 'アプリのテーマ';

  @override
  String get detailScreenStyle => '詳細画面のスタイル';

  @override
  String get detailScreenStyleSubtitle =>
      'クラシックは従来の Moonfin の中央寄せレイアウトです。モダンはレスポンシブなシネマティックレイアウトです。';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'クラシック';

  @override
  String get detailScreenStyleModern => 'モダン';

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
  String get spotlightCollectionsCard => 'コレクション';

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
  String get detailScreenStylePremiere => 'プレミア公開';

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
  String get expandedTabs => 'タブの自動展開';

  @override
  String get expandedTabsSubtitle => 'タブを移動すると内容を自動的に表示します。オフにすると各タブを手動で開閉します。';

  @override
  String get showTechnicalDetails => '技術情報を表示しますか?';

  @override
  String get showTechnicalDetailsSubtitle => 'バナーの概要にコーデック、解像度、ストリーム情報を表示します';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'おすすめシステム';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends のローカルライブラリ用アルゴリズム、またはオンラインの TMDb 類似度指標を使用します。注: オンラインのおすすめには Seerr 連携が必要です。';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb 類似度';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap => '視聴年齢制限の上限を適用しますか?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moonfin Recommends のおすすめを対象作品の視聴年齢制限で絞り込みます';

  @override
  String get interfaceStyle => 'インターフェーススタイル';

  @override
  String get interfaceStyleSubtitle =>
      '自動はお使いのデバイスに合わせます。Apple または Material を選ぶと外観を固定できます。';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'クラシック';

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
  String get interfaceStyleAutomatic => '自動';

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
  String get interfaceLayoutAutomatic => '自動';

  @override
  String get interfaceLayoutTv => 'テレビ';

  @override
  String get interfaceLayoutDesktop => 'デスクトップ';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'グラスの品質';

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
      '自動はこのデバイスに最適なグラス効果を選びます。フルは本物のぼかしを使用し、軽量は GPU 負荷を抑えた軽いグラスを使用します。';

  @override
  String get glassQualityAuto => '自動';

  @override
  String get glassQualityFull => 'フル';

  @override
  String get glassQualityReduced => '軽量';

  @override
  String get performanceMode => 'パフォーマンス';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => '自動';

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
  String get rendererModeAuto => '自動';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'アプリを再起動せずに Moonfin と Neon Pulse を切り替える';

  @override
  String get customThemeTitle => 'カスタムテーマ';

  @override
  String get customThemeSubtitle =>
      'カスタムテーマは Moonfin 全体の見た目を変更します。好みに合わせて選択してください。';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'クラシック';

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
  String get themeMoonfinSubtitle => '皆さんが気に入った現在の Moonfin の外観';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'マゼンタの輝き、シアンのテキスト、より強いクロムコントラストを備えた Synthwave スタイル';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      '流れるグラデーション背景、すりガラスの表面、Apple ブルーのアクセントを備えたリキッドグラス風スタイル';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      '太めのパレット、角張った枠線、くっきりしたドロップシャドウ、ピクセルフォントによるレトロなドット絵風スタイル';

  @override
  String get embyConnectSignInSubtitle => 'Emby Connect アカウントでサインインする';

  @override
  String get emailOrUsername => 'メールアドレスまたはユーザー名';

  @override
  String get selectAServer => 'サーバーを選択してください';

  @override
  String get tryAgain => 'もう一度やり直してください';

  @override
  String get noLinkedServers => 'この Emby Connect アカウントにリンクされているサーバーはありません';

  @override
  String get invalidEmbyConnectCredentials => '無効な Emby Connect 認証情報';

  @override
  String get invalidEmbyConnectLogin => '無効な Emby Connect ユーザー名またはパスワード';

  @override
  String get embyConnectExchangeNotSupported =>
      'サーバーはEmby Connect交換をサポートしていません';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect または選択したサーバーへの接続中にネットワーク エラーが発生しました';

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
  String get loadingLinkedServers => 'リンクサーバーをロード中...';

  @override
  String get connectingToServerEllipsis => 'サーバーに接続しています...';

  @override
  String get noReachableAddress => '到達可能なアドレスが指定されていません';

  @override
  String get invalidServerExchangeResponse => 'サーバー交換エンドポイントからの無効な応答';

  @override
  String unableToConnectTo(String target) {
    return '$target に接続できません';
  }

  @override
  String get exitApp => 'Moonfin を終了しますか?';

  @override
  String get exitAppConfirmation => '終了してもよろしいですか?';

  @override
  String get exit => '出口';

  @override
  String get gameMenu => 'メニュー';

  @override
  String get gamePaused => '一時停止中';

  @override
  String get gameSaveState => 'ステートセーブ';

  @override
  String get games => 'ゲーム';

  @override
  String get gameLoadState => 'ステートロード';

  @override
  String get gameFastForward => '早送り';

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
  String get gameEmulatorSettings => 'エミュレーター設定';

  @override
  String get gameNoCoreOptions => 'このコアには調整できる設定がありません。';

  @override
  String get gameHoldToOpenMenu => '長押しでメニューを開く';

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
  String get gamePlaybackUnsupported => 'このデバイスではまだゲームを実行できません。';

  @override
  String get noHomeRowsLoaded => 'ホーム行をロードできませんでした';

  @override
  String get noHomeRowsHint => 'アクティブなホームセクションを更新または削減してみてください。';

  @override
  String get retryHomeRows => 'ホーム行の再試行';

  @override
  String get guide => 'ガイド';

  @override
  String get recordings => '録画';

  @override
  String get schedule => 'スケジュール';

  @override
  String get series => 'シリーズ';

  @override
  String get noItemsFound => '項目が見つかりませんでした';

  @override
  String get home => 'ホーム';

  @override
  String get browseAll => 'すべて参照';

  @override
  String get genres => 'ジャンル';

  @override
  String get collectionPlaceholder => 'ここにコレクションアイテムが表示されます';

  @override
  String get browseByLetter => '文字ごとに閲覧';

  @override
  String get alphabeticalBrowsePlaceholder => 'ここにアルファベット順の参照が表示されます';

  @override
  String get suggestions => '提案';

  @override
  String get suggestionsPlaceholder => 'おすすめのアイテムがここに表示されます';

  @override
  String get failedToLoadLibraries => 'ライブラリのロードに失敗しました';

  @override
  String get noLibrariesFound => 'ライブラリが見つかりませんでした';

  @override
  String get library => 'ライブラリ';

  @override
  String get displaySettings => '表示設定';

  @override
  String get allGenres => 'オールジャンル';

  @override
  String get noGenresFound => 'ジャンルが見つかりません';

  @override
  String failedToLoadFolderError(String error) {
    return 'フォルダーの読み込みに失敗しました: $error';
  }

  @override
  String get thisFolderIsEmpty => 'このフォルダは空です';

  @override
  String itemCountLabel(int count) {
    return '$count 件';
  }

  @override
  String get failedToLoadFavorites => 'お気に入りの読み込みに失敗しました';

  @override
  String get retry => 'リトライ';

  @override
  String get noFavoritesYet => 'まだお気に入りはありません';

  @override
  String get favorites => 'お気に入り';

  @override
  String totalCountItems(int count) {
    return '$count 件';
  }

  @override
  String get continuing => '継続中';

  @override
  String get ended => '終了しました';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => '並べ替えとフィルター';

  @override
  String get type => 'タイプ';

  @override
  String get sortBy => '並べ替え';

  @override
  String get display => '画面';

  @override
  String get imageType => '画像の種類';

  @override
  String get posterSize => 'ポスターサイズ';

  @override
  String get small => '小さい';

  @override
  String get medium => '中くらい';

  @override
  String get large => '大きい';

  @override
  String get extraLarge => '特大';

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
    return '$name — ジャンル';
  }

  @override
  String get views => 'ビュー';

  @override
  String get albums => 'アルバム';

  @override
  String get albumArtists => 'アルバムアーティスト';

  @override
  String get artists => 'アーティスト';

  @override
  String get bookmarks => 'ブックマーク';

  @override
  String get noSavedBookmarks => 'このタイトルにはまだブックマークが保存されていません。';

  @override
  String get openBook => '開いた本';

  @override
  String get chapter => '章';

  @override
  String get page => 'ページ';

  @override
  String get bookmark => 'ブックマーク';

  @override
  String get justNow => 'ちょうど今';

  @override
  String minutesAgo(int count) {
    return '$count 分前';
  }

  @override
  String hoursAgo(int count) {
    return '$count 時間前';
  }

  @override
  String daysAgo(int count) {
    return '$count 日前';
  }

  @override
  String get discoverySubjects => '発見の主題';

  @override
  String get apply => '適用';

  @override
  String get openLink => 'リンクを開く';

  @override
  String get scanWithYourPhone => '携帯電話でスキャン';

  @override
  String get audiobookGenres => 'オーディオブックのジャンル';

  @override
  String get scrollLeft => '左にスクロール';

  @override
  String get scrollRight => '右にスクロール';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => '現在このジャンルを読み込めませんでした。';

  @override
  String get continueReading => '続きを読む';

  @override
  String get savedHighlights => '保存されたハイライト';

  @override
  String get continueListening => '聞き続ける';

  @override
  String get listen => '聞く';

  @override
  String get resume => '再開';

  @override
  String get failedToLoadLibrary => 'ライブラリのロードに失敗しました';

  @override
  String get popularNow => '今人気の';

  @override
  String get savedForLater => '後で使用するために保存';

  @override
  String get topListens => 'トップリッスン';

  @override
  String get unreadDiscoveries => '未読の発見';

  @override
  String get pickUpAgain => '再びピックアップ';

  @override
  String get bookHighlightsDescription => 'ハイライト、お気に入り、または読書の進み具合を含む書籍。';

  @override
  String get handPickedFromLibrary => 'ライブラリから厳選しました。';

  @override
  String get handPickedFromListeningQueue => 'リスニング キューから厳選されます。';

  @override
  String get booksWithHighlights => 'ハイライト、お気に入り、または読書の進み具合のある本。';

  @override
  String get jumpBackNarration => '自分の場所を探すことなく、ナレーションに戻ります。';

  @override
  String get unreadBooksReady => '未読の本を次の静かな時間に備えます。';

  @override
  String get quickAccessFavorites => '何度も読み返す書籍にすばやくアクセスできます。';

  @override
  String get searchAudiobooks => 'オーディオブックを検索する';

  @override
  String get searchYourLibrary => 'ライブラリを検索する';

  @override
  String get pickUpStory => '中断したところから話を再開する';

  @override
  String get savedPlacesChapters => '保存した場所と未完了の章';

  @override
  String authorsCount(int count) {
    return '$count 人の著者';
  }

  @override
  String genresCount(int count) {
    return '$count ジャンル';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% 完了';
  }

  @override
  String get readyWhenYouAre => 'いつでも準備完了';

  @override
  String get details => '詳細';

  @override
  String get listeningRoom => 'リスニングルーム';

  @override
  String get bookmarksAndProgress => 'ブックマークと進捗状況';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '読書優先で並べた $count 作品。';
  }

  @override
  String get titles => 'タイトル';

  @override
  String get allTitles => 'すべてのタイトル';

  @override
  String get authors => '著者';

  @override
  String get browseByAuthor => '著者別に参照';

  @override
  String get browseByGenre => 'ジャンル別に見る';

  @override
  String get discover => '発見する';

  @override
  String get noBookmarkedItems => 'ブックマークされたアイテムはまだありません';

  @override
  String get nothingMatchesSection =>
      'このセクションに一致するものはまだありません。別のタブを試すか、ライブラリの同期が完了してから戻ってください。';

  @override
  String get audiobooks => 'オーディオブック';

  @override
  String noLabelFound(String label) {
    return '$labelが見つかりません';
  }

  @override
  String get folder => 'フォルダ';

  @override
  String get filters => 'フィルター';

  @override
  String get readingStatus => 'ステータスの読み取り';

  @override
  String get playedStatus => 'プレイ済みステータス';

  @override
  String get readStatus => '読む';

  @override
  String get watched => '視聴済み';

  @override
  String get unread => '未読';

  @override
  String get unwatched => '未視聴';

  @override
  String get seriesStatus => 'シリーズステータス';

  @override
  String get allLibraries => 'すべての図書館';

  @override
  String get books => '本';

  @override
  String get latestBooks => '最新の書籍';

  @override
  String get latestAudiobooks => '最新のオーディオブック';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 冊',
      one: '1 冊',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => '書籍';

  @override
  String get bookFormatAudiobook => 'オーディオブック';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'この著者の書籍は見つかりませんでした。';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% 読了';
  }

  @override
  String bookTimeLeft(String time) {
    return '残り $time';
  }

  @override
  String get bookHeroRead => '読む';

  @override
  String get bookHeroListen => '聴く';

  @override
  String get author => '著者';

  @override
  String get unknownAuthor => '作者不明';

  @override
  String get uncategorized => '未分類';

  @override
  String get overview => '概要';

  @override
  String get noLibrivoxDescription => 'このタイトルについては、LibriVox による説明がまだありません。';

  @override
  String get readers => '読者';

  @override
  String get openLinks => 'リンクを開く';

  @override
  String get librivoxPage => 'LibriVox ページ';

  @override
  String get internetArchive => 'インターネットアーカイブ';

  @override
  String get rssFeed => 'RSSフィード';

  @override
  String get downloadZip => 'ZIP をダウンロード';

  @override
  String sectionCountLabel(int count) {
    return '$count セクション';
  }

  @override
  String firstPublished(int year) {
    return '初版 $year 年';
  }

  @override
  String get noOpenLibraryOverview => 'このタイトルの Open Library からはまだ概要が入手できません。';

  @override
  String get subjects => '科目';

  @override
  String get all => '全て';

  @override
  String booksCount(int count) {
    return '$count 冊';
  }

  @override
  String get couldNotLoadSubject => '現在この件名を読み込めませんでした。';

  @override
  String get audiobookDetails => 'オーディオブックの詳細';

  @override
  String authorsCountTitle(int count) {
    return '$count 人の著者';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 冊のオーディオブック',
      one: '1 冊のオーディオブック',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'トラックリスト';

  @override
  String get itemListPlaceholder => 'ここにアイテム一覧が表示されます';

  @override
  String get failedToLoad => 'ロードに失敗しました';

  @override
  String get delete => '削除';

  @override
  String get save => '保存';

  @override
  String get moreLikeThis => 'もっと似たもの';

  @override
  String get castAndCrew => 'キャスト＆スタッフ';

  @override
  String get collection => 'コレクション';

  @override
  String get episodes => 'エピソード';

  @override
  String get nextUp => '次は次へ';

  @override
  String get seasons => 'シーズン';

  @override
  String get chapters => '章';

  @override
  String get features => '特徴';

  @override
  String get movies => '映画';

  @override
  String get musicVideos => 'ミュージックビデオ';

  @override
  String get other => '他の';

  @override
  String get discography => 'ディスコグラフィー';

  @override
  String get similarArtists => '似ているアーティスト';

  @override
  String get tableOfContents => '目次';

  @override
  String get tracklist => 'トラックリスト';

  @override
  String discNumber(int number) {
    return 'ディスク $number';
  }

  @override
  String get biography => 'バイオグラフィー';

  @override
  String get authorDetails => '著者詳細';

  @override
  String get noOverviewAvailable => 'このタイトルの概要はまだありません。';

  @override
  String get noBiographyAvailable => 'この著者の経歴はありません。';

  @override
  String get unableToLoadAuthorDetails => '現在、著者の詳細を読み込むことができません。';

  @override
  String published(int year) {
    return '$year 年発行';
  }

  @override
  String get publicationDateUnknown => '発行日不明';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count シーズン',
      one: '1 シーズン',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time に終了';
  }

  @override
  String get items => 'アイテム';

  @override
  String get extras => '特典';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'メイキング';

  @override
  String get deletedScenes => '未公開シーン';

  @override
  String get featurettes => 'フィーチャレット';

  @override
  String get interviews => 'インタビュー';

  @override
  String get scenes => 'シーン';

  @override
  String get shorts => '短編';

  @override
  String get trailers => '予告編';

  @override
  String timeRemaining(String time) {
    return '残り $time';
  }

  @override
  String endsIn(String time) {
    return '$time 後に終了';
  }

  @override
  String get view => 'ビュー';

  @override
  String get resumeReading => '読書を再開する';

  @override
  String get read => '読む';

  @override
  String resumeFrom(String position) {
    return '$position から再開';
  }

  @override
  String get play => '再生';

  @override
  String get startOver => '最初からやり直す';

  @override
  String get restart => '再起動';

  @override
  String get readOffline => 'オフラインで読む';

  @override
  String get playOffline => 'オフラインでプレイ';

  @override
  String get audio => 'オーディオ';

  @override
  String get subtitles => '字幕';

  @override
  String get version => 'バージョン';

  @override
  String get cast => 'キャスト';

  @override
  String get castMembers => 'キャスト';

  @override
  String get trailer => '予告編';

  @override
  String get finished => '終了した';

  @override
  String get favorited => 'お気に入りに追加しました';

  @override
  String get favorite => 'お気に入り';

  @override
  String get playlist => 'プレイリスト';

  @override
  String get downloaded => 'ダウンロード済み';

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
  String get downloadAll => 'すべてダウンロード';

  @override
  String get download => 'ダウンロード';

  @override
  String get deleteDownloaded => 'ダウンロード済みの削除';

  @override
  String get goToSeries => 'シリーズへ';

  @override
  String get goToAlbum => 'アルバムに移動';

  @override
  String get goToArtist => 'アーティストに移動';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'メタデータの編集';

  @override
  String get less => '少ない';

  @override
  String get more => 'もっと';

  @override
  String get deleteItem => '項目の削除';

  @override
  String get deletePlaylist => 'プレイリストの削除';

  @override
  String get deletePlaylistMessage => 'このプレイリストをサーバーから削除しますか?';

  @override
  String get deleteItemMessage => 'このアイテムをサーバーから削除しますか?';

  @override
  String get failedToDeletePlaylist => 'プレイリストの削除に失敗しました';

  @override
  String get failedToDeleteItem => 'アイテムの削除に失敗しました';

  @override
  String failedToDeleteItemWithError(String error) {
    return '削除に失敗しました: $error';
  }

  @override
  String get renamePlaylist => 'プレイリストの名前を変更する';

  @override
  String get playlistName => 'プレイリスト名';

  @override
  String get deleteDownloadedAlbum => 'ダウンロードしたアルバムを削除する';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '「$title」のダウンロード済みトラックを削除しますか?';
  }

  @override
  String get downloadedTracksDeleted => 'ダウンロードしたトラックが削除されました';

  @override
  String get downloadedTracksDeleteFailed => 'ダウンロードした一部のトラックが削除できませんでした';

  @override
  String get noTracksLoaded => 'トラックがロードされていません';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabelが読み込まれていません';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title をダウンロードしています ($count 件)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return '「$name」をサーバーから削除してもよろしいですか? この操作は取り消せません。';
  }

  @override
  String get itemDeleted => 'アイテムが削除されました';

  @override
  String get noPlayableTrailerFound => 'プレイ可能なトレーラーが見つかりません。';

  @override
  String unsupportedBookFormat(String extension) {
    return '対応していない書籍形式です: .$extension';
  }

  @override
  String get audioTrack => 'オーディオトラック';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => '字幕トラック';

  @override
  String get none => 'なし';

  @override
  String get downloadSubtitlesLabel => '字幕をダウンロード...';

  @override
  String get searchOpenSubtitlesPlugin => 'OpenSubtitles プラグインを使用して検索する';

  @override
  String get downloadSubtitles => '字幕をダウンロードする';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => '選択された字幕は無効です。';

  @override
  String subtitleDownloadedSelected(String name) {
    return '字幕をダウンロードして選択しました: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      '字幕をダウンロードしました。 Jellyfin が項目を更新している間、表示されるまでに少し時間がかかる場合があります。';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language のリモート字幕が見つかりませんでした。';
  }

  @override
  String get selectVersion => 'バージョンの選択';

  @override
  String versionNumber(int number) {
    return 'バージョン $number';
  }

  @override
  String get downloadAllQuality => 'すべてダウンロード — 品質';

  @override
  String get downloadQuality => 'ダウンロード品質';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => '中くらい';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => '携帯';

  @override
  String get originalFileNoReencoding => '元のファイル、再エンコードなし';

  @override
  String get originalFilesNoReencoding => '元のファイル、再エンコードなし';

  @override
  String get noEpisodesLoaded => 'エピソードがロードされていません';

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
    return '$name ($quality) をダウンロードしています...';
  }

  @override
  String get deleteDownloadedFiles => 'ダウンロードしたファイルを削除する';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabelのローカルファイルを削除しますか?\n\nストレージの空き容量が増えます。あとで再ダウンロードできます。';
  }

  @override
  String get downloadedFilesDeleted => 'ダウンロードしたファイルが削除されました';

  @override
  String get failedToDeleteFiles => 'ファイルの削除に失敗しました';

  @override
  String get deleteFiles => 'ファイルの削除';

  @override
  String get director => '監督';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => '監督';

  @override
  String get writer => '脚本';

  @override
  String get writers => '脚本家';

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
  String get studio => 'スタジオ';

  @override
  String studioMoreCount(int count) {
    return '他 $count 件';
  }

  @override
  String totalEpisodes(int count) {
    return '$count エピソード';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'エピソード $number';
  }

  @override
  String chapterNumber(int number) {
    return 'チャプター $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count トラック',
      one: '1 トラック',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count チャプター',
      one: '1 チャプター',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return '生誕 $date';
  }

  @override
  String died(String date) {
    return '没年 $date';
  }

  @override
  String age(int age) {
    return '$age 歳';
  }

  @override
  String get showLess => '表示を減らす';

  @override
  String get readMore => '続きを読む';

  @override
  String get shuffle => 'シャッフル';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'すべての音楽をシャッフル';

  @override
  String get carSignInPrompt => 'スマートフォンで Moonfin にサインインしてください';

  @override
  String get carServerUnreachable => 'サーバーに接続できません';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count ダウンロード';
  }

  @override
  String get perfectMatch => '完璧に一致';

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
  String get mono => 'モノラル';

  @override
  String get stereo => 'ステレオ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'リモート字幕の$actionには、このユーザーに Jellyfin の字幕管理権限が必要です。';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'リモート字幕の$actionを行うアイテムがサーバー上で見つかりませんでした。';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'リモート字幕の$actionに失敗しました: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'リモート字幕の$actionに失敗しました (HTTP $status)。';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'リモート字幕の$actionに失敗しました。';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '「$name」のダウンロード済みエピソードすべて';
  }

  @override
  String get deleteSeasonFiles => '今シーズンのダウンロードされたすべてのエピソード';

  @override
  String get stillWatching => 'まだご覧ですか?';

  @override
  String get unableToLoadTrailerStream => 'トレーラー ストリームをロードできません。';

  @override
  String get trailerTimedOut => 'トレーラーのロード中にタイムアウトが発生しました。';

  @override
  String get playbackFailedForTrailer => 'このトレーラーの再生に失敗しました。';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline => 'オフライン再生中はキャストできません。';

  @override
  String castActionFailed(String label, String error) {
    return '$label の操作に失敗しました: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'キャストの音量を変更できませんでした: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label のコントロール';
  }

  @override
  String get deviceVolume => 'デバイスボリューム';

  @override
  String get unavailable => '利用不可';

  @override
  String get pause => '一時停止';

  @override
  String get syncPosition => '同期位置';

  @override
  String stopCast(String label) {
    return '$label を停止';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'キューは空です';

  @override
  String trackNumber(int number) {
    return 'トラック $number';
  }

  @override
  String get remotePlayback => 'リモート再生';

  @override
  String get castingToGoogleCast => 'Google Cast へのキャスト';

  @override
  String get castingViaAirPlay => 'AirPlay 経由でキャストする';

  @override
  String get castingViaDlna => 'DLNA 経由でキャストする';

  @override
  String secondsCount(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get longPressToUnlock => '長押しするとロックが解除されます';

  @override
  String get off => 'オフ';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => '自動';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => '音声遅延';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => '字幕の遅延';

  @override
  String get reset => 'リセット';

  @override
  String get unknown => '未知';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => '再生情報';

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
  String get keyNameDelete => '削除';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'ホーム';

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
  String get playback => '再生';

  @override
  String get playMethod => '遊び方';

  @override
  String get directPlay => 'ダイレクトプレイ';

  @override
  String get directStream => 'ダイレクトストリーム';

  @override
  String get transcoding => 'トランスコーディング';

  @override
  String get transcodeReasons => 'トランスコードの理由';

  @override
  String get player => 'プレーヤー';

  @override
  String get container => '容器';

  @override
  String get bitrate => 'ビットレート';

  @override
  String get video => 'ビデオ';

  @override
  String get resolution => '解決';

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
  String get track => 'トラック';

  @override
  String get channels => 'チャンネル';

  @override
  String get format => '形式';

  @override
  String get external => '外部の';

  @override
  String get embedded => '埋め込み';

  @override
  String castSessionError(String protocol) {
    return '$protocol セッションエラー';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return '書籍の詳細の読み込みに失敗しました: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'アプリ内 EPUB レンダリングは、このプラットフォームではまだ利用できません。';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'この形式 (.$extension) はまだアプリ内で表示できません。';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'このプラットフォームでは、埋め込みドキュメントのレンダリングは利用できません。';

  @override
  String get couldNotOpenExternalViewer => '外部ビューアを開けませんでした。';

  @override
  String failedToOpenInAppReader(String error) {
    return 'アプリ内リーダーを開けませんでした: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label にはすでにブックマークがあります。';
  }

  @override
  String bookmarkAdded(String label) {
    return 'ブックマークを追加しました: $label';
  }

  @override
  String get noBookmarksYet =>
      'まだブックマークはありません。\n読書中にブックマーク アイコンをタップして、位置を保存します。';

  @override
  String get noTableOfContentsAvailable => '目次がありません';

  @override
  String pageLabel(int number) {
    return '$number ページ';
  }

  @override
  String get position => '位置';

  @override
  String get bookReader => 'ブックリーダー';

  @override
  String formatExtension(String extension) {
    return '形式: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% 読了';
  }

  @override
  String get updating => '更新中...';

  @override
  String get markUnread => '未読としてマークする';

  @override
  String get markAsRead => '既読としてマーク';

  @override
  String get reloadReader => 'リーダーのリロード';

  @override
  String get noPagesFound => 'ページが見つかりませんでした。';

  @override
  String get failedToDecodePageImage => 'ページ画像のデコードに失敗しました。';

  @override
  String resetZoom(String zoom) {
    return 'ズームをリセット (${zoom}x)';
  }

  @override
  String get singlePage => '単一ページ';

  @override
  String get twoPageSpread => '見開き2ページ';

  @override
  String get addBookmark => 'ブックマークを追加';

  @override
  String get bookmarksEllipsis => 'ブックマーク...';

  @override
  String get markedAsRead => '既読としてマークされました';

  @override
  String get markedAsUnread => '未読としてマークされています';

  @override
  String failedToUpdateReadState(String error) {
    return '既読状態を更新できませんでした: $error';
  }

  @override
  String get themeSystem => 'テーマ: システム';

  @override
  String get themeLight => 'テーマ: 光';

  @override
  String get themeDark => 'テーマ: ダーク';

  @override
  String get themeSepia => 'テーマ: セピア';

  @override
  String get invertColorsFixedLayout => '色を反転（固定レイアウト）';

  @override
  String get invertColorsPdf => '色を反転する (PDF)';

  @override
  String get preparingInAppReader => 'アプリ内リーダーを準備しています...';

  @override
  String get pdfDataNotAvailable => 'PDFデータはありません。';

  @override
  String get readerFallbackModeActive => 'リーダーフォールバックモードがアクティブです';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'このプラットフォームでは $extension ファイル用の組み込みドキュメントエンジンを利用できません。';
  }

  @override
  String get reloadReaderPlatformHint =>
      'サポートされているプラ​​ットフォーム ターゲット (Android、iOS、macOS) に切り替えた後、Reload Reader を使用します。';

  @override
  String get openExternally => '外部に開く';

  @override
  String get noEpubChaptersFound => 'EPUB の章が見つかりません。';

  @override
  String get readerNotReady => 'リーダーの準備ができていません。';

  @override
  String get seriesRecordings => 'シリーズ録音';

  @override
  String get now => '今';

  @override
  String get sports => 'スポーツ';

  @override
  String get news => 'ニュース';

  @override
  String get kids => 'キッズ';

  @override
  String get premiere => 'プレミア公開';

  @override
  String get guideRepeatBadge => '繰り返す';

  @override
  String get guideTimeline => 'ガイドのタイムライン';

  @override
  String failedToLoadGuide(String error) {
    return '番組表の読み込みに失敗しました: $error';
  }

  @override
  String get noChannelsFound => 'チャンネルが見つかりません';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'ライブ';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return '次: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '残り $minutes 分';
  }

  @override
  String guideHoursLeft(int hours) {
    return '残り $hours 時間';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '残り $hours 時間 $minutes 分';
  }

  @override
  String get movie => '映画';

  @override
  String get removedFromFavoriteChannels => 'お気に入りチャンネルから削除されました';

  @override
  String get addedToFavoriteChannels => 'お気に入りチャンネルに追加されました';

  @override
  String get failedToUpdateFavoriteChannel => 'お気に入りチャンネルの更新に失敗しました';

  @override
  String get unfavoriteChannel => 'お気に入りでないチャンネル';

  @override
  String get favoriteChannel => 'お気に入りのチャンネル';

  @override
  String get record => '録画予約';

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
  String get seriesRecordingAllEpisodes => '全エピソード';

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
  String get cancelRecordingAction => '録画をキャンセル';

  @override
  String get programSetToRecord => '番組の録画を予約しました';

  @override
  String get recordingCancelled => '録画をキャンセルしました';

  @override
  String get unableToCreateRecording => '録画を作成できません';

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
  String get watch => '視聴';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => '閉じる';

  @override
  String failedToPlayChannel(String name) {
    return '$name を再生できませんでした';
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
  String get failedToLoadRecordings => '録音のロードに失敗しました';

  @override
  String get scheduledInNext24Hours => '今後 24 時間以内に予定されている';

  @override
  String get recentRecordings => '最近の録音';

  @override
  String get tvSeries => '連続テレビ番組';

  @override
  String get failedToLoadSchedule => 'スケジュールの読み込みに失敗しました';

  @override
  String get noScheduledRecordings => '録画予約はありません';

  @override
  String get cancelRecording => '録音をキャンセルしますか?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '「$name」の録画予約をキャンセルしますか?';
  }

  @override
  String get no => 'いいえ';

  @override
  String get yesCancel => 'はい、キャンセルします';

  @override
  String get failedToCancelRecording => '録音のキャンセルに失敗しました';

  @override
  String get failedToLoadSeriesRecordings => 'シリーズ録画のロードに失敗しました';

  @override
  String get noSeriesRecordings => 'シリーズ録画なし';

  @override
  String get cancelSeriesRecording => 'シリーズ録画のキャンセル';

  @override
  String get cancelSeriesRecordingQuestion => 'シリーズ録画をキャンセルしますか?';

  @override
  String stopRecordingName(String name) {
    return '「$name」の録画を停止しますか?';
  }

  @override
  String get failedToCancelSeriesRecording => 'シリーズ録画のキャンセルに失敗しました';

  @override
  String get searchThisLibrary => 'このライブラリを検索...';

  @override
  String get searchEllipsis => '検索...';

  @override
  String noResultsForQuery(String query) {
    return '「$query」に一致する結果はありません';
  }

  @override
  String searchFailedError(String error) {
    return '検索に失敗しました: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr アカウントの種類';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => '地元';

  @override
  String get savedMedia => '保存されたメディア';

  @override
  String get tvShows => 'テレビ番組';

  @override
  String get music => '音楽';

  @override
  String get musicAlbums => '音楽アルバム';

  @override
  String get noMediaInFilter => 'このフィルタにはメディアがありません';

  @override
  String get noDownloadedMediaYet => 'ダウンロードされたメディアはまだありません';

  @override
  String get browseLibrary => 'ライブラリを参照する';

  @override
  String get deleteDownload => 'ダウンロードの削除';

  @override
  String removeItemAndFiles(String name) {
    return '「$name」とそのファイルを削除しますか?';
  }

  @override
  String tracksCount(int count) {
    return '$count トラック';
  }

  @override
  String get album => 'アルバム';

  @override
  String get playAlbum => 'アルバムを再生する';

  @override
  String failedToLoadAlbum(String error) {
    return 'アルバムの読み込みに失敗しました: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name のダウンロード済みトラックはありません。';
  }

  @override
  String get season => 'シーズン';

  @override
  String get errorLoadingEpisodes => 'エピソードの読み込みエラー';

  @override
  String get noDownloadedEpisodes => 'ダウンロードされたエピソードはありません';

  @override
  String get deleteEpisode => 'エピソードの削除';

  @override
  String removeName(String name) {
    return '「$name」を削除しますか?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes 分';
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
    return 'エピソード $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'シリーズが見つかりません';

  @override
  String get errorLoadingSeries => 'シリーズの読み込みエラー';

  @override
  String get downloadedEpisodes => 'ダウンロードされたエピソード';

  @override
  String seasonNumber(int number) {
    return 'シーズン $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'スペシャル';

  @override
  String get deleteSeason => 'シーズンの削除';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season のダウンロード済みエピソードをすべて削除しますか?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count エピソード',
      one: '1 エピソード',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ストレージ管理';

  @override
  String get storageBreakdown => 'ストレージの内訳';

  @override
  String get downloadedItems => 'ダウンロードしたアイテム';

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
  String get savedMediaRead => '読む';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => '名前';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'ストレージ制限';

  @override
  String get noLimit => '制限なし';

  @override
  String get deleteAllDownloads => 'すべてのダウンロードを削除';

  @override
  String get deleteAllDownloadsWarning =>
      'これにより、ダウンロードされたすべてのメディア ファイルが削除され、元に戻すことはできません。';

  @override
  String get deleteAll => 'すべて削除';

  @override
  String get deleteSelected => '選択したものを削除';

  @override
  String deleteSelectedCount(int count) {
    return 'ダウンロード済みの $count 件を削除しますか?';
  }

  @override
  String get musicAndAudiobooks => '音楽とオーディオブック';

  @override
  String get images => '画像';

  @override
  String get database => 'データベース';

  @override
  String ofStorageLimit(String limit) {
    return '/ 上限 $limit';
  }

  @override
  String get settings => '設定';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => '認証';

  @override
  String get autoLoginServerManagement => '自動ログイン、サーバー管理';

  @override
  String get pinCode => 'PINコード';

  @override
  String get setUpPinCodeProtection => 'PINコード保護を設定する';

  @override
  String get parentalControls => 'ペアレンタルコントロール';

  @override
  String get contentRatingRestrictions => 'コンテンツレーティングの制限';

  @override
  String get bitRateResolutionBehavior => 'ビットレート、解像度、動作';

  @override
  String get languageSizeAppearance => '言語、サイズ、外観';

  @override
  String get qualityStorage => '品質、保管';

  @override
  String get mediaRequestIntegration => 'メディアリクエストの統合';

  @override
  String get switchServer => 'スイッチサーバー';

  @override
  String get signOut => 'サインアウト';

  @override
  String get versionLicenses => 'バージョン、ライセンス';

  @override
  String get account => 'アカウント';

  @override
  String get signInAndSecurity => 'サインインとセキュリティ';

  @override
  String get administration => '管理';

  @override
  String get serverSettingsUsersLibraries => 'サーバー設定、ユーザー、ライブラリ';

  @override
  String get customization => 'カスタマイズ';

  @override
  String get themeAndLayout => 'テーマとレイアウト';

  @override
  String get videoAndSubtitles => 'ビデオと字幕';

  @override
  String get pluginAndRequests => 'プラグインとリクエスト';

  @override
  String get customizeAccountPlaybackInterface =>
      'アカウント、再生、インターフェースの動作をカスタマイズする';

  @override
  String optionsCount(int count) {
    return '$count 項目';
  }

  @override
  String get themeAndAppearance => 'テーマと外観';

  @override
  String get focusBorderColor => 'フォーカス境界線の色';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => '監視されているインジケーター';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'いつも';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => '未視聴を非表示にする';

  @override
  String get episodesOnly => 'エピソードのみ';

  @override
  String get never => '一度もない';

  @override
  String get focusExpansionAnimation => 'フォーカス拡張アニメーション';

  @override
  String get desktopUiScale => 'デスクトップ UI スケール';

  @override
  String get scaleFocusedCards => 'フォーカスまたはホバーされたカードとタイルを拡大縮小する';

  @override
  String get seriesThumbnails => 'シリーズのサムネイル';

  @override
  String get seriesThumbnailsDescription =>
      'エピソードのみ: 各行の画像タイプに一致するシリーズ アートワークを使用します';

  @override
  String get homeRowInfoOverlay => 'ホーム行情報オーバーレイ';

  @override
  String get showTitleMetadataOnHomeRows => 'ホーム行を参照するときにタイトルとメタデータを表示する';

  @override
  String get clockDisplay => '時計表示';

  @override
  String get inMenus => 'メニュー内';

  @override
  String get inVideo => 'ビデオで';

  @override
  String get seasonalEffects => '季節の影響';

  @override
  String get seasonalEffectsDescription => '視覚効果と季節の装飾';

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
  String get loadingAnimationSizeThumbnail => 'サムネイル';

  @override
  String get loadingAnimationSizeSmall => '小さい';

  @override
  String get loadingAnimationSizeMedium => '中くらい';

  @override
  String get loadingAnimationSizeLarge => '大きい';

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
  String get loadingAnimationPositionBouncing => 'バウンド';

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
  String get snow => '雪';

  @override
  String get fireworks => '花火';

  @override
  String get confetti => '紙吹雪';

  @override
  String get fallingLeaves => '落ち葉';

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
  String get seasonalDensityNormal => '普通';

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
  String get seasonalRowCountry => '国';

  @override
  String get seasonalRowCountryAuto => '自動';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => '他の';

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
  String get themeMusic => 'テーマ曲';

  @override
  String get playThemeMusicOnDetailPages => '詳細ページでテーマ音楽を再生する';

  @override
  String get themeMusicVolume => 'テーマ曲の音量';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'ホームロウズのテーマ音楽';

  @override
  String get playWhenBrowsingHomeScreen => 'ホーム画面閲覧時に再生';

  @override
  String get loopThemeMusic => 'テーマ音楽をループ再生';

  @override
  String get loopThemeMusicSubtitle => '1 回だけ再生せずにトラックを繰り返します';

  @override
  String get detailsBackgroundBlur => '詳細背景ぼかし';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => '背景ぼかしの閲覧';

  @override
  String get maxStreamingBitrate => '最大ストリーミングビットレート';

  @override
  String get maxResolution => '最大解像度';

  @override
  String get playerZoomMode => 'プレーヤーズームモード';

  @override
  String get settingsScrollWheelAction => 'マウスホイール';

  @override
  String get settingsScrollWheelActionDescription =>
      '再生中に映像の上でマウスホイールを回したときの動作を選択します。';

  @override
  String get scrollWheelActionOff => 'オフ';

  @override
  String get scrollWheelActionSeek => 'シーク (前後移動)';

  @override
  String get scrollWheelActionVolume => '音量';

  @override
  String get playerTooltipVolume => '音量';

  @override
  String get fit => 'フィット';

  @override
  String get autoCrop => '自動トリミング';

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
  String get stretch => 'ストレッチ';

  @override
  String get refreshRateSwitching => 'リフレッシュレートの切り替え';

  @override
  String get disabled => '無効';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'テレビのスケール';

  @override
  String get scaleOnDevice => 'デバイス上のスケール';

  @override
  String get trickPlay => 'トリックプレイ';

  @override
  String get showPreviewThumbnailsWhenSeeking => 'シーク時にプレビューのサムネイルを表示する';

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
  String get showDescriptionOnPause => '一時停止時に説明を表示';

  @override
  String get dimVideoShowOverview => '一時停止中にビデオを暗くして概要テキストを表示する';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSDロックボタン';

  @override
  String get osdLockButtonDescription => '長押しするまでタッチ入力をブロックするロック ボタンを表示します';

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
  String get detailMetadataStatus => 'シリーズステータス';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'ジャンル';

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
  String get detailSectionGroupOther => '他の';

  @override
  String get detailSectionLogo => 'ロゴ';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'キャッチフレーズ';

  @override
  String get detailSectionPoster => 'ポスター';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => '次は次へ';

  @override
  String get detailSectionLyrics => '歌詞';

  @override
  String get detailSectionCast => 'キャスト';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'スタジオ';

  @override
  String get detailSectionChapters => '章';

  @override
  String get detailSectionExtras => '特典';

  @override
  String get detailSectionCollections => 'コレクション';

  @override
  String get detailSectionMoreLikeThis => 'もっと似たもの';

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
  String get detailSectionSeerrRecommendations => '推奨事項';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => '出演作品';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'バイオグラフィー';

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
  String get upcomingEpisodeToday => '今日';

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
  String get moveUp => '上に移動';

  @override
  String get moveDown => '下に移動';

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
  String get audioBehavior => 'オーディオの動作';

  @override
  String get downmixToStereo => 'ステレオへのダウンミックス';

  @override
  String get defaultAudioLanguage => 'デフォルトの音声言語';

  @override
  String get fallbackAudioLanguage => '代替オーディオ言語';

  @override
  String get preferDefaultAudioTrack => '既定のオーディオトラックを優先';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => '音声解説トラックを優先';

  @override
  String get preferAudioDescriptionDescription => '通常のトラックよりも音声解説トラックを優先します。';

  @override
  String get autoServerDefault => '自動 (サーバーのデフォルト)';

  @override
  String get english => '英語';

  @override
  String get spanish => 'スペイン語';

  @override
  String get french => 'フランス語';

  @override
  String get german => 'ドイツ語';

  @override
  String get italian => 'イタリア語';

  @override
  String get portuguese => 'ポルトガル語';

  @override
  String get japanese => '日本語';

  @override
  String get korean => '韓国人';

  @override
  String get chinese => '中国語';

  @override
  String get russian => 'ロシア';

  @override
  String get arabic => 'アラビア語';

  @override
  String get hindi => 'ヒンディー語';

  @override
  String get dutch => 'オランダ語';

  @override
  String get swedish => 'スウェーデン語';

  @override
  String get norwegian => 'ノルウェー語';

  @override
  String get danish => 'デンマーク語';

  @override
  String get finnish => 'フィンランド語';

  @override
  String get polish => '研磨';

  @override
  String get ac3Passthrough => 'AC3 パススルー';

  @override
  String get dtsPassthrough => 'DTS パススルー';

  @override
  String get trueHdSupport => 'TrueHD のサポート';

  @override
  String get enableDtsPassthrough =>
      'DTS オーディオを AVR にのみビットストリームします。レシーバーのサポートと DTS ソース トラックが必要です';

  @override
  String get settingsAudioFallbackCodec => '代替オーディオコーデック';

  @override
  String get settingsAudioFallbackCodecDescription =>
      '元のストリームをダイレクト再生もパススルーもできない場合に、マルチチャンネルオーディオを変換する形式を選択します。';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto => '自動検出\n(推奨)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(既定)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ステレオのみ)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(高効率)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ロスレス)';

  @override
  String get settingsMaxAudioChannels => '最大オーディオチャンネル数';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'お使いのオーディオ環境の最大チャンネル数を設定します。この上限を超えるマルチチャンネルストリームはダウンミックスまたはトランスコードされます。';

  @override
  String get settingsMaxAudioChannelsAuto => '自動検出\n(ハードウェアの既定)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 モノラル';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ステレオ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 サラウンド';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 クアドラフォニック';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 サラウンド';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 サラウンド';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 サラウンド';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 サラウンド';

  @override
  String get settingsAudioPassthroughAdvanced => 'パススルー (詳細設定)';

  @override
  String get settingsAudioCodecPassthrough => 'コーデックパススルー';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'お使いの AVR または HDMI 出力先が対応している形式のみを有効にしてください。';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 パススルー';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS コアパススルー';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA パススルー';

  @override
  String get settingsAudioPassthroughMode => 'パススルー';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD パススルー';

  @override
  String get settingsDetectedAudioCapabilities => '検出されたオーディオ機能';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      '実行時の機能情報はまだ取得されていません。';

  @override
  String get settingsAudioRouteLabel => '出力経路';

  @override
  String get settingsAudioDecodeLabel => 'デコード';

  @override
  String get settingsAudioPassthroughLabel => 'パススルー';

  @override
  String get settingsAudioHdRoute => 'HD オーディオ対応の経路';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'スピーカー';

  @override
  String get settingsAudioRouteHeadphones => 'ヘッドホン';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'ナイトモード';

  @override
  String get compressDynamicRange => 'ダイナミックレンジを圧縮する';

  @override
  String get advancedMpv => '高度な mpv';

  @override
  String get enableCustomMpvConf => 'カスタム mpv.conf を有効にする';

  @override
  String get applyMpvConfBeforePlayback => '再生を開始する前に、ユーザー指定の mpv.conf を適用します。';

  @override
  String get unsafeAdvancedMpvOptions => '安全でない高度な mpv オプション';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv オプションの幅広いセットを許可します。再生動作が壊れる可能性があります。';

  @override
  String get hardwareDecoding => 'ハードウェアデコード';

  @override
  String get hardwareDecodingSubtitle =>
      'パフォーマンスが向上する可能性がありますが、一部のデバイスでは再生の問題が発生する可能性があります。';

  @override
  String get nextUpAndQueuing => '次の作業とキューイング';

  @override
  String get nextUpDisplay => '次のディスプレイ';

  @override
  String get extended => '拡張された';

  @override
  String get minimal => '最小限';

  @override
  String get nextUpTimeout => '次のタイムアウト';

  @override
  String secondsValue(int value) {
    return '$value秒';
  }

  @override
  String get mediaQueuing => 'メディアキューイング';

  @override
  String get autoQueueNextEpisodes => '次のエピソードを自動キューに入れる';

  @override
  String get stillWatchingPrompt => 'プロンプトをまだ見ています';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes エピソード / $hours 時間ごと';
  }

  @override
  String get resumeAndSkip => '再開とスキップ';

  @override
  String get resumeRewind => '巻き戻しを再開';

  @override
  String get unpauseRewind => '一時停止を解除して巻き戻し';

  @override
  String get fiveSeconds => '5秒';

  @override
  String get tenSeconds => '10秒';

  @override
  String get fifteenSeconds => '15秒';

  @override
  String get thirtySeconds => '30秒';

  @override
  String get skipBackLength => 'スキップバックの長さ';

  @override
  String get skipForwardLength => '前方スキップの長さ';

  @override
  String get customMpvConfPath => 'カスタム mpv.conf パス';

  @override
  String get notSetMpvConf =>
      '設定されていません。 Moonfin は、app/data フォルダー内のデフォルトの mpv.conf を試行します。';

  @override
  String get selectMpvConf => 'mpv.conf を選択します';

  @override
  String get pathToMpvConf => '/パス/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'スタイル設定 (サイズ、色、オフセット) は、テキストベースの字幕 (SRT、VTT、TTML) に適用されます。 ASS/SSA 字幕は、「ASS/SSA ダイレクト再生」がオフになっていない限り、独自の埋め込みスタイルを使用します。ビットマップ字幕 (PGS、DVB、VobSub) のスタイルを変更することはできません。';

  @override
  String get defaultSubtitleLanguage => 'デフォルトの字幕言語';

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
  String get defaultToNoSubtitles => 'デフォルトは字幕なし';

  @override
  String get turnOffSubtitlesByDefault => 'デフォルトで字幕をオフにする';

  @override
  String get subtitleSize => '字幕サイズ';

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
  String get textFillColor => 'テキストの塗りつぶしの色';

  @override
  String get backgroundColor => '背景色';

  @override
  String get textStrokeColor => 'テキストのストロークの色';

  @override
  String get subtitleCustomization => '字幕のカスタマイズ';

  @override
  String get subtitleCustomizationDescription => '字幕の外観をカスタマイズする';

  @override
  String get subtitleMode => '字幕モード';

  @override
  String get subtitleModeFlagged => 'フラグ付き';

  @override
  String get subtitleModeAlways => '常に表示';

  @override
  String get subtitleModeForeign => '外国語';

  @override
  String get subtitleModeForced => '強制';

  @override
  String get subtitleModeFlaggedDescription =>
      'メディアファイルのメタデータで「デフォルト」または「強制」とフラグが付いたトラックを再生します。';

  @override
  String get subtitleModeAlwaysDescription => '動画の再生開始時に、常に字幕を読み込んで表示します。';

  @override
  String get subtitleModeForeignDescription =>
      '既定のオーディオトラックが外国語の場合に、自動的に字幕をオンにします。';

  @override
  String get subtitleModeForcedDescription => '強制フラグが明示的に付いた字幕のみを読み込みます。';

  @override
  String get subtitleModeNoneDescription => '字幕の自動読み込みを完全に無効にします。';

  @override
  String get fallbackSubtitleLanguage => '代替字幕言語';

  @override
  String get subtitleStream => '字幕ストリーム';

  @override
  String get subtitlePreviewText => '素早い茶色のキツネが怠惰な犬を飛び越える';

  @override
  String get verticalOffset => '垂直オフセット';

  @override
  String get pgsDirectPlay => 'PGS ダイレクト プレイ';

  @override
  String get directPlayPgsSubtitles => 'PGS 字幕の直接再生';

  @override
  String get assSsaDirectPlay => 'ASS/SSA ダイレクトプレイ';

  @override
  String get directPlayAssSsaSubtitles => '直接再生 ASS/SSA 字幕';

  @override
  String get white => '白';

  @override
  String get black => '黒';

  @override
  String get yellow => '黄色';

  @override
  String get green => '緑';

  @override
  String get cyan => 'シアン';

  @override
  String get red => '赤';

  @override
  String get transparent => '透明';

  @override
  String get semiTransparentBlack => '半透明ブラック';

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
  String get global => 'グローバル';

  @override
  String get desktop => 'デスクトップ';

  @override
  String get mobile => '携帯';

  @override
  String get tv => 'テレビ';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile プロファイルの設定を読み込みました。';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile プロファイルの設定を読み込めませんでした。';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ローカル設定を $profile プロファイルに同期しました。';
  }

  @override
  String get syncing => '同期中...';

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
  String get profileSyncHidden => 'プロファイル同期非表示';

  @override
  String get enablePluginSyncDescription =>
      'ここにプロファイル コントロールを表示するには、プラグイン設定でサーバー プラグイン同期を有効にします。';

  @override
  String get quality => '品質';

  @override
  String get defaultDownloadQuality => 'デフォルトのダウンロード品質';

  @override
  String get network => 'ネットワーク';

  @override
  String get wifiOnlyDownloads => 'WiFi のみのダウンロード';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'サーバーにダウンロードを表示';

  @override
  String get reportDownloadsActivitySubtitle =>
      '変換済みダウンロードをサーバー管理者がダッシュボードで確認できるようにします';

  @override
  String get onlyDownloadOnWifi => 'WiFiに接続している場合のみダウンロードする';

  @override
  String get storage => 'ストレージ';

  @override
  String get storageUsed => '使用済みストレージ';

  @override
  String get manage => '管理';

  @override
  String get calculating => '計算中...';

  @override
  String get downloadLocation => 'ダウンロード場所';

  @override
  String get defaultLabel => 'デフォルト';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'ダウンロードフォルダーに保存';

  @override
  String get downloadsVisibleToOtherApps => 'ダウンロード/Moonfin — 他のアプリに表示されます';

  @override
  String get dangerZone => '危険地帯';

  @override
  String get clearAllDownloads => 'すべてのダウンロードをクリア';

  @override
  String get original => 'オリジナル';

  @override
  String get changeDownloadLocation => 'ダウンロード場所の変更';

  @override
  String get changeDownloadLocationDescription =>
      '新しいダウンロードは、選択したフォルダーに保存されます。既存のダウンロードは現在の場所に残り、ストレージ設定から管理できます。';

  @override
  String get confirm => '確認する';

  @override
  String get cannotWriteToFolder =>
      '選択したフォルダーに書き込めません。別の場所を選択するか、ストレージ権限を付与してください。';

  @override
  String get saveToDownloadsFolderQuestion => 'ダウンロードフォルダーに保存しますか?';

  @override
  String get saveToDownloadsFolderDescription =>
      'ダウンロードしたメディアは、デバイスの Downloads/Moonfin に保存されます。これらのファイルは、ギャラリーや音楽プレーヤーなどの他のアプリに表示されます。\n\n既存のダウンロードは現在の場所に残ります。';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => '有効にする';

  @override
  String get clearAllDownloadsWarning =>
      'これにより、ダウンロードしたメディアがすべて削除され、元に戻すことはできません。';

  @override
  String get clearAll => 'すべてクリア';

  @override
  String get navigationStyle => 'ナビゲーションスタイル';

  @override
  String get topBar => 'トップバー';

  @override
  String get leftSidebar => '左側のサイドバー';

  @override
  String get showShuffleButton => 'シャッフルボタンを表示';

  @override
  String get showGenresButton => 'ジャンルボタンを表示';

  @override
  String get showFavoritesButton => 'お気に入りボタンを表示';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'ツールバーにライブラリを表示';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'ナビゲーションバーのラベルを常に表示';

  @override
  String get showSeerrButton => 'Seerr ボタンを表示';

  @override
  String get navbarOpacity => 'ナビゲーションバーの不透明度';

  @override
  String get navbarColor => 'ナビゲーションバーの色';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'グレー';

  @override
  String get darkBlue => 'ダークブルー';

  @override
  String get purple => '紫';

  @override
  String get teal => 'ティール';

  @override
  String get navy => '海軍';

  @override
  String get charcoal => '木炭';

  @override
  String get brown => '茶色';

  @override
  String get darkRed => 'ダークレッド';

  @override
  String get darkGreen => 'ダークグリーン';

  @override
  String get slate => 'スレート';

  @override
  String get indigo => 'インジゴ';

  @override
  String get libraryDisplay => 'ライブラリーの展示';

  @override
  String get posterLabel => 'ポスター';

  @override
  String get thumbnailLabel => 'サムネイル';

  @override
  String get bannerLabel => 'バナー';

  @override
  String get overridePerLibrarySettings => 'ライブラリごとの設定を上書きする';

  @override
  String get applyImageTypeToAllLibraries => '画像タイプをすべてのライブラリに適用する';

  @override
  String get multiServerLibraries => 'マルチサーバーライブラリ';

  @override
  String get showLibrariesFromAllServers => '接続されているすべてのサーバーのライブラリを表示する';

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
  String get libraryStyleClassic => 'クラシック';

  @override
  String get libraryStyleModern => 'モダン';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'クラシック';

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
  String get musicLibraryStyleClassic => 'クラシック';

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
  String get groupItemsIntoCollections => 'アイテムをコレクションにまとめる';

  @override
  String get hideCollectionAssociatedItems =>
      'ライブラリの閲覧時にコレクションに含まれるアイテムを非表示にします';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'ライブラリのグループ化について';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'この設定を使用するには、Jellyfin または Emby サーバーのライブラリの表示設定で「映画をコレクションにまとめる」または「番組をコレクションにまとめる」が有効になっていることを確認してください。';

  @override
  String get libraryVisibility => 'ライブラリの可視性';

  @override
  String get libraryVisibilityDescription =>
      'ライブラリごとにホームページの表示を切り替えます。変更を有効にするには、Moonfin を再起動します。';

  @override
  String get showInNavigation => 'ナビゲーションに表示';

  @override
  String get showInLatestMedia => '最新メディアに出演';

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
  String get sourceLibraries => 'ソースライブラリ';

  @override
  String get sourceCollections => 'ソースコレクション';

  @override
  String get excludedGenres => '除外ジャンル';

  @override
  String get selectAll => 'すべて選択';

  @override
  String itemsSelected(int count) {
    return '$count 件を選択中';
  }

  @override
  String get mediaBar => 'メディアバー';

  @override
  String get mediaSources => 'メディアソース';

  @override
  String get behavior => '行動';

  @override
  String get seconds => '秒';

  @override
  String get mediaBarMode => 'メディアバーのスタイル';

  @override
  String get mediaBarModeDescription =>
      'さまざまなメディアバーのスタイルから選択するか、メディアバーをオフにします。';

  @override
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'マクド';

  @override
  String get mediaBarModeOff => 'オフ';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'バナー';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'メディアバーを有効にする';

  @override
  String get showFeaturedContentSlideshow => '注目のコンテンツのスライドショーをホームに表示する';

  @override
  String get contentType => 'コンテンツタイプ';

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
  String get mediaBarSortDateAddedNewest => '追加日 (新しい順)';

  @override
  String get mediaBarSortDateAddedOldest => '追加日 (古い順)';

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
  String get moviesAndTvShows => '映画とテレビ番組';

  @override
  String get moviesOnly => '映画のみ';

  @override
  String get tvShowsOnly => 'テレビ番組のみ';

  @override
  String get itemCount => 'アイテム数';

  @override
  String get noneSelected => '何も選択されていません';

  @override
  String get noneExcluded => '除外されるものはありません';

  @override
  String get autoAdvance => 'オートアドバンス';

  @override
  String get autoAdvanceSlides => '自動的に次のスライドに進みます';

  @override
  String get autoAdvanceInterval => '自動進行間隔';

  @override
  String get trailerPreview => 'トレーラープレビュー';

  @override
  String get autoPlayTrailers => '3 秒後にメディア バーでトレーラーを自動再生します';

  @override
  String get trailerAudio => '予告編のオーディオ';

  @override
  String get enableTrailerAudio => 'メディアバーの予告編でオーディオを有効にします';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'エピソードのプレビュー';

  @override
  String get mediaPreview => 'メディアプレビュー';

  @override
  String get episodePreviewDescription =>
      'フォーカス、ホバー、または長押しされたカードで 30 秒のインライン プレビューを再生します';

  @override
  String get mediaPreviewDescription =>
      'フォーカス、ホバー、または長押しされたカードで 30 秒のインライン プレビューを再生します';

  @override
  String get previewAudio => 'オーディオをプレビューする';

  @override
  String get enablePreviewAudio => 'トレーラーとエピソードのプレビューの音声を有効にする';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => '最新メディア';

  @override
  String get recentlyReleased => '最近リリースされた';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => '私のメディア';

  @override
  String get myMediaSmall => 'マイメディア（小）';

  @override
  String get continueWatching => '視聴を続ける';

  @override
  String get resumeAudio => 'オーディオを再開する';

  @override
  String get resumeBooks => '履歴書';

  @override
  String get activeRecordings => 'アクティブな録音';

  @override
  String get playlists => 'プレイリスト';

  @override
  String get liveTV => 'ライブテレビ';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'デフォルトにリセットする';

  @override
  String get homeRowPosterSize => 'ホーム列ポスターのサイズ';

  @override
  String get configureImageTypeForEachRow => '有効なホーム行ごとに画像タイプを構成する';

  @override
  String get mergeContinueWatchingAndNextUp => '「継続視聴」と「次へ」を結合';

  @override
  String get combineBothRows => '両方の行を 1 つのホーム セクションに結合します';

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
  String get fullScreenRows => 'ホーム行を拡大表示';

  @override
  String get fullScreenRowsDescription => '1 画面に表示するホーム行を 1 行に制限します';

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
  String get homeRowsExternalLists => '外部リスト';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => '行ごとの設定';

  @override
  String get autoLogin => '自動ログイン';

  @override
  String get lastUser => '最後のユーザー';

  @override
  String get currentUser => '現在のユーザー';

  @override
  String get alwaysAuthenticate => '常に認証する';

  @override
  String get requirePasswordWithToken => 'トークンが保存されている場合でもパスワードを要求する';

  @override
  String get confirmExit => '終了の確認';

  @override
  String get showConfirmationBeforeExiting => '終了する前に確認を表示する';

  @override
  String get blockContentWithRatings => '次の評価を持つコンテンツをブロックします。';

  @override
  String get noContentRatingsFound => 'このサーバーにはコンテンツ レーティングがまだ見つかりません。';

  @override
  String get couldNotLoadServerRatings => 'サーバー評価を読み込めませんでした。保存された評価のみを表示します。';

  @override
  String get couldNotRefreshRatings => 'サーバーからの評価を更新できませんでした。保存された評価を表示しています。';

  @override
  String get enablePinCode => 'PINコードを有効にする';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess => 'アカウントにアクセスするには PIN が必要です';

  @override
  String get changePin => 'PINの変更';

  @override
  String get setNewPinCode => '新しいPINコードを設定する';

  @override
  String get removePin => 'PIN を削除する';

  @override
  String get removePinProtection => 'PINコード保護を解除する';

  @override
  String get screensaver => 'スクリーンセーバー';

  @override
  String get inAppScreensaver => 'アプリ内スクリーンセーバー';

  @override
  String get enableBuiltInScreensaver => '内蔵スクリーンセーバーを有効にする';

  @override
  String get mode => 'モード';

  @override
  String get libraryArt => 'ライブラリアート';

  @override
  String get logo => 'ロゴ';

  @override
  String get clock => 'クロック';

  @override
  String get timeout => 'タイムアウト';

  @override
  String minutesShort(int minutes) {
    return '$minutes 分';
  }

  @override
  String get dimmingLevel => '調光レベル';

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
  String get maxAgeRating => '最大年齢評価';

  @override
  String get any => 'どれでも';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => '年齢制限が必要';

  @override
  String get onlyShowRatedContent => '評価されたコンテンツのみを表示する';

  @override
  String get displayClockDuringScreensaver => 'スクリーンセーバー中に時計を表示する';

  @override
  String get clockModeStatic => '固定';

  @override
  String get clockModeBouncing => 'バウンド';

  @override
  String get screensaverGeneralSettings => '一般設定';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => '背景';

  @override
  String get screensaverBackdropBlack => '黒';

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
  String get rottenTomatoesCritics => 'ロッテン・トマト (批評家)';

  @override
  String get rottenTomatoesAudience => 'ロッテン・トマト（観客）';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'メタクリティック';

  @override
  String get metacriticUser => 'Metacritic (ユーザー)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'レターボックスd';

  @override
  String get myAnimeList => '私のアニメリスト';

  @override
  String get aniList => 'アニリスト';

  @override
  String get communityRating => 'コミュニティ評価';

  @override
  String get ratings => '評価';

  @override
  String get additionalRatings => '追加の評価';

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
  String get showMdbListAndTmdbRatings => 'MDBList と TMDB の評価を表示する';

  @override
  String get ratingLabels => '評価ラベル';

  @override
  String get showLabelsNextToIcons => '評価アイコンの横にラベルを表示する';

  @override
  String get ratingBadges => '評価バッジ';

  @override
  String get showDecorativeBadges => '評価の後ろに装飾バッジを表示する';

  @override
  String get episodeRatings => 'エピソードの評価';

  @override
  String get showRatingsOnEpisodes => '個々のエピソードの評価を表示する';

  @override
  String get ratingSources => '評価ソース';

  @override
  String get ratingSourcesDescription => 'アプリ全体に表示される評価ソースを有効にして並べ替える';

  @override
  String get pluginDetected => 'プラグインが検出されました';

  @override
  String get pluginNotDetected => 'プラグインが検出されない';

  @override
  String get pluginNotDetectedDescription =>
      'サーバープラグインは現在検出されません。ローカル設定では、保存された値または組み込みのデフォルトが引き続き使用されます。';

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
  String get recentRequests => '最近のリクエスト';

  @override
  String get recentlyAdded => '最近追加された';

  @override
  String get trending => 'トレンド';

  @override
  String get popularMovies => '人気の映画';

  @override
  String get movieGenres => '映画のジャンル';

  @override
  String get upcomingMovies => '今後の映画';

  @override
  String get studios => 'スタジオ';

  @override
  String get popularSeries => '人気シリーズ';

  @override
  String get seriesGenres => 'シリーズのジャンル';

  @override
  String get upcomingSeries => '今後のシリーズ';

  @override
  String get networks => 'ネットワーク';

  @override
  String get tags => 'タグ';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr のディスカバリー行';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => '行をデフォルトにリセットする';

  @override
  String get enableSeerr => 'Seerr を有効にする';

  @override
  String get showSeerrInNavigation => 'ナビゲーションに Seerr を表示 (サーバープラグインが必要)';

  @override
  String get seerrUnavailable => 'サーバー プラグイン Seerr サポートが無効になっているため、使用できません。';

  @override
  String get nsfwFilter => 'NSFWフィルター';

  @override
  String get hideAdultContent => '結果内のアダルト コンテンツを非表示にする';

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
  String get seerrNotificationsSection => '通知';

  @override
  String get seerrNotifyNewRequestsTitle => '新規リクエストの通知';

  @override
  String get seerrNotifyNewRequestsSubtitle => '誰かがリクエストを送信したときに通知します';

  @override
  String get seerrNotifyLibraryAddedTitle => 'リクエストの更新';

  @override
  String get seerrNotifyLibraryAddedSubtitle => '承認、却下、ライブラリへの追加';

  @override
  String get seerrNotifyIssuesTitle => '問題の更新';

  @override
  String get seerrNotifyIssuesSubtitle => '新しい問題、返信、解決';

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
  String get notificationsTitle => '通知';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'ライブラリ';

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
  String get notificationsRecordings => '録画';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => '他の';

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
  String get notificationChannelGeneral => '一般';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => '問題';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => '録画';

  @override
  String loggedInAs(String username) {
    return 'ログイン中: $username';
  }

  @override
  String get discoverRows => 'Seerr ディスカバリーページ';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr のメインページに表示する行を有効にします。ドラッグして並べ替えられます。カスタムの並び順は Moonbase と同期されます。';

  @override
  String get discoverRowsDescription =>
      'Seerr のメインページに表示する行を有効にします。ドラッグして並べ替えられます。カスタムの並び順は Moonbase と同期されます。';

  @override
  String get enabled => '有効';

  @override
  String get hidden => '隠れた';

  @override
  String get aboutTitle => 'について';

  @override
  String versionValue(String version) {
    return 'バージョン $version';
  }

  @override
  String get openSourceLicenses => 'オープンソースライセンス';

  @override
  String get sourceCode => 'ソースコード';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => '今すぐアップデートをチェックしてください';

  @override
  String get checksLatestDesktopRelease => 'このプラットフォームの最新のデスクトップ リリースを確認します';

  @override
  String get youAreUpToDate => '最新情報を入手できます。';

  @override
  String get couldNotCheckForUpdates => '現在アップデートを確認できませんでした。';

  @override
  String get noCompatibleUpdate => 'このプラットフォームと互換性のある更新パッケージが見つかりません。';

  @override
  String get updateChecksNotSupported => 'このプラットフォームでは更新チェックはサポートされていません。';

  @override
  String get updateNotificationsDisabled => '更新通知は無効になっています。';

  @override
  String get pleaseWaitBeforeChecking => '再度確認する前にお待ちください。';

  @override
  String get latestUpdateAlreadyShown => '最新のアップデートがすでに表示されていました。';

  @override
  String get updateAvailable => 'アップデートが利用可能です。';

  @override
  String updateAvailableVersion(String version) {
    return 'アップデートがあります: v$version';
  }

  @override
  String get updateNotifications => 'アップデート通知';

  @override
  String get showWhenUpdatesAvailable => 'アップデートが利用可能になったときに表示する';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version が利用可能です';
  }

  @override
  String get readReleaseNotes => 'リリースノートを読む';

  @override
  String get downloadingUpdate => 'アップデートをダウンロード中...';

  @override
  String get updateDownloadFailed => 'アップデートのダウンロードに失敗しました。もう一度試してください。';

  @override
  String get openReleasesPage => 'リリースページを開く';

  @override
  String get navigation => 'ナビゲーション';

  @override
  String get watchedIndicatorsBackdrops => '監視されているインジケーター、背景';

  @override
  String get focusColorWatchedIndicatorsBackdrops => 'フォーカスカラー、注目のインジケーター、背景';

  @override
  String get navbarStyleToolbarAppearance => 'Navbar スタイル、ツールバー ボタン、外観';

  @override
  String get featuredContentAppearance => '注目の内容・外観';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => '画像キャッシュの上限';

  @override
  String get clearImageCache => '画像キャッシュを消去';

  @override
  String get imageCacheCleared => '画像キャッシュを消去しました';

  @override
  String get clear => 'クリア';

  @override
  String get browse => 'ブラウズ';

  @override
  String get noResults => '結果はありません';

  @override
  String get seerrAvailableStatus => '利用可能';

  @override
  String get seerrRequestedStatus => 'リクエスト済み';

  @override
  String get seerrDownloading => 'ダウンロード中';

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
    return 'ダウンロード中 · $percent%';
  }

  @override
  String get seerrImportingStatus => '取り込み中';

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
    return '$count 件';
  }

  @override
  String get seerrSettings => 'Seerr 設定';

  @override
  String get requestMore => 'さらにリクエスト';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'リクエスト';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'キャンセルリクエスト';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfin でプレイする';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name がリクエスト';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => '承認する';

  @override
  String get declineAction => '衰退';

  @override
  String get similar => '似ている';

  @override
  String get recommendations => '推奨事項';

  @override
  String cancelRequestForTitle(String title) {
    return '「$title」のリクエストをキャンセルしますか?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '「$title」の $count 件のリクエストをキャンセルしますか?';
  }

  @override
  String get keep => '保つ';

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
  String get itemNotFoundInLibrary => 'Moonfin ライブラリにアイテムが見つかりません';

  @override
  String get errorSearchingLibrary => 'ライブラリ検索エラー';

  @override
  String budgetAmount(String amount) {
    return '製作費: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return '興行収入: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$typeをリクエスト';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'リクエストの送信';

  @override
  String get allSeasons => 'オールシーズン';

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
  String get advancedOptions => '詳細オプション';

  @override
  String get noServiceServersConfigured => 'サービスサーバーが構成されていません';

  @override
  String get server => 'サーバ';

  @override
  String get qualityProfile => '品質プロファイル';

  @override
  String get rootFolder => 'ルートフォルダー';

  @override
  String get showMore => 'もっと見る';

  @override
  String get appearances => '出演作品';

  @override
  String get crewSection => 'クルー';

  @override
  String get noRequests => 'リクエストはありません';

  @override
  String get pendingStatus => '保留中';

  @override
  String get declinedStatus => '拒否されました';

  @override
  String get partiallyAvailable => '一部利用可能';

  @override
  String get downloadingStatus => 'ダウンロード中';

  @override
  String get approvedStatus => '承認された';

  @override
  String get notRequestedStatus => '要求されていません';

  @override
  String get blocklistedStatus => 'ブロックリストに登録されました';

  @override
  String get deletedStatus => '削除されました';

  @override
  String get failedStatus => '失敗';

  @override
  String get processingStatus => '処理中';

  @override
  String modifiedByName(String name) {
    return '$name が更新';
  }

  @override
  String get completedStatus => '完了';

  @override
  String get requestErrorDuplicate => 'このタイトルはすでにリクエスト済みです';

  @override
  String get requestErrorQuota => 'リクエストの上限に達しました';

  @override
  String get requestErrorBlocklisted => 'このタイトルはブロックリストに登録されています';

  @override
  String get requestErrorNoSeasons => 'リクエストできるシーズンがありません';

  @override
  String get requestErrorPermission => 'このリクエストを行う権限がありません';

  @override
  String get seerrRequestsTitle => 'リクエスト';

  @override
  String get seerrIssuesTitle => '問題';

  @override
  String get sortNewest => '新着順';

  @override
  String get sortLastModified => '更新順';

  @override
  String get noIssues => '問題はありません';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '映画のリクエスト残り $remaining / $limit 件';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'シーズンのリクエスト残り $remaining / $limit 件';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name の一部';
  }

  @override
  String get viewCollection => 'コレクションを表示';

  @override
  String get requestCollection => 'コレクションをリクエスト';

  @override
  String requestMoviesCount(int count) {
    return '$count 本の映画をリクエスト';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'リクエスト中 $current / $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count 本の映画をリクエストしました';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total 本中 $ok 本の映画をリクエストしました';
  }

  @override
  String get reportIssue => '問題を報告';

  @override
  String get issueTypeVideo => '映像';

  @override
  String get issueTypeAudio => 'オーディオ';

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
  String get whatsWrong => 'どのような問題ですか?';

  @override
  String get allEpisodes => '全エピソード';

  @override
  String get episode => 'エピソード';

  @override
  String get openStatus => '未解決';

  @override
  String get resolvedStatus => '解決済み';

  @override
  String get resolveAction => '解決にする';

  @override
  String get reopenAction => '再開する';

  @override
  String reportedByName(String name) {
    return '$name が報告';
  }

  @override
  String commentsCount(int count) {
    return '$count 件のコメント';
  }

  @override
  String get addComment => 'コメントを追加';

  @override
  String get deleteIssueConfirm => 'この問題を削除しますか?';

  @override
  String get submitReport => '報告を送信';

  @override
  String get tmdbScore => 'TMDBスコア';

  @override
  String get releaseDateLabel => '発売日';

  @override
  String get firstAirDateLabel => '初放送日';

  @override
  String get revenueLabel => '収益';

  @override
  String get runtimeLabel => 'ランタイム';

  @override
  String get budgetLabel => '予算';

  @override
  String get originalLanguageLabel => '元の言語';

  @override
  String get seasonsLabel => 'シーズン';

  @override
  String get episodesLabel => 'エピソード';

  @override
  String get access => 'アクセス';

  @override
  String get add => '追加';

  @override
  String get address => '住所';

  @override
  String get analytics => '分析';

  @override
  String get catalog => 'カタログ';

  @override
  String get content => 'コンテンツ';

  @override
  String get copy => 'コピー';

  @override
  String get create => '作成する';

  @override
  String get disable => '無効にする';

  @override
  String get done => '完了';

  @override
  String get edit => '編集';

  @override
  String get encoding => 'エンコーディング';

  @override
  String get error => 'エラー';

  @override
  String get forward => '進む';

  @override
  String get general => '一般';

  @override
  String get go => '行く';

  @override
  String get install => 'インストール';

  @override
  String get installed => 'インストール済み';

  @override
  String get interval => '間隔';

  @override
  String get name => '名前';

  @override
  String get networking => 'ネットワーキング';

  @override
  String get next => '次へ';

  @override
  String get path => 'パス';

  @override
  String get paused => '一時停止中';

  @override
  String get permissions => '権限';

  @override
  String get processing => '処理';

  @override
  String get profile => 'プロフィール';

  @override
  String get provider => 'プロバイダー';

  @override
  String get refresh => 'リフレッシュ';

  @override
  String get remote => 'リモート';

  @override
  String get rename => '名前の変更';

  @override
  String get revoke => '取り消す';

  @override
  String get role => '役割';

  @override
  String get root => '根';

  @override
  String get run => '走る';

  @override
  String get search => '検索';

  @override
  String get select => '選択';

  @override
  String get send => '送信';

  @override
  String get sessions => 'セッション';

  @override
  String get set => 'セット';

  @override
  String get status => '状態';

  @override
  String get stop => '停止';

  @override
  String get streaming => 'ストリーミング';

  @override
  String get time => '時間';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'アンインストール';

  @override
  String get up => '上';

  @override
  String get update => 'アップデート';

  @override
  String get upload => 'アップロード';

  @override
  String get unmute => 'ミュートを解除する';

  @override
  String get mute => 'ミュート';

  @override
  String get branding => 'ブランディング';

  @override
  String get adminDrawerDashboard => 'ダッシュボード';

  @override
  String get adminDrawerAnalytics => '分析';

  @override
  String get adminDrawerSettings => '設定';

  @override
  String get adminDrawerBranding => 'ブランディング';

  @override
  String get adminDrawerUsers => 'ユーザー';

  @override
  String get adminDrawerLibraries => 'ライブラリ';

  @override
  String get adminDrawerDisplay => '表示';

  @override
  String get adminDrawerMetadata => 'メタデータ';

  @override
  String get adminDrawerNfo => 'NFO 設定';

  @override
  String get adminDrawerTranscoding => 'トランスコーディング';

  @override
  String get adminDrawerResume => '再開';

  @override
  String get adminDrawerStreaming => 'ストリーミング';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'デバイス';

  @override
  String get adminDrawerActivity => '活動';

  @override
  String get adminDrawerNetworking => 'ネットワーキング';

  @override
  String get adminDrawerApiKeys => 'APIキー';

  @override
  String get adminDrawerBackups => 'バックアップ';

  @override
  String get adminDrawerLogs => 'ログ';

  @override
  String get adminDrawerScheduledTasks => 'スケジュールされたタスク';

  @override
  String get adminDrawerPlugins => 'プラグイン';

  @override
  String get adminDrawerRepositories => 'リポジトリ';

  @override
  String get adminDrawerLiveTv => 'ライブテレビ';

  @override
  String get adminExitTooltip => '管理者を終了する';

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
  String get adminEmbyConnect => 'Emby 接続';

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
  String get adminTranscodingHwaAdvanced => '詳細設定';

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
  String get adminExternalIdTypeBook => '書籍';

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
  String get adminImageTypeMenu => 'メニュー';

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
  String get adminMetadataFieldArtists => 'アーティスト';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'アルバム';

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
  String get adminMetadataSectionRatings => '評価';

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
  String get adminLiveTvTabRecordings => '録画';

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
  String get adminLogLevelNone => 'なし';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => '失敗';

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
  String get adminLogWatch => '視聴';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => '概要';

  @override
  String get adminGroupLibrary => 'ライブラリ';

  @override
  String get adminGroupPlayback => '再生';

  @override
  String get adminGroupPeople => '人々';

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
  String get adminDashboardLoadFailed => 'ダッシュボードの読み込みに失敗しました';

  @override
  String get adminMediaOverview => 'メディア概要';

  @override
  String get adminMediaTotalsError => 'サーバーメディアの合計をロードできませんでした。';

  @override
  String get adminMediaOverviewSubtitle =>
      'このサーバー上にどれだけのコンテンツがあるかについて簡単に説明します。';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return '更新可能なプラグイン: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return '再起動が必要なプラグイン: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return '失敗したスケジュールタスク: $count';
  }

  @override
  String get analyticsMediaDistribution => 'メディア配信';

  @override
  String get analyticsVideoCodecs => 'ビデオコーデック';

  @override
  String get analyticsAudioCodecs => 'オーディオコーデック';

  @override
  String get analyticsContainers => 'コンテナ';

  @override
  String get analyticsTopGenres => '人気のジャンル';

  @override
  String get analyticsReleaseYears => '発売年';

  @override
  String get analyticsContentRatings => 'コンテンツのレーティング';

  @override
  String get analyticsRuntimeBuckets => 'ランタイムバケット';

  @override
  String get analyticsFileFormats => 'ファイル形式';

  @override
  String get analyticsNoData => '利用可能なデータがありません。';

  @override
  String get adminServerInfo => 'サーバー情報';

  @override
  String get adminRestartPending => '再起動保留中';

  @override
  String get adminServerPaths => 'サーバーパス';

  @override
  String get adminServerActions => 'サーバーアクション';

  @override
  String get adminRestartServer => 'サーバーを再起動します';

  @override
  String get adminShutdownServer => 'サーバーをシャットダウンする';

  @override
  String get adminLibraryScanStarted => 'ライブラリのスキャンが開始されました';

  @override
  String errorGeneric(String error) {
    return 'エラー: $error';
  }

  @override
  String get adminServerRebootInProgress => 'サーバーの再起動が進行中です';

  @override
  String get adminServerRebootMessage => 'サーバーの再起動が進行中です。Moonfin を再起動してください。';

  @override
  String get adminActiveSessions => 'アクティブなセッション';

  @override
  String get adminSessionsLoadFailed => 'セッションのロードに失敗しました';

  @override
  String get adminNoActiveSessions => 'アクティブなセッションはありません';

  @override
  String get adminRecentActivity => '最近の活動';

  @override
  String get adminNoRecentActivity => '最近のアクティビティはありません';

  @override
  String adminCommandFailed(String error) {
    return 'コマンドに失敗しました: $error';
  }

  @override
  String get adminSendMessage => 'メッセージを送信する';

  @override
  String get adminMessageTextHint => 'メッセージテキスト';

  @override
  String get adminSetVolume => '音量を設定する';

  @override
  String get sessionPrev => '前へ';

  @override
  String get sessionRewind => '巻き戻し';

  @override
  String get sessionForward => '早送り';

  @override
  String get sessionNext => '次へ';

  @override
  String get sessionVolumeDown => '音量 –';

  @override
  String get sessionVolumeUp => '巻+';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'プレイ中';

  @override
  String get volume => '音量';

  @override
  String get actions => 'アクション';

  @override
  String get videoCodec => 'ビデオコーデック';

  @override
  String get audioCodec => 'オーディオコーデック';

  @override
  String get hwAccel => 'ハードウェアアクセル';

  @override
  String get completion => '完了';

  @override
  String get adminClearDates => '日付を明確にする';

  @override
  String get adminActivitySeverityAll => 'すべての重要度';

  @override
  String get adminActivityDateRange => '期間';

  @override
  String adminActivityLoadFailed(String error) {
    return 'アクティビティログの読み込みに失敗しました: $error';
  }

  @override
  String get adminNoActivityEntries => 'アクティビティのエントリはありません';

  @override
  String get adminEditDeviceName => 'デバイス名の編集';

  @override
  String get adminCustomName => 'カスタム名';

  @override
  String get adminDeviceNameUpdated => 'デバイス名が更新されました';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'デバイスを更新できませんでした: $error';
  }

  @override
  String get adminDeleteDevice => 'デバイスの削除';

  @override
  String get adminDeviceDeleted => 'デバイスが削除されました';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'デバイスを削除できませんでした: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'デバイス「$name」を削除しますか? このデバイスでは再度サインインが必要になります。';
  }

  @override
  String get adminDeleteAllDevices => 'すべてのデバイスを削除';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count 台のデバイスを削除しますか? 対象のユーザーは再度サインインが必要になります。現在お使いのデバイスは影響を受けません。';
  }

  @override
  String get adminDevicesDeletedAll => 'デバイスを削除しました';

  @override
  String adminDevicesDeletedPartial(int count) {
    return '一部のデバイスを削除しました。$count 台は削除できませんでした。';
  }

  @override
  String get adminDevicesLoadFailed => 'デバイスのロードに失敗しました';

  @override
  String get adminSearchDevices => 'デバイスの検索';

  @override
  String get adminThisDevice => 'このデバイス';

  @override
  String get adminEditName => '名前の編集';

  @override
  String get adminLibrariesLoadFailed => 'ライブラリのロードに失敗しました';

  @override
  String get adminNoLibraries => 'ライブラリが構成されていません';

  @override
  String get adminScanAllLibraries => 'すべてのライブラリをスキャン';

  @override
  String get adminAddLibrary => 'ライブラリの追加';

  @override
  String adminScanFailed(String error) {
    return 'スキャンを開始できませんでした: $error';
  }

  @override
  String get adminRenameLibrary => 'ライブラリ名の変更';

  @override
  String get adminNewName => '新しい名前';

  @override
  String adminLibraryRenamed(String name) {
    return 'ライブラリの名前を「$name」に変更しました';
  }

  @override
  String adminRenameFailed(String error) {
    return '名前を変更できませんでした: $error';
  }

  @override
  String get adminDeleteLibrary => 'ライブラリの削除';

  @override
  String adminLibraryDeleted(String name) {
    return 'ライブラリ「$name」を削除しました';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ライブラリを削除できませんでした: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'パスを追加できませんでした: $error';
  }

  @override
  String get adminRemovePath => 'パスの削除';

  @override
  String adminRemovePathConfirm(String path) {
    return 'このライブラリから「$path」を削除しますか?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'パスを削除できませんでした: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'ライブラリのロードに失敗しました';

  @override
  String get adminNoMediaPaths => 'メディアパスが構成されていません';

  @override
  String get adminAddPath => 'パスの追加';

  @override
  String get adminBrowseFilesystem => 'サーバー ファイル システムを参照します。';

  @override
  String get adminPreferredMetadataLanguage => '優先されるメタデータ言語';

  @override
  String get adminMetadataLanguageHint => '例えば英語、ドイツ語、フランス語';

  @override
  String get adminMetadataCountryCode => 'メタデータの国コード';

  @override
  String get adminMetadataCountryHint => '例えば米国、ドイツ、フランス';

  @override
  String get adminLibraryTabPaths => 'パス';

  @override
  String get adminLibraryTabOptions => 'オプション';

  @override
  String get adminLibraryTabDownloaders => 'ダウンローダー';

  @override
  String get adminLibMetadataSavers => 'メタデータの保存先';

  @override
  String get adminLibSubtitleDownloaders => '字幕ダウンローダー';

  @override
  String get adminLibLyricDownloaders => '歌詞ダウンローダー';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'メタデータダウンローダー: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return '画像取得元: $type';
  }

  @override
  String get adminLibNoDownloaders => 'このサーバーには、このライブラリ種別で利用できるダウンローダーがありません。';

  @override
  String get adminLibrarySectionGeneral => '一般';

  @override
  String get adminLibrarySectionMetadata => 'メタデータ';

  @override
  String get adminLibrarySectionEmbedded => '埋め込み情報';

  @override
  String get adminLibrarySectionSubtitles => '字幕';

  @override
  String get adminLibrarySectionImages => '画像';

  @override
  String get adminLibrarySectionSeries => 'シリーズ';

  @override
  String get adminLibrarySectionMusic => '音楽';

  @override
  String get adminLibrarySectionMovies => '映画';

  @override
  String get adminLibRealtimeMonitor => 'リアルタイム監視を有効にする';

  @override
  String get adminLibRealtimeMonitorHint => 'ファイルの変更を検出して自動的に処理します。';

  @override
  String get adminLibEnablePhotos => '写真を表示する';

  @override
  String get adminLibSaveLocalMetadata => 'アートワークをメディアフォルダーに保存する';

  @override
  String get adminLibRefreshInterval => 'メタデータの自動更新';

  @override
  String get adminLibRefreshNever => 'しない';

  @override
  String get adminLibDefault => 'デフォルト';

  @override
  String get adminLibDisplayTitle => '表示';

  @override
  String get adminLibDisplaySection => 'ライブラリの表示';

  @override
  String get adminLibFolderView => '通常のメディアフォルダーを表示するフォルダービューを表示する';

  @override
  String get adminLibSpecialsInSeasons => '特別編を放送されたシーズン内に表示する';

  @override
  String get adminLibGroupMovies => '映画をコレクションにまとめる';

  @override
  String get adminLibGroupShows => '番組をコレクションにまとめる';

  @override
  String get adminLibExternalSuggestions => 'おすすめに外部コンテンツを表示する';

  @override
  String get adminLibDateAddedSection => '追加日の扱い';

  @override
  String get adminLibDateAddedLabel => '追加日として使用する日付';

  @override
  String get adminLibDateAddedImport => 'ライブラリにスキャンされた日付';

  @override
  String get adminLibDateAddedFile => 'ファイルが作成された日付';

  @override
  String get adminLibMetadataTitle => 'メタデータと画像';

  @override
  String get adminLibMetadataLangSection => '優先するメタデータの言語';

  @override
  String get adminLibChaptersSection => 'チャプター';

  @override
  String get adminLibDummyChapterDuration => 'ダミーチャプターの長さ (秒)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'チャプターがないメディア用に生成するチャプターの長さ。0 にすると無効になります。';

  @override
  String get adminLibChapterImageResolution => 'チャプター画像の解像度';

  @override
  String get adminLibNfoTitle => 'NFO 設定';

  @override
  String get adminLibNfoHelp =>
      'NFO メタデータは Kodi などのクライアントと互換性があります。設定は NFO メタデータを保存するすべてのライブラリに適用されます。';

  @override
  String get adminLibKodiUser => 'NFO ファイルに視聴データを保存するユーザー';

  @override
  String get adminLibSaveImagePaths => 'NFO ファイルに画像のパスを保存する';

  @override
  String get adminLibPathSubstitution => 'NFO の画像パスでパス置換を有効にする';

  @override
  String get adminLibExtraThumbs => 'extrafanart の画像を extrathumbs フォルダーにコピーする';

  @override
  String get adminLibNone => 'なし';

  @override
  String adminLibRefreshDays(int days) {
    return '$days 日';
  }

  @override
  String get adminLibEmbeddedTitles => '埋め込みタイトルを使用する';

  @override
  String get adminLibEmbeddedExtrasTitles => '特典に埋め込みタイトルを使用する';

  @override
  String get adminLibEmbeddedEpisodeInfos => '埋め込みのエピソード情報を使用する';

  @override
  String get adminLibAllowEmbeddedSubtitles => '埋め込み字幕を許可する';

  @override
  String get adminLibEmbeddedAllowAll => 'すべて許可';

  @override
  String get adminLibEmbeddedAllowText => 'テキストのみ';

  @override
  String get adminLibEmbeddedAllowImage => '画像のみ';

  @override
  String get adminLibEmbeddedAllowNone => 'なし';

  @override
  String get adminLibSkipIfEmbeddedSubs => '埋め込み字幕がある場合はダウンロードをスキップする';

  @override
  String get adminLibSkipIfAudioMatches =>
      'オーディオトラックがダウンロード言語と一致する場合はダウンロードをスキップする';

  @override
  String get adminLibRequirePerfectMatch => '字幕の完全一致を必須にする';

  @override
  String get adminLibSaveSubtitlesWithMedia => '字幕をメディアフォルダーに保存する';

  @override
  String get adminLibChapterImageExtraction => 'チャプター画像を抽出する';

  @override
  String get adminLibChapterImagesDuringScan => 'ライブラリのスキャン中にチャプター画像を抽出する';

  @override
  String get adminLibTrickplayExtraction => 'Trickplay画像の抽出を有効にする';

  @override
  String get adminLibTrickplayDuringScan => 'ライブラリのスキャン中にTrickplay画像を抽出する';

  @override
  String get adminLibSaveTrickplayWithMedia => 'Trickplay画像をメディアフォルダーに保存する';

  @override
  String get adminLibAutomaticSeriesGrouping => '複数のフォルダーに分かれたシリーズを自動的に統合する';

  @override
  String get adminLibSeasonZeroName => 'シーズン 0 の表示名';

  @override
  String get adminLibLufsScan => '音量正規化のための LUFS スキャンを有効にする';

  @override
  String get adminLibPreferNonstandardArtist => '非標準のアーティストタグを優先する';

  @override
  String get adminLibAutoAddToCollection => '映画を自動的にコレクションに追加する';

  @override
  String get adminLibraryNameRequired => 'ライブラリ名は必須です';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ライブラリを作成できませんでした: $error';
  }

  @override
  String get adminLibraryName => '図書館名';

  @override
  String get adminSelectedPaths => '選択されたパス:';

  @override
  String get adminCreateLibrary => 'ライブラリの作成';

  @override
  String get paths => 'パス:';

  @override
  String get adminDisableUser => 'ユーザーを無効にする';

  @override
  String get adminEnableUser => 'ユーザーを有効にする';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name を無効にしますか? サインインできなくなります。';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name を有効にしますか? 再びサインインできるようになります。';
  }

  @override
  String adminUserDisabled(String name) {
    return 'ユーザー「$name」を無効にしました';
  }

  @override
  String adminUserEnabled(String name) {
    return 'ユーザー「$name」を有効にしました';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ユーザーポリシーを更新できませんでした: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ユーザーのロードに失敗しました';

  @override
  String get adminSearchUsers => 'ユーザーを検索する';

  @override
  String get adminEditUser => 'ユーザーの編集';

  @override
  String get adminAddUser => 'ユーザーの追加';

  @override
  String adminUserCreateFailed(String error) {
    return 'ユーザーを作成できませんでした: $error';
  }

  @override
  String get adminCreateUser => 'ユーザーの作成';

  @override
  String get adminPasswordOptional => 'パスワード (オプション)';

  @override
  String get adminUsernameRequired => 'ユーザー名を空にすることはできません';

  @override
  String adminSaveFailed(String error) {
    return '保存できませんでした: $error';
  }

  @override
  String get adminPasswordsMismatch => 'パスワードが一致しません';

  @override
  String adminFailed(String error) {
    return '失敗しました: $error';
  }

  @override
  String get adminUserLoadFailed => 'ユーザーのロードに失敗しました';

  @override
  String get adminDeleteUser => 'ユーザーの削除';

  @override
  String get admin => '管理者';

  @override
  String get adminFullAccessWarning => '管理者はサーバーに完全にアクセスできます。慎重に付与してください。';

  @override
  String get administrator => '管理者';

  @override
  String get adminHiddenUser => '非表示のユーザー';

  @override
  String get adminAllowMediaPlayback => 'メディアの再生を許可する';

  @override
  String get adminAllowAudioTranscoding => 'オーディオのトランスコーディングを許可する';

  @override
  String get adminAllowVideoTranscoding => 'ビデオのトランスコーディングを許可する';

  @override
  String get adminAllowRemuxing => '再多重化を許可する';

  @override
  String get adminForceRemoteTranscoding => 'リモートソースのトランスコーディングを強制する';

  @override
  String get adminAllowContentDownloading => 'コンテンツのダウンロードを許可する';

  @override
  String get adminAllowPublicSharing => 'パブリック共有を許可する';

  @override
  String get adminAllowRemoteControl => '他のユーザーのリモート制御を許可する';

  @override
  String get adminAllowSharedDeviceControl => '共有デバイス制御を許可する';

  @override
  String get adminAllowRemoteAccess => 'リモートアクセスを許可する';

  @override
  String get adminLeaveEmptyNoLimit => '制限を設けない場合は空のままにします';

  @override
  String get adminMaxActiveSessions => '最大アクティブセッション数';

  @override
  String get adminAllowLiveTvAccess => 'ライブ TV アクセスを許可する';

  @override
  String get adminAllowLiveTvManagement => 'ライブ TV 管理を許可する';

  @override
  String get adminAllowCollectionManagement => 'コレクション管理を許可する';

  @override
  String get adminAllowSubtitleManagement => '字幕管理を許可する';

  @override
  String get adminAllowLyricManagement => '歌詞管理を許可する';

  @override
  String get adminEnableAllLibraryAccess => 'すべてのライブラリへのアクセスを有効にする';

  @override
  String get adminChangePassword => 'パスワードを変更する';

  @override
  String get adminNewPassword => '新しいパスワード';

  @override
  String get adminConfirmPassword => 'パスワードを認証する';

  @override
  String get adminSetPassword => 'パスワードを設定する';

  @override
  String get adminResetPassword => 'パスワードのリセット';

  @override
  String get adminPasswordReset => 'パスワードのリセット';

  @override
  String get adminPasswordUpdated => 'パスワードが更新されました';

  @override
  String get adminUserSettings => 'ユーザー設定';

  @override
  String get adminLibraryAccess => '図書館へのアクセス';

  @override
  String get adminEnableAllDevices => 'すべてのデバイスへのアクセスを有効にする';

  @override
  String get adminEnableAllChannels => 'すべてのチャンネルへのアクセスを有効にする';

  @override
  String get adminParentalControl => 'ペアレンタルコントロール';

  @override
  String get adminMaxParentalRating => '許可する視聴年齢制限の上限';

  @override
  String get adminMaxParentalRatingHint =>
      'これより高いレーティングのコンテンツは、このユーザーには表示されません。';

  @override
  String get adminParentalRatingNone => 'なし';

  @override
  String get adminBlockUnratedItems => 'レーティング情報がない、または認識できないアイテムをブロックする';

  @override
  String get adminUnratedBook => '書籍';

  @override
  String get adminUnratedChannelContent => 'チャンネル';

  @override
  String get adminUnratedLiveTvChannel => 'ライブ TV';

  @override
  String get adminUnratedMovie => '映画';

  @override
  String get adminUnratedMusic => '音楽';

  @override
  String get adminUnratedTrailer => '予告編';

  @override
  String get adminUnratedSeries => '番組';

  @override
  String get adminAccessSchedules => 'アクセススケジュール';

  @override
  String get adminAccessSchedulesHint =>
      '以下のスケジュールの時間帯のみアクセスを許可します。スケジュールを設定しない場合は終日アクセスできます。';

  @override
  String get adminAddSchedule => 'スケジュールを追加';

  @override
  String get adminScheduleDay => '曜日';

  @override
  String get adminScheduleStart => '開始';

  @override
  String get adminScheduleEnd => '終了';

  @override
  String get adminDayEveryday => '毎日';

  @override
  String get adminDayWeekday => '平日';

  @override
  String get adminDayWeekend => '週末';

  @override
  String get adminDaySunday => '日曜日';

  @override
  String get adminDayMonday => '月曜日';

  @override
  String get adminDayTuesday => '火曜日';

  @override
  String get adminDayWednesday => '水曜日';

  @override
  String get adminDayThursday => '木曜日';

  @override
  String get adminDayFriday => '金曜日';

  @override
  String get adminDaySaturday => '土曜日';

  @override
  String get adminAllowedTags => '許可するタグ';

  @override
  String get adminAllowedTagsHint => 'これらのタグが付いたコンテンツのみを表示します。空欄にするとすべて許可されます。';

  @override
  String get adminBlockedTags => 'ブロックするタグ';

  @override
  String get adminBlockedTagsHint => 'これらのタグが付いたコンテンツは、このユーザーには表示されません。';

  @override
  String get adminAddTag => 'タグを追加';

  @override
  String get adminAuthProvider => '認証プロバイダー';

  @override
  String get adminPasswordResetProvider => 'パスワードリセットプロバイダー';

  @override
  String get adminLoginAttemptsBeforeLockout => 'ロックアウトまでのログイン失敗回数の上限';

  @override
  String get adminLoginAttemptsHint => '0 で既定値、-1 でロックアウトを無効にします。';

  @override
  String get adminSyncPlayAccess => 'SyncPlay のアクセス権';

  @override
  String get adminSyncPlayCreateAndJoin => 'グループの作成と参加を許可する';

  @override
  String get adminSyncPlayJoin => 'グループへの参加を許可する';

  @override
  String get adminSyncPlayNone => 'アクセスなし';

  @override
  String get adminContentDeletionFolders => 'コンテンツの削除を許可する場所';

  @override
  String get adminResetPasswordWarning =>
      'これによりパスワードが削除されます。ユーザーはパスワードなしでログインできるようになります。';

  @override
  String adminServerReturnedHttp(int status) {
    return 'サーバーが HTTP $status を返しました';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name を削除してもよろしいですか?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'ユーザー「$name」を削除しました';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ユーザーを削除できませんでした: $error';
  }

  @override
  String get adminCreateApiKey => 'APIキーの作成';

  @override
  String get adminAppName => 'アプリ名';

  @override
  String get adminApiKeyCreated => 'APIキーが作成されました';

  @override
  String get adminApiKeyCreatedNoToken =>
      'キーが正常に作成されました。サーバーはトークンを返しませんでした。サーバーの API キーを確認します。';

  @override
  String get adminKeyCopied => 'キーがクリップボードにコピーされました';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'キーを作成できませんでした: $error';
  }

  @override
  String get adminKeyTokenMissing => 'サーバー応答にキートークンがありません';

  @override
  String get adminRevokeApiKey => 'APIキーを取り消す';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name のキーを無効化しますか?';
  }

  @override
  String get adminApiKeyRevoked => 'APIキーが取り消されました';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'キーを無効化できませんでした: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'APIキーのロードに失敗しました';

  @override
  String get adminApiKeysTitle => 'APIキー';

  @override
  String get adminCreateKey => 'キーの作成';

  @override
  String get adminNoApiKeys => 'API キーが見つかりません';

  @override
  String get adminUnknownApp => '不明なアプリ';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'トークン: $token\\n作成日時: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'バックアップを作成';

  @override
  String get adminBackupDatabase => 'データベース';

  @override
  String get adminBackupDatabaseAlways => '常に含まれます';

  @override
  String get adminBackupMetadata => 'メタデータ';

  @override
  String get adminBackupSubtitles => '字幕';

  @override
  String get adminBackupTrickplay => 'Trickplay画像';

  @override
  String get adminCreatingBackup => 'バックアップを作成しています...';

  @override
  String get adminBackupCreated => 'バックアップが正常に作成されました';

  @override
  String adminBackupCreateFailed(String error) {
    return 'バックアップを作成できませんでした: $error';
  }

  @override
  String get adminBackupPathMissing => 'サーバー応答にバックアップ パスがありません';

  @override
  String adminBackupManifest(String name) {
    return 'マニフェスト: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'マニフェストを読み込めませんでした: $error';
  }

  @override
  String get adminConfirmRestore => '復元の確認';

  @override
  String get adminRestoringBackup => 'バックアップを復元中...';

  @override
  String adminRestoreFailed(String error) {
    return 'バックアップを復元できませんでした: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'バックアップのロードに失敗しました';

  @override
  String get adminCreateBackup => 'バックアップの作成';

  @override
  String get adminNoBackups => 'バックアップが見つかりませんでした';

  @override
  String get adminViewDetails => '詳細を見る';

  @override
  String get restore => '復元する';

  @override
  String get adminLogsLoadFailed => 'サーバーログのロードに失敗しました';

  @override
  String get adminNoLogFiles => 'ログファイルが見つかりません';

  @override
  String get adminLogCopied => 'ログをクリップボードにコピーしました';

  @override
  String get adminSaveLogFile => 'ログファイルの保存';

  @override
  String adminSavedTo(String path) {
    return '$path に保存しました';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ファイルを保存できませんでした: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName を読み込めませんでした';
  }

  @override
  String get adminSearchInLog => 'ログ内検索';

  @override
  String get adminNoMatchingLines => '一致する行はありません';

  @override
  String adminTasksLoadFailed(String error) {
    return 'タスクの読み込みに失敗しました: $error';
  }

  @override
  String get adminNoScheduledTasks => 'スケジュールされたタスクが見つかりません';

  @override
  String get adminNoTasksMatchFilter => '現在のフィルターに一致するタスクはありません';

  @override
  String adminTaskStartFailed(String error) {
    return 'タスクを開始できませんでした: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'タスクを停止できませんでした: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'タスクの読み込みに失敗しました: $error';
  }

  @override
  String get adminRunNow => '今すぐ実行';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'トリガーを削除できませんでした: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'トリガーを追加できませんでした: $error';
  }

  @override
  String get adminLastExecution => '最後の実行';

  @override
  String get adminTriggers => 'トリガー';

  @override
  String get adminAddTrigger => 'トリガーの追加';

  @override
  String get adminNoTriggers => 'トリガーが設定されていません';

  @override
  String get adminTriggerType => 'トリガータイプ';

  @override
  String get adminNoLimit => '制限なし';

  @override
  String adminHours(String hours) {
    return '$hours 時間';
  }

  @override
  String get adminDayOfWeek => '曜日';

  @override
  String get adminSearchPlugins => 'プラグインを検索...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'プラグインを切り替えられませんでした: $error';
  }

  @override
  String get adminUninstallPlugin => 'プラグインのアンインストール';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '「$name」をアンインストールしてもよろしいですか?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'プラグインをアンインストールできませんでした: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'パッケージをインストールできませんでした: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'アップデートをインストールできませんでした: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'プラグインの読み込みに失敗しました: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => '検索に一致するプラグインはありません';

  @override
  String get adminNoPluginsInstalled => 'プラグインがインストールされていません';

  @override
  String adminInstallUpdate(String version) {
    return 'アップデートをインストール (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'カタログの読み込みに失敗しました: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => '検索に一致するパッケージはありません';

  @override
  String get adminNoPackagesAvailable => '利用可能なパッケージはありません';

  @override
  String get adminExperimentalIntegration => '実験的な統合';

  @override
  String get adminExperimentalWarning =>
      'プラグイン設定の統合はまだ実験段階です。一部の設定ページは正しく表示されない場合があります。';

  @override
  String get continueAction => '続く';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '「$name」はサーバーの再起動後に削除されます';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'アンインストールできませんでした: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '「$name」を v$version に更新しています...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'プラグインの読み込みに失敗しました: $error';
  }

  @override
  String get adminPluginNotFound => 'プラグインが見つかりません';

  @override
  String adminPluginVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get adminEnablePlugin => 'プラグインを有効にする';

  @override
  String get adminPluginSettingsPage => 'プラグイン設定ページ';

  @override
  String get adminRevisionHistory => '改訂履歴';

  @override
  String get adminNoChangelog => '利用可能な変更ログはありません。';

  @override
  String get adminRemoveRepository => 'リポジトリの削除';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '「$name」を削除してもよろしいですか?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'リポジトリを保存できませんでした: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'リポジトリの読み込みに失敗しました: $error';
  }

  @override
  String get adminRepositoryNameHint => '例えばJellyfin 安定しています';

  @override
  String get adminRepositoryUrl => 'リポジトリURL';

  @override
  String get adminAddEntry => 'エントリを追加';

  @override
  String get adminInvalidUrl => '無効な URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'プラグイン設定を読み込めません: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri を開けませんでした';
  }

  @override
  String get adminOpenInBrowser => 'ブラウザで開く';

  @override
  String get adminOpenExternally => '外部に開く';

  @override
  String get adminGeneralSettings => '一般設定';

  @override
  String get adminServerName => 'サーバー名';

  @override
  String get adminPreferredMetadataCountry => 'メタデータを優先する国';

  @override
  String get adminCachePath => 'キャッシュパス';

  @override
  String get adminMetadataPath => 'メタデータのパス';

  @override
  String get adminLibraryScanConcurrency => 'ライブラリスキャンの同時実行';

  @override
  String get adminParallelImageEncodingLimit => '並列画像エンコーディングの制限';

  @override
  String get adminSlowResponseThreshold => '低速応答しきい値 (ms)';

  @override
  String get adminBrandingLoadFailed => 'ブランド設定の読み込みに失敗しました';

  @override
  String get adminLoginDisclaimer => 'ログインに関する免責事項';

  @override
  String get adminLoginDisclaimerHint => 'ログインフォームの下に表示されるHTML';

  @override
  String get adminCustomCss => 'カスタムCSS';

  @override
  String get adminCustomCssHint => 'Webインターフェイスに適用されるカスタムCSS';

  @override
  String get adminEnableSplashScreen => 'スプラッシュスクリーンを有効にする';

  @override
  String get adminStreamingLoadFailed => 'ストリーミング設定の読み込みに失敗しました';

  @override
  String get adminStreamingDescription =>
      'リモート接続のグローバル ストリーミング ビットレート制限を設定します。';

  @override
  String get adminRemoteBitrateLimitMbps => 'リモートクライアントのビットレート制限 (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => '空のままにするか、無制限にする場合は 0 のままにします';

  @override
  String get adminPlaybackLoadFailed => '再生設定の読み込みに失敗しました';

  @override
  String get adminHardwareAcceleration => 'ハードウェアアクセラレーション';

  @override
  String get adminVaapiDevice => 'VA-APIデバイス';

  @override
  String get adminEnableHardwareEncoding => 'ハードウェアエンコーディングを有効にする';

  @override
  String get adminEnableHardwareDecoding => '以下のハードウェア デコードを有効にします。';

  @override
  String get adminEncodingThreads => 'エンコードスレッド';

  @override
  String get adminAutomatic => '0 = 自動';

  @override
  String get adminTranscodingTempPath => 'トランスコーディング一時パス';

  @override
  String get adminEnableFallbackFont => 'フォールバックフォントを有効にする';

  @override
  String get adminFallbackFontPath => 'フォールバックフォントパス';

  @override
  String get adminAllowSegmentDeletion => 'セグメントの削除を許可する';

  @override
  String get adminSegmentKeepSeconds => 'セグメント保持 (秒)';

  @override
  String get adminThrottleBuffering => 'スロットルバッファリング';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay 設定の読み込みに失敗しました';

  @override
  String get adminEnableHardwareAcceleration => 'ハードウェアアクセラレーションを有効にする';

  @override
  String get adminEnableKeyFrameExtraction => 'キーフレームのみの抽出を有効にする';

  @override
  String get adminKeyFrameSubtitle => '高速だが精度は低い';

  @override
  String get adminScanBehavior => 'スキャン動作';

  @override
  String get adminProcessPriority => 'プロセスの優先順位';

  @override
  String get adminImageSettings => '画像設定';

  @override
  String get adminIntervalMs => '間隔 (ミリ秒)';

  @override
  String get adminCaptureFrameSubtitle => 'フレームをキャプチャする頻度';

  @override
  String get adminWidthResolutions => '幅の解像度';

  @override
  String get adminTileWidth => 'タイルの幅';

  @override
  String get adminTileHeight => 'タイルの高さ';

  @override
  String get adminQualitySubtitle => '値が低いほど品質が向上し、ファイルが大きくなります';

  @override
  String get adminProcessThreads => 'プロセススレッド';

  @override
  String get adminResumeLoadFailed => '再開設定のロードに失敗しました';

  @override
  String get adminResumeDescription => 'コンテンツを部分再生または完全再生としてマークするタイミングを構成します。';

  @override
  String get adminMinResumePercentage => '最低履歴書の割合';

  @override
  String get adminMinResumeSubtitle => '進行状況を保存するには、この割合を超えてコンテンツを再生する必要があります';

  @override
  String get adminMaxResumePercentage => '最大再開パーセンテージ';

  @override
  String get adminMaxResumeSubtitle => 'この割合を過ぎると、コンテンツは完全に再生されたとみなされます';

  @override
  String get adminMinResumeDuration => '最小再開時間 (秒)';

  @override
  String get adminMinResumeDurationSubtitle => 'これより短いアイテムは再開できません';

  @override
  String get adminMinAudiobookResume => 'オーディオブックの最小再開パーセンテージ';

  @override
  String get adminMaxAudiobookResume => 'オーディオブック再開の最大パーセンテージ';

  @override
  String get adminNetworkingLoadFailed => 'ネットワーク設定のロードに失敗しました';

  @override
  String get adminNetworkingWarning => 'ネットワーク設定を変更すると、サーバーの再起動が必要になる場合があります。';

  @override
  String get adminEnableRemoteAccess => 'リモートアクセスを有効にする';

  @override
  String get ports => 'ポート';

  @override
  String get adminHttpPort => 'HTTPポート';

  @override
  String get adminHttpsPort => 'HTTPSポート';

  @override
  String get adminPublicHttpsPort => 'パブリックHTTPSポート';

  @override
  String get adminBaseUrl => 'ベース URL';

  @override
  String get adminBaseUrlHint => '例: /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPSを有効にする';

  @override
  String get adminLocalNetwork => 'ローカルネットワーク';

  @override
  String get adminLocalNetworkAddresses => 'ローカルネットワークアドレス';

  @override
  String get adminKnownProxies => '既知のプロキシ';

  @override
  String get adminRemoteIpFilter => 'リモートIPフィルタ';

  @override
  String get adminRemoteIpFilterEntries => 'リモートIPフィルター';

  @override
  String get adminCertificatePath => '証明書のパス';

  @override
  String get whitelist => 'ホワイトリスト';

  @override
  String get blacklist => 'ブラックリスト';

  @override
  String get notSet => '未設定';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'メタデータの読み込みに失敗しました: $error';
  }

  @override
  String get adminRefreshMetadata => 'メタデータを更新する';

  @override
  String get recursive => '再帰的';

  @override
  String get adminReplaceAllMetadata => 'すべてのメタデータを置き換える';

  @override
  String get adminMetadataRefreshRequested => 'メタデータの更新が要求されました';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'メタデータを更新できませんでした: $error';
  }

  @override
  String get adminNoRemoteMatches => 'リモート一致が見つかりません';

  @override
  String get adminRemoteResults => 'リモート結果';

  @override
  String get adminRemoteMetadataApplied => 'リモートメタデータの適用';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'リモート検索に失敗しました: $error';
  }

  @override
  String get adminUpdateContentType => 'コンテンツタイプの更新';

  @override
  String get adminContentType => 'コンテンツタイプ';

  @override
  String get adminContentTypeUpdated => 'コンテンツタイプが更新されました';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'コンテンツ種別を更新できませんでした: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'メタデータエディタのロードに失敗しました';

  @override
  String get adminNoPeopleEntries => '人のエントリーはありません';

  @override
  String get adminNoExternalIds => '使用可能な外部 ID がありません';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType 画像を更新しました';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return '画像をダウンロードできませんでした: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'サポートされていない画像形式です';

  @override
  String get adminImageReadFailed => '選択した画像の読み込みに失敗しました';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType 画像をアップロードしました';
  }

  @override
  String adminImageUploadFailed(String error) {
    return '画像をアップロードできませんでした: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType 画像を削除';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType 画像を削除しました';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return '画像を削除できませんでした: $error';
  }

  @override
  String get adminAllProviders => 'すべてのプロバイダー';

  @override
  String get adminNoRemoteImages => 'リモートイメージが見つかりません';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'チューナーの検出に失敗しました: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U チューナー';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ファイルまたは URL';

  @override
  String get adminTunerIpAddress => 'チューナーの IP アドレス';

  @override
  String get adminTunerFriendlyName => '表示名';

  @override
  String get adminTunerUserAgent => 'ユーザーエージェント';

  @override
  String get adminTunerCount => '同時接続数の上限';

  @override
  String get adminTunerCountHelp => 'チューナーが同時に許可するストリームの最大数です。0 にすると無制限になります。';

  @override
  String get adminTunerFallbackBitrate => '代替の最大ストリーミングビットレート';

  @override
  String get adminTunerImportFavoritesOnly => 'お気に入りチャンネルのみを取り込む';

  @override
  String get adminTunerAllowHwTranscoding => 'ハードウェアトランスコードを許可する';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 トランスコードコンテナーを許可する';

  @override
  String get adminTunerAllowStreamSharing => 'ストリームの共有を許可する';

  @override
  String get adminTunerEnableStreamLooping => 'ストリームのループを有効にする';

  @override
  String get adminTunerIgnoreDts => 'DTS を無視する';

  @override
  String get adminTunerReadAtNativeFramerate => '入力をネイティブのフレームレートで読み込む';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ファイルまたは URL';

  @override
  String get adminXmltvMoviePrefix => '映画の接頭辞';

  @override
  String get adminXmltvMovieCategories => '映画のカテゴリー';

  @override
  String get adminXmltvCategoriesHelp => '複数のカテゴリーは縦棒 (|) で区切ってください。';

  @override
  String get adminXmltvKidsCategories => 'キッズのカテゴリー';

  @override
  String get adminXmltvNewsCategories => 'ニュースのカテゴリー';

  @override
  String get adminXmltvSportsCategories => 'スポーツのカテゴリー';

  @override
  String get adminSdUsername => 'ユーザー名';

  @override
  String get adminSdPassword => 'パスワード';

  @override
  String get adminSdCountry => '国';

  @override
  String get adminSdCountrySelect => '国を選択';

  @override
  String get adminSdPostalCode => '郵便番号';

  @override
  String get adminEnableAllTuners => 'すべてのチューナーを有効にする';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'チューナーを削除できませんでした: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'プロバイダーを削除できませんでした: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'シリーズ録画パス';

  @override
  String get adminMovieRecordingPath => '映画の録画先パス';

  @override
  String get adminGuideDaysAuto => '自動';

  @override
  String get adminRecordingPostProcessor => '後処理アプリケーションのパス';

  @override
  String get adminRecordingPostProcessorArgs => '後処理の引数';

  @override
  String get adminSaveRecordingNfo => '録画の NFO メタデータを保存する';

  @override
  String get adminSaveRecordingImages => '録画の画像を保存する';

  @override
  String get adminLiveTvSectionPaths => '録画先パス';

  @override
  String get adminLiveTvSectionPostProcessing => '後処理';

  @override
  String adminSettingsSaveFailed(String error) {
    return '設定を保存できませんでした: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'ライブ TV 管理の読み込みに失敗しました';

  @override
  String get adminTunerDevices => 'チューナーデバイス';

  @override
  String get adminNoTunerHosts => 'チューナー ホストが構成されていません';

  @override
  String get adminGuideProviders => 'ガイドプロバイダー';

  @override
  String get adminGuideRefreshStarted => '番組表データの更新を開始しました';

  @override
  String get adminGuideRefreshUnavailable => 'このサーバーでは番組表の更新タスクを利用できません。';

  @override
  String get adminNoListingProviders => 'リストプロバイダーが構成されていません';

  @override
  String get adminSettingsSaved => '設定が保存されました';

  @override
  String get adminBackupsNotAvailable => 'このサーバー ビルドではバックアップは利用できません。';

  @override
  String get adminRestoreWarning1 =>
      '復元すると、現在のサーバー データがすべてバックアップ データに置き換えられます。';

  @override
  String get adminRestoreWarning2 => '現在のサーバー設定、ユーザー、ライブラリ データは上書きされます。';

  @override
  String get adminRestoreWarning3 => '復元後、サーバーが再起動されます。';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'バックアップ $name を今すぐ復元しますか?';
  }

  @override
  String get adminBackupsTitle => 'バックアップ';

  @override
  String get adminUnknownDate => '日付不明';

  @override
  String get adminUnnamedBackup => '名前のないバックアップ';

  @override
  String get adminApply => '適用';

  @override
  String get adminLogsTitle => 'サーバーログ';

  @override
  String get adminLogsNewestFirst => '新しい順';

  @override
  String get adminLogsOldestFirst => '古い順';

  @override
  String get adminLogsJustNow => 'ちょうど今';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes 分前';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours 時間前';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days 日前';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName を読み込めませんでした';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count 件一致';
  }

  @override
  String get adminLogViewerNoMatches => '一致する行はありません';

  @override
  String get adminMetadataEditorTitle => 'メタデータエディター';

  @override
  String get adminMetadataIdentify => '識別';

  @override
  String get adminMetadataType => 'タイプ';

  @override
  String get adminMetadataDetails => '詳細';

  @override
  String get adminMetadataExternalIds => '外部ID';

  @override
  String get adminMetadataImages => '画像';

  @override
  String get adminMetadataFieldTitle => 'タイトル';

  @override
  String get adminMetadataFieldSortTitle => 'タイトルの並べ替え';

  @override
  String get adminMetadataFieldOriginalTitle => '原題';

  @override
  String get adminMetadataFieldPremiereDate => '初回放送日 (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => '終了日 (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => '製造年';

  @override
  String get adminMetadataFieldOfficialRating => '公式評価';

  @override
  String get adminMetadataFieldCommunityRating => 'コミュニティの評価';

  @override
  String get adminMetadataFieldCriticRating => '批評家の評価';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'キャッチフレーズ';

  @override
  String get adminMetadataFieldOverview => '概要';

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
  String get adminMetadataDisplayOrderTv => 'テレビ';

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
  String get adminMetadataPersonKindAuthor => '著者';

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
  String get adminMetadataLockFieldName => '名前';

  @override
  String get adminMetadataLockFieldOverview => '概要';

  @override
  String get adminMetadataLockFieldGenres => 'ジャンル';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => '人々';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'ランタイム';

  @override
  String get adminMetadataLockFieldStudios => 'スタジオ';

  @override
  String get adminMetadataLockFieldTags => 'タグ';

  @override
  String get adminMetadataGenres => 'ジャンル';

  @override
  String get adminMetadataTags => 'タグ';

  @override
  String get adminMetadataStudios => 'スタジオ';

  @override
  String get adminMetadataPeople => '人々';

  @override
  String get adminMetadataAddGenre => 'ジャンルを追加';

  @override
  String get adminMetadataAddTag => 'タグを追加';

  @override
  String get adminMetadataAddStudio => 'スタジオを追加';

  @override
  String get adminMetadataAddPerson => '人物を追加';

  @override
  String get adminMetadataEditPerson => '人物の編集';

  @override
  String get adminMetadataRole => '役割';

  @override
  String get adminMetadataImagePrimary => '主要な';

  @override
  String get adminMetadataImageBackdrop => '背景';

  @override
  String get adminMetadataImageLogo => 'ロゴ';

  @override
  String get adminMetadataImageBanner => 'バナー';

  @override
  String get adminMetadataImageThumb => '親指';

  @override
  String get adminMetadataProvider => 'プロバイダー';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType 画像を更新しました';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType 画像をアップロードしました';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType 画像を削除しました';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return '画像をダウンロードできませんでした: $error';
  }

  @override
  String get adminMetadataImageReadFailed => '選択した画像の読み込みに失敗しました';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return '画像をアップロードできませんでした: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType 画像を削除';
  }

  @override
  String get adminMetadataDeleteImageContent => 'これにより、現在の画像がアイテムから削除されます。';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return '画像を削除できませんでした: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType 画像を選択';
  }

  @override
  String get adminMetadataUpload => 'アップロード';

  @override
  String get adminMetadataUpdate => 'アップデート';

  @override
  String get adminMetadataRemoteImage => 'リモート画像';

  @override
  String get adminPluginsInstalled => 'インストール済み';

  @override
  String get adminPluginsCatalog => 'カタログ';

  @override
  String get adminPluginsActive => 'アクティブ';

  @override
  String get adminPluginsRestart => '再起動';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => '検索に一致するプラグインはありません';

  @override
  String get adminPluginsNoneInstalled => 'プラグインがインストールされていません';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'アップデートがあります: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => '利用可能なアップデート';

  @override
  String get adminPluginsPendingRemoval => '再起動後の削除保留中';

  @override
  String get adminPluginsChangesPending => '変更は再起動を保留しています';

  @override
  String get adminPluginsEnable => '有効にする';

  @override
  String get adminPluginsDisable => '無効にする';

  @override
  String get adminPluginsInstallUpdate => 'アップデートをインストールする';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'アップデートをインストール (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults => '検索に一致するパッケージはありません';

  @override
  String get adminPluginsCatalogEmpty => '利用可能なパッケージはありません';

  @override
  String adminPluginsInstalling(String name) {
    return '「$name」をインストールしています...';
  }

  @override
  String get adminPluginDetailExperimental => '実験的な統合';

  @override
  String get adminPluginDetailExperimentalContent =>
      'プラグイン設定の統合はまだ実験段階です。一部のフィールドまたはレイアウトはまだ正しく表示されない可能性があります。';

  @override
  String get adminPluginDetailToggle404 =>
      'プラグインの切り替えに失敗しました。サーバーはこのプラグインのバージョンを見つけることができませんでした。プラグインを更新してから再試行してください。';

  @override
  String get adminPluginDetailToggleDioError =>
      'プラグインの切り替えに失敗しました。詳細についてはサーバーのログを確認してください。';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name の設定';
  }

  @override
  String get adminPluginDetailDetails => '詳細';

  @override
  String get adminPluginDetailDeveloper => '開発者';

  @override
  String get adminPluginDetailRepository => 'リポジトリ';

  @override
  String get adminPluginDetailBundled => '同梱';

  @override
  String get adminPluginDetailEnablePlugin => 'プラグインを有効にする';

  @override
  String get adminPluginDetailRestartRequired =>
      '変更を有効にするには、サーバーを再起動する必要があります。';

  @override
  String get adminPluginDetailRemovalPending => 'このプラグインはサーバーの再起動後に削除されます。';

  @override
  String get adminPluginDetailMalfunctioned =>
      'このプラグインは誤動作しているため、正しく動作しない可能性があります。';

  @override
  String get adminPluginDetailNotSupported =>
      'このプラグインは現在のサーバー バージョンではサポートされていません。';

  @override
  String get adminPluginDetailSuperseded => 'このプラグインは新しいバージョンに置き換えられました。';

  @override
  String adminReposLoadFailed(String error) {
    return 'リポジトリの読み込みに失敗しました: $error';
  }

  @override
  String get adminReposRemoveTitle => 'リポジトリの削除';

  @override
  String adminReposRemoveConfirm(String name) {
    return '「$name」を削除してもよろしいですか?';
  }

  @override
  String get adminReposRemove => '削除';

  @override
  String adminReposSaveFailed(String error) {
    return 'リポジトリを保存できませんでした: $error';
  }

  @override
  String get adminReposEmpty => 'リポジトリが構成されていません';

  @override
  String get adminReposEmptySubtitle => 'リポジトリを追加して利用可能なプラグインを参照する';

  @override
  String get adminReposUnnamed => '(名前なし)';

  @override
  String get adminReposEditTitle => 'リポジトリの編集';

  @override
  String get adminReposAddTitle => 'リポジトリの追加';

  @override
  String get adminReposUrl => 'リポジトリURL';

  @override
  String get adminReposNameHint => '例えばJellyfin 安定しています';

  @override
  String get adminPluginSettingsInvalidUrl => '無効な URL';

  @override
  String get adminGeneralSettingsTitle => '一般設定';

  @override
  String get adminGeneralMetadataLanguage => '優先されるメタデータ言語';

  @override
  String get adminGeneralMetadataLanguageHint => '例えば英語、ドイツ語、フランス語';

  @override
  String get adminGeneralMetadataCountry => 'メタデータを優先する国';

  @override
  String get adminGeneralMetadataCountryHint => '例えば米国、ドイツ、フランス';

  @override
  String get adminGeneralLibraryScanConcurrency => 'ライブラリスキャンの同時実行';

  @override
  String get adminGeneralImageEncodingLimit => '並列画像エンコーディングの制限';

  @override
  String get adminUnknownError => '不明なエラー';

  @override
  String get adminBrowse => 'ブラウズ';

  @override
  String get adminCloseBrowser => 'ブラウザを閉じる';

  @override
  String get adminNetworkingTitle => 'ネットワーキング';

  @override
  String get adminNetworkingRestartWarning =>
      'ネットワーク設定を変更すると、サーバーの再起動が必要になる場合があります。';

  @override
  String get adminNetworkingEnableHttps => 'HTTPSを有効にする';

  @override
  String get adminNetworkingAddressHint => '例えば192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => '既知のプロキシ';

  @override
  String get adminNetworkingProxyHint => '例えば10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ホワイトリスト';

  @override
  String get adminNetworkingBlacklist => 'ブラックリスト';

  @override
  String get adminNetworkingAddEntry => 'エントリを追加';

  @override
  String get adminBrandingTitle => 'ブランディング';

  @override
  String get adminBrandingLoginDisclaimer => 'ログインに関する免責事項';

  @override
  String get adminBrandingLoginDisclaimerHint => 'ログインフォームの下に表示されるHTML';

  @override
  String get adminBrandingCustomCss => 'カスタムCSS';

  @override
  String get adminBrandingCustomCssHint => 'Webインターフェイスに適用されるカスタムCSS';

  @override
  String get adminBrandingEnableSplash => 'スプラッシュスクリーンを有効にする';

  @override
  String get adminBrandingSplashUpload => '画像をアップロード';

  @override
  String get adminBrandingSplashUploaded => 'スプラッシュ画面を更新しました';

  @override
  String get adminBrandingSplashUploadFailed => 'スプラッシュ画面をアップロードできませんでした';

  @override
  String get adminBrandingSplashDeleted => 'スプラッシュ画面を削除しました';

  @override
  String get adminBrandingNoSplash => 'カスタムスプラッシュ画面はありません';

  @override
  String get adminPlaybackHwAccel => 'ハードウェアアクセラレーション';

  @override
  String get adminPlaybackHwAccelLabel => 'ハードウェアアクセラレーション';

  @override
  String get adminPlaybackEnableHwEncoding => 'ハードウェアエンコーディングを有効にする';

  @override
  String get adminPlaybackQsvDevice => 'QSV デバイス';

  @override
  String get adminPlaybackEnhancedNvdec => '拡張 NVDEC デコーダーを有効にする';

  @override
  String get adminPlaybackPreferNativeDecoder => 'システム標準のハードウェアデコーダーを優先する';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 ビット HEVC デコード';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 ビット VP9 デコード';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10 ビットデコード';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12 ビットデコード';

  @override
  String get adminPlaybackHwEncodingSection => 'ハードウェアエンコード';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC エンコードを許可する';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 エンコードを許可する';

  @override
  String get adminPlaybackIntelLowPowerH264 => 'Intel 低消費電力 H.264 エンコーダーを有効にする';

  @override
  String get adminPlaybackIntelLowPowerHevc => 'Intel 低消費電力 HEVC エンコーダーを有効にする';

  @override
  String get adminPlaybackToneMapping => 'トーンマッピング';

  @override
  String get adminPlaybackEnableTonemapping => 'トーンマッピングを有効にする';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP トーンマッピングを有効にする';

  @override
  String get adminPlaybackEnableVtTonemapping => 'VideoToolbox トーンマッピングを有効にする';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'トーンマッピングのアルゴリズム';

  @override
  String get adminPlaybackTonemappingMode => 'トーンマッピングのモード';

  @override
  String get adminPlaybackTonemappingRange => 'トーンマッピングのレンジ';

  @override
  String get adminPlaybackTonemappingDesat => 'トーンマッピングの彩度低下';

  @override
  String get adminPlaybackTonemappingPeak => 'トーンマッピングのピーク';

  @override
  String get adminPlaybackTonemappingParam => 'トーンマッピングのパラメーター';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'VPP トーンマッピングの明るさ';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP トーンマッピングのコントラスト';

  @override
  String get adminPlaybackEncoderPreset => 'エンコーダープリセット';

  @override
  String get adminPlaybackH264Crf => 'H.264 エンコードの CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) エンコードの CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'インターレース解除の方式';

  @override
  String get adminPlaybackDeinterlaceDoubleRate => 'インターレース解除時にフレームレートを 2 倍にする';

  @override
  String get adminPlaybackAudioSection => 'オーディオ';

  @override
  String get adminPlaybackEnableAudioVbr => 'オーディオの VBR エンコードを有効にする';

  @override
  String get adminPlaybackDownmixBoost => 'オーディオダウンミックスのブースト';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ステレオダウンミックスのアルゴリズム';

  @override
  String get adminPlaybackMaxMuxingQueue => '多重化キューの最大サイズ';

  @override
  String get adminPlaybackAutoOption => '自動';

  @override
  String get adminPlaybackEncoding => 'エンコーディング';

  @override
  String get adminPlaybackEncodingThreads => 'エンコードスレッド';

  @override
  String get adminPlaybackFallbackFont => 'フォールバックフォントを有効にする';

  @override
  String get adminPlaybackFallbackFontPath => 'フォールバックフォントパス';

  @override
  String get adminPlaybackStreaming => 'ストリーミング';

  @override
  String get adminResumeVideo => 'ビデオ';

  @override
  String get adminResumeAudiobooks => 'オーディオブック';

  @override
  String get adminStreamingBitrateLimit => 'リモートクライアントのビットレート制限 (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => '空のままにするか、無制限にする場合は 0 のままにします';

  @override
  String get adminTrickplayHwAccel => 'ハードウェアアクセラレーションを有効にする';

  @override
  String get adminTrickplayHwEncoding => 'ハードウェアエンコーディングを有効にする';

  @override
  String get adminTrickplayKeyFrameOnly => 'キーフレームのみの抽出を有効にする';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => '高速だが精度は低い';

  @override
  String get adminTrickplayNonBlocking => 'ノンブロッキング';

  @override
  String get adminTrickplayBlocking => 'ブロッキング';

  @override
  String get adminTrickplayPriorityHigh => '高い';

  @override
  String get adminTrickplayPriorityAboveNormal => '正常以上';

  @override
  String get adminTrickplayPriorityNormal => '普通';

  @override
  String get adminTrickplayPriorityBelowNormal => '正常以下';

  @override
  String get adminTrickplayPriorityIdle => 'アイドル状態';

  @override
  String get adminTrickplayImageSettings => '画像設定';

  @override
  String get adminTrickplayInterval => '間隔 (ミリ秒)';

  @override
  String get adminTrickplayIntervalSubtitle => 'フレームをキャプチャする頻度';

  @override
  String get adminTrickplayWidthResolutionsHint => 'カンマ区切りのピクセル幅 (例: 320)';

  @override
  String get adminTrickplayQuality => '品質';

  @override
  String get adminTrickplayQScale => '品質スケール';

  @override
  String get adminTrickplayQScaleSubtitle => '値が低いほど品質が向上し、ファイルが大きくなります';

  @override
  String get adminTrickplayJpegQuality => 'JPEG画質';

  @override
  String get adminTrickplayProcessing => '処理';

  @override
  String get adminTasksEmpty => 'スケジュールされたタスクが見つかりません';

  @override
  String get adminTasksNoFilterMatch => '現在のフィルターに一致するタスクはありません';

  @override
  String get adminTaskCancelling => 'キャンセル中...';

  @override
  String get adminTaskRunning => '走っています...';

  @override
  String get adminTaskNeverRun => '決して走らないでください';

  @override
  String get adminTaskStop => '停止';

  @override
  String get adminRunningTasks => '実行中のタスク';

  @override
  String get adminTaskRun => '走る';

  @override
  String get adminTaskDetailLastExecution => '最後の実行';

  @override
  String get adminTaskDetailStarted => '開始しました';

  @override
  String get adminTaskDetailEnded => '終了しました';

  @override
  String get adminTaskDetailDuration => '間隔';

  @override
  String get adminTaskDetailErrorLabel => 'エラー：';

  @override
  String adminTaskTriggerDaily(String time) {
    return '毎日 $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return '毎週$day $time';
  }

  @override
  String get adminTaskTriggerStartup => 'アプリケーション起動時';

  @override
  String get adminTaskTriggerTypeDaily => '毎日';

  @override
  String get adminTaskTriggerTypeWeekly => '毎週';

  @override
  String get adminTaskTriggerTypeInterval => 'インターバル中';

  @override
  String get adminTaskTriggerIntervalLabel => '間隔';

  @override
  String get adminTaskTriggerEveryHour => '1時間ごと';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 時間',
      one: '1 時間',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => '時間';

  @override
  String get adminActivityJustNow => 'ちょうど今';

  @override
  String get adminActivityLastHour => '過去 1 時間';

  @override
  String get adminActivityToday => '今日';

  @override
  String get adminActivityYesterday => '昨日';

  @override
  String get adminActivityOlder => '古い';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days 日前';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours 時間前';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes 分前';
  }

  @override
  String get adminActivityNow => '今';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes 分';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours 時間';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days 日';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'シークプレビューのサムネイル用に Trickplay 画像の生成を設定します。';

  @override
  String get adminNetworkingPublicHttpsPort => 'パブリックHTTPSポート';

  @override
  String get adminNetworkingBaseUrl => 'ベース URL';

  @override
  String get adminNetworkingBaseUrlHint => '例: /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => '公開 HTTP ポート';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS を必須にする';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'リモートからのリクエストをすべて HTTPS にリダイレクトします。サーバーに有効な証明書がない場合は効果がありません。';

  @override
  String get adminNetworkingCertPassword => '証明書のパスワード';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 を有効にする';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 を有効にする';

  @override
  String get adminNetworkingLocalSubnets => 'LAN ネットワーク';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'リモートIPフィルター';

  @override
  String get adminPlaybackVaapiDevice => 'VA-APIデバイス';

  @override
  String get adminPlaybackAutomatic => '0 = 自動';

  @override
  String get adminPlaybackTranscodeTempPath => 'トランスコーディング一時パス';

  @override
  String get adminPlaybackSegmentDeletion => 'セグメントの削除を許可する';

  @override
  String get adminPlaybackSegmentKeep => 'セグメント保持 (秒)';

  @override
  String get adminPlaybackThrottleBuffering => 'スロットルバッファリング';

  @override
  String get adminPlaybackThrottleDelay => 'スロットリングの遅延 (秒)';

  @override
  String get adminPlaybackEnableSubtitleExtraction => '字幕のオンザフライ抽出を許可する';

  @override
  String get adminResumeMinPct => '最低履歴書の割合';

  @override
  String get adminResumeMinPctSubtitle =>
      '進行状況を保存するには、この割合を超えてコンテンツを再生する必要があります';

  @override
  String get adminResumeMaxPct => '最大再開パーセンテージ';

  @override
  String get adminResumeMaxPctSubtitle => 'この割合を過ぎると、コンテンツは完全に再生されたとみなされます';

  @override
  String get adminResumeMinDuration => '最小再開時間 (秒)';

  @override
  String get adminResumeMinDurationSubtitle => 'これより短いアイテムは再開できません';

  @override
  String get adminTrickplayScanBehavior => 'スキャン動作';

  @override
  String get adminTrickplayProcessPriority => 'プロセスの優先順位';

  @override
  String get adminTrickplayTileWidth => 'タイルの幅';

  @override
  String get adminTrickplayTileHeight => 'タイルの高さ';

  @override
  String get adminTrickplayProcessThreads => 'プロセススレッド';

  @override
  String get adminTrickplayWidthResolutions => '幅の解像度';

  @override
  String get adminMetadataDefault => 'デフォルト';

  @override
  String get adminMetadataContentTypeUpdated => 'コンテンツタイプが更新されました';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'コンテンツ種別を更新できませんでした: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => '低速応答しきい値 (ms)';

  @override
  String get adminGeneralEnableSlowResponse => '応答遅延の警告を有効にする';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect を有効にする';

  @override
  String get adminGeneralSectionServer => 'サーバー';

  @override
  String get adminGeneralSectionMetadata => 'メタデータ';

  @override
  String get adminGeneralSectionPaths => 'パス';

  @override
  String get adminGeneralSectionPerformance => 'パフォーマンス';

  @override
  String get adminGeneralCachePath => 'キャッシュパス';

  @override
  String get adminGeneralMetadataPath => 'メタデータのパス';

  @override
  String get adminGeneralServerName => 'サーバー名';

  @override
  String get adminGeneralDisplayLanguage => '優先する表示言語';

  @override
  String get adminSettingsLoadFailed => '設定の読み込みに失敗しました';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'マッピングを更新できませんでした: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return '制限時間: $duration';
  }

  @override
  String get folders => 'フォルダー';

  @override
  String get libraries => 'ライブラリ';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay が無効になりました';

  @override
  String get syncPlayDisabledMessage => '同期再生を使用するには、設定で SyncPlay を有効にします。';

  @override
  String get syncPlayServerUnsupportedTitle => 'サーバーがサポートされていません';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay には Jellyfin サーバーが必要です。現在のサーバーではサポートされていません。';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay グループ';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay グループ';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# 人が参加中',
      one: '# 人が参加中',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => '待機を無視する';

  @override
  String get syncPlayIgnoreWaitSubtitle => 'このデバイスのバッファリング中にグループを保持しないでください';

  @override
  String get syncPlayContinueLocallyNoWait => '遅いメンバーを待たずにローカルで続行';

  @override
  String get syncPlayRepeat => '繰り返す';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => '1つ';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'シャッフル';

  @override
  String get syncPlayShuffleModeSorted => 'ソート済み';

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
  String get syncPlaySyncCurrentQueue => '現在の再生キューを同期します';

  @override
  String get syncPlaySyncCurrentQueueSubtitle => 'グループキューをローカルで再生しているものに置き換えます';

  @override
  String get syncPlayLeaveGroup => 'グループを離れる';

  @override
  String get syncPlayGroupQueue => 'グループキュー';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'アイテム $index';
  }

  @override
  String get syncPlayPlayNow => '今すぐプレイ';

  @override
  String get syncPlayCreateNewGroup => '新しいグループを作成する';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'グループ名';

  @override
  String get syncPlayDefaultGroupName => '私の SyncPlay グループ';

  @override
  String get syncPlayCreateGroup => 'グループの作成';

  @override
  String get syncPlayAvailableGroups => '利用可能なグループ';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => '利用可能なグループがありません';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay グループに参加しますか?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay グループに参加すると、現在の再生キューが置き換えられる場合があります。続く？';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => '参加する';

  @override
  String get syncPlayStateIdle => 'アイドル状態';

  @override
  String get syncPlayStateWaiting => '待っている';

  @override
  String get syncPlayStatePaused => '一時停止中';

  @override
  String get syncPlayStatePlaying => '遊ぶ';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName が SyncPlay グループに参加しました';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName が SyncPlay グループから退出しました';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay アクセスが拒否されました';

  @override
  String get syncPlayAccessDeniedMessage =>
      'この SyncPlay グループ内の 1 つ以上の項目にアクセスできません。グループ所有者にライブラリの権限を確認するか、別のキューを選択するように依頼してください。';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName と再生を同期しています';
  }

  @override
  String get voiceSearchUnavailable => '音声検索は利用できません。';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Dolby Vision 直接再生に失敗しました';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'この Dolby Vision ストリームの直接再生を開始できませんでした。サーバートランスコードを使用して再試行しますか?';

  @override
  String get retryWithTranscode => 'トランスコードを使用して再試行します';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision サポートされていません';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'このデバイスは Dolby Vision コンテンツを直接デコードできません。 HDR10 フォールバックを使用するか、サーバーのトランスコーディングを要求します。';

  @override
  String get rememberMyChoice => '私の選択を覚えておいてください';

  @override
  String get playHdr10Fallback => 'HDR10 フォールバックを再生する';

  @override
  String get requestTranscode => 'トランスコードをリクエストする';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# 行を検出',
      one: '# 行を検出',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'すべて見る';

  @override
  String get noItems => 'アイテムがありません';

  @override
  String get switchUser => 'ユーザーの切り替え';

  @override
  String get remoteControl => 'リモコン';

  @override
  String get mediaBarLoading => 'メディアバーを読み込み中...';

  @override
  String get mediaBarError => 'メディアバーの読み込みに失敗しました';

  @override
  String get offlineServerUnavailable => 'インターネットに接続されていますが、現在のサーバーは利用できません。';

  @override
  String get offlineNoInternet => 'あなたはオフラインです。ダウンロードコンテンツのみご利用いただけます。';

  @override
  String get offlineFileNotAvailable => 'ファイルが利用できません';

  @override
  String get offlineSwitchServer => 'スイッチサーバー';

  @override
  String get offlineSavedMedia => '保存されたメディア';

  @override
  String get offlineBannerTitle => 'オフラインです';

  @override
  String get offlineBannerSubtitle => 'ダウンロード済みの項目を表示しています';

  @override
  String get serverUnreachableBannerTitle => 'サーバーに接続できません';

  @override
  String get serverUnreachableBannerSubtitle => '復旧するまでダウンロード済みの項目を再生します';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'リモート再生';

  @override
  String castControlFailed(String error) {
    return 'キャストの操作に失敗しました: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind のコントロール';
  }

  @override
  String get castDeviceVolume => 'デバイスボリューム';

  @override
  String get castVolumeUnavailable => '利用不可';

  @override
  String castStopKind(String kind) {
    return '$kind を停止';
  }

  @override
  String get audioLabel => 'オーディオ';

  @override
  String get subtitlesLabel => '字幕';

  @override
  String get pinConfirmTitle => 'PINの確認';

  @override
  String get pinSetTitle => '暗証番号を設定する';

  @override
  String get pinEnterTitle => 'PINを入力してください';

  @override
  String get pinReenterToConfirm => '確認のためPINを再入力してください';

  @override
  String pinEnterNDigit(int length) {
    return '$length 桁の PIN を入力してください';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return '$length 桁の PIN を入力してください';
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
  String get pinIncorrect => '間違ったPIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PIN が一致しません';

  @override
  String get pinForgot => 'PIN をお忘れですか?';

  @override
  String get pinClear => 'クリア';

  @override
  String get pinBackspace => 'バックスペース';

  @override
  String get quickConnectAuthorized => 'Quick Connect のリクエストが承認されました。';

  @override
  String get quickConnectInvalidOrExpired => 'Quick Connect のコードが無効か期限切れです。';

  @override
  String get quickConnectNotSupported => 'このサーバーでは Quick Connect がサポートされていません。';

  @override
  String get quickConnectAuthorizeFailed => 'Quick Connect のコードを承認できませんでした。';

  @override
  String get quickConnectDisabled => 'このサーバーでは Quick Connect が無効になっています。';

  @override
  String get quickConnectForbidden =>
      'お使いのアカウントではこの Quick Connect リクエストを承認できません。';

  @override
  String get quickConnectNotFound =>
      'Quick Connect のコードが見つかりませんでした。新しいコードをお試しください。';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect に失敗しました: $message';
  }

  @override
  String get quickConnectEnterCode => 'コードを入力してください';

  @override
  String get quickConnectAuthorize => '承認する';

  @override
  String remoteCommandFailed(String error) {
    return 'コマンドに失敗しました: $error';
  }

  @override
  String get remoteControlTitle => 'リモコン';

  @override
  String get remoteFailedToLoadSessions => 'セッションのロードに失敗しました';

  @override
  String get remoteNoSessions => '制御可能なセッションがありません';

  @override
  String get remoteStartPlayback => '別のデバイスで再生を開始する';

  @override
  String get unknownUser => '未知';

  @override
  String get unknownItem => '未知';

  @override
  String get remoteNothingPlaying => 'このセッションでは何も再生されていません';

  @override
  String get castingStarted => '選択したデバイスでキャストが開始されました';

  @override
  String castingFailed(String error) {
    return 'キャストを開始できませんでした: $error';
  }

  @override
  String get noRemoteDevices => '利用可能なリモート再生デバイスがありません。';

  @override
  String get noRemoteDevicesIos =>
      '利用可能なリモート再生デバイスがありません。\n\niOS では、AirPlay ターゲットがシミュレーターで使用できない場合があります。';

  @override
  String get trackActionPlayNext => '次にプレイ';

  @override
  String get trackActionViewDetails => '詳細を見る';

  @override
  String get trackActionAddToQueue => 'キューに追加';

  @override
  String get trackActionAddToPlaylist => 'プレイリストに追加';

  @override
  String get trackActionCancelDownload => 'ダウンロードのキャンセル';

  @override
  String get trackActionDeleteFromPlaylist => 'プレイリストから削除';

  @override
  String get trackActionMoveUp => '上に移動';

  @override
  String get trackActionMoveDown => '下に移動';

  @override
  String get trackActionRemoveFromFavorites => 'お気に入りから削除';

  @override
  String get trackActionAddToFavorites => 'お気に入りに追加';

  @override
  String get trackActionGoToAlbum => 'アルバムに移動';

  @override
  String get trackActionGoToArtist => 'アーティストに移動';

  @override
  String trackActionDownloading(String name) {
    return '$name をダウンロードしています...';
  }

  @override
  String get trackActionDeletedFile => 'ダウンロードしたファイルを削除しました';

  @override
  String get trackActionDeleteFileFailed => 'ダウンロードしたファイルを削除できませんでした';

  @override
  String get shuffleBy => 'シャッフルバイ';

  @override
  String get shuffleLibrary => 'ライブラリ';

  @override
  String get shuffleGenre => 'ジャンル';

  @override
  String get posterDisplayTitle => '画面';

  @override
  String get posterImageType => '画像の種類';

  @override
  String get imageTypePoster => 'ポスター';

  @override
  String get imageTypeThumbnail => 'サムネイル';

  @override
  String get imageTypeBanner => 'バナー';

  @override
  String get playlistAddFailed => 'プレイリストへの追加に失敗しました';

  @override
  String get playlistCreateFailed => 'プレイリストの作成に失敗しました';

  @override
  String get playlistNew => '新しいプレイリスト';

  @override
  String get playlistCreate => '作成する';

  @override
  String get playlistCreateNew => '新しいプレイリストを作成する';

  @override
  String get playlistNoneFound => 'プレイリストが見つかりません';

  @override
  String get addToPlaylist => 'プレイリストに追加';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => '歌詞がありません';

  @override
  String get upNext => '次へ';

  @override
  String get playNext => '次にプレイ';

  @override
  String get stillWatchingContent => '再生が一時停止されました。まだ見ていますか？';

  @override
  String get stillWatchingStop => '停止';

  @override
  String get stillWatchingContinue => '続く';

  @override
  String skipSegment(String segment) {
    return '$segmentをスキップ';
  }

  @override
  String get liveTv => 'ライブテレビ';

  @override
  String get continueWatchingAndNextUp => '視聴を続けて次へ';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'ダウンロード中 $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName をダウンロードしています';
  }

  @override
  String get nextEpisode => '次のエピソード';

  @override
  String get moreFromThisSeason => '今シーズンのその他の作品';

  @override
  String get playerTooltipPlaybackSpeed => '再生速度';

  @override
  String get playerTooltipCastControls => 'キャストコントロール';

  @override
  String get playerTooltipPlaybackQuality => 'ビットレート';

  @override
  String get playerTooltipEnterFullscreen => '全画面表示に入る';

  @override
  String get playerTooltipExitFullscreen => '全画面表示を終了する';

  @override
  String get playerTooltipFloatOnTop => '上に浮く';

  @override
  String get playerTooltipExitFloatOnTop => '上部のフロートを無効にする';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'ロックの風景';

  @override
  String get playerTooltipUnlockOrientation => '回転を許可する';

  @override
  String get playerTooltipPrevious => '前へ';

  @override
  String get playerTooltipSeekBack => 'シークバック';

  @override
  String get playerTooltipSeekForward => '前を向く';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => '監視済みとしてマークする';

  @override
  String get contextMenuMarkUnwatched => '未視聴としてマークする';

  @override
  String get contextMenuAddToFavorites => 'お気に入りに追加';

  @override
  String get contextMenuRemoveFromFavorites => 'お気に入りから削除';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'シリーズへ';

  @override
  String get contextMenuHideFromContinueWatching => '「視聴を続ける」から削除';

  @override
  String get contextMenuHideFromNextUp => '「次のエピソード」から削除';

  @override
  String get contextMenuAddToCollection => 'コレクションに追加';

  @override
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

  @override
  String get settingsAdministrationSubtitle => 'サーバー管理パネルにアクセスします';

  @override
  String get settingsDynamicContent => '動的コンテンツ';

  @override
  String get settingsDynamicContentSubtitle => 'メディアバーとビジュアルオーバーレイ';

  @override
  String get settingsAboutSubtitle => 'アプリのバージョン、法的情報、クレジット';

  @override
  String get settingsSortServersBy => 'サーバーの並べ替え基準';

  @override
  String get settingsLastUsed => '最後に使用したもの';

  @override
  String get settingsAlphabetical => 'アルファベット順';

  @override
  String get settingsAllowSelfSignedCerts => '自己署名証明書を許可する';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      '自己署名またはプライベート CA の TLS 証明書を使うサーバーを信頼します。ご自身が管理するサーバーでのみ有効にしてください。この設定はすべての接続で証明書の検証を無効にします。';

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
  String get settingsHomePage => 'ホームページ';

  @override
  String get settingsTwentyFourHourClock => '24時間時計';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      '時計が表示される場所では常に 24 時間形式を使用します';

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
  String get settingsShowShuffleButtonInNavigation => 'ナビゲーションバーにシャッフルボタンを表示する';

  @override
  String get settingsShowGenresButtonInNavigation => 'ナビゲーションバーにジャンルボタンを表示する';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'ナビゲーションバーにお気に入りボタンを表示する';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'ナビゲーション バーにライブラリ ボタンを表示する';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'ナビゲーションバーに Seerr ボタンを表示します';

  @override
  String get settingsAlwaysExpandNavbarLabels => '上部ナビゲーションバーに文字ラベルを常に表示します';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ライブラリごとにホームページの表示を切り替えます。変更を有効にするには、Moonfin を再起動します。';

  @override
  String get settingsMediaBarAndLocalPreviews => 'メディアバーとローカルプレビュー';

  @override
  String get settingsVisualOverlays => 'ビジュアルオーバーレイ';

  @override
  String get settingsSeasonalSurprise => '季節のサプライズ';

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
  String get emulatorCoreDownloading => 'ダウンロード中';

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
  String get settingsHigh => '高い';

  @override
  String get settingsLow => '低い';

  @override
  String get settingsCustomPath => 'カスタムパス';

  @override
  String get settingsEnterDownloadFolderPath => 'ダウンロードフォルダーのパスを入力してください';

  @override
  String get settingsConcurrentDownloads => '同時ダウンロード';

  @override
  String get settingsConcurrentDownloadsDescription => '一度にダウンロードするアイテムの最大数。';

  @override
  String get settingsAppInfo => 'アプリ情報';

  @override
  String get settingsReportAnIssue => '問題を報告する';

  @override
  String get settingsReportAnIssueSubtitle => 'GitHub で問題トラッカーを開きます';

  @override
  String get settingsJoinDiscord => 'Discord に参加する';

  @override
  String get settingsJoinDiscordSubtitle => 'コミュニティとチャットする';

  @override
  String get settingsJoinTheDiscord => 'Discord に参加する';

  @override
  String get settingsSupportMoonfin => 'Moonfin をサポート';

  @override
  String get settingsSupportMoonfinSubtitle => '開発者にコーヒーを 1 杯おごる';

  @override
  String get settingsLegal => '法律上の';

  @override
  String get settingsLicenses => 'ライセンス';

  @override
  String get settingsOpenSourceLicenseNotices => 'オープンソースライセンスに関する通知';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsPrivacyPolicySubtitle => 'Moonfin によるデータの処理方法';

  @override
  String get settingsCheckForUpdates => 'アップデートをチェックする';

  @override
  String get settingsCheckForUpdatesSubtitle => '最新の Moonfin リリースを確認してください';

  @override
  String get settingsBoth => '両方';

  @override
  String get settingsShuffleContentTypeFilter => 'シャッフル コンテンツ タイプ フィルター';

  @override
  String get settingsAudioPreferencesSubtitle => 'オーディオトラック、処理、およびパススルーオプション';

  @override
  String get settingsAutomationAndQueueSubtitle => '自動再生とシーケンス';

  @override
  String get settingsSyncplaySubtitle => 'グループセッションの同期ロジック';

  @override
  String get settingsSkipIntrosAndOutros => 'イントロとアウトロをスキップしますか?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'メディアセグメントのカウントダウン';

  @override
  String get settingsProgressBar => '進行状況バー';

  @override
  String get settingsTimer => 'タイマー';

  @override
  String get settingsNone => 'なし';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'ユーザーにプロンプ​​トを表示';

  @override
  String get settingsSkip => 'スキップ';

  @override
  String get settingsDoNothing => '何もしない';

  @override
  String get settingsMaxBitrateDescription =>
      'ストリーミングのビットレートに上限を設けます。このしきい値を超えるコンテンツは、適合するようにトランスコードされます。';

  @override
  String get settingsMaxResolutionDescription =>
      'プレーヤーが要求する最大解像度を制限します。高解像度のコンテンツはトランスコードされます。';

  @override
  String get settingsPlayerZoomDescription => '画面に合わせてビデオをどのように拡大縮小するか。';

  @override
  String get settingsPlaybackEngineAndroidTv => '再生エンジン (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV デバイスのデフォルトの再生エンジンを選択します。変更は次の再生セッションに適用されます。';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (推奨)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (レガシー)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision フォールバック';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision デコードを行わないデバイスでの Dolby Vision タイトルの動作。';

  @override
  String get settingsAskEachTime => '毎回尋ねる';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 フォールバックを優先する';

  @override
  String get settingsPreferServerTranscode => 'サーバートランスコードを優先する';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision プロファイル 7 ダイレクト プレイ';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision プロファイル 7 拡張層ストリームを直接再生するかどうかを制御します。';

  @override
  String get settingsAutoAftkrtEnabled => '自動';

  @override
  String get settingsEnabledOnThisDevice => '有効';

  @override
  String get settingsDisabledPreferTranscode => 'オフ';

  @override
  String get settingsResumeRewindDescription =>
      '(継続視聴またはメディア アイテム ページから) 再生を再開する場合、何秒巻き戻す必要がありますか?';

  @override
  String get settingsUnpauseRewindDescription =>
      '一時停止ボタンを押した後に再生を再開する場合、何秒戻しますか?';

  @override
  String get settingsSkipBackLengthDescription => '巻き戻しボタンを押した後に戻るまでの秒数。';

  @override
  String get settingsOneSecond => '1秒';

  @override
  String get settingsThreeSeconds => '3秒';

  @override
  String get settingsFortyFiveSeconds => '45秒';

  @override
  String get settingsSixtySeconds => '60秒';

  @override
  String get settingsSkipForwardLengthDescription => '早送りボタンを押してから何秒前にジャンプするか。';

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
  String get settingsBitstreamAc3ToExternalDecoder => 'ビットストリーム AC3 から外部デコーダへ';

  @override
  String get settingsCinemaMode => 'シネマモード';

  @override
  String get settingsCinemaModeSubtitle => '本編の前にトレーラー/プレロールを再生する';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      '拡張では、エピソードのアートワークと説明を含む完全なカードが表示されます。 Minimal は、コンパクトなカウントダウン オーバーレイを示します。無効にすると、プロンプトが完全に非表示になります。';

  @override
  String get settingsShort => '短い';

  @override
  String get settingsLong => '長さ';

  @override
  String get settingsVeryLong => 'とても長い';

  @override
  String get settingsVideoStartDelay => 'ビデオ開始遅延';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ライブTVダイレクト';

  @override
  String get settingsLiveTvDirectSubtitle => 'ライブ TV の直接再生を有効にする';

  @override
  String get settingsOpenGroups => 'オープングループ';

  @override
  String get settingsOpenGroupsSubtitle => 'SyncPlay グループを作成、参加、または管理する';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay 有効';

  @override
  String get settingsSyncplayEnabledSubtitle => 'グループ監視機能を有効にする';

  @override
  String get settingsSyncplayButton => 'SyncPlay ボタン';

  @override
  String get settingsSyncplayButtonSubtitle => 'ナビゲーション バーに SyncPlay ボタンを表示します';

  @override
  String get settingsSyncplayAdvancedCorrection => '高度な補正';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle => 'きめ細かい同期ロジックを有効にする';

  @override
  String get settingsSyncplaySyncCorrection => '同期補正';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle => '同期を保つために再生を自動的に調整します';

  @override
  String get settingsSyncplaySpeedToSync => '同期までの速度';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle => '再生速度調整を使用して同期する';

  @override
  String get settingsSyncplaySkipToSync => '同期にスキップ';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'シークを使用して同期する';

  @override
  String get settingsSyncplayMinimumSpeedDelay => '最小速度遅延';

  @override
  String get settingsSyncplayMaximumSpeedDelay => '最大速度遅延';

  @override
  String get settingsSyncplaySpeedDuration => '速度持続時間';

  @override
  String get settingsSyncplayMinimumSkipDelay => '最小スキップ遅延';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay 追加オフセット';

  @override
  String get onNow => '開催中';

  @override
  String get collections => 'コレクション';

  @override
  String get lastPlayed => '最後にプレイした時間';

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
    return '最近公開された$libraryName';
  }

  @override
  String get autoplayNextEpisode => '次のエピソードを自動再生';

  @override
  String get autoplayNextEpisodeSubtitle => '次のエピソードがある場合は自動的に再生します。';

  @override
  String get skipSilenceTitle => '無音部分をスキップ';

  @override
  String get skipSilenceSubtitle => 'ストリームが対応している場合、無音部分を自動的にスキップします。';

  @override
  String get allowExternalAudioEffectsTitle => '外部の音響エフェクトを許可';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'イコライザーやエフェクトのアプリ (Wavelet など) が Media3 の再生セッションに接続できるようにします。';

  @override
  String get disableTunnelingTitle => 'トンネリングを無効にする';

  @override
  String get disableTunnelingSubtitle =>
      'トンネリングを使わない再生を強制します。トンネリング時に音声と映像が途切れるデバイスで有効です。';

  @override
  String get enableTunnelingTitle => 'トンネリングを有効にする';

  @override
  String get enableTunnelingSubtitle =>
      '上級者向け。音声と映像を連携したハードウェア経路で処理します。一部のデバイスで音声や映像が途切れるため、既定ではオフです。';

  @override
  String get mapDolbyVisionP7Title => 'Dolby Vision プロファイル 7 を HEVC にマッピング';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision 非対応のデバイスで、プロファイル 7 のストリームを HDR10 互換の HEVC として再生します。';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => '字幕に埋め込まれたスタイルを使用';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      '字幕トラックに埋め込まれた色、フォント、表示位置を適用します。オフにすると、ご自身の字幕スタイル設定が使用されます。';

  @override
  String get subtitlesUseEmbeddedFontSizes => '字幕に埋め込まれた文字サイズを使用';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      '字幕トラックに埋め込まれた文字サイズの指定を適用します。オフにすると、スタイル設定の字幕サイズが使用されます。';

  @override
  String get showMediaDetailsOnLibraryPage => 'メディアの詳細を表示';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'ライブラリページの上部に、選択中のアイテムの詳細を表示します。';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => '詳細な小見出しを使用';

  @override
  String get useDetailedSubHeadingsDescription =>
      'ライブラリページで詳細な小見出しを表示するか、簡易表示にするかを選びます。';

  @override
  String get savedThemesDeleteDialogTitle => '保存したテーマを削除しますか?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '「$themeName」をこのデバイスのキャッシュから削除しますか?';
  }

  @override
  String get themeStore => 'テーマストア';

  @override
  String get themeStoreSubtitle => 'コミュニティのテーマを探して保存できます';

  @override
  String get themeStoreDescription => 'テーマを保存すると、他の保存済みテーマと同じように使用できます。';

  @override
  String get themeStoreEmpty => '現在利用できるテーマはありません。';

  @override
  String get themeStoreLoadFailed => 'テーマストアを読み込めませんでした。接続を確認してもう一度お試しください。';

  @override
  String get themeStoreSave => '保存';

  @override
  String get themeStoreSaveAndApply => '保存して適用';

  @override
  String get themeStoreSaved => '保存済み';

  @override
  String get themeStoreInvalidMessage => 'このテーマを読み込めませんでした。';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '「$themeName」を保存しました。';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '「$themeName」をこのデバイスから削除しました。';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '「$themeName」を削除できませんでした。';
  }

  @override
  String get savedThemesTitle => '保存したテーマ';

  @override
  String get savedThemesEmpty => 'このサーバーの保存済みテーマは見つかりませんでした。';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • 現在使用中';
  }

  @override
  String get savedThemesDeleteTooltip => '保存したテーマを削除';

  @override
  String get savedThemesManageSubtitle => 'このデバイスにダウンロードしたプラグインのテーマを管理します';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => '保つ';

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
  String get themeEditor => 'テーマエディター';

  @override
  String get themeEditorSubtitle => 'ブラウザーで Moonfin テーマエディターを開きます';

  @override
  String get homeScreen => 'ホーム画面';

  @override
  String get bottomBar => '下部バー';

  @override
  String get homeRowsStyleClassic => 'クラシック';

  @override
  String get homeRowsStyleModern => 'モダン';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'ホーム行';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'クラシックは行ごとの画像タイプと情報オーバーレイを維持します。モダンは縦長から横長へ変化する行を使用します。';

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
  String get homeRowOptions => 'オプション';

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
  String get displayFavoritesRows => 'お気に入りの行を表示';

  @override
  String get displayFavoritesRowsSubtitle =>
      'お気に入りの映画やシリーズなどの行をホームセクションに表示します。';

  @override
  String get favoritesRowSorting => 'お気に入りの行の並び順';

  @override
  String get favoritesRowSortingDescription => 'お気に入りの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'コレクションの行を表示';

  @override
  String get displayCollectionsRowsSubtitle => 'コレクションの行をホームセクションに表示します。';

  @override
  String get collectionsRowSorting => 'コレクションの行の並び順';

  @override
  String get collectionsRowSortingDescription =>
      'コレクションの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'ジャンルの行を表示';

  @override
  String get displayGenresRowsSubtitle => 'ジャンルの行をホームセクションに表示します。';

  @override
  String get genresRowSorting => 'ジャンルの行の並び順';

  @override
  String get genresRowSortingDescription => 'ジャンルの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'ジャンルの行のアイテム';

  @override
  String get genresRowItemsDescription => 'ジャンルの行に映画、シリーズ、またはその両方を表示します。';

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
  String get sinceYouWatchedSourceOnline => 'TMDb 類似度';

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
  String get selectAllStudios => 'すべて選択';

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
  String get filtersHeader => 'フィルター';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'プレイリストの行を表示';

  @override
  String get displayPlaylistsRowsSubtitle => 'プレイリストの行をホームセクションに表示します。';

  @override
  String get playlistsRowSorting => 'プレイリストの行の並び順';

  @override
  String get playlistsRowSortingDescription => 'プレイリストの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'オーディオの行を表示';

  @override
  String get displayAudioRowsSubtitle => 'オーディオの行をホームセクションに表示します。';

  @override
  String get audioRowsSorting => 'オーディオの行の並び順';

  @override
  String get audioRowsSortingDescription => 'オーディオの行を追加日、公開日、名前順などで並べ替えます。';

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
  String get externalRowSortName => '名前';

  @override
  String get externalRowSortReleaseDate => '発売日';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'シャッフル';

  @override
  String get audioPlaylists => 'オーディオのプレイリスト';

  @override
  String get appearance => '外観';

  @override
  String get layout => 'レイアウト';

  @override
  String get theme => 'テーマ';

  @override
  String get keyboard => 'キーボード';

  @override
  String get navButtons => 'ボタン';

  @override
  String get rendering => 'レンダリング';

  @override
  String get mpvConfiguration => 'MPV の設定';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => '外部プレイヤーアプリ';

  @override
  String get externalPlayerAppDescription => '外部プレイヤーを設定すると、長押しで再生する項目が有効になります';

  @override
  String get externalPlayerAskEachTimeSubtitle => '再生開始時にアプリの選択画面を表示します。';

  @override
  String get loadingInstalledPlayers => 'インストール済みのプレイヤーを読み込んでいます...';

  @override
  String get connection => '接続';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'パススルー';

  @override
  String get supportedOnThisDevice => 'このデバイスで対応しています';

  @override
  String get notSupportedOnThisDevice => 'このデバイスでは対応していません';

  @override
  String get mediaPlayerBehavior => 'メディアプレイヤーの動作';

  @override
  String get playbackEnhancements => '再生の拡張機能';

  @override
  String get alwaysOn => '常にオンです。';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      '「エンディングをスキップ」を「次のエピソード」表示に置き換える';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      '「エンディングをスキップ」ボタンの代わりに「次のエピソード」のオーバーレイを表示します。';

  @override
  String get playerRouting => 'プレイヤーの振り分け';

  @override
  String get preferSoftwareDecoders => 'ソフトウェアデコーダーを優先';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'ハードウェアデコーダーより先に FFmpeg (オーディオ) と libgav1 (AV1) を使用します。HDMI のオーディオパススルーが機能しない場合はオフにしてください。';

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
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle => 'Android TV で、選択した外部アプリを使って動画を再生します。';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => '自動キュー追加';

  @override
  String get preferSdhSubtitles => 'SDH 字幕を優先';

  @override
  String get preferSdhSubtitlesSubtitle => '自動選択時に SDH / CC の字幕トラックを優先します。';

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
  String get webDiagnostics => 'Web 診断';

  @override
  String get webDiagnosticsTitle => 'Moonfin Web 診断';

  @override
  String get webDiagnosticsIntro =>
      'このページでは、ブラウザーの接続に関する問題 (CORS、混在コンテンツ、検出設定) を診断できます。';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      '混在コンテンツによるエラーを検出しました';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS / プリフライトのエラーを検出しました';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin は、HTTPS のページから HTTP のサーバー URL を呼び出そうとしているのを検出しました。ブラウザーはこのリクエストをサーバーに届く前にブロックします。';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin はブラウザーレベルのリクエスト失敗を検出しました。多くの場合、メディアサーバー側で CORS やプリフライトのヘッダーが不足していることが原因です。';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return '対象 URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return '詳細: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => '現在の実行環境';

  @override
  String get webDiagnosticsOrigin => 'オリジン';

  @override
  String get webDiagnosticsScheme => 'スキーム';

  @override
  String get webDiagnosticsPluginMode => 'プラグインモード';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC スキャン';

  @override
  String get webDiagnosticsForcedServerUrl => '強制サーバー URL';

  @override
  String get webDiagnosticsDefaultServerUrl => '既定のサーバー URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => '検出プロキシの URL';

  @override
  String get notConfigured => '未設定';

  @override
  String get webDiagnosticsMixedContent => '混在コンテンツ';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'このページは HTTPS で読み込まれていますが、設定された URL に HTTP のものが含まれています。ブラウザーは HTTPS のページから HTTP の API を呼び出すことをブロックします。';

  @override
  String get webDiagnosticsMixedContentFix =>
      '対処法: メディアサーバーまたはプロキシのエンドポイントを HTTPS で公開するか、信頼できるローカルネットワークでのみ Moonfin を HTTP で読み込んでください。';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      '現在の実行時設定からは、明らかな混在コンテンツの構成は検出されませんでした。';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS チェックリスト';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin でブラウザーのオリジンを許可する。';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers に Authorization、X-Emby-Authorization、X-Emby-Token を含める。';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ストリーミングとシークのために Content-Range と Accept-Ranges を公開する。';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS のプリフライトリクエストに 204 を返す。';

  @override
  String get webDiagnosticsHeaderSnippetTitle => 'ヘッダーの記述例 (nginx 形式)';

  @override
  String get note => '注意';

  @override
  String get webDiagnosticsNonWebNote =>
      'この診断ページは Web 版向けです。他のプラットフォームで表示されている場合、これらのチェックは当てはまらないことがあります。';

  @override
  String get backToServerSelect => 'サーバー選択に戻る';

  @override
  String get signOutAllUsers => 'すべてのユーザーをサインアウト';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'マイクの使用が完全に拒否されています。システム設定で許可してください。';

  @override
  String get voiceSearchPermissionRequired => '音声検索にはマイクの使用許可が必要です。';

  @override
  String get voiceSearchNoMatch => '聞き取れませんでした。もう一度お試しください。';

  @override
  String get voiceSearchNoSpeechDetected => '音声を検出できませんでした。';

  @override
  String get voiceSearchMicrophoneError => 'マイクのエラーです。';

  @override
  String get voiceSearchNeedsInternet => '音声検索にはインターネット接続が必要です。';

  @override
  String get voiceSearchServiceBusy => '音声サービスが混雑しています。もう一度お試しください。';

  @override
  String get microphonePermissionPermanentlyDenied => 'マイクの使用が完全に拒否されています。';

  @override
  String get microphonePermissionDenied => 'マイクの使用が拒否されています。';

  @override
  String get speechRecognitionUnavailable => 'このデバイスでは音声認識を利用できません。';

  @override
  String get openIosRoutePicker => 'iOS の出力先選択を開く';

  @override
  String get airPlayRoutePickerUnavailable =>
      'このデバイスでは AirPlay の出力先選択を利用できません。';

  @override
  String get videos => '動画';

  @override
  String get programs => '番組';

  @override
  String get songs => '曲';

  @override
  String get photoAlbums => 'フォトアルバム';

  @override
  String get photos => '写真';

  @override
  String get people => '人物';

  @override
  String get recentlyReleasedEpisodes => '最近公開されたエピソード';

  @override
  String get watchAgain => 'もう一度見る';

  @override
  String get guestAppearances => 'ゲスト出演';

  @override
  String get appearancesSeerr => '出演 (Seerr)';

  @override
  String get crewContributionsSeerr => 'スタッフとしての参加 (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'グループで視聴';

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
  String get watchPartyType => 'タイプ';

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
  String get disk => 'ディスク';

  @override
  String get openInBrowser => 'ブラウザーで開く';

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
    return '他 $count 件';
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
  String get achievementsDailyQuests => '毎日';

  @override
  String get achievementsWeeklyQuests => '毎週';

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
  String get achievementsAppearance => '外観';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'タイトル';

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
  String get achievementsStatsWatched => '視聴済み';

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
  String get achievementsStatUsers => 'ユーザー';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => '活動';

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
  String get friendsDecline => '衰退';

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
  String get chatGroupName => 'グループ名';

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
  String get chatAdmin => '管理者';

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
  String get chatLeave => 'グループを離れる';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'グループの作成';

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
  String get embeddedBrowserNotAvailable => 'このプラットフォームでは組み込みブラウザーを利用できません。';

  @override
  String get adminRestartServerConfirmation => 'サーバーを再起動してもよろしいですか?';

  @override
  String get adminShutdownServerConfirmation =>
      'サーバーをシャットダウンしてもよろしいですか? 再起動は手動で行う必要があります。';

  @override
  String get internal => '内部';

  @override
  String get idle => '待機中';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ユーザーが見つかりません';

  @override
  String get adminNoUsersMatchSearch => '検索条件に一致するユーザーはありません';

  @override
  String get adminNoDevicesFound => 'デバイスが見つかりません';

  @override
  String get adminNoDevicesMatchCurrentFilters => '現在のフィルターに一致するデバイスはありません';

  @override
  String get remoteAccess => 'リモートアクセス';

  @override
  String get localOnly => 'ローカルのみ';

  @override
  String get adminMediaAnalyticsLoadFailed => 'メディア統計の読み込みに失敗しました';

  @override
  String get analyticsCombinedAcrossLibraries => 'すべてのメディアライブラリを合計した統計です。';

  @override
  String get analyticsTopArtists => '人気のアーティスト';

  @override
  String get analyticsTopAuthors => '人気の著者';

  @override
  String get analyticsTopContributors => '主な貢献者';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ライブラリ',
      one: '1 ライブラリ',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals => 'この選択に対する索引済みメディアの集計はまだありません。';

  @override
  String get analyticsLibraryDetails => 'ライブラリの詳細';

  @override
  String get analyticsLibraryBreakdown => 'ライブラリの内訳';

  @override
  String get analyticsNoLibrariesAvailable => '利用できるライブラリがありません。';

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
  String get adminServerAdministrationTitle => 'サーバー管理';

  @override
  String get adminServerPathData => 'データ';

  @override
  String get adminServerPathImageCache => '画像キャッシュ';

  @override
  String get adminServerPathCache => 'キャッシュ';

  @override
  String get adminServerPathLogs => 'ログ';

  @override
  String get adminServerPathMetadata => 'メタデータ';

  @override
  String get adminServerPathTranscode => 'トランスコード';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'このサーバーからサーバーパスが返されませんでした。';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% 使用中';
  }

  @override
  String get userActivity => 'ユーザーのアクティビティ';

  @override
  String get systemEvents => 'システムイベント';

  @override
  String get needsAttention => '要確認';

  @override
  String get homeVideos => 'ホームビデオ';

  @override
  String get mixedContent => '混合コンテンツ';

  @override
  String get homeVideosAndPhotos => 'ホームビデオと写真';

  @override
  String get mixedMoviesAndShows => '映画と番組の混合';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => '録画が見つかりません';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension アーカイブ内に画像ページが見つかりませんでした。';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return '組み込みレンダラーでエラーが発生しました ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB レンダラーでエラーが発生しました ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'リーダー用のローカルファイルが見つかりません: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri から書籍データを開く際に HTTP $status が返されました';
  }

  @override
  String get noReadableBookEndpointAvailable => '読み込み可能な書籍のエンドポイントがありません';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return '対応していないコミックアーカイブ形式です: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'このプラットフォームでは CBR 展開プラグインを利用できません。';

  @override
  String get failedToExtractCbrArchive => '.cbr アーカイブを展開できませんでした。';

  @override
  String get cb7ExtractionUnavailable => 'このプラットフォームでは CB7 の展開を利用できません。';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'このプラットフォームでは CB7 展開プラグインを利用できません。';

  @override
  String get autoHdrSwitching => 'HDR の自動切り替え';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR 動画の再生時に自動的に HDR を有効にし、終了時に表示モードを元に戻します。';

  @override
  String get whenFullscreen => '全画面表示のとき';

  @override
  String get changeArtwork => 'アートワークを変更';

  @override
  String get missing => 'なし';

  @override
  String get clearAllArtworkButton => 'すべてのアートワークを消去しますか?';

  @override
  String get clearAllArtworkWarning => 'ダウンロード済みのアートワークをすべて消去してもよろしいですか?';

  @override
  String get confirmClear => '消去の確認';

  @override
  String confirmClearMessage(String itemType) {
    return 'この$itemTypeを消去してもよろしいですか?';
  }

  @override
  String get uploadButton => 'アップロードしますか?';

  @override
  String get resolutionLabel => '解像度: ';

  @override
  String get onlyShowInterfaceLanguage => '表示言語のアートワークのみを表示';

  @override
  String get confirmClearAll => 'すべて消去の確認';

  @override
  String get imageUploadSuccess => '画像をアップロードしました!';

  @override
  String imageUploadFailed(String error) {
    return '画像をアップロードできませんでした: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return '画像を設定できませんでした: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return '画像を削除できませんでした: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'すべてのアートワークを消去できませんでした: $error';
  }

  @override
  String get yes => 'はい';

  @override
  String get posterCategory => 'ポスター';

  @override
  String get backdropsCategory => '背景画像';

  @override
  String get bannerCategory => 'バナー';

  @override
  String get logoCategory => 'ロゴ';

  @override
  String get thumbnailCategory => 'サムネイル';

  @override
  String get artCategory => 'アート';

  @override
  String get discArtCategory => 'ディスクアート';

  @override
  String get screenshotCategory => 'スクリーンショット';

  @override
  String get boxCoverCategory => 'ボックスカバー';

  @override
  String get boxRearCoverCategory => 'ボックス裏面カバー';

  @override
  String get menuArtCategory => 'メニューアート';

  @override
  String get confirmItemPoster => 'ポスター';

  @override
  String get confirmItemBackdrop => '背景画像';

  @override
  String get confirmItemBanner => 'バナー';

  @override
  String get confirmItemLogo => 'ロゴ';

  @override
  String get confirmItemThumbnail => 'サムネイル';

  @override
  String get confirmItemArt => 'アート';

  @override
  String get confirmItemDiscArt => 'ディスクアート';

  @override
  String get confirmItemScreenshot => 'スクリーンショット';

  @override
  String get confirmItemBoxCover => 'ボックスカバー';

  @override
  String get confirmItemBoxRearCover => 'ボックス裏面カバー';

  @override
  String get confirmItemMenuArt => 'メニューアート';

  @override
  String get resolutionAll => 'すべて';

  @override
  String get resolutionHigh => '高 (1080p 以上)';

  @override
  String get resolutionMedium => '中 (720p)';

  @override
  String get resolutionLow => '低 (720p 未満)';

  @override
  String get sources => '提供元';

  @override
  String get audiobookChapters => 'チャプター';

  @override
  String get audiobookBookmarks => 'ブックマーク';

  @override
  String get audiobookNotes => 'メモ';

  @override
  String get audiobookQueue => 'キュー';

  @override
  String get audiobookTimeline => 'タイムライン';

  @override
  String get audiobookTimelineEmpty => 'タイムラインは空です';

  @override
  String get audiobookFocusedTimeline => '注目のタイムライン';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'ブックマークを書き出す';

  @override
  String get audiobookExportNotes => 'メモを書き出す';

  @override
  String get audiobookExportAll => 'すべて書き出す';

  @override
  String audiobookExportSuccess(String path) {
    return '$path に書き出しました';
  }

  @override
  String audiobookExportFailed(String error) {
    return '書き出しに失敗しました: $error';
  }

  @override
  String get audiobookLyrics => '歌詞';

  @override
  String get audiobookAddBookmark => 'ブックマークを追加';

  @override
  String get audiobookAddNote => 'メモを追加';

  @override
  String get audiobookEditNote => 'メモを編集';

  @override
  String get audiobookNoteHint => 'この場面のメモを書く';

  @override
  String get audiobookSleepTimer => 'スリープタイマー';

  @override
  String get audiobookSleepOff => 'オフ';

  @override
  String get audiobookSleepEndOfChapter => 'チャプターの終わり';

  @override
  String get audiobookSleepCustom => 'カスタム';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '残り $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分',
      one: '1 分',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => '再生速度';

  @override
  String get audiobookRemainingTime => '残り';

  @override
  String get audiobookElapsedTime => '経過';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds 秒戻る';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds 秒進む';
  }

  @override
  String get audiobookPreviousChapter => '前のチャプター';

  @override
  String get audiobookNextChapter => '次のチャプター';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'チャプター $current / $total';
  }

  @override
  String get audiobookNoChapters => 'チャプターはありません';

  @override
  String get audiobookNoBookmarks => 'まだブックマークはありません';

  @override
  String get audiobookNoNotes => 'まだメモはありません';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position にブックマークを追加しました';
  }

  @override
  String get audiobookSpeedReset => '1.0x に戻す';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => '保存';

  @override
  String get audiobookCancel => 'キャンセル';

  @override
  String get audiobookDelete => '削除';

  @override
  String get subtitlePreferencesDescription => '字幕モード、既定の言語、外観、描画方法を変更します。';

  @override
  String get subtitleRendering => '字幕の描画';

  @override
  String get displayOptions => '表示オプション';

  @override
  String get releaseDateAscending => '公開日 (古い順)';

  @override
  String get releaseDateDescending => '公開日 (新しい順)';

  @override
  String get groupContributions => '参加作品のグループ化';

  @override
  String get groupMultipleRoles => '複数の役割をまとめる';

  @override
  String get libraryWriteAccessWarningTitle => 'ライブラリの書き込み権限に関する警告';

  @override
  String get libraryWriteAccessHowToFix => '対処方法:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. サーバー上のメディアライブラリフォルダーに対して、Jellyfin のサービスユーザー (jellyfin や Docker の PUID/PGID など) に書き込み権限を付与してください。\n\n2. または、Jellyfin のダッシュボード -> ライブラリ でこのライブラリを編集し、「アートワークをメディアフォルダーに保存する」を無効にして、アートワークを Jellyfin の内部データベースに保存してください。';

  @override
  String get dismiss => '閉じる';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '「$libraryName」ライブラリは、アートワークをメディアフォルダーに直接保存する設定になっています (「アートワークをメディアフォルダーに保存する」が有効です)。しかし Jellyfin が書き込みを確認したところ、次のディレクトリにファイルを書き込む権限がありませんでした:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin がアートワークを更新できなかったようです。このライブラリは、アートワークをメディアフォルダーに直接保存する設定になっています (「アートワークをメディアフォルダーに保存する」が有効です)。このエラーは通常、Jellyfin サーバーのプロセスにメディアディレクトリへの書き込み権限がない場合に発生します。';

  @override
  String get replay => 'もう一度再生';

  @override
  String get fileInformation => 'ファイル情報';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'サイズ: $size  •  形式: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'すべてのオーディオトラック ($count) を表示';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'すべての字幕トラック ($count) を表示';
  }

  @override
  String get checkingDirectPlay => 'ダイレクト再生に対応しているか確認しています...';

  @override
  String get directPlayCapabilityLabel => 'ダイレクト再生の可否: ';

  @override
  String get forced => '強制';

  @override
  String get transcodeContainerNotSupported => 'コンテナー形式にプレイヤーが対応していません。';

  @override
  String get transcodeVideoCodecNotSupported => '映像コーデックに対応していません。';

  @override
  String get transcodeAudioCodecNotSupported => 'オーディオコーデックに対応していません。';

  @override
  String get transcodeSubtitleCodecNotSupported => '字幕形式に対応していません (焼き付けが必要です)。';

  @override
  String get transcodeAudioProfileNotSupported => 'オーディオのプロファイルに対応していません。';

  @override
  String get transcodeVideoProfileNotSupported => '映像のプロファイルに対応していません。';

  @override
  String get transcodeVideoLevelNotSupported => '映像のレベルに対応していません。';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'このデバイスは、この映像の解像度に対応していません。';

  @override
  String get transcodeVideoBitDepthNotSupported => '映像のビット深度に対応していません。';

  @override
  String get transcodeVideoFramerateNotSupported => '映像のフレームレートに対応していません。';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ファイルのビットレートがプレイヤーのストリーミング上限を超えています。';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      '映像のビットレートがストリーミングの上限を超えています。';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'オーディオのビットレートがストリーミングの上限を超えています。';

  @override
  String get transcodeAudioChannelsNotSupported => 'このオーディオのチャンネル数に対応していません。';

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
  String get sortAlphabetical => '名前順';

  @override
  String get sortReleaseAscending => '公開順 (古い順)';

  @override
  String get sortReleaseDescending => '公開順 (新しい順)';

  @override
  String get sortCustomDragDrop => 'カスタム (ドラッグ＆ドロップ)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'プレイリストの並べ替え';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => '並び順をリセット';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode をもう一度見る';
  }

  @override
  String get rewatchPlaylist => 'プレイリストをもう一度見る';

  @override
  String get noSubtitlesFound => '字幕が見つかりません。';

  @override
  String get adminControls => '管理者向け操作';

  @override
  String get impellerRendering => 'レンダリングエンジン (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller は Flutter の新しい GPU レンダラーで、アニメーションが滑らかになり、カクつきが減ります。一部の TV ボックスや古い GPU では表示の乱れや映像が黒くなることがあり、その場合はオフにしてください。自動はお使いのデバイスに最適な設定を選びます。適用するには Moonfin を再起動してください。';

  @override
  String get impellerAuto => '自動';

  @override
  String get impellerOn => 'オン';

  @override
  String get impellerOff => 'オフ';

  @override
  String get impellerRestartTitle => '再起動が必要です';

  @override
  String get impellerRestartMessage =>
      'レンダリングエンジンを変更するには Moonfin の再起動が必要です。アプリをいったん終了し、開き直すと適用されます。';

  @override
  String get impellerCloseNow => '今すぐアプリを終了';

  @override
  String get adminRefreshLibrary => 'ライブラリを更新';

  @override
  String get adminRefreshAllLibraries => 'すべてのライブラリを更新';

  @override
  String get adminRepoSortDateOldest => '追加日 (古い順)';

  @override
  String get adminRepoSortDateNewest => '追加日 (新しい順)';

  @override
  String get adminRepoSortNameAsc => '名前順 (A → Z)';

  @override
  String get adminRepoSortNameDesc => '名前順 (Z → A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'サーバー統計を読み込んでいます... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'ソースに合わせる';

  @override
  String get imdbTop250Movies => 'IMDb 映画トップ 250';

  @override
  String get imdbTop250TvShows => 'IMDb TV 番組トップ 250';

  @override
  String get imdbMostPopularMovies => 'IMDb 人気の映画';

  @override
  String get imdbMostPopularTvShows => 'IMDb 人気の TV 番組';

  @override
  String get imdbLowestRatedMovies => 'IMDb 低評価の映画';

  @override
  String get imdbTopEnglishMovies => 'IMDb 高評価の英語映画';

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
  String get playlistTypeVideo => 'ビデオ';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'オーディオブック';

  @override
  String get playlistTypeBook => '書籍';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'オーディオのプレイリスト';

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
  String get filterTrailers => '予告編';

  @override
  String get filterExtras => '特典';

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
  String get seerrOriginalLanguage => '元の言語';

  @override
  String get seerrRuntime => 'ランタイム';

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
  String get setupStyleClassic => 'クラシック';

  @override
  String get setupStyleModern => 'モダン';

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
  String get setupStylePremiere => 'プレミア公開';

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
  String get autoDownloadKeepAll => '全て';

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
  String get autoDownloadDeleteNever => '一度もない';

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
  String get downloadNotificationRunning => 'ダウンロード中';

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
  String get animationSpeedMedium => '中くらい';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'オフ';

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
  String get bottomNavbarTabsAutomatic => '自動';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => '利用可能';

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
  String get integrations => '統合';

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
  String get settingsAdvancedSection => '詳細設定';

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
  String get playlistSortReleaseDate => '発売日';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'ランタイム';

  @override
  String get playlistSortLastPlayed => '最後にプレイした時間';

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
  String get librarySortAlbum => 'アルバム';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'ジャンル';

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
  String get detailsBackdropFit => 'フィット';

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
  String get recordPromptNow => '今';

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
  String get siloApproveSignInApprove => '承認する';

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
  String get calendarSettingsView => 'ビュー';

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
  String get calendarSettingsSpecials => 'スペシャル';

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
  String get calendarSettingsColorByType => 'タイプ';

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
  String get calendarSettingsActions => 'アクション';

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
  String get afterHoursPlay => '再生';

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
  String get afterHoursStart => '開始';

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
  String get afterHoursCastStatic => '固定';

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
  String get topNavbarStyleClassic => 'クラシック';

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
  String get sidebarStyleClassic => 'クラシック';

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
  String get sharedKeep => '保つ';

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
  String get originalTitleModeOff => 'オフ';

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
  String get readerThemeOriginal => 'オリジナル';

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
  String get readerFontMono => 'モノラル';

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
  String get readerFontBook => '書籍';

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
