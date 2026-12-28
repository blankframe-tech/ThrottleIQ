// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get suggestedForYou => 'おすすめのライダー';

  @override
  String get showMore => 'もっと見る';

  @override
  String get settingsTitle => '設定';

  @override
  String get riderFallbackName => 'ライダー';

  @override
  String get appearanceSection => '外観';

  @override
  String get languageSection => '言語';

  @override
  String get languageSystemLabel => 'システムの設定';

  @override
  String get languageSystemDescription => 'スマホの言語に合わせます';

  @override
  String get emergencyContactsSection => '緊急連絡先';

  @override
  String get emergencyContactsDescription =>
      'SafeQRカードと、シンプルモードの「緊急」ボタンで使います。ThrottleIQには、転倒や事故を検知したり誰かに知らせたりする機能はまだありません。';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQがこの連絡先へ自動で知らせる機能は、まだありません。';

  @override
  String get emergencyContactsAckTitle => '連絡先への自動通知はまだありません';

  @override
  String get emergencyContactsAckBody =>
      '連絡先を保存しました。ただし、事故のあとにThrottleIQからSMSやメールを送ることはまだできません。対応するまでは、走り出す前に誰かへルートを伝えておいてください。';

  @override
  String get emergencyContactsAckAction => 'わかりました';

  @override
  String get emergencyContactsEmpty => '連絡先がまだありません。信頼できる人を追加しましょう。';

  @override
  String emergencyContactsLoadError(String error) {
    return '連絡先を読み込めませんでした：$error';
  }

  @override
  String get addAction => '追加';

  @override
  String get cancelAction => 'キャンセル';

  @override
  String get addEmergencyContactTitle => '緊急連絡先を追加';

  @override
  String get contactNameField => '名前';

  @override
  String get contactPhoneField => '電話番号';

  @override
  String get contactEmailFieldOptional => 'メール（任意）';

  @override
  String get signOutAction => 'ログアウト';

  @override
  String get navSocialLabel => 'ソーシャル';

  @override
  String get navRidesLabel => 'ライド';

  @override
  String get navRecordLabel => '記録';

  @override
  String get navPlacesLabel => 'スポット';

  @override
  String get navProfileLabel => 'プロフィール';

  @override
  String get bikePickerSheetTitle => '今日乗るバイク';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ライド$count回',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => '変更';

  @override
  String get ridesStatLabel => 'ライド';

  @override
  String get kilometresStatLabel => 'キロ';

  @override
  String get dayStreakStatLabel => '連続日数';

  @override
  String get rideNotFoundMessage => 'ライドが見つかりません';

  @override
  String get niceRideGreeting => 'ナイスライド！';

  @override
  String niceRideGreetingNamed(String name) {
    return '$nameさん、ナイスライド！';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => '時間';

  @override
  String get avgSpeedStatLabel => '平均';

  @override
  String get maxSpeedStatLabel => '最高';

  @override
  String get movingStatLabel => '走行';

  @override
  String get jamStatLabel => '渋滞';

  @override
  String get scoreSmoothLabel => 'スムーズ';

  @override
  String get scoreSteadyLabel => '安定';

  @override
  String get scoreAggressiveLabel => '荒め';

  @override
  String get speedBandIdleLabel => '停止';

  @override
  String get speedBandNormalLabel => '普通';

  @override
  String get speedBandBriskLabel => '速め';

  @override
  String get speedBandHardLabel => '高速';

  @override
  String get speedOutlierTitle => 'いつもの流れより速めでした';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'このライドの一部で$riderKmh km/h出ていました。ここを走るライダーは、ふだん$baselineKmh km/h前後です。';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'このライドの一部で$riderMph mph出ていました。ここを走るライダーは、ふだん$baselineMph mph前後です。';
  }

  @override
  String get ridingScoreLabel => 'ライディングスコア';

  @override
  String get outOf100Label => '100点満点';

  @override
  String get hardBrakesStatLabel => '急ブレーキ';

  @override
  String get rapidAccelStatLabel => '急加速';

  @override
  String get highJerkStatLabel => '急な挙動';

  @override
  String get routeSectionLabel => 'ルート';

  @override
  String get saveAndDoneAction => '保存して完了';

  @override
  String get shareAction => '共有';

  @override
  String get rideReplayPlay => 'ライドのリプレイを再生';

  @override
  String get rideReplayPause => 'ライドのリプレイを一時停止';

  @override
  String get exportJsonAction => 'JSONで書き出す';

  @override
  String get exportGpxAction => 'GPXで書き出す';

  @override
  String get exportCsvAction => 'CSVで書き出す';

  @override
  String get exportFailedMessage => '書き出しに失敗しました';

  @override
  String get telemetrySectionLabel => 'テレメトリー';

  @override
  String get ridingPaceLabel => '走行中の平均速度';

  @override
  String get movingStoppedLabel => '走行 / 停止';

  @override
  String get routeGpsDetailsLabel => 'ルートのGPS詳細';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'GPSポイント$count個',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'スタート';

  @override
  String get finishPointLabel => 'ゴール';

  @override
  String get exploreFullRouteAction => 'ルート全体を地図で見る';

  @override
  String get saveAsRouteAction => 'ルートとして保存';

  @override
  String get mapExpandHintLabel => '地図をタップで拡大';

  @override
  String get elevationGainLabel => '獲得標高';

  @override
  String get elevationLossLabel => '下降量';

  @override
  String get elevationProfileLabel => '標高グラフ';

  @override
  String get speedProfileLabel => '速度グラフ';

  @override
  String get rideExportShareSubject => 'ThrottleIQのライドデータ';

  @override
  String get autoTrackingTileTitle => 'ライドを自動検出';

  @override
  String get autoTrackingTileSubtitle =>
      'スタートを押さなくてもライドを記録します。乗っていない日で、1日あたり約3～5%のバッテリーを使います。';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'ライドを検出するには、スマホの位置情報サービスをオンにしてください。';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'ライドの検出には位置情報の許可が必要です。「設定」をタップして位置情報を開き、「常に」（Androidは「常に許可」）を選んでから、戻ってもう一度オンにしてください。';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ライドを検出するには、バックグラウンドでの位置情報が必要です。「設定」をタップして位置情報を開き、「常に」（Androidは「常に許可」）を選んでから、戻ってもう一度オンにしてください。';

  @override
  String get autoTrackingStartFailedMessage => 'この端末ではバックグラウンド記録を開始できませんでした。';

  @override
  String get bikeConfirmationTitle => 'どのバイクで走りましたか？';

  @override
  String get bikeConfirmationBody =>
      'このライドは自動で検出し、使用中のバイクに記録しました。整備の時期がずれないように確認してください。';

  @override
  String get bikeConfirmationUpdatedMessage => 'ライドを更新しました。';

  @override
  String get notAMotorcycleRideAction => 'バイクではない移動';

  @override
  String get notAMotorcycleRideConfirmTitle => 'バイクではない移動ですか？';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'このライドを削除し、その距離をバイクから差し引くので、整備の時期がずれません。共有した投稿がある場合は、それも削除されます。この操作は取り消せません。';

  @override
  String loggedToBikeLabel(String bikeName) {
    return '記録先：$bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'バイクを変更';

  @override
  String get rideModeSoloLabel => 'ソロ';

  @override
  String get rideModeGroupLabel => 'グループ';

  @override
  String get rideModeInviteFriendsAction => '仲間を招待';

  @override
  String get rideModeJoinByCodeAction => 'コードで参加';

  @override
  String get joinRideByCodeTitle => 'ライドに参加';

  @override
  String get joinRideByCodeSubtitle => 'ライドの主催者から届いた6文字のコードを入力してください。';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => '参加';

  @override
  String get joinRideCodeInvalidFormat => 'コードの形式が正しくないようです。';

  @override
  String get joinRideGenericError => 'ライドに参加できませんでした。コードを確認して、もう一度お試しください。';

  @override
  String get shareRideCodeButtonTooltip => 'ライドコードを共有';

  @override
  String get shareRideCodeTitle => 'このライドのコードを共有';

  @override
  String get shareRideCodeSubtitle => 'ライド中は、このコードを知っている人なら誰でも参加できます。';

  @override
  String get shareRideCodeCopyAction => 'コードをコピー';

  @override
  String get shareRideCodeShareAction => '共有';

  @override
  String get shareRideCodeCopied => 'コードをコピーしました';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'ThrottleIQのライド「$rideName」で一緒に走ろう！参加コードは$codeです。';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle => '救急隊員などが読み取れる医療情報カード';

  @override
  String get safeQrIntro =>
      'スマホのカメラがあれば誰でも読み取れます。読み取る側にアプリやアカウントは不要です。救急隊員や交通警察に知っておいてほしいことを入力してください。';

  @override
  String get safeQrEmptyStateHint => '下で血液型を入力すると、カードが作成されます';

  @override
  String get safeQrMedicalInfoSection => '医療情報';

  @override
  String get safeQrBloodGroupField => '血液型';

  @override
  String get safeQrBloodGroupHint => '例：O+';

  @override
  String get safeQrAllergiesField => 'アレルギー';

  @override
  String get safeQrConditionsField => '持病・既往症';

  @override
  String get safeQrMedicationsField => '服用中の薬';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$nameさん（1番目の緊急連絡先）は自動でカードに載ります。';
  }

  @override
  String get safeQrNoContactNote => '上で緊急連絡先を追加すると、このカードに自動で載ります。';

  @override
  String get safeQrSaveAction => '保存';

  @override
  String get safeQrSavedMessage => 'SafeQRの情報を保存しました。';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'あなたのアカウントに非公開で保存されるので、再インストールや機種変更のあとも復元されます。誰かがQRを読み取るまでは、あなたにしか見えません。';

  @override
  String get safeQrShareImageAction => 'QR画像を保存・共有';

  @override
  String get myQrTitle => 'マイQRコード';

  @override
  String get myQrIntro =>
      'このコードを読み取ったライダーが、あなたをフォローします。ThrottleIQのスキャナーでも、スマホのカメラでも読み取れます。';

  @override
  String get myQrShareAction => '共有';

  @override
  String get myQrSaveAction => '画像を保存';

  @override
  String myQrShareText(String link) {
    return 'ThrottleIQでフォローしてください：$link';
  }

  @override
  String get myQrSaved => 'QRコードを写真に保存しました。';

  @override
  String get myQrSaveNoAccess => '写真に保存できません。設定で写真へのアクセスを許可してください。';

  @override
  String get myQrImageFailed => 'QRコードの画像を作成できませんでした。';

  @override
  String get scanQrAction => 'QRを読み取る';

  @override
  String get scanQrTitle => 'ライダーのQRを読み取る';

  @override
  String get scanQrHint => 'フォローしたいライダーのThrottleIQ QRコードにカメラを向けてください。';

  @override
  String get scanQrTorch => 'ライト';

  @override
  String get scanQrCameraDenied => 'カメラへのアクセスがオフです。QRコードを読み取るには、設定で許可してください。';

  @override
  String get scanQrCameraError => 'カメラを起動できませんでした。';

  @override
  String followLinkFollowed(String name) {
    return '$nameさんをフォローしました。';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return '$nameさんはすでにフォロー中です。';
  }

  @override
  String get followLinkSelf => 'これはあなた自身のQRコードです。';

  @override
  String get followLinkInvalid => 'ThrottleIQのライダーコードではありません。';

  @override
  String get followLinkSignInFirst => 'ログインすると、このライダーのフォローが完了します。';

  @override
  String get followLinkFailed => 'このライダーをフォローできませんでした。通信状況を確認して、もう一度お試しください。';

  @override
  String get safeQrShareImageFailed => 'QR画像を作成できませんでした。';

  @override
  String get weatherUnavailableTooltip => 'このライドの天気データはありません';

  @override
  String get weatherUnavailableLabel => '天気情報なし';

  @override
  String get overspeedSettingTitle => '速度超過の警告ライン';

  @override
  String get overspeedSettingSubtitle => 'この速度を超えると、振動と画面で知らせます';

  @override
  String get alertFlashSettingTitle => 'アラート時に地図を光らせる';

  @override
  String get alertFlashSettingSubtitle => '急ブレーキ、速度超過、疲労のアラートで走行画面に色がつきます';

  @override
  String get iosAutoTrackingAdvisory =>
      'iOSで検出を途切れさせないために、アプリスイッチャーからThrottleIQを強制終了せず、バックグラウンドに残しておいてください。';

  @override
  String get recentDetectionsTitle => '自動検出の履歴';

  @override
  String get recentDetectionsSubtitle => '自動記録で保存・破棄された最近の移動を確認できます';

  @override
  String get recentDetectionsEmpty => '最近の自動検出はまだありません。';

  @override
  String get rejectionTooShort => '移動距離が短すぎました';

  @override
  String get rejectionTooSlow => 'ライドと判定するには速度が低すぎました';

  @override
  String get rejectionTooFewFixes => 'GPSの測位データが足りませんでした';

  @override
  String get rejectionNoMovement => '乗り物での移動は検出されませんでした';

  @override
  String get rideAlertHardBraking => 'ブレーキはやさしく';

  @override
  String get rideAlertRapidAccel => 'アクセルはなめらかに';

  @override
  String get rideAlertOverspeed => 'スピード注意';

  @override
  String get rideAlertFatigue => 'そろそろ休憩しましょう';

  @override
  String get liveShareAgainAction => 'リンクをもう一度共有';

  @override
  String get liveShareStopAction => '今すぐ共有を停止';

  @override
  String get liveShareStopDescription => 'リンクは使えなくなります。ライドの記録は続きます。';

  @override
  String get email => 'メールアドレス';

  @override
  String get emailRequired => 'メールアドレスを入力してください';

  @override
  String get invalidEmail => 'メールアドレスが正しくありません';

  @override
  String get password => 'パスワード';

  @override
  String get showPassword => 'パスワードを表示';

  @override
  String get passwordTooShort => 'パスワードが短すぎます';

  @override
  String get signIn => 'ログイン';

  @override
  String get orDivider => 'または';

  @override
  String get continueWithGoogle => 'Googleで続ける';

  @override
  String get noAccountPrompt => 'アカウントをお持ちでないですか？ ';

  @override
  String get signUp => '新規登録';

  @override
  String get welcomeBack => 'おかえりなさい';

  @override
  String get signInSubtitle => 'ログインして、ライドの記録を続けましょう';

  @override
  String get startRide => 'ライドを始める';

  @override
  String get autoTracking => '自動記録';

  @override
  String get maintenance => 'メンテナンス';

  @override
  String get thatUsernameTakenTry => 'そのユーザー名は使われています。別の名前をお試しください。';

  @override
  String errorWithDetail(Object e) {
    return 'エラー：$e';
  }

  @override
  String get whatShouldWeCall => '何とお呼びしましょう？';

  @override
  String get addFirstBike => '最初のバイクを追加';

  @override
  String get nameHandleSoCommunity => '名前と@ユーザー名があると、ほかのライダーがあなたを見つけやすくなります。';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQは、ライドとメンテナンスをバイクごとに記録します。';

  @override
  String get continueAction => '次へ →';

  @override
  String get addBikeTakeTour => 'バイクを追加してツアーへ';

  @override
  String get backArrow => '← 戻る';

  @override
  String get skipNow => '今はスキップ';

  @override
  String get fullName => '氏名 *';

  @override
  String get eGRahimHossain => '例：山田 太郎';

  @override
  String get nameRequired => '名前を入力してください';

  @override
  String get username => 'ユーザー名 *';

  @override
  String get lettersNumbersUnderscore3 => '英字・数字・アンダースコア · 3～20文字';

  @override
  String get n320CharactersLetters => '3～20文字（英字・数字・アンダースコア）';

  @override
  String get brand => 'メーカー *';

  @override
  String get model => '車種 *';

  @override
  String get year => '年式';

  @override
  String get engineCc => '排気量（cc）';

  @override
  String get exitDemo => 'デモを終了';

  @override
  String get yourInfo => 'あなたの情報';

  @override
  String get yourBike => 'あなたのバイク';

  @override
  String get featureTour => '機能ツアー';

  @override
  String get createAccount => 'アカウントを作成';

  @override
  String get back => '戻る';

  @override
  String get joinThrottleiq => 'ThrottleIQに参加';

  @override
  String get trackEveryRideRemember => 'すべてのライドを記録して、走った道を忘れない';

  @override
  String get n6Characters => '6文字以上';

  @override
  String get min6Characters => '6文字以上で入力してください';

  @override
  String get confirmPassword => 'パスワード（確認）';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get signUpWithGoogle => 'Googleで登録';

  @override
  String get alreadyHaveAccount => 'すでにアカウントをお持ちですか？ ';

  @override
  String get rideSmarterTrackDeeper => 'もっと賢く走る。もっと深く記録する。';

  @override
  String get skipTour => 'ツアーをスキップ';

  @override
  String get addBike => 'バイクを追加';

  @override
  String get active => '使用中';

  @override
  String get distance => '距離';

  @override
  String get directions => '経路案内';

  @override
  String get backTour => 'ツアーに戻る';

  @override
  String get next => '次へ →';

  @override
  String get closeGuide => 'ガイドを閉じる';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ ライブライド';

  @override
  String get liveSharingStopped => 'ライブ共有を停止しました';

  @override
  String get discardThisRide => 'このライドを破棄しますか？';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance（$duration）の記録を削除します。このライドは履歴に保存されず、元に戻せません。';
  }

  @override
  String get keepRecording => '記録を続ける';

  @override
  String get discard => '破棄';

  @override
  String get liveSharing => 'ライブ共有オン';

  @override
  String get turnShareLiveLocation => 'オンにして現在地をライブ共有';

  @override
  String get distanceLabel => '距離';

  @override
  String get avgSpeed => '平均速度';

  @override
  String get confidence => '信頼度';

  @override
  String get resume => '再開';

  @override
  String get pause => '一時停止';

  @override
  String get endRide => 'ライド終了';

  @override
  String get discardRide => 'ライドを破棄';

  @override
  String get rideKeptFromLast => '前回のライドが残っています';

  @override
  String get resumeCarryDiscardIt => '再開して続けるか、破棄して新しく始めてください。';

  @override
  String get crashDetected => '転倒・衝突の可能性';

  @override
  String get okEmergencyContactsWill =>
      '大丈夫ですか？タイマーが終わるまでに応答がない場合、このライドは「転倒・衝突の可能性あり」として保存されます。ThrottleIQが代わりに誰かへ連絡することはありません。';

  @override
  String get seconds => '秒';

  @override
  String get imOk => '大丈夫です';

  @override
  String get brakeCaps => 'ブレーキ';

  @override
  String get accelCaps => '加速';

  @override
  String get turnOnLocation => '位置情報をオンにする';

  @override
  String get openAppSettings => 'アプリの設定を開く';

  @override
  String get reportProblem => '問題を報告';

  @override
  String get noBikeYet => 'バイクが未登録です';

  @override
  String get addBikeRideThrottleiq => '乗っているバイクを追加すると、ThrottleIQで記録を始められます。';

  @override
  String get addABike => 'バイクを追加';

  @override
  String get backgroundLocation => 'バックグラウンドでの位置情報';

  @override
  String get backgroundLocationRationale =>
      '「ライドを自動検出」をオンにすると、ThrottleIQはライドを検出して記録するために、アプリを閉じているときや使っていないときも位置情報を収集します。まず動きを検知し、乗り物で移動し始めたときだけGPSをオンにします。次の画面で、位置情報の「常に許可」を求めます。この機能は設定からいつでもオフにできます。';

  @override
  String get notNow => 'あとで';

  @override
  String get continueLabel => '続ける';

  @override
  String get turnOnCaps => 'オンにする';

  @override
  String get settingsCaps => '設定';

  @override
  String get close => '閉じる';

  @override
  String get fetchingRoute => 'ルートを取得中…';

  @override
  String get routeNotAvailable => 'ルートを表示できません';

  @override
  String get zoomIn => '拡大';

  @override
  String get zoomOut => '縮小';

  @override
  String get recenterRoute => 'ルートを中央に表示';

  @override
  String get fullscreenMap => '地図を全画面表示';

  @override
  String get rideRecorded => 'ライドを記録しました';

  @override
  String get unknownDate => '日付不明';

  @override
  String get savedCaps => '保存済み';

  @override
  String get discardedCaps => '破棄';

  @override
  String get briefTripNotClassified => '短い移動のためライドと判定しませんでした';

  @override
  String get activeHours => '検出する時間帯';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return '$startMinutes～$endMinutesの間だけライドを検出します。';
  }

  @override
  String get watchingRidesAllDay => '1日中ライドを検出します。';

  @override
  String get fromLabel => '開始';

  @override
  String get untilLabel => '終了';

  @override
  String get startTimeMustBe => '開始時刻は終了時刻より前にしてください。';

  @override
  String get endRideQuestion => 'ライドを終了しますか？';

  @override
  String get rideWillBeSaved => 'ライドは保存されます。';

  @override
  String get shareRideAfterSaving => '保存後にライドを共有';

  @override
  String get keepRiding => '走り続ける';

  @override
  String endRideCutIdle(String time) {
    return 'バイクが止まった$timeで終了';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'バイクを降りていた最後の$minutes分を除きます。';
  }

  @override
  String get endRidePressHold => 'ライドを終了。長押ししてください。';

  @override
  String get keepHolding => 'そのまま長押し…';

  @override
  String get holdEndRide => '長押しでライド終了';

  @override
  String get startRidePressHold => 'ライドを開始。長押ししてください。';

  @override
  String get goCaps => 'GO';

  @override
  String get holdCaps => '長押し';

  @override
  String get recordingNotificationTextUser => 'バックグラウンドでライドを記録しています';

  @override
  String get recordingNotificationTextAuto => 'ライドを検出して記録しています';

  @override
  String get rideRecordingActive => 'ライドを記録中';

  @override
  String get rideDetected => 'ライドを検出';

  @override
  String get recordingLocationOff => '位置情報がオフです。ライドを始めるには、位置情報サービスをオンにしてください。';

  @override
  String get recordingPermissionDenied => 'ライドを記録するには位置情報の許可が必要です。設定で許可してください。';

  @override
  String get addBikeBeforeRecording => 'ライドを記録する前に、バイクを追加してください。';

  @override
  String get recordingStartFailed => 'ライドを開始できませんでした。もう一度お試しください。';

  @override
  String get aRider => 'ライダー';

  @override
  String get followUnnamedRider => 'このライダー';

  @override
  String livePositionsUnavailable(Object e) {
    return 'メンバーの現在地を取得できません：$e';
  }

  @override
  String get locationPermissionOffGroup =>
      '位置情報の許可がオフのため、グループにはあなたの位置が見えません。あなたからは見えます。';

  @override
  String locationUnavailable(Object e) {
    return '位置情報を取得できません：$e';
  }

  @override
  String get leaveGroupRide => 'グループライドを抜けますか？';

  @override
  String get othersStopSeeingPosition =>
      'ほかのメンバーには、あなたの位置が見えなくなります。あなたのライドの記録は続くので、終了するときは走行画面から操作してください。';

  @override
  String get stay => '残る';

  @override
  String get leave => '抜ける';

  @override
  String couldntLeave(Object e) {
    return '抜けられませんでした：$e';
  }

  @override
  String get microphoneAccessOffCan => 'マイクへのアクセスがオフです。グループの声は引き続き聞けます。';

  @override
  String couldntStartRecording(Object e) {
    return '録音を開始できませんでした：$e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'ボイスメッセージを送信できませんでした：$e';
  }

  @override
  String get groupRide => 'グループライド';

  @override
  String get thisGroupRideNo => 'このグループライドはもうありません。';

  @override
  String get recordingReleaseSend => '録音中。指を離すと送信します';

  @override
  String playing(Object note) {
    return '$noteを再生中…';
  }

  @override
  String get holdTalk => '長押しで話す';

  @override
  String get unmuteVoiceNotes => 'ボイスメッセージのミュートを解除';

  @override
  String get muteVoiceNotes => 'ボイスメッセージをミュート';

  @override
  String get nobodyThisRideYet => 'このライドにはまだ誰もいません。';

  @override
  String ridingJoined(Object joinedCount) {
    return '参加中：$joinedCount人';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return '招待済み：$pendingCount人が未参加';
  }

  @override
  String get hasntJoinedYet => 'まだ参加していません';

  @override
  String get groupRideNoPosition => '現在地はまだありません';

  @override
  String get groupRidePositionAgeUnknown => 'いつの位置か不明';

  @override
  String groupRideLastSeen(String ago) {
    return '$agoに確認';
  }

  @override
  String get groupRideShowEveryone => '全員を地図に表示';

  @override
  String you(Object userName) {
    return '$userName（あなた）';
  }

  @override
  String get waitingFirstPosition => '最初の位置情報を待っています…';

  @override
  String get deleteSharedRide => '共有したライドを削除しますか？';

  @override
  String get thisRemovesItFrom => '全員のフィードから削除されます。この端末のライド履歴には影響しません。';

  @override
  String get sharedRideDeleteFailed =>
      '共有したライドを削除できませんでした。通信状況を確認して、もう一度お試しください。';

  @override
  String get sharedPostNotRemoved =>
      'ライドは削除しましたが、共有した投稿を削除できませんでした。オンラインのときに「共有したライド」から削除してください。';

  @override
  String get delete => '削除';

  @override
  String get mySharedRides => '共有したライド';

  @override
  String get haventSharedAnyRides => '共有したライドはまだありません';

  @override
  String get pinToProfile => 'プロフィールに固定';

  @override
  String get unpinFromProfile => 'プロフィールの固定を解除';

  @override
  String get pinnedRidesHeading => '固定';

  @override
  String get longestRideStat => '最長ライド';

  @override
  String get dayStreakStat => '連続日数';

  @override
  String pinLimitReached(int count) {
    return '固定できるライドは$count件までです';
  }

  @override
  String couldntUpdatePins(String error) {
    return '固定を更新できませんでした：$error';
  }

  @override
  String get sharedRidesHeading => '共有したライド';

  @override
  String get noSharedRidesYet => '共有したライドはまだありません';

  @override
  String get notifications => '通知';

  @override
  String get noNotificationsYet => '通知はまだありません';

  @override
  String couldntJoinRide(Object e) {
    return 'ライドに参加できませんでした：$e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · タップで参加';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · タップで表示';
  }

  @override
  String get anyoneThrottleiq => 'ThrottleIQの全員';

  @override
  String get peopleWhoFollow => 'あとからフォローした人も含みます。フォローにあなたの承認は必要ありません。';

  @override
  String get routeEndsHiddenNote =>
      '地図では出発地と到着地の周辺を隠しますが、隠れる範囲はおおよそで、正確な境界ではありません。';

  @override
  String get ridersFollowEachOther => '相互フォローのライダー';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return '写真は$maxRidePhotos枚までです。追加するには1枚削除してください。';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return '写真は1ライドにつき$maxRidePhotos枚までのため、最初の$remaining枚を残しました。';
  }

  @override
  String get rideShared => 'ライドを共有しました';

  @override
  String get savedWellPostIt => '保存しました。オンラインに戻ったら投稿します';

  @override
  String failedShareRide(Object e) {
    return 'ライドを共有できませんでした：$e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'ライドやバイクの写真を$maxRidePhotos枚まで追加';
  }

  @override
  String get shareRide => 'ライドを共有';

  @override
  String get saySomethingAboutThis => 'このライドについてひとこと';

  @override
  String get sharePreviewLabel => '投稿のイメージ';

  @override
  String get photosOptional => '写真（任意）';

  @override
  String get whoCanSeeThis => '公開範囲';

  @override
  String get saveAsRoute => 'ルートとして保存';

  @override
  String get routeSavedMyRoutes => 'マイルートに保存しました！';

  @override
  String failedPostComment(Object e) {
    return 'コメントを投稿できませんでした：$e';
  }

  @override
  String voteFailed(Object e) {
    return '投票できませんでした：$e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'ルートを保存できませんでした：$e';
  }

  @override
  String get rideDetails => 'ライドの詳細';

  @override
  String get rideNotFoundRemoved => 'ライドが見つからないか、削除されています';

  @override
  String get reportRide => 'ライドを報告';

  @override
  String get noGpsTrackAvailable => 'このライドにはGPSの軌跡がありません';

  @override
  String get speedPerformanceDetails => '速度と走りの詳細';

  @override
  String get maxSpeed => '最高速度';

  @override
  String get duration => '時間';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: 'GPSポイント$polylineCount個',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'スタート： ';

  @override
  String get finishColon => 'ゴール： ';

  @override
  String get ridePhotos => 'ライドの写真';

  @override
  String get upvote => '高評価';

  @override
  String get downvote => '低評価';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: 'コメント$comments件',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'コメントはまだありません。最初のコメントをどうぞ！';

  @override
  String get addComment => 'コメントを追加...';

  @override
  String get send => '送信';

  @override
  String get searchRidersForums => 'ライダーやフォーラムを検索';

  @override
  String get messages => 'メッセージ';

  @override
  String get feed => 'フィード';

  @override
  String get forums => 'フォーラム';

  @override
  String get peopleTabLabel => 'ライダー';

  @override
  String get ridingNowSectionTitle => 'ただいま走行中';

  @override
  String get searchRidersHint => '名前か@ユーザー名でライダーを検索';

  @override
  String get notFollowingAnyoneYet => 'まだ誰もフォローしていません。上の検索でライダーを探しましょう。';

  @override
  String nothingFoundTryUsername(Object query) {
    return '「$query」は見つかりませんでした。\n名前、@ユーザー名、メールアドレス、フォーラム名で試してください。';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'ライダーを検索できませんでした：$error';
  }

  @override
  String get noRidersMatchThat => '該当するライダーはいません。';

  @override
  String couldntSearchForums(Object error) {
    return 'フォーラムを検索できませんでした：$error';
  }

  @override
  String get noForumsMatchThat => '該当するフォーラムはありません。';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: 'フォロワー$followerCount人',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '投稿$postCount件',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'フォロー中のライダーの投稿はまだありません';

  @override
  String get noRidesYet => 'ライドはまだありません';

  @override
  String get searchRidersAboveFollow => '上の検索でライダーを探してフォローすると、ここに表示されます。';

  @override
  String get shareRideFromIts => 'ライドのまとめ画面から共有して、最初の1件を投稿しましょう。';

  @override
  String get tryAgain => 'もう一度試す';

  @override
  String get youreAllCaughtUp => 'すべて見ました';

  @override
  String get details => '詳細';

  @override
  String get noCommentsYet => 'コメントはまだありません';

  @override
  String get following => 'フォロー中';

  @override
  String get follow => 'フォロー';

  @override
  String get rideWithFriends => '仲間と走る';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends人を選択';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'ライダーを$minGroupRideFriends～$maxGroupRideFriends人選んでください。あなたの記録はすぐに始まり、相手は通知から参加します。';
  }

  @override
  String get usernameEmail => '名前、@ユーザー名かメールアドレス';

  @override
  String get startGroupRide => 'グループライドを開始';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return '$selectedCount人とグループライドを開始';
  }

  @override
  String get searchByUsernameEmail => '名前、@ユーザー名かメールアドレスで検索';

  @override
  String get noRidersFound => 'ライダーが見つかりません';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterNameさんのグループライド';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'グループライドを開始できませんでした：$e';
  }

  @override
  String get signCreateForum => 'フォーラムを作るにはログインしてください。';

  @override
  String couldNotCreateForum(Object e) {
    return 'フォーラムを作成できませんでした：$e';
  }

  @override
  String get createForum => 'フォーラムを作成';

  @override
  String get eGSundayBreakfast => '例：日曜の朝活ツーリング';

  @override
  String get descriptionOptional => '説明（任意）';

  @override
  String get whatsThisForumAbout => 'どんなフォーラムですか？';

  @override
  String get youllBeAbleModerate => 'ここの投稿を管理したり、ほかのライダーを管理人に追加したりできます。';

  @override
  String get create => '作成';

  @override
  String failedPostReply(Object e) {
    return '返信を投稿できませんでした：$e';
  }

  @override
  String get post => '投稿';

  @override
  String get postNotFound => '投稿が見つかりません';

  @override
  String get noRepliesYetBe => '返信はまだありません。最初に力になりましょう。';

  @override
  String get writeReply => '返信を書く...';

  @override
  String get forum => 'フォーラム';

  @override
  String get unfollow => 'フォローを解除';

  @override
  String get manageMaintainers => '管理人を編集';

  @override
  String get newPost => '新しい投稿';

  @override
  String get noPostsYet => '投稿はまだありません';

  @override
  String get beFirstAskQuestion => '最初の質問や話題を投稿してみましょう。';

  @override
  String get title => 'タイトル';

  @override
  String get titleRequired => 'タイトルを入力してください';

  @override
  String get whatsGoing => 'どうしましたか？';

  @override
  String get saySomethingBeforePosting => '本文を入力してから投稿してください';

  @override
  String get couldntRecordVoteCheck => '投票を記録できませんでした。通信状況を確認して、もう一度お試しください。';

  @override
  String get deletePostQuestion => '投稿を削除しますか？';

  @override
  String get thisRemovesPostIts => 'この投稿と返信がフォーラムから削除されます。元に戻せません。';

  @override
  String couldNotDelete(Object e) {
    return '削除できませんでした：$e';
  }

  @override
  String get deletePost => '投稿を削除';

  @override
  String get reportPost => '投稿を報告';

  @override
  String fromUser(Object displayName) {
    return '投稿者：$displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return '管理人を更新できませんでした：$e';
  }

  @override
  String get maintainers => '管理人';

  @override
  String get maintainersCanDeletePosts => '管理人は、このフォーラムの投稿と返信を削除できます。';

  @override
  String get noMaintainersYet => '管理人はまだいません。';

  @override
  String get remove => '外す';

  @override
  String get addByRiderUid => 'ライダーのUIDで追加';

  @override
  String couldNotOpenForum(Object e) {
    return 'フォーラムを開けませんでした：$e';
  }

  @override
  String get yourBikes => 'あなたのバイク';

  @override
  String get addBikeGarageSee => 'ガレージにバイクを追加すると、そのフォーラムがここに表示されます。';

  @override
  String get riderForums => 'ライダーのフォーラム';

  @override
  String get noRiderMadeForums => 'ライダーが作ったフォーラムはまだありません。最初の1つを作りましょう。';

  @override
  String get findForum => 'フォーラムを探す';

  @override
  String get searchBrandEG => 'メーカーを検索（例：Yamaha）';

  @override
  String get searchForums => 'フォーラムを検索';

  @override
  String get brands => 'メーカー';

  @override
  String get topics => 'トピック';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '投稿$postCount件',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: 'フォロワー$followerCount人',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => '通知設定';

  @override
  String get newMessage => '新しいメッセージ';

  @override
  String get newMessageTitle => '新しいメッセージ';

  @override
  String get noMessagesYet => 'メッセージはまだありません';

  @override
  String get startConversation => '会話を始める';

  @override
  String get loading => '読み込み中...';

  @override
  String get sayHi => 'あいさつしてみましょう！';

  @override
  String get searchRiderByUsername => '名前、@ユーザー名かメールアドレスで検索...';

  @override
  String noRidersFoundFor(Object text) {
    return '「$text」に該当するライダーはいません';
  }

  @override
  String get retry => '再試行';

  @override
  String get chat => 'チャット';

  @override
  String get cantMessageThisRider => 'このライダーにはメッセージを送れません';

  @override
  String get deletedRider => '退会したライダー';

  @override
  String get chatPeerDeleted => 'このライダーはアカウントを削除しました';

  @override
  String get messageDeleted => '削除されたメッセージ';

  @override
  String get messageHint => 'メッセージ...';

  @override
  String get spamMisleading => 'スパム・誤解を招く内容';

  @override
  String get harassmentBullying => '嫌がらせ・いじめ';

  @override
  String get hateSpeech => 'ヘイトスピーチ';

  @override
  String get inappropriateContent => '不適切な内容';

  @override
  String get reportSubmittedSuccessfullyWe => '報告を受け付けました。まもなく確認します。';

  @override
  String failedSubmitReport(Object e) {
    return '報告を送信できませんでした：$e';
  }

  @override
  String get report => '報告';

  @override
  String get whyReportingThis => '報告する理由を選んでください';

  @override
  String get reportReviewPromise =>
      'すべての報告を24時間以内に担当者が読みます。報告した相手にあなたの名前は表示されません。';

  @override
  String get communityRules => 'コミュニティルール';

  @override
  String get additionalDetailsOptional => '詳しい内容（任意）';

  @override
  String get submitReport => '報告を送信';

  @override
  String get audiencePublic => '全体に公開';

  @override
  String get audienceFollowers => 'フォロワー';

  @override
  String get audienceMutual => '相互フォロー';

  @override
  String get selfHarm => '自傷行為';

  @override
  String get otherReason => 'その他';

  @override
  String followMyRideLive(String url) {
    return '私のライドをライブで見られます：$url';
  }

  @override
  String get logServiceTitle => '整備を記録';

  @override
  String get serviceType => '整備の種類';

  @override
  String get whatDidService => '何を整備しましたか？ *';

  @override
  String get eGRadiatorFlush => '例：ラジエーター洗浄';

  @override
  String get nameService => '整備の名前を入力してください';

  @override
  String get odometerKm => 'オドメーター（km） *';

  @override
  String get requiredField => '必須';

  @override
  String get invalidNumber => '数値が正しくありません';

  @override
  String get odometerSyncFailed => 'オドメーターを合わせられませんでした。もう一度お試しください。';

  @override
  String get visitSaveFailed => '整備記録を保存できませんでした。もう一度お試しください。';

  @override
  String get costOptional => '費用（任意）';

  @override
  String get notesOptional => 'メモ（任意）';

  @override
  String configuredSpec(Object specNote) {
    return '設定済みの仕様：$specNote';
  }

  @override
  String get eGOctane95 => '例：オクタン95、12L給油、近所のスタンド...';

  @override
  String get eGUsedMotul => '例：Motul 10W40を使用...';

  @override
  String insertSpec(Object specNote) {
    return '仕様を挿入：$specNote';
  }

  @override
  String get saveServiceLog => '整備記録を保存';

  @override
  String get yourMotorcycle => 'あなたのバイク';

  @override
  String get setupMaintenance => 'メンテナンスの設定';

  @override
  String get editTrackedChecks => '管理する点検項目を編集';

  @override
  String get skip => 'スキップ';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '$bikeNameで管理したい項目は？';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'ThrottleIQで管理したい項目を選んでください。オドメーターをもとに消耗を計算し、整備の時期が来る前にお知らせします。';

  @override
  String get recommended => 'おすすめ';

  @override
  String get selectAll => 'すべて選択';

  @override
  String get clear => 'クリア';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount項目を管理';
  }

  @override
  String get savePreferences => '設定を保存';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$categoryItemsCount項目中$activeInCategory項目がオン';
  }

  @override
  String get noActiveBike => '使用中のバイクなし';

  @override
  String get addMotorcycleGarageTrack => 'ガレージにバイクを追加すると、メンテナンスを管理できます。';

  @override
  String get syncOdo => 'オド合わせ';

  @override
  String get customize => 'カスタマイズ';

  @override
  String get log => '記録';

  @override
  String get resetServiceLog => '整備時期をリセット';

  @override
  String get trackedChecks => '管理中の点検項目';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount項目を管理中';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'すべて（$remindersCount）';
  }

  @override
  String filterAttention(Object attentionCount) {
    return '要対応（$attentionCount）';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK（$okCount）';
  }

  @override
  String get noChecksTrackedYet => '管理中の点検項目はまだありません。上の「カスタマイズ」をタップして選んでください。';

  @override
  String get noChecksMatchingThis => 'この条件に合う点検項目はありません。';

  @override
  String get serviceHistory => '整備履歴';

  @override
  String total(Object totalCost) {
    return '合計：$totalCost';
  }

  @override
  String get noServiceRecordsLogged => '整備記録はまだありません。';

  @override
  String get whenServiceBikeLog => 'バイクを整備したらここに記録すると、次の時期が計算し直されます。';

  @override
  String get switchBike => 'バイクを切り替え';

  @override
  String get switchAction => '切り替え';

  @override
  String get immediateMaintenanceAttentionRecommended => 'すぐに整備することをおすすめします';

  @override
  String get upcomingScheduledMaintenance => '整備の時期が近づいています';

  @override
  String get allSystemsNominal => 'すべて良好';

  @override
  String allTrackedComponentsGood(Object total) {
    return '管理中の$total項目はすべて良好です';
  }

  @override
  String get dueSoonTitle => 'もうすぐ';

  @override
  String get whatWouldLikeMaintain => 'どの項目を管理しますか？';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return '全部を管理する必要はありません。$displayNameで気になる項目を選ぶか、タップして交換・点検間隔や仕様（オイルの銘柄、タイヤの製造年週・サイズ）を編集してください：';
  }

  @override
  String get essentials4 => '基本（4項目）';

  @override
  String get all8Items => '8項目すべて';

  @override
  String get savingPreferences => '設定を保存中...';

  @override
  String startTrackingItems(Object enabledCount) {
    return '管理を始める（$enabledCount項目）';
  }

  @override
  String get seeAll20Checks => '20以上の点検項目と詳細設定を見る';

  @override
  String get dueSoon => 'もうすぐ';

  @override
  String intervalEvery(Object imperial) {
    return '$imperialごと';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return '前回：$lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => '前回の整備記録なし';

  @override
  String get edit => '編集';

  @override
  String get deleteLog => '記録を削除';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return '「$displayLabel」の記録を削除しますか？';
  }

  @override
  String get trackDashboard => 'ダッシュボードで管理';

  @override
  String get calculateWearMonitorInterval => '消耗を計算し、時期を管理します';

  @override
  String get serviceInterval => '整備間隔';

  @override
  String intervalDistanceKm(String unit) {
    return '間隔の距離（$unit）';
  }

  @override
  String get enterPositiveNumber => '0より大きい数値を入力してください';

  @override
  String get specificationsExtraInfo => '仕様・補足情報';

  @override
  String get optionalText => '任意入力';

  @override
  String get specsOilGradeTyre => '仕様（オイル粘度、タイヤのサイズ・製造年週...）';

  @override
  String get visibleMaintenanceCardQuick => 'メンテナンスカードに表示され、すぐ確認できます。';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'オドメーターを$newKm $unitに合わせました！';
  }

  @override
  String get syncOdometer => 'オドメーターを合わせる';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQを$displayNameの実際の値に合わせます';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'スマホで記録せずに走りましたか？バイクのメーターを撮影するか、下に今の数値を入力してください。';

  @override
  String get scanningInstrumentCluster => 'メーターを読み取り中...';

  @override
  String get takePhoto => '写真を撮る';

  @override
  String get fromPhotos => '写真から選ぶ';

  @override
  String get currentAppOdometer => 'アプリ上のオドメーター：';

  @override
  String get physicalInstrumentClusterReading => '実際のメーターの数値 *';

  @override
  String get enterValidPositiveNumber => '0より大きい正しい数値を入力してください';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit（記録していない走行分を反映）';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit減（基準値を補正）';
  }

  @override
  String get confirmSyncOdometer => '確認してオドメーターを合わせる';

  @override
  String get resetSelectedItems => '選んだ項目をリセットしますか？';

  @override
  String thisLogsAsServiced(Object label) {
    return '「$label」を、現在のオドメーターで今日整備したものとして記録し、次の時期をリセットします。過去の履歴は残ります。';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount項目を、現在のオドメーターで今日整備したものとして記録し、次の時期をリセットします。過去の履歴は残ります。';
  }

  @override
  String get reset => 'リセット';

  @override
  String get n1ItemResetServiced => '1項目を今日整備済みにしました。';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count項目を今日整備済みにしました。';
  }

  @override
  String get resetServiceLogTitle => '整備時期をリセット';

  @override
  String tickWhatJustServiced(Object displayName) {
    return '$displayNameで今整備した項目にチェックを入れてください';
  }

  @override
  String get selectedItemsLoggedAs =>
      '選んだ項目を、現在のオドメーターで今日整備したものとして記録し、次の時期をリセットします。何も削除されません。';

  @override
  String get noTrackedChecksYet => '管理中の点検項目はまだありません。先に「カスタマイズ」で設定してください。';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$remindersCount項目中$selectedCount項目を選択';
  }

  @override
  String get selectItemsReset => 'リセットする項目を選択';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return '前回から$kmSinceService $unit';
  }

  @override
  String get cropBikePhoto => 'バイクの写真を切り抜く';

  @override
  String get bikeAdded => 'バイクを追加しました。';

  @override
  String get setServiceIntervals => '整備間隔を設定';

  @override
  String get editBike => 'バイクを編集';

  @override
  String get addPhoto => '写真を追加';

  @override
  String get crop => '切り抜き';

  @override
  String get replace => '変更';

  @override
  String odometerReadingKm(String unit) {
    return 'オドメーターの数値（$unit）';
  }

  @override
  String get bikeColor => 'バイクの色';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get bikeNotFound => 'バイクが見つかりません';

  @override
  String archived(Object displayName) {
    return '$displayName（アーカイブ済み）';
  }

  @override
  String get discussThisBike => 'このバイクについて話す';

  @override
  String get unarchiveBike => 'バイクのアーカイブを解除';

  @override
  String get archiveDeleteBike => 'バイクをアーカイブ・削除';

  @override
  String get totalDistance => '総走行距離';

  @override
  String get totalRides => 'ライド回数';

  @override
  String get odometer => 'オドメーター';

  @override
  String get engine => 'エンジン';

  @override
  String get rideHistory => 'ライド履歴';

  @override
  String get importGpxAction => 'GPXを取り込む';

  @override
  String gpxImportedMessage(String distance) {
    return 'ライドを取り込みました：$distance。このバイクの走行距離に加算されます。';
  }

  @override
  String get gpxImportTooLarge => 'ファイルが大きすぎて取り込めません（上限は10 MBまたは100,000ポイント）。';

  @override
  String get gpxImportNotGpx => 'GPXファイルではありません。';

  @override
  String get gpxImportNoTrack => 'このGPXファイルには、取り込める時刻付きの軌跡がありません。';

  @override
  String get gpxImportOverlapsRide => 'この時間帯のライドがすでにあるため、取り込みませんでした。';

  @override
  String get noRidesYetThis => 'このバイクのライドはまだありません';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayNameを外しますか？';
  }

  @override
  String get archivingHidesThisBike =>
      'アーカイブすると、ガレージとバイクの選択画面に表示されなくなります。90日後に、このバイクとすべてのライド、記録が完全に削除されます。それまではアーカイブを解除できます。';

  @override
  String get deleteBikeAllIts => 'バイクとすべてのライドを削除';

  @override
  String get archiveBikeKeepRides => 'バイクをアーカイブ（ライドは残す）';

  @override
  String couldNotArchiveThis(Object e) {
    return 'バイクをアーカイブできませんでした：$e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'バイクを削除できませんでした：$e';
  }

  @override
  String get bikeBackGarage => 'バイクがガレージに戻りました';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'バイクのアーカイブを解除できませんでした：$e';
  }

  @override
  String get deleteBikeQuestion => 'バイクとすべてのライドを削除しますか？';

  @override
  String get usingDefaultServiceIntervals => '標準の整備間隔を使用中';

  @override
  String get serviceMaintenance => '整備・メンテナンス';

  @override
  String nextSummary(Object summary) {
    return '次回：$summary';
  }

  @override
  String get intervals => '間隔';

  @override
  String get viewAll => 'すべて見る';

  @override
  String get yourBikesTitle => 'あなたのバイク';

  @override
  String get viewProfile => 'プロフィールを見る';

  @override
  String get myPlaces => 'マイスポット';

  @override
  String get noBikesYet => 'バイクはまだありません';

  @override
  String get addFirstBikeGet => 'まずは最初のバイクを追加しましょう';

  @override
  String get setActive => '使用中にする';

  @override
  String get totalLower => '合計';

  @override
  String get ridesLower => 'ライド';

  @override
  String get lastRide => '前回のライド';

  @override
  String archivedBikes(Object bikesCount) {
    return 'アーカイブしたバイク（$bikesCount）';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return 'ライド$rideCount回 · $totalDistanceM';
  }

  @override
  String get unarchive => 'アーカイブを解除';

  @override
  String hibernatedBikes(Object bikesCount) {
    return '休止中のバイク（$bikesCount）';
  }

  @override
  String get hibernatedRemindersPaused => 'リマインダー停止中';

  @override
  String get hibernatedRemindersPausedLong =>
      '休止中：整備リマインダーは止まっています。再開すると整備の時期を確認できます。日数で管理する項目は、止まったところから続きます。';

  @override
  String get wakeBike => '再開する';

  @override
  String get hibernateBike => '休止する';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName（休止中）';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeNameを休止しますか？';
  }

  @override
  String get hibernateBikeBody =>
      'レストア中など、しばらく乗らないバイク向けです。何も削除されず、ライド、ストーリー、記録、写真はそのまま残ります。ガレージの一覧とバイクの選択画面から外れ、整備リマインダーはすべて止まります。ガレージの一番下の「休止中のバイク」から、いつでも再開できます。日数で管理する項目は、止まったところから続きます。';

  @override
  String get bikeHibernatedSnack => 'バイクを休止しました。リマインダーは停止中です。';

  @override
  String get myFollowers => 'フォロワー';

  @override
  String get onlyMe => '自分のみ';

  @override
  String get blockedUsers => 'ブロックしたユーザー';

  @override
  String get noBlockedUsers => 'ブロックしたユーザーはいません';

  @override
  String get errorLoadingUser => 'ユーザーを読み込めませんでした';

  @override
  String get unknownUser => '不明なユーザー';

  @override
  String get unblock => 'ブロックを解除';

  @override
  String couldNotSaveProfile(Object e) {
    return 'プロフィールを保存できませんでした：$e';
  }

  @override
  String get editProfile => 'プロフィールを編集';

  @override
  String get displayName => '表示名';

  @override
  String get nickname => 'ニックネーム';

  @override
  String get shownCardsFeed => 'カードとフィードに表示されます';

  @override
  String get usernameField => 'ユーザー名';

  @override
  String get n320LettersNumbers => '英字・数字・アンダースコアで3～20文字';

  @override
  String get bio => '自己紹介';

  @override
  String get whoCanSeeProfile => 'プロフィールの公開範囲';

  @override
  String get everyone => '全員';

  @override
  String get mutuals => '相互フォロー';

  @override
  String get whoCanSeeBikes => 'バイクの公開範囲';

  @override
  String get garageProfileSeparateFrom =>
      'プロフィールに載るガレージの公開範囲です。プロフィール自体の公開範囲とは別に設定できます。';

  @override
  String get tellRidersAboutYourself => 'ライダーに自己紹介しましょう';

  @override
  String get goodBioGetsMore => 'いい自己紹介があると、フォロワーが増えます。';

  @override
  String get eGFzS => '例：「FZ-S乗り。週末はツーリング。コーヒーとワインディングが好き。」';

  @override
  String get saveBio => '自己紹介を保存';

  @override
  String get privacySafety => 'プライバシーと安全';

  @override
  String get manageAccountsHaveBlocked => 'ブロックしたアカウントを管理';

  @override
  String get seeDemoFeatureTour => 'デモと機能ツアーを見る';

  @override
  String get replayInteractiveFeatureGuides => '操作ガイドと安全の説明をもう一度見る';

  @override
  String get sendBugReport => '不具合を報告';

  @override
  String get somethingBrokenLetTeam => 'おかしなところがあれば、チームに知らせてください';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountQuestion => 'アカウントを削除しますか？';

  @override
  String get thisActionIrreversibleAll =>
      'この操作は取り消せません。ログイン情報と、このスマホに保存されているデータはすべて今すぐ削除されます。クラウド上のデータ（プロフィール、ライドとGPS軌跡、バイク、緊急連絡先、投稿、メッセージ）は、依頼を受けてから30日以内に手作業で削除します。依頼するには、登録したメールアドレスからhello@blankframe.techへメールを送ってください。';

  @override
  String get deletePermanently => '完全に削除';

  @override
  String get deletingAccount => 'アカウントを削除中...';

  @override
  String errorDeletingAccount(Object e) {
    return 'アカウントの削除中にエラーが発生しました：$e';
  }

  @override
  String get syncIssues => '同期の問題';

  @override
  String get n1UpdateCouldntBe => '1件の更新を送信できませんでした';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count件の更新を送信できませんでした';
  }

  @override
  String get rideShare => 'ライドの共有';

  @override
  String get endingLiveShare => 'ライブ共有の終了';

  @override
  String get maintenanceLog => '整備記録';

  @override
  String get cloudUpdate => 'クラウドの更新';

  @override
  String get everythingSynced => 'すべて同期済みです';

  @override
  String get synced => '同期しました';

  @override
  String get couldntSyncYetWell => 'まだ同期できていません。バックグラウンドで引き続き試します。';

  @override
  String get discardThisUpdate => 'この更新を破棄しますか？';

  @override
  String get itWontBeSent => 'この更新は送信されません。取り消せません。';

  @override
  String get signViewProfile => 'プロフィールを見るにはログインしてください';

  @override
  String get userBlocked => 'ユーザーをブロックしました';

  @override
  String get reportUser => 'ユーザーを報告';

  @override
  String get blockUser => 'ユーザーをブロック';

  @override
  String couldntBlockRider(String error) {
    return 'このライダーをブロックできませんでした：$error';
  }

  @override
  String get publicLiveLinkTitle => 'パスワード付きリンク（/r/@handle）';

  @override
  String get publicLiveLinkDesc =>
      'すべてのライドを/r/@usernameに共有し、最後のライドが終わった場所も残します（スマホを落としたときに便利）。開けるのはパスワードを知っている人だけです。初期設定はオフです。ライド中の「共有」ボタンでは、これまでどおりそのライドだけのリンクを作れます。';

  @override
  String get publicLiveLinkPasswordTitle => 'リンクのパスワード';

  @override
  String get publicLiveLinkPasswordBody =>
      'リンクを開く人は、このパスワードの入力が必要です。12文字以上にして、信頼できる人にだけ教えてください。新しいパスワードを設定すると、古いものは使えなくなります。ライブ表示は次のライドから始まります。';

  @override
  String get publicLiveLinkPasswordTooShort => '12文字以上にしてください。';

  @override
  String get publicLiveLinkChangePassword => 'パスワードを変更';

  @override
  String get publicLiveLinkSave => '保存';

  @override
  String get audienceAnyFollower => 'あなたをフォローしている全員';

  @override
  String get tapEditFinishSetting => '「編集」をタップしてプロフィールを完成させましょう';

  @override
  String get riderNotFound => 'ライダーが見つかりません';

  @override
  String ridingWithUsSince(Object createdAt) {
    return '$createdAtから利用中';
  }

  @override
  String get followersLabel => 'フォロワー';

  @override
  String get followingLabel => 'フォロー中';

  @override
  String get message => 'メッセージ';

  @override
  String get totalDistanceLower => '総走行距離';

  @override
  String get ridesLogged => 'ライド回数';

  @override
  String get badges => 'バッジ';

  @override
  String get noBadgesEarnedYet => '獲得したバッジはまだありません';

  @override
  String get myGarageLower => 'マイガレージ';

  @override
  String get garage => 'ガレージ';

  @override
  String get whoCanSeeBikesChangeUnderEdit => 'バイクの公開範囲（「編集」で変更できます）';

  @override
  String get thisProfilePrivate => 'このプロフィールは非公開です';

  @override
  String get youreOffline => 'オフラインです';

  @override
  String get couldntLoadProfile => 'プロフィールを読み込めませんでした';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目をリセット',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides回のライド',
    );
    return '$_temp0とそのルート、このバイクの整備記録を、このスマホとクラウドから完全に削除します。確認のため「$expected」と入力してください。';
  }

  @override
  String get svcTypeOilChange => 'オイル交換';

  @override
  String get svcTypeAirFilter => 'エアフィルター';

  @override
  String get svcTypeChain => 'チェーン注油';

  @override
  String get svcTypeTire => 'タイヤ点検';

  @override
  String get svcTypeRadiatorCoolant => 'ラジエーター・冷却水';

  @override
  String get svcTypeFrontDiscPads => 'フロントブレーキパッド';

  @override
  String get svcTypeRearDrumPads => 'リアブレーキシュー';

  @override
  String get svcTypeBrakeFluid => 'ブレーキフルード';

  @override
  String get svcTypeSparkPlug => 'スパークプラグ';

  @override
  String get svcTypeBattery => 'バッテリー';

  @override
  String get svcTypeValveClearance => 'バルブクリアランス';

  @override
  String get svcTypeClutchCable => 'クラッチワイヤー';

  @override
  String get svcTypeSuspension => 'サスペンション';

  @override
  String get svcTypeOilFilter => 'オイルフィルター';

  @override
  String get svcTypeChainTension => 'チェーンの張り';

  @override
  String get svcTypeBrakeRotors => 'ブレーキディスク';

  @override
  String get svcTypeForkSeals => 'フォークオイル・シール';

  @override
  String get svcTypeWheelBearings => 'ホイールベアリング';

  @override
  String get svcTypeDriveBelt => 'ドライブベルト';

  @override
  String get svcTypeThrottleCables => 'スロットル・ワイヤー';

  @override
  String get svcTypeFuel => 'ガソリン';

  @override
  String get svcTypeCustom => 'カスタム';

  @override
  String get svcDescOilChange => 'エンジンオイルを抜いて新しいオイルに交換。';

  @override
  String get svcDescOilFilter => '汚れがたまる前にオイルフィルターを交換。';

  @override
  String get svcDescAirFilter => '吸気がスムーズになるよう、フィルターを清掃または交換。';

  @override
  String get svcDescChain => 'チェーンの汚れを落として、チェーンルブを注油。';

  @override
  String get svcDescChainTension => 'チェーンのたるみを確認し、リアアクスルの位置を合わせる。';

  @override
  String get svcDescTire => '空気圧、溝の減り、ひび割れを点検。';

  @override
  String get svcDescRadiatorCoolant => 'ラジエーターを洗浄し、冷却水を入れ替え。';

  @override
  String get svcDescFrontDiscPads => 'フロントブレーキパッドの残量を確認。';

  @override
  String get svcDescRearDrumPads => 'リアのブレーキパッドまたはドラムのシューを点検。';

  @override
  String get svcDescBrakeFluid => 'DOT規格のブレーキフルードを補充し、エア抜き。';

  @override
  String get svcDescSparkPlug => '電極のギャップを点検、またはプラグを交換。';

  @override
  String get svcDescBattery => '端子の電圧、接続、充電状態を点検。';

  @override
  String get svcDescValveClearance => '吸気・排気のバルブクリアランスを測定して調整。';

  @override
  String get svcDescClutchCable => 'レバーの遊びを確認し、クラッチワイヤーに注油。';

  @override
  String get svcDescThrottleCables => 'スロットルの遊びと戻りを点検し、ワイヤーに注油。';

  @override
  String get svcDescSuspension => 'リアショックの減衰とリンクのブッシュを点検。';

  @override
  String get svcDescForkSeals => 'フォークシールのオイルにじみを点検し、フォークオイルを交換。';

  @override
  String get svcDescBrakeRotors => 'ディスクの厚みを測り、歪みを確認。';

  @override
  String get svcDescWheelBearings => '前後ホイールベアリングのガタやゴリつきを点検。';

  @override
  String get svcDescDriveBelt => 'ベルトのたわみ、歯の状態、張りを確認。';

  @override
  String get svcDescFuel => '給油、航続距離、ガソリンの種類を記録。';

  @override
  String get svcDescCustom => '自分で決めた点検項目。';

  @override
  String get maintCatEngine => 'エンジン・油脂類';

  @override
  String get maintCatDrivetrain => '駆動系・操作系';

  @override
  String get maintCatBraking => 'ブレーキ';

  @override
  String get maintCatChassisElectrical => '車体・電装';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km超過';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · あと$km km';
  }

  @override
  String get noReviewsYet => 'クチコミはまだありません';

  @override
  String get pickLocationMapFirst => '先に地図で場所を選んでください。';

  @override
  String get takeAPhoto => '写真を撮る';

  @override
  String get chooseFromGallery => 'ギャラリーから選ぶ';

  @override
  String get couldNotOpenCamera => 'カメラまたはギャラリーを開けませんでした。';

  @override
  String get couldntLookThatSpot => '場所の情報を取得できませんでした。ご自分の言葉で書いてください。';

  @override
  String get photoDidntUploadSaving => '写真をアップロードできなかったため、写真なしでスポットを保存します。';

  @override
  String couldNotAddPlace(Object e) {
    return 'スポットを追加できませんでした：$e';
  }

  @override
  String get addPhotoOptional => '写真を追加（任意）';

  @override
  String get shopfrontPictureMakesThis => '店先の写真があると見つけやすくなります';

  @override
  String get couldntLoadThatPhoto => '写真を読み込めませんでした';

  @override
  String get replacePhoto => '写真を変更';

  @override
  String get removePhoto => '写真を削除';

  @override
  String get addPlace => 'スポットを追加';

  @override
  String get location => '場所';

  @override
  String get category => 'カテゴリー';

  @override
  String get nameStar => '名前 *';

  @override
  String get eGRahmanMotors => '例：Rahman Motors';

  @override
  String get addressOptional => '住所（任意）';

  @override
  String get eGBesideOmuk => '例：Mirpur 10、Omuk Schoolの隣';

  @override
  String get writeItWayYoud =>
      '友だちに教えるように、正式な住所より目印で書いてください。「Omuk Schoolの隣」や「Mirpur 10のロータリーを過ぎてすぐ」のほうが、ずっと役に立ちます。';

  @override
  String get lookingUp => '検索中…';

  @override
  String get usePinsArea => 'ピンの場所を使う';

  @override
  String get phoneOptional => '電話番号（任意）';

  @override
  String get hoursOptional => '営業時間（任意）';

  @override
  String get eG9am9pm => '例：9:00～21:00、24時間営業';

  @override
  String get haventAddedAnyPlaces => '追加したスポットはまだありません';

  @override
  String verified(Object displayName) {
    return '$displayName · 確認済み';
  }

  @override
  String get youveAlreadyReviewedThis => 'このスポットにはすでにクチコミを投稿しています。';

  @override
  String couldNotSubmitReview(Object e) {
    return 'クチコミを投稿できませんでした：$e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return '写真をアップロードできませんでした（$e）。クチコミの内容は残っています。「クチコミを投稿」をタップして、もう一度お試しください。';
  }

  @override
  String get place => 'スポット';

  @override
  String get placeNotFound => 'スポットが見つかりません';

  @override
  String get addReview => 'クチコミを書く';

  @override
  String get rateThisPlace => 'このスポットを評価';

  @override
  String get shareExperience => '行ってみた感想をどうぞ...';

  @override
  String get submitReview => 'クチコミを投稿';

  @override
  String get reviews => 'クチコミ';

  @override
  String get noReviewsYetBe => 'クチコミはまだありません。最初の1件をどうぞ！';

  @override
  String get officialPoint => '公式スポット';

  @override
  String get n00Reviews => '★ 0（クチコミ0件）';

  @override
  String get couldntOpenMapsApp => '経路案内用の地図アプリを開けませんでした';

  @override
  String get couldntOpenDialler => '電話アプリを開けませんでした';

  @override
  String get call => '電話';

  @override
  String get youLabel => 'あなた';

  @override
  String get recordThisRideThrottleiq => 'このライドをThrottleIQで記録しますか？';

  @override
  String get mapsAppGivesDirections =>
      '道案内は地図アプリが行います。同時に、ThrottleIQがバックグラウンドで走行を記録できます。';

  @override
  String get recordGo => '記録して出発';

  @override
  String get justDirections => '経路案内だけ';

  @override
  String get dontAskAgain => '今後は確認しない';

  @override
  String get noNewPlacesFound => '近くに新しいスポットはありませんでした';

  @override
  String couldNotImportNearby(Object e) {
    return '近くのスポットを取り込めませんでした：$e';
  }

  @override
  String get importNearbyPlacesFrom => 'OpenStreetMapから近くのスポットを取り込む';

  @override
  String get allFilter => 'すべて';

  @override
  String get browseRoutes => 'ルートを見る →';

  @override
  String get openSettings => '設定を開く';

  @override
  String get placesCommunityNote =>
      'このマップは、あなたのようなライダーが作っています。近くのライダーがスポットを追加するほど便利になります。いいバイクショップを知っていたら、追加してください。';

  @override
  String get inviteFriendsNote => '仲間と走ればもっと楽しい。いつも一緒に走る人を招待しましょう。';

  @override
  String inviteFriendsMessage(String url) {
    return 'ThrottleIQでライドを記録しています。インストールして一緒に走りましょう：$url';
  }

  @override
  String get noPlacesNearbyYet => '近くのスポットはまだありません';

  @override
  String get addGarageFuelPump =>
      'バイクショップ、ガソリンスタンド、パーツ店、ライダーズカフェを追加して、ほかのライダーに教えましょう。';

  @override
  String get addPlaceLower => 'スポットを追加';

  @override
  String get placesHubTabPlaces => 'スポット';

  @override
  String get placesHubTabRoutes => 'ルート';

  @override
  String get placesHubTabSaved => '保存済み';

  @override
  String get placesSearchHint => 'スタンド、ショップ、カフェを検索…';

  @override
  String get placesClearSearch => '検索をクリア';

  @override
  String get placesFiltersTooltip => '絞り込み';

  @override
  String get placesMapView => '地図';

  @override
  String get placesFullMap => '地図を全画面表示';

  @override
  String get placesExitFullMap => '全画面を終了';

  @override
  String get placesListView => 'リスト';

  @override
  String get placesLocateMe => '現在地を中央に';

  @override
  String get placesRadiusLabel => '検索範囲';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => '並べ替え';

  @override
  String get placesSortDistance => '近い順';

  @override
  String get placesSortRating => '評価の高い順';

  @override
  String get placesVerifiedOnly => '確認済みのスポットのみ';

  @override
  String get placesVerifiedOnlyHint => 'ThrottleIQチームが確認したスポット';

  @override
  String get placesFeaturesLabel => '特徴';

  @override
  String get placesFiltersReset => 'リセット';

  @override
  String get placesNoMatches => '該当するスポットはありません';

  @override
  String get placesNoMatchesHint => '範囲を広げる、カテゴリーを変える、絞り込みを減らすなどしてみてください。';

  @override
  String get placesClearFilters => '絞り込みをクリア';

  @override
  String placesWidenRadius(String km) {
    return '$km kmで検索';
  }

  @override
  String get placesSearchWider => '広い範囲で検索';

  @override
  String placesSearchingWider(String km) {
    return '範囲を広げて検索中：$km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return '$km km以内には見つかりません。';
  }

  @override
  String get placesWideSearchCapped =>
      '広い範囲の検索が上限に達しました。今は近くのスポットだけを表示しています。時間をおいてお試しください。';

  @override
  String get placesWideSearchCoolDown => '数秒おいてから、もう一度広い範囲で検索してください。';

  @override
  String get placesWideSearchPaused =>
      'ThrottleIQが1日のサーバー上限を超えているため、広い範囲の検索は停止中です。';

  @override
  String get placesWideSearchFailed => '広い範囲で検索できませんでした。通信状況を確認して、もう一度お試しください。';

  @override
  String get placeTagOpen24h => '24時間営業';

  @override
  String get placeTagOctane95 => 'オクタン95';

  @override
  String get placeTagDigitalPayment => 'キャッシュレス対応';

  @override
  String get placeTagEfiDiagnostics => 'FI診断';

  @override
  String get placeTagPunctureRepair => 'パンク修理';

  @override
  String get placeTagPaddockStand => 'メンテナンススタンド';

  @override
  String get placeTagGenuineParts => '純正パーツ';

  @override
  String get placeTagBikeParking => 'バイク駐車場';

  @override
  String get placeTagRestrooms => 'トイレ';

  @override
  String placeApproxMinutes(int minutes) {
    return '約$minutes分';
  }

  @override
  String get placeVerifiedBadge => '確認済み';

  @override
  String get placeRiderApproved => 'ライダー推薦';

  @override
  String get placeRiderApprovedHint => 'ThrottleIQのライダー5人以上から★4.5以上の評価';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating（Google $count件）';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ライダー$count人',
    );
    return '★ $rating（$_temp0）';
  }

  @override
  String get placeSave => '保存';

  @override
  String get placeSavedLabel => '保存済み';

  @override
  String get placeSavedSnack => '保存しました。「保存済み」タブからオフラインでも見られます';

  @override
  String get placeUnsavedSnack => '保存済みスポットから外しました';

  @override
  String get placeSaveFailed => '保存済みスポットを更新できませんでした';

  @override
  String radarWithin(String km) {
    return '$km km以内';
  }

  @override
  String get placesScanOsmTitle => 'このあたりのスポットはまだありません';

  @override
  String get placesScanOsmBody =>
      '無料のコミュニティ地図OpenStreetMapから、このエリアのガソリンスタンド、バイクショップ、パーツ店を取り込めます。タップしたときだけ実行し、同じスポットを二重に追加することはありません。';

  @override
  String get placesScanOsm => 'OpenStreetMapを検索';

  @override
  String get placesScanning => '検索中…';

  @override
  String get placesOsmDialogTitle => 'OpenStreetMapから取り込みますか？';

  @override
  String placesOsmDialogBody(String km) {
    return '$km km以内のガソリンスタンド、バイクショップ、パーツ店のうち、OpenStreetMapにあってThrottleIQにまだないものを追加します。すでにあるスポットは重複しません。';
  }

  @override
  String get placesOsmImportAction => '取り込む';

  @override
  String get placesMoreActions => 'その他';

  @override
  String get placesAddedByMe => '自分が追加したスポット';

  @override
  String get placesLocationDeniedTitle => '現在地を取得できません';

  @override
  String get placesAllowLocation => '位置情報を許可';

  @override
  String get placesGpsOffTitle => 'GPSがオフです';

  @override
  String get placesOfflineTitle => 'オフラインです';

  @override
  String get placesOfflineBody => '近くのスポットの表示には通信が必要です。保存済みスポットはオフラインでも見られます。';

  @override
  String get placesOpenSaved => '保存済みスポットを開く';

  @override
  String get savedPlacesEmptyTitle => '保存済みスポットはまだありません';

  @override
  String get savedPlacesEmptyBody => 'スポットのブックマークをタップすると、ここに保存されます。圏外でも見られます。';

  @override
  String get savedPlacesContributedBody => 'ほかのライダーのために追加したスポットを確認・管理できます。';

  @override
  String get addPlaceFeaturesLabel => '特徴（任意）';

  @override
  String get addPlaceFeaturesHint => '次に来るライダーが知ってうれしいことは？';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return '公開設定を変更できませんでした：$e';
  }

  @override
  String get deleteRouteQuestion => 'ルートを削除しますか？';

  @override
  String get thisRemovesSavedRoute => '保存したルートを削除します。元のライドはそのまま残ります。';

  @override
  String get deleteRouteTitle => 'ルートを削除';

  @override
  String get routeNotFound => 'ルートが見つかりません';

  @override
  String get turns => '曲がり角';

  @override
  String get ridden => '走行回数';

  @override
  String get privateLabel => '非公開';

  @override
  String get anyRiderCanFind => 'すべてのライダーがこのルートを見つけて走れます';

  @override
  String get onlyCanSeeThis => 'このルートはあなただけに見えます';

  @override
  String get startNavigation => 'ナビを開始';

  @override
  String get turnByTurn => '曲がり角ごとの案内';

  @override
  String get derivedFromRecordedTrack => '記録した軌跡から作成しています。距離はルートに沿ったものです。';

  @override
  String get sharedByAnotherRider => 'ほかのライダーが共有';

  @override
  String sharedBy(Object value) {
    return '$valueさんが共有';
  }

  @override
  String get canRideItBut => '走ることはできますが、変更や削除ができるのは作成者だけです。';

  @override
  String get locationPermissionOffSo =>
      '位置情報の許可がオフのため、曲がり角を案内できません。ナビを使うには、設定で許可してください。';

  @override
  String get locationServicesOffTurn => '位置情報サービスがオフです。ナビを使うにはオンにしてください。';

  @override
  String get thisRouteHasNo => 'このルートには、たどれる軌跡がありません。';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'ルート外：ルートから$distanceM';
  }

  @override
  String get remaining => '残り';

  @override
  String get eta => '到着まで';

  @override
  String get end => '終了';

  @override
  String get etaUnderAMinute => '1分未満';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes分';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance先';
  }

  @override
  String get navArrivedStillRecording => '到着しました。記録は続いています';

  @override
  String get navGuidanceStoppedStillRecording => '案内を終了しました。ライドの記録は続いています。';

  @override
  String get navStopGuidance => '案内を終了';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · 曲がり角$turnsか所';
  }

  @override
  String get navRecordsRideExplainer => 'このルートを走ると、「記録」ボタンと同じようにライドが記録されます。';

  @override
  String get navAttachExplainer => '今記録しているライドに、ルート案内を追加します。';

  @override
  String get navStartRideAndGuide => 'ライドと案内を開始';

  @override
  String get navGuideOnThisRide => 'このライドで案内を開始';

  @override
  String followedRoutePill(Object name) {
    return '「$name」を走行';
  }

  @override
  String get routes => 'ルート';

  @override
  String get myRoutes => 'マイルート';

  @override
  String get discover => '探す';

  @override
  String get noSavedRoutesYet => '保存したルートはまだありません';

  @override
  String get noPublicRoutesYet => '公開ルートはまだありません';

  @override
  String get finishRideThenTap => 'ライドを終えたら、共有画面で「ルートとして保存」をタップしてください。';

  @override
  String get publicRoutesOtherRiders => 'ほかのライダーが保存した公開ルートがここに表示されます。';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden回走行';
  }

  @override
  String get thisRideHasNo => 'このライドには、ルートとして保存できる軌跡がありません。';

  @override
  String get routeSaved => 'ルートを保存しました';

  @override
  String get loadingTrack => '軌跡を読み込み中…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCountポイント';
  }

  @override
  String get routeName => 'ルート名';

  @override
  String get eGDhakaMawa => '例：東京～箱根 朝活ルート';

  @override
  String get giveRouteName => 'ルート名を入力してください';

  @override
  String get roadSurfaceBestTime => '路面の状態、おすすめの時間帯、休憩場所…';

  @override
  String get saveRoute => 'ルートを保存';

  @override
  String get topSpeed => '最高速度';

  @override
  String get bestScore => 'ベストスコア';

  @override
  String get allRides => 'すべてのライド';

  @override
  String get noRidesYetDot => 'ライドはまだありません。';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$sortedCount件中$shownCount件を表示';
  }

  @override
  String get distanceLower => '距離';

  @override
  String get topLower => '最高';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '急ブレーキ$hardBrakeCount回',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '急な挙動$highJerkCount回',
    );
    return '$_temp0 · 急加速$rapidAccelCount回 · $_temp1';
  }

  @override
  String get journey => 'これまでの道のり';

  @override
  String get goRideStartJourney => 'まずはひとっ走り。ここから記録が始まります。';

  @override
  String get totalKm => '合計km';

  @override
  String level(Object level, Object rank) {
    return 'レベル$level · $rank';
  }

  @override
  String get distanceOverTime => '距離の推移';

  @override
  String get avgSpeedOverTime => '平均速度の推移';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$badgesCount個中$earnedCount個獲得';
  }

  @override
  String get avgSpeedLower => '平均速度';

  @override
  String get topSpeedLower => '最高速度';

  @override
  String get score => 'スコア';

  @override
  String get recentRides => '最近のライド';

  @override
  String get rides => 'あなたのライド';

  @override
  String shown(Object showing, Object total) {
    return '$total件中$showing件を表示';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family：$badgesCount個中$earnedCount個獲得';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'あなた：$progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return '次：$def（あと$progress $unit）';
  }

  @override
  String get everyTierEarnedNothing => '全ランク獲得。ここで目指すものはもうありません。';

  @override
  String earnedThreshold(Object threshold) {
    return '獲得済み。$threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold 現在$progress / $threshold2 $unit。';
  }

  @override
  String get notEnoughRidesYet => 'ライドがまだ足りません';

  @override
  String get ridesAnalyticsTab => '分析';

  @override
  String get ridesHistoryTab => '履歴';

  @override
  String riderLevel(int level) {
    return 'レベル$level';
  }

  @override
  String get chartDistancePerRide => 'ライドごとの距離';

  @override
  String get chartWeeklyDistance => '週ごとの距離';

  @override
  String get chartAvgSpeed => '平均速度';

  @override
  String get chartTopSpeed => '最高速度';

  @override
  String get chartRideDuration => 'ライド時間';

  @override
  String get chartMovingVsStopped => '走行と停止';

  @override
  String get chartJamTime => '渋滞で止まっていた時間';

  @override
  String get chartRidingScore => 'ライディングスコア';

  @override
  String get chartHardBraking => '急ブレーキ';

  @override
  String get chartRapidAccel => '急加速';

  @override
  String get chartOverspeed => 'ライドごとの速度超過アラート';

  @override
  String get chartMaxLean => 'ライドごとの最大バンク角';

  @override
  String get chartPeakG => 'ライドごとの最大コーナリングg';

  @override
  String get chartElevationGain => 'ライドごとの獲得標高';

  @override
  String get chartActivityCalendar => '乗った日';

  @override
  String get chartHourOfDay => '時間帯別のライド';

  @override
  String get chartWeekday => '曜日別のライド';

  @override
  String get chartDistanceByBike => 'バイク別の距離';

  @override
  String get chartLongestRides => '距離の長いライド';

  @override
  String get analyticsRange7d => '7日';

  @override
  String get analyticsRange30d => '30日';

  @override
  String get analyticsRange90d => '90日';

  @override
  String get analyticsRange1y => '1年';

  @override
  String get analyticsRangeAll => '全期間';

  @override
  String get analyticsMin => '最小';

  @override
  String get analyticsMax => '最大';

  @override
  String get analyticsAvg => '平均';

  @override
  String get analyticsTotal => '合計';

  @override
  String get analyticsTrend => '前の期間比';

  @override
  String get analyticsNoTrend => '以前のデータなし';

  @override
  String get analyticsInsight => 'わかったこと';

  @override
  String get analyticsData => 'データ';

  @override
  String get analyticsDownloadData => 'データをダウンロード';

  @override
  String get analyticsExportFailed => 'データを書き出せませんでした';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ：$chart';
  }

  @override
  String get analyticsColDate => '日付';

  @override
  String get analyticsColWeekOf => '週の開始日';

  @override
  String get analyticsColHour => '時';

  @override
  String get analyticsColDay => '曜日';

  @override
  String get analyticsColBike => 'バイク';

  @override
  String get analyticsColRides => 'ライド';

  @override
  String get analyticsColMoving => '走行';

  @override
  String get analyticsColStopped => '停止';

  @override
  String get analyticsColLateral => 'コーナリング';

  @override
  String get analyticsColAccel => '加速';

  @override
  String get analyticsColBrake => 'ブレーキ';

  @override
  String get analyticsColClimb => '上り';

  @override
  String get analyticsColDescent => '下り';

  @override
  String get analyticsUnitMin => '分';

  @override
  String get analyticsUnitRides => '回';

  @override
  String get analyticsUnitEvents => '回';

  @override
  String get analyticsUnknownBike => '不明なバイク';

  @override
  String get yearInReviewTitle => '1年のまとめ';

  @override
  String yearInReviewHeading(String year) {
    return '$year年のバイクライフ';
  }

  @override
  String get yearInReviewLongestRide => '最長ライド';

  @override
  String get yearInReviewFavouriteBike => 'いちばん乗ったバイク';

  @override
  String get yearInReviewShareFailed => '画像を作成できませんでした。もう一度お試しください。';

  @override
  String get yearInReviewLoadFailed => 'ライドを読み込めませんでした。';

  @override
  String get yearInReviewRideTime => 'ライド時間';

  @override
  String yearInReviewHours(String hours) {
    return '$hours時間';
  }

  @override
  String get yearInReviewBusiestMonth => 'いちばん走った月';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$year年比$change';
  }

  @override
  String get yearInReviewGetApp => 'ThrottleIQなら無料でライドを記録。QRからGoogle Playへ。';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return '$year年、ここまでのバイクライフ';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$year年の同じ時期比$change';
  }

  @override
  String yearInReviewBanner(String year) {
    return '$year年のバイクライフがまとまりました。タップして見て、共有しましょう。';
  }

  @override
  String get yearStoryCoverSub => 'ThrottleIQのライドまとめ';

  @override
  String get yearStoryFooter => 'Google Playで無料';

  @override
  String get yearStoryDistanceKicker => '走った距離';

  @override
  String yearStoryEarthLaps(String laps) {
    return '地球$laps周分';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '地球1周の$percent%';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'ダッカ～コックスバザール$times回分';
  }

  @override
  String get yearStoryRidesKicker => '今年のライド';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日間乗りました',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return '最長$days日連続';
  }

  @override
  String get yearStoryTimeKicker => 'バイクに乗っていた時間';

  @override
  String get yearStoryHoursUnit => '時間';

  @override
  String yearStoryTimeDays(String days) {
    return '丸$days日分です';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return '平均ライド：$minutes分';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'この月に$distance走行';
  }

  @override
  String get yearStoryWeekdayKicker => 'いちばん乗った曜日';

  @override
  String yearStoryWeekdayShare(String percent) {
    return 'ライドの$percent%';
  }

  @override
  String get yearStoryClockKicker => '私のライド時間帯';

  @override
  String get yearStoryEarlyBird => '早朝ライダー';

  @override
  String get yearStoryDaylight => '昼間ライダー';

  @override
  String get yearStorySunset => '夕焼けハンター';

  @override
  String get yearStoryNightOwl => '夜走り派';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return 'ライドの$percent%が夜明けスタート';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return 'ライドの$percent%が日中';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return 'ライドの$percent%が日没前後スタート';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return 'ライドの$percent%が日没後スタート';
  }

  @override
  String yearStoryOnDate(String date) {
    return '$date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'ルート：$name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '平均ライドの$times倍';
  }

  @override
  String get yearStoryClimbKicker => '上った高さ';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return 'エベレスト$times個分';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return 'エベレストの$percent%';
  }

  @override
  String get yearStoryLeanKicker => '最大バンク角';

  @override
  String get yearStoryLeanNote => 'GPSからの推定値';

  @override
  String yearStoryBikeShare(String count, String total) {
    return 'ライド$total回中$count回';
  }

  @override
  String get yearStoryGrowthKicker => 'レベルアップ';

  @override
  String yearStoryGrowthMore(String year) {
    return '$year年からの距離の伸び';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return '$year年の同じ時期からの距離の伸び';
  }

  @override
  String get yearStoryMute => '音楽をミュート';

  @override
  String get yearStoryUnmute => '音楽を再生';

  @override
  String get yearStoryNext => '次のページ';

  @override
  String get yearStoryPrevious => '前のページ';

  @override
  String get yearStoryReplay => 'もう一度見る';

  @override
  String get yearStoryChooseYear => '年を選ぶ';

  @override
  String get yearStoryShareSlide => 'これを共有';

  @override
  String get yearStoryVideoKicker => '最後にもうひとつ';

  @override
  String get yearStoryVideoTitle => '1年を1本の動画に';

  @override
  String yearStoryVideoBody(String seconds) {
    return '音楽つきの$seconds秒動画。Reels、Shorts、Statusに合うサイズです。';
  }

  @override
  String get yearStoryVideoCreate => '動画を作成';

  @override
  String yearStoryVideoMaking(String percent) {
    return '動画を作成中… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'この画面を開いたままにしてください。';

  @override
  String get yearStoryVideoShare => '動画を共有';

  @override
  String get yearStoryVideoSave => '写真に保存';

  @override
  String get yearStoryVideoSaved => '動画を写真に保存しました。';

  @override
  String get yearStoryVideoFailed => '動画を作成できませんでした。もう一度お試しください。';

  @override
  String get analyticsTapForDetails => 'グラフをタップすると詳細が見られます';

  @override
  String get insightNotEnoughData => 'この期間のライドがまだ足りません。';

  @override
  String insightTrendUp(String percent) {
    return '前の期間より$percent%増えました。';
  }

  @override
  String insightTrendDown(String percent) {
    return '前の期間より$percent%減りました。';
  }

  @override
  String get insightTrendFlat => '前の期間とほぼ同じです。';

  @override
  String insightPeakValue(String value, String date) {
    return '最高は$dateの$valueでした。';
  }

  @override
  String insightPeakHour(String hour) {
    return '$hourごろに乗ることがいちばん多いです。';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'いちばんよく乗るのは$dayです。';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '走行距離の$percent%が$bikeです。';
  }

  @override
  String insightStreak(int current, int longest) {
    return '$current日連続で乗っています。最長記録は$longest日です。';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return '連続で乗った最長記録は$longest日です。';
  }

  @override
  String insightLongestRide(String value, String date) {
    return '最長ライドは$dateの$valueでした。';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return 'ライド$total回中$clean回は、一度もありませんでした。';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'ライド時間の$percent%は止まっていました。';
  }

  @override
  String insightPeakLean(String value, String date) {
    return '最大バンク角は$dateの約$valueでした。GPSからの推定値なので、目安としてご覧ください。';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回のライド',
    );
    return '$_temp0で合計$value上りました。';
  }

  @override
  String get cropPhoto => '写真を切り抜く';

  @override
  String get free => '自由';

  @override
  String get couldNotOpenThat => '写真を開けませんでした。';

  @override
  String get couldNotSaveCropped => '切り抜いた写真を保存できませんでした。';

  @override
  String get done => '完了';

  @override
  String get rotate => '回転';

  @override
  String get pleaseDescribeProblemBefore => '問題の内容を入力してから送信してください。';

  @override
  String get couldNotSendReport => '報告を送信できませんでした。もう一度お試しください。';

  @override
  String get describeWhatHappenedUid =>
      '何が起きたか教えてください。あなたのUIDとアプリのバージョンは自動で添付されます。';

  @override
  String get eGMessagesWouldnt => '例：「メッセージを送れず、権限のエラーが出ました」';

  @override
  String get sending => '送信中…';

  @override
  String get sendReport => '報告を送信';

  @override
  String get startCaps => 'スタート';

  @override
  String get finishCaps => 'ゴール';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'ポイント $selectedPointIndex / $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return 'GPSポイント$polylineCount個 • ルートをタップで詳細を表示';
  }

  @override
  String get saveRouteTitle => 'ルートを保存';

  @override
  String get dragMapMovePin => '地図を動かしてピンを合わせる';

  @override
  String get noRouteRecorded => 'ルートの記録なし';

  @override
  String get sortRecent => '新しい順';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'OpenStreetMapから$count件のスポットを取り込みました',
    );
    return '$_temp0';
  }

  @override
  String get errOffline => 'オフラインです。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get errTimeout => '時間がかかりすぎています。通信状況を確認して、もう一度お試しください。';

  @override
  String get errNoPermission => 'これを表示する権限がありません。';

  @override
  String get errNotFound => '見つかりませんでした。削除された可能性があります。';

  @override
  String get errTooManyRequests =>
      '現在、利用しているライダーが多く、ThrottleIQのデータベースが混み合っています。時間をおいてもう一度お試しください。';

  @override
  String get overQuotaBar =>
      '現在、利用しているライダーが多く、ThrottleIQのデータベースが混み合っています。データはこのスマホに安全に保存されていて、通常は1日以内に自動でアップロードされます。';

  @override
  String get errNotReady => 'まだ準備ができていません。数分後にもう一度お試しください。';

  @override
  String get errLoadGeneric => '読み込み中に問題が発生しました。もう一度お試しください。';

  @override
  String get errUnknown => '不明なエラーが発生しました';

  @override
  String get authUserNotFound => 'このメールアドレスのアカウントは見つかりません。先に新規登録してください。';

  @override
  String get authWrongPassword => 'パスワードが違います。もう一度お試しください。';

  @override
  String get authInvalidEmail => 'メールアドレスが正しくありません。';

  @override
  String get authUserDisabled => 'このアカウントは無効になっています。';

  @override
  String get authOperationNotAllowed => 'メールアドレスでのログインは有効になっていません。';

  @override
  String get authTooManyRequests => 'ログインの試行回数が多すぎます。時間をおいてもう一度お試しください。';

  @override
  String get authInvalidCredential => 'メールアドレスまたはパスワードが正しくありません。';

  @override
  String get authEmailInUse => 'このメールアドレスのアカウントはすでにあります。';

  @override
  String get authWeakPassword => 'パスワードが弱すぎます。6文字以上にしてください。';

  @override
  String get authNetworkFailed => 'ネットワークエラーです。インターネット接続を確認してください。';

  @override
  String get authAccountExistsDifferent =>
      'このメールアドレスのアカウントは、別のログイン方法で登録されています。';

  @override
  String get errNetworkFailed => 'ネットワークに接続できませんでした。インターネット接続を確認してください。';

  @override
  String get errPermissionDenied => 'アクセスが拒否されました。アカウント設定を確認してください。';

  @override
  String get errGeneric => '問題が発生しました。もう一度お試しください。';

  @override
  String get errLocationOff => '位置情報がオフです。この機能を使うには、端末の設定でGPSをオンにしてください。';

  @override
  String get errLocationPermission =>
      'この機能には位置情報の許可が必要です。「設定 → ThrottleIQ」で許可してください。';

  @override
  String get errLocationGeneric => '現在地を取得できませんでした。GPSがオンか確認して、もう一度お試しください。';

  @override
  String authGeneric(String error) {
    return '認証エラー：$error';
  }

  @override
  String get placeCatFuel => 'ガソリン';

  @override
  String get placeCatGarage => 'バイクショップ';

  @override
  String get placeCatParts => 'パーツ';

  @override
  String get placeCatAiCamera => 'AIカメラ';

  @override
  String get placeCatPolice => '警察・検問';

  @override
  String get placeCatRecreation => '休憩・景色';

  @override
  String get greetLateNight1 => 'こんな夜中にひとっ走り？';

  @override
  String get greetLateNight2 => 'この時間の道は貸し切りです。';

  @override
  String get greetLateNight3 => '眠れない夜は、走りましょう。';

  @override
  String greetLateNight4(String name) {
    return '$nameさん、道はガラガラです。';
  }

  @override
  String get greetLateNight5 => '走っているのは、あなただけ。';

  @override
  String get greetEarlyMorning1 => '渋滞の前に出発。';

  @override
  String get greetEarlyMorning2 => '冷えたエンジン、空いた道。';

  @override
  String get greetEarlyMorning3 => '朝焼けの中を走るのは格別。';

  @override
  String greetEarlyMorning4(String name) {
    return '$nameさん、早起きですね。';
  }

  @override
  String get greetEarlyMorning5 => '今日の一番乗り。';

  @override
  String greetMorning1(String name) {
    return '$nameさん、おはようございます。';
  }

  @override
  String get greetMorning2 => 'いつでも行けます。';

  @override
  String get greetMorning3 => 'まずコーヒー、それからワインディング。';

  @override
  String get greetMorning4 => '満タンで、新しい一日へ。';

  @override
  String greetMorning5(String name) {
    return '$nameさん、今日はどこへ？';
  }

  @override
  String greetAfternoon1(String name) {
    return '$nameさん、こんにちは。';
  }

  @override
  String get greetAfternoon2 => '今日はバイク日和。';

  @override
  String get greetAfternoon3 => '晴れたら、走るしかない。';

  @override
  String greetAfternoon4(String name) {
    return '$nameさん、遠回りして帰りますか？';
  }

  @override
  String get greetAfternoon5 => 'ふらっと抜け出すなら今。';

  @override
  String greetEvening1(String name) {
    return '$nameさん、こんばんは。';
  }

  @override
  String get greetEvening2 => '夕焼けの時間。さあ出発。';

  @override
  String greetEvening3(String name) {
    return '$nameさん、夕日を見に行きますか？';
  }

  @override
  String get greetEvening4 => '仕事は終わり。さあ、走る支度を。';

  @override
  String get greetEvening5 => '一日でいちばんきれいな光。';

  @override
  String get greetNight1 => 'ナイトライダー。';

  @override
  String get greetNight2 => '寝る前にもうひとっ走り？';

  @override
  String greetNight3(String name) {
    return '$nameさん、道は静かです。';
  }

  @override
  String get greetNight4 => '涼しい風と、空いた道。';

  @override
  String greetNight5(String name) {
    return '$nameさん、ライト点灯。';
  }

  @override
  String get greetingNameFallback => 'ライダー';

  @override
  String get quote0Setup => 'いつものライドを、';

  @override
  String get quote0Payoff => 'もっと賢く。';

  @override
  String get quote1Setup => 'ふたつの車輪、';

  @override
  String get quote1Payoff => 'ひとつの鼓動。';

  @override
  String get quote2Setup => 'どのライドにも、';

  @override
  String get quote2Payoff => '残したい物語がある。';

  @override
  String get quote3Setup => 'アクセルを信じて、';

  @override
  String get quote3Payoff => '道に敬意を。';

  @override
  String get quote4Setup => '目の前の道。';

  @override
  String get quote4Payoff => '予定はそれだけでいい。';

  @override
  String get quote5Setup => '風に乗って、';

  @override
  String get quote5Payoff => '道を楽しもう。';

  @override
  String get quote6Setup => 'スムーズなら速い。';

  @override
  String get quote6Payoff => '速い走りはスムーズ。';

  @override
  String get quote7Setup => '忘れられない';

  @override
  String get quote7Payoff => '道がある。';

  @override
  String get quote8Setup => '追うのは地平線。';

  @override
  String get quote8Payoff => 'レッドゾーンじゃない。';

  @override
  String get quote9Setup => '走った距離だけ、';

  @override
  String get quote9Payoff => '愛車になる。';

  @override
  String get quote10Setup => 'シフトチェンジは';

  @override
  String get quote10Payoff => 'ひとつの決断。';

  @override
  String get quote11Setup => '遠くへ。';

  @override
  String get quote11Payoff => '賢く。';

  @override
  String get quote12Setup => '最高のライドは、';

  @override
  String get quote12Payoff => '無計画から始まる。';

  @override
  String get quote13Setup => '車輪はふたつ、';

  @override
  String get quote13Payoff => '道は無限。';

  @override
  String get quote14Setup => '走り続けることは、';

  @override
  String get quote14Payoff => 'ひとつの自由。';

  @override
  String get quote15Setup => '道に読まれる前に、';

  @override
  String get quote15Payoff => '道を読め。';

  @override
  String get noRatingsYet => '評価はまだありません';

  @override
  String get statusOverdue => '超過';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => '転倒・衝突の可能性';

  @override
  String scoreValue(int score) {
    return 'スコア $score';
  }

  @override
  String get activePill => '使用中';

  @override
  String get captionLabel => 'キャプション';

  @override
  String get commentsLabel => 'コメント';

  @override
  String get ridersLabel => 'ライダー';

  @override
  String get rankNewRider => 'ルーキー';

  @override
  String get rankWeekendRider => '週末ライダー';

  @override
  String get rankSteadyCruiser => '安定クルーザー';

  @override
  String get rankRoadRegular => '道の常連';

  @override
  String get rankSeasonedRider => '熟練ライダー';

  @override
  String get rankRoadMaster => 'ロードマスター';

  @override
  String get tiersLabel => 'ランク';

  @override
  String get rankVeteran => 'ベテラン';

  @override
  String get badgeFamFirstName => '初ライド';

  @override
  String get badgeFamFirstAbout => 'すべてのライダーの出発点。最初に記録したライドです。';

  @override
  String get badgeFamFirstReq => '最初のライドを記録する。';

  @override
  String get badgeRungFirstRide => '初ライド';

  @override
  String get badgeFamRidesName => 'ライド回数';

  @override
  String get badgeFamRidesAbout => 'これまでに記録したライドの回数です。';

  @override
  String badgeFamRidesReq(String n) {
    return 'ライドを$n回記録する。';
  }

  @override
  String get badgeRungRides10 => 'ライド10回';

  @override
  String get badgeRungRides25 => 'ライド25回';

  @override
  String get badgeRungRides50 => 'ライド50回';

  @override
  String get badgeRungRides100 => 'ライド100回';

  @override
  String get badgeRungRides250 => 'ライド250回';

  @override
  String get badgeFamDistanceName => '距離';

  @override
  String get badgeFamDistanceAbout => '記録したすべてのライドの合計距離です。';

  @override
  String badgeFamDistanceReq(String n) {
    return '合計$n km走る。';
  }

  @override
  String get badgeRungKm100 => '100 km';

  @override
  String get badgeRungKm500 => '500 km';

  @override
  String get badgeRungKm1000 => '1,000 km';

  @override
  String get badgeRungKm2500 => '2,500 km';

  @override
  String get badgeRungKm5000 => '5,000 km';

  @override
  String get badgeFamLongRideName => '最長ライド';

  @override
  String get badgeFamLongRideAbout => '記録したなかで、いちばん長い1回のライドの距離です。';

  @override
  String badgeFamLongRideReq(String n) {
    return '1回のライドで$n km走る。';
  }

  @override
  String get badgeRungLongRide50 => '日帰りライダー';

  @override
  String get badgeRungLongRide100 => 'センチュリー';

  @override
  String get badgeRungLongRide200 => 'ロングランナー';

  @override
  String get badgeRungLongRide400 => 'ツアラー';

  @override
  String get badgeRungLongRide800 => '鉄人ライダー';

  @override
  String get badgeFamSaddleTimeName => '乗車時間';

  @override
  String get badgeFamSaddleTimeAbout => '記録したなかで、いちばん長い1回のライドの時間です。';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return '記録を終了せずに$n時間走る。';
  }

  @override
  String get badgeRungSaddle1h => '1時間';

  @override
  String get badgeRungSaddle2h => '2時間';

  @override
  String get badgeRungSaddle4h => '4時間';

  @override
  String get badgeRungSaddle8h => '8時間';

  @override
  String get badgeFamNightName => 'ナイトライダー';

  @override
  String get badgeFamNightAbout => '21時以降か、4時より前に出発したライドです。';

  @override
  String badgeFamNightReq(String n) {
    return '21時～4時に$n回ライドを始める。';
  }

  @override
  String get badgeRungNight1 => '日が暮れたら';

  @override
  String get badgeRungNight5 => '夜走り派';

  @override
  String get badgeRungNight25 => '月夜のライダー';

  @override
  String get badgeRungNight50 => '夜の住人';

  @override
  String get badgeFamEarlyName => '早起きライダー';

  @override
  String get badgeFamEarlyAbout => '4時～7時に出発したライドです。';

  @override
  String badgeFamEarlyReq(String n) {
    return '4時～7時に$n回ライドを始める。';
  }

  @override
  String get badgeRungEarly1 => '朝焼けラン';

  @override
  String get badgeRungEarly5 => '早起きライダー';

  @override
  String get badgeRungEarly25 => '夜明けの常連';

  @override
  String get badgeFamStreakName => '連続日数';

  @override
  String get badgeFamStreakAbout => 'ライドを記録した連続日数の最長記録です。';

  @override
  String badgeFamStreakReq(String n) {
    return '$n日連続で乗る。';
  }

  @override
  String get badgeRungStreak3 => '3日連続';

  @override
  String get badgeRungStreak7 => '7日連続';

  @override
  String get badgeRungStreak14 => '14日連続';

  @override
  String get badgeRungStreak30 => '30日連続';

  @override
  String get badgeFamSmoothName => 'スムーズさ';

  @override
  String get badgeFamSmoothAbout =>
      'ライディングスコアの平均です。急ブレーキ、急加速、ぎくしゃくした操作が少ないほど高くなります。';

  @override
  String badgeFamSmoothReq(String n) {
    return '5回以上のライドで平均$n点を取る。';
  }

  @override
  String get badgeRungSmooth80 => '落ち着いた操作';

  @override
  String get badgeRungSmoothOperator => 'スムーズの達人';

  @override
  String get badgeRungSmooth95 => 'シルク';

  @override
  String get badgeRungSmooth98 => '自然体';

  @override
  String get badgeUnitRides => '回';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => '時間';

  @override
  String get badgeUnitDays => '日';

  @override
  String get badgeUnitPts => '点';

  @override
  String get badgeTierBronze => 'ブロンズ';

  @override
  String get badgeTierSilver => 'シルバー';

  @override
  String get badgeTierGold => 'ゴールド';

  @override
  String get badgeTierPlatinum => 'プラチナ';

  @override
  String get badgeTierDiamond => 'ダイヤモンド';

  @override
  String get turnStart => 'スタート';

  @override
  String get turnSlightLeft => '斜め左';

  @override
  String get turnLeft => '左折';

  @override
  String get turnSharpLeft => '左へ大きく曲がる';

  @override
  String get turnSlightRight => '斜め右';

  @override
  String get turnRight => '右折';

  @override
  String get turnSharpRight => '右へ大きく曲がる';

  @override
  String get turnUTurn => 'Uターン';

  @override
  String get turnStraight => '直進';

  @override
  String get turnArrive => '到着しました';

  @override
  String get compassNorth => '北';

  @override
  String get compassNorthEast => '北東';

  @override
  String get compassEast => '東';

  @override
  String get compassSouthEast => '南東';

  @override
  String get compassSouth => '南';

  @override
  String get compassSouthWest => '南西';

  @override
  String get compassWest => '西';

  @override
  String get compassNorthWest => '北西';

  @override
  String turnHead(String direction) {
    return '$directionへ進む';
  }

  @override
  String get notifChannelCrash => '転倒・衝突アラート';

  @override
  String get notifChannelCrashDesc =>
      '転倒や衝突の可能性があるとThrottleIQが判断したときに表示します。無効にしないでください。';

  @override
  String get notifChannelRides => 'ライドの確認';

  @override
  String get notifChannelRidesDesc => '自動検出したライドで、どのバイクに乗ったかを確認します。';

  @override
  String get notifChannelDigest => '週間まとめ';

  @override
  String get notifChannelDigestDesc => '1週間のライドのまとめです。';

  @override
  String get notifCrashTitle => '転倒・衝突の可能性';

  @override
  String notifCrashBody(int seconds) {
    return '無事なら$seconds秒以内に「大丈夫です」をタップしてください。ThrottleIQが代わりに誰かへ連絡することはありません。';
  }

  @override
  String get notifImOk => '大丈夫です';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'ライドを検出：$km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return '$bikeに記録しました。タップして確認または変更してください。';
  }

  @override
  String get notifRecordingStoppedTitle => '記録が止まりました';

  @override
  String get notifRecordingStoppedBody =>
      'ライドの途中で、スマホがThrottleIQを停止しました。タップしてライドを再開してください。';

  @override
  String get notifForgottenRideTitle => 'まだ走っていますか？';

  @override
  String notifForgottenRideBody(String time) {
    return '$timeからバイクが動いていません。ThrottleIQを開くと、その時点でライドを終了できます。';
  }

  @override
  String get notifRecordingIdleBody =>
      'しばらく動きがないため、記録を一時停止しました。ThrottleIQを開いて終了してください。';

  @override
  String get notifConfirm => '確認';

  @override
  String get notifDigestTitle => '今日の走り';

  @override
  String get notifDigestTap => 'タップして今日のまとめを見る。';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: 'ライド$rides回',
    );
    return '$_temp0、$km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'バイク未確認$count件',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => '匿名の利用統計を共有';

  @override
  String get shareUsageStatsDesc =>
      'どの画面が使われたかと、ライドの開始などいくつかの主な操作だけです。位置情報、ライド、メッセージ、名前は決して送りません。広告もありません。';

  @override
  String get safeQrPrintAction => 'ステッカーを印刷';

  @override
  String get safeQrStickerTitle => '緊急時の医療情報';

  @override
  String get safeQrStickerCaption => 'スマホのカメラで読み取れます。オフラインでも使えます。';

  @override
  String get safeQrPrintFailed => '印刷画面を開けませんでした。';

  @override
  String get feedSortHot => '人気';

  @override
  String get joinRideBadCode => 'このコードに一致するライドはありません。';

  @override
  String get joinRideAlreadyEnded => 'このライドはすでに終了しています。';

  @override
  String get joinRideFull => 'このライドは満員です。';

  @override
  String get joinRideRemoved => 'このライドの主催者が、あなたをライドから外しました。';

  @override
  String groupRideTooManyFriends(Object max) {
    return '一度に一緒に走れる仲間は$max人までです。';
  }

  @override
  String get groupRidePickAtLeastOne => '一緒に走るライダーを1人以上選んでください。';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'ライダーを$min人以上選んでください。あと$short人です。';
  }

  @override
  String get usernameRuleError => 'ユーザー名は3～20文字の英字・数字・アンダースコアにしてください。';

  @override
  String get groupRideTalkButton => 'グループボイス';

  @override
  String get groupRideLiveBannerTitle => 'グループライドに参加中です';

  @override
  String get groupRideLiveBannerAction => 'グループボイスを開く';

  @override
  String get groupRideRideStats => '走行データ';

  @override
  String get maintSettingsTitle => 'メンテナンスの設定';

  @override
  String get maintCustomizeChecks => '点検項目をカスタマイズ';

  @override
  String get maintCustomizeChecksSubtitle => '管理する項目と間隔を選びます';

  @override
  String get maintSyncOdometer => 'オドメーターを合わせる';

  @override
  String get maintSyncOdometerSubtitle => 'アプリをバイクの実際の数値に合わせます';

  @override
  String get maintResetLogSubtitle => '複数の項目をまとめて整備済みにします';

  @override
  String get maintDistanceUnits => '距離の単位';

  @override
  String get currencyTitle => '通貨';

  @override
  String get currencyHint => '記号だけが変わります。金額は換算されません。';

  @override
  String get maintRunningCosts => '維持費';

  @override
  String get maintRunningCostsEmpty => 'ガソリン価格、燃費、整備費用を設定すると、ライドごとの費用がわかります';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost / $unit';
  }

  @override
  String get maintFuelPricePerLitre => '1リットルの価格';

  @override
  String get maintFuelPricePerGallon => '1ガロンの価格';

  @override
  String get maintAverageMileage => '平均燃費';

  @override
  String get maintServiceCosts => '整備費用';

  @override
  String get maintServiceCostsHint =>
      '項目をタップして、だいたいの費用を設定してください。費用つきの整備を記録すると、その平均に切り替わります。';

  @override
  String get maintTypicalCost => '整備1回の目安費用';

  @override
  String get maintTypicalCostHelper => '実際の費用を記録するまで、ライド費用の推定に使います。';

  @override
  String maintCostFromHistory(String cost) {
    return '記録の平均 $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return '目安 $cost';
  }

  @override
  String get maintCostNotSet => '費用未設定';

  @override
  String get rideCostTitle => 'ライド費用';

  @override
  String get rideCostHint => 'ガソリン価格、燃費、整備費用を入れると、このライドにかかった費用がわかります。';

  @override
  String get rideCostSetUp => '設定する';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return '推定 · $distance km × $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return '推定 · $distance mi × $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'ガソリン消費はふだん比$change（このライドの渋滞と速度から）';
  }

  @override
  String get partOrderButton => '注文';

  @override
  String partOrderTitle(String part) {
    return '$partを注文';
  }

  @override
  String get partOrderTestingNotice => 'この機能はテスト中です。実際の注文は行われず、料金もかかりません。';

  @override
  String get partOrderCod => '代金引換';

  @override
  String get partOrderName => 'お名前';

  @override
  String get partOrderPhone => '電話番号';

  @override
  String get partOrderAddress => 'お届け先の住所';

  @override
  String get partOrderQuantity => '数量';

  @override
  String get partOrderRequired => '必須';

  @override
  String get partOrderPlace => 'デモ注文をする';

  @override
  String get partOrderPlacedTitle => 'デモ注文を記録しました';

  @override
  String get partOrderPlacedBody => 'この機能はテスト中です。注文は行われておらず、料金もかかっていません。';

  @override
  String get noOtherRidersYet => '表示できるライダーはまだいません。';

  @override
  String get loadMore => 'さらに読み込む';

  @override
  String get loadOlderMessages => '以前のメッセージを読み込む';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · ライド$minutes分';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '記録し忘れ$count回',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => '今日';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ライド$count回',
      zero: 'ライドはまだありません。',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · ライド$minutes分 · 渋滞で停止$jamMinutes分';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自分で記録しなかったライド$count回を含みます',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => '検出したライドはライド一覧にあります';

  @override
  String get autoDetectedBadge => '自動検出';

  @override
  String get autoDetectedReportHint => '自動検出したライドです。タップすると問題を報告できます。';

  @override
  String adaptHardBraking(String rate, int pct) {
    return '急ブレーキ$rate回/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'ほこりや雨の多い道 · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'ストップ＆ゴー$share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'あなたの走りに合わせて：$kmごと';
  }

  @override
  String get addCustomCheck => '自分の点検項目を追加';

  @override
  String get advanceWarning => '事前のお知らせ';

  @override
  String get advanceWarningHelper => '「もうすぐ」と表示し始めるタイミングです。空欄なら標準の設定になります。';

  @override
  String get allGoodNothingDue => 'すべて良好。今は整備の必要なし';

  @override
  String allGoodUntil(String date) {
    return '$dateごろまで問題なし';
  }

  @override
  String atOdometer(String km) {
    return '$km時点';
  }

  @override
  String get bundleBrakeService => 'ブレーキ整備';

  @override
  String get bundleChainCare => 'チェーンメンテ';

  @override
  String get bundleGeneralService => '定期点検';

  @override
  String get bundleOilChange => 'オイル交換';

  @override
  String get checkNotTracked => '管理していません。「点検項目をカスタマイズ」でオンにするとリマインダーが届きます。';

  @override
  String comingUpNextDays(int days) {
    return '今後$days日の予定';
  }

  @override
  String costPerUnitLabel(String unit) {
    return '1 $unitあたりの総額';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return '初回$first → 最新$latest · 平均$avg';
  }

  @override
  String get countingFromBaseline => '起点： ';

  @override
  String get customCheckName => '点検項目の名前';

  @override
  String get customChecksSection => '自分の点検項目';

  @override
  String daysShort(int days) {
    return '$days日';
  }

  @override
  String get daysUnit => '日';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'この整備で記録した$count項目を、この端末とクラウドから削除します。',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => '整備記録を削除しますか？';

  @override
  String get doneIt => '完了';

  @override
  String dueInDays(int days) {
    return 'あと約$days日';
  }

  @override
  String get dueOverdue => '超過';

  @override
  String get dueToday => '今日';

  @override
  String get dueTomorrow => '明日';

  @override
  String get editInterval => '間隔を編集';

  @override
  String get editVisitTitle => '整備記録を編集';

  @override
  String everyNDays(int days) {
    return '$days日ごと';
  }

  @override
  String get exportFailed => '整備記録簿を作成できませんでした。もう一度お試しください。';

  @override
  String get exportNothingYet => '書き出せる記録がまだありません。先に整備を記録してください。';

  @override
  String get exportServiceRecord => '整備記録簿を書き出す';

  @override
  String get exportServiceRecordSubtitle => 'すべての整備とレシートをPDFに。売却時や整備の依頼時に渡せます';

  @override
  String freeServiceN(int n) {
    return '無料点検 $n回目';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保証期間内の無料点検$count回：',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'ギャラリー';

  @override
  String groupAllGood(int count) {
    return '良好 · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'もうすぐ · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return '要対応 · $count';
  }

  @override
  String groupUnknown(int count) {
    return '要確認 · $count';
  }

  @override
  String get intervalDaysLabel => 'または間隔（日）';

  @override
  String get intervalNeedKmOrDays => '距離か日数、または両方を入力してください';

  @override
  String get intervalSection => '間隔';

  @override
  String get intervalSourceTemplate => '車種の整備スケジュール';

  @override
  String get intervalSourceUser => '自分で設定';

  @override
  String get intervalWhicheverFirst => 'どちらか先に来たほうが時期になります。';

  @override
  String get itemHistory => '履歴';

  @override
  String lastServiceLine(String details) {
    return '前回：$details';
  }

  @override
  String get lastServicedLabel => '前回： ';

  @override
  String limitsByDate(String date) {
    return '$dateまで';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$kmか$dateの早いほう';
  }

  @override
  String get logItNow => '今すぐ記録';

  @override
  String get logVisitTitle => '整備を記録';

  @override
  String get maintAdaptSubtitle => 'ストップ＆ゴー、急ブレーキ、荒れた道が多いと間隔を短くします';

  @override
  String get maintAdaptTitle => '自分の走りに合わせる';

  @override
  String maintAlertDueSoon(String item) {
    return '$itemの時期がもうすぐです';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$itemの時期を過ぎています';
  }

  @override
  String get maintDueToday => '今日が期限';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'あと$days日',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'あと$km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'あと$kmか$days日の早いほう';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '期限：$days日前',
      one: '期限：昨日',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km超過';
  }

  @override
  String get maintRemindersSubtitle => '整備の時期と、書類の期限切れ前にお知らせします';

  @override
  String get maintRemindersTitle => '整備リマインダー';

  @override
  String get maintScheduleNotSet => '未設定です。タップして車種の整備スケジュールを選んでください';

  @override
  String get maintScheduleTitle => 'スケジュールと走行環境';

  @override
  String get maintUnknownStatus => 'まだ不明です。前回の時期を設定してください';

  @override
  String get markFixed => '直した';

  @override
  String get moneyTitle => '維持費';

  @override
  String nextDueLine(String item, String when) {
    return '次回：$item · $when';
  }

  @override
  String nextUpIs(String item) {
    return '次の整備：$item';
  }

  @override
  String get notSure => 'わからない';

  @override
  String get notifChannelMaintenance => 'メンテナンス';

  @override
  String get notifChannelMaintenanceDesc => '整備のリマインダーと書類の期限';

  @override
  String get odometerAtThatTime => '整備時のオドメーター';

  @override
  String get oilBrandLabel => '使ったオイル';

  @override
  String get oilDetails => 'エンジンオイル';

  @override
  String get oilGradeFull => '100%化学合成油';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return '交換の目安は$km $unitまたは$days日';
  }

  @override
  String get oilGradeMineral => '鉱物油';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return '次のオイル交換を$km $unitまたは$days日に設定しました';
  }

  @override
  String get oilGradeSemi => '部分合成油';

  @override
  String get oneOffJob => 'その他（1回だけ）';

  @override
  String get orJoiner => ' または ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$docの期限が切れています';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$docの期限まであと$days日です';
  }

  @override
  String get paperworkDrivingLicence => '運転免許証';

  @override
  String get paperworkEmpty => '納税証明書や保険などの書類を追加すると、期限が切れる前にお知らせします。';

  @override
  String get paperworkEmptyAbroad => '納税証明書や保険などの書類を追加すると、期限が切れる前にお知らせします。';

  @override
  String paperworkExpiredOn(String date) {
    return '$dateに期限切れ';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return '期限$date · あと$days日';
  }

  @override
  String paperworkExpiryValue(String date) {
    return '期限$date';
  }

  @override
  String get paperworkFitness => '車検証・届出済証';

  @override
  String get paperworkInspection => '車検証・届出済証';

  @override
  String get paperworkInsurance => '保険';

  @override
  String get paperworkPickExpiry => '期限の日付を選ぶ';

  @override
  String get paperworkRegistration => '車両登録';

  @override
  String get paperworkRoadTax => '納税証明書';

  @override
  String get paperworkTaxToken => '納税証明書';

  @override
  String get paperworkTitle => '書類';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return '整備$maint + ガソリン$fuel';
  }

  @override
  String get pickDateOptional => '日付（任意）';

  @override
  String get precheckAllGood => 'すべて良好';

  @override
  String get precheckChain => 'チェーン';

  @override
  String get precheckChainHint => 'たるみ約2～3 cm、注油済み、固着なし';

  @override
  String get precheckControls => '操作系';

  @override
  String get precheckControlsHint => 'ブレーキ、クラッチ、スロットル、ワイヤーがなめらかに動く';

  @override
  String get precheckInstructions => 'バイクのまわりを1周して、おかしいところをタップしてください。約30秒です。';

  @override
  String precheckIssueFlagged(String date) {
    return 'かんたん点検で見つけた問題 · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '前回の点検：$days日前',
      one: '前回の点検：昨日',
      zero: '点検済み（今日）',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => '灯火類';

  @override
  String get precheckLightsHint => 'ヘッドライト、テール、ブレーキランプ、ウインカー、ホーン';

  @override
  String get precheckNeedsWork => '要対応';

  @override
  String get precheckNever => '週に1度、30秒のひとまわり点検';

  @override
  String get precheckOil => 'オイル・油脂類';

  @override
  String get precheckOilHint => '点検窓でオイル量を確認、漏れなし、ブレーキフルードはMINより上';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の問題を保存',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'スタンド';

  @override
  String get precheckStandsHint => 'サイドスタンドとセンタースタンドがしっかり戻る';

  @override
  String get precheckTires => 'タイヤ・ホイール';

  @override
  String get precheckTiresHint => '空気圧、溝、傷やふくらみなし';

  @override
  String get precheckTitle => 'かんたん点検';

  @override
  String projectedDue(String date, String when) {
    return '予測：$date（$when）';
  }

  @override
  String get quickPicks => 'よく使う項目';

  @override
  String get receiptLabel => 'レシート';

  @override
  String get receiptPickFailed => '写真を追加できませんでした。';

  @override
  String get remindMeLater => 'あとで知らせる';

  @override
  String get removeCheck => '点検項目を削除';

  @override
  String get ridingProfileNormal => '主に舗装路';

  @override
  String get ridingProfileNormalHelper => '路面のよい街中と幹線道路。';

  @override
  String get ridingProfileSevere => 'ほこり、雨、荒れた道';

  @override
  String get ridingProfileSevereHelper =>
      '工事の粉じん、冠水した道、荒れた田舎道。エアフィルターとチェーンの時期が早まります。';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'あと$days日',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'あと$km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'あと$kmか$days日';
  }

  @override
  String rowOverBy(String km) {
    return '$km超過';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日超過',
      zero: '期限：今日',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return '整備を保存 · $count項目';
  }

  @override
  String get scheduleApproximate => 'おおよそ';

  @override
  String get scheduleVerified => 'マニュアル準拠';

  @override
  String get serviceRecordColCost => '費用';

  @override
  String get serviceRecordColDate => '日付';

  @override
  String get serviceRecordColOdometer => 'オドメーター';

  @override
  String get serviceRecordColShop => '依頼先';

  @override
  String get serviceRecordColWork => '整備内容';

  @override
  String get serviceRecordFooter => 'オーナー自身の記録をもとにThrottleIQで作成';

  @override
  String serviceRecordGenerated(String date) {
    return '作成日：$date';
  }

  @override
  String get serviceRecordTitle => '整備記録簿';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '整備$count回',
    );
    return '$_temp0 · 合計$total';
  }

  @override
  String get serviceVisit => '整備';

  @override
  String get setLastDone => '前回の時期を設定';

  @override
  String get setLastDoneHelper => 'だいたいで大丈夫です。カウントダウンの起点になるだけです。';

  @override
  String setLastDoneTitle(String item) {
    return '$itemを前回行ったのはいつですか？';
  }

  @override
  String get setupCardBody =>
      '車種の整備スケジュールを選び、前回のオイル交換の時期を入れると、実際に合った整備の時期が表示されます。';

  @override
  String get setupCardTitle => 'メンテナンスを設定';

  @override
  String get setupLastOilQuestion => '前回のオイル交換はいつですか？';

  @override
  String get setupOilLabel => 'エンジンオイル';

  @override
  String get setupOilUnknown => 'わからない';

  @override
  String get setupOthersSame => 'ほかの項目もそのとき一緒に整備した';

  @override
  String get setupResetIntervals => 'すべての点検項目にこのスケジュールの間隔を使う';

  @override
  String get setupResetIntervalsHelper => '自分で編集した間隔も置き換えます。オフにすると編集した内容を残します。';

  @override
  String get setupRoadsLabel => 'よく走る道';

  @override
  String get setupSave => '保存してメンテナンスを見る';

  @override
  String get setupScheduleLabel => '整備スケジュール';

  @override
  String get setupTelemetryNote => '渋滞とブレーキはライドから測定します。設定でオフにできます。';

  @override
  String get setupTitle => 'メンテナンスの設定';

  @override
  String get shopKindAuthorized => '正規店';

  @override
  String get shopKindLocal => '街のバイク屋';

  @override
  String get shopKindSelf => '自分で整備';

  @override
  String get shopNameHint => '例：Rahim Motors、ACI 3S Mirpur';

  @override
  String get shopNameLabel => '場所';

  @override
  String get showAllItems => 'すべての項目を表示';

  @override
  String showMoreVisits(int count) {
    return 'さらに$count件表示';
  }

  @override
  String get showTrackedOnly => '管理中の項目だけ表示';

  @override
  String snoozedFor(int days) {
    return '$days日後にまた表示します。';
  }

  @override
  String get spendOil => 'エンジンオイル・フィルター';

  @override
  String get spendParts => 'その他の部品・作業';

  @override
  String get spendVisits => '整備（内訳なし）';

  @override
  String get spentLast12Months => '過去12か月の支出';

  @override
  String get statusUnknown => '不明';

  @override
  String get today => '今日';

  @override
  String get undo => '元に戻す';

  @override
  String get upNext => '次の整備';

  @override
  String get visitDetails => '整備の詳細';

  @override
  String get visitPickSomething => '行った整備を1つ以上選んでください。';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目を記録しました',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => '合計金額（任意）';

  @override
  String get visitUpdated => '整備記録を更新しました';

  @override
  String get warnDaysBefore => '何日前';

  @override
  String warnKmBefore(String unit) {
    return '何$unit前';
  }

  @override
  String get whatWasDone => '行った整備';

  @override
  String get odometerPhotoHelper => '写真に写っている数値を入力してください。';

  @override
  String get forumPulse => '新着';

  @override
  String get forumHubs => 'グループ';

  @override
  String get pulseFilterAll => 'すべて';

  @override
  String get pulseFilterMyBikes => '自分のバイク';

  @override
  String get pulseFilterHelp => '相談・修理';

  @override
  String get pulseFilterDiy => 'DIYガイド';

  @override
  String get pulseFilterMostVoted => '投票が多い順';

  @override
  String get pulseFilterSaved => '保存済み';

  @override
  String get pulseEmptyTitle => 'まだ静かなピットです';

  @override
  String get pulseEmptyBody => 'グループをいくつかフォローするか、ガレージにバイクを追加すると、最新の話題がここに届きます。';

  @override
  String get pulseExploreHubs => 'グループを探す';

  @override
  String get pulseNoPostsYet => 'あなたのグループにはまだ話題がありません。最初の1つを投稿しましょう！';

  @override
  String get pulseNoMatches => 'この条件に合う投稿はまだありません。';

  @override
  String get pulseNoSaved => '投稿のブックマークをタップすると、ここに保存されます。';

  @override
  String get savePost => '投稿を保存';

  @override
  String get unsavePost => '保存済みから外す';

  @override
  String get searchForumsHint => 'フォーラム、メーカー、ライダーを検索';

  @override
  String get startDiscussion => '話題を投稿';

  @override
  String get createRiderClub => 'クラブを作成';

  @override
  String get yourGarageHubs => 'あなたのガレージ';

  @override
  String get garageHubEmpty => 'ガレージにバイクを追加すると、オーナー限定のトラブル相談やチューニングの話題に参加できます。';

  @override
  String get openGarage => 'ガレージを開く';

  @override
  String get askOwners => 'オーナーに聞く';

  @override
  String get browseModelBoard => 'ボードを見る';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スレッド$count件',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'メーカー別パドック';

  @override
  String get openPaddock => 'パドックを開く';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ライダー$count人',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'トピック別ボード';

  @override
  String get communityClubs => 'ライダーズクラブ';

  @override
  String get clubMaintainerBadge => '管理人';

  @override
  String get boardWrenchBench => '整備ベンチ';

  @override
  String get boardWrenchBenchBlurb => 'メンテナンス、整備、DIY修理';

  @override
  String get boardSparkPlug => 'スパークプラグ広場';

  @override
  String get boardSparkPlugBlurb => '電装、バッテリー、ECUチューニング';

  @override
  String get boardApexLab => 'エイペックスラボ';

  @override
  String get boardApexLabBlurb => 'ライテク、サーキット走行会、コーナリング';

  @override
  String get boardTwoStroke => '2ストの煙';

  @override
  String get boardTwoStrokeBlurb => '旧車の2スト、キャブ、混合ガソリン';

  @override
  String get boardEngineRebuild => 'エンジンオーバーホール';

  @override
  String get boardEngineRebuildBlurb => '腰上、腰下、内燃機加工';

  @override
  String get boardOilReviews => 'オイルレビュー';

  @override
  String get boardOilReviewsBlurb => 'エンジンオイル、粘度、交換時期';

  @override
  String get boardDirtTrails => 'ダート＆林道';

  @override
  String get boardDirtTrailsBlurb => 'オフロードバイクと林道ツーリング';

  @override
  String get boardMileageLab => '燃費ラボ';

  @override
  String get boardMileageLabBlurb => '燃費をのばすコツと実燃費';

  @override
  String openBrandForumNamed(String brand) {
    return '「$brand」のメーカーフォーラムを開く';
  }

  @override
  String get forumPostTypeLabel => '投稿の種類';

  @override
  String get forumPostTypeTroubleshoot => 'トラブル相談';

  @override
  String get forumPostTypeDiyGuide => 'DIYガイド';

  @override
  String get forumPostTypeGearReview => '用品レビュー';

  @override
  String get forumPostTypeGeneral => '雑談・全般';

  @override
  String get forumTagSolved => '解決済み';

  @override
  String get forumTagHelpNeeded => 'ヘルプ求む';

  @override
  String get forumTagGuide => 'ガイド';

  @override
  String get forumTagGear => '用品';

  @override
  String get forumAttachMyBike => 'この投稿に自分のバイクを表示';

  @override
  String get forumNoBikeToAttach => 'ガレージにバイクを追加すると、投稿に表示できます。';

  @override
  String get forumAttachmentRide => 'ライドのまとめ';

  @override
  String get forumAttachmentMaintenance => '整備記録';

  @override
  String get forumRemoveAttachment => '添付を外す';

  @override
  String attachmentSharedFrom(String name) {
    return '$nameさん自身の記録から共有。';
  }

  @override
  String get forumAcceptedSolution => '解決策';

  @override
  String get forumAcceptSolution => '解決策にする';

  @override
  String get forumUnacceptSolution => '解決策から外す';

  @override
  String get forumMarkSolved => '解決済みにする';

  @override
  String get forumReopen => '未解決に戻す';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return '解決策を更新できませんでした：$e';
  }

  @override
  String get shareToForum => 'フォーラムに共有';

  @override
  String rideAttachmentTitle(String date) {
    return '$dateのライド';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return '写真を追加（$count/$max）';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '投稿$count件',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return '写真をアップロードできませんでした：$e';
  }

  @override
  String get chatTyping => '入力中…';

  @override
  String get signOutFailed => 'ログアウトできませんでした。もう一度お試しください。';

  @override
  String get deleteAccountFailed => 'アカウントを削除できませんでした。もう一度お試しください。';

  @override
  String get deleteAccountOffline => '接続がありません。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get updateRequiredTitle => 'アップデートが必要です';

  @override
  String get updateRequiredBody =>
      'このバージョンのThrottleIQは、サーバーに対応しなくなりました。使い続けるには最新バージョンをインストールしてください。';

  @override
  String get updateRequiredAction => '最新バージョンを入手';

  @override
  String get updateRequiredPlayAction => 'Google Playで更新';

  @override
  String get updateRequiredExportRides => 'ライドを書き出す';

  @override
  String get updateRequiredNoRidesToExport => 'このスマホには書き出せるライドがありません。';

  @override
  String get sideloadBlockedTitle => 'Google PlayからThrottleIQをインストールしてください';

  @override
  String get sideloadBlockedBody =>
      'このThrottleIQはGoogle Playからインストールされたものではないため（ダウンロードしたAPKや自分でビルドしたものなど）、サーバーに接続できません。Google Playからインストールするか、デモモードでお試しください。';

  @override
  String get sideloadBlockedPlayAction => 'Playストアを開く';

  @override
  String get sideloadBlockedTesting =>
      'お使いの端末でGoogle Playを利用できませんか？WhatsApp（01327045005）でお問い合わせください。';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsAppで問い合わせる';

  @override
  String get sideloadBlockedDemoAction => 'デモモードを試す';

  @override
  String get reauthRequiredTitle => '本人確認';

  @override
  String get reauthRequiredBody => '安全のため、アカウントを削除するにはパスワードを確認してください。';

  @override
  String get reauthWrongPassword => 'パスワードが違います。';

  @override
  String get reauthFailed => '本人確認ができませんでした。アカウントは削除されていません。';

  @override
  String get navGarageLabel => 'ガレージ';

  @override
  String get archiveAlsoDelete => '一緒に削除するもの（任意）：';

  @override
  String get archiveOptSharedRides => '共有したライド';

  @override
  String get archiveOptSharedRidesHint => 'このバイクのライドをコミュニティのフィードから削除します。';

  @override
  String get archiveOptMiles => '計算した走行距離';

  @override
  String get archiveOptMilesHint => 'このバイクの距離とライド回数をリセットします。ライドは履歴に残ります。';

  @override
  String get archiveOptServiceLogs => '整備記録';

  @override
  String get archiveOptServiceLogsHint => 'このバイクの整備履歴を削除します。';

  @override
  String get archiveOptPhotos => '写真';

  @override
  String get archiveOptPhotosHint => 'バイクの写真と整備のレシートを削除します。';

  @override
  String get archiveBikeConfirm => 'バイクをアーカイブ';

  @override
  String get bikeArchivedTitle => 'バイクをアーカイブしました';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bikeをアーカイブしました。3か月後の$dateに、このバイクとすべてのライド、記録が完全に削除されます。それまでは、アーカイブの解除、データのダウンロード、今すぐの削除ができます。';
  }

  @override
  String get downloadLocalCopy => 'データをダウンロード';

  @override
  String get deleteNowAction => '今すぐ削除';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '削除まで：あと$days日',
      zero: '削除まで：1日未満',
    );
    return '$_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return '書き出せませんでした：$error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      '共有したライドを削除できなかったため、バイクはアーカイブしていません。通信状況を確認して、もう一度お試しください。';

  @override
  String get badgeHowToEarn => '獲得方法';

  @override
  String badgeEarnedOn(String date) {
    return '$dateに獲得';
  }

  @override
  String get badgeEarnedStatus => '獲得済み';

  @override
  String get badgeLockedStatus => '未獲得';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'あと$remaining $unit';
  }

  @override
  String get badgeShareAction => '共有';

  @override
  String badgeShareText(String badge) {
    return 'ThrottleIQで「$badge」バッジを獲得しました。';
  }

  @override
  String get badgeViewDetails => 'タップで詳細を表示';

  @override
  String tourStepCounter(int current, int total) {
    return 'ステップ $current / $total';
  }

  @override
  String get tourBack => '戻る';

  @override
  String get tourNext => '次へ';

  @override
  String get tourFinish => '走り始める';

  @override
  String get tourShowMeLive => '実際の画面を見る';

  @override
  String get tourRecordTitle => '準備ができたら出発';

  @override
  String get tourRecordSubtitle => '「記録」タブがスタート地点です。バイクと走り方を選んだら出発。';

  @override
  String get tourRecordBikeTitle => '使用中のバイク';

  @override
  String get tourRecordBikeBody => '上のカードのバイクに、このライドが記録されます。タップすると切り替えられます。';

  @override
  String get tourRecordModeTitle => 'ソロかグループか';

  @override
  String get tourRecordModeBody =>
      'ひとりで走るか、グループライドを始めて仲間を招待したり参加コードを共有したりできます。';

  @override
  String get tourRecordStartTitle => '長押しでスタート';

  @override
  String get tourRecordStartBody => 'スタートのリングを長押しします。うっかり触ってもライドは始まりません。';

  @override
  String get tourCockpitTitle => 'ライブコックピット';

  @override
  String get tourCockpitSubtitle => 'スタートすると、ひと目で読めるコックピットに切り替わります。';

  @override
  String get tourCockpitLocation => '記録 › ライドを始める';

  @override
  String get tourCockpitGaugesTitle => '速度がひと目でわかる';

  @override
  String get tourCockpitGaugesBody =>
      '速度、距離、平均速度を大きく表示。ハンドルのスマホホルダーからも読めます。一時停止、再開、終了はいつでもできます。';

  @override
  String get tourCockpitShareTitle => '現在地をライブ共有';

  @override
  String get tourCockpitShareBody =>
      '家族にライブリンクを送ると、走っている様子を見てもらえます。ライドが終わると共有も止まります。';

  @override
  String get tourCockpitSafetyTitle => '走行アラート';

  @override
  String get tourCockpitSafetyBody =>
      '速度超過、急ブレーキ、疲労を知らせます。転倒や事故を検知したり、代わりに誰かへ連絡したりする機能はまだありません。';

  @override
  String get tourAutoTitle => '自動記録';

  @override
  String get tourAutoSubtitle => 'スタートを押し忘れても、ThrottleIQがライドに気づいて記録できます。';

  @override
  String get tourAutoLocation => 'ガレージ › 設定';

  @override
  String get tourAutoDetectTitle => '一度オンにするだけ';

  @override
  String get tourAutoDetectBody => '設定で「ライドを自動検出」をオンにすると、走り出したときに自動で記録が始まります。';

  @override
  String get tourAutoFilterTitle => '短い移動は除外';

  @override
  String get tourAutoFilterBody =>
      '徒歩やごく短い移動は除外します。バスや車での移動は記録されることがあります。削除すれば、その距離はバイクから差し引かれます。';

  @override
  String get tourAutoHistoryTitle => '検出結果を確認';

  @override
  String get tourAutoHistoryBody => '検出したライドはライド一覧に表示されます。開いて確認や削除ができます。';

  @override
  String get tourRidesTitle => '走りを数字で見る';

  @override
  String get tourRidesSubtitle => '「ライド」タブでは、毎回の走りが推移、スコア、バッジになります。';

  @override
  String get tourRidesScoreTitle => 'スコアとライダーランク';

  @override
  String get tourRidesScoreBody => 'スコアは走りのスムーズさを表します。ランクは走った距離で上がります。';

  @override
  String get tourRidesChartsTitle => '推移グラフ';

  @override
  String get tourRidesChartsBody =>
      '「分析」タブで距離や速度の推移を見られます。「履歴」で「すべてのライド」を開くと、並べ替えたり各ライドのまとめを見たりできます。';

  @override
  String get tourRidesBadgesTitle => 'バッジ';

  @override
  String get tourRidesBadgesBody =>
      '「これまでの道のり」の横にある自分の写真をタップすると、プロフィールが開きます。バッジはそこにあり、タップすると獲得条件がわかります。';

  @override
  String get tourGarageTitle => 'あなたのガレージ';

  @override
  String get tourGarageSubtitle => '持っているバイクごとに、ライド、距離、整備履歴をまとめます。';

  @override
  String get tourGarageActiveTitle => '使用中のバイクを選ぶ';

  @override
  String get tourGarageActiveBody => '新しいライドと距離は、使用中のバイクに記録されます。いつでも切り替えられます。';

  @override
  String get tourGarageDetailTitle => 'バイクのページ';

  @override
  String get tourGarageDetailBody =>
      'バイクをタップすると、点検項目、ガソリン、ライドをまとめたメンテナンスページが開きます。写真と仕様は⋮メニューから編集できます。';

  @override
  String get tourGarageArchiveTitle => '昔のバイクはアーカイブ';

  @override
  String get tourGarageArchiveBody =>
      'バイクを手放したらアーカイブしましょう。「アーカイブしたバイク」に90日間残り、その間は解除できます。';

  @override
  String get tourMaintenanceTitle => '整備を予定どおりに';

  @override
  String get tourMaintenanceSubtitle => '実際に走った距離をもとに、整備の時期をお知らせします。';

  @override
  String get tourMaintenanceLocation => 'ガレージ › メンテナンス';

  @override
  String get tourMaintenanceDueTitle => '整備の時期がひと目でわかる';

  @override
  String get tourMaintenanceDueBody => 'オイル、チェーン、ブレーキなど、次の整備までを色分けしてカウントダウン。';

  @override
  String get tourMaintenanceOdoTitle => 'オドメーターを合わせる';

  @override
  String get tourMaintenanceOdoBody => 'ときどきバイクの実際のオドメーターを入力すると、カウントダウンがずれません。';

  @override
  String get tourMaintenanceLogTitle => '整備を記録';

  @override
  String get tourMaintenanceLogBody => '行った整備を記録すると、カウントダウンが最初から始まります。';

  @override
  String get tourPlacesTitle => 'ライダーのスポット';

  @override
  String get tourPlacesSubtitle => '近くのガソリンスタンド、バイクショップ、パーツ店、たまり場を地図やリストで。';

  @override
  String get tourPlacesMapTitle => '地図と絞り込み';

  @override
  String get tourPlacesMapBody => 'カテゴリーで絞り込み、地図とリストを切り替え、行きたいスポットへの経路案内を開けます。';

  @override
  String get tourPlacesSavedTitle => '保存済みスポット';

  @override
  String get tourPlacesSavedBody =>
      '「すべて」の隣の「保存済み」をタップすると、ブックマークしたスポットが見られます。オフラインでも使えます。';

  @override
  String get tourPlacesAddTitle => 'スポットを追加';

  @override
  String get tourPlacesAddBody => 'いいバイク屋を知っていますか？追加や評価をして、ほかのライダーに教えましょう。';

  @override
  String get tourSocialTitle => '一緒に走ろう';

  @override
  String get tourSocialSubtitle => 'ライドの共有、仲間探し、バイク談義がひとつの場所で。';

  @override
  String get tourSocialFeedTitle => 'ライドのフィードとライダー';

  @override
  String get tourSocialFeedBody =>
      '共有されたライドを見たり、ライダーを探してフォローしたり、直接メッセージを送ったりできます。';

  @override
  String get tourSocialForumsTitle => 'フォーラム';

  @override
  String get tourSocialForumsBody => 'カスタム、トラブル、オフ会の話ができる車種別フォーラム。';

  @override
  String get tourSocialGroupTitle => 'グループライド';

  @override
  String get tourSocialGroupBody => 'ライブ地図を見ながらみんなで走れます。長押しでグループ全員に話せます。';

  @override
  String get tourProfileTitle => 'ライダープロフィール';

  @override
  String get tourProfileSubtitle => '統計、ガレージ、フォロワー、フォロー中が並ぶ、あなたの公開ページ。';

  @override
  String get tourProfileLocation => 'ガレージ › プロフィールを見る';

  @override
  String get tourProfileQrTitle => 'QRでフォロー';

  @override
  String get tourProfileQrBody =>
      'QRコードを見せれば、ツーリング仲間が読み取るだけであなたをフォローできます。相手のQRも読み取れます。';

  @override
  String get tourProfilePrivacyTitle => '見せる相手は自分で決める';

  @override
  String get tourProfilePrivacyBody => '「プロフィールを編集」で、プロフィールとバイクを見られる人を決められます。';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR医療情報カード';

  @override
  String get tourProfileSafeQrBody => '設定で、血液型と緊急連絡先を入れた、救急隊員などが読み取れるカードを作れます。';

  @override
  String get tourForumsFindTitle => '自分のバイクのフォーラムを探す';

  @override
  String get tourForumsFindBody =>
      '最初に最近の投稿が表示されます。少しスクロールすると、自分のバイクのフォーラム、メーカー、トピック別ボードがあります。車種やトピックでも検索できます。';

  @override
  String get tourForumsAskTitle => '聞く・答える';

  @override
  String get tourForumsAskBody =>
      '「投稿」をタップして、トラブルの相談、DIYガイド、用品レビューを投稿できます。解決につながった回答には「解決策」の印がつきます。';

  @override
  String get tourForumsBikeTitle => '自分のバイクを見せる';

  @override
  String get tourForumsBikeBody => '投稿にバイクや整備記録を添付すると、何に乗っているかが正確に伝わります。';

  @override
  String get tourGarageSubtitleNoTracking => '持っているバイクごとに、オドメーターと整備履歴をまとめます。';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'メンテナンスは使用中のバイクで開きます。いつでも切り替えられます。';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'バイクをタップすると、点検項目とガソリンをまとめたメンテナンスページが開きます。写真と仕様は⋮メニューから編集できます。';

  @override
  String get tourProfileSubtitleNoSocial => '統計とガレージが並ぶ、あなたの公開ページ。';

  @override
  String get fuelTitle => 'ガソリン';

  @override
  String get fuelLogTitle => '給油記録';

  @override
  String get fuelAddTitle => '給油を記録';

  @override
  String get fuelEditTitle => '給油記録を編集';

  @override
  String get fuelLitersLabel => 'リットル';

  @override
  String get fuelGallonsLabel => 'ガロン';

  @override
  String get fuelKmAgoLabel => '何km前に給油しましたか？（任意）';

  @override
  String get fuelMilesAgoLabel => '何マイル前に給油しましたか？（任意）';

  @override
  String get fuelKmAgoHint => '記録し忘れた場合は、給油後に走ったkmを入力すると、その分オドメーターを戻して記録します。';

  @override
  String get fuelMilesAgoHint =>
      '記録し忘れた場合は、給油後に走ったマイル数を入力すると、その分オドメーターを戻して記録します。';

  @override
  String get unitLitre => 'L';

  @override
  String get unitGallon => 'gal';

  @override
  String get unitKmPerLitre => 'km/L';

  @override
  String get unitMpg => 'mpg';

  @override
  String get unitMi => 'mi';

  @override
  String get unitMph => 'mph';

  @override
  String widgetServiceIn(String item, String when) {
    return '$item：あと$when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item：$when超過';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$itemの時期です';
  }

  @override
  String get widgetServiceFallback => '整備';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'データなし';

  @override
  String get widgetNoServiceData => '整備データなし';

  @override
  String get widgetNoBike => 'バイク未登録';

  @override
  String get widgetNoFuelData => '給油記録なし';

  @override
  String widgetStreakDays(int count) {
    return '$count日連続';
  }

  @override
  String get fuelTotalCostLabel => '支払額';

  @override
  String get fuelPricePerLiterLabel => '1リットルの価格';

  @override
  String get fuelPriceHint => 'リットル、支払額、1リットルの価格のうち2つを入力すると、残りは自動で計算します。';

  @override
  String get fuelPriceHintGallons => 'ガロン、支払額、1ガロンの価格のうち2つを入力すると、残りは自動で計算します。';

  @override
  String get fuelFullTankLabel => '満タン';

  @override
  String fuelFullTankHint(String unit) {
    return '$unitの計算に必要です。途中までの給油ならオフにしてください。';
  }

  @override
  String get fuelStationLabel => 'スタンド名（任意）';

  @override
  String get fuelSave => '給油を保存';

  @override
  String get fuelSaved => '給油を保存しました';

  @override
  String get fuelUpdated => '給油記録を更新しました';

  @override
  String get fuelSaveFailed => '給油を保存できませんでした。もう一度お試しください。';

  @override
  String get fuelDeleteTitle => 'この給油記録を削除しますか？';

  @override
  String get fuelDeleteBody => 'このスマホとバックアップから削除されます。';

  @override
  String get fuelDeleted => '給油記録を削除しました';

  @override
  String get fuelMoneyRequired => '支払額か1リットルの価格を入力してください';

  @override
  String get fuelMoneyRequiredGallons => '支払額か1ガロンの価格を入力してください';

  @override
  String get fuelOdometerBelowEarlier => '以前の給油時のオドメーターより小さい数値です';

  @override
  String get visitOdometerBelowEarlier =>
      '以前の整備時の数値より小さくなっています。メーターを交換した場合は、このまま保存できます。';

  @override
  String get fuelOdometerAboveLater => '後の給油時のオドメーターより大きい数値です';

  @override
  String get fuelEmptyTitle => '給油記録はまだありません';

  @override
  String fuelEmptyBody(String unit) {
    return '給油のたびに記録すると、実際の$unitとガソリン代がわかります。';
  }

  @override
  String get fuelPartial => '一部給油';

  @override
  String fuelAvgEfficiency(String unit) {
    return '平均$unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return '前回$unit';
  }

  @override
  String get fuelTotalSpent => 'ガソリン代';

  @override
  String get fuelTotalLiters => 'リットル';

  @override
  String fuelCostPerKm(String unit) {
    return '1 $unitの費用';
  }

  @override
  String get fuelAvgPrice => '平均価格/L';

  @override
  String get fuelAvgPriceGallon => '平均価格/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '給油$count回',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unitは、満タン給油を2回すると表示されます。';
  }

  @override
  String fuelCardNone(String unit) {
    return '給油記録はまだありません。記録すると$unitがわかります。';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return '平均$efficiency $unit · 前回の給油$date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return '前回の給油$date';
  }

  @override
  String get archiveOptFuelLogs => '給油記録';

  @override
  String get archiveOptFuelLogsHint => 'このバイクの給油履歴を削除します。';

  @override
  String get chartFuelSpend => '月ごとのガソリン代';

  @override
  String get chartFuelEfficiency => '燃費';

  @override
  String get chartFuelCostPerKm => '1 kmのガソリン代';

  @override
  String get chartFuelGallons => '月ごとの給油量（ガロン）';

  @override
  String get chartFuelLiters => '月ごとの給油量（L）';

  @override
  String get fuelChartEmptyHint => '給油を記録すると表示されます';

  @override
  String get analyticsColMonth => '月';

  @override
  String get analyticsColFillUps => '給油';

  @override
  String get analyticsColDistance => '距離';

  @override
  String insightPeakMonth(String value, String month) {
    return '最高は$monthの$valueでした。';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '満タン間$count区間',
    );
    return '$_temp0の平均は$valueです。';
  }

  @override
  String get insightFuelNeedFullFills => '計算するには、満タン給油を2回記録してください。';

  @override
  String get oemGuideTitle => '記録を途切れさせない';

  @override
  String oemGuideIntro(String brand) {
    return '$brandのスマホは、バッテリーを節約するためにバックグラウンドのアプリを終了します。そのためライドの記録が途中で切れることがあります。次の3つの設定を一度だけ変更してください。';
  }

  @override
  String get oemGuideStepAutostart =>
      'ThrottleIQの「自動起動」（Autostart、バックグラウンド起動などの名前の場合もあります）をオンにします。';

  @override
  String get oemGuideOpenAutostart => '自動起動の設定を開く';

  @override
  String get oemGuideStepBattery =>
      'ThrottleIQのアプリ情報で、バッテリーを「制限なし」または「バックグラウンドでの動作を許可」にします。';

  @override
  String get oemGuideStepLock =>
      '最近使ったアプリの画面でThrottleIQをロックします（カードを長押しするか下に引く）。まとめて消去しても終了しなくなります。';

  @override
  String oemGuideMoreHelp(String brand) {
    return '$brandのスマホ向けの詳しい手順';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '$brandでライドの記録が途切れますか？';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return '$brandのスマホは、バッテリー節約のためライド中にThrottleIQを終了することがあります。3つの設定で防げます。1分ほどで終わります。';
  }

  @override
  String get oemGuideShowMe => '手順を見る';

  @override
  String get oemGuideStepSleepingApps =>
      '「バッテリー」（デバイスケア）→「バックグラウンドでの使用を制限」で、「スリープ状態のアプリ」と「ディープスリープ中のアプリ」からThrottleIQを外します。';

  @override
  String get oemGuideOpenBatterySettings => 'バッテリーの設定を開く';

  @override
  String get oemGuideSettingsTitle => 'ライドの記録が止まりますか？';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return '$brandのスマホで記録を続けるためのバッテリー設定';
  }

  @override
  String get oemGuideIntroGeneric =>
      'バッテリーを節約するために、バックグラウンドのアプリを終了するスマホがあります。そのためライドの記録が途中で切れることがあります。何度も起きる場合は、次の3つの設定を一度だけ変更してください。';

  @override
  String get oemGuideMoreHelpGeneric => 'ほかのスマホ向けの詳しい手順';

  @override
  String get oemGuideSettingsSubtitleGeneric => '記録を続けるためのバッテリー設定';

  @override
  String get yourThrottleIqSection => '自分用のThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      '使うものだけ残しましょう。オフにした機能は表示されなくなり、その機能によるデータ収集も止まります。何も削除されないので、いつでもオンに戻せます。';

  @override
  String get communityFieldLabel => 'コミュニティ';

  @override
  String get communityFullLabel => 'すべて';

  @override
  String get communityFullDescription => 'ライド・ライダー・フォーラム';

  @override
  String get communityForumsLabel => 'フォーラムのみ';

  @override
  String get communityForumsDescription => 'フィードとライダーは非表示';

  @override
  String get communityOffLabel => 'オフ';

  @override
  String get communityOffDescription => 'コミュニティなし';

  @override
  String get placesModuleTitle => 'スポットとルート';

  @override
  String get placesModuleSubtitle => 'ガソリンスタンド、バイクショップ、検問、保存したルート';

  @override
  String get rideTrackingModuleTitle => 'ライドの記録';

  @override
  String get rideTrackingModuleSubtitle =>
      '走行の記録、ライドの分析、オドメーターの自動更新。位置情報を使います。';

  @override
  String get moduleKeepOnAction => 'オンのままにする';

  @override
  String get moduleTurnOffAction => 'オフにする';

  @override
  String get communityForumsOnlyWarningTitle => 'ライドとライダーを非表示にしますか？';

  @override
  String get communityForumsOnlyWarningBody =>
      'ほかの人が共有したライドは表示されず、フォロー、メッセージ、グループライドも使えなくなります。通行止めを最初に教えてくれるのは、同じ道を走るライダーであることが多いものです。';

  @override
  String get communityOffWarningTitle => 'コミュニティをオフにしますか？';

  @override
  String get communityOffWarningBody =>
      'フォーラムも使えなくなります。同じバイクのオーナーが質問に答えたり、直し方を教え合ったりする場所です。すでに投稿した内容はそのまま残ります。';

  @override
  String get placesOffWarningTitle => 'スポットをオフにしますか？';

  @override
  String get placesOffWarningBody =>
      'ライダーが追加したスポットやOpenStreetMapのスポット（ガソリンスタンド、バイクショップ、検問、オービス）と、保存したルートが表示されなくなります。';

  @override
  String get rideTrackingOffWarningTitle => 'ライドの記録をオフにしますか？';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQは位置情報を使わなくなります。ライドの記録、分析、移動の検出がオフになり、整備リマインダーは入力したオドメーターの数値だけで計算します。これまでのライドは残ります。';

  @override
  String get rideTrackingOffDuringRide => 'ライドの記録をオフにする前に、今のライドを終了してください。';

  @override
  String get modulesUpdatedSnack => '完了しました。使うものだけがタブに表示されます。';

  @override
  String get simpleRidesWeekTitle => '過去7日間';

  @override
  String get simpleRidesListTitle => 'あなたのライド';

  @override
  String get simpleRidesFuel => 'ガソリン代（推定）';

  @override
  String simpleRidesWeekSemantics(String days) {
    return '過去7日間の1日ごとの走行キロ数：$days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'ガソリン代 約$amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes分';
  }

  @override
  String get simpleRidesEmptyTitle => 'ライドはまだありません';

  @override
  String get simpleRidesEmptyBody => 'ライドを始めると、距離、時間、ガソリン代がここに表示されます。';

  @override
  String get simpleRidesStartRide => 'ライドを始める';

  @override
  String get simpleRidesNoBikeTitle => '先にバイクを追加してください';

  @override
  String get simpleRidesNoBikeBody => 'ライドはバイクごとに保存されます。始めるにはバイクを追加してください。';

  @override
  String get simpleRidesAddBike => 'バイクを追加';

  @override
  String get simpleRidesDistance => '距離';

  @override
  String get simpleRidesTime => '時間';

  @override
  String get simpleRidesTopSpeed => '最高速度';

  @override
  String get simpleRidesAvgSpeed => '平均速度';

  @override
  String get simpleRidesNotFound => 'このライドはこのスマホにありません。';

  @override
  String get simpleBikeChecksTitle => 'メンテナンス';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => '完了';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目は問題なし',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      '点検項目がまだありません。それぞれ前回いつ整備したかを入れると、時期が来たらお知らせします。';

  @override
  String get simpleBikeSetupAction => 'メンテナンスを設定';

  @override
  String get simpleBikeFuelTitle => '給油履歴';

  @override
  String get simpleBikeFuelEmpty => '給油記録はまだありません。';

  @override
  String get simpleBikeAddFuel => '給油を追加';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => '近くを探す';

  @override
  String get simpleBikeNearbyAction => '近くのスタンドとバイクショップを探す';

  @override
  String get simpleBikeNearbyFuel => 'ガソリンスタンド';

  @override
  String get simpleBikeNearbyGarage => 'バイクショップ';

  @override
  String simpleBikeNearbyNone(String distance) {
    return '$distance以内には見つかりません。';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit先';
  }

  @override
  String get simpleBikeNoBikeTitle => '先にバイクを追加してください';

  @override
  String get simpleBikeNoBikeBody => '点検項目、ガソリン、書類がここに表示されます。';

  @override
  String get simpleBikeAddBike => 'バイクを追加';

  @override
  String get simpleModeTitle => 'シンプルモード';

  @override
  String get simpleModeSubtitle =>
      '大きなボタンとわかりやすい数字の、基本機能だけの画面です。オフにすれば、いつでもすべての機能に戻せます。';

  @override
  String get simpleModeOnTitle => 'シンプルモードに切り替えますか？';

  @override
  String get simpleModeOnBody =>
      '基本機能だけが表示されます。フォーラム、チャット、ライドのフィード、スポット、ルート、詳しい統計は非表示になりますが、削除はされません。設定でいつでもオフにして元に戻せます。';

  @override
  String get simpleModeOnAction => 'シンプルに切り替え';

  @override
  String get simpleModeNavHome => 'ホーム';

  @override
  String get simpleModeNavBike => 'バイク';

  @override
  String get simpleModeOffSnack => 'すべての機能に戻りました。';

  @override
  String get simpleModeCommunityPeople =>
      'シンプルモードでも「ライダー」は使えます。ライダーを探してフォローできます。フォーラム、チャット、ライドのフィードは非表示です。';

  @override
  String get simpleModeCommunityHidden => 'シンプルモードではコミュニティは非表示です。';

  @override
  String get simpleHomeOpenRide => 'ライド中：開く';

  @override
  String get simpleHomeNoBike => 'バイクを追加すると、ライド、ガソリン、整備をまとめて見られます。';

  @override
  String get simpleHomeNoFuel => '給油記録はまだありません。次の給油を追加すると、ガソリン代と燃費がわかります。';

  @override
  String get simpleHomeThisMonth => '今月';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit走行';
  }

  @override
  String get simpleHomeFuelSpent => 'ガソリン代';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return '燃費 $kmpl $unit · 良好';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return '燃費 $kmpl $unit · まずまず';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return '燃費 $kmpl $unit · いつもより低め';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'ふだんの燃費：$kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough => '燃費：データがまだ足りません。満タン給油を2回すると表示されます。';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return '燃費 $kmpl $unit · あと1回の満タン給油で判定できます';
  }

  @override
  String get simpleHomeHelp => '緊急';

  @override
  String get simpleHomeHelpTitle => '緊急';

  @override
  String get simpleHomeHelpBody =>
      '家族の連絡先に電話するか、現在地をSMSで送れます。メッセージアプリで送信を押すまで、何も送られません。';

  @override
  String get simpleHomeSendLocation => '現在地を送る';

  @override
  String simpleHomeLocationSms(String link) {
    return '助けてください。ここにいます：$link';
  }

  @override
  String get simpleHomeLocationFailed =>
      '現在地を取得できませんでした。位置情報がオンか確認して、もう一度お試しください。';

  @override
  String get simpleHomeSmsFailed => 'メッセージアプリを開けませんでした。';

  @override
  String get simpleHomeNoContacts => '家族の連絡先はまだ追加されていません。';

  @override
  String get simpleHomeAddContact => '家族の連絡先を追加';

  @override
  String get simpleHomeContactsFailed =>
      '家族の連絡先を読み込めませんでした。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get manualOdometerHint =>
      'ライドを記録していないので、整備の時期がずれないように、ときどき数値を更新してください。';

  @override
  String get phonePlacementLabel => 'スマホ';

  @override
  String get phonePlacementMount => 'ホルダー';

  @override
  String get phonePlacementPocket => 'ポケット';

  @override
  String get phonePlacementBag => 'バッグ';

  @override
  String get phonePlacementHint => '転倒と段差の揺れを見分ける手がかりになります。';

  @override
  String impactQuestionTitle(String time) {
    return '$timeに転倒した可能性';
  }

  @override
  String get impactQuestionBody => 'スマホが強い衝撃を受けたあと、動かなくなりました。転倒しましたか？';

  @override
  String get impactAnswerYes => 'はい、転倒しました';

  @override
  String get impactAnswerPhoneFell => 'いいえ、スマホが落ちました';

  @override
  String get impactAnswerBump => 'いいえ、段差などの揺れです';

  @override
  String get impactAnswerJump => 'いいえ、ジャンプか着地です';

  @override
  String get rideTerrainOffRoad => 'オフロード';

  @override
  String get rideTerrainTooltip => 'オフロードモード：ジャンプの着地を転倒として扱いません';

  @override
  String get impactAnswerHardStop => 'いいえ、急ブレーキです';

  @override
  String get impactAnswerUnsure => 'わからない';

  @override
  String get impactFollowUpTitle => 'ご無事でよかったです。アプリの改善のため、2つだけ教えてください：';

  @override
  String get impactSeverityLabel => 'けがの程度は？';

  @override
  String get impactSeverityNone => 'けがなし';

  @override
  String get impactSeverityMinor => '軽いけが';

  @override
  String get impactSeverityMedical => '治療が必要だった';

  @override
  String get impactSurfaceLabel => '路面';

  @override
  String get surfacePaved => '舗装路';

  @override
  String get surfaceBroken => '荒れた舗装';

  @override
  String get surfaceDirt => '土';

  @override
  String get surfaceGravel => '砂利';

  @override
  String get surfaceWet => 'ウェット';

  @override
  String get surfaceRailCrossing => '踏切';

  @override
  String get surfaceSpeedBump => '段差';

  @override
  String get impactSaveAnswer => '保存';

  @override
  String get impactThanks => 'ありがとうございます。改善に役立てます。';

  @override
  String get reportCrashAction => '転倒や事故を報告';

  @override
  String get reportCrashTitle => 'いつ起きましたか？';

  @override
  String get reportCrashBody => '転倒した時点までスライドしてください。アプリが見逃した転倒を学ぶのに役立ちます。';

  @override
  String get reportCrashSaved => '報告しました。ありがとうございます。';

  @override
  String get crashResearchTitle => '転倒検知の改善に協力';

  @override
  String get crashResearchDesc =>
      '転倒についての回答と、その前後のセンサーの値を共有します。名前や正確な位置は含みません（約1 kmの範囲のエリアのみ）。初期設定はオフです。';

  @override
  String get editRide => 'ライドを編集';

  @override
  String get seeMore => 'もっと見る';

  @override
  String get deleteRide => 'ライドを削除';

  @override
  String get deleteSharedPostBody =>
      '削除されるのは共有した投稿だけです。ライドのデータは履歴に残ります。\n\nこのライドのすべてを削除するには、「ライド」→「履歴」→ 該当のライド →「削除」に進んでください。';

  @override
  String get deleteRideConfirmTitle => 'このライドを削除しますか？';

  @override
  String get deleteRideConfirmBody =>
      'このライドと、そのルートと統計を履歴から完全に削除します。共有した投稿がある場合は、それも削除されます。この操作は取り消せません。';

  @override
  String couldNotSaveChanges(Object e) {
    return '変更を保存できませんでした：$e';
  }

  @override
  String get rideActionsTooltip => 'ライドの操作';

  @override
  String get copCheckpointHere => 'ここで検問';

  @override
  String get parkingPinHere => '駐車位置';

  @override
  String get batterySaver => 'バッテリー節約';

  @override
  String get minimizeRide => '最小化';

  @override
  String get checkpointExpiresInDay => '24時間で消える';

  @override
  String get checkpointPermanent => '常設';

  @override
  String get checkpointSaved => '検問を保存しました';

  @override
  String get checkpointSaveFailed => '検問を保存できませんでした';

  @override
  String get noGpsFixYet => 'GPSをまだ測位できていません';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'ライド記録中 · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'ライド一時停止中 · $distance · $duration';
  }

  @override
  String get directionsToBike => 'バイクまでの経路';

  @override
  String placeReportedAt(String time) {
    return '$timeに報告';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'あと$hours時間で消えます';
  }

  @override
  String get placeReportExpired => '期限切れ';

  @override
  String get placesCacheTitle => 'オフラインのスポット';

  @override
  String get placesCacheSubtitle =>
      'ライド中にこのスマホへ保存した、ガソリンスタンドやバイクショップなどのスポットです。通信なしで表示できます。';

  @override
  String get placesCacheClear => '消去';

  @override
  String get placesCacheCleared => '保存したスポットを消去しました';

  @override
  String get placesCacheClearFailed => '保存したスポットを消去できませんでした';

  @override
  String get forumShare => '共有';

  @override
  String get forumShareToGroupsTitle => 'グループに共有';

  @override
  String forumShareAllRidersNote(int max) {
    return 'すべての投稿は「全ライダー」に表示されます。さらに$maxグループまで選べます。';
  }

  @override
  String get allRidersGroup => '全ライダー';

  @override
  String get allRidersGroupSubtitle => '全グループの投稿をまとめて表示';

  @override
  String get noticeBoard => 'ThrottleIQ お知らせ掲示板';

  @override
  String get noticeBoardSubtitle => 'ThrottleIQチームからの公式のお知らせ';

  @override
  String get pinnedNotice => '固定のお知らせ';

  @override
  String get waitingToUpload => 'アップロード待ち';

  @override
  String get forumShareYourGroups => 'あなたのグループ';

  @override
  String forumShareCount(int count, int max) {
    return '$count / $maxグループ';
  }

  @override
  String get advancedSettingsTitle => '詳細設定';

  @override
  String get advancedSettingsSubtitle => 'アプリの機能、オフラインデータ、研究協力、Indriyoミラー';

  @override
  String get indriyoSection => 'Indriyoミラー';

  @override
  String get indriyoDescription =>
      'Indriyoのリアカメラとペアリングすると、ライド中に後方をミラー表示できます。警告は出しません。';

  @override
  String get indriyoEnableTitle => 'Indriyoを使う';

  @override
  String get indriyoEnableSubtitle => '走行画面にミラーボタンを追加します';

  @override
  String get indriyoPairingSteps =>
      '1. Indriyoのカメラの電源を入れます。\n2. スマホのWi-Fi設定で、カメラのWi-Fiに接続します。\n3. 「接続をテスト」をタップします。';

  @override
  String get indriyoStreamUrlLabel => 'カメラ映像のアドレス';

  @override
  String get indriyoTestConnection => '接続をテスト';

  @override
  String get indriyoTesting => 'テスト中…';

  @override
  String get indriyoConnected => 'カメラが見つかりました。Indriyoとペアリングしました。';

  @override
  String get indriyoNotConnected =>
      'カメラに接続できませんでした。カメラのWi-Fiにつながっているか、アドレスが正しいかを確認してください。';

  @override
  String get indriyoInvalidUrl => 'http://またはhttps://で始まるアドレスを入力してください';

  @override
  String get indriyoSimulationTitle => 'デモモード';

  @override
  String get indriyoSimulationSubtitle =>
      'カメラの代わりに、架空の交通と警告を表示します。ミラーを試すためだけのものです。';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => '1マイルのガソリン代';

  @override
  String emergencyContactsLimitReached(int max) {
    return '緊急連絡先は$max件までです。追加するには1件削除してください。';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name、進行中のグループライド、$count人が走行中。開く';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '$nameさんのライドに参加しますか？';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return '参加すると、グループの地図を開いている間、$nameさんとこのライドの全員にあなたの現在地が共有されます。知っているライダーのライドにだけ参加してください。あなた自身のライドの記録も始まります。';
  }

  @override
  String get groupRideShareLocationTitle => '現在地をライブ共有しますか？';

  @override
  String get groupRideShareLocationBody =>
      'この地図を開いている間、主催者を含むこのライドの全員に、あなたの居場所が見えます。共有しなくても、グループの位置は見られます。';

  @override
  String get groupRideNotSharingLocation =>
      '現在地を共有していないため、グループにはあなたの位置が見えません。あなたからは見えます。';

  @override
  String followLinkConfirmTitle(String name) {
    return '$nameさんをフォローしますか？';
  }

  @override
  String get followLinkConfirmBody =>
      '知っているライダーだけをフォローしてください。相手もあなたをフォローすると、相互フォロー向けに公開しているライドやプロフィールの詳細が相手に見えるようになります。';

  @override
  String get followLinkUnavailable =>
      'このライダーのプロフィールを読み込めなかったため、フォローしていません。通信状況を確認するか、検索で探してください。';

  @override
  String get maintRecordsTitle => '履歴・費用・書類';

  @override
  String get themeSection => 'テーマ';

  @override
  String get themeDescription => 'アプリ全体の色、文字、角の形。';

  @override
  String get themeDarkClassicLabel => 'ダーククラシック';

  @override
  String get themeNeoWhiteLabel => 'ネオホワイト';

  @override
  String get themeNeoDarkLabel => 'ネオダーク';

  @override
  String get themeRetroWhiteLabel => 'レトロホワイト';

  @override
  String get themeWhiteEditorialLabel => 'ホワイトエディトリアル';

  @override
  String get batchExportTitle => 'ライドをまとめて書き出す';

  @override
  String get batchExportSubtitle => '複数のライドを1つのGPXと1つのJSONに。表計算やAI向け';

  @override
  String get batchExportAllBikes => 'すべてのバイク';

  @override
  String get batchExportAnyDate => '全期間';

  @override
  String get batchExportMinKm => '最小km';

  @override
  String get batchExportMaxKm => '最大km';

  @override
  String get batchExportAction => '書き出す';

  @override
  String get batchExportNoRides => '条件に合う終了済みのライドがありません';

  @override
  String get forumsFeedEmpty => '投稿はまだありません。「投稿」をタップして始めましょう！';

  @override
  String get boardBrands => 'メーカー';

  @override
  String get forumPostButton => '投稿';

  @override
  String get forumPostTypeOthers => 'その他';

  @override
  String get forumTopicSearchHint => 'トピックを検索（例：Yamaha、オイル）';

  @override
  String get forumSuggested => 'おすすめ';

  @override
  String get forumEveryPostInFeed => 'トピックの有無にかかわらず、すべての投稿がフォーラムのフィードに表示されます。';

  @override
  String forumTopicsLabel(int max) {
    return 'トピック（$max個まで）';
  }

  @override
  String get goalsTitle => 'ThrottleIQで何をしたいですか？';

  @override
  String get goalsSubtitle => '必要なものを選んでください。ほかはあとからオンにできます。';

  @override
  String get goalTracking => 'ライドを記録する';

  @override
  String get goalTrackingDesc => 'ライドの自動記録、統計、上達のヒント';

  @override
  String get goalMaintenance => 'メンテナンスと維持費';

  @override
  String get goalMaintenanceDesc => '整備リマインダー、ガソリン、毎日の費用';

  @override
  String get goalFamily => '家族にライドをライブ共有';

  @override
  String get goalFamilyDesc => '「設定」>「詳細設定」でパスワードを決めると、居場所がわかるリンクを使えます';

  @override
  String get goalConnect => 'ライダーとつながる';

  @override
  String get goalConnectDesc => 'ライドのフィード、チャット、グループライド';

  @override
  String get goalHelp => 'バイクの困りごとを相談';

  @override
  String get goalHelpDesc => 'フォーラムで質問や回答';

  @override
  String get goalLocal => '近くのショップとスタンドを評価';

  @override
  String get goalLocalDesc => '近くのスポットを見て評価';

  @override
  String get goalAlwaysIncluded => '常に利用可';

  @override
  String get goalsFootnote => '何も削除されません。「設定 → 詳細設定」でいつでも変更できます。';

  @override
  String get goalsContinue => '続ける';

  @override
  String get goalsContinueMaintenanceOnly => 'メンテナンスだけで続ける';

  @override
  String get offerTitle1 => 'ThrottleIQをもっと使いませんか？';

  @override
  String get offerTitle2 => 'まだ身軽に使いますか？';

  @override
  String get offerBody => '次の機能はオフです。オンにしたいものを選んでください。';

  @override
  String get offerTurnOn => 'オンにする';

  @override
  String get offerNotNow => 'あとで';

  @override
  String get offerRemindWeek => '1週間後に知らせる';

  @override
  String get offerDontAskAgain => '今後は確認しない';

  @override
  String odometerCheckQuestion(String reading) {
    return 'オドメーターは$readingで合っていますか？';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return '前回の確認以降に自動検出した$deltaを含みます';
  }

  @override
  String get odometerCheckPromptHint => '整備のカウントダウンがずれないように、バイクの数値を確認してください。';

  @override
  String get odometerCheckYesRight => '合っています';

  @override
  String get odometerCheckFixIt => '直す';

  @override
  String get odometerCheckNotNow => 'あとで';

  @override
  String get odometerConfirmedToast => 'オドメーターを確認しました';

  @override
  String get spendOther => 'その他（メモとやること）';

  @override
  String get serviceRecordOther => 'その他';

  @override
  String get bikeNotesTitle => 'メモ';

  @override
  String get bikeNotesAll => 'すべてのメモ';

  @override
  String get bikeNotesCardEmpty => 'このバイクのメモややることを書いておきましょう。';

  @override
  String get bikeNotesEmpty => 'まだ何もありません。';

  @override
  String get bikeNotesNote => 'メモ';

  @override
  String get bikeNotesTodo => 'やること';

  @override
  String get bikeNotesTextHint => '何を覚えておきますか？';

  @override
  String bikeNotesCostHint(String currency) {
    return '費用（$currency、任意）';
  }

  @override
  String get bikeNotesPin => 'メンテナンスページに固定';

  @override
  String get bikeNotesAdd => '追加';

  @override
  String get bikeNotesSave => '保存';

  @override
  String get bikeNotesDelete => '削除';

  @override
  String get odometerMi => 'オドメーター（mi） *';

  @override
  String odometerCurrentChip(String value) {
    return '現在（$value）';
  }

  @override
  String get snoozeThreeDays => '3日後';

  @override
  String get snoozeOneWeek => '1週間後';

  @override
  String snoozeAfterDistance(String distance) {
    return '$distance走ったら';
  }

  @override
  String snoozedForDistance(String distance) {
    return '$distance走ったらまた表示します。';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return '$brandのマニュアル（$region）';
  }

  @override
  String get maintAdaptEstimate => '推定：ほこりやストップ＆ゴーに応じて間隔を短くします。マニュアルの値ではありません';

  @override
  String get ridesOnThisBike => 'このバイクのライド';

  @override
  String get setupHistoryLabel => 'ほかにわかることは？';

  @override
  String get setupHistoryHelper =>
      '整備したばかりなら空欄のままにしてください。わからない項目は、要確認として一覧に表示します。';

  @override
  String get setupHistoryDone => '以前に実施';

  @override
  String get setupHistoryNotFitted => 'このバイクにはない';

  @override
  String get leanGaugesAction => 'バンク角・Gメーター';

  @override
  String get voiceCoachSubtitle => '走行中に音声で警告';

  @override
  String get voiceCoachOverspeed => '速度超過（上の制限速度で）';

  @override
  String get voiceCoachLean => 'バンク角';

  @override
  String get voiceCoachFatigue => '疲労：休憩の時間';

  @override
  String get voiceCoachAction => '音声コーチ';

  @override
  String get lapTimerAction => 'ラップタイマー（ここがライン）';

  @override
  String get leanEstimateLabel => 'バンク角（推定）';

  @override
  String get gForceLabel => 'Gフォース';

  @override
  String get gForcePeakLabel => '最大G';

  @override
  String get lapWaiting => 'ラップタイマー：この地点をもう一度通過すると1周になります';

  @override
  String lapStatus(int count, String last, String best) {
    return 'ラップ$count · 前回$last · ベスト$best';
  }

  @override
  String get coachOverspeed => '速度超過です。スピードを落としてください。';

  @override
  String get coachTakeABreak => '長く走っています。休憩してください。';

  @override
  String coachLeanMilestone(int deg) {
    return 'バンク角$deg度。';
  }

  @override
  String get leanLeftShort => '左';

  @override
  String get leanRightShort => '右';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'バンク角 $side$deg° · $g g';
  }

  @override
  String get analysisCorneringTitle => 'コーナリングとG';

  @override
  String get analysisMaxLean => '最大バンク角（推定）';

  @override
  String get analysisLeanLeftRight => 'バンク角 左 / 右';

  @override
  String get analysisPeakLateral => '最大コーナリング';

  @override
  String get analysisPeakBrake => '最大ブレーキ';

  @override
  String get analysisPeakAccel => '最大加速';

  @override
  String get analysisSpeedMixTitle => '速度の内訳（時間 · 距離）';

  @override
  String get speedBandStopped => '停止（5 km/h未満）';

  @override
  String get speedBandStoppedMph => '停止（3 mph未満）';

  @override
  String speedBandUrban(int from, int to) {
    return '市街地（$from～$to）';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return '速め（$from～$to）';
  }

  @override
  String speedBandHighway(int from) {
    return '高速（$from以上）';
  }

  @override
  String get analysisCornersTitle => 'コーナー（推定）';

  @override
  String get analysisCornersTotal => 'コーナー数';

  @override
  String get analysisCornersLeftRight => '左 / 右';

  @override
  String analysisCornersPerKm(String unit) {
    return '1 $unitあたりのコーナー数';
  }

  @override
  String get analysisLeaningShare => '走行中にバンクしていた割合';

  @override
  String get analysisLongestTurn => '最長コーナー';

  @override
  String get analysisTrailBrake => 'バンク中の急ブレーキ';

  @override
  String get analysisSkillsTitle => 'ライディングスキル（推定）';

  @override
  String get skillBraking => 'ブレーキ';

  @override
  String get skillThrottle => 'アクセル';

  @override
  String get skillCornering => 'バランス';

  @override
  String get skillPace => '安定感';

  @override
  String get skillSpeed => '速度の自制';

  @override
  String analysisPer100Title(String unit) {
    return '100 $unitあたりの回数';
  }

  @override
  String get analysisClimbTitle => '上り';

  @override
  String get analysisMaxGrade => '最大勾配';

  @override
  String get analysisClimbRate => '上昇ペース';

  @override
  String get analysisJamCostTitle => '渋滞の費用（推定）';

  @override
  String get analysisJamFuel => '停止中に使ったガソリン';

  @override
  String get analysisJamMoney => '費用';

  @override
  String get chartLeanBalance => '左右のバンク角バランス';

  @override
  String get chartSpeedByHour => '出発時刻別の走行速度';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'いちばん速いのは$fast出発、いちばん遅いのは$slow出発です';
  }

  @override
  String get chartHarshPer100Km => '100 kmあたりの急操作';

  @override
  String get sensorCheckAction => 'センサーを確認';

  @override
  String sensorCheckScore(int score) {
    return 'センサーの状態 $score/100';
  }

  @override
  String get sensorCheckNoGps => 'GPSを測位できません。位置情報の許可を確認し、屋外でお試しください。';

  @override
  String sensorCheckGps(int meters) {
    return 'GPSの精度は$meters mです';
  }

  @override
  String get sensorCheckImuOk => 'モーションセンサーは正常です';

  @override
  String get sensorCheckImuMissing => 'モーションセンサーの値を取得できません';

  @override
  String get sensorCheckBatteryOk => 'バッテリー設定はバックグラウンド記録を許可しています';

  @override
  String get sensorCheckBatteryLimited => 'バッテリーの最適化により、バックグラウンド記録が止まることがあります';

  @override
  String get exportKmlAction => 'KML（Google Earth）';

  @override
  String get exportPdfAction => 'PDFレポート';

  @override
  String get rideReportTitle => 'ThrottleIQ ライドレポート';

  @override
  String get recordingPreciseLocationOff =>
      '正確な位置情報がオフです。ライドを記録するには、設定でオンにしてください。';

  @override
  String get autoTrackingChannelName => 'ライドの記録';

  @override
  String get autoTrackingChannelDesc =>
      'ThrottleIQがライドを記録しているとき、またはライドの検出を待っているときに表示します。';

  @override
  String get autoTrackingWatchingNotification => 'ライドの検出を待っています';

  @override
  String get indriyoNoSignal => 'カメラ信号なし';

  @override
  String get indriyoMirrorOnly => 'ミラー表示のみ・警告なし';

  @override
  String statsShareGetApp(String link) {
    return 'ThrottleIQを入手：$link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$nameさんをこのライドから外しますか？';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'グループの位置が見えなくなり、コードを使ってこのライドに再参加することもできなくなります。';

  @override
  String get groupRideEndForAllTitle => '全員のグループライドを終了しますか？';

  @override
  String get groupRideEndForAllBody =>
      'このライドはあなたが始めたため、抜けるとグループ全員のライドが終了し、ライドコードも使えなくなります。あなた自身のライドの記録は続きます。';

  @override
  String notifFollowedYou(String name) {
    return '$nameさんがあなたをフォローしました';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$nameさんから一緒に走ろうと招待が届きました';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$nameさんがあなたのライドに参加しました';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count人が走行中';
  }

  @override
  String get deleteReplyQuestion => '返信を削除しますか？';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '返信$count件',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'スポットを追加しました';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$numberに電話（緊急）';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return '助けてください。$minutes分前の、最後にわかっている居場所です：$link';
  }

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get privacyPolicySubtitle => '保存するデータ、見られる人、削除の方法';

  @override
  String get byContinuingYouAgree => '続けると、コミュニティルールとプライバシーポリシーに同意したことになります。';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String passwordResetSent(String email) {
    return '$emailのアカウントがある場合は、パスワード再設定用のリンクをお送りします。受信トレイと迷惑メールフォルダを確認してください。';
  }

  @override
  String get deleteAccountExplain =>
      'この操作は取り消せません。もう一度ログインを求められることがあります。\n\n今すぐ削除されるもの：ログイン情報、このスマホにあるすべてのデータ、クラウド上のライドとGPS軌跡、共有したライド、バイク、整備記録と給油記録、保存したルート、緊急連絡先、医療情報カード、フォロー、通知、ライブリンク。プロフィールは非表示になります。\n\n今すぐには削除されないもの：フォーラムの投稿と返信、コメント、クチコミ、スポット、メッセージ、グループライド、アップロードした写真、転倒・事故の記録、バッジ、プロフィールとユーザー名の記録。これらと、今回削除できなかったものは、登録したメールアドレスからhello@blankframe.techへメールを送っていただくと、30日以内に手作業で削除します。';

  @override
  String bugReportSendTo(String email) {
    return '報告を$emailに送ってください。';
  }

  @override
  String get timeAgoJustNow => 'たった今';

  @override
  String timeAgoSeconds(String count) {
    return '$count秒前';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count分前';
  }

  @override
  String timeAgoHours(String count) {
    return '$count時間前';
  }

  @override
  String timeAgoDays(String count) {
    return '$count日前';
  }

  @override
  String get thisIsEbike => '電動バイクです';

  @override
  String get checkHintFuel => '例：オクタン95、Shell V-Power、タンク容量14L';

  @override
  String get checkHintOilChange => '例：Motul 7100 10W-40 化学合成油（1.2L）';

  @override
  String get checkHintOilFilter => '例：K&N KN-204-1、純正16097-0008';

  @override
  String get checkHintTire => '例：前 110/70 R17（DOT 2423）、後 140/70 R17（DOT 3023）';

  @override
  String get checkHintChain => '例：DID 520 Xリング（114リンク）、Motulチェーンペースト';

  @override
  String get checkHintChainTension => '例：サイドスタンドでたるみ25～30 mm';

  @override
  String get checkHintBrakeFluid => '例：Motul DOT 5.1 / DOT 4 ブレーキフルード';

  @override
  String get checkHintFrontPads => '例：Brembo シンタード 07BB38SA';

  @override
  String get checkHintRearPads => '例：Nissin 純正リアパッド / シュー';

  @override
  String get checkHintSparkPlug => '例：NGK CPR8EA-9、ギャップ0.8～0.9 mm';

  @override
  String get checkHintBattery => '例：Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => '例：Motul Motocool Expert 50:50 希釈済み';

  @override
  String get checkHintAirFilter => '例：BMC / K&N 洗えるエアフィルター';

  @override
  String get checkHintOther => '例：メーカー、仕様、品番、製造日、メモ...';

  @override
  String get placeAddedOnRideMap => 'オービスを追加しました。走行中の地図に表示されます。';

  @override
  String rideShareText(String link) {
    return 'このライドをThrottleIQで見る：$link';
  }

  @override
  String get rideCardScanHint => 'スキャンしてライドを見る';
}
