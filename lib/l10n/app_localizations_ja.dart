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
  String get animeMarkerFiller => 'フィラー';

  @override
  String get animeMarkerMixed => '混合';

  @override
  String get animeMarkerAnimeCanon => 'アニメ正史';

  @override
  String get animeMarkerMangaCanon => '原作準拠';

  @override
  String get animeMarkerSubbed => '字幕版';

  @override
  String get animeMarkerDubbed => '吹替版';

  @override
  String get animeMarkerSubbedAndDubbed => '字幕版/吹替版';

  @override
  String get animeMarkerSubbedShort => '字幕';

  @override
  String get animeMarkerDubbedShort => '吹替';

  @override
  String get animeMarkerSubbedAndDubbedShort => '字幕/吹替';

  @override
  String get animeMarkerPending => '保留中';

  @override
  String get animeMarkerRecap => '総集編';

  @override
  String get interfaceLanguage => '表示言語';

  @override
  String get systemLanguageDefault => 'システムのデフォルト';

  @override
  String get signIn => 'サインイン';

  @override
  String get signingIn => 'サインイン中...';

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
  String get quickConnectScanHint => 'または、サーバーにサインイン済みのスマートフォンでスキャンしてください';

  @override
  String get quickConnectTapOrScanHint => 'タップしてブラウザで承認するか、別のデバイスでスキャンしてください';

  @override
  String get timesUpTitle => '利用時間外';

  @override
  String get timesUpMessage => 'このアカウントは現在利用できません。';

  @override
  String timesUpMessageNamed(String name) {
    return '$name のアカウントは現在利用できません。';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'あと$minutes分で再開',
      one: 'あと1分で再開',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return '本日 $time から再び利用できます。';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return '明日 $time から再び利用できます。';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return '$day $time から再び利用できます。';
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
      '現在このアカウントでサインインできません。アクセス許可時間外、ロック中、または無効化されている可能性があります。しばらくしてからもう一度お試しいただくか、管理者にお問い合わせください。';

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
  String get signedInOnThisDevice => 'このデバイスでサインイン済み';

  @override
  String get pinRequired => 'PIN 必須';

  @override
  String get passwordRequired => 'パスワード必須';

  @override
  String continueAsUser(String name) {
    return '$name として続ける';
  }

  @override
  String switchToUser(String name) {
    return '$name に切り替え';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server に $user としてサインインしています';
  }

  @override
  String get accountActive => 'アクティブ';

  @override
  String get profilePictureChange => '画像を変更';

  @override
  String get profilePictureRemove => '画像を削除';

  @override
  String get profilePictureEditHint => 'プロフィール画像を変更';

  @override
  String profilePictureUnsupported(String server) {
    return 'この画像は $server のプロフィール画像として使用できません';
  }

  @override
  String get profilePictureFailed => 'プロフィール画像を更新できませんでした';

  @override
  String get avatarPickerTitle => 'アバターを選択';

  @override
  String get avatarPickerSubtitle => 'この画像がこのサーバーでのプロフィール画像になります。';

  @override
  String get avatarPickerPeople => '人々';

  @override
  String get avatarPickerAnimals => '動物';

  @override
  String get avatarPickerUse => 'このアバターを使用';

  @override
  String get avatarPickerUpdated => 'プロフィール画像を更新しました';

  @override
  String get avatarPickerUploadPhoto => '写真をアップロード';

  @override
  String get avatarPickerNow => '今';

  @override
  String get avatarPickerNew => '変更後';

  @override
  String get avatarPickerYourPicture => '現在の画像';

  @override
  String get avatarPickerKeepCurrent => '現在の画像を維持';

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
    return '$themeName のレイアウトがオンの間、音楽、ブック、プレイリストに使用されます';
  }

  @override
  String get detailScreenStyleMoonfin => 'クラシック';

  @override
  String get detailScreenStyleModern => 'モダン';

  @override
  String get detailScreenStyleSpotlight => 'スポットライト';

  @override
  String get spotlightMoreActions => 'その他の操作';

  @override
  String get spotlightCastCrewStudios => 'キャスト・スタッフ・スタジオ';

  @override
  String get spotlightChaptersExtras => 'チャプター・特典映像';

  @override
  String get spotlightFileDetails => 'ファイル詳細';

  @override
  String get spotlightSimilarRecommendations => '類似作品とおすすめ';

  @override
  String get spotlightSeasonsEpisodes => 'シーズンとエピソード';

  @override
  String get spotlightMoreEpisodes => 'その他のエピソード';

  @override
  String get spotlightFilmography => 'フィルモグラフィ';

  @override
  String get spotlightCollectionsCard => 'コレクション';

  @override
  String get spotlightPlaylistOrder => 'プレイリスト順';

  @override
  String get spotlightMoviesAndShows => '映画・シリーズ';

  @override
  String get spotlightSimilarSeerr => '関連作品 (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'おすすめ (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人',
      one: '1人',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '情報$count件',
      one: '情報1件',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'タグ$count件',
      one: 'タグ1件',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スタジオ$count社',
      one: 'スタジオ1社',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countチャプター',
      one: '1チャプター',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '特典$count件',
      one: '特典1件',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countシーズン',
      one: '1シーズン',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count話',
      one: '1話',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '映画$count本',
      one: '映画1本',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'シリーズ$count作品',
      one: 'シリーズ1作品',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countトラック',
      one: '1トラック',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'アルバム$count枚',
      one: 'アルバム1枚',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コレクション$count件',
      one: 'コレクション1件',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count作品',
      one: '1作品',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'ヌーヴォー';

  @override
  String get detailScreenStyleMinimalist => 'ミニマル';

  @override
  String get detailScreenStyleStage => 'ステージ';

  @override
  String get detailScreenStylePremiere => 'プレミア公開';

  @override
  String get detailScreenStyleQuickLook => 'クイックルック';

  @override
  String get detailScreenStyleFrost => 'フロスト';

  @override
  String get detailScreenStyleMarquee => 'マーキー';

  @override
  String get quickLookOpenFullPage => '詳細ページを開く';

  @override
  String get quickLookBackToClose => '戻るで閉じる';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played / $total';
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
  String get detailShowFullDate => '年月日を表示';

  @override
  String get detailShowFullDateSubtitle => '詳細ページで年だけでなく、公開日や放送日の年月日を表示します';

  @override
  String get recommendationSystem => 'おすすめシステム';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends のローカルライブラリ用アルゴリズム、またはオンラインの TMDb 類似度指標を使用します。注: オンラインのおすすめには Seerr 連携が必要です。';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'サーバーのおすすめ';

  @override
  String get recommendationSystemTmdb => 'TMDb 類似度';

  @override
  String get recommendationSystemHybrid => 'ハイブリッド';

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
  String get appIcon => 'アプリアイコン';

  @override
  String get appIconClassic => 'クラシック';

  @override
  String get appIconDeepSea => 'ディープシー';

  @override
  String get appIconPearl => 'パール';

  @override
  String get appIconAurora => 'オーロラ';

  @override
  String get appIconDusk => 'ダスク';

  @override
  String get appIconEmber => 'エンバー';

  @override
  String get appIconLagoon => 'ラグーン';

  @override
  String get appIconGilded => 'ギルデッド';

  @override
  String get appIconNeon => 'ネオン';

  @override
  String get appIconGraphite => 'グラファイト';

  @override
  String get appIconBlossom => 'ブロッサム';

  @override
  String get appIconStarlight => 'スターライト';

  @override
  String get appIconAndroidCloses =>
      'アイコンを変更するため、Moonfin を終了します。新しいアイコンからもう一度開いてください。';

  @override
  String get interfaceStyleAutomatic => '自動';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => '表示レイアウト';

  @override
  String get interfaceLayoutSubtitle =>
      'このデバイスの判定が誤っている場合に、自動検出されたレイアウトを上書きします。変更を反映するには、Moonfin を再起動してください。';

  @override
  String get interfaceLayoutAutomatic => '自動';

  @override
  String get interfaceLayoutTv => 'テレビ';

  @override
  String get interfaceLayoutDesktop => 'デスクトップ';

  @override
  String get interfaceLayoutPhone => 'スマートフォン';

  @override
  String get glassQuality => 'グラスの品質';

  @override
  String get oledMode => 'OLED モード';

  @override
  String get oledModeSubtitle => '黒をより深く、アートワークを鮮やかに表現します。OLED ディスプレイに最適です。';

  @override
  String get oledModeSubtle => '控えめ';

  @override
  String get oledModeVivid => '鮮やか';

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
      '「自動」ではデバイスの性能を測定し、メモリが少ないデバイスではメモリ上の画像数を減らし、予告編を静止画として表示します。次回起動時に完全に反映されます。';

  @override
  String get performanceModeAuto => '自動';

  @override
  String get performanceModeStandard => '標準';

  @override
  String get performanceModeReduced => '軽量';

  @override
  String get rendererMode => 'レンダラー';

  @override
  String get rendererModeSubtitle =>
      '「自動」では、グラフィック性能が十分なデバイスで Impeller を使用し、それ以外では Skia を使用します。アニメーションや映像の表示に問題がある場合は Skia を選択してください。次回起動時に反映されます。';

  @override
  String get rendererModeAuto => '自動';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'このデバイスではパフォーマンスが「軽減」に設定されているためオフになっています';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'アプリを再起動せずに Moonfin と Neon Pulse を切り替える';

  @override
  String get customThemeTitle => 'カスタムテーマ';

  @override
  String get customThemeSubtitle =>
      'カスタムテーマは Moonfin 全体の見た目を変更します。好みに合わせて選択してください。';

  @override
  String get keyboardStyle => 'キーボードスタイル';

  @override
  String get keyboardStyleDescription =>
      '「ネイティブ」はテレビ本体のキーボードを使用します。「クラシック」は Moonfin オリジナルのキーボードです。「グラス」は大きなキーを備えたすりガラス風のパネルです。「ドック」は画面下部に表示され、入力中の文字がキーの上に表示されます。';

  @override
  String get keyboardStyleNative => 'ネイティブ';

  @override
  String get keyboardStyleClassic => 'クラシック';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => '下部固定';

  @override
  String get keyboardSpace => 'スペース';

  @override
  String get keyboardHoldForAccents => '長押しでアクセント文字';

  @override
  String get keyboardClose => '閉じる';

  @override
  String get controller => 'コントローラー';

  @override
  String get gamepadNavigation => 'ゲームパッド操作';

  @override
  String get gamepadNavigationDescription =>
      '接続したゲームコントローラーでフォーカスの移動や項目の選択を行えるようにします';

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
  String get signInWithPlex => 'Plex でサインイン';

  @override
  String get plexLinkInstructions =>
      '任意のデバイスで plex.tv/link にアクセスし、このコードを入力してください';

  @override
  String get plexOpenLink => 'plex.tv/link を開く';

  @override
  String get plexWaitingForApproval => 'コードの承認を待っています...';

  @override
  String get plexSignInWithPassword => 'パスワードでサインイン';

  @override
  String get plexVerificationCode => '確認コード';

  @override
  String get plexNoServers => 'このアカウントに Plex サーバーが見つかりません';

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
  String get gameOrientation => 'ゲームの画面向き';

  @override
  String get gameOrientationSubtitle => 'ゲームプレイ時の画面の向き';

  @override
  String get landscape => '横向き';

  @override
  String get portrait => '縦向き';

  @override
  String get gameEmulatorSettings => 'エミュレーター設定';

  @override
  String get gameNoCoreOptions => 'このコアには調整できる設定がありません。';

  @override
  String get gameHoldToOpenMenu => '長押しでメニューを開く';

  @override
  String get gameKeepPlaying => 'プレイを続ける';

  @override
  String get gameSaveAndExit => '保存して終了';

  @override
  String get gameExitGame => 'ゲームを終了';

  @override
  String get gameSavingBeforeExit => '保存中…';

  @override
  String get gameSaveFailedStillPlaying => '状態を保存できませんでした。プレイを続けます。';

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
  String get seriesStatusUnreleased => '未放送';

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
  String get uiScaleGrandparents => 'シニア向け';

  @override
  String get uiScaleGreatGrandparents => '曽祖父母';

  @override
  String get scrollDirection => 'スクロール方向';

  @override
  String get scrollDirectionVertical => '縦方向';

  @override
  String get scrollDirectionHorizontal => '横方向';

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
  String get scrollToTop => '先頭へスクロール';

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
  String get latestComics => '新着コミック';

  @override
  String get comics => 'コミック';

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
  String get bookFormatComic => 'コミック';

  @override
  String get noBooksFound => 'この著者の書籍は見つかりませんでした。';

  @override
  String get noBooksFoundDescription => 'このライブラリには書籍、オーディオブック、コミックがまだありません。';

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
  String get additionalParts => '追加パート';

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
  String get finalizingDownload => '最終処理中…';

  @override
  String get queuedDownload => '待機中';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count件が待機中',
      one: '他1件が待機中',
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
  String get goToAlbumOrArtist => 'アルバムまたはアーティストへ移動';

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
  String get noOtherAudioTracks => 'ほかの音声トラックはありません';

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
  String get searchingSubtitles => '字幕を検索中…';

  @override
  String get fetchingSubtitles => '字幕を取得しています';

  @override
  String get downloadingSubtitle => '字幕をダウンロード中…';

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
  String get downloadQualityHigh => '高い';

  @override
  String get downloadQualityMedium => '中くらい';

  @override
  String get downloadQualityLow => '低い';

  @override
  String get downloadQualityMobile => '携帯';

  @override
  String get originalFileNoReencoding => '元のファイル、再エンコードなし';

  @override
  String get originalFilesNoReencoding => '元のファイル、再エンコードなし';

  @override
  String get noEpisodesLoaded => 'エピソードがロードされていません';

  @override
  String get downloadScopeTitle => 'ダウンロードする項目';

  @override
  String get downloadAllEpisodes => 'すべてのエピソード';

  @override
  String get downloadUnwatchedEpisodes => 'すべての未視聴エピソード';

  @override
  String get downloadAllMovies => 'すべての映画';

  @override
  String get downloadUnwatchedMovies => 'すべての未視聴映画';

  @override
  String get downloadAllItems => 'すべての項目';

  @override
  String get downloadUnwatchedItems => 'すべての未視聴項目';

  @override
  String get downloadScopeLoading => '項目を読み込み中...';

  @override
  String get downloadScopeLoadFailed => 'ダウンロードする項目を読み込めませんでした';

  @override
  String downloadEstimateTotal(String size) {
    return '合計 約 $size';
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
    return '合計 $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '不明 $count 件';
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
  String get starring => '出演';

  @override
  String get directors => '監督';

  @override
  String get writer => '脚本';

  @override
  String get writers => '脚本家';

  @override
  String get episodeDirector => 'エピソード監督';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (エピソード監督)';
  }

  @override
  String get episodeWriter => 'エピソード脚本';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (エピソード脚本)';
  }

  @override
  String get guestStar => 'ゲスト出演';

  @override
  String guestStarWithRole(String role) {
    return '$role (ゲスト出演)';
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
  String get shuffleAll => 'すべてシャッフル';

  @override
  String get shuffleAllMusic => 'すべての音楽をシャッフル';

  @override
  String get carSignInPrompt => 'スマートフォンで Moonfin にサインインしてください';

  @override
  String get carServerUnreachable => 'サーバーに接続できません';

  @override
  String get carListenNow => '今すぐ聴く';

  @override
  String get carRecentlyPlayed => '最近再生した項目';

  @override
  String get carInstantMix => 'インスタントミックス';

  @override
  String downloadsCount(int count) {
    return '$count ダウンロード';
  }

  @override
  String get perfectMatch => '完璧に一致';

  @override
  String get aiTranslated => 'AI翻訳';

  @override
  String get machineTranslated => '機械翻訳';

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
  String get playerQueue => '再生キュー';

  @override
  String get playerPreviousQueueItem => '再生キューの前の項目';

  @override
  String get playerNextQueueItem => '再生キューの次の項目';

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
  String get unknownSize => 'サイズ不明';

  @override
  String get unknownCodec => '不明なコーデック';

  @override
  String get playbackInformation => '再生情報';

  @override
  String get showMpvStats => 'mpv の統計情報を表示 (Shift+I)';

  @override
  String get hideMpvStats => 'mpv の統計情報を非表示 (Shift+I)';

  @override
  String get showPlaybackStats => '再生統計を表示';

  @override
  String get hidePlaybackStats => '再生統計を非表示';

  @override
  String get playbackStatsNetworkActivity => 'ネットワーク速度';

  @override
  String get playbackStatsBufferHealth => 'バッファ残量';

  @override
  String get playbackStatsBufferMemory => 'バッファメモリ';

  @override
  String get playbackStatsRebuffers => '再バッファ回数';

  @override
  String get keyboardShortcutsTitle => 'キーボードショートカット';

  @override
  String get keyboardShortcutsSubtitle => 'アプリ、動画プレイヤー、リーダーの操作キー';

  @override
  String get keyboardShortcutsPlayerHint =>
      '動画の再生中に ? キーまたは F1 キーを押すと、プレイヤーを閉じずにこの一覧を表示できます。';

  @override
  String get keyboardShortcutsSectionApp => '共通';

  @override
  String get keyboardShortcutsSectionAppScope => 'すべての画面で有効';

  @override
  String get keyboardShortcutsSectionPlayer => '動画プレイヤー';

  @override
  String get keyboardShortcutsSectionPlayerScope => '動画を開いているとき (再生中・一時停止中)';

  @override
  String get keyboardShortcutsSectionReader => 'ブック・コミックリーダー';

  @override
  String get keyboardShortcutsSectionReaderScope => 'ブックやコミックの閲覧中';

  @override
  String get keyNameArrowKeys => '矢印キー';

  @override
  String get keyNameSpace => 'スペース';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'バックスペース';

  @override
  String get keyNameDelete => '削除';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'ホーム';

  @override
  String get keyNameEnd => '終了';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'スクロールホイール';

  @override
  String get shortcutMoveFocus => '項目間を移動';

  @override
  String get shortcutActivate => '選択した項目を開く';

  @override
  String get shortcutGoBack => '戻る';

  @override
  String get shortcutToggleFullscreen => 'フルスクリーンの切り替え';

  @override
  String get shortcutQuit => 'Moonfin を終了';

  @override
  String get shortcutPlayPause => '再生 / 一時停止';

  @override
  String get shortcutShowControlsOrPlayPause => 'コントロールを表示、表示中は再生 / 一時停止';

  @override
  String get shortcutSeekBack => '早戻し (長押しで大きく移動)';

  @override
  String get shortcutSeekForward => '早送り (長押しで大きく移動)';

  @override
  String get shortcutVolumeUp => '音量を上げる';

  @override
  String get shortcutVolumeDown => '音量を下げる';

  @override
  String get shortcutMute => 'ミュートの切り替え';

  @override
  String get shortcutToggleSubtitles => '字幕の切り替え';

  @override
  String get shortcutSlower => '再生速度を下げる';

  @override
  String get shortcutFaster => '再生速度を上げる';

  @override
  String get shortcutPlaybackInfo => '再生情報を表示';

  @override
  String get shortcutMpvStats => 'mpv 統計情報の表示 / 非表示';

  @override
  String get shortcutRecropBlackBars => '黒帯を切り抜き直す';

  @override
  String get shortcutLeaveFullscreenOrStop => 'フルスクリーンを終了、通常表示時は停止';

  @override
  String get shortcutHideControls => 'コントロールを非表示';

  @override
  String get shortcutStopPlayback => '再生を停止';

  @override
  String get shortcutNextItem => '次の項目';

  @override
  String get shortcutPreviousItem => '前の項目';

  @override
  String get shortcutSkipSegment => '表示中のイントロ / クレジットをスキップ';

  @override
  String get shortcutShowShortcuts => 'この一覧を表示';

  @override
  String get shortcutNextPage => '次のページ';

  @override
  String get shortcutPreviousPage => '前のページ';

  @override
  String get shortcutScrollPage => 'ページをスクロール (電子書籍)';

  @override
  String get shortcutFirstPage => '最初のページ / チャプターの先頭';

  @override
  String get shortcutLastPage => '最後のページ / チャプターの末尾';

  @override
  String get shortcutZoom => '拡大 / 縮小 (コミック)';

  @override
  String get shortcutResetZoom => 'ズームをリセット (コミック)';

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
  String get videoRenderer => 'ビデオレンダラー';

  @override
  String get videoRendererDescription =>
      'ネイティブウィンドウでは最も滑らかに映像を再生でき、HDR をそのままディスプレイに出力できます。映像に問題がある場合は別のオプションをお試しください。';

  @override
  String get videoRendererNativeWindow => 'ネイティブウィンドウ (推奨)';

  @override
  String get videoRendererNativeHdrOnly => 'HDR のみネイティブウィンドウ';

  @override
  String get videoRendererInApp => 'アプリ内 (レガシー)';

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
  String get bookReadingUnavailableTitle => 'Apple TV では書籍を読めません';

  @override
  String get bookReadingUnavailableMessage =>
      'スマートフォン、タブレット、またはパソコンの Moonfin で開いてお読みください。オーディオブックはこのデバイスでも再生できます。';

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
  String get noProgramData => '番組情報なし';

  @override
  String get liveBadge => 'ライブ';

  @override
  String get liveTvJumpToLive => 'ライブに戻る';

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
    return '次のシリーズ録画: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording => 'シリーズ録画は予約されていますが、番組表に今後のエピソードがありません';

  @override
  String get seriesRecordingSkipsShowing => 'この放送回はシリーズ録画でスキップされます';

  @override
  String get seriesRecordingEpisodesQuestion => 'どのエピソードを録画しますか？';

  @override
  String get seriesRecordingAllEpisodes => '全エピソード';

  @override
  String get seriesRecordingAllEpisodesDescription => '再放送を含むすべての放送回';

  @override
  String get seriesRecordingNotRecordedEpisodes => '未録画のエピソード';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'ライブラリにあるエピソードをスキップし、各エピソードを1回のみ録画します';

  @override
  String get seriesRecordingNewEpisodesOnly => '新作エピソードのみ';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription => '初回放送のみ、再放送は除く';

  @override
  String get seriesRecordingSettings => 'シリーズ録画の設定';

  @override
  String get seriesRecordingUpdated => 'シリーズ録画の設定を更新しました';

  @override
  String get failedToUpdateSeriesRecording => 'シリーズ録画を更新できませんでした';

  @override
  String get recordCurrentEpisode => 'このエピソードを録画';

  @override
  String get recordCurrentProgram => 'この番組を録画';

  @override
  String get cancelCurrentRecording => 'この録画をキャンセル';

  @override
  String get cancelRecordingAction => '録画をキャンセル';

  @override
  String get programSetToRecord => '番組の録画を予約しました';

  @override
  String get recordingCancelled => '録画をキャンセルしました';

  @override
  String get unableToCreateRecording => '録画を作成できません';

  @override
  String get recordSeries => 'シリーズを録画';

  @override
  String get seriesSetToRecord => 'シリーズ録画を予約しました';

  @override
  String get seriesRecordingCancelled => 'シリーズ録画をキャンセルしました';

  @override
  String get unableToCreateSeriesRecording => 'シリーズ録画を作成できませんでした';

  @override
  String get watch => '視聴';

  @override
  String get watchChannelLive => 'チャンネルをライブで視聴';

  @override
  String get liveTvWatchFromStart => '最初から視聴';

  @override
  String get liveTvRecordingFromStartPrompt => 'この番組は録画中のため、最初から視聴できます。';

  @override
  String get close => '閉じる';

  @override
  String failedToPlayChannel(String name) {
    return '$name を再生できませんでした';
  }

  @override
  String get playbackStreamLost => '再生が停止し、復旧できませんでした。';

  @override
  String get playbackVideoUnsupported =>
      'このデバイスではこの動画の形式を再生できません。外部プレイヤーをお試しください。';

  @override
  String liveReconnecting(int attempt, int total) {
    return '再接続しています… ($attempt / $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'ディスプレイを $fps fps に合わせています…';
  }

  @override
  String get playerLoadingStream => 'ストリームを読み込んでいます...';

  @override
  String get playerStoppingPrevious => '前の再生を停止しています...';

  @override
  String get playerRestoringPosition => '再生位置を復元しています...';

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
    return '$sources を検索中';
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
    return 'エピソード $first-$last';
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
  String get activeDownloads => 'ダウンロード中';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used / $limit';
  }

  @override
  String get savedMediaSelectItems => '項目を選択';

  @override
  String get savedMediaNoDownloads => 'まだ保存されていません';

  @override
  String get savedMediaNoDownloadsDetail => '開始したダウンロードはここに表示され、オフラインで再生できます。';

  @override
  String get savedMediaNoActiveDownloads => '現在ダウンロード中の項目はありません';

  @override
  String get savedMediaNoResults => '一致するダウンロードが見つかりません';

  @override
  String get savedMediaPlayFromStart => '最初から再生';

  @override
  String get savedMediaGoToDetails => '詳細を表示';

  @override
  String get savedMediaDeleteDownload => 'ダウンロードを削除';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season を削除';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count話を削除',
      one: '1話を削除',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'シリーズを開く';

  @override
  String get savedMediaPlayNextUnwatched => '次の未視聴エピソードを再生';

  @override
  String get savedMediaRead => '読む';

  @override
  String get savedMediaCancelDownload => 'ダウンロードをキャンセル';

  @override
  String get sortBySize => 'サイズ';

  @override
  String get sortByName => '名前';

  @override
  String get sortByDateAdded => '追加日';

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
  String get settingsSearchHint => '設定を検索';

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
  String get focusColorThemeDefault => 'テーマのデフォルト';

  @override
  String get watchedIndicators => '監視されているインジケーター';

  @override
  String get showPosterLabels => 'ポスターラベル';

  @override
  String get showPosterLabelsSubtitle => '4K や HDR などのラベルをポスターに表示します。';

  @override
  String get always => 'いつも';

  @override
  String get mixedRowsOnly => '混在する行のみ';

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
  String get loadingAnimation => '読み込みアニメーション';

  @override
  String get loadingAnimationDescription =>
      'Moonfin 全体で使用される読み込みアニメーションをカスタマイズします';

  @override
  String get loadingAnimationConfiguration => '読み込みアニメーションの設定';

  @override
  String get loadingAnimationImage => '画像';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin ロゴ';

  @override
  String get loadingAnimationImageSpinner => 'スピナー';

  @override
  String get loadingAnimationImageRunner => 'ランナー';

  @override
  String get loadingAnimationImageMoonPhases => '月の満ち欠け';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin フェーズ';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin フェーズ';

  @override
  String get loadingAnimationSize => 'アニメーションのサイズ';

  @override
  String get loadingAnimationSizeThumbnail => 'サムネイル';

  @override
  String get loadingAnimationSizeSmall => '小さい';

  @override
  String get loadingAnimationSizeMedium => '中くらい';

  @override
  String get loadingAnimationSizeLarge => '大きい';

  @override
  String get loadingAnimationPosition => 'アニメーションの位置';

  @override
  String get loadingAnimationPositionTopLeft => '左上';

  @override
  String get loadingAnimationPositionTopCenter => '上部中央';

  @override
  String get loadingAnimationPositionTopRight => '右上';

  @override
  String get loadingAnimationPositionMiddleLeft => '左中央';

  @override
  String get loadingAnimationPositionMiddle => '中央';

  @override
  String get loadingAnimationPositionMiddleRight => '右中央';

  @override
  String get loadingAnimationPositionBottomLeft => '左下';

  @override
  String get loadingAnimationPositionBottomCenter => '中央下';

  @override
  String get loadingAnimationPositionBottomRight => '右下';

  @override
  String get loadingAnimationPositionBouncing => 'バウンド';

  @override
  String get loadingAnimationSpeed => 'アニメーションの速度';

  @override
  String get loadingAnimationSpeedSlow => '遅い';

  @override
  String get loadingAnimationSpeedModerate => '標準';

  @override
  String get loadingAnimationSpeedFast => '速い';

  @override
  String get loadingAnimationSpeedUltra => '超高速';

  @override
  String get showLoadingAnimationText => 'テキストを表示';

  @override
  String get loadingAnimationPreview => 'プレビュー';

  @override
  String get snow => '雪';

  @override
  String get fireworks => '花火';

  @override
  String get confetti => '紙吹雪';

  @override
  String get fallingLeaves => '落ち葉';

  @override
  String get seasonalChristmas => 'クリスマス';

  @override
  String get seasonalPetals => '春の花びら';

  @override
  String get seasonalFireflies => 'ホタル';

  @override
  String get seasonalHalloween => 'ハロウィン';

  @override
  String get seasonalDensity => '密度';

  @override
  String get seasonalDensityLight => '少なめ';

  @override
  String get seasonalDensityNormal => '普通';

  @override
  String get seasonalDensityHeavy => '多い';

  @override
  String get seasonalFollower => 'フォーカス追従';

  @override
  String get seasonalFollowerDescription =>
      'ハロウィンのプランシェットなど、季節のモチーフがホーム画面で選択した項目に付いて動きます';

  @override
  String get seasonalFollowerPointerDescription =>
      'ホーム画面でマウスポインターの代わりに、ハロウィーンのプランシェットなどのホリデーアイテムを表示します';

  @override
  String get seasonalRow => '季節の行';

  @override
  String get seasonalRowDescription =>
      'ライブラリのホリデー映画の行を表示します。利用可能な場合は Seerr のおすすめも表示されます。';

  @override
  String get seasonalRowSubtitle => '季節特集';

  @override
  String get seasonalRowCountry => '国';

  @override
  String get seasonalRowCountryAuto => '自動';

  @override
  String get countryUnitedStates => 'アメリカ合衆国';

  @override
  String get countryCanada => 'カナダ';

  @override
  String get seasonalRowCountryOther => '他の';

  @override
  String get seasonalRowHolidays => 'ホリデー';

  @override
  String get seasonalRowHolidaysHint => 'イベントのチェックを外すと、その行を非表示にします。';

  @override
  String get seasonalRowAllYear => '通年表示';

  @override
  String get seasonalRowAllYearDescription =>
      'イベント期間外でも、チェックを入れたイベントの行を日替わりで表示します。';

  @override
  String get holidayNewYear => '新年';

  @override
  String get holidayValentines => 'バレンタインデー';

  @override
  String get holidayEaster => 'イースター';

  @override
  String get holidayPride => 'プライド';

  @override
  String get holidayHalloween => 'ハロウィン';

  @override
  String get holidayThanksgiving => '感謝祭';

  @override
  String get holidayChristmas => 'クリスマス映画';

  @override
  String get holidayLunarNewYear => '旧正月';

  @override
  String get holidayDiwali => 'ディワーリー';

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
  String get detailsBackgroundOpacity => '背景の不透明度';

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
  String get cropBlackBars => '黒帯の切り抜き';

  @override
  String get settingsCropBlackBarsDescription =>
      '再生開始後に映像内の黒帯を検出して切り抜き、画面いっぱいに表示します。プレイヤーのズームボタンから切り抜き直せます。';

  @override
  String get cropBlackBarsRecropInterval => '再検出の間隔';

  @override
  String get cropBlackBarsOnce => '開始時に1回';

  @override
  String get cropBlackBarsEverySecond => '1秒ごと';

  @override
  String get settingsCropBlackBarsIntervalDescription => '再生中のアスペクト比の変化に追従します。';

  @override
  String get playerRecroppingBlackBars => '黒帯を切り抜き直しています';

  @override
  String get playerBlackBarsCropped => '黒帯を切り抜きました';

  @override
  String get playerNoBlackBarsFound => '黒帯は見つかりませんでした';

  @override
  String get playerBlackBarsNotDetected => '黒帯を検出できませんでした。明るいシーンでもう一度お試しください';

  @override
  String get stretch => 'ストレッチ';

  @override
  String get refreshRateSwitching => 'リフレッシュレートの切り替え';

  @override
  String get disabled => '無効';

  @override
  String get manual => '手動';

  @override
  String get autoDetect => '自動検出';

  @override
  String get scaleOnTv => 'テレビのスケール';

  @override
  String get scaleOnDevice => 'デバイス上のスケール';

  @override
  String get trickPlay => 'トリックプレイ';

  @override
  String get showPreviewThumbnailsWhenSeeking => 'シーク時にプレビューのサムネイルを表示する';

  @override
  String get trickplayDisplayStyleSingle => '単一サムネイル';

  @override
  String get trickplayDisplayStyleStrip => 'フィルムストリップ';

  @override
  String get trickplayModeFull => '全画面';

  @override
  String get trickplaySettingsPreviewHint => 'スライダーをドラッグしてシーク時のプレビューを確認できます';

  @override
  String get trickplayPreviewScale => 'プレビューサイズ';

  @override
  String get trickplayVerticalOffset => 'シークバーからの距離';

  @override
  String get trickplayFollowScrubPosition => 'シーク位置に追従';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'プレビューを中央に固定せず、シーク操作に合わせてシークバー上で移動させます';

  @override
  String get trickplayPauseWhileScrubbing => 'シーク中に一時停止';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'シーク中は再生を一時停止し、再生を押すと再開します。オフにすると、再生を続けたまま指定した位置へ直接ジャンプします';

  @override
  String get showDescriptionOnPause => '一時停止時に説明を表示';

  @override
  String get dimVideoShowOverview => '一時停止中にビデオを暗くして概要テキストを表示する';

  @override
  String get showChapterMarkers => 'チャプターマーカー';

  @override
  String get showChapterMarkersDescription => 'シークバー上に各チャプターの開始位置を表示';

  @override
  String get osdLockButton => 'OSDロックボタン';

  @override
  String get osdLockButtonDescription => '長押しするまでタッチ入力をブロックするロック ボタンを表示します';

  @override
  String get playerSwipeGestures => '音量と明るさのスワイプ操作';

  @override
  String get playerSwipeGesturesDescription =>
      'プレイヤー上で上下にスワイプすると、左側で明るさ、右側で音量を調整できます';

  @override
  String get playerSwipeSeek => 'スワイプでシーク';

  @override
  String get playerSwipeSeekDescription =>
      'コントロールの非表示中にプレイヤー上で左右にスワイプすると、早戻しや早送りができます';

  @override
  String get invertGestureIndicators => 'ジェスチャー表示を反転';

  @override
  String get invertGestureIndicatorsDescription =>
      '明るさと音量のインジケーターを、スワイプした側と同じ側または反対側に表示します';

  @override
  String get gestureIndicatorSame => '同じ側';

  @override
  String get gestureIndicatorInverted => '反対側';

  @override
  String get osdButtons => 'プレイヤーボタン';

  @override
  String get osdButtonsDescription => 'プレイヤーに表示するボタンを選択します';

  @override
  String get osdButtonsSectionDescription =>
      '再生コントロールは常に表示されます。それ以外の項目は自由に設定でき、デバイスの種類ごとに個別のリストが保存されます。';

  @override
  String get detailButtons => 'アクションボタン';

  @override
  String get detailButtonsDescription => '詳細画面に表示するボタンを選択します';

  @override
  String get detailButtonsSectionDescription =>
      '再生ボタンは常に先頭に表示され、ロックされたボタンも常に表示されます。それ以外の項目は自由に設定でき、デバイスの種類ごとに個別のリストが保存されます。';

  @override
  String get actionButtonsOnScreen => '画面に表示するアクションボタン数';

  @override
  String get actionButtonsOnScreenDescription =>
      '「その他の操作」メニューにまとめるまでに表示するアクションボタンの数を設定します。';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage では最大5個、Quick Look では最大6個、Frost では画面に応じて5〜6個のボタンが表示されます。残りは「その他」にまとめられます。';

  @override
  String get actionButtonsOnScreenAuto => '自動 (テーマのデフォルト)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (再生のみ)';

  @override
  String get actionButtonsOnScreenAll => 'すべて (横スクロール)';

  @override
  String get detailMetadata => 'メタデータ行';

  @override
  String get detailMetadataDescription => '詳細画面に表示するメタデータの選択と並べ替えができます';

  @override
  String get detailMetadataSectionDescription =>
      '詳細画面に表示するメタデータ項目のオン / オフと並び順を設定します。デバイスの種類ごとに個別のリストが保存されます。';

  @override
  String get detailMetadataYear => '公開年';

  @override
  String get detailMetadataParentalRating => '年齢制限';

  @override
  String get detailMetadataRuntimeAndSeasons => '再生時間とシーズン数';

  @override
  String get detailMetadataStatus => 'シリーズステータス';

  @override
  String get detailMetadataStatusSubtitle => 'シリーズが継続中、終了、または再開予定かを表示します';

  @override
  String get detailMetadataGenres => 'ジャンル';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr の提供状況';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr のリクエスト状況や視聴可能かどうかを表示します';

  @override
  String get detailMetadataUpcomingEpisodeDate => '今後のエピソード';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Sonarr と TMDB を使用して今後の放送・公開日を表示します';

  @override
  String get detailSections => 'セクション';

  @override
  String get detailSectionsDescription => '詳細画面に表示するセクションを選択します';

  @override
  String get detailSectionsScreenDescription =>
      '現在の詳細画面スタイルで表示できるセクションのみ一覧に表示されます。非表示にすると、そのセクションを含むすべてのスタイルで非表示になります。';

  @override
  String get detailSectionGroupHeader => 'ヘッダー';

  @override
  String get detailSectionGroupSections => 'セクション';

  @override
  String get detailSectionGroupPerson => '人物ページ';

  @override
  String get detailSectionGroupCollection => 'コレクションページ';

  @override
  String get detailSectionGroupOther => '他の';

  @override
  String get detailSectionLogo => 'ロゴ';

  @override
  String get detailSectionLogoSubtitle => 'オフ時はタイトルをテキストで表示します';

  @override
  String get detailSectionTagline => 'キャッチフレーズ';

  @override
  String get detailSectionPoster => 'ポスター';

  @override
  String get detailSectionVersionBadge => 'バージョンバッジ';

  @override
  String get detailSectionUpNext => '次は次へ';

  @override
  String get detailSectionLyrics => '歌詞';

  @override
  String get detailSectionCast => 'キャスト';

  @override
  String get detailSectionCastSubtitle => 'コレクションページにも表示します';

  @override
  String get detailSectionCrew => '監督・脚本';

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
  String get detailSectionMoreLikeThisSubtitle => '類似のアルバムやアーティストも含める';

  @override
  String get detailSectionMoreEpisodes => 'その他のエピソード';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'エピソードページに表示';

  @override
  String get detailSectionMediaInfo => 'メディア情報';

  @override
  String get detailSectionMediaInfoSubtitle => 'ファイル、ストリーム、ダイレクト再生の確認';

  @override
  String get detailSectionSeerrGenresTags => 'ジャンルとタグ';

  @override
  String get detailSectionSeerrStats => '統計';

  @override
  String get detailSectionSeerrStreaming => '配信サービス';

  @override
  String get seerrStreamingOn => '配信中';

  @override
  String get detailSectionSeerrRecommendations => '推奨事項';

  @override
  String get detailSectionSeerrSimilar => '類似作品';

  @override
  String get detailSectionSeerrCollection => 'コレクションバナー';

  @override
  String get detailSectionSeerrPersonAppearances => '出演作品';

  @override
  String get detailSectionSeerrPersonCrew => 'スタッフクレジット';

  @override
  String get detailSectionPersonPagesSubtitle => '人物ページに表示';

  @override
  String get detailSectionBiography => 'バイオグラフィー';

  @override
  String get detailSectionBirthplace => '出生地';

  @override
  String get detailSectionPersonLinks => 'リンク';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb、TMDB、SNS';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist で Spotlight が使用されるページに表示されます';

  @override
  String get detailSectionGuestAppearances => 'ゲスト出演';

  @override
  String get detailSectionMusicVideos => 'ミュージックビデオ';

  @override
  String get detailSectionPlaylistOrder => 'プレイリスト順';

  @override
  String get detailSectionBookGenres => '書籍のジャンル';

  @override
  String get detailSectionPhotoExif => '写真の詳細';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return '次回: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => '今日';

  @override
  String get upcomingEpisodeTomorrow => '明日';

  @override
  String get radarrCalendarRow => '公開予定の映画 (Radarr)';

  @override
  String get sonarrCalendarRow => '放送予定のシリーズ (Sonarr)';

  @override
  String get mergedCalendarRow => '公開・放送予定';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr と Sonarr のカレンダー';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr カレンダー';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr カレンダー';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日後',
      one: '明日',
      zero: '今日',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => '劇場公開';

  @override
  String get calendarReleaseDigital => 'デジタル';

  @override
  String get calendarReleasePhysical => 'パッケージ版';

  @override
  String get upcomingCalendars => '公開・放送予定カレンダー';

  @override
  String get upcomingCalendarsDescription => 'Radarr と Sonarr の行に表示する内容を選択します。';

  @override
  String get radarrCalendarShowCinema => '劇場公開予定を表示';

  @override
  String get radarrCalendarShowDigital => 'デジタル配信予定を表示';

  @override
  String get radarrCalendarShowPhysical => 'パッケージ発売予定を表示';

  @override
  String get calendarShowReleaseDate => 'ホーム画面に公開・放送日を表示';

  @override
  String get radarrCalendarHideDownloaded => 'サーバーに追加済みの映画を非表示';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'エピソード情報を表示';

  @override
  String get sonarrCalendarHideDownloaded => 'サーバーに追加済みのエピソードを非表示';

  @override
  String get mergeRadarrSonarrCalendars => 'Sonarr と Radarr のカレンダーを統合';

  @override
  String get moveUp => '上に移動';

  @override
  String get moveDown => '下に移動';

  @override
  String get buttonOrderHint =>
      '矢印で順番を変更できます。リモコンでは左右ボタンで選択中のボタンを移動できます。オフにした項目は一番下に移動します。';

  @override
  String get buttonShownInSyncPlayGroup => 'ウォッチパーティの参加中のみ表示されます';

  @override
  String get orientationLock => '画面の向きをロック';

  @override
  String get fullscreen => 'フルスクリーン';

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
      '言語を照合する前に、ファイルでデフォルトに設定されているトラックを選択します。';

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
  String get transcodeAudioCodecs => 'トランスコードする音声コーデック';

  @override
  String get transcodeAudioCodecsDescription =>
      'サーバーはこれらの形式の音声をそのまま送信せず、変換します。';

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
      '圧縮サラウンド音声をテレビやレシーバーに送信する方法です。';

  @override
  String get settingsAudioDelayDecoded => '音声遅延 (デコード時)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'このデバイスで音声をデコードする場合にすべての動画へ適用されます。マイナスの値にすると音声が早く再生されます。';

  @override
  String get settingsAudioDelayPassthrough => '音声遅延 (パススルー)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      '音声をテレビやレシーバーにパススルー出力する場合にすべての動画へ適用されます。マイナスの値にすると音声が早く再生されます。';

  @override
  String get settingsAudioPassthroughModeDisabled => '無効 (常にこのデバイスでデコード)';

  @override
  String get settingsAudioPassthroughModeAuto => '自動 (デバイスの対応状況に合わせる)';

  @override
  String get settingsAudioPassthroughModeManual => '手動 (以下で形式を選択)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'どの音声をそのままレシーバーに出力するかは、Apple デバイス側で自動的に判断されます。DTS と TrueHD は常にデバイス上で先にデコードされます。';

  @override
  String get settingsAudioPassthroughOutput => 'パススルー出力';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI 接続用のビットストリームのパッキング方式です。このデバイスでパススルーが無音になる場合や途切れる場合は、アプリパッカーをお試しください。';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      '自動、システムパッカー (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'アプリパッカー (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'アプリ (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd => 'アプリパッカー (TrueHD のみ)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel => 'アプリ (TrueHD のみ)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'ほとんどのテレビや AV レシーバーで動作します。まずはこの設定をお試しください。';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      '「自動」でパススルーが無音になる場合や途切れる場合にお試しください。';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      '「自動」では TrueHD が Atmos なしで再生される一方、アプリパッカーでは他の形式が再生できない場合にお試しください。';

  @override
  String get settingsAudioPassthroughFallback => '無音パススルーをデコード';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      '出力先でパススルートラックを再生できず無音になる場合、代わりにこのデバイスでデコードします。';

  @override
  String get settingsDownmixToStereoDescription =>
      'デコードされたすべての音声を2チャンネルにダウンミックスします。';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) を含む E-AC-3 をビットストリーム出力します。';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X を含む DTS-HD をビットストリーム出力します。';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos を含む TrueHD をビットストリーム出力します。';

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
  String get subtitleDownloadLanguages => '字幕のダウンロード言語';

  @override
  String get subtitleDownloadLanguagesDescription =>
      '字幕をダウンロードする際に検索する言語を最大5言語まで指定します。「自動」では、デフォルトの字幕言語または動画に基づいて1言語を検索します。';

  @override
  String get preferredSecondarySubtitleLanguage => '優先する副字幕の言語';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      '2つ目の字幕トラックを同時に表示します。字幕メニューで最初にプライマリとセカンダリのどちらのトラックかを選択します';

  @override
  String get defaultToNoSubtitles => 'デフォルトは字幕なし';

  @override
  String get turnOffSubtitlesByDefault => 'デフォルトで字幕をオフにする';

  @override
  String get subtitleSize => '字幕サイズ';

  @override
  String get primarySubtitleSlot => 'メイントラック';

  @override
  String get secondarySubtitleSlot => 'サブトラック';

  @override
  String get secondarySubtitleTrack => 'セカンダリ字幕';

  @override
  String get secondaryDelayAdjustment => 'サブトラックの遅延調整';

  @override
  String decreaseValue(String setting) {
    return '$setting を下げる';
  }

  @override
  String increaseValue(String setting) {
    return '$setting を上げる';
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
  String get semiTransparentWhite => '半透明の白';

  @override
  String get lightGray => 'ライトグレー';

  @override
  String get darkGray => 'ダークグレー';

  @override
  String get blue => 'ブルー';

  @override
  String get magenta => 'マゼンタ';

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
    return '$profile をリセットしますか？';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'サーバーから $profile プロフィールを削除し、このデバイスの同期設定をすべてデフォルトに戻します。';
  }

  @override
  String get resetGlobalProfileDescription =>
      'サーバーから保存済みのプロフィールをすべて削除し、このデバイスの同期設定をすべてデフォルトに戻します。';

  @override
  String profileReset(String profile) {
    return '$profile プロフィールをデフォルトにリセットしました。';
  }

  @override
  String get resetRatingsTitle => '評価設定をリセットしますか？';

  @override
  String get resetRatingsDescription =>
      '表示するソースや表示順など、評価に関するすべての設定をデフォルトに戻します。';

  @override
  String get ratingsReset => '評価設定をデフォルトにリセットしました。';

  @override
  String failedToResetProfile(String profile) {
    return '$profile プロフィールのリセットに失敗しました。';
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
  String get tvOfflineDownloads => 'オフラインダウンロードを有効にする';

  @override
  String get tvOfflineDownloadsSubtitle => '作品ページにダウンロード操作を表示';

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
  String get sdCard => 'SDカード';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android では Moonfin 専用のフォルダへの書き込みのみ許可されており、このデバイスにはリムーバブルストレージがありません。他のアプリからアクセスできる場所に保存するには、上の「ダウンロードフォルダに保存」をオンにしてください。';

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
  String get transcodingTimeRemainingUnavailable => 'トランスコード中: 残り時間は表示できません';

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
  String get showLiveTvButton => 'ライブTVボタンを表示';

  @override
  String get showDownloadsButton => 'ダウンロードボタンを表示';

  @override
  String get showLibrariesInButton => 'ツールバーにライブラリを表示';

  @override
  String get showLibrariesIndividually => '各ライブラリを個別に表示';

  @override
  String get showLibrariesIndividuallySubtitle =>
      '「ライブラリ」メニューにまとめず、各ライブラリをナビゲーションバーに個別のボタンとして表示します';

  @override
  String get navbarAlwaysExpanded => 'ナビゲーションバーのラベルを常に表示';

  @override
  String get showSeerrButton => 'Seerr ボタンを表示';

  @override
  String get navbarOpacity => 'ナビゲーションバーの不透明度';

  @override
  String get navbarColor => 'ナビゲーションバーの色';

  @override
  String get mediaBarOverlayColor => 'オーバーレイの色';

  @override
  String get mediaBarOverlayOpacity => 'オーバーレイの不透明度';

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
  String get mergeLibrariesByType => '映画とTV番組のライブラリを統合';

  @override
  String get mergeLibrariesByTypeDescription =>
      'マルチサーバーライブラリがオンの場合、すべてのサーバーの「映画」ライブラリと「TV番組」ライブラリをそれぞれ1つにまとめて表示します。複数のサーバーにある作品は1件のみ表示されます。';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台のサーバーで利用可能',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers では変更されませんでした';
  }

  @override
  String get recentlyAddedAndReleased => '最近の追加・公開作品';

  @override
  String get hideWatchedInRecentRows => '視聴済みを非表示';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'ホームの最近追加された作品と最近リリースされた作品の行から、視聴済みの作品を非表示にします。';

  @override
  String get mergeRecentRowsByType => '最近の行を種別ごとに統合';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'ホームの「最近の追加」と「最近のリリース」の行で、同じ種類の個別ライブラリをまとめます。';

  @override
  String get libraryView => 'ライブラリ表示';

  @override
  String get libraryStyle => '動画ライブラリのスタイル';

  @override
  String get libraryStyleDescription =>
      '「クラシック」はアイコンボタンのみの従来のヘッダーです。「モダン」は検索とラベル付きの並べ替え・グループ化・フィルターボタンを1つのバーにまとめます。「ドック」は操作ボタンとインデックス文字をサイドパネルに配置します。';

  @override
  String get libraryStyleDescriptionPhone =>
      '「クラシック」はアイコンボタンのみの従来のヘッダーです。「モダン」は検索バーの下にラベル付きの並べ替え・グループ化・フィルターチップを追加します。「ドック」は操作ボタンを画面下部のバーに配置します。';

  @override
  String get libraryStyleClassic => 'クラシック';

  @override
  String get libraryStyleModern => 'モダン';

  @override
  String get libraryStyleDocked => '下部固定';

  @override
  String get bookLibraryStyle => 'ブックライブラリのスタイル';

  @override
  String get bookLibraryStyleDescription =>
      'クラシックは注目作品の下に並ぶ従来の棚です。読書ルームは読んでいる作品を大きなカードで先頭に表示します。ブックストアはライブラリ全体をグリッドで閲覧できます。';

  @override
  String get bookLibraryStyleClassic => 'クラシック';

  @override
  String get bookLibraryStyleReadingRoom => 'リーディングルーム';

  @override
  String get bookLibraryStyleBookstore => 'ブックストア';

  @override
  String get musicLibraryStyle => 'ミュージックライブラリのスタイル';

  @override
  String get musicLibraryStyleDescription =>
      'クラシックは「続きから聴く」カードの下に並ぶ従来の行です。クイックアクセスは最近のアルバムとプレイリストのグリッドから始まります。イマーシブは再生中のアルバムを先頭に大きく表示します。';

  @override
  String get musicLibraryStyleClassic => 'クラシック';

  @override
  String get musicLibraryStyleQuickAccess => 'クイックアクセス';

  @override
  String get musicLibraryStyleImmersive => '没入型';

  @override
  String get jumpBackIn => 'もう一度聴く';

  @override
  String get yourPlaylists => 'マイプレイリスト';

  @override
  String get fromThisAlbum => 'このアルバムの収録曲';

  @override
  String get searchMusic => '音楽を検索';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countシリーズ',
      one: '1シリーズ',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count 件進行中';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全$count作品を表示',
      one: '1作品を表示',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => '本を検索';

  @override
  String get libraryShowLabel => '表示';

  @override
  String get libraryAToZ => 'A-Z';

  @override
  String get libraryJumpToLetter => '頭文字で移動';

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
  String get libraryOrder => 'ライブラリの順序';

  @override
  String get libraryOrderSubtitle => 'ライブラリの表示順を選択します';

  @override
  String get libraryOrderDescription =>
      'ライブラリは、「マイメディア」、最近追加された行、およびナビゲーションバーにこの順序で表示されます。この順序はサーバーアカウントに保存されるため、サインインしている他のアプリにも反映されます。';

  @override
  String get libraryOrderTvHint => '左右キーを押して、選択中のライブラリを移動します。';

  @override
  String get libraryOrderSaveFailed => 'ライブラリの並び順を保存できませんでした';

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
  String get peekHomeRows => 'ホームの行を重ねて表示';

  @override
  String get peekHomeRowsDescription => 'メディアバーの下端に、最初の行の上半分を表示します';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'マクド';

  @override
  String get mediaBarModeOff => 'オフ';

  @override
  String get mediaBarModeBookshelf => '本棚';

  @override
  String get mediaBarModeGallery => 'ギャラリー';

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
  String get mediaBarSourceType => 'ソース';

  @override
  String get mediaBarSourceRandom => 'ランダム';

  @override
  String get mediaBarSortOrder => '並べ替え順';

  @override
  String get mediaBarSortOrderDescription => '選択したメディアバーのスライドを表示する順序';

  @override
  String get mediaBarSortDefault => 'ソースのデフォルト';

  @override
  String get mediaBarSortRandom => 'ランダム';

  @override
  String get mediaBarSortDateAddedNewest => '追加日 (新しい順)';

  @override
  String get mediaBarSortDateAddedOldest => '追加日 (古い順)';

  @override
  String get mediaBarSortReleaseDateNewest => 'リリース日 (新しい順)';

  @override
  String get mediaBarSortReleaseDateOldest => 'リリース日 (古い順)';

  @override
  String get mediaBarNewReleaseBanner => '新着バナー';

  @override
  String get mediaBarNewReleaseDaysDescription => 'エピソードの放送後、新着として表示する期間です。';

  @override
  String get mediaBarNewSeries => '新シリーズ';

  @override
  String get mediaBarNewSeason => '新シーズン';

  @override
  String get mediaBarNewEpisode => '新着エピソード';

  @override
  String get mediaBarNewEpisodes => '新着エピソード';

  @override
  String get mediaBarNewMovie => '新作映画';

  @override
  String get mediaBarNewReleasesSection => '新作リリース';

  @override
  String get mediaBarSourceNewReleasesAll => '新作リリース';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      '新作のシリーズ、シーズン、エピソード、映画にラベルを表示します。';

  @override
  String get mediaBarNewReleaseKinds => 'ラベル';

  @override
  String get mediaBarNewEpisodeDays => '新着エピソードの表示期間';

  @override
  String get mediaBarNewMovieDays => '新作映画の表示期間';

  @override
  String get mediaBarNewMovieDaysDescription =>
      '公開後に映画を新作として扱う期間です。劇場公開映画はサーバーに追加されるまで時間がかかることが多いため、エピソードより長めに設定してください。';

  @override
  String get mediaBarNewMovieDetail => 'キャッチコピーを表示';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '「新作映画」の下に映画のキャッチコピーを表示します。キャッチコピーがない場合はラベルのみ表示されます。';

  @override
  String get mediaBarFollowedFirst => '視聴中のシリーズを優先';

  @override
  String get mediaBarFollowedFirstDescription =>
      '視聴を開始したシリーズやお気に入りに登録したシリーズが先頭に表示されます。';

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
  String get trailerVolume => '予告編の音量';

  @override
  String get trailerVolumeDescription => 'メディアバーの予告編の再生音量';

  @override
  String get trailerCaptions => '予告編の字幕';

  @override
  String get trailerCaptionsDescription => 'YouTube 予告編に字幕を表示します';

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
  String get previewVolume => 'プレビュー音量';

  @override
  String get previewVolumeDescription => 'カード上のメディアプレビューの再生音量';

  @override
  String get latestMedia => '最新メディア';

  @override
  String get recentlyReleased => '最近リリースされた';

  @override
  String get recentlyReleasedSeriesType => '最近公開されたシリーズの並べ替え';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'ホーム画面の「最近公開されたシリーズ」行を、シリーズ、最新シーズン、または最新エピソードの放送日で並べ替えます';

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
  String get favoriteChannels => 'お気に入りチャンネル';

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
  String get continueWatchingDefaultAction => 'デフォルトの動作';

  @override
  String get continueWatchingDefaultActionDescription =>
      '「視聴を続ける」や「次に視聴」の項目を選択したときの動作';

  @override
  String get goToDetailsScreen => '詳細へ移動';

  @override
  String get playImmediately => 'すぐに再生';

  @override
  String get nextUpMaxDays => '「次に視聴」の最大日数';

  @override
  String get nextUpMaxDaysDescription => '最後に視聴してからシリーズが「次に視聴」に表示され続ける期間';

  @override
  String daysValue(int days) {
    return '$days 日';
  }

  @override
  String get fullScreenRows => 'ホーム行を拡大表示';

  @override
  String get fullScreenRowsDescription => '1 画面に表示するホーム行を 1 行に制限します';

  @override
  String get homeRowsPadding => '行の余白';

  @override
  String get homeRowsPaddingDescription => 'ホームの行間の余白を調整します';

  @override
  String get homeRowsPaddingClassic => 'クラシック行の余白';

  @override
  String get homeRowsPaddingModern => 'モダン行の余白';

  @override
  String get homeRowsGenresAndStudios => 'ジャンルとスタジオ';

  @override
  String get homeRowsExternalLists => '外部リスト';

  @override
  String get homeRowsStreamingServices => '配信サービス';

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
  String get pinSynced => 'PIN 同期済み';

  @override
  String get pinResetFailed =>
      'サーバー上の PIN を解除できませんでした。まだ設定されている場合は、サーバー管理者に削除を依頼してください。';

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
  String get screensaverDuringAudio => '音楽とオーディオブックの再生中にも表示';

  @override
  String get screensaverDuringAudioDescription =>
      '音声の再生中にもスクリーンセーバーを起動し、カバーアートが長時間表示され続けるのを防ぎます。';

  @override
  String get sleepAfterIdle => 'テレビをスリープさせるまでの時間';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'この時間ボタンを押さないと Moonfin を終了し、テレビ本体のスクリーンセーバーとスリープタイマーが作動するようにします。一時停止中の再生は先に停止されるため、再開位置は保持されます。';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'この時間、ボタン操作がないと、Apple TV 本体のスクリーンセーバーおよびスリープ設定に画面を戻します。Moonfin は開いたままになるため、続きからすぐに再開できます。';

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
  String get screensaverVisualComponents => '表示コンポーネント';

  @override
  String get screensaverLibraryContent => 'ライブラリコンテンツ';

  @override
  String get screensaverBackdrop => '背景';

  @override
  String get screensaverBackdropBlack => '黒';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => '穏やか';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'オーロラ';

  @override
  String get screensaverAdditionalComponent => '追加コンポーネント';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin ロゴ';

  @override
  String get screensaverComponentRunner => 'ランナー';

  @override
  String get screensaverComponentMovement => '表示要素の動き';

  @override
  String get screensaverComponentPosition => '表示要素の位置';

  @override
  String get screensaverComponentSize => '表示要素のサイズ';

  @override
  String get screensaverSourceLibrariesDefault => 'すべて (デフォルト)';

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
  String get mdblistWatchingNow => 'MDBList で視聴中';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count 人視聴中';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users 人が視聴中 · 映画 $movies 本 · シリーズ $shows 本';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '本日 $users 人が視聴 · 映画 $movies 本 · シリーズ $shows 本';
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
  String get moonbaseAddress => 'Moonbase アドレス';

  @override
  String get pluginConnected => '接続済み';

  @override
  String pluginConnectedVersion(String version) {
    return '接続済み、バージョン $version';
  }

  @override
  String get pluginSyncOn => '同期オン';

  @override
  String get pluginSyncOff => '同期オフ';

  @override
  String get syncProfileDescription =>
      '別のプロフィールを選択するまで、このデバイスは選択したプロフィールと同期します。';

  @override
  String get profileAppliesEverywhere => '全体に適用';

  @override
  String get profileOverridesGlobal => 'グローバル設定を上書き';

  @override
  String get profileThisDevice => 'このデバイス';

  @override
  String get profileLoad => '読み込む';

  @override
  String get profileLoadSubtitle => 'サーバーからこのデバイスへ';

  @override
  String get profileSaveSubtitle => 'このデバイスからサーバーへ';

  @override
  String resetNamedProfile(String profile) {
    return '$profile プロフィールをリセット';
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
  String get genresAndTags => 'ジャンルとタグ';

  @override
  String get seerrDiscoveryRows => 'Seerr のディスカバリー行';

  @override
  String get seerrDiscoverSliders => 'Seerr ディスカバースライダー';

  @override
  String get yourWatchlist => 'マイウォッチリスト';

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
  String get showMissingCollectionItems => 'コレクションの未収録作品を表示';

  @override
  String get showMissingCollectionItemsDesc => 'コレクションページに未追加の作品を含める';

  @override
  String get showSeerrAvailabilityBadges => 'Seerr の提供状況バッジを表示';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'アプリ全体のポスターやシーズンに Seerr のステータスを表示します';

  @override
  String get seerrBadgeStyle => 'バッジのスタイル';

  @override
  String get seerrBadgeStyleDescription =>
      'バッジはポスターの隅に Seerr のドットを表示します。バナーはポスターの上部にステータスを表示します。';

  @override
  String get seerrBadgeStyleBadge => 'バッジ';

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
  String get seerrNotifyNewMediaTitle => '新しいメディアの追加';

  @override
  String get seerrNotifyNewMediaSubtitle => 'サーバーのライブラリに新しく追加されたすべての項目';

  @override
  String get seerrTestNotification => 'テスト通知を送信';

  @override
  String get seerrTestNotificationDesc => 'アプリ内およびバックグラウンドのプッシュ通知の配信を確認';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString台のデバイス',
      one: '1台のデバイス',
    );
    return '$_temp0に送信しました。';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'アプリ内通知を送信しました。サーバーのプッシュ通知は無効になっています。';

  @override
  String get seerrTestNotificationFailed => 'テスト通知の送信に失敗しました';

  @override
  String get seerrPushServerStatus => 'サーバープッシュ';

  @override
  String get seerrPushDeviceStatus => 'デバイスプッシュ';

  @override
  String get seerrPushDeviceRegistered => '登録済み';

  @override
  String get seerrPushDeviceNotRegistered => '未登録';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsSettingsSubtitle => 'サーバーからの通知、おやすみ時間、履歴';

  @override
  String get notificationsSeerrLink => '受け取るリクエスト・問題・ライブラリの通知を選択';

  @override
  String get notificationsLibrarySection => 'ライブラリ';

  @override
  String get notificationsNewEpisodes => '新着エピソード';

  @override
  String get notificationsNewEpisodesDescription =>
      '映画は常に通知されます。視聴中のシリーズは、お気に入りまたは視聴を開始したシリーズです。';

  @override
  String get notificationsNewEpisodesAll => 'すべてのシリーズ';

  @override
  String get notificationsNewEpisodesWatching => '視聴中のシリーズのみ';

  @override
  String get notificationsRecordings => '録画';

  @override
  String get notificationsRecordingsSubtitle => '録画予約が完了または失敗したとき';

  @override
  String get notificationsOtherSection => '他の';

  @override
  String get quietHours => 'おやすみ時間';

  @override
  String get quietHoursSubtitle => 'スマートフォンの通知を一時保留し、終了後にまとめて送信';

  @override
  String get quietHoursStart => '開始';

  @override
  String get quietHoursEnd => '終了';

  @override
  String get notificationHistory => '通知履歴';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未読$countString件',
      one: '未読1件',
      zero: '未読なし',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => '通知はまだありません';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString台のデバイス',
      one: '1台のデバイス',
    );
    return '$_temp0に送信しました。';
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
      other: '$countString台のデバイスは登録が解除されていたため削除しました。',
      one: '1台のデバイスは登録が解除されていたため削除しました。',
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
      other: '$countString台のデバイスに到達できませんでした。',
      one: '1台のデバイスに到達できませんでした。',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'アプリ内通知を送信しました。プッシュ通知に登録されているデバイスがありません。';

  @override
  String get notificationChannelGeneral => '一般';

  @override
  String get notificationChannelRequests => '新しいリクエスト';

  @override
  String get notificationChannelRequestUpdates => 'リクエストの更新';

  @override
  String get notificationChannelIssues => '問題';

  @override
  String get notificationChannelNewMedia => '新着メディア';

  @override
  String get notificationChannelReminders => 'リマインダー';

  @override
  String get notificationChannelMessages => 'サーバーメッセージ';

  @override
  String get notificationChannelWatchParty => 'ウォッチパーティ';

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
    return 'ダウンロード中 · $done / $total';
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
  String get seerrWaitingForImport => 'ダウンロード済み、インポート待ち';

  @override
  String get seerrDownloadStalled => '停滞中';

  @override
  String get seerrDownloadFailed => 'ダウンロードに失敗しました';

  @override
  String get seerrImportBlocked => 'インポートがブロックされています';

  @override
  String get seerrNotFoundYet => 'まだ見つかっていません';

  @override
  String get seerrSearchingIndexers => 'インデクサーを検索中';

  @override
  String seerrNotFoundYetSearched(String when) {
    return '未検出 · 最終検索: $when';
  }

  @override
  String get seerrNotAvailableYet => 'まだ利用できません';

  @override
  String seerrAvailableOn(String date) {
    return '$date に利用可能';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return '次のエピソード: $date';
  }

  @override
  String get seerrGetDifferentRelease => '別のリリースを取得';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service はダウンロードクライアントから $release を削除し、再度取得しないようブロックした上で、別のリリースを検索します。';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return '削除しました。$service が別のリリースを検索しています。';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'ダウンロードを削除できませんでした';

  @override
  String itemsCount(int count) {
    return '$count 件';
  }

  @override
  String get seerrSettings => 'Seerr 設定';

  @override
  String get requestMore => 'さらにリクエスト';

  @override
  String get requestMore4k => '4K で追加リクエスト';

  @override
  String get request => 'リクエスト';

  @override
  String get request4k => '4K をリクエスト';

  @override
  String get requested4k => '4K リクエスト済み';

  @override
  String get cancelRequest => 'キャンセルリクエスト';

  @override
  String get cancelRequest4k => '4K リクエストをキャンセル';

  @override
  String get playInMoonfin => 'Moonfin でプレイする';

  @override
  String get requestedByLabel => 'リクエスト者';

  @override
  String requestedByName(String name) {
    return '$name がリクエスト';
  }

  @override
  String get manageRequests => 'リクエストを管理';

  @override
  String get watchlist => 'ウォッチリスト';

  @override
  String get onWatchlist => 'ウォッチリスト登録済み';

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
  String get removeRequest => 'リクエストを削除';

  @override
  String removeFailedRequestForTitle(String title) {
    return '「$title」の失敗したリクエストを削除します。あとで再リクエストできます。';
  }

  @override
  String get removeFailedRequestRefused =>
      'リクエストは削除されませんでした。再試行されたか、一部がすでに届いています。';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name による「$title」の失敗したリクエストを削除します。あとで再リクエストできます。';
  }

  @override
  String get removeFailedRequestError => 'リクエストを削除できませんでした。もう一度お試しください。';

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
    return '$type を 4K でリクエスト';
  }

  @override
  String get submitRequest => 'リクエストの送信';

  @override
  String get allSeasons => 'オールシーズン';

  @override
  String get seerrSeriesContinuing => 'シリーズ継続中 · 今後のシーズンをリクエスト可能';

  @override
  String get seerrSeriesMatchDescription =>
      'このシリーズを自動で照合できませんでした。下から該当する作品を選択してください。';

  @override
  String get seerrSeriesNoMatch => 'このシリーズに一致する作品が見つからなかったため、リクエストできません。';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr でこのシリーズが見つからないか、接続できませんでした。もう一度お試しいただくか、Seerr でこのシリーズを確認してください。';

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
  String get issueTypeMetadata => '作品情報やアートワーク';

  @override
  String get issueTypeVersion => 'バージョン・エディションの誤り';

  @override
  String get issueDetailsOptional => '詳細 (任意)';

  @override
  String get issueDetailsRequiredHint => '「その他」で報告するには、問題の内容を入力してください。';

  @override
  String issueDetailsTooLong(int max) {
    return '$max 文字以内で入力してください。';
  }

  @override
  String get issueReportPrivate => 'この報告はあなたと管理者のみが閲覧できます。';

  @override
  String get issueReportSharedWithTracker =>
      'この報告は Silo 上であなたと管理者のみが閲覧できます。また、あなたの名前とともに管理者が利用する課題管理ツールにも送信されます。';

  @override
  String get issueReported => '問題を報告しました';

  @override
  String get issueStatusDismissed => '対応見送り';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '報告$count件',
      one: '報告1件',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name 他 $count 人が報告';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'コメントはサーバーの管理者が利用する課題管理ツールにも送信されます。';

  @override
  String get withdrawIssueAction => '問題報告を取り下げる';

  @override
  String get withdrawIssueConfirm => 'この問題報告を取り下げますか？報告内容とコメントが削除されます。';

  @override
  String get deleteSiloIssueConfirm =>
      'この問題を削除しますか？すべての報告とタイムラインが削除されます。問題トラッカー上のコピーは残ります。';

  @override
  String get issueReportDisabled => 'このサーバーでは問題の報告が無効になっています。';

  @override
  String get issueReportUnavailable => 'この作品は現在利用できません。';

  @override
  String get issueReportQuota => '未解決の報告が多すぎます。一部が解決されてから再度報告してください。';

  @override
  String get issueReportLater => '現在、これ以上問題を報告できません。しばらくしてからもう一度お試しください。';

  @override
  String get issueReportFailed => '問題を報告できませんでした。もう一度お試しください。';

  @override
  String get issueActionFailed => 'この問題を更新できませんでした。もう一度お試しください。';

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
      'ライブTVには Emby Premiere が必要です。ない場合、サーバーはチャンネルの取り込みや録画を行えません。';

  @override
  String get adminPremiereNoteBackups =>
      'トライアル終了後、Backup & Restore の利用には Emby Premiere が必要です。';

  @override
  String get adminGeneralRunAtStartup => '起動時にサーバーを実行';

  @override
  String get adminGeneralLaunchWebApp => 'サーバー起動時にブラウザで Web アプリを開く';

  @override
  String get adminGeneralBannerText => 'ホーム画面のバナーテキスト';

  @override
  String get adminGeneralBannerTextHelp => 'すべてのユーザーのホーム画面に表示';

  @override
  String get adminGeneralSectionMaintenance => 'メンテナンスモード';

  @override
  String get adminGeneralMaintenanceMode => 'サーバーをメンテナンスモードにする';

  @override
  String get adminGeneralMaintenanceModeHelp => 'ユーザーにはメンテナンスメッセージのみが表示されます。';

  @override
  String get adminGeneralMaintenanceMessage => 'メンテナンスメッセージ';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      '空欄にすると、各ユーザーの言語で標準のメッセージが表示されます。';

  @override
  String get adminGeneralSectionUpdates => '自動アップデート';

  @override
  String get adminGeneralAutoUpdate => 'サーバーを自動でアップデートする';

  @override
  String get adminGeneralAutoRestart => 'アップデートを適用するために自動で再起動する';

  @override
  String get adminGeneralAutoRestartHelp => 'アクティブなユーザーがいないときのみサーバーを再起動します。';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'システムイベント後 ($event)';
  }

  @override
  String get adminPluginNeedsPremiere => '14日間の無料トライアル後は Emby Premiere が必要';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby は Backup & Restore プラグインを使用してバックアップします。';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore プラグインがインストールされていません。このサーバーをバックアップするには、プラグインカタログからインストールしてください。';

  @override
  String get adminEmbyBackupNow => '今すぐバックアップ';

  @override
  String get adminEmbyFullBackup => 'フルバックアップ';

  @override
  String get adminEmbyLightBackups => 'データベースバックアップ';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name を復元しますか？このサーバーのライブラリ、設定、ユーザー、パスワードが置き換えられ、完了後にサーバーがシャットダウンします。手動で再起動する必要がある場合があります。';
  }

  @override
  String get adminEmbyRestoreServerId => 'サーバー ID を復元';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      '同じバックアップを複数のサーバーに復元する場合はオフにしてください。';

  @override
  String get adminEmbyRestoreShuttingDown =>
      '復元が完了し、サーバーをシャットダウンしています。自動で再起動しない場合は、手動で起動してください。';

  @override
  String get adminHiddenRemotely => 'リモート接続時にログイン画面から非表示にする';

  @override
  String get adminHiddenFromUnusedDevices => 'サインインしたことのないデバイスのログイン画面から非表示にする';

  @override
  String get adminSimultaneousStreamLimitHelp => 'このユーザーが同時に再生できる動画の本数を制限します。';

  @override
  String get adminUnlimited => '無制限';

  @override
  String get adminAutoRemoteQuality => 'リモート自動画質 (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'プレイヤーが自動画質の場合、リモート再生時に使用します。自動検出するには空欄にしてください。';

  @override
  String get adminAllowCameraUpload => 'カメラアップロードを許可';

  @override
  String get adminAllowSubtitleDownloading => '字幕のダウンロードを許可';

  @override
  String get adminAllowMediaConversion => 'メディアの変換を許可';

  @override
  String get adminAllowSyncTranscoding => 'トランスコードが必要なダウンロードを許可';

  @override
  String get adminAllowSharingPersonalItems => '他のユーザーとのプレイリスト共有を許可';

  @override
  String get adminAllowPreferenceAccess => '自分のパスワードとプロフィール画像の変更を許可';

  @override
  String get adminTagMode => 'タグモード';

  @override
  String get adminEmbyConnect => 'Emby 接続';

  @override
  String get adminEmbyConnectUser => 'Emby Connect のユーザー名またはメールアドレス';

  @override
  String get adminEmbyConnectHelp =>
      'サーバーアドレスを知らなくても、どの Emby アプリからでもこのユーザーがサインインできるようになります。';

  @override
  String get adminEmbyConnectLink => '連携';

  @override
  String get adminEmbyConnectUnlink => '連携を解除';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect と連携済み';

  @override
  String get adminEmbyConnectPending => '招待を送信しました。相手が承認すると連携が完了します。';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect との連携を解除しました';

  @override
  String get adminEmbyConnectNotFound =>
      'そのユーザー名またはメールアドレスの Emby Connect アカウントはありません。';

  @override
  String get adminLibImportPlaylists => 'プレイリストファイルをインポート';

  @override
  String get adminLibExcludeFromSearch => '全体検索から除外';

  @override
  String get adminLibForcedSubtitlesOnly => '強制字幕のみダウンロード';

  @override
  String get adminLibImportCollections => 'メタデータダウンローダーからコレクションをインポート';

  @override
  String get adminLibThumbnailInterval => 'プレビューサムネイルの間隔';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return '$count秒ごと';
  }

  @override
  String get adminLibThumbnailAtChapters => 'チャプターマーカーの位置';

  @override
  String get adminLibSaveThumbnailsWithMedia => 'プレビューサムネイルをメディアフォルダーに保存';

  @override
  String get adminLibrarySectionMarkers => 'イントロマーカー';

  @override
  String get adminLibIntroDetection => 'イントロを検出';

  @override
  String get adminLibIntroDetectionDuringScan => 'ライブラリスキャン中にイントロを検出';

  @override
  String get adminProviderEmbyGuide => 'Emby 番組表データ';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'ラインナップを選択してください。何も表示されない場合は、郵便番号を確認してください。ラインナップの利用には Emby Premiere が必要です。';

  @override
  String get adminLiveTvWakeServer => '録画時にサーバーをスリープ解除';

  @override
  String get adminDrawerLiveTvChannels => 'ライブTVチャンネル';

  @override
  String get adminPageDescLiveTvChannels => 'チャンネルのオン・オフと表示順を設定';

  @override
  String get adminLiveTvChannelsEmpty =>
      'チャンネルがまだありません。チューナーを設定し、サーバーがチャンネルをインポートするとここに表示されます。';

  @override
  String get adminTranscodingHwaAdvanced => '詳細設定';

  @override
  String get adminTranscodingHwaHelp => '詳細設定では、ハードウェアコーデックの選択と並べ替えができます。';

  @override
  String get adminTranscodingHwDecoders => '優先するハードウェアデコーダー';

  @override
  String get adminTranscodingHwEncoders => '優先するハードウェアエンコーダー';

  @override
  String get adminTranscodingTempPathHelp =>
      'トランスコーダーが作業ファイルを保存する場所です。空欄にすると、サーバーのデータフォルダーを使用します。';

  @override
  String get adminTranscodingThrottleHelp =>
      '十分なバッファがたまったらトランスコードの速度を下げ、CPU 使用率を抑えます。';

  @override
  String get adminTranscodingDownmixHelp =>
      '音声をダウンミックスする際に音量を上げます。1 にすると元の音量を維持します。';

  @override
  String get adminTranscodingFontExtraction => 'フォントのリアルタイム抽出を許可';

  @override
  String get adminTranscodingMaxResolution => '最大トランスコード解像度';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'アプリがどの画質を要求しても、すべてのトランスコードに適用される上限です。';

  @override
  String get adminTranscodingToneMapSoftware => 'ソフトウェアトランスコードのトーンマッピング';

  @override
  String get adminTranscodingToneMapHardware => 'ハードウェアトランスコードのトーンマッピング';

  @override
  String get adminTranscodingToneMapHelp => 'トランスコード時に HDR 映像が暗く白っぽくなるのを防ぎます。';

  @override
  String get adminNetworkingLocalAddress => 'ローカル IP アドレス';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'サーバーがアプリに通知するローカルアドレスです。空欄にすると自動検出します。';

  @override
  String get adminNetworkingBehindProxy => 'リバースプロキシで HTTPS を処理';

  @override
  String get adminNetworkingExternalDomain => '外部ドメイン';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'リモート接続用のドメインまたはダイナミック DNS 名です。プロトコルやポート番号は含めないでください。カスタム証明書を使用する場合に必要です。';

  @override
  String get adminNetworkingUpnp => '自動ポートマッピングを有効にする';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP を使用して、外部ポートをローカルポートに割り当てようとします。一部のルーターでは対応していません。';

  @override
  String get adminNetworkingProxyHeaders => 'プロキシヘッダーからクライアントアドレスを取得';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'X-Forwarded-For などのヘッダーから各クライアントのアドレスを取得します。リバースプロキシ配下でのみ有効にしてください。';

  @override
  String get adminNetworkingProxyHeadersRemote => 'リモートアドレスを含む場合のみ';

  @override
  String get adminNetworkingIpv4Only => '送信リクエストに IPv4 を使用';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'IPv6 経由でメタデータプロバイダーやその他のサービスに接続できない場合に使用します。';

  @override
  String get adminOnePerLine => '1行に1件ずつ入力';

  @override
  String get adminStreamingStreamLimit => '最大同時動画ストリーム数';

  @override
  String get adminStreamingStreamLimitHelp =>
      'サーバー全体で同時に再生できる動画の数です。0 にすると無制限になります。';

  @override
  String get adminSyncJobsConversions => '変換ジョブ';

  @override
  String get adminSyncJobsDownloads => 'ダウンロードジョブ';

  @override
  String get adminSyncJobsEmpty => 'ジョブはありません';

  @override
  String get adminSyncJobCancel => 'ジョブをキャンセル';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name をキャンセルしてリストから削除しますか？';
  }

  @override
  String get adminSyncJobConverting => '変換中';

  @override
  String get adminSyncJobReady => '転送準備完了';

  @override
  String get adminSyncJobTransferring => '転送中';

  @override
  String get adminSyncJobCompletedWithError => '一部エラーで完了';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'データベース';

  @override
  String get adminPageDescDatabase => 'キャッシュサイズとメンテナンス';

  @override
  String get adminDatabaseWarning =>
      'これらは詳細オプションです。変更する理由がない限り、デフォルトのままにしてください。';

  @override
  String get adminDatabaseCacheSize => 'データベースキャッシュサイズ (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      '各データベースファイルのうち、サーバーがメモリ上に保持する量です。増やすとサーバーが高速になる場合があります。再起動後に反映されます。';

  @override
  String get adminDatabaseOptimize => 'サーバー終了時にデータベースを最適化';

  @override
  String get adminDatabaseOptimizeHelp =>
      '通常は何も行いませんが、必要に応じてサーバーのクエリを改善する分析を実行します。終了に時間がかかる場合があります。';

  @override
  String get adminDatabaseAnalysisLimit => '分析の行数上限';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      '最適化処理で各インデックスから読み取るおおよその行数です。増やすと効果が高まりますが、終了が遅くなる場合があります。';

  @override
  String get adminDatabaseVacuum => '次回起動時にデータベースの Vacuum を実行';

  @override
  String get adminDatabaseVacuumHelp =>
      'データベースファイルを再構築して最小容量に圧縮し、パフォーマンスの向上を図ります。実行中はサーバーを利用できず進行状況も表示されないため、強制終了しないでください。この設定は、起動後に自動でオフになります。';

  @override
  String get adminDrawerCinemaIntros => 'シネマイントロ';

  @override
  String get adminPageDescCinemaIntros => '再生前の予告編とイントロ';

  @override
  String get adminCinemaIntrosPlayBefore => 'イントロを再生する対象';

  @override
  String get adminCinemaIntrosUpcoming => '新作および公開予定の映画の予告編を含める';

  @override
  String get adminCinemaIntrosOlder => '旧作映画の予告編を含める';

  @override
  String get adminCinemaIntrosLibrary => 'ライブラリ内の映画の予告編を含める';

  @override
  String get adminCinemaIntrosLibraryHelp => 'ローカルの予告編の設定が必要です。';

  @override
  String get adminCinemaIntrosCount => '再生する予告編の本数';

  @override
  String get adminCinemaIntrosParental => 'スマートペアレンタルコントロール';

  @override
  String get adminCinemaIntrosParentalHelp => '年齢制限が視聴中のコンテンツ以下の予告編のみを選びます。';

  @override
  String get adminCinemaIntrosUnwatchedOnly => '未視聴のコンテンツでのみイントロを再生';

  @override
  String get adminCinemaIntrosSimilarOnly => '視聴中のコンテンツに似た予告編のみ再生';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp => '共通のジャンル、タグ、スタジオなどをもとに選びます。';

  @override
  String get adminCinemaIntrosCustom => 'カスタムイントロ';

  @override
  String get adminCinemaIntrosCustomPath => 'カスタムイントロのフォルダー';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      '動画を入れたフォルダーです。ランダムに1本選ばれ、予告編の後に再生されます。';

  @override
  String get adminCinemaIntrosCodecPath => 'コーデックイントロのフォルダー';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      '動画を入れたフォルダーです。映像コーデック、音声コーデック、音声プロファイル、またはタグにファイル名が一致する動画が本編の前に再生されます。';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To と DLNA サーバー';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To を有効にする';

  @override
  String get adminDlnaPlayToHelp => 'Emby がネットワーク上のデバイスを検出し、リモート操作できるようになります。';

  @override
  String get adminDlnaServer => 'DLNA サーバーを有効にする';

  @override
  String get adminDlnaServerHelp => 'サーバーから DLNA デバイスへメディアをストリーミングできるようになります。';

  @override
  String get adminDlnaDefaultUser => 'デフォルトユーザー';

  @override
  String get adminDlnaDefaultUserHelp =>
      '接続されたデバイスに表示するライブラリの所有ユーザーです。デバイスプロファイルで上書きできます。';

  @override
  String get adminDlnaDebugLog => 'DLNA デバッグログを有効にする';

  @override
  String get adminDlnaDebugLogHelp => 'ログファイルが大きくなります。トラブルシューティング中のみ有効にしてください。';

  @override
  String get adminDrawerCameraUpload => 'カメラアップロード';

  @override
  String get adminPageDescCameraUpload => 'スマートフォンの写真の保存先';

  @override
  String get adminCameraUploadPath => 'カメラアップロードのフォルダー';

  @override
  String get adminCameraUploadPathHelp =>
      '空欄にするとデフォルトフォルダーを使用します。カスタムフォルダーを使う場合は、ライブラリとしても追加する必要があります。';

  @override
  String get adminCameraUploadSubfolders => 'デバイスごとにサブフォルダーを作成';

  @override
  String get adminDrawerConversions => '変換';

  @override
  String get adminPageDescConversions => '変換済みメディアとダウンロード';

  @override
  String get adminConversionsTempPath => '一時ファイルフォルダー';

  @override
  String get adminConversionsTempPathHelp => '変換中のメディアを一時的に保存する場所です。';

  @override
  String get adminConversionsFullSpeed => '最高速度で変換';

  @override
  String get adminConversionsFullSpeedHelp => '負荷を抑えるため、デフォルトでは低速で変換します。';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'ライセンス状態とキー';

  @override
  String get adminPremiereActive => 'このサーバーでは Premiere がアクティブです。';

  @override
  String get adminPremiereInactive => 'このサーバーには Premiere キーが設定されていません。';

  @override
  String get adminPremiereKeyInvalid =>
      'キーは設定されていますが、アクティブではありません。入力ミスまたは有効期限切れの可能性があります。';

  @override
  String get adminPremiereCurrentKey => '現在のキー';

  @override
  String get adminPremiereNewKey => '新しいキー';

  @override
  String get adminPremiereNewKeyHint =>
      'Emby Premiere のメールに記載されているキーを貼り付けてください。';

  @override
  String get adminPremiereSaveKey => 'キーを保存';

  @override
  String get adminPremiereRemoveKey => 'キーを削除';

  @override
  String get adminPremiereKeyRejected => 'キーは保存されましたが、Emby で承認されませんでした。';

  @override
  String get adminPremiereLoadFailed => 'Premiere のステータスを読み込めませんでした';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere が必要です';

  @override
  String get embyPremiereRequiredBody =>
      'サーバー上で有効な Emby Premiere サブスクリプションが必要です。';

  @override
  String get embyPremiereRequiredSaveBody =>
      '有効な Emby Premiere サブスクリプションが必要です。設定は保持されますが、Premiere が有効になるまで使用されません。';

  @override
  String get embyPremiereLearnMore => '詳しく見る';

  @override
  String get embyPremiereSaveAnyway => 'そのまま保存';

  @override
  String get embyPremiereEnterKey => 'キーを入力';

  @override
  String get adminPremiereNote =>
      'Emby Premiere が必要です。サーバーはこの設定を保持しますが、Premiere が有効になるまで使用しません。';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => '人物';

  @override
  String get adminExternalIdTypeArtist => 'アーティスト';

  @override
  String get adminExternalIdTypeAlbumArtist => 'アルバムアーティスト';

  @override
  String get adminExternalIdTypeOtherArtist => 'その他のアーティスト';

  @override
  String get adminExternalIdTypeReleaseGroup => 'リリースグループ';

  @override
  String get adminExternalIdTypeBook => '書籍';

  @override
  String get adminPlaybackHwAccelWarning =>
      '一部の環境ではハードウェアアクセラレーションが不安定になる場合があります。OS とビデオドライバーを最新の状態に保ち、動画が再生できなくなった場合は「なし」に戻してください。';

  @override
  String get adminLibMetadataChangeHelp =>
      'メタデータ設定の変更は新しいコンテンツに適用されます。既存のコンテンツを更新するには、詳細ページから更新するか、ライブラリを更新してください。';

  @override
  String get adminLibFetcherSettings => '取得設定';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type の画像オプション';
  }

  @override
  String get adminLibFetchImages => '画像を取得';

  @override
  String get adminLibMaxBackdrops => 'アイテムあたりの背景画像の最大数';

  @override
  String get adminLibMinBackdropWidth => '背景画像の最小ダウンロード幅';

  @override
  String get adminImageTypeArt => 'クリアアート';

  @override
  String get adminImageTypeBox => 'ボックス';

  @override
  String get adminImageTypeBoxRear => 'ボックス (裏面)';

  @override
  String get adminImageTypeDisc => 'ディスク';

  @override
  String get adminImageTypeMenu => 'メニュー';

  @override
  String get adminActivityMediaDetails => 'メディア詳細';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      '例: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => '元の言語';

  @override
  String get adminMetadataFieldDateAdded => '追加日';

  @override
  String get adminMetadataFieldArtists => 'アーティスト';

  @override
  String get adminMetadataFieldAlbumArtists => 'アルバムアーティスト';

  @override
  String get adminMetadataFieldAlbum => 'アルバム';

  @override
  String get adminMetadataFieldSeriesName => 'シリーズ名';

  @override
  String get adminMetadataFieldEpisodeNumber => 'エピソード番号';

  @override
  String get adminMetadataFieldSeasonNumber => 'シーズン番号';

  @override
  String get adminMetadataFieldTrackNumber => 'トラック番号';

  @override
  String get adminMetadataFieldDiscNumber => 'ディスク番号';

  @override
  String get adminMetadataFieldAirTime => '放送時刻';

  @override
  String get adminMetadataFieldRuntime => '再生時間 (分)';

  @override
  String get adminMetadataFieldPlaceOfBirth => '出生地';

  @override
  String get adminMetadataFieldBirthDate => '生年月日';

  @override
  String get adminMetadataFieldBirthYear => '生年';

  @override
  String get adminMetadataFieldDeathDate => '没年月日';

  @override
  String get adminMetadataFieldAspectRatio => '元のアスペクト比';

  @override
  String get adminMetadataFieldAirsBeforeSeason => '指定シーズンの前に放送';

  @override
  String get adminMetadataFieldAirsAfterSeason => '指定シーズンの後に放送';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => '指定エピソードの前に放送';

  @override
  String get adminMetadataNamesHelp => '複数の名前はセミコロン (;) で区切ってください。';

  @override
  String get adminMetadataSectionRatings => '評価';

  @override
  String get adminMetadataItemLocked =>
      'このアイテムのメタデータはロックされています。識別する前にロックを解除してください。';

  @override
  String get adminMetadataNameOrIdRequired => '名前または外部 ID を入力してください。';

  @override
  String get adminLibMetadataReaders => 'メタデータリーダー';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return '類似アイテムのプロバイダー: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'メディアセグメントプロバイダー';

  @override
  String get adminLibEnableLibrary => 'ライブラリを有効にする';

  @override
  String get adminLibEnableLibraryHelp => 'ライブラリを無効にすると、すべてのユーザーの表示から非表示になります。';

  @override
  String get adminLibSaveLyricsWithMedia => '歌詞をメディアフォルダーに保存';

  @override
  String get adminLibUseCustomTagDelimiters => 'カスタムタグ区切り文字を使用';

  @override
  String get adminLibCustomTagDelimiters => 'カスタムタグ区切り文字';

  @override
  String get adminLibCustomTagDelimitersHelp => 'タグを分割する区切り文字として扱う文字です。';

  @override
  String get adminLibDelimiterWhitelist => '区切り文字のホワイトリスト';

  @override
  String get adminLibDelimiterWhitelistHelp => 'タグ分割の対象から除外する項目です (1行に1つ)。';

  @override
  String get adminLibDownloadLanguages => 'ダウンロード言語';

  @override
  String get adminLibraryFolderRequired => 'このライブラリにフォルダーを少なくとも1つ追加してください。';

  @override
  String get adminRenameLibraryWarning =>
      'ライブラリの名前を変更すると、すべてのメタデータが失われます。十分にご注意ください。';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'ライブラリ「$name」を削除しますか？ディスク上のファイルは削除されません。';
  }

  @override
  String get adminDeleteLibraryLocations => '以下のメディア保存先がライブラリから削除されます:';

  @override
  String get adminRefreshMode => '更新モード';

  @override
  String get adminRefreshModeScan => '新規および更新されたファイルをスキャン';

  @override
  String get adminRefreshModeMissing => '不足しているメタデータを検索';

  @override
  String get adminReplaceTrickplayImages => '既存のトリックプレイ画像を置換';

  @override
  String get adminRefreshDialogHelp =>
      'メタデータは、ダッシュボードで有効になっている設定とインターネットサービスに基づいて更新されます。';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total 件中 $shown 件';
  }

  @override
  String get adminLiveTvTabSources => 'チューナーと番組表';

  @override
  String get adminLiveTvTabRecordings => '録画';

  @override
  String get adminLiveTvAddTuner => 'チューナーデバイスを追加';

  @override
  String get adminLiveTvEditTuner => 'チューナーデバイスを編集';

  @override
  String get adminLiveTvTunerType => 'チューナーの種類';

  @override
  String get adminLiveTvDetectDevices => 'デバイスを検出';

  @override
  String get adminLiveTvNoNewDevices => '新しいデバイスは見つかりませんでした';

  @override
  String get adminLiveTvDrmNote => 'DRM で保護されたチャンネルはインポートされません。';

  @override
  String get adminLiveTvTunerSaved => 'チューナーを保存しました';

  @override
  String get adminLiveTvDeleteTuner => 'チューナーデバイスを削除';

  @override
  String get adminLiveTvDeleteTunerConfirm => 'このチューナーデバイスを削除してもよろしいですか？';

  @override
  String get adminLiveTvDeleteProvider => '番組表プロバイダーを削除';

  @override
  String get adminLiveTvDeleteProviderConfirm => 'この番組表プロバイダーを削除してもよろしいですか？';

  @override
  String get adminLiveTvProviderSaved => '番組表プロバイダーを保存しました';

  @override
  String get adminLiveTvAddProvider => 'プロバイダーを追加';

  @override
  String get adminLiveTvRefreshGuide => '番組表データを更新';

  @override
  String get adminLiveTvMapChannels => 'チャンネルをマッピング';

  @override
  String get adminLiveTvNoTunerChannels => 'チューナーチャンネルが見つかりませんでした';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV ファイルへのパスまたは URL です。サーバーがファイルを読み取り、更新を確認します。ファイルの作成と更新はご自身で行ってください。';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url でアカウントを作成';
  }

  @override
  String get adminLiveTvSdSignIn => 'サインイン';

  @override
  String get adminLiveTvSdLineup => 'ラインナップ';

  @override
  String get adminLiveTvSdSelectLineup =>
      'ラインナップを選択してください。表示されない場合は、ユーザー名、パスワード、郵便番号を確認してください。';

  @override
  String get adminLiveTvGuideDays => 'ダウンロードする番組表データの日数';

  @override
  String get adminLiveTvGuideDaysHelp =>
      '日数を増やすと、より先の録画予約や番組情報の閲覧が可能になりますが、ダウンロードに時間がかかります。「自動」ではチャンネル数に応じて値が選ばれます。';

  @override
  String get adminLiveTvRecordingPath => 'デフォルトの録画保存先';

  @override
  String get adminLiveTvRecordingPathHelp =>
      '録画ファイルの保存先です。空欄の場合は、サーバーのプログラムデータフォルダーが使用されます。';

  @override
  String get adminLiveTvStartWhenPossible => '可能なときに開始';

  @override
  String get adminLiveTvStopWhenPossible => '可能なときに停止';

  @override
  String get adminLiveTvMinutesBefore => '分前';

  @override
  String get adminLiveTvMinutesAfter => '分後';

  @override
  String get adminLiveTvSectionGuide => '番組表データ';

  @override
  String get adminLiveTvSectionDefaultRecording => 'デフォルトの録画設定';

  @override
  String get adminLiveTvSectionMetadata => '録画メタデータ';

  @override
  String adminUserLastActivity(String time) {
    return '最終アクティビティ $time';
  }

  @override
  String get adminCurrentPassword => '現在のパスワード';

  @override
  String get adminChannelAccess => 'チャンネルアクセス';

  @override
  String get adminDeviceAccess => 'デバイスアクセス';

  @override
  String get adminDeleteFromAllLibraries => 'すべてのライブラリ';

  @override
  String get adminUserDisabledBanner =>
      'このユーザーは無効になっています。再びサインインできるようにするには、「権限」の「無効」をオフにしてください。';

  @override
  String get adminNewPasswordEmpty => '新しいパスワードは空にできません';

  @override
  String get adminScheduleStartBeforeEnd => '開始時刻は終了時刻より前に設定してください';

  @override
  String get adminDashboardAlerts => 'アラート';

  @override
  String get adminSessionGoHome => 'ホーム画面に移動';

  @override
  String get adminPlayMethodRemux => 'リマックス中';

  @override
  String get adminPlayMethodDirectStream => 'ダイレクトストリーム中';

  @override
  String get adminPlayMethodDirectPlay => 'ダイレクト再生中';

  @override
  String get adminLogLevelTrace => 'トレース';

  @override
  String get adminLogLevelDebug => 'デバッグ';

  @override
  String get adminLogLevelInformation => '情報';

  @override
  String get adminLogLevelWarning => '警告';

  @override
  String get adminLogLevelError => 'エラー';

  @override
  String get adminLogLevelCritical => '重大';

  @override
  String get adminLogLevelNone => 'なし';

  @override
  String get adminActivityAllUsers => 'すべてのユーザー';

  @override
  String adminTaskLastRan(String time, String duration) {
    return '前回は $time に実行され、所要時間は $duration でした。';
  }

  @override
  String get adminTaskResultFailed => '失敗';

  @override
  String get adminTaskResultCancelled => 'キャンセル済み';

  @override
  String get adminTaskResultAborted => 'サーバーのシャットダウンにより中断';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds秒';
  }

  @override
  String get adminDeleteTaskTrigger => 'タスクトリガーを削除';

  @override
  String get adminDeleteTaskTriggerConfirm => 'このタスクトリガーを削除してもよろしいですか？';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return '$minutes分ごと';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return '$hours時間ごと';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes分';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours時間';
  }

  @override
  String get adminTimeLimitHours => '制限時間 (時間)';

  @override
  String get adminTranscodingDecodingFor => 'ハードウェアデコードを有効にする対象';

  @override
  String get adminTranscodingThreadCountHelp =>
      'トランスコードで使用できる最大スレッド数です。少なくすると CPU 使用率は下がりますが、スムーズに再生できない場合があります。';

  @override
  String get adminTranscodingThreadMax => '最大';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg のパス';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'サーバーが実行する FFmpeg です。ここでは設定できず、サーバー側で指定します。';

  @override
  String get adminTranscodingAudioSeek => '音声のシーク方式';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ストリームでシークしたときのサーバー側の音声処理方法です。';

  @override
  String get adminTranscodingTrimCopiedAudio => 'コピーした音声をトリミング';

  @override
  String get adminTranscodingTranscodeAudio => '音声をトランスコード';

  @override
  String get adminResumeMinAudiobookMinutes => 'オーディオブック再開の最小時間 (分)';

  @override
  String get adminResumeMinAudiobookHelp => 'この時間より前に停止したオーディオブックは未再生として扱われます。';

  @override
  String get adminResumeAudiobookRemaining => 'オーディオブックで再開可能な残り時間 (分)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      '残り時間がこの分数を下回る状態で停止したオーディオブックは再生済みとして扱われます。';

  @override
  String get adminBrandingSplashSection => 'スプラッシュ画面';

  @override
  String get adminBrandingSectionWebClient => 'Web クライアント';

  @override
  String get adminBrandingSplashSizeHint =>
      'カスタム画像はアスペクト比 16x9、1920x1080 以上のサイズを推奨します。';

  @override
  String get adminNetworkingSectionServerAddress => 'サーバーアドレス設定';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS 設定';

  @override
  String get adminNetworkingSectionRemoteAccess => 'リモートアクセス設定';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP プロトコル';

  @override
  String get adminNetworkingSectionDiscovery => 'ネットワーク検出';

  @override
  String get adminNetworkingSectionFirewall => 'ファイアウォールとプロキシ設定';

  @override
  String get adminNetworkingLocalHttpPort => 'ローカル HTTP ポート番号';

  @override
  String get adminNetworkingLocalHttpPortHelp => 'HTTP サーバーの TCP ポート番号です。';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS ポートで接続を待ち受けます。この設定を反映するには、有効な証明書も設定されている必要があります。';

  @override
  String get adminNetworkingLocalHttpsPort => 'ローカル HTTPS ポート番号';

  @override
  String get adminNetworkingLocalHttpsPortHelp => 'HTTPS サーバーの TCP ポート番号です。';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'サーバー URL にサブディレクトリを追加します (例: https://example.com/jellyfin)。';

  @override
  String get adminNetworkingBindAddress => 'バインドするローカルネットワークアドレス';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP サーバーのローカル IP アドレスを上書きします。空欄のままにするとすべてのアドレスにバインドされます。変更後は再起動が必要です。';

  @override
  String get adminNetworkingLanNetworksHelp =>
      '帯域幅やリモートアクセス制限でローカルとして扱うネットワークの IP アドレスまたは IP/ネットマスクを指定します。空欄のままにすると、すべての RFC1918 アドレスがローカルとして扱われます。';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'このサーバーの前段にあるプロキシの IP アドレスまたはホスト名を指定します。X-Forwarded-For ヘッダーの読み取りに必要です。変更後は再起動が必要です。';

  @override
  String get adminNetworkingCustomCertPath => 'カスタム SSL 証明書パス';

  @override
  String get adminNetworkingCertPathHelp =>
      'カスタムドメインで TLS を使用するための、証明書と秘密鍵を含む PKCS #12 ファイルのパスです。';

  @override
  String get adminNetworkingCertPasswordHelp => '証明書にパスワードが必要な場合は入力してください。';

  @override
  String get adminNetworkingAllowRemote => 'このサーバーへのリモート接続を許可';

  @override
  String get adminNetworkingAllowRemoteHelp => 'オフにすると、すべてのリモート接続がブロックされます。';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'リモートネットワークの IP アドレスまたは IP/ネットマスクを指定します。空欄のままにすると、すべてのリモートアドレスが許可されます。';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'リモート IP アドレスのフィルターモード';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'ローカル HTTP ポートにマッピングされる公開ポートです。';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'ローカル HTTPS ポートにマッピングされる公開ポートです。';

  @override
  String get adminNetworkingAutoDiscoveryLabel => '自動検出を有効にする';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'UDP ポート 7359 でアプリがこのサーバーを検出できるようにします。';

  @override
  String get adminNetworkingSamePublishedUri =>
      '内部アクセスと外部アクセスで同じ公開サーバー URI を使用';

  @override
  String get adminNetworkingPublishedUri => '公開サーバー URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'インターフェースまたはクライアント IP アドレスに応じて、サーバーが返す URI を上書きします。';

  @override
  String get adminNetworkingInternalUri => '内部 URI';

  @override
  String get adminNetworkingInternalUriHelp => '内部アクセス用の公開サーバー URI です。';

  @override
  String get adminNetworkingExternalUri => '外部 URI';

  @override
  String get adminNetworkingExternalUriHelp => '外部アクセス用の公開サーバー URI です。';

  @override
  String get adminNetworkingOtherPublishedUris => 'その他の公開 URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      '特定のサブネットまたはインターフェース用の URI です (subnet=URI の形式で入力)。';

  @override
  String get adminBackupsHelp =>
      'サーバーのスナップショットを作成・復元します。データベース、メタデータ、字幕、トリックプレイ画像を含めることができます。';

  @override
  String get adminBackupDisclaimer => 'ライブラリのサイズによっては、バックアップに時間がかかる場合があります。';

  @override
  String get adminBackupTasksWarningTitle => 'スケジュールされたタスクが実行中です';

  @override
  String get adminBackupTasksWarning =>
      'バックアップを作成する前に、これらのタスクを停止するか、完了するまでお待ちください。';

  @override
  String get adminBackupArchiveNotFound => 'サーバーでこのバックアップアーカイブが見つかりませんでした。';

  @override
  String get adminRestoreInProgress => '復元中';

  @override
  String get adminRestoreWaitingForServer => 'サーバーの復帰を待っています。';

  @override
  String get adminRestoreSucceeded => '復元完了';

  @override
  String get adminLogWatch => '視聴';

  @override
  String get adminLogStopWatching => '視聴を停止';

  @override
  String get adminPluginInstallConfirmTitle => 'プラグインのインストール確認';

  @override
  String get adminPluginInstallDisclaimer =>
      'サードパーティ製プラグインのインストールにはリスクが伴います。不安定なコードや悪意のあるコードが含まれている可能性があり、内容はいつでも変更されることがあります。信頼できる開発元のプラグインのみをインストールし、外部サービスへの問い合わせ、ライブラリスキャンの遅延、バックグラウンド処理の追加など、プラグインの動作内容を把握したうえでご利用ください。';

  @override
  String get adminGroupOverview => '概要';

  @override
  String get adminGroupLibrary => 'ライブラリ';

  @override
  String get adminGroupPlayback => '再生';

  @override
  String get adminGroupPeople => '人々';

  @override
  String get adminGroupSystem => 'システム';

  @override
  String get adminAreasLabel => '管理セクション';

  @override
  String get adminPagesLabel => 'ページ';

  @override
  String get adminPageDescDashboard => 'サーバーの状態、セッション、最近のアクティビティ';

  @override
  String get adminPageDescAnalytics => 'ライブラリのサイズ、コーデック、フォーマット';

  @override
  String get adminPageDescActivity => 'サーバーで発生したすべてのイベント';

  @override
  String get adminPageDescTasks => 'スキャン、クリーンアップ、実行トリガー';

  @override
  String get adminPageDescLibraries => 'フォルダ、スキャナー、メタデータ取得元';

  @override
  String get adminPageDescDisplay => 'ユーザーへのライブラリの表示方法';

  @override
  String get adminPageDescMetadata => 'デフォルトの言語、国、画像';

  @override
  String get adminPageDescNfo => 'Kodi NFO の読み込みと保存';

  @override
  String get adminPageDescLiveTv => 'チューナー、番組表データ、録画';

  @override
  String get adminPageDescTranscoding => 'ハードウェアアクセラレーション、エンコーダー、トーンマッピング';

  @override
  String get adminPageDescResume => '開始済み・再生済みと判定する基準';

  @override
  String get adminPageDescStreaming => 'リモートビットレート制限';

  @override
  String get adminPageDescTrickplay => 'シーク時のプレビューサムネイル';

  @override
  String get adminPageDescUsers => 'アカウント、アクセス権、ペアレンタルコントロール';

  @override
  String get adminPageDescDevices => 'サインイン中のデバイスとデバイス名';

  @override
  String get adminPageDescApiKeys => 'アプリとスクリプト用のキー';

  @override
  String get adminPageDescSettings => 'サーバー名、言語、パス、パフォーマンス';

  @override
  String get adminPageDescBranding => 'ログインメッセージ、カスタム CSS、スプラッシュ画面';

  @override
  String get adminPageDescNetworking => 'ポート、HTTPS、LAN、リモートアクセス';

  @override
  String get adminPageDescPlugins => 'インストール済みプラグインとカタログ';

  @override
  String get adminPageDescRepositories => 'プラグインの取得元';

  @override
  String get adminPageDescBackups => 'サーバーバックアップの作成と復元';

  @override
  String get adminPageDescLogs => 'サーバーログファイル';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count 件の設定を検索';
  }

  @override
  String get adminSearchNoResults => '一致する設定がありません';

  @override
  String get adminSearchClear => '検索をクリア';

  @override
  String get adminUnsavedChanges => '未保存の変更';

  @override
  String get adminDiscard => '破棄';

  @override
  String get adminLeaveTitle => '未保存の変更を破棄しますか？';

  @override
  String get adminLeaveMessage => 'このページの変更はまだ保存されていません。';

  @override
  String get adminKeepEditing => '編集を続ける';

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
  String get adminMetadataFieldCustomRating => 'カスタムレーティング';

  @override
  String get adminMetadataFieldTagline => 'キャッチフレーズ';

  @override
  String get adminMetadataFieldOverview => '概要';

  @override
  String get adminMetadataFieldDisplayOrder => '表示順';

  @override
  String get adminMetadataDisplayOrderAired => '放送順';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => '初回放送日順';

  @override
  String get adminMetadataDisplayOrderAbsolute => '絶対値';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'デジタル';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'ストーリーアーク';

  @override
  String get adminMetadataDisplayOrderProduction => '制作順';

  @override
  String get adminMetadataDisplayOrderTv => 'テレビ';

  @override
  String get adminMetadataDisplayOrderAlternate => '代替順';

  @override
  String get adminMetadataDisplayOrderRegional => '地域別';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => '代替 DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => '更新日';

  @override
  String get adminMetadataDisplayOrderSortName => '並べ替え名';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'リリース日';

  @override
  String get adminMetadataSettings => 'メタデータ設定';

  @override
  String get adminMetadataDownloadLanguage => '優先するダウンロード言語';

  @override
  String get adminMetadataCountryRegion => '国/地域';

  @override
  String get adminMetadataInheritHelp =>
      '親アイテムまたはサーバーのデフォルト設定を引き継ぐ場合は、「デフォルト」のままにしてください。';

  @override
  String get adminMetadataField3DFormat => '3Dフォーマット';

  @override
  String get adminMetadataPersonKindActor => '俳優';

  @override
  String get adminMetadataPersonKindDirector => '監督';

  @override
  String get adminMetadataPersonKindComposer => '作曲家';

  @override
  String get adminMetadataPersonKindWriter => '脚本';

  @override
  String get adminMetadataPersonKindGuestStar => 'ゲスト出演';

  @override
  String get adminMetadataPersonKindProducer => 'プロデューサー';

  @override
  String get adminMetadataPersonKindConductor => '指揮者';

  @override
  String get adminMetadataPersonKindLyricist => '作詞家';

  @override
  String get adminMetadataPersonKindArranger => '編曲家';

  @override
  String get adminMetadataPersonKindEngineer => 'エンジニア';

  @override
  String get adminMetadataPersonKindMixer => 'ミキサー';

  @override
  String get adminMetadataPersonKindRemixer => 'リミキサー';

  @override
  String get adminMetadataPersonKindCreator => 'クリエイター';

  @override
  String get adminMetadataPersonKindArtist => 'アーティスト';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'アルバムアーティスト';

  @override
  String get adminMetadataPersonKindAuthor => '著者';

  @override
  String get adminMetadataPersonKindIllustrator => 'イラストレーター';

  @override
  String get adminMetadataPersonKindPenciller => 'ペンシラー';

  @override
  String get adminMetadataPersonKindInker => 'インカー';

  @override
  String get adminMetadataPersonKindColorist => 'カラーリスト';

  @override
  String get adminMetadataPersonKindLetterer => 'レタラー';

  @override
  String get adminMetadataPersonKindCoverArtist => 'カバーアーティスト';

  @override
  String get adminMetadataPersonKindEditor => '編集者';

  @override
  String get adminMetadataPersonKindTranslator => '翻訳者';

  @override
  String get adminMetadataPersonKindNarrator => 'ナレーター';

  @override
  String get adminMetadataAirDays => '放送曜日';

  @override
  String get adminMetadataLockItem => 'このアイテムをロックして、今後のメタデータ変更を防止';

  @override
  String get adminMetadataEnabledFields => '有効なフィールド';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'フィールドのチェックを外すとロックされ、データの変更を防げます。';

  @override
  String get adminMetadataLockFieldName => '名前';

  @override
  String get adminMetadataLockFieldOverview => '概要';

  @override
  String get adminMetadataLockFieldGenres => 'ジャンル';

  @override
  String get adminMetadataLockFieldOfficialRating => '年齢制限';

  @override
  String get adminMetadataLockFieldCast => '人々';

  @override
  String get adminMetadataLockFieldProductionLocations => '製作地';

  @override
  String get adminMetadataLockFieldBirthLocation => '出身地';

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
  String get adminPluginsRestartRequired => '再起動が必要です';

  @override
  String get adminPluginsNoSearchResults => '検索に一致するプラグインはありません';

  @override
  String get adminPluginsNoneInstalled => 'プラグインがインストールされていません';

  @override
  String get adminPluginsNoneActive => 'アクティブなプラグインはありません';

  @override
  String get adminPluginsNoneRequireRestart => 'サーバーの再起動が必要なプラグインはありません';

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
  String get syncPlayRepeatSubtitle => '1件または再生キュー全体をリピート再生';

  @override
  String get syncPlayRepeatOne => '1つ';

  @override
  String get syncPlayShuffleSubtitle => '再生キューを順番どおり、またはシャッフルして再生';

  @override
  String get syncPlayShuffleModeShuffled => 'シャッフル';

  @override
  String get syncPlayShuffleModeSorted => 'ソート済み';

  @override
  String get syncPlayParticipantYou => 'あなた';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => '再生キューは空';

  @override
  String get syncPlayOthersCanJoinHint =>
      'このグループが存在する間、他のユーザーは各自の SyncPlay 画面から参加できます。';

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
  String get syncPlayCreateGroupSubtitle => '参加したみんなと一緒に視聴できます';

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
    return '参加できるグループ · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => '利用可能なグループがありません';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'このサーバーで他のユーザーが作成したグループがここに表示されます。';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay グループに参加しますか?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay グループに参加すると、現在の再生キューが置き換えられる場合があります。続く？';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'グループに参加すると、現在の再生キューが置き換わる場合があります。';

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
  String get kidsMode => 'キッズモード';

  @override
  String get kidsModeSubtitle => 'アプリの表示をシンプルにし、終了時に PIN でロックします';

  @override
  String get kidsModeExit => 'キッズモードを終了';

  @override
  String get kidsModeExitSubtitle => '通常モードに戻すには PIN を入力してください';

  @override
  String get kidsModeNoPin =>
      'このデバイスにはキッズモードの PIN が設定されていないため、キッズモードはオンのままになります。アプリのデータを消去するとオフにできます。';

  @override
  String get kidsShowsTitle => 'マイばんぐみ';

  @override
  String get kidsShowsSayIt => 'こえでさがす';

  @override
  String get kidsShowsSpellIt => 'もじでさがす';

  @override
  String get kidsShowsEmpty => 'まだ、ばんぐみがないよ';

  @override
  String get kidsSpellPickLetter => 'もじをえらんでね';

  @override
  String kidsSpellNoMatch(String letters) {
    return '「$letters」は見つかりませんでした';
  }

  @override
  String get kidsSpellTryAnother => 'ほかの文字を試すか、ここから選んでください';

  @override
  String get kidsMoviesTitle => 'マイえいが';

  @override
  String get kidsMoviesEmpty => 'まだ、えいががないよ';

  @override
  String get kidsGamesTitle => 'マイゲーム';

  @override
  String get kidsGamesEmpty => 'まだ、ゲームがないよ';

  @override
  String kidsHomeGreeting(String name) {
    return 'こんにちは、$name！';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names におねがいする';
  }

  @override
  String get kidsModeAskSubtitle => 'キッズモードをオフにするようメッセージを送ります';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first か $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names のお返事を待っています';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title が「いいよ」と言いました';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title が「今はだめ」と言いました';
  }

  @override
  String get kidsModeAskEnded => 'お返事がありませんでした。あとでもう一度おねがいできます。';

  @override
  String get kidsModeAskFailed => 'メッセージが届きませんでした。もう一度お試しください。';

  @override
  String kidsAskTitle(String name) {
    return '$name がキッズモードの終了をリクエストしています';
  }

  @override
  String kidsAskBody(String name) {
    return '承認すると $name が使用中のデバイスのキッズモードがオフになります。';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name のキッズモードをオフにしています';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name のキッズモードはオンのままです';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title がすでに回答しました';
  }

  @override
  String get kidsAskGone => 'このリクエストは終了しました';

  @override
  String get kidsAskInKidsMode => 'このデバイスはキッズモード中のため、保護者の方のデバイスから回答してください。';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name に切り替えるには、キッズモードの PIN を入力してください';
  }

  @override
  String get kidsPlayerWords => '画面の文字';

  @override
  String get kidsPlayerAlmostDone => 'もうすぐおわり！';

  @override
  String get pinIncorrect => '間違ったPIN';

  @override
  String pinTryAgainIn(String wait) {
    return '試行回数が上限に達しました。$wait 後に再試行してください。';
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
  String get removeFromPlaylist => 'プレイリストから削除';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist から $item を削除しますか？';
  }

  @override
  String get removeFromPlaylistFailed => 'プレイリストから削除できませんでした';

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
  String get playerTooltipPictureInPicture => 'ピクチャ・イン・ピクチャ';

  @override
  String get playerTooltipExitPictureInPicture => 'ピクチャ・イン・ピクチャを終了';

  @override
  String get playerPlayingInPictureInPicture => 'ピクチャ・イン・ピクチャで再生中';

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
  String get playerTooltipMinimize => 'プレイヤーを最小化';

  @override
  String get miniPlayerOpenPlayer => 'プレイヤーを開く';

  @override
  String get contextMenuMarkWatched => '監視済みとしてマークする';

  @override
  String get contextMenuMarkUnwatched => '未視聴としてマークする';

  @override
  String get contextMenuAddToFavorites => 'お気に入りに追加';

  @override
  String get contextMenuRemoveFromFavorites => 'お気に入りから削除';

  @override
  String get contextMenuGoToSeason => 'シーズンへ移動';

  @override
  String get contextMenuGoToSeries => 'シリーズへ';

  @override
  String get contextMenuHideFromContinueWatching => '「視聴を続ける」から削除';

  @override
  String get contextMenuHideFromNextUp => '「次のエピソード」から削除';

  @override
  String get contextMenuAddToCollection => 'コレクションに追加';

  @override
  String get contextMenuRemoveFromCollection => 'コレクションから削除';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$item を $collection から削除しますか？この項目はライブラリに残ります。';
  }

  @override
  String get removeFromCollectionFailed => 'コレクションから削除できませんでした';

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
      'このサーバーの証明書は信頼されていません。ご自身のサーバーで自己署名証明書またはプライベート証明書を使用している場合は、ここで許可できます。';

  @override
  String get clientCertTitle => 'クライアント証明書';

  @override
  String clientCertHost(String host) {
    return '$host 用の証明書';
  }

  @override
  String get clientCertChooseFile => 'ファイルを選択';

  @override
  String get clientCertPassword => '証明書のパスワード';

  @override
  String get clientCertStartUpload => 'スマートフォンから送信';

  @override
  String get clientCertUploadHint =>
      'スマートフォンでこのコードを読み取るか、ブラウザでアドレスを開き、ファイルを選択してパスワードを入力してください。';

  @override
  String get clientCertStopUpload => '待機を中止';

  @override
  String get clientCertNoFileData => 'ファイルを読み込めませんでした。もう一度お試しください。';

  @override
  String get clientCertPickFailed => 'ファイル選択画面を開けませんでした。';

  @override
  String get clientCertUploadFailed => 'アップロードページを開始できませんでした。もう一度お試しください。';

  @override
  String get clientCertNoSecureStorage =>
      'このデバイスにはセキュアストレージがないため、証明書を保存できません。Linux では libsecret をインストールして、もう一度お試しください。';

  @override
  String get clientCertDecodeFailed =>
      'このファイルを証明書として読み込めませんでした。.p12 または .pfx ファイルであることを確認してください。';

  @override
  String get clientCertWrongPassword => '入力したパスワードではこの証明書のロックを解除できません。';

  @override
  String get clientCertRequired =>
      'このサーバーにはクライアント証明書 (mTLS) が必要です。続行するには、このホスト用の証明書を追加してください。';

  @override
  String clientCertExpired(String date) {
    return 'このサーバーの証明書は $date に有効期限が切れました。続行するには置き換えてください。';
  }

  @override
  String get clientCertAddButton => 'クライアント証明書を追加';

  @override
  String get settingsClientCertificates => 'クライアント証明書';

  @override
  String get settingsClientCertificatesSubtitle =>
      '証明書を要求するサーバー (mTLS) にこのアプリが提示する証明書';

  @override
  String get clientCertSubject => 'サブジェクト';

  @override
  String clientCertExpires(String date) {
    return '有効期限: $date';
  }

  @override
  String get clientCertReplace => '置き換え';

  @override
  String get clientCertAdd => '証明書を追加';

  @override
  String get clientCertAddHostPrompt => '証明書が必要なサーバーホストはどれですか？';

  @override
  String get itemBlockedByParentalControls => 'このコンテンツは利用できません';

  @override
  String get blockedRatingsCeilingHint =>
      '指定したレーティングをブロックすると、それより厳しいレーティングもすべてブロックされます。';

  @override
  String get blockedRatingsUnrankedSection => 'このレーティングのみブロック';

  @override
  String get settingsHomePage => 'ホームページ';

  @override
  String get settingsTwentyFourHourClock => '24時間時計';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      '時計が表示される場所では常に 24 時間形式を使用します';

  @override
  String get settingsDateFormat => '日付形式';

  @override
  String get settingsDateFormatDescription =>
      'カレンダーやリリース日の表示を「月 / 日」「日 / 月」「地域のデフォルト」から選択';

  @override
  String get dateFormatSystem => '地域のデフォルト';

  @override
  String get dateFormatMonthDay => '月 / 日 (Nov 10)';

  @override
  String get dateFormatDayMonth => '日 / 月 (10 Nov)';

  @override
  String get settingsShowShuffleButtonInNavigation => 'ナビゲーションバーにシャッフルボタンを表示する';

  @override
  String get settingsShowGenresButtonInNavigation => 'ナビゲーションバーにジャンルボタンを表示する';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'ナビゲーションバーにお気に入りボタンを表示する';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'サーバーにライブTVライブラリがある場合、ナビゲーションバーにライブTVボタンを表示します';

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
  String get useNativeEmulator => 'ネイティブエミュレーション';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS の Web プレイヤーではなく、ネイティブコアでゲームをプレイ';

  @override
  String get emulatorCores => 'エミュレーターコア';

  @override
  String get emulatorCoresSubtitle => 'ゲームをネイティブでプレイするためのシステムをダウンロード';

  @override
  String get emulatorCoresDescription =>
      'インストールするシステムを選択してください。コアは libretro プロジェクトによって提供されており、ブラウザ表示ではなくネイティブでゲームを実行できます。';

  @override
  String get emulatorCoreDownloading => 'ダウンロード中';

  @override
  String get emulatorCoreUnavailable => 'このデバイスでは利用できません';

  @override
  String get emulatorCoreDownloadFailed =>
      'コアをダウンロードできませんでした。接続を確認して、もう一度お試しください。';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system の設定をデフォルトにリセット';
  }

  @override
  String get emulatorCoreSettingsReset => '設定をデフォルトにリセットしました。';

  @override
  String get emulatorCoreResetSettingsFailed =>
      '設定をリセットできませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get downloadedGames => 'ダウンロード済みのゲーム';

  @override
  String get downloadedGamesSubtitle => 'ゲームファイルが使用している容量を解放';

  @override
  String get downloadedGamesDescription =>
      'ゲームはプレイ前にこのデバイスにコピーされます。プレイし終わったゲームを削除すると空き容量を確保できます。セーブデータはサーバーに保存されているため、削除されません。';

  @override
  String get downloadedGamesEmpty => 'このデバイスにダウンロードされたゲームはまだありません。';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'ゲーム $count 本、$size';
  }

  @override
  String get removeAllDownloadedGames => 'すべて削除';

  @override
  String removeDownloadedGameConfirm(String title) {
    return '$title をこのデバイスから削除しますか？次回プレイするときに再ダウンロードされます。';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'ダウンロード済みのゲームをすべてこのデバイスから削除しますか？次回プレイするときに再ダウンロードされます。';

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
    return '$segment セグメント';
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
  String get settingsSkipButtonAutoHide => 'スキップボタンを自動で非表示';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'イントロとアウトロのスキップボタンを数秒後に自動で非表示にします。';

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
  String get settingsRedetectDisplay => 'ディスプレイを再検出';

  @override
  String get settingsRedetectDisplayDescription =>
      'テレビが対応している HDR フォーマットを再確認します。テレビやレシーバーの電源を後から入れた際に、Dolby Vision や HDR10 の作品がトランスコードされる場合に使用してください。';

  @override
  String get settingsDisplayIsSdr => 'このテレビは HDR 非対応';

  @override
  String get settingsDisplayIsSdrDescription =>
      'このディスプレイで HDR 対応の通知を停止します。テレビが実際には表示できない HDR が検出され続ける場合にのみ使用してください。';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ディスプレイを再検出しました: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR フォーマットが検出されませんでした';

  @override
  String get settingsDisplayMarkedSdr => 'ディスプレイを SDR として保存しました';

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
  String get settingsHideControlsAfter => 'コントロールを非表示にする時間';

  @override
  String get settingsHideControlsAfterDescription =>
      '最後のボタン操作、タップ、またはマウス移動から、プレイヤーのコントロールが画面に表示され続ける時間。';

  @override
  String get settingsHdrControlsDimming => 'HDR 再生時にコントロールを暗くする';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR 映像の横では白が強く光って見えるため、再生中はプレイヤーのコントロールをこの分だけ暗くします。';

  @override
  String get settingsBitstreamAc3ToExternalDecoder => 'ビットストリーム AC3 から外部デコーダへ';

  @override
  String get settingsCinemaMode => 'シネマモード';

  @override
  String get settingsCinemaModeSubtitle => '本編の前にトレーラー/プレロールを再生する';

  @override
  String get settingsCinemaModeEpisodes => 'エピソードでシネマモードを使用';

  @override
  String get settingsCinemaModeEpisodesSubtitle => 'TVエピソードの再生前にもプレロール映像を再生';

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
      'Dolby Vision / HDR10+ 作品を HDR10+ で再生';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ も含む動画から Dolby Vision レイヤーを除外します。音声のみで画面が真っ暗になる場合はオンにしてください。';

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
  String get libraryCardTitles => 'ポスターの下にタイトルを表示';

  @override
  String get libraryCardTitlesDescription =>
      'ライブラリグリッドのアートワークの下に、各アイテムのタイトルと詳細を表示します。';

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
      'このテーマをダウンロードできませんでした。接続を確認して、もう一度お試しください。';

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
      'サーバー上のテーマと、テーマストアから保存したテーマです。ここで削除できるのはテーマストアのテーマのみです。';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • 現在使用中';
  }

  @override
  String get savedThemesDeleteTooltip => '保存したテーマを削除';

  @override
  String get savedThemesManageSubtitle => 'このデバイスにダウンロードしたプラグインのテーマを管理します';

  @override
  String get themePreview => 'プレビュー';

  @override
  String get themePreviewKeep => '保つ';

  @override
  String get themePreviewRevert => '元に戻す';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName には独自のレイアウトがあります';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'このデバイスでもそのレイアウトを使用しますか？変更される項目: $settings。';
  }

  @override
  String get themeLayoutUse => 'このレイアウトを適用';

  @override
  String get themeLayoutKeepMine => '現在の設定を維持';

  @override
  String get themeLayoutRestore => '以前のレイアウトに戻す';

  @override
  String get themeLayoutScreens => '詳細ページのレイアウト';

  @override
  String get themeLayoutMediaBar => 'メディアバーのレイアウト';

  @override
  String get themeScreenLayouts => 'テーマのレイアウトを使用';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '上のモードの代わりに、$themeName 独自のレイアウトでメディアバーを表示';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '上のスタイルの代わりに、$themeName 独自のレイアウトでこのページを表示';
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
  String get homeRowsStyleCarousel => 'カルーセル';

  @override
  String get homeRowsSection => 'ホーム行';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'クラシックは行ごとの画像タイプと情報オーバーレイを維持します。モダンは縦長から横長へ変化する行を使用します。';

  @override
  String get modernCardsOnMyMediaRow => 'マイメディア行にモダンカードを表示';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'フォーカス時に拡大するカスタマイズ可能なポスターを表示します。オフにすると、常に横長のサムネイルが表示されます。';

  @override
  String get homeRowsAllRows => 'すべての行';

  @override
  String get homeRowsAllRowsTypeDescription => '「すべての行」に従うに設定された行で使用されます';

  @override
  String get homeRowsAllRowsImageTypeDescription => '「すべての行」に従うに設定された行のカード画像';

  @override
  String get homeRowTypeCarouselDescription => '行の下に詳細パネルを表示';

  @override
  String get homeRowTypeModernDescription => 'カードの下に短い情報を表示';

  @override
  String get homeRowTypeClassicDescription => '画像タイプを選択し、ホーム上部に詳細を表示';

  @override
  String get homeRowTypeClassicPlainDescription => 'カードの形状を維持し、詳細は非表示';

  @override
  String get homeRowFollowAllRows => '「すべての行」に従う';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '現在は $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return '「すべての行」に従う ($type)';
  }

  @override
  String get homeRowDetailsOn => '詳細オン';

  @override
  String get homeRowDetailsOff => '詳細オフ';

  @override
  String get homeRowDetailsCarouselDescription => 'フォーカス中の項目の詳細を行の下のパネルに表示します';

  @override
  String get homeRowDetailsModernDescription => 'フォーカス中の項目の評価と概要をカードの下に表示します';

  @override
  String get homeRowDetailsClassicDescription => 'フォーカス中の項目の詳細をホーム上部に表示します';

  @override
  String get homeRowImageTypeDescription => 'この行のカード画像';

  @override
  String get homeRowOptions => 'オプション';

  @override
  String get homeRowShowOnHome => 'ホームに表示';

  @override
  String get homeRowMusicNote =>
      '音楽の行は正方形のカバーを維持し、詳細を表示しないため、カルーセル・画像タイプ・詳細は利用できません。';

  @override
  String get homeRowMyMediaNote =>
      'マイメディアはライブラリタイルを維持し、詳細を表示しないため、カルーセル・画像タイプ・詳細は利用できません。';

  @override
  String get homeRowMergedNextUpNote =>
      '「視聴を続ける」と統合されています。表示スタイルは「視聴を続ける」の設定が適用されます。';

  @override
  String get sortOrder => '並べ替え順';

  @override
  String get ascending => '昇順';

  @override
  String get descending => '降順';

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
  String get favoritesRowSortOrderDescription => 'お気に入り行を昇順または降順で並べ替えます。';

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
  String get collectionsRowSortOrderDescription => 'コレクション行を昇順または降順で並べ替えます。';

  @override
  String get collectionsRowShowEpisodes => '個別のエピソードを表示';

  @override
  String get collectionsRowShowEpisodesSubtitle => 'シリーズを展開して、各エピソードを個別に表示します。';

  @override
  String get displayGenresRows => 'ジャンルの行を表示';

  @override
  String get displayGenresRowsSubtitle => 'ジャンルの行をホームセクションに表示します。';

  @override
  String get genresRowSorting => 'ジャンルの行の並び順';

  @override
  String get genresRowSortingDescription => 'ジャンルの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get genresRowSortOrderDescription => 'ジャンル行を昇順または降順で並べ替えます。';

  @override
  String get genresRowItems => 'ジャンルの行のアイテム';

  @override
  String get genresRowItemsDescription => 'ジャンルの行に映画、シリーズ、またはその両方を表示します。';

  @override
  String get displayStudiosRows => 'スタジオの行を表示';

  @override
  String get displayStudiosRowsSubtitle => 'ホームセクションに「スタジオ」行を表示します。';

  @override
  String get sinceYouWatched => '視聴した作品に基づくおすすめ';

  @override
  String get sinceYouWatchedRowTitle => '視聴した作品から';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return '「$title」を視聴したあなたへ';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '「視聴したあなたへ」行 $number';
  }

  @override
  String get displaySinceYouWatchedRows => '「視聴したあなたへ」行を表示';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'ホームセクションの「視聴したあなたへ」行を表示・カスタマイズします。';

  @override
  String get sinceYouWatchedSource => 'おすすめのソース';

  @override
  String get sinceYouWatchedSourceDescription =>
      'おすすめの取得元を選択します (独自のローカルアルゴリズムによる Moonfin おすすめ、メディアサーバーによるサーバーおすすめ、または TMDb の類似度指標。注: オンラインのおすすめには Seerr との連携が必要です)。';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'サーバーのおすすめ';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb 類似度';

  @override
  String get sinceYouWatchedSourceType => 'ソースの種類';

  @override
  String get sinceYouWatchedSourceTypeDescription => 'おすすめに表示するアイテムの種類を選択します';

  @override
  String get sinceYouWatchedSourceItem => 'ソース項目';

  @override
  String get sinceYouWatchedSourceItemDescription => 'おすすめの基準にする作品を選択します';

  @override
  String get sinceYouWatchedRecentlyWatched => '最近視聴した順';

  @override
  String get sinceYouWatchedNumRows => '追加する行数';

  @override
  String get sinceYouWatchedNumRowsDescription => '表示する「視聴したあなたへ」行の数を選択 (1〜5)';

  @override
  String get sinceYouWatchedIncludeWatched => '過去に視聴した作品を含める';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle => 'おすすめに視聴済みの作品を含める';

  @override
  String get studiosRowSorting => 'スタジオ行の並べ替え';

  @override
  String get studiosRowSortingDescription => 'スタジオ行を名前順や最近追加順などで表示します。';

  @override
  String get studiosRowSortOrderDescription => '昇順または降順から並べ替え順を選択します。';

  @override
  String get selectStudiosToInclude => '含めるスタジオを選択';

  @override
  String get selectStudiosToIncludeDescription => 'ホームの行に含めるスタジオを選択します。';

  @override
  String get selectAllStudios => 'すべて選択';

  @override
  String get deselectAllStudios => 'すべて選択解除';

  @override
  String get tvStudiosFilter => 'TVスタジオ';

  @override
  String get movieStudiosFilter => '映画スタジオ';

  @override
  String get selectedStudiosFilter => '選択中のスタジオ';

  @override
  String get unselectedStudiosFilter => '未選択のスタジオ';

  @override
  String get filtersHeader => 'フィルター';

  @override
  String get showHeader => '表示';

  @override
  String get displayPlaylistsRows => 'プレイリストの行を表示';

  @override
  String get displayPlaylistsRowsSubtitle => 'プレイリストの行をホームセクションに表示します。';

  @override
  String get playlistsRowSorting => 'プレイリストの行の並び順';

  @override
  String get playlistsRowSortingDescription => 'プレイリストの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get playlistsRowSortOrderDescription => 'プレイリスト行を昇順または降順で並べ替えます。';

  @override
  String get playlistsRowShowEpisodes => '個別のエピソードを表示';

  @override
  String get playlistsRowShowEpisodesSubtitle => 'シリーズを展開して、各エピソードを個別に表示します。';

  @override
  String get displayAudioRows => 'オーディオの行を表示';

  @override
  String get displayAudioRowsSubtitle => 'オーディオの行をホームセクションに表示します。';

  @override
  String get audioRowsSorting => 'オーディオの行の並び順';

  @override
  String get audioRowsSortingDescription => 'オーディオの行を追加日、公開日、名前順などで並べ替えます。';

  @override
  String get audioRowsSortOrderDescription => '音声行を昇順または降順で並べ替えます。';

  @override
  String get sorting => '並べ替え';

  @override
  String get imdbRowsSorting => 'IMDb 行の並べ替え';

  @override
  String get imdbRowsSortingDescription => 'IMDb の行を名前、公開日、評価などで並べ替えます。';

  @override
  String get imdbRowsSortOrderDescription => 'IMDb の行を昇順または降順で並べ替えます。';

  @override
  String get tmdbRowsSorting => 'TMDB 行の並べ替え';

  @override
  String get tmdbRowsSortingDescription => 'TMDB の行を名前、公開日、評価などで並べ替えます。';

  @override
  String get tmdbRowsSortOrderDescription => 'TMDB の行を昇順または降順で並べ替えます。';

  @override
  String get seerrRowsSorting => 'Seerr 行の並べ替え';

  @override
  String get seerrRowsSortingDescription => 'Seerr の行を名前、公開日、評価などで並べ替えます。';

  @override
  String get seerrRowsSortOrderDescription => 'Seerr の行を昇順または降順で並べ替えます。';

  @override
  String get externalRowSortDefault => 'デフォルト (リスト順)';

  @override
  String get externalRowSortName => '名前';

  @override
  String get externalRowSortReleaseDate => '発売日';

  @override
  String get externalRowSortRating => '評価';

  @override
  String get externalRowSortPopularity => '人気度';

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
  String get locallyDecodedCodecs => 'ローカルでデコードするコーデック';

  @override
  String get transcodeTargetCodecs => 'トランスコード先のコーデック';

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
  String get hevcSoftwareDirectPlay => 'HEVC をダイレクト再生 (ソフトウェアデコード)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'サーバーにトランスコードさせず、1080p 以下の HEVC を元のファイルからそのまま再生します。この Apple TV ではソフトウェアデコードとなるため、負荷の高い 10ビットや高ビットレートのファイルでは映像がカクつく場合があります。';

  @override
  String get av1SoftwareUhdDirectPlay => '4K AV1 をダイレクト再生 (ソフトウェアデコード)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'サーバーにトランスコードさせず、HDR10 を含む 1080p を超える AV1 を元のファイルからそのまま再生します。このデバイスでは AV1 をソフトウェアデコードするため、負荷の高い 4K や高ビットレートのファイルでは映像がカクつく場合があります。';

  @override
  String get cadenceSlowdown => '60 Hz TV で 24 fps を滑らかに再生';

  @override
  String get cadenceSlowdownSubtitle =>
      '「フレームレートに合わせる」がオフのときに、24 fps の動画を 0.1% 遅く再生し、コマ落ちせずに TV に合わせます。音声をレシーバーへパススルー出力している場合は使用されません。';

  @override
  String get upscaleLowResolutionVideo => '1080p 未満の動画をアップスケール';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'SD および 720p の動画を画面に合わせて鮮明にします。iOS、tvOS、または macOS 26 が必要で、消費電力が増加します。HDR および Dolby Vision は通常どおり再生されます。';

  @override
  String get upscaleFullHdVideo => '1080p の動画をアップスケール';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K TV など 1080p を超える画面で 1080p の動画を鮮明にします。iOS、tvOS、または macOS 26 が必要で、消費電力が増加します。Apple TV では、Dolby Digital Plus の Dolby Atmos は通常のサラウンドとして再生されます。';

  @override
  String get upscaleAnimationLineArt => 'アニメを線画向けにアップスケール';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      '1080p 以下のアニメ番組や「アニメ」ジャンルの作品に、線画アニメーション向けのスケーラーを使用します。iOS、tvOS、または macOS 26 が必要で、消費電力が増加します。';

  @override
  String get hdrToneMapping => 'HDR トーンマッピング';

  @override
  String get hdrToneMappingDescription =>
      '画面のピーク輝度に設定すると、それより明るくマスタリングされた HDR10 作品を、画面側ではなく Moonfin 側でトーンマッピングして再生します。tvOS または macOS 26 が必要です。Dolby Vision および HDR10+ は通常どおり再生されます。Apple TV では、Dolby Digital Plus の Dolby Atmos は通常のサラウンドとして再生されます。';

  @override
  String get binauralHeadphones => 'ヘッドホン用バイノーラル音声';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1ch および 7.1ch 音声を 3D ステレオとして再生し、周囲から聞こえるような立体的なサラウンドを実現します。ヘッドホン接続時のみ使用されます。';

  @override
  String get atmosSpeakerLayout => 'Atmos スピーカー配置';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 など、Apple TV 本体がデコードする動画でも Dolby Atmos を維持します。お使いのレシーバーやサウンドバーのスピーカー配置を選択してください。Atmos 非対応の場合はオフのままにします。';

  @override
  String get loudnessTarget => '目標ラウドネス';

  @override
  String get loudnessTargetDescription =>
      '音量の小さい映画や番組を均一なラウドネスまで引き上げます。音量を下げることはありません。オンの間は Atmos が通常のサラウンドとして再生され、パススルーはオフになります。';

  @override
  String get loudnessTargetStandard => '標準 (-24 LUFS)';

  @override
  String get loudnessTargetLoud => '大きめ (-16 LUFS)';

  @override
  String get bufferAhead => '先読みバッファ';

  @override
  String get bufferAheadDescription =>
      '再生中に動画をどれだけ先まで読み込むかを設定します。増やすと回線が不安定な場合に有効ですが、ストレージ使用量が増えます。ライブTV とトランスコード動画には適用されません。';

  @override
  String get bufferAheadWholeVideo => '動画全体';

  @override
  String get cadenceTipTitle => '「フレームレートに合わせる」をオンにする';

  @override
  String get cadenceTipMessage =>
      'お使いの TV の現在のリフレッシュレートでは、この動画を滑らかに再生できません。Apple TV の「設定」>「ビデオとオーディオ」>「コンテンツに合わせる」を開き、「フレームレートに合わせる」をオンにしてください。';

  @override
  String get cadenceTipSlowdownHint =>
      'または、Moonfin の「再生」>「画質とデコード」で「60 Hz TV で 24 fps を滑らかに再生」をオンにしてください。';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle => 'Android TV で、選択した外部アプリを使って動画を再生します。';

  @override
  String get externalPlayerLiveTvOnly => 'ライブTV のみ';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'ライブTV では外部プレイヤーを使用し、その他は内蔵プレイヤーで再生します。';

  @override
  String get automaticQueuing => '自動キュー追加';

  @override
  String get preferSdhSubtitles => 'SDH 字幕を優先';

  @override
  String get preferSdhSubtitlesSubtitle => '自動選択時に SDH / CC の字幕トラックを優先します。';

  @override
  String get preferTextSubtitles => 'テキスト字幕を優先';

  @override
  String get preferTextSubtitlesSubtitle =>
      '画像形式の字幕 (PGS、VobSub) よりもテキスト形式の字幕 (SRT、VTT) を優先します。';

  @override
  String get preferExternalSubtitles => '外部字幕を優先';

  @override
  String get preferExternalSubtitlesSubtitle => '内蔵トラックよりも外部字幕ファイルを優先します。';

  @override
  String get rewindSubtitles => '短時間巻き戻し時の字幕表示';

  @override
  String get rewindSubtitlesDescription =>
      '字幕がオフのとき、30秒以内の巻き戻しを行うと元の位置に戻るまで字幕が表示されます。';

  @override
  String get quickSubtitleToggle => '字幕のクイック切り替え';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'コントロールが非表示のときに上ボタンを押すか、リモコンの CC ボタンを短く押すと、字幕のオン/オフを切り替えます。CC ボタンを長押しするとトラックを選択できます。';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      '字幕ボタンをタップすると、字幕のオン/オフを切り替えます。長押しするとトラックを選択できます。';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'C キーを押すか、字幕ボタンをクリックすると、字幕のオン/オフを切り替えます。ボタンを長押しするとトラックを選択できます。';

  @override
  String get quickSubtitleToggleToast => '字幕切り替え通知';

  @override
  String get quickSubtitleToggleToastDescription =>
      '字幕をクイック切り替えした際に短い通知を表示します。';

  @override
  String get playerSubtitlesOff => '字幕: オフ';

  @override
  String playerSubtitlesOn(String track) {
    return '字幕: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => '利用可能な字幕がありません';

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
  String get personWebsite => '公式サイト';

  @override
  String get watchWithGroup => 'グループで視聴';

  @override
  String get watchPartyGroupSubtitles => '全員共通の字幕';

  @override
  String get watchPartyOwnSubtitles => '各自で選択';

  @override
  String get watchPartyLobby => 'ロビーで待機中';

  @override
  String get watchPartyUpNextLabel => '次に視聴';

  @override
  String get watchPartyRoomSettings => 'ルーム設定';

  @override
  String get watchPartyCodeOrLink => 'ルームコードまたは招待リンク';

  @override
  String get watchPartyCopyInvite => '招待リンクをコピー';

  @override
  String get watchPartyInviteCopied => '招待リンクをコピーしました';

  @override
  String get watchPartyLetEveryoneVote => '全員で映画に投票できるようにする';

  @override
  String get watchPartyVoteHelp =>
      '投票する映画を追加して、再生する作品を選べます。シリーズのエピソードは引き続きホストが選択します。';

  @override
  String get watchPartyGuestVoteHelp => '視聴したい作品に投票してください。ホストが再生します。';

  @override
  String get watchPartySearchMovies => '映画を検索';

  @override
  String get watchPartyNoSuggestions => '投票できる映画はまだありません。';

  @override
  String get watchPartySuggested => 'ウォッチパーティの投票に追加しました';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count票',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'ウォッチパーティ';

  @override
  String get watchPartyUnavailable => 'このサーバーはウォッチパーティに対応していません。';

  @override
  String get watchPartyRoomCode => 'ルームコード';

  @override
  String get watchPartyStart => 'ウォッチパーティーを開始';

  @override
  String get watchPartyPickTitle => '作品を開いて「グループで視聴」を選ぶと、全員で視聴する作品を選択できます。';

  @override
  String get watchPartyWaitingForHost => 'ホストが作品を選ぶのを待っています。';

  @override
  String get watchPartyShareCode => '他のメンバーは、ウォッチパーティ画面でこのコードを入力して参加できます。';

  @override
  String get watchPartyReconnecting => '再接続中...';

  @override
  String get watchPartyOffline => 'オフライン';

  @override
  String get watchPartyStartForEveryone => '全員の再生を開始';

  @override
  String watchPartyResumeAt(String time) {
    return '$time から再開';
  }

  @override
  String get watchPartyStartFromBeginning => '最初から再生';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name が中断した位置 (参加者の中で最も手前の再生位置) から再開します。';
  }

  @override
  String get watchPartyResumeEarliest => '参加者の中で最も手前の再生位置です。';

  @override
  String get watchPartyResumeYours => '前回の続きからです。全員がその位置から開始します。';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人がまだ視聴を開始していません。',
      one: '1人がまだ視聴を開始していません。',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'ロビーに戻る';

  @override
  String get watchPartyGuestsCanPause => 'ゲストによる再生・一時停止を許可';

  @override
  String get watchPartyEnd => '全員に対して終了';

  @override
  String get watchPartyEnded => 'ウォッチパーティが終了しました。';

  @override
  String get watchPartyStaged => 'ウォッチパーティの作品に選択しました';

  @override
  String watchPartyUpNext(String title) {
    return '次に視聴: $title';
  }

  @override
  String get watchParties => 'SyncPlay 有効';

  @override
  String get watchPartyStartWith => 'パーティーの開始方法';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'チャット、リアクション、投票に対応。Moonbase で動作します。';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin 標準機能。他の Jellyfin アプリを使っている友達も参加できます。';

  @override
  String get watchPartyServiceNote =>
      'どちらの種類のルームにも参加できます。この設定は自分が作成するルームの種類のみに影響します。';

  @override
  String get watchPartyDuringParty => 'パーティ中';

  @override
  String get watchPartyChatOverlay => '動画上にチャットを表示';

  @override
  String get watchPartyChatOverlaySubtitle => '新しいメッセージが数秒間表示されます';

  @override
  String get watchPartyAlerts => 'パーティー通知';

  @override
  String get watchPartyAlertsSubtitle => 'このサーバーで誰かがパーティを開始したときに通知';

  @override
  String get watchPartyJoinWithCode => 'コードで参加';

  @override
  String get watchPartyOnThisServer => 'このサーバー上';

  @override
  String watchPartyCountOnServer(int count) {
    return 'このサーバーに $count 件';
  }

  @override
  String get watchPartyRoomsHint =>
      '参加するには対象作品へのアクセス権が必要です。最後の参加者が退出するとルームは閉じられます。';

  @override
  String get watchPartyRoomsEmpty =>
      '視聴できるパーティーがここに表示されます。コードを受け取った場合は「コードで参加」を選択してください。';

  @override
  String get watchPartyPasteHint =>
      '招待リンクをここに貼り付けることもできます。スマートフォンでは、リンクを開くと Moonfin が起動してそのままパーティに参加できます。';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人が視聴中',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name のパーティ';
  }

  @override
  String get watchPartyEveryoneControlsShort => '全員操作可';

  @override
  String get watchPartyVotingNow => '視聴する作品を投票中';

  @override
  String get watchPartyNeedsMoonbase => 'ウォッチパーティーにはこのサーバーの Moonbase が必要です';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'サーバー管理者に Moonbase プラグインのインストールを依頼してください。Jellyfin では、プラグインなしでも SyncPlay を利用できます。';

  @override
  String get watchPartyWrongPin => 'PIN が正しくありません。もう一度お試しください。';

  @override
  String get watchPartyTooManyTries => '試行回数が多すぎます。1分ほど待ってからもう一度お試しください。';

  @override
  String get watchPartyFull => 'このパーティーは満員です。';

  @override
  String get watchPartyNoSuchCode => 'そのコードのルームは見つかりません。';

  @override
  String get watchPartyNoAccess => '視聴中の作品へのアクセス権がありません。';

  @override
  String get watchPartyRemoved => 'ホストによってパーティーから外されました。';

  @override
  String get watchPartyYours => 'あなたのウォッチパーティー';

  @override
  String get watchPartyInviteHint =>
      '好きなチャットに貼り付けてください。このサーバー上のページが開き、「Moonfin で開く」ボタンが表示されます。';

  @override
  String get watchPartySendInvite => '招待を送信';

  @override
  String get watchPartyScanInvite =>
      'スマートフォンでスキャンして招待リンクを取得し、そのまま送信してください。コードを共有することもできます。';

  @override
  String get watchPartyStartsTogether =>
      '全員のプレイヤーを最大10秒待ってから、3、2、1とカウントダウンして再生を開始します。';

  @override
  String get watchPartyStatusInSync => '同期済み';

  @override
  String get watchPartyStatusCatchingUp => '再生位置を同期中';

  @override
  String get watchPartyStatusBuffering => 'バッファリング中';

  @override
  String get watchPartyStatusNotWatching => '視聴していません';

  @override
  String get watchPartyStatusReady => '準備完了';

  @override
  String get watchPartyStatusJoining => '参加中';

  @override
  String get watchPartyHost => 'ホスト';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name のプレイヤーを待機中';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人の読み込みを待機中',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'あと $seconds 秒でこのまま開始します';
  }

  @override
  String get watchPartyStartingTogether => 'みんなで同時に開始します';

  @override
  String watchPartyToastPaused(String name) {
    return '$name が一時停止しました';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name が再開しました';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name が $time までスキップしました';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name が参加しました';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name が退出しました';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name が $title に切り替えました';
  }

  @override
  String get watchPartyToastYouAreHost => 'あなたがホストになりました';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name がホストになりました';
  }

  @override
  String get watchPartyToastEveryoneControls => '全員が再生を操作できるようになりました';

  @override
  String get watchPartyToastHostControls => '現在はホストのみが再生を操作できます';

  @override
  String get watchPartyOnlyHostControls => '再生を操作できるのはホストのみです。';

  @override
  String get watchPartyToastReconnecting => 'パーティーに再接続しています...';

  @override
  String get watchPartyToastReconnected => 'パーティに戻りました';

  @override
  String watchPartyToastEnded(String name) {
    return '$name がパーティを終了しました';
  }

  @override
  String get watchPartyChat => 'チャット';

  @override
  String get watchPartySendToParty => 'パーティーに送信';

  @override
  String get watchPartyBackToClose => '戻るで閉じる';

  @override
  String get watchPartyType => 'タイプ';

  @override
  String get watchPartyReplyHaha => 'ハハハ';

  @override
  String get watchPartyReplyNoWay => 'まさか';

  @override
  String get watchPartyReplyPausePlease => '一時停止してください';

  @override
  String get watchPartyReplyBrb => 'すぐ戻ります';

  @override
  String get watchPartyReplyAgain => 'もう一度！';

  @override
  String get watchPartyReactionLove => 'ラブ';

  @override
  String get watchPartyReactionHaha => 'ハハハ';

  @override
  String get watchPartyReactionWow => 'すごい';

  @override
  String get watchPartyReactionSad => '悲しい';

  @override
  String get watchPartyReactionFire => '炎';

  @override
  String get watchPartyReactionPopcorn => 'ポップコーン';

  @override
  String get watchPartyMakeHost => 'ホストに設定';

  @override
  String get watchPartyEveryoneControls => '全員に再生操作を許可';

  @override
  String get watchPartyEveryoneControlsHint => '全員が再生、一時停止、スキップ可能';

  @override
  String get watchPartyRoomPin => 'ルーム PIN';

  @override
  String get watchPartyRoomPinHint => '参加前に PIN の入力を求める';

  @override
  String get watchPartyPinDigits => '4〜8桁の数字';

  @override
  String get watchPartyLeave => '退出';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return '退出 · $name がホスト';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name がウォッチパーティーを開始しました';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · ロビーに$count人',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'ホームの「ウォッチパーティー」の先頭に表示されています';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'この招待は未追加のサーバー ($address) 宛てです。参加するにはサーバーを追加してサインインしてください。';
  }

  @override
  String get disk => 'ディスク';

  @override
  String get openInBrowser => 'ブラウザーで開く';

  @override
  String get achievementBadges => '実績バッジ';

  @override
  String get achievementBadgesSubtitle => '視聴に応じて獲得できるバッジ、ランク、クエスト';

  @override
  String get achievementsBadges => 'バッジ';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total個中 $unlocked個のバッジ';
  }

  @override
  String get achievementsUnlockToasts => 'アンロック通知';

  @override
  String get achievementsUnlockToastsSubtitle => 'バッジを獲得したときに通知を表示します';

  @override
  String get achievementsUnlockedNotification => '実績を解除';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の実績を解除',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '他 $count 件';
  }

  @override
  String get achievementsQuests => 'クエスト';

  @override
  String achievementsQuestCount(int count) {
    return '$count 件完了';
  }

  @override
  String get achievementsLeaderboard => 'ランキング';

  @override
  String get achievementsLeaderboardSubtitle => 'このサーバー上の他のユーザーとの比較';

  @override
  String get achievementsRecap => '総集編';

  @override
  String get achievementsRecapSubtitle => '最近視聴した作品';

  @override
  String get achievementsLibraryCompletion => 'ライブラリの完了状況';

  @override
  String achievementsLibraryCount(int count) {
    return '$countライブラリ';
  }

  @override
  String achievementsScore(int score) {
    return '$score ポイント';
  }

  @override
  String get achievementsScoreLabel => 'スコア';

  @override
  String get achievementsTopRank => '最高ランクに到達しました';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier まであと $points ポイント';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days日連続記録';
  }

  @override
  String achievementsBestStreak(int days) {
    return '最高記録: $days 日';
  }

  @override
  String get achievementsShowcase => 'ショーケース';

  @override
  String get achievementsUnlocked => 'ロック解除済み';

  @override
  String get achievementsLocked => 'ロック中';

  @override
  String get achievementsNothingHere => 'まだ何もありません。';

  @override
  String get achievementsHiddenBadge => '隠し実績';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date にロック解除';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pt';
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
  String get achievementsRerollDaily => 'デイリークエストを引き直す';

  @override
  String get achievementsRerollWeekly => 'ウィークリークエストを引き直す';

  @override
  String get achievementsRerollOffer => 'このセットを別のものに入れ替えます';

  @override
  String get achievementsRerollSpentDaily => '本日分は使用済みです。午前0時 (UTC) にリセットされます';

  @override
  String get achievementsRerollSpentWeekly => '今週分は使用済みです。月曜 (UTC) にリセットされます';

  @override
  String get achievementsRerollConfirm => 'これらのクエストを引き直しますか？';

  @override
  String get achievementsRerollConfirmBody =>
      '引き直しは毎日1回、毎週1回までです。実行するとその回数を消費します。';

  @override
  String get achievementsRerollFailed => 'そのクエストを引き直せませんでした。';

  @override
  String get achievementsSuggested => '視聴におすすめの作品';

  @override
  String get achievementsNoSuggestions => 'このバッジにおすすめできる項目はありません。';

  @override
  String get achievementsProgressLabel => '進捗';

  @override
  String get achievementsLoadout => 'ロードアウト';

  @override
  String get achievementsLoadoutSubtitle => '使用できるスコアと所持しているブースト';

  @override
  String get achievementsAppearance => '外観';

  @override
  String get achievementsAppearanceSubtitle => 'プロフィールに表示するアバターと称号';

  @override
  String get achievementsAvatars => 'アバター';

  @override
  String get achievementsTitles => 'タイトル';

  @override
  String get achievementsEquipped => '使用中';

  @override
  String get achievementsOwned => '所持済み';

  @override
  String achievementsEarnedAt(int score) {
    return '累計スコア $score で獲得';
  }

  @override
  String get achievementsAppearanceEmpty => 'このサーバーには、設定できるアバターや称号がありません。';

  @override
  String get achievementsAppearanceFailed => 'プロフィールの見た目を変更できませんでした。';

  @override
  String get achievementsPowerUps => 'パワーアップ';

  @override
  String get achievementsStats => '統計';

  @override
  String get achievementsStatsSubtitle => 'あなたの記録とサーバーの状況';

  @override
  String get achievementsStatsWatched => '視聴済み';

  @override
  String get achievementsStatsBests => '最高記録';

  @override
  String get achievementsStatsHabits => '視聴習慣';

  @override
  String get achievementsStatsVariety => '視聴の幅';

  @override
  String get achievementsStatsServer => 'このサーバー';

  @override
  String get achievementsStatsClock => '視聴する時間帯';

  @override
  String get achievementsStatItems => '視聴した作品';

  @override
  String get achievementsStatMovies => '視聴した映画';

  @override
  String get achievementsStatSeries => '視聴完了したシリーズ';

  @override
  String get achievementsStatHours => '視聴時間';

  @override
  String get achievementsStatDays => '視聴日数';

  @override
  String get achievementsStatRewatches => '再視聴回数';

  @override
  String get achievementsStatBestWatchStreak => '最高連続視聴記録';

  @override
  String get achievementsStatBestLoginStreak => '最高連続ログイン記録';

  @override
  String get achievementsStatMostEpisodes => '1日の最多エピソード数';

  @override
  String get achievementsStatMostMovies => '1日の最多映画本数';

  @override
  String get achievementsStatLongestItem => '最長の作品';

  @override
  String get achievementsStatBestCombo => '最高コンボ';

  @override
  String get achievementsStatLateNight => '深夜の視聴回数';

  @override
  String get achievementsStatEarlyMorning => '早朝の視聴回数';

  @override
  String get achievementsStatWeekend => '週末の視聴回数';

  @override
  String get achievementsStatDaysSignedIn => 'サインイン日数';

  @override
  String get achievementsStatLibraries => '閲覧したライブラリ';

  @override
  String get achievementsStatGenres => '視聴したジャンル';

  @override
  String get achievementsStatDecades => '視聴した年代';

  @override
  String get achievementsStatCountries => '視聴した国';

  @override
  String get achievementsStatLanguages => '視聴した言語';

  @override
  String get achievementsStatUsers => 'ユーザー';

  @override
  String get achievementsStatBadgesUnlocked => '獲得済みバッジ';

  @override
  String get achievementsStatScoreEarned => '獲得スコア';

  @override
  String get achievementsStatCommonBadge => '最多獲得のバッジ';

  @override
  String get achievementsActivity => '活動';

  @override
  String get achievementsActivitySubtitle => '最近サーバーでロック解除された内容';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user が $badge のロックを解除しました';
  }

  @override
  String get achievementsShop => 'ショップ';

  @override
  String get achievementsShopSubtitle => 'スコアを使ってブーストを購入できます';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => '現在販売中のアイテムはありません。';

  @override
  String get achievementsBuyConfirm => '購入しますか？';

  @override
  String get achievementsBuyConfirmBody => 'スコアバンクから直接差し引かれます。';

  @override
  String get achievementsBuyFailed => '購入できませんでした。';

  @override
  String get achievementsScoreBank => '保有スコア';

  @override
  String get achievementsBoost => 'XP ブースト';

  @override
  String get achievementsBoostBody =>
      '1時間、獲得スコアが2倍になります。もう一度使うと、残り時間が1時間にリセットされます。';

  @override
  String get achievementsDoubleCredit => 'ダブルカウント';

  @override
  String get achievementsDoubleCreditBody => '次に視聴を完了した作品は、バッジに2回分カウントされます。';

  @override
  String get achievementsStreakFreeze => '連続記録フリーズ';

  @override
  String get achievementsStreakFreezeBody => '未視聴の日を1日分カバーします。ストックできるのは1つまでです。';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個所持',
      one: '1個所持',
      zero: '所持なし',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => '発動中';

  @override
  String get achievementsUsePowerUp => 'このパワーアップを使用しますか？';

  @override
  String get achievementsUsePowerUpBody => '確認するとすぐに消費されます。';

  @override
  String get achievementsPowerUpFailed => 'そのパワーアップを使用できませんでした。';

  @override
  String get achievementsHours => '視聴時間';

  @override
  String get achievementsStreak => '連続記録';

  @override
  String get achievementsPeriodWeek => '週間';

  @override
  String get achievementsPeriodMonth => '月間';

  @override
  String get achievementsPeriodYear => '年間';

  @override
  String achievementsDaysWatched(int count) {
    return '視聴日数 $count日';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'バッジ $count 個獲得';
  }

  @override
  String get achievementsTopDirectors => 'よく視聴した監督';

  @override
  String get achievementsTopActors => 'よく視聴した俳優';

  @override
  String get achievementsLoadFailed => '実績を読み込めませんでした。';

  @override
  String get friends => 'フレンド';

  @override
  String get friendsSubtitle => 'このサーバーでオンラインのユーザーを確認したり、チャットしたりできます';

  @override
  String get friendsShowButton => 'フレンドボタンを表示';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges プラグインのフレンドとチャット機能';

  @override
  String get friendsMessages => 'メッセージ';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未読メッセージ$count件',
      one: '未読メッセージ1件',
      zero: '未読メッセージなし',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'フレンドリクエスト';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '承認待ち$count件',
      one: '承認待ち1件',
      zero: '承認待ちなし',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'フレンドを追加';

  @override
  String get friendsAddSubtitle => 'このサーバーのユーザーを探す';

  @override
  String get friendsPrivacy => 'プライバシー';

  @override
  String get friendsPrivacySubtitle => 'フレンドに表示される内容';

  @override
  String get friendsOnline => 'オンライン';

  @override
  String get friendsOffline => 'オフライン';

  @override
  String get friendsNone => 'フレンドはまだいません。このサーバーのユーザーを追加するとここに表示されます。';

  @override
  String friendsWatching(String title) {
    return '$title を視聴中';
  }

  @override
  String friendsLastWatched(String title) {
    return '最後に視聴: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return '最終オンライン: $time';
  }

  @override
  String get friendsLoadFailed => '読み込めませんでした。接続を確認してもう一度お試しください。';

  @override
  String get friendsActionFailed => '操作に失敗しました。しばらくしてからもう一度お試しください。';

  @override
  String get friendsIncoming => '承認待ち';

  @override
  String get friendsOutgoing => '送信したリクエスト';

  @override
  String get friendsNoRequests => 'フレンドリクエストはありません。';

  @override
  String get friendsAccept => '承認';

  @override
  String get friendsDecline => '衰退';

  @override
  String get friendsCancelRequest => 'リクエストをキャンセル';

  @override
  String friendsRequestFrom(String name) {
    return '$name からフレンドリクエストが届いています';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name に送信したリクエストを取り消しますか？';
  }

  @override
  String get friendsSearchHint => '人物を検索';

  @override
  String get friendsNoMatches => 'その名前に一致する人は見つかりません。';

  @override
  String friendsRequestSent(String name) {
    return '$name にリクエストを送信しました';
  }

  @override
  String get friendsSendRequest => 'フレンドに追加';

  @override
  String get friendsSendMessage => 'メッセージを送信';

  @override
  String friendsOpenItem(String title) {
    return '$title を開く';
  }

  @override
  String get friendsRemove => 'フレンドを削除';

  @override
  String friendsRemoveBody(String name) {
    return '$name をフレンドから削除しますか？後で再度追加できます。';
  }

  @override
  String get friendsBlock => 'ブロック';

  @override
  String get friendsUnblock => 'ブロックを解除';

  @override
  String friendsBlockBody(String name) {
    return '$name をブロックしますか？お互いに直接メッセージを送れなくなります。共通のグループチャットは引き続き利用できます。';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name のブロックを解除しますか？';
  }

  @override
  String get friendsBlocked => 'ブロック済みのユーザー';

  @override
  String friendsProfileHidden(String name) {
    return '$name はプロフィールを非公開にしています。';
  }

  @override
  String get friendsAppearOffline => 'オフラインとして表示';

  @override
  String get friendsAppearOfflineSubtitle => 'フレンドには常にオフラインとして表示されます';

  @override
  String get friendsHideNowPlaying => '視聴中の作品を非表示';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'フレンドにはオンライン状態は表示されますが、視聴中の作品は表示されません';

  @override
  String get friendsHideLastWatched => '最後に視聴した作品を非表示';

  @override
  String get friendsHideLastWatchedSubtitle => 'オフライン中、最後に視聴した作品がフレンドに表示されません';

  @override
  String get friendsMessageNotifications => 'メッセージ通知';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'フレンドからメッセージが届いたときにバナーを表示します';

  @override
  String get friendsMuteDuringPlayback => '再生中は通知をミュート';

  @override
  String get friendsMuteDuringPlaybackSubtitle => '動画やゲームの再生中はメッセージバナーを表示しません';

  @override
  String get friendsSaveFailed => '設定を保存できませんでした。';

  @override
  String get chatNew => '新しいメッセージ';

  @override
  String get chatNewSubtitle => 'フレンドとチャットを開始します';

  @override
  String get chatNewGroup => '新しいグループ';

  @override
  String get chatNewGroupSubtitle => '複数のフレンドと同時にチャットできます';

  @override
  String get chatNone => 'メッセージはまだありません。';

  @override
  String get chatYou => 'あなた';

  @override
  String chatYouSaid(String text) {
    return 'あなた: $text';
  }

  @override
  String get chatPhoto => '写真';

  @override
  String get chatEmoji => '絵文字';

  @override
  String get chatEmojiSearch => '絵文字を検索';

  @override
  String get chatNoRecentEmoji => '最近使用した絵文字はありません';

  @override
  String get chatViewPhoto => '写真を表示';

  @override
  String get chatHint => 'メッセージを入力';

  @override
  String get chatAttach => '写真を送信';

  @override
  String get chatEdited => '編集済み';

  @override
  String get chatSeen => '既読';

  @override
  String get chatSent => '送信済み';

  @override
  String get chatEditing => 'メッセージを編集中';

  @override
  String get chatMessageOptions => 'メッセージのオプション';

  @override
  String get chatDeleteBody => 'このメッセージを全員から削除しますか？';

  @override
  String get chatClear => '会話を消去';

  @override
  String get chatClearBody => 'このチャットのすべてのメッセージを参加者全員から削除しますか？';

  @override
  String get chatGroupInfo => 'グループ情報';

  @override
  String get chatGroupName => 'グループ名';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メンバー$count人',
      one: 'メンバー1人',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'オーナー';

  @override
  String get chatAdmin => '管理者';

  @override
  String get chatMakeAdmin => '管理者に設定';

  @override
  String get chatRemoveAdmin => '管理者権限を解除';

  @override
  String get chatRemoveMember => 'グループから削除';

  @override
  String get chatAddMember => 'メンバーを追加';

  @override
  String get chatNobodyToAdd => '追加できるフレンドがいません。';

  @override
  String get chatLeave => 'グループを離れる';

  @override
  String get chatLeaveBody => 'このグループから退出しますか？再参加するには、メンバーから再度追加してもらう必要があります。';

  @override
  String get chatCreate => 'グループの作成';

  @override
  String get chatPickMembers => '2人以上のフレンドを選択してください';

  @override
  String chatNewMessageFrom(String name) {
    return '$name から新しいメッセージ';
  }

  @override
  String get chatImageTooLarge => 'この画像は 8 MB を超えています。';

  @override
  String get chatImageUnsupported => '送信できる画像は PNG、JPEG、GIF、WebP 形式のみです。';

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
  String get analyticsLibraryShare => 'ライブラリ別の作品割合';

  @override
  String get analyticsTopRating => '最も多いレーティング';

  @override
  String get analyticsTypicalRuntime => '標準的な再生時間';

  @override
  String analyticsShareOfItems(String percent) {
    return '全体の $percent%';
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
  String get audiobookFullTimeline => 'タイムライン全体';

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
    return '追加日: $date';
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
    return '音声コーデック ($codec) には直接対応していません。';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'ヒント: お使いのオーディオレシーバーやサウンドバーが $codec に対応している場合は、オーディオ設定で「オーディオパススルー」を有効にしてください。';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return '音声チャンネル数 (${channels}ch) がプレイヤーの上限を超えています。';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'ヒント: オーディオ設定で「最大オーディオチャンネル数」またはマルチチャンネルダウンミックスを調整してください。';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ダイレクト再生がオフのため、ASS/SSA 字幕にはトランスコードが必要です。';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'ヒント: トランスコードせずにダイレクト再生するには、再生設定で「ASS/SSA ダイレクト再生」を有効にしてください。';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'ダイレクト再生がオフになっているため、PGS 字幕にはトランスコードが必要です。';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'ヒント: トランスコードせずにダイレクト再生するには、再生設定で「PGS ダイレクト再生」を有効にしてください。';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return '字幕形式 ($codec) は直接サポートされていないため、映像への焼き込みが必要です。';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ファイルのビットレート ($fileBitrate) が設定されたストリーミング上限 ($maxBitrate) を超えています。';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ファイルのビットレート ($fileBitrate) が、サーバーで設定されているストリーミング上限 ($maxBitrate) を超えています。';
  }

  @override
  String get transcodeBitrateHint =>
      'ヒント: ダイレクトストリームを許可するには、再生設定で「最大ストリーミングビットレート」を上げてください。';

  @override
  String get transcodeResolutionHint =>
      'ヒント: ダイレクトストリームを許可するには、再生設定で「最大解像度」を上げてください。';

  @override
  String get transcodeVideoRangeNotSupported =>
      'このディスプレイは映像のダイナミックレンジ (Dolby Vision / HDR など) に対応していません。';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 のエンハンスメントレイヤーのダイレクト再生が無効になっています。';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'ヒント: お使いのディスプレイが対応している場合は、再生設定で「Dolby Vision Profile 7 ダイレクト再生」を有効にしてください。';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'ユーザー設定により、Dolby Vision フォールバック時はトランスコードが優先されます。';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'ヒント: トランスコードを回避するには、再生設定で「Dolby Vision フォールバック」を「HDR10 として再生」に設定してください。';

  @override
  String get transcodeDisplayReportsNoHdr =>
      '接続中のディスプレイは HDR または Dolby Vision への対応を報告していません。';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      '接続中のディスプレイは、Dolby Vision フォールバックに必要な HDR10 に対応していません。';

  @override
  String get transcodeAudioSampleRateNotSupported => '音声のサンプルレートには対応していません。';

  @override
  String get transcodeAudioBitDepthNotSupported => '音声のビット深度には対応していません。';

  @override
  String get transcodeRefFramesNotSupported => '動画の参照フレーム数がプレイヤーの上限を超えています。';

  @override
  String get transcodeAnamorphicVideoNotSupported => 'アナモルフィック映像には対応していません。';

  @override
  String get transcodeInterlacedVideoNotSupported => 'インターレース動画はサポートされていません。';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'セカンダリ音声ストリームにはトランスコードが必要です。';

  @override
  String get transcodeDirectPlayError => 'このメディア形式はダイレクト再生に対応していません。';

  @override
  String get sortServerOrder => 'サーバーの並び順';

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
    return '並べ替え: $option';
  }

  @override
  String get playlistSortOptions => 'プレイリストの並べ替え';

  @override
  String playlistSortPill(String sort) {
    return '並べ替え: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'フィルター: $filter';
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
  String get addToWatchlist => 'ウォッチリストに追加';

  @override
  String get removeFromWatchlist => 'ウォッチリストから削除';

  @override
  String get watchlistUpdateFailed => 'ウォッチリストを更新できませんでした';

  @override
  String get adminSearchParameters => '検索条件';

  @override
  String get adminCurrentMetadata => '現在のメタデータ';

  @override
  String get adminLabelYear => '年間';

  @override
  String get adminReplaceImages => '既存の画像を置き換える';

  @override
  String get adminBackToSearch => '検索条件に戻る';

  @override
  String get grouping => 'グループ化';

  @override
  String get groupByType => '種類別にグループ化';

  @override
  String get playlistTypes => 'プレイリストの種類';

  @override
  String get playlistTypeVideo => 'ビデオ';

  @override
  String get playlistTypeMusicVideo => 'ミュージックビデオ';

  @override
  String get playlistTypeAudio => '音声 (音楽)';

  @override
  String get playlistTypeAudiobook => 'オーディオブック';

  @override
  String get playlistTypeBook => '書籍';

  @override
  String get playlistTypePhoto => '写真';

  @override
  String get playlistTypeMixed => '混合';

  @override
  String get videoPlaylistsSection => '動画プレイリスト';

  @override
  String get musicVideoPlaylistsSection => 'ミュージックビデオプレイリスト';

  @override
  String get audioPlaylistsSection => 'オーディオのプレイリスト';

  @override
  String get audiobookPlaylistsSection => 'オーディオブックのプレイリスト';

  @override
  String get bookPlaylistsSection => 'ブックのプレイリスト';

  @override
  String get photoPlaylistsSection => '写真プレイリスト';

  @override
  String get mixedPlaylistsSection => '混合プレイリスト';

  @override
  String get currentTime => '現在時刻';

  @override
  String get playbackTimeDisplay => 'プログレスバーの時間表示';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      '再生バーの周囲に表示する時間ラベルを選択します。';

  @override
  String get playbackTimeTotal => '総再生時間';

  @override
  String get playbackTimeRemaining => '残り時間';

  @override
  String get playbackTimeEndsAt => '終了時刻';

  @override
  String get playbackTimeElapsed => '経過時間';

  @override
  String get playbackTimeVideoSection => '動画プレイヤー';

  @override
  String get playbackTimeMusicSection => 'ミュージックプレイヤー';

  @override
  String get playbackTimeSlotDescription => 'ここに表示する項目を選択するか、非表示にします。';

  @override
  String get playbackTimeAboveBarLeft => 'バーの上 (左)';

  @override
  String get playbackTimeAboveBarCenter => 'バーの上 (中央)';

  @override
  String get playbackTimeAboveBarRight => 'バーの上 (右)';

  @override
  String get playbackTimeBelowBarLeft => 'バーの下 (左)';

  @override
  String get playbackTimeBelowBarCenter => 'バーの下 (中央)';

  @override
  String get playbackTimeBelowBarRight => 'バーの下 (右)';

  @override
  String get settingsMusicPlaybackTimeDescription => '音楽の再生バーの右側に表示する項目を選択します。';

  @override
  String get groupByTitle => 'グループ化';

  @override
  String get groupByDecade => '年代 (年)';

  @override
  String get groupByParentalRating => '年齢制限';

  @override
  String get groupByStudio => 'スタジオ';

  @override
  String get showAlphabeticalFilters => 'アルファベットを表示';

  @override
  String get libraryFolderView => 'フォルダー表示';

  @override
  String get personalRatingStyle => '個人評価のスタイル';

  @override
  String get personalRatingThumbs => '高評価 / 低評価';

  @override
  String get personalRatingStars => '5つ星';

  @override
  String get personalRatingNumeric => '10点満点の数値評価';

  @override
  String get personalRatingIntervals => '評価の刻み幅';

  @override
  String get personalRatingIntervalWhole => '整数 (1)';

  @override
  String get personalRatingIntervalHalf => 'ハーフ (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'クォーター (0.25)';

  @override
  String get rate => '評価する';

  @override
  String get like => '高評価';

  @override
  String get dislike => '低評価';

  @override
  String get personalRatingClear => '評価をクリア';

  @override
  String get personalRatingRated => '評価済み';

  @override
  String get personalRatingMine => '自分の評価';

  @override
  String get personalRatingSaveFailed => '評価を保存できませんでした';

  @override
  String get increase => '増やす';

  @override
  String get decrease => '減らす';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => '視聴中';

  @override
  String get filterUnreleased => '未放送';

  @override
  String get filterTrailers => '予告編';

  @override
  String get filterExtras => '特典';

  @override
  String get filterThemeSongs => 'テーマ音楽';

  @override
  String get filterThemeVideos => 'テーマ動画';

  @override
  String get source => 'ソース';

  @override
  String get years => '年';

  @override
  String get audioLanguage => '音声言語';

  @override
  String get subtitleLanguage => '字幕の言語';

  @override
  String get clearFilters => 'フィルターをクリア';

  @override
  String get seerrShortcutsRow => 'Seerr ブラウズ';

  @override
  String get seerrReleased => '公開時期';

  @override
  String get seerrMinRating => '最低評価';

  @override
  String get seerrMinVotes => '最低投票数';

  @override
  String get seerrOriginalLanguage => '元の言語';

  @override
  String get seerrRuntime => 'ランタイム';

  @override
  String get seerrStatusReturning => '継続中';

  @override
  String get seerrStatusPlanned => '企画中';

  @override
  String get seerrStatusInProduction => '制作中';

  @override
  String get seerrStatusCanceled => 'キャンセル済み';

  @override
  String get seerrStatusPilot => 'パイロット';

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
  String get subtitleHdrSeparate => 'HDR 用の別スタイル';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR では白が SDR よりはるかに明るく表示されるため、暗めのスタイルに設定するとまぶしさを抑えられます';

  @override
  String get subtitleBold => '太字';

  @override
  String get subtitleStrokeWidth => '文字の縁取りの太さ';

  @override
  String get subtitleFont => 'フォント';

  @override
  String get subtitleFontDescription => 'フォントは初回選択時に Google Fonts からダウンロードされます';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font をダウンロードできませんでした';
  }

  @override
  String get subtitleShadow => '文字の影';

  @override
  String get subtitleShadowIntensity => '影の濃さ';

  @override
  String get subtitleShadowOffset => '影の距離';

  @override
  String get subtitleShadowBlur => '影のぼかし';

  @override
  String get scrollSensitivity => 'スクロール感度';

  @override
  String get scrollSensitivitySubtitle => 'マウスホイール1ノッチあたりのスクロール量';

  @override
  String get mediaDetailsAndSpoilers => 'メディア詳細とネタバレ';

  @override
  String get openTrailersExternally => '外部アプリで予告編を開く';

  @override
  String get openTrailersExternallySubtitle =>
      '内蔵プレイヤーではなく、YouTube アプリまたはブラウザで予告編を開きます';

  @override
  String get hideDetailsMediaDescription => '作品の説明を非表示';

  @override
  String get hideDetailsMediaDescriptionSubtitle => '映画やエピソードの説明文を非表示にします。';

  @override
  String get toggleMediaDescriptionVisibility => '作品の説明文の表示切替';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      '各詳細ページで作品の説明文を非表示にします。';

  @override
  String get mediaDescriptionVisibilityTitle => '作品の説明文の表示設定';

  @override
  String get hideMediaDescriptionMovie => '映画ページ';

  @override
  String get hideMediaDescriptionMovieSubtitle => '映画の詳細ページで概要を非表示にします';

  @override
  String get hideMediaDescriptionShow => 'シリーズページ';

  @override
  String get hideMediaDescriptionShowSubtitle => 'シリーズの詳細ページで概要を非表示にします';

  @override
  String get hideMediaDescriptionSeason => 'シーズンページ';

  @override
  String get hideMediaDescriptionSeasonSubtitle => 'シーズンの詳細ページで概要を非表示にします';

  @override
  String get hideMediaDescriptionEpisode => 'エピソードページ';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'エピソードの詳細ページ、シーズンのエピソード一覧、プレイヤードロワーで概要を非表示にします';

  @override
  String get hideMediaDescriptionBoxSet => 'コレクションページ';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'コレクションやボックスセットのページで概要を非表示にします';

  @override
  String get detailUseSeriesThumbnails => 'シリーズのサムネイルを使用';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'クラシック詳細ページのサムネイルをすべてシリーズのサムネイルに置き換えます';

  @override
  String get minimalistEpisodeDetails => 'ミニマル時のエピソード詳細';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      '「ミニマル」のエピソードカードに、各エピソードの概要、再生時間、視聴進捗を表示します。';

  @override
  String get hideHomeMediaDescription => '作品の説明を非表示';

  @override
  String get hideHomeMediaDescriptionSubtitle => '映画やエピソードの説明文を非表示にします。';

  @override
  String get hideHomeWatchProgress => '視聴の進捗を非表示';

  @override
  String get hideHomeWatchProgressSubtitle =>
      '視聴を開始した作品のポスターに表示される進捗バーを非表示にします。';

  @override
  String get hideHomeUnwatchedCount => '未視聴数を非表示';

  @override
  String get hideHomeUnwatchedCountSubtitle => '未視聴のエピソード数を示すバッジを非表示にします。';

  @override
  String get continueWatchingAndNextUpHeader => '視聴を続ける・次に視聴';

  @override
  String get setupSkip => 'セットアップをスキップ';

  @override
  String get setupNavbarQuestion => 'ナビゲーションバーをどこに配置しますか？';

  @override
  String get setupMediaBarQuestion => 'ホーム画面の上部をどのように表示しますか？';

  @override
  String get setupHomeRowsQuestion => 'ホーム画面の行をどのように表示しますか？';

  @override
  String get setupDetailQuestion => '映画やシリーズを開いたとき、どのように表示しますか？';

  @override
  String get setupTourQuestion => '準備が完了しました。その他の機能もご覧いただけます。';

  @override
  String get setupPlaybackLanguages => '再生言語';

  @override
  String get setupOptional => '任意';

  @override
  String get setupStyleClassic => 'クラシック';

  @override
  String get setupStyleModern => 'モダン';

  @override
  String get setupRowsClassicHint => 'コンパクト表示です。一度に多くの行を画面に表示します。';

  @override
  String get setupRowsModernHint => '下部にタイトルを表示する大きめのカードです。';

  @override
  String get setupRowsCarouselHint => 'ポスターの下に大きな詳細パネルを表示します。';

  @override
  String get setupDetailClassicHint => 'すべての要素を中央に1列で配置します。';

  @override
  String get setupDetailModernHint => 'キャストや特典映像のタブを備えた、シネマティックなデザインです。';

  @override
  String get setupStyleSpotlight => 'スポットライト';

  @override
  String get setupDetailSpotlightHint =>
      'メインビジュアルを重視し、キャストや特典映像をポップアップカードで表示します。';

  @override
  String get setupStyleNouveau => 'ヌーヴォー';

  @override
  String get setupDetailNouveauHint => 'タブを使わず、各セクションを縦に並べたフルスクリーン表示です。';

  @override
  String get setupStyleMinimalist => 'ミニマル';

  @override
  String get setupDetailMinimalistHint => 'アートワークと1つの再生ボタン、そしてエピソードのみを表示します。';

  @override
  String get setupStyleStage => 'ステージ';

  @override
  String get setupDetailStageHint => '前面にポスターを配置し、その下に再生ボタン、横に詳細を表示します。';

  @override
  String get setupStylePremiere => 'プレミア公開';

  @override
  String get setupDetailPremiereHint => '全画面の背景画像の中央にタイトルを配置し、その他の情報は下部に表示します。';

  @override
  String get setupStyleQuickLook => 'クイックルック';

  @override
  String get setupDetailQuickLookHint =>
      '表示中の画面に重なるパネルで再生や基本操作ができ、ボタン1つで詳細ページも開けます。';

  @override
  String get setupStyleFrost => 'フロスト';

  @override
  String get setupDetailFrostHint =>
      'ぼかしたアートワーク上のガラス調ウィンドウにタイトルを配置し、ボタンの下にタブを表示します。';

  @override
  String get setupStyleMarquee => 'マーキー';

  @override
  String get setupDetailMarqueeHint =>
      'タイトル上に並ぶ電飾風のタブ、チケット型の再生ボタン、各セクションごとのタブ切り替えが特徴です。';

  @override
  String get marqueeNowShowing => '上映中';

  @override
  String get marqueeDirectorsWriters => '監督・脚本';

  @override
  String get marqueePartOf => '収録コレクション';

  @override
  String marqueeEpisodeNumber(int episode) {
    return '第$episode話';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'このデバイスでダイレクト再生';

  @override
  String get marqueeEpisodeDetails => 'エピソードの詳細';

  @override
  String get marqueeOpenSeason => 'シーズンを開く';

  @override
  String get marqueeNowReading => '読書中';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series 第$number巻';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'チャプター $number / $count';
  }

  @override
  String get marqueePerson => '人物';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count作品に出演',
      one: '1作品に出演',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => '近日公開';

  @override
  String get marqueeNotInLibrary => 'ライブラリに未登録';

  @override
  String marqueeRequestedOn(String date) {
    return '$date にリクエスト済み';
  }

  @override
  String get marqueeArtist => 'アーティスト';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '映画$count本',
      one: '映画1本',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'ライブラリに $count 本';
  }

  @override
  String get marqueeDirectPlayNo => 'このデバイスでトランスコード';

  @override
  String get setupNavbarStyleQuestion => '下部バーのスタイルはどれにしますか？';

  @override
  String get setupTopNavbarStyleQuestion => 'トップバーをどのように表示しますか？';

  @override
  String get setupSidebarStyleQuestion => 'サイドバーをどのように表示しますか？';

  @override
  String get setupNavbarStyleDockHint => '各タブの下にラベルが付いた、フローティングのカプセル型バーです。';

  @override
  String get setupNavbarStyleSplitHint => '検索が独立したボタンになり、スクロール中はバーが縮小されます。';

  @override
  String get setupNavbarStyleStripHint => '画面下端に広がる全幅のバーです。';

  @override
  String get setupPickALook => '外観を選ぶ';

  @override
  String get setupTourMoreHeader => '設定にはさらに多くの機能があります';

  @override
  String get setupTourBulletRequests => 'Seerr リクエスト';

  @override
  String get setupTourBulletThemes => 'カスタムテーマ';

  @override
  String get setupTourBulletDownloads => 'オフラインダウンロード';

  @override
  String get setupTourBulletMore => 'ほかにも多数';

  @override
  String setupStepOf(int current, int total) {
    return 'ステップ $current / $total';
  }

  @override
  String get setupCurrent => '選択中';

  @override
  String get setupMoonbaseTitle => 'サーバーに Moonbase を追加';

  @override
  String get setupMoonbaseHint => 'Moonfin の機能をさらに広げる無料のサーバープラグイン';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase は無料で、お使いのサーバー上で動作します。導入すると、Moonfin で以下が利用できるようになります:';

  @override
  String get setupMoonbaseAskAdmin =>
      'インストールできるのはサーバー管理者のみです。このリンクを管理者に送信してください。';

  @override
  String get setupMoonbaseManualSteps =>
      'インストールにはサーバー側でいくつか手順が必要です。詳細は以下のリンクをご確認ください。';

  @override
  String get setupMoonbaseInstalling => 'Moonbase をインストールしています...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase がインストールされました。サーバーを再起動すると有効になります。再起動すると、現在再生中のコンテンツはすべて停止します。';

  @override
  String get setupMoonbaseRestarting =>
      'サーバーを再起動しています。再起動後に Moonbase が有効になります。';

  @override
  String get moonbaseFeatureSync => 'デバイス間で設定を同期';

  @override
  String get moonbaseFeatureRatings => '追加の評価と TMDB のレビュー';

  @override
  String get moonbaseFeatureRows => 'お気に入りリストから作成するカスタム行';

  @override
  String get moonbaseFeatureGames => 'セーブデータ同期対応のレトロゲーム';

  @override
  String get moonbaseFeatureCalendar => '今後の予定がわかるカレンダー';

  @override
  String get moonbaseFeatureCollections => 'コレクションごとに並び順をカスタマイズ';

  @override
  String get moonbaseFeatureMessages => 'サーバー管理者からのメッセージ';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase をインストールできませんでした。$error';
  }

  @override
  String get setupTvHint => '上下キーでプレビュー · OK で選択 · 戻るを2回押してスキップ';

  @override
  String get setupNavbarTopHint => '画面上部にタブを表示します。';

  @override
  String get setupNavbarLeftHint => '画面左側にアイコンを縦に並べたスリムなバーを表示します。';

  @override
  String get setupNavbarBottomHint => '画面下部にタブを配置し、親指で簡単に操作できます。';

  @override
  String get setupMediaBarMoonfinHint => 'タイトル、詳細、あらすじを重ねた大判アートワークです。';

  @override
  String get setupMediaBarMakdHint => '大きなタイトルロゴを前面に配した大判アートワークです。';

  @override
  String get setupMediaBarBookshelfHint => '作品を背表紙のように並べ、注目の作品の表紙を正面に向けて表示します。';

  @override
  String get setupMediaBarGalleryHint => '注目の作品を大きく表示し、次の数作品をその横に並べます。';

  @override
  String get setupMediaBarBannerHint => '各行の上に高さを抑えたバナーを表示し、画面により多くの行が収まります。';

  @override
  String get setupMediaBarAyaHint => '枠付きパネルにアートワークを前面表示し、そのすぐ下に各行を配置します。';

  @override
  String get setupMediaBarOffHint => '注目エリアを表示せず、ホーム画面の行を直接表示します。';

  @override
  String get runSetupAgain => 'セットアップをやり直す';

  @override
  String get serverMessages => 'メッセージ';

  @override
  String get serverMessagesEmpty => 'サーバーからのメッセージはまだありません';

  @override
  String get serverMessagesMarkAllRead => 'すべて既読にする';

  @override
  String get serverMessagesShowButton => 'メッセージボタンを表示';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'サーバー管理者からのメッセージを表示するボタンをメニューに追加します';

  @override
  String get showBookDiscoverTab => '書籍ライブラリのディスカバリーを表示';

  @override
  String get showBookDiscoverTabDescription =>
      'ブックやオーディオブックのライブラリで Open Library と LibriVox の作品を探せます';

  @override
  String get bookFoldersAsSeries => 'ブックフォルダをシリーズとして扱う';

  @override
  String get bookFoldersAsSeriesDescription =>
      '個別の書籍のメタデータではなく、書籍が含まれるフォルダをシリーズとして扱います';

  @override
  String get autoDownloadNewEpisodes => '新しいエピソードを自動ダウンロード';

  @override
  String get autoDownloadStop => '自動ダウンロードを停止';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未視聴が最大$count話になるよう新しいエピソードをダウンロード',
      one: '未視聴が最大1話になるよう新しいエピソードをダウンロード',
      zero: '新しいエピソードをすべてダウンロード',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'オン • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'トランスコード画質は Moonfin が開いている間のみダウンロードされます。元の画質はバックグラウンドでもダウンロードできます。';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'トランスコード画質のダウンロードは中断後に再開できず、最初からやり直しになります。元の画質は再開できます。';

  @override
  String get autoDownloadForegroundOnly => 'Moonfin が開いている間のみダウンロード';

  @override
  String get autoDownloadQualityTitle => '自動ダウンロードの画質';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title の自動ダウンロードを有効にしました';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title の自動ダウンロードを停止しました';
  }

  @override
  String get smartDownloadsSection => 'スマートダウンロード';

  @override
  String get smartDownloadsEnable => '次のエピソードをダウンロード';

  @override
  String get smartDownloadsEnableDescription =>
      'どのデバイスでもエピソードの視聴を終えると、Moonfin が次のエピソードをダウンロードします。この機能でダウンロードされたエピソードは、視聴済みになると削除されます。';

  @override
  String get smartDownloadsKeepReady => 'ダウンロードを保持するエピソード数';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '次の$count話をダウンロード済みの状態で保持',
      one: '次のエピソードをダウンロード済みの状態で保持',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'すでにダウンロード済みのエピソードはデバイスに残ります。新しい設定値は今後のダウンロードに適用されます。';

  @override
  String get autoDownloadSection => '自動ダウンロード';

  @override
  String get autoDownloadEnable => '自動ダウンロードを有効にする';

  @override
  String get autoDownloadEnableSubtitle =>
      'フォロー中のシリーズの新しいエピソードをダウンロードします。既存のエピソードは手動でダウンロードできます。';

  @override
  String get autoDownloadKeepUnwatched => '保持する未視聴エピソード数';

  @override
  String get autoDownloadKeepAll => '全て';

  @override
  String get autoDownloadDelete => 'ダウンロード済みエピソードの削除';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'フォロー中のシリーズでダウンロードしたエピソードを、視聴後に削除するタイミング';

  @override
  String get removeWatchedDownloads => '視聴済みダウンロードの削除';

  @override
  String get removeWatchedDownloadsSubtitle =>
      '手動でダウンロードしたエピソードや映画を削除するタイミング。この設定をオンにした後に視聴したタイトルのみが対象です';

  @override
  String get removeWatchedAsk => '毎回確認する';

  @override
  String get deleteFinishedDownloadTitle => 'このダウンロードを削除しますか？';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return '$title の視聴が完了しました。空き容量を増やすためにダウンロードを削除するか、残して今後確認しないように選べます。';
  }

  @override
  String get notNow => '今はしない';

  @override
  String get keepDownloaded => 'ダウンロードを保持';

  @override
  String get keepDownloadedSubtitle => '視聴後も自動で削除しません';

  @override
  String get autoDownloadDeleteNever => '一度もない';

  @override
  String get autoDownloadDeleteImmediately => '視聴直後';

  @override
  String get autoDownloadDeleteAfterDay => '視聴から1日後';

  @override
  String get autoDownloadDeleteAfterWeek => '視聴から1週間後';

  @override
  String get autoDownloadBackgroundRefresh => 'バックグラウンドで確認';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin が閉じている間に、新しいエピソードを定期的に確認することをシステムに許可します';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin の Appのバックグラウンド更新が無効になっています。iOS の設定で有効にしてください。';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android の設定で Moonfin のバックグラウンド使用が制限されています。';

  @override
  String get autoDownloadCheckNow => '今すぐ確認';

  @override
  String get autoDownloadChecking => '確認しています...';

  @override
  String get autoDownloadNeverChecked => 'まだ確認していません';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued話をキューに追加',
      one: '1話をキューに追加',
      zero: '新着なし',
    );
    return '前回の確認 $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return '前回 ($when) の確認に失敗しました: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'フォロー中のシリーズ';

  @override
  String get autoDownloadNoSubscriptions =>
      'シリーズを開き、ダウンロードメニューから「新しいエピソードを自動ダウンロード」を選択してください';

  @override
  String get autoDownloadRemove => 'フォローを解除';

  @override
  String get autoDownloadStorageFull => 'ストレージ容量不足';

  @override
  String get autoDownloadWaitingForWifi => 'Wi-Fi 接続を待機中';

  @override
  String get downloadNotificationRunning => 'ダウンロード中';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'ダウンロード中 ($done/$total)';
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
      other: 'ダウンロード完了',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name をオフライン用に保存しました';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'オフライン用に$count件保存',
      one: 'オフライン用に1件保存',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count話',
      one: '1話',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ダウンロードに失敗しました';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'リモートメッセージ';

  @override
  String get serverMessagesNotificationReceived => 'メッセージを受信しました';

  @override
  String get downloadStorageLimitReached =>
      'ストレージ上限に達しました。空き容量を増やすか、上限を引き上げてください。';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'ストレージ容量が不足しています: 必要容量 $needed、空き容量 $free';
  }

  @override
  String get autoDownloadStorageFullTitle => '新しいエピソード用の容量が不足しています';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '空き容量不足のため、$count話が待機しています。',
      one: '$name には $size の空き容量が必要です。',
    );
    return '$_temp0空き容量を確保するか、ダウンロード上限を引き上げてください。';
  }

  @override
  String get pageTransitions => 'ページ切り替え';

  @override
  String get pageTransitionsSubtitle => 'ページを切り替える際のフェード時間を調整します';

  @override
  String get navigationSpeed => 'ナビゲーション速度';

  @override
  String get navigationSpeedSubtitle => '項目や行の間でフォーカスが移動する速さを調整します';

  @override
  String get modernCardsTransitionSpeed => 'モダンカードの切り替え速度';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'フォーカスしたモダンカードの展開アニメーション速度を調整します';

  @override
  String get animationSpeedExtraSlow => '非常に遅い';

  @override
  String get animationSpeedSlow => '遅い';

  @override
  String get animationSpeedMedium => '中くらい';

  @override
  String get animationSpeedFast => '速い';

  @override
  String get animationSpeedOff => 'オフ';

  @override
  String get pageTransitionFadeNone => 'フェードなし';

  @override
  String get pageTransitionFadeShort => '短いフェード';

  @override
  String get pageTransitionFadeMedium => '標準のフェード';

  @override
  String get pageTransitionFadeLong => '長いフェード';

  @override
  String get siriRemoteSwipeSensitivity => 'タッチパッドのスワイプ感度';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote のタッチパッドを1回スワイプしたときのフォーカス移動量';

  @override
  String get appleTvHomeScreen => 'Apple TV ホーム画面';

  @override
  String get topShelf => 'トップシェルフ';

  @override
  String get topShelfDescription =>
      'Apple TV のホーム画面で Moonfin のアイコンを選択したとき、その上に表示する内容です。この設定はこのデバイスのみに保存されます。';

  @override
  String get topShelfLatestMedia => '最新メディア';

  @override
  String get topShelfAppBanner => 'Moonfin バナー';

  @override
  String get keepVideoClearOfDynamicIsland => '映像が Dynamic Island に重ならないようにする';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      '横向き表示ではカメラ部分が画面の端に重なります。この設定を有効にすると、映像がカメラ部分に隠れないように表示領域を調整します。端に届くほど横長の映像にのみ影響します。';

  @override
  String get bottomNavbarStyle => '下部バーのスタイル';

  @override
  String get bottomNavbarStyleDock => 'ドック';

  @override
  String get bottomNavbarStyleSplit => 'スプリット';

  @override
  String get bottomNavbarStyleStrip => 'ストリップ';

  @override
  String get bottomNavbarTabs => '下部バーのタブ';

  @override
  String get bottomNavbarTabsDescription =>
      'ホームとマイページの間に最大3つのタブをピン留めできます。その他のタブは下部バーのハブに表示されます。';

  @override
  String get bottomNavbarTabsAutomatic => '自動';

  @override
  String get bottomNavbarTabsPinned => 'ピン留め済み';

  @override
  String get bottomNavbarTabsAvailable => '利用可能';

  @override
  String get bottomNavbarTabsReset => '自動に戻す';

  @override
  String get bottomNavbarTabsLimit =>
      'ピン留めできるタブは最大3つまでです。別のタブを追加するには、1つ解除してください。';

  @override
  String get bottomNavbarTabTurnedOff => '「ボタン」設定でオフになっています';

  @override
  String get bottomNavbarSplitSearchNote =>
      'スプリットスタイルでは、検索は常に独立したボタンとして表示されます。';

  @override
  String get bottomNavbarButtonsNote =>
      '下部バーのハブに表示する項目や、下部バーにピン留めできるタブを設定します。すでに下部バーにあるタブはここには表示されません。';

  @override
  String get navYou => 'あなた';

  @override
  String get cinemaSkipPrerolls => 'シネマモードのスキップボタン';

  @override
  String get cinemaSkipPrerollsDescription =>
      'シネマモードの予告編、コマーシャル、その他のプリロール再生中にスキップボタンを表示します。';

  @override
  String get detailsPage => '詳細ページ';

  @override
  String get storageAndDownloads => 'ストレージとダウンロード';

  @override
  String get integrations => '統合';

  @override
  String get settingsSync => '設定の同期';

  @override
  String get settingsSyncSubtitle => 'Moonbase プラグインの同期とカスタマイズプロフィール';

  @override
  String get navigationBar => 'ナビゲーションバー';

  @override
  String get homeRows => '行';

  @override
  String get arrangeRows => '行を並べ替え';

  @override
  String get arrangeRowsSubtitle => '行の表示を切り替え、左右キーで順序を移動します';

  @override
  String get homeRowsSubtitle => '行の表示を切り替え、順序を変更します';

  @override
  String get rowOptions => '行のオプション';

  @override
  String get rowOptionsSubtitle => '各行の並べ替えと表示内容';

  @override
  String get imageTypePerRow => '行ごとの画像タイプ';

  @override
  String get externalSources => '外部ソース';

  @override
  String get qualityAndDecoding => '画質とデコード';

  @override
  String get qualityAndDecodingSubtitle => 'ビットレート、解像度、デコード、HDR、Dolby Vision';

  @override
  String get skippingAndAutoplay => 'スキップと自動再生';

  @override
  String get advancedPlayback => '高度な再生設定';

  @override
  String get advancedPlaybackSubtitle => 'プレイヤーの割り当て、外部プレイヤー、mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => '外部プレイヤーで開く';

  @override
  String get advancedPlaybackTranscodeHigh => 'トランスコード再生: 高画質 (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium => 'トランスコード再生: 中画質 (720p)';

  @override
  String get advancedPlaybackTranscodeLow => 'トランスコード再生: 低画質 (480p)';

  @override
  String get settingsAccountSubtitle =>
      'サインイン、PIN コード、キッズモード、ペアレンタルコントロール、設定の同期';

  @override
  String get settingsGeneralSubtitle => '言語、時計、入力、パフォーマンス';

  @override
  String get settingsAppearanceSubtitle => 'ナビゲーション、ホーム画面、ライブラリ、詳細ページ、テーマ';

  @override
  String get settingsHomeScreenSubtitle => '行、メディアバー、外観、外部ソース';

  @override
  String get settingsLibrariesEntrySubtitle => 'ライブラリの表示、順序、ライブラリページ';

  @override
  String get settingsDetailsPageSubtitle => 'レイアウト、ボタン、セクション、評価、テーマ音楽';

  @override
  String get settingsPlaybackSubtitle => 'プレイヤー、画質、音声、字幕、スキップ、ウォッチパーティー';

  @override
  String get settingsStorageSubtitle => 'ダウンロード、保存場所、画像キャッシュ';

  @override
  String get settingsServicesSubtitle => 'Seerr と実績バッジ';

  @override
  String get settingsSignInSection => 'サインイン';

  @override
  String get settingsFamilySection => 'ファミリー';

  @override
  String get settingsServersSection => 'サーバー';

  @override
  String get settingsLanguageSection => '言語';

  @override
  String get settingsInputSection => '入力';

  @override
  String get settingsMotionSection => 'モーション';

  @override
  String get settingsContentsSection => 'コンテンツ';

  @override
  String get settingsLooksSection => 'デザイン';

  @override
  String get settingsAudioAndSubtitlesSection => '音声と字幕';

  @override
  String get settingsSkippingAndQueueSection => 'スキップと再生キュー';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay 有効';

  @override
  String get settingsAdvancedSection => '詳細設定';

  @override
  String get settingsDecodingAndRenderingSection => 'デコードとレンダリング';

  @override
  String get settingsAudioStreamSection => '音声ストリーム';

  @override
  String get settingsAudioOutputSection => 'オーディオ出力';

  @override
  String get settingsPassthroughSettingsSection => 'パススルー設定';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr ホーム画面の行';

  @override
  String get settingsSavedCustomHomeRowsSection => '保存済みのカスタムホーム行';

  @override
  String get settingsRewatchSection => 'もう一度視聴';

  @override
  String get favoritesSwitchViewSection => '表示を切り替え';

  @override
  String get playerSettingsSubtitle => 'コントロール、シーク、プレイヤーボタン、トリックプレイ';

  @override
  String get siloPasswordChangeTitle => '新しいパスワードを設定';

  @override
  String get siloPasswordChangeMessage =>
      'このアカウントには仮パスワードが設定されています。サインインを完了するには、新しいパスワードを設定してください。';

  @override
  String get siloPasswordChangeNew => '新しいパスワード';

  @override
  String get siloPasswordChangeConfirm => '新しいパスワードの確認';

  @override
  String get siloPasswordChangeSubmit => 'パスワードを変更';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count文字以上で入力してください',
      one: '1文字以上で入力してください',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'パスワードが長すぎます';

  @override
  String get siloPasswordChangeMismatch => 'パスワードが一致しません';

  @override
  String get siloPasswordChangeSameAsTemporary => '仮パスワードとは異なるパスワードを設定してください';

  @override
  String get siloPasswordChangeFailed => 'パスワードを変更できませんでした。もう一度お試しください。';

  @override
  String get siloPasswordChangeUnavailable =>
      'このアカウントには仮パスワードが設定されていますが、このサーバーではここからの変更が許可されていません。Silo の Web アプリで変更してから、もう一度サインインしてください。';

  @override
  String get siloPasswordChangedSignInAgain =>
      'パスワードが変更されました。新しいパスワードでサインインしてください。';

  @override
  String get siloServerRowSubtitle => 'お使いのサーバーから';

  @override
  String get playlistSortReleaseDate => '発売日';

  @override
  String get playlistSortCriticRating => '批評家評価';

  @override
  String get playlistSortRuntime => 'ランタイム';

  @override
  String get playlistSortLastPlayed => '最後にプレイした時間';

  @override
  String get playlistSortPlayCount => '再生回数';

  @override
  String get playlistSortRandom => 'ランダム';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件適用中',
      one: '1件適用中',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => '適用中のフィルターに一致するトラックがありません';

  @override
  String get librarySortPlaylistOrder => 'プレイリスト順';

  @override
  String get librarySortDateAdded => '追加日';

  @override
  String get librarySortDateEpisodeAdded => 'エピソード追加日';

  @override
  String get librarySortParentalRating => '年齢制限';

  @override
  String get librarySortMyRating => '自分の評価';

  @override
  String get librarySortAlbumArtist => 'アルバムアーティスト';

  @override
  String get librarySortAlbum => 'アルバム';

  @override
  String get librarySortArtist => 'アーティスト';

  @override
  String get librarySortTrackNumber => 'トラック番号';

  @override
  String get librarySortGenre => 'ジャンル';

  @override
  String get librarySortFoldersFirst => 'フォルダーを優先';

  @override
  String get librarySortLength => '再生時間';

  @override
  String get homeScreenBackdrop => 'ホーム画面の背景画像';

  @override
  String get homeScreenBackdropFullScreen => '全画面';

  @override
  String get homeScreenBackdropCorner => '右上';

  @override
  String get homeScreenBackdropTop => '上部';

  @override
  String get detailsScreenBackdrop => '詳細画面の背景画像';

  @override
  String get shuffleBackdrops => '背景画像をシャッフル';

  @override
  String get shuffleBackdropsDescription => '背景画像をサーバーの順序またはランダムに表示します';

  @override
  String get backdropDuration => '背景画像の表示時間';

  @override
  String get detailsBackdropSize => '背景画像のサイズ';

  @override
  String get detailsBackdropFullScreen => '全画面';

  @override
  String get detailsBackdropFit => 'フィット';

  @override
  String get libraryBackdrops => 'ライブラリの背景画像';

  @override
  String get playbackInfoChannel => 'チャンネル';

  @override
  String get playbackInfoProgram => '番組';

  @override
  String get playbackInfoWhy => '理由';

  @override
  String get playbackInfoServerCompatibilityCheck => 'サーバー互換性チェック';

  @override
  String get playbackInfoBitrateUnavailable => 'ビットレート取得不可';

  @override
  String get playbackInfoQualityLimit => '品質上限';

  @override
  String get playbackInfoFrameRate => 'フレームレート';

  @override
  String get playbackInfoDelivery => '配信方式';

  @override
  String get playbackInfoFile => 'ファイル';

  @override
  String get playbackInfoTechnical => '技術情報';

  @override
  String get playbackInfoDevice => 'デバイス';

  @override
  String get playbackInfoAudioRoute => 'オーディオ出力先';

  @override
  String get playbackInfoSurround51 => '5.1サラウンド';

  @override
  String get playbackInfoSurround71 => '7.1サラウンド';

  @override
  String playbackInfoChannelCount(int count) {
    return '$countチャンネル';
  }

  @override
  String get playbackInfoBurnedIn => 'サーバーで焼き込み';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (オリジナル $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source から変換)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size、$source から変換)';
  }

  @override
  String get playbackInfoNoteDirectPlay => '元のファイルをそのまま再生しています。';

  @override
  String get playbackInfoNoteDirectStream => 'サーバーでファイルを変換せずに再パッケージ化しています。';

  @override
  String get playbackInfoNoteLiveRelay => 'サーバーはチャンネルを変換せずに中継しています。';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ストリームヘッダー';

  @override
  String get playbackInfoRateSourceMeasured => '実測';

  @override
  String get playbackInfoRateSourceServer => 'サーバー';

  @override
  String get playbackInfoServerFrameRate => 'サーバーのフレームレート';

  @override
  String get playbackInfoScan => 'スキャン方式';

  @override
  String get playbackInfoProgressive => 'プログレッシブ';

  @override
  String get playbackInfoInterlaced => 'インターレース';

  @override
  String get playbackInfoRepeatedFields => 'テレシネ (フィールド反復)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI 出力';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'レート補正回数';

  @override
  String get playbackInfoAudioOutput => '出力';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'パススルー ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'デコード済み ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'このデバイスで再生できるよう、サーバーで映像を変換しています。';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'このデバイスで再生できるよう、サーバーで音声を変換しています。';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'このデバイスで再生できるよう、サーバーで映像と音声を変換しています。';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'このデバイスで再生できるよう、サーバーでこのファイルを変換しています。';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'ストリーミング上限を超えないように、サーバーで映像を変換しています。';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'ストリーミング上限を超えないように、サーバーで音声を変換しています。';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'ストリーミング上限を超えないように、サーバーで映像と音声を変換しています。';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'ストリーミング上限を超えないように、サーバーでこのファイルを変換しています。';

  @override
  String get playbackInfoNoteOffline => 'ダウンロード済みのコピーを再生しています。';

  @override
  String get playbackInfoWhyForced => '設定でトランスコードが強制されています';

  @override
  String get playbackInfoWhyBitrate => 'ビットレートがストリーミング上限を超えています';

  @override
  String get playbackInfoWhyContainer => 'このデバイスはこのファイル形式を再生できません';

  @override
  String get playbackInfoWhyVideo => 'このデバイスはこの映像形式を再生できません';

  @override
  String get playbackInfoWhyHdr => 'このデバイスはこの HDR 形式を表示できません';

  @override
  String get playbackInfoWhyAudio => 'このデバイスはこの音声形式を再生できません';

  @override
  String get playbackInfoWhySubtitles => '字幕を映像に焼き込んでいます';

  @override
  String get playbackInfoWhyOther => 'ファイルをダイレクト再生できませんでした';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate はストリーミング上限の $limit を超えています';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'このデバイスは $container ファイルを開けません';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'このデバイスは $codec の映像を再生できません';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'サーバーはこのストリームの $codec プロファイルを確認できませんでした。';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'このデバイスは $codec $profile の映像を再生できません';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'このデバイスは $codec レベル $level の映像を再生できません';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'このデバイスは $bits ビットの映像を再生できません';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'このデバイスは $resolution の映像を再生できません';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'このデバイスは $fps fps の映像を再生できません';
  }

  @override
  String get playbackInfoWhyInterlaced => 'このデバイスはインターレース映像を再生できません';

  @override
  String get playbackInfoWhyAnamorphic => 'このデバイスはアナモルフィック映像を再生できません';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'このデバイスは $range を表示できません';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'このデバイスは $format の音声を再生できません';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'このデバイスは $fullFormat を再生できません';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'このデバイスは $channels の音声を再生できません';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'このデバイスは $rate kHz の音声を再生できません';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'このデバイスは $bits ビットの音声を再生できません';
  }

  @override
  String get playbackInfoWhyAudioExternal => '音声トラックが別ファイルになっています';

  @override
  String get playbackInfoWhySecondaryAudio => 'このデバイスは最初の音声トラックのみ再生できます';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format 字幕を映像に焼き込んでいます';
  }

  @override
  String get playbackInfoDroppedFrames => 'ドロップフレーム数';

  @override
  String get playFromServer => 'サーバーから再生';

  @override
  String get settingsApplePlayerUi => '動画プレイヤー';

  @override
  String get settingsApplePlayerUiStandard => '標準';

  @override
  String get settingsApplePlayerUiNative => 'Apple 標準スタイル';

  @override
  String get playerTransportPosition => '再生ボタン';

  @override
  String get playerTransportPositionDescription =>
      '再生・スキップ・シークボタンを映像の中央に表示するか、下部のバーに配置するかを選択します';

  @override
  String get playerTransportOnScreen => '画面中央';

  @override
  String get playerTransportDocked => '下部固定';

  @override
  String get incompleteRecording => '不完全';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected分中 $recorded分';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return '$dateTime に完全版の放送を録画予約済み';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return '$dateTime に完全版を録画済み';
  }

  @override
  String get noCompleteShowingFound => '完全な放送が見つかりません';

  @override
  String get keepAsComplete => '完了として保持';

  @override
  String get keptAsComplete => '完了にしました';

  @override
  String get unableToKeepAsComplete => '完了済みにできませんでした';

  @override
  String recordPromptTitle(String name) {
    return '$name を録画';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'この番組は$minutes分前に開始しているため、冒頭は録画されません。',
      one: 'この番組は1分前に開始しているため、冒頭は録画されません。',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater => '全編を録画するため、次回の放送も録画予約しますか？';

  @override
  String get recordPromptSearchLater =>
      '最初から最後まで完全に録画するため、今後の放送が見つかり次第、自動で録画しますか？';

  @override
  String get recordPromptNow => '今';

  @override
  String get recordPromptLater => '今後の放送予定';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分放送済み',
      one: '1分放送済み',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch => 'タイトルと概要のみで一致しました。同じ番組かどうか確認してください。';

  @override
  String get recordPromptDescriptionsDiffer => '説明が異なるため、別の番組の可能性があります。';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return '同じエピソード (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => '録画予約済み';

  @override
  String get recordPromptTomorrow => '明日';

  @override
  String get recordNowOnly => '現在の放送のみ録画';

  @override
  String recordNowAnd(String when) {
    return '現在と $when を録画';
  }

  @override
  String get recordNowAndLater => '現在と今後の放送を録画';

  @override
  String recordOnlyLater(String when) {
    return '$when のみ録画';
  }

  @override
  String get recordLaterShowingOnly => '今後の放送のみ録画';

  @override
  String get laterShowingOnlyRequested => '今後の放送回が録画されます。';

  @override
  String get unableToRequestLaterShowingOnly => '今後の放送分を予約できなかったため、録画は行われません。';

  @override
  String get laterShowingRequested => '録画を開始しました。今後の放送も録画されます。';

  @override
  String get unableToRequestLaterShowing => '録画を開始しましたが、今後の放送の録画予約はできませんでした。';

  @override
  String get siloCodeSignIn => 'コードでサインイン';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'スマートフォンで QR コードを読み取るか、サインイン済みのデバイスで $address にアクセスして次のコードを入力してください:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'サインイン済みのデバイスの Silo で、次のコードを入力してください:';

  @override
  String get siloCodeSignInOpened => 'コードを確認しました。もう一方のデバイスでサインインを承認してください。';

  @override
  String get siloCodeSignInDenied => 'このサインインは拒否されました。';

  @override
  String get siloCodeSignInNewCode => '新しいコードを取得';

  @override
  String get siloCodeSignInOff => 'このサーバーではコードでのサインインが無効になっています。';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'このアカウントには仮パスワードが設定されています。変更するため、一度パスワードでサインインしてください。';

  @override
  String get siloApproveSignIn => 'サインインを承認';

  @override
  String get siloApproveSignInHint => 'もう一方のデバイスに表示されたコード';

  @override
  String get siloApproveSignInApprove => '承認する';

  @override
  String get siloApproveSignInDone => '承認しました。もう一方のデバイスでサインインしています。';

  @override
  String get siloApproveSignInNoRequest =>
      'そのコードで待機中のサインインはありません。コードを確認するか、もう一方のデバイスで新しいコードを取得してください。';

  @override
  String get siloNativeOfferTitle => 'Silo に直接接続しますか？';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'このアドレスは $serverName の Jellyfin 互換サービスです。Moonfin は $address から Silo に直接接続して、Silo 独自の機能を利用できます。';
  }

  @override
  String get siloNativeOfferUse => 'Silo を使用';

  @override
  String get siloNativeOfferKeep => 'Jellyfin のままにする';

  @override
  String get siloAppUpdateRequired =>
      'この Silo サーバーを使用するには、新しいバージョンの Moonfin が必要です。Moonfin をアップデートしてください。';

  @override
  String get siloServerUpdateRequired =>
      'この Silo サーバーは、このバージョンの Moonfin には古すぎます。Silo をアップデートしてください。';

  @override
  String get siloTooManyAttempts => '試行回数が多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return '試行回数が上限に達しました。$wait 後に再試行してください。';
  }

  @override
  String get siloServerBusy => 'サーバーが混み合っているか、起動中です。しばらくしてから再試行してください。';

  @override
  String siloServerBusyWait(String wait) {
    return 'サーバーが混み合っているか、起動中です。$wait 後に再試行してください。';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count秒',
      one: '1秒',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
      one: '1分',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable => 'この Silo サーバーでは再生を利用できません。';

  @override
  String get siloPlaybackUpdateRequired =>
      'この Silo サーバーで再生するには、新しいバージョンの Moonfin が必要です。';

  @override
  String get siloPlaybackEndedOnServer => 'Silo サーバー側で再生が終了されました。';

  @override
  String get siloPlaybackStoppedOnServer => 'Silo サーバーで再生が停止されました。';

  @override
  String siloPinTitle(String name) {
    return '$name の PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'ロック解除';

  @override
  String get siloPinRemember => 'このデバイスで PIN を記憶する';

  @override
  String get siloPinWrong => 'PIN が正しくありません。';

  @override
  String get siloPinLocked => 'PIN の誤入力が多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String siloPinLockedWait(String wait) {
    return 'PIN の誤入力が多すぎます。$wait後にもう一度お試しください。';
  }

  @override
  String get siloPinFailed => 'PIN を確認できませんでした。もう一度お試しください。';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '予告編$count本',
      one: '予告編1本',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return '予告編 $number';
  }

  @override
  String get subtitled => '字幕付き';

  @override
  String get rommAccount => 'RomM アカウント';

  @override
  String get rommAccountIntro =>
      'RomM アカウントを連携すると、自分の RomM ライブラリからゲームをプレイし、セーブデータを RomM に保存できます。';

  @override
  String get rommLinkAccount => 'RomM アカウントを連携';

  @override
  String get rommLinkInstructions => 'RomM にサインインし、このコードを入力してアカウントを連携してください。';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'スマートフォンで QR コードを読み取るか、$url にアクセスしてください';
  }

  @override
  String get rommOpen => 'RomM を開く';

  @override
  String get rommWaitingForApproval => 'RomM でのコード承認を待っています...';

  @override
  String rommLinkedAs(String username) {
    return '$username として連携済み';
  }

  @override
  String get rommLinked => 'RomM アカウントは連携済みです。';

  @override
  String get rommUnlinkNote =>
      '連携を解除すると、Moonfin は RomM キーを使用しなくなります。キー自体は、RomM の API トークンから削除するまで残ります。';

  @override
  String get rommUnlink => '連携を解除';

  @override
  String get rommLinkExpired =>
      '承認される前にコードの有効期限が切れました。もう一度連携して新しいコードを取得してください。';

  @override
  String get rommLinkDenied => 'RomM で連携が拒否されました。';

  @override
  String get rommUnreachable =>
      'Moonfin から RomM に接続できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get rommNotAvailable => 'このサーバーには RomM ライブラリがありません。';

  @override
  String get rommAccountLoadFailed => 'RomM アカウントを読み込めませんでした。';

  @override
  String get reviews => 'レビュー';

  @override
  String get detailSectionReviews => 'レビュー';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'レビュー$count件',
      one: 'レビュー1件',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB で読む';

  @override
  String get addServerButtonSubtitle => 'アドレス指定、または Plex / Emby Connect アカウント';

  @override
  String get addServerChooseHow => '接続方法を選択してください。';

  @override
  String get addServerAddressChoice => 'ネットワーク内またはオンライン上の Jellyfin、Emby、Silo';

  @override
  String get addServerPlexChoice => 'Plex アカウントを使用してサーバーを検索';

  @override
  String get addServerAddressHelp => 'ポート番号を含め、ブラウザで開くときと同じアドレスを入力してください。';

  @override
  String get addServerDetectNote =>
      'Jellyfin、Emby、Silo に対応しています。Plex のアドレスを入力すると、Plex のサインイン画面が開きます。';

  @override
  String addServerChecking(String address) {
    return '$address を確認しています';
  }

  @override
  String get addServerUnreachableDetail =>
      'アドレスとポート、およびサーバーが起動していることを確認してください。';

  @override
  String get addServerFound => 'サーバーが見つかりました';

  @override
  String get addServerFoundNote => '続行してサインインするユーザーを選択してください。';

  @override
  String get addServerUseDifferentAddress => '別のアドレスを使用';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count組',
      one: '1組',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count曲',
      one: '1曲',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回再生',
      one: '1回再生',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'すべてのアーティスト';

  @override
  String get libraryZToA => 'Z → A';

  @override
  String get musicSortYear => '年間';

  @override
  String get musicFilter => 'フィルター';

  @override
  String get musicGenreFilterTitle => 'ジャンルでフィルター';

  @override
  String get openAlbum => 'アルバムを開く';

  @override
  String get openPlaylist => 'プレイリストを開く';

  @override
  String get allSongsAToZ => 'すべての曲 A-Z';

  @override
  String get musicMix => 'ミックス';

  @override
  String get musicMixEverything => 'すべて';

  @override
  String get musicMixEverythingSubtitle => 'ランダムな300曲';

  @override
  String get mostPlayed => '再生回数の多い曲';

  @override
  String get musicMixMostPlayedSubtitle => 'あなたのトップ100';

  @override
  String get musicMixFreshArrivals => '新着楽曲';

  @override
  String get musicMixFreshArrivalsSubtitle => '最新の100曲';

  @override
  String get musicMixRediscover => '再発見';

  @override
  String get musicMixRediscoverSubtitle => 'しばらく再生していないお気に入り';

  @override
  String get musicSortMostAlbums => 'アルバム数が多い順';

  @override
  String bookSeriesPosition(int index, int total) {
    return '全$total冊中 $index冊目';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '1件',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z → A';

  @override
  String get bookSortMostTitles => 'タイトル数が多い順';

  @override
  String get bookSurpriseMe => 'おまかせで選ぶ';

  @override
  String get bookShuffleAudiobooks => 'オーディオブックをシャッフル';

  @override
  String get bookStartReading => '読み始める';

  @override
  String get bookOtherBooks => 'その他の本';

  @override
  String get bookDiscoverSearchBooks => 'Open Library を検索';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox を検索';

  @override
  String get bookDiscoverFeatured => '注目作品';

  @override
  String get bookReaderControlsAutoHide => 'コントロールを自動で非表示';

  @override
  String get bookReaderControlsStayVisible => 'コントロールを常に表示';

  @override
  String get settingsLivePreview => 'ライブプレビュー';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen のプレビューに表示されます';
  }

  @override
  String get settingsPreviewNotShown => 'プレビューには表示されません';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'アルバム、アーティスト、オーディオプレイリストがすべてオフになっています。表示するには、「行」に移動し、$disabled にある $group を開いてオンにしてください。';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ホームにアルバム、アーティスト、オーディオプレイリストを表示するには、まず $setting をオンにしてください。その後、「行」に移動し、$disabled にある $group を開いていずれかをオンにしてください。';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'コレクション行はオフになっています。表示するには、「行」で $disabled 内の $group を開き、オンにしてください。';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ホームにコレクション行を表示するには、先に $setting をオンにしてください。次に「行」を開き、$disabled 内の $group を開いてオンにしてください。';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'キッズモードではこれらの行がホームから非表示になるため、この設定を変更しても反映されません。';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '「行」で $disabled 内の行をオンにしてください';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting をオンにした後、「行」で表示する行をオンにしてください';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode => 'キッズモードではホームに表示されません';

  @override
  String get settingsPreviewAudioRowsEmpty => '表示できる音楽がないため、ホームにこれらの行は表示されません。';

  @override
  String get settingsPreviewRowsEmpty => 'これらの行に表示できる項目がないため、ホームでは非表示になります。';

  @override
  String get settingsPreviewCollectionsEmpty =>
      '表示できるコレクションがないため、ホームにこの行は表示されません。';

  @override
  String get settingsPreviewShowEpisodesNote =>
      '「行」で個別に追加したコレクションの行のみ変更されます。コレクション行の表示は変わりません。';

  @override
  String get settingsPreviewSaved => '保存済み';

  @override
  String get smartSearch => 'スマート検索';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr のスマート検索';
  }

  @override
  String get calendar => 'カレンダー';

  @override
  String get showCalendarButton => 'カレンダーボタンを表示';

  @override
  String get showCalendarButtonSubtitle => 'ナビゲーションバーに今後のエピソードや映画のカレンダーを表示します';

  @override
  String get calendarFullCalendar => '月間カレンダー';

  @override
  String get calendarUpcoming => '今後の予定';

  @override
  String get calendarRecentlyAired => '最近の放送・公開';

  @override
  String get calendarRemindMe => 'リマインド';

  @override
  String get calendarReminderSet => 'リマインド設定済み';

  @override
  String get calendarReminderFailed => 'リマインダーを保存できませんでした';

  @override
  String get calendarReadyToWatch => '視聴可能';

  @override
  String get calendarComingUpThisWeek => '今週の予定';

  @override
  String get calendarNothingUpcoming => '今後の予定はありません';

  @override
  String get calendarNothingRecent => '最近の放送はありません';

  @override
  String get calendarEmptyDay => 'この日の予定はありません';

  @override
  String get calendarStartsIn => '開始まで';

  @override
  String get calendarUnitDays => '日';

  @override
  String get calendarUnitHours => '時間';

  @override
  String get calendarUnitMinutes => '分';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time';
  }

  @override
  String get calendarAllDay => '終日';

  @override
  String get calendarBadgeSeriesPremiere => 'シリーズ初回';

  @override
  String get calendarBadgeSeasonPremiere => '新シーズン';

  @override
  String get calendarBadgeSeasonFinale => '最終話';

  @override
  String get calendarBadgeMidseasonFinale => '前半最終話';

  @override
  String get calendarBadgeSeriesFinale => 'シリーズ最終話';

  @override
  String get calendarBadgeNew => '新着';

  @override
  String get calendarStatusInLibrary => 'ライブラリに追加済み';

  @override
  String get calendarNotMonitored => '監視対象外';

  @override
  String get calendarMovieDetails => '映画の詳細';

  @override
  String get calendarProblemAdminsOnly => 'このサーバーでは、カレンダーの利用は管理者に制限されています。';

  @override
  String get calendarProblemNeedsSeerr =>
      'カレンダーを読み込むには、管理者が Moonfin で Seerr にサインインする必要があります。';

  @override
  String get calendarProblemNotConfigured =>
      'Sonarr または Radarr サーバーがまだ連携されていません。';

  @override
  String get calendarProblemFailed => 'カレンダーを読み込めませんでした。';

  @override
  String get calendarSettingsSubtitle => 'カレンダーの表示スタイル、フィルター、操作';

  @override
  String get calendarSettingsView => 'ビュー';

  @override
  String get calendarSettingsStyle => 'カレンダーのスタイル';

  @override
  String get calendarSettingsStyleDescription =>
      'カレンダーボタンで開く表示形式です。どちらを選んでも、ボタン1つで月間表示に切り替えられます。';

  @override
  String get calendarSettingsStyleAgenda => 'スケジュール';

  @override
  String get calendarSettingsStyleCountdown => 'カウントダウン';

  @override
  String get calendarSettingsWeekStart => '週の開始曜日';

  @override
  String get calendarSettingsWhatShows => '表示内容';

  @override
  String get calendarSettingsScope => '表示';

  @override
  String get calendarSettingsScopeDescription =>
      '「マイシリーズ」では、お気に入りに追加したシリーズや視聴を開始したシリーズのみを表示します';

  @override
  String get calendarSettingsScopeEverything => 'すべて';

  @override
  String get calendarSettingsScopeMyShows => 'マイシリーズ';

  @override
  String get calendarSettingsUnmonitored => '監視対象外を含める';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr や Radarr でダウンロード対象外のエピソードや映画も表示します';

  @override
  String get calendarSettingsSpecials => 'スペシャル';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '特典映像やホリデースペシャルなどのシーズン 0 のエピソード';

  @override
  String get calendarSettingsBadges => '初回・最終回タグ';

  @override
  String get calendarSettingsBadgesSubtitle => '初回放送、最終話、新シーズンにタグを表示';

  @override
  String get calendarSettingsColorBy => '色分けの基準';

  @override
  String get calendarSettingsColorByDescription =>
      '種類でエピソードと映画を色分けします。ステータスでは、ライブラリにある作品、今後の予定、未追加の作品を表示します。';

  @override
  String get calendarSettingsColorByType => 'タイプ';

  @override
  String get calendarSettingsImageType => 'カード画像';

  @override
  String get calendarSettingsImageTypeDescription => 'カウントダウン行に表示するアートワーク';

  @override
  String get calendarSettingsSpoilerSafe => 'ネタバレ防止';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      '視聴が追いついていない作品のエピソードタイトルとサムネイルを非表示にします';

  @override
  String get calendarSettingsActions => 'アクション';

  @override
  String get calendarSettingsSelectAction => '項目の選択時';

  @override
  String get calendarSettingsSelectActionDescription =>
      'ライブラリにある作品で OK またはタップしたときの動作';

  @override
  String get calendarSettingsSelectDetails => '詳細を開く';

  @override
  String get calendarSettingsSelectPlay => 'ライブラリにある場合は再生';

  @override
  String get calendarSettingsRequestButton => 'リクエストボタン';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      '未収録の映画やシーズンに Seerr のリクエストボタンを表示します';

  @override
  String get calendarSettingsReminders => 'リマインダー';

  @override
  String get calendarSettingsRemindersSubtitle =>
      '作品がライブラリに追加されたときに通知を送る「リマインド」を表示します';

  @override
  String get calendarRowSeeAll => '「すべて表示」カード';

  @override
  String get calendarRowSeeAllSubtitle => '今後の予定行の末尾に、カレンダーを開くカードを追加します';

  @override
  String get showNextAirDate => '終了時に次回放送日を表示';

  @override
  String get showNextAirDateSubtitle =>
      '次のエピソードがまだライブラリにない場合、エピソード終了画面に放送予定日を表示します';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours がアンロックされました';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと$count回',
      one: 'あと1回',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと$count回タップ',
      one: 'あと1回タップ',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => '再生';

  @override
  String get afterHoursLeaderboards => 'ランキング';

  @override
  String get afterHoursTop3 => 'トップ3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server のスコア';
  }

  @override
  String get afterHoursScoresOnDevice => 'このデバイスのスコア';

  @override
  String get afterHoursGameOver => 'ゲームオーバー';

  @override
  String afterHoursNewRank(int rank) {
    return '新たに $rank 位にランクイン';
  }

  @override
  String get afterHoursPlayAgain => 'もう一度プレイ';

  @override
  String get afterHoursBackToArcade => 'アーケードに戻る';

  @override
  String get afterHoursArcade => 'アーケード';

  @override
  String get afterHoursLandscapeNote => 'プレイ中は横向きに回転します';

  @override
  String get afterHoursTouch => 'タッチ';

  @override
  String get afterHoursNewTag => '新着';

  @override
  String get afterHoursNoScores => 'まだスコアがありません';

  @override
  String get afterHoursPerfect => 'パーフェクト';

  @override
  String get afterHoursBoxSet => 'ボックスセット';

  @override
  String get afterHoursBufferRun => 'バッファラン';

  @override
  String get afterHoursBufferRunGenre => '重力反転エンドレスランナー';

  @override
  String get afterHoursBufferRunPitch =>
      '読み込み画面でおなじみのランナーがついに走り出します。2段ジャンプと重力反転で天井へ飛び移れます。';

  @override
  String get afterHoursBufferRunRemote =>
      'OK でジャンプ、空中でもう一度押すと上下反転。下でスライド。天井では上下が入れ替わります。';

  @override
  String get afterHoursBufferRunTouch =>
      'タップでジャンプ、空中で再タップすると上下反転。走っている側へスワイプでスライド。';

  @override
  String get afterHoursFastForward => 'ファストフォワード';

  @override
  String get afterHoursFastForwardGenre => '3レーンランナー';

  @override
  String get afterHoursFastForwardPitch =>
      '映画館のロビーにある3つの通路を駆け抜けます。低い障害物を飛び越えつつ、誰が来ても動いてくれないポップコーンワゴンには気をつけましょう。';

  @override
  String get afterHoursFastForwardRemote => '上下ボタンでレーン変更、OK でジャンプ。';

  @override
  String get afterHoursFastForwardTouch => '上下スワイプでレーン変更。タップでジャンプ。';

  @override
  String get afterHoursCableCrawl => 'ケーブルクロール';

  @override
  String get afterHoursCableCrawlGenre => 'グリッドクローラー';

  @override
  String get afterHoursCableCrawlPitch =>
      'HDMI ケーブルをテレビ台の裏側で操り、信号につなぎます。信号バーを取るたびにケーブルが長くなります。';

  @override
  String get afterHoursCableCrawlRemote => '方向キーで方向転換。ケーブルは止まりません。';

  @override
  String get afterHoursCableCrawlTouch => 'スワイプで方向転換。';

  @override
  String get afterHoursCaseStack => 'ケーススタック';

  @override
  String get afterHoursCaseStackGenre => 'ワンボタンスタック';

  @override
  String get afterHoursCaseStackPitch =>
      'ライブラリの作品の Blu-ray ケースで、棚まで届くタワーを築きましょう。はみ出た部分は切り落とされるので、ぴったり重ねるのがコツです。';

  @override
  String get afterHoursCaseStackRemote => 'OK でケースを落とします。';

  @override
  String get afterHoursCaseStackTouch => '画面のどこでもタップでドロップ。';

  @override
  String get afterHoursPixelPurge => 'ピクセルパージ';

  @override
  String get afterHoursPixelPurgeGenre => 'ブロック崩し';

  @override
  String get afterHoursPixelPurgePitch =>
      'エンコード不良でブロックノイズだらけになった画面が、1秒ごとに少しずつ迫ってきます。下に届く前に、再生ボタンをシークバーで跳ね返して消しましょう。';

  @override
  String get afterHoursPixelPurgeRemote => '左右キーでシークバーを移動。ボールは自動で発射されます。';

  @override
  String get afterHoursPixelPurgeTouch => 'ドラッグでシークバーを移動。';

  @override
  String get afterHoursHowToPlay => '遊び方';

  @override
  String get afterHoursStart => '開始';

  @override
  String get afterHoursBackToGame => 'ゲームに戻る';

  @override
  String get afterHoursEnemies => '敵';

  @override
  String get afterHoursObstacles => '障害物';

  @override
  String get afterHoursPowerups => 'パワーアップ';

  @override
  String get afterHoursCastShieldLine => '1回だけダメージを防ぐシールド。';

  @override
  String get afterHoursCastPointsLine => '1つ25ポイントです。';

  @override
  String get afterHoursCastLagBat => 'ラグバット';

  @override
  String get afterHoursCastLagBatLine => '頭の高さで急降下。スライディングで回避。';

  @override
  String get afterHoursCastGremlin => 'ノイズグレムリン';

  @override
  String get afterHoursCastGremlinLine => '床や天井を跳ねて接近。ジャンプで回避。';

  @override
  String get afterHoursCastCable => 'ケーブルコイル';

  @override
  String get afterHoursCastCableLine => '床や天井にある低い障害物。ジャンプで回避。';

  @override
  String get afterHoursCastBanner => '読み込みバナー';

  @override
  String get afterHoursCastBannerLine => '看板の下をスライド。裏側の支柱は壁になります。';

  @override
  String get afterHoursCastSkipIntro => 'イントロをスキップ';

  @override
  String get afterHoursCastSkipIntroLine => '3秒間のダッシュですべてを吹き飛ばす。';

  @override
  String get afterHoursCastPopcorn => 'ポップコーン';

  @override
  String get afterHoursCastRollingReel => '暴走リール';

  @override
  String get afterHoursCastRollingReelLine => '走るより速くレーンを転がってきます。ジャンプで避けましょう。';

  @override
  String get afterHoursCastUsher => '案内係';

  @override
  String get afterHoursCastUsherLine => 'こちらへ歩いてきて、途中で1度だけレーンを変えます。';

  @override
  String get afterHoursCastVelvetRope => 'ベルベットロープ';

  @override
  String get afterHoursCastVelvetRopeLine => '低い障害物。ジャンプかレーン変更で避けましょう。';

  @override
  String get afterHoursCastPopcornCart => 'ポップコーンカート';

  @override
  String get afterHoursCastPopcornCartLine => '高くて飛び越えられません。レーンを変えて避けましょう。';

  @override
  String get afterHoursCastFrontRowPass => '最前列パス';

  @override
  String get afterHoursCastMagnet => 'マグネット';

  @override
  String get afterHoursCastMagnetLine => '8秒間、すべてのレーンのチケットを引き寄せます。';

  @override
  String get afterHoursCastTicket => 'チケット';

  @override
  String get afterHoursCastBug => 'ノイズバグ';

  @override
  String get afterHoursCastBugLine => 'ランダムに動き回ります。';

  @override
  String get afterHoursCastTangle => 'もつれケーブル';

  @override
  String get afterHoursCastTangleLine => 'プラグをゆっくり追いかけてきます。';

  @override
  String get afterHoursCastStatic => '固定';

  @override
  String get afterHoursCastStaticLine => '通れないマス。シグナル3つごとに1つ現れます。';

  @override
  String get afterHoursCastBrick => '電源アダプター';

  @override
  String get afterHoursCastBrickLine => 'シグナル5つごとに2×2のブロックが現れます。';

  @override
  String get afterHoursCastGhost => 'ゴースト';

  @override
  String get afterHoursCastGhostLine => '5秒間、外枠以外のすべてをすり抜けられます。';

  @override
  String get afterHoursCastSnip => 'カット';

  @override
  String get afterHoursCastSnipLine => 'ケーブルを半分にカットしてボーナスポイントを獲得します。';

  @override
  String get afterHoursCastSignal => 'シグナル';

  @override
  String get afterHoursCastSignalLine => 'ポイントを獲得し、ケーブルが2つ伸びます。';

  @override
  String get afterHoursCastShelfCat => '棚の猫';

  @override
  String get afterHoursCastShelfCatLine => '近づくケースをたたいて速くスライドさせます。';

  @override
  String get afterHoursCastBluCase => 'Blu-rayケース';

  @override
  String get afterHoursCastBluCaseLine => 'ライブラリの作品。はみ出した部分は切り落とされます。';

  @override
  String get afterHoursCastSteelbook => 'スチールブック';

  @override
  String get afterHoursCastSteelbookLine => '10個ごとのケース。かなり速くスライドします。';

  @override
  String get afterHoursCastPerfect => 'パーフェクトドロップ';

  @override
  String get afterHoursCastPerfectLine => 'ぴったり重ねると、ケースの幅が少し広がります。';

  @override
  String get afterHoursCastBoxSet => 'ボックスセット';

  @override
  String get afterHoursCastBoxSetLine => 'パーフェクトドロップを3回連続で決めると幅が大きく広がります。';

  @override
  String get afterHoursCastDeadPixel => 'ドット欠け';

  @override
  String get afterHoursCastDeadPixelLine => '消したブロックから落下。受け取るとシークバーが縮みます。';

  @override
  String get afterHoursCastMacroblock => 'マクロブロック';

  @override
  String get afterHoursCastMacroblockLine => '1回当てるだけで消せます。';

  @override
  String get afterHoursCastKeyframe => 'キーフレーム';

  @override
  String get afterHoursCastKeyframeLine => '3回当てると消え、パワーアップを落とします。';

  @override
  String get afterHoursCastHdrLine => '8秒間、シークバーの幅が2倍になります。';

  @override
  String get afterHoursCastBufferNet => 'バッファ';

  @override
  String get afterHoursCastBufferNetLine => 'シークバーの下にネットを張り、ミスを1回防ぎます。';

  @override
  String get afterHoursBufferRunCardTouch =>
      'タップでジャンプ、空中で再タップで上下反転。走っている側へスワイプでスライド。';

  @override
  String get afterHoursPixelPurgeCardRemote => '左右でシークバーを動かします。';

  @override
  String get remoteMediaNotificationTitle => 'リモート再生通知';

  @override
  String get remoteMediaNotificationSubtitle =>
      'ほかのデバイスで視聴中にシステムのメディアコントロールを表示します';

  @override
  String get remoteActivityWatching => 'Moonfin で視聴中';

  @override
  String get remoteActivityListening => 'Moonfin で再生中';

  @override
  String get clickpadSeeking => 'クリックパッドでのシークを許可';

  @override
  String get clickpadSeekingDescription =>
      '左右のクリックやタッチパッドのスワイプでシークできる条件を設定します。許可されていない場合は、最初の操作でコントロールが表示されます。';

  @override
  String get clickpadSeekingControlsVisible => 'コントロール表示中のみ';

  @override
  String get clickpadSeekingPausedOnly => '一時停止中のみ';

  @override
  String get topNavbarStyle => 'トップバーのスタイル';

  @override
  String get topNavbarStyleClassic => 'クラシック';

  @override
  String get topNavbarStyleTabline => 'タブライン';

  @override
  String get topNavbarStyleAtlas => 'アトラス';

  @override
  String get topNavbarStyleClassicHint => '標準のバー';

  @override
  String get topNavbarStyleTablineHint => '枠なし・下線付きのテキストタブ';

  @override
  String get topNavbarStyleAtlasHint => 'タブからショートカットとアートワークのパネルを表示';

  @override
  String get sidebarStyle => 'サイドバーのスタイル';

  @override
  String get sidebarStyleClassic => 'クラシック';

  @override
  String get sidebarStyleReel => 'リール';

  @override
  String get sidebarStyleMosaic => 'モザイク';

  @override
  String get sidebarStyleClassicHint => '標準のサイドバー';

  @override
  String get sidebarStyleReelHint => 'メニューを回転させて切り替えるホイール形式';

  @override
  String get sidebarStyleMosaicHint => 'ライブラリのアートワークをタイル状に並べたパネル';

  @override
  String navContinueIn(String section) {
    return '$section の視聴を続ける';
  }

  @override
  String navFeatured(String title) {
    return '注目: $title';
  }

  @override
  String get navOpenMenu => 'メニューを開く';

  @override
  String get navReelSwipeHint => 'スワイプで回転し、中央をタップして移動';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return '$genres がお好きなあなたに';
  }

  @override
  String get siloSectionBecauseYouWatched => '視聴した作品からのおすすめ';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return '「$title」を視聴したあなたに';
  }

  @override
  String get siloSectionForYou => 'あなたへのおすすめ';

  @override
  String get siloSectionHiddenGems => '隠れた名作';

  @override
  String get siloSectionHighlyRatedInLibrary => 'ライブラリ内の高評価作品';

  @override
  String get siloSectionNextInYourSeries => '視聴中のシリーズの続き';

  @override
  String get siloSectionPickedFromYourHistory => '視聴履歴からのおすすめ';

  @override
  String get siloSectionPopularOnServer => 'このサーバーで人気';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => '似たプロフィールのユーザーに人気';

  @override
  String get siloSectionRandomPicks => 'ランダムピックアップ';

  @override
  String get siloSectionRecentlyAddedAudiobooks => '最近追加されたオーディオブック';

  @override
  String get siloSectionRecentlyAddedEbooks => '最近追加された電子書籍';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library に最近追加された項目';
  }

  @override
  String get siloSectionRecentlyAddedManga => '最近追加されたマンガ';

  @override
  String get siloSectionRecentlyAddedMovies => '最近追加された映画';

  @override
  String get siloSectionRecentlyAddedTv => '最近追加されたTV番組';

  @override
  String get siloSectionRecentlyReleasedAudiobooks => '最近リリースされたオーディオブック';

  @override
  String get siloSectionRecentlyReleasedEbooks => '最近リリースされた電子書籍';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library で最近リリースされたエピソード';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library で最近リリースされた項目';
  }

  @override
  String get siloSectionRecentlyReleasedManga => '最近リリースされたマンガ';

  @override
  String get siloSectionRecentlyReleasedMovies => '最近公開された映画';

  @override
  String get siloSectionRecommendedForYou => 'あなたへのおすすめ';

  @override
  String get siloSectionReturningShows => '継続シリーズ';

  @override
  String get siloSectionSeasonalChristmasClassics => 'クリスマスの名作';

  @override
  String get siloSectionSeasonalChristmasComedies => 'クリスマスコメディ';

  @override
  String get siloSectionSeasonalChristmasFamily => '家族で楽しむクリスマス';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'クリスマスのお気に入り';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark クリスマス';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'クリスマス・ラブコメ';

  @override
  String get siloSectionSeasonalEasterFaith => 'イースターの物語';

  @override
  String get siloSectionSeasonalEasterFamily => 'イースター映画';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => '家族のお気に入り';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'ファミリー映画ナイト';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'ハロウィンアニメ';

  @override
  String get siloSectionSeasonalHalloweenFamily => '家族で楽しむハロウィン';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'ハロウィンのお気に入り';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'ハロウィン・ホラー';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ハロウィンTV';

  @override
  String get siloSectionSeasonalNewYearFavorites => '新年の映画';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons => '土曜朝のアニメ';

  @override
  String get siloSectionSeasonalSaturdayMorningModern => '土曜朝のお気に入り';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties => '90年代の土曜の朝';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'アイルランド映画';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'アイルランドのTV番組';

  @override
  String get siloSectionSeasonalSummerBlockbusters => '夏の超大作';

  @override
  String get siloSectionSeasonalSummerClassicSummer => '夏の名作映画';

  @override
  String get siloSectionSeasonalSummerNostalgia => '夏のノスタルジー';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => '感謝祭の映画';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => '心温まるお気に入り';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'バレンタインのおすすめ';

  @override
  String get siloSectionSeasonalValentinesLoveStories => '名作ラブストーリー';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => '恋愛ドラマ';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'バレンタインのラブコメ';

  @override
  String get siloSectionSeasonalPicks => '季節のおすすめ';

  @override
  String siloSectionTopGenre(String genre) {
    return '人気の $genre';
  }

  @override
  String get siloSectionTopPicksToday => '今日のおすすめ';

  @override
  String get siloSectionTopRated => '高評価の作品';

  @override
  String get siloSectionTopRatedMovies => '高評価の映画';

  @override
  String get siloSectionTopRatedTv => '高評価のTV番組';

  @override
  String get siloSectionTrendingOnServer => 'サーバーで人気の作品';

  @override
  String get siloSectionTrendingThisWeek => '今週のトレンド';

  @override
  String get recordingsScopeMine => '自分のみ';

  @override
  String get recordingsScopeEveryone => '全員';

  @override
  String get myRecordings => 'マイ録画';

  @override
  String get myRecordingsEmpty => '予約した録画がここに表示されます。';

  @override
  String get addToMyRecordings => 'マイ録画に追加';

  @override
  String get addedToMyRecordings => 'マイ録画に追加しました';

  @override
  String get addSeriesToMyRecordings => 'シリーズをマイ録画に追加';

  @override
  String ownerRecordingOne(String name) {
    return '$name が録画しています';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first と $second が録画しています';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count人のユーザーが録画中',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name もこれを待っています';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first と $second もこれを待っています';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count人のユーザーも待機中',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name も「マイ録画」にこれを登録しています。キャンセルすると全員の録画が停止されます。';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first と $second も「マイ録画」にこれを登録しています。キャンセルすると全員の録画が停止されます。';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count人のユーザーも「マイ録画」に登録しています。キャンセルすると全員の録画が停止します。',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name もマイ録画に追加しています。削除すると全員分から削除されます。';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first と $second もマイ録画に追加しています。削除すると全員分から削除されます。';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count人のユーザーも「マイ録画」に登録しています。削除すると全員分が削除されます。',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => '保つ';

  @override
  String get sharedCancelForEveryone => '全員分をキャンセル';

  @override
  String get sharedDeleteForEveryone => '全員分を削除';

  @override
  String get sharedSeriesChange => '他のユーザーもこのシリーズを録画しています。変更は全員に適用されます。';

  @override
  String get sharedKeepAsIs => '変更しない';

  @override
  String get sharedChangeForEveryone => '全員分を変更';

  @override
  String get showOriginalTitle => '原題を表示';

  @override
  String get showOriginalTitleDetailsDescription =>
      '翻訳されたタイトルと異なる場合、詳細ページに原題を表示します';

  @override
  String get showOriginalTitleLibraryDescription =>
      '翻訳されたタイトルと異なる場合、ライブラリの作品に原題を表示します';

  @override
  String get originalTitleModeOff => 'オフ';

  @override
  String get originalTitleModeReplace => '原題を表示';

  @override
  String get originalTitleModeSubtitle => 'サブタイトルとして表示';

  @override
  String get originalTitleModeParentheses => '括弧付きで表示';

  @override
  String get readerLayoutSingle => '単ページ';

  @override
  String get readerLayoutTwoPage => '見開き';

  @override
  String get readerLayoutVertical => '縦方向';

  @override
  String get readerRightToLeft => '右から左 (マンガ)';

  @override
  String get readerLeftToRight => '左から右';

  @override
  String get readerThumbnails => 'サムネイル';

  @override
  String get readerHighlight => 'ハイライト';

  @override
  String get readerHighlightSaved => 'ハイライトを保存しました';

  @override
  String get readerTextSelected => 'テキストを選択中';

  @override
  String get readerSearchInDocument => 'ドキュメント内を検索';

  @override
  String get readerContents => 'コンテンツ';

  @override
  String get readerHighlights => 'ハイライト';

  @override
  String get readerNoHighlights => 'ハイライトはまだありません';

  @override
  String get readerSettings => '読書設定';

  @override
  String get readerThemeOriginal => 'オリジナル';

  @override
  String get readerThemePaper => 'ペーパー';

  @override
  String get readerThemeQuiet => 'クワイエット';

  @override
  String get readerThemeCalm => '穏やか';

  @override
  String get readerThemeNight => 'ナイト';

  @override
  String get readerFontSystem => 'システム';

  @override
  String get readerFontSerif => 'セリフ';

  @override
  String get readerFontSans => 'サンセリフ';

  @override
  String get readerFontMono => 'モノラル';

  @override
  String get readerJustify => '両端揃え';

  @override
  String get readerBold => '太字';

  @override
  String get readerScroll => 'スクロール';

  @override
  String get readerInvertColors => '色を反転';

  @override
  String get readerMarkRead => '読了にする';

  @override
  String get readerReload => '再読み込み';

  @override
  String get readerFontBook => '書籍';

  @override
  String get readerLinkFailed => 'このリンクを開けませんでした';

  @override
  String get readerFitPage => 'ページに合わせる';

  @override
  String get readerFitWidth => '幅に合わせる';

  @override
  String get readerFitHeight => '高さに合わせる';

  @override
  String get readerZoom => 'ズーム';

  @override
  String get readerReadNextIssue => '次号を読む';

  @override
  String get readerPdfWrongPassword => '入力したパスワードでは PDF を開けません';

  @override
  String get shufflePickBadge => '作品選びをおまかせ';

  @override
  String shufflePickProgress(int current, int total) {
    return '質問 $current / $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current / $total';
  }

  @override
  String get shufflePickYourAnswers => 'あなたの回答';

  @override
  String get shufflePickChange => '変更';

  @override
  String shufflePickQuestionCaption(int number) {
    return '質問 $number';
  }

  @override
  String get shufflePickTypeTitle => '映画とシリーズ、どちらにしますか？';

  @override
  String get shufflePickTypeSub => 'どちらかを選ぶか、おまかせにできます。';

  @override
  String get shufflePickMovie => '映画';

  @override
  String get shufflePickShow => 'シリーズ';

  @override
  String get shufflePickEither => 'どちらでも';

  @override
  String get shufflePickAnythingGoes => 'おまかせ';

  @override
  String get shufflePickMovieOrShow => '映画・シリーズ';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '映画$countString本',
      one: '映画1本',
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
      other: 'シリーズ$countString作品',
      one: 'シリーズ1作品',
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
      other: '$countString作品',
      one: '1作品',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'どのライブラリから選びますか？';

  @override
  String get shufflePickLibrarySubMovies => '映画が含まれるライブラリのみ表示しています。';

  @override
  String get shufflePickLibrarySubShows => 'シリーズが含まれるライブラリのみ表示しています。';

  @override
  String get shufflePickLibrarySubBoth => '映画またはシリーズが含まれるライブラリのみ表示しています。';

  @override
  String get shufflePickAllLibraries => 'すべてのライブラリ';

  @override
  String get shufflePickGenreTitle => '気になるジャンルはありますか？';

  @override
  String get shufflePickGenreSub => '1つ選ぶか、指定なしにできます。';

  @override
  String get shufflePickAnyGenre => 'すべてのジャンル';

  @override
  String get shufflePickTimeTitle => 'どのくらいの時間がありますか？';

  @override
  String get shufflePickTimeSub => '時間に合う映画だけを選びます。';

  @override
  String get shufflePickTimeShort => '90分未満';

  @override
  String get shufflePickTimeShortHint => '短時間で気軽に';

  @override
  String get shufflePickTimeNormal => '約2時間';

  @override
  String get shufflePickTimeNormalHint => '標準的な映画の長さ';

  @override
  String get shufflePickTimeLong => '長編・大作';

  @override
  String get shufflePickTimeLongHint => 'じっくり楽しめる長編';

  @override
  String get shufflePickDoesntMatter => '指定なし';

  @override
  String get shufflePickAnyLength => '長さは指定なし';

  @override
  String get shufflePickSeenTitle => '未視聴と視聴済み、どちらにしますか？';

  @override
  String get shufflePickSeenSub => '新しい作品にするか、お気に入りの作品をもう一度楽しむか選べます。';

  @override
  String get shufflePickSomethingNew => '未視聴の作品';

  @override
  String get shufflePickSomethingNewHint => 'まだ視聴していない作品';

  @override
  String get shufflePickRewatch => '再視聴';

  @override
  String get shufflePickRewatchHint => '懐かしのお気に入り';

  @override
  String get shufflePickSeenOrNot => '視聴状況は指定なし';

  @override
  String get shufflePickProgressTitle => '新しいシリーズと視聴中の続き、どちらにしますか？';

  @override
  String get shufflePickProgressSub => '新しいシリーズを始めるか、途中の作品から再開できます。';

  @override
  String get shufflePickStartNew => '新しく始める';

  @override
  String get shufflePickStartNewHint => 'まだ視聴を始めていないシリーズ';

  @override
  String get shufflePickKeepWatching => '続きを視聴';

  @override
  String get shufflePickKeepWatchingHint => '前回の続きから再生';

  @override
  String get shufflePickNewOrStarted => '未開始・視聴中';

  @override
  String get shufflePickSurprise => 'おまかせ';

  @override
  String get shufflePickPicked => 'あなたへのおすすめ';

  @override
  String get shufflePickClosest => '近い候補';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべての回答に一致する作品がなかったため、「$answers」の回答を除外して選びました。',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => '視聴状況';

  @override
  String get shufflePickRelaxProgress => '開始状況';

  @override
  String get shufflePickRelaxTime => '時間';

  @override
  String get shufflePickRelaxGenre => 'ジャンル';

  @override
  String get shufflePickRelaxLibrary => 'ライブラリ';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first と $second';
  }

  @override
  String get shufflePickMoreInfo => '詳細を見る';

  @override
  String get shufflePickNotThisOne => '別の候補を見る';

  @override
  String get shufflePickShuffleAgain => 'もう一度シャッフル';

  @override
  String get shufflePickStartOver => '最初からやり直す';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString件中 $current件目',
      one: '1件中 $current件目',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'その他の候補';

  @override
  String get shufflePickInProgress => '視聴中';

  @override
  String get shufflePickNothing => '候補が見つかりませんでした';

  @override
  String get shufflePickLoadFailed => 'サーバーから読み込めませんでした。';

  @override
  String get subtitleSyncTitle => '音声に同期';

  @override
  String get subtitleSyncAction => '同期';

  @override
  String get subtitleSyncReset => 'タイミングをリセット';

  @override
  String get subtitleSyncOriginalTiming => '元のタイミング';

  @override
  String get subtitleSyncHint =>
      'サーバーが音声を解析して字幕のタイミングを合わせます。長い動画では数分かかる場合があります。';

  @override
  String get subtitleSyncQueued => 'サーバーの処理を待機中';

  @override
  String get subtitleSyncAnalyzing => '音声を解析しています';

  @override
  String get subtitleSyncMatching => '字幕のタイミングを合わせています';

  @override
  String get subtitleSyncAlreadySynced => '字幕はすでに音声と合っています。';

  @override
  String get subtitleSyncNoMatch => 'この字幕は音声と一致しません。別のリリースの字幕である可能性があります。';

  @override
  String get subtitleSyncNoAudio => 'サーバーがこの動画の音声を読み取れません。';

  @override
  String get subtitleSyncUnavailable =>
      '現在、サーバーで字幕を同期できません。しばらくしてからもう一度お試しください。';

  @override
  String get subtitleSyncChanged => '同期中に字幕が変更されました。もう一度お試しください。';

  @override
  String get subtitleSyncFailed => '字幕を同期できませんでした。';

  @override
  String get subtitleSyncResetDone => '元のタイミングに戻しました。';

  @override
  String get subtitleSyncError => 'サーバーの字幕同期に接続できませんでした。';

  @override
  String get subtitleSyncForbidden => 'このアカウントでは字幕を同期できません。';

  @override
  String subtitleSyncSynced(String offset) {
    return '同期済み ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'サーバーは同期を続けています。新しいタイミングは次回の字幕読み込み時に反映されます。';

  @override
  String get favoriteMoviesRow => 'お気に入りの映画';

  @override
  String get favoriteSeriesRow => 'お気に入りのシリーズ';

  @override
  String get favoriteEpisodesRow => 'お気に入りのエピソード';

  @override
  String get favoritePeopleRow => 'お気に入りの人物';

  @override
  String get favoriteArtistsRow => 'お気に入りのアーティスト';

  @override
  String get favoriteMusicVideosRow => 'お気に入りのミュージックビデオ';

  @override
  String get favoriteAlbumsRow => 'お気に入りのアルバム';

  @override
  String get favoriteSongsRow => 'お気に入りの曲';

  @override
  String get imdbListsTitle => 'IMDb リスト';

  @override
  String get imdbListsSubtitle => 'IMDb チャートの行を並べ替えます。';

  @override
  String get tmdbListsTitle => 'TMDB リスト';

  @override
  String get tmdbListsSubtitle => 'TMDB チャートの行を並べ替えます。';

  @override
  String get tmdbListsNeedsKey =>
      'この機能を使用するには、Moonbase の設定で TMDB API キーを構成する必要があります。';

  @override
  String get seerrRowsTitle => 'Seerr 行';

  @override
  String get seerrRowsSubtitle => 'Seerr のディスカバリー行を設定します。';

  @override
  String get customRowsTitle => 'カスタム行';

  @override
  String get customRowsSubtitle => '上級者向け: さまざまなソースからホーム画面のカスタム行を設定します。';

  @override
  String get mediaTypeBadgesTitle => 'メディアタイプのバッジ';

  @override
  String get mediaTypeBadgesSubtitle => 'ホーム画面の外部行カードに MOVIE / SERIES ラベルを表示';

  @override
  String get refreshCustomRowsTitle => 'カスタム行を更新';

  @override
  String get refreshCustomRowsSubtitle => 'カスタム行のキャッシュをすべて強制的に更新します。';

  @override
  String get refreshCustomRowsProgressTitle => 'カスタム行を更新中';

  @override
  String get refreshCustomRowsProgressBody => 'カスタム行を再読み込みし、キャッシュを更新しています...';

  @override
  String get refreshCustomRowsDone => 'カスタム行を更新しました。';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'カスタム行の更新に失敗しました: $detail';
  }

  @override
  String get rewatchRowTitle => 'もう一度視聴';

  @override
  String get displayRewatchRow => '再視聴の行を表示';

  @override
  String get displayRewatchRowSubtitle => 'ホームセクションに「もう一度視聴」行を表示します。';

  @override
  String get rewatchSortDescription => '視聴済みアイテムの並べ替え方法を選択します';

  @override
  String get rewatchSortRecentlyWatched => '最近視聴した順';

  @override
  String get rewatchSortRandom => 'ランダム';

  @override
  String get rewatchIncludeMovies => '映画を含める';

  @override
  String get rewatchIncludeMoviesSubtitle => '視聴済みの映画を「もう一度視聴」行に表示します';

  @override
  String get rewatchIncludeShows => 'シリーズを含める';

  @override
  String get rewatchIncludeShowsSubtitle => '視聴済みのシリーズを「もう一度視聴」行に表示します';

  @override
  String get rewatchIncludeCollections => 'コレクションを含める';

  @override
  String get rewatchIncludeCollectionsSubtitle => '視聴済みのコレクションを「もう一度視聴」行に表示します';

  @override
  String get homeRowKindCollections => 'コレクション行';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server のコレクション行';
  }

  @override
  String get homeRowKindGenres => 'ジャンル行';

  @override
  String get homeRowKindPlaylists => 'プレイリスト行';

  @override
  String get homeRowKindAudio => '音声行';

  @override
  String get stillWatchingPromptDescription =>
      '指定数のエピソードを連続視聴した後、「視聴を続ける」の確認を表示します。';

  @override
  String get audioRedetectTitle => '再検出して推奨設定を適用';

  @override
  String get audioRedetectSubtitle => 'オーディオ検出を再実行し、推奨設定にリセットします。';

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
