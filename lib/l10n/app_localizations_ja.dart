// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'SIMer';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonConfirm => 'OK';

  @override
  String get commonSave => '保存';

  @override
  String get commonDelete => '削除';

  @override
  String get commonEdit => '編集';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonCopy => 'コピー';

  @override
  String get commonUndo => '元に戻す';

  @override
  String get commonRetry => '再試行';

  @override
  String get commonFollowSystem => 'システム設定に従う';

  @override
  String get commonNotSet => '未設定';

  @override
  String get simTypePhysical => '物理SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get activationActive => '開通済み';

  @override
  String get activationInactive => '未開通';

  @override
  String get validityUnlimited => '無期限';

  @override
  String get validityUnknown => '未設定';

  @override
  String get validityValid => '有効';

  @override
  String get validityExpiringSoon => 'まもなく期限切れ';

  @override
  String get validityExpired => '期限切れ';

  @override
  String get validityTypeFixedDate => '固定の有効期限';

  @override
  String get validityTypeRolling => 'ローリング有効期限';

  @override
  String get validityTypeNoExpiration => '無期限';

  @override
  String get validityTypeFixedDateDesc => '指定した有効期限日を設定します（当日も有効）';

  @override
  String get validityTypeRollingDesc => 'N日ごとに1回利用する必要があり、利用すると自動更新されます';

  @override
  String get validityTypeNoExpirationDesc => 'このSIMカードには有効期限がありません';

  @override
  String get sortByCreatedAt => '追加日';

  @override
  String get sortByExpirationDate => '有効期限';

  @override
  String get sortByCarrierName => '通信事業者';

  @override
  String get sortByCountryCode => '国・地域';

  @override
  String get sortOrderAscending => '昇順';

  @override
  String get sortOrderDescending => '降順';

  @override
  String get featureVoice => '音声通話';

  @override
  String get featureSms => 'SMS';

  @override
  String get featureData => 'モバイルデータ';

  @override
  String get featureWifiCalling => 'Wi-Fi通話';

  @override
  String get featureVolte => 'VoLTE';

  @override
  String get featureHotspot => 'テザリング';

  @override
  String get featureEsimTransfer => 'eSIM転送';

  @override
  String get featureIntlRoaming => '国際ローミング';

  @override
  String get lockTimeoutImmediately => 'すぐ';

  @override
  String get lockTimeoutSeconds30 => '30秒後';

  @override
  String get lockTimeoutMinute1 => '1分後';

  @override
  String get lockTimeoutMinutes5 => '5分後';

  @override
  String get authPromptTitle => '本人確認';

  @override
  String get authPromptHint => '指紋・顔認証または端末のPINを使用';

  @override
  String get authPromptReason => 'SIMerにアクセスするには本人確認を行ってください';

  @override
  String get authNoticeLockDisabled =>
      '端末の画面ロックまたは生体認証が解除されたため、アプリロックは自動的にオフになりました';

  @override
  String get authErrorLockedOut =>
      '試行回数が多すぎます。しばらくしてから再試行するか、端末のPIN・パスワードを使用してください';

  @override
  String get authErrorFailed => '認証に失敗しました。もう一度お試しください';

  @override
  String get lockToggleNeedsDeviceLock => '先に端末の設定で画面ロックまたは生体認証を設定してください';

  @override
  String get lockToggleAuthFailed => '本人確認に失敗しました';

  @override
  String get countryPickerTitle => '国・地域を選択';

  @override
  String get countryPickerSearchHint => '国・地域を検索…';

  @override
  String get carrierPickerTitle => '通信事業者を選択';

  @override
  String get carrierPickerSearchHint => '通信事業者・国名で検索、またはカスタム名を入力';

  @override
  String carrierPickerUseCustom(String name) {
    return '「$name」をカスタム通信事業者として使用';
  }

  @override
  String get carrierPickerEmpty => 'プリセットの通信事業者がありません';

  @override
  String get filterAll => 'すべて';

  @override
  String get sortTooltip => '並べ替え';

  @override
  String get cardFlipHintToFront => 'カードの表面に戻る';

  @override
  String get cardFlipHintToDetails => 'カードの詳細を表示';

  @override
  String get featureNoteHint => 'メモ（任意）';

  @override
  String get cardDetailDeleted => 'このカードは削除されました';

  @override
  String get cardArchivedBadge => 'アーカイブ済み';

  @override
  String get cardMarkUsed => '利用を記録';

  @override
  String countdownExpiredDays(int days) {
    return '期限切れから$days日';
  }

  @override
  String countdownDaysLeft(int days) {
    return '残り$days日';
  }

  @override
  String get countdownDueToday => '今日が期限';

  @override
  String countdownRollingCycle(int days) {
    return '$days日ごとに利用';
  }

  @override
  String get colorPickerTitle => 'カードの色を選択';

  @override
  String colorPickerCarrierSuggested(String carrier) {
    return '$carrierのおすすめ色';
  }

  @override
  String get colorPickerCarrierSuggestedGeneric => '通信事業者カラー';

  @override
  String get colorPickerPresets => 'プリセットカラー';

  @override
  String get colorPickerCustom => 'カスタムカラー';

  @override
  String get lockScreenTitle => 'SIMerはロックされています';

  @override
  String get lockScreenPrompt => '続行するには本人確認を行ってください';

  @override
  String get lockScreenUnlock => 'ロック解除';

  @override
  String get backSectionBasic => '基本情報';

  @override
  String get fieldCarrier => '通信事業者';

  @override
  String get fieldCountry => '国・地域';

  @override
  String get fieldPrimaryNumber => '主番号';

  @override
  String fieldNumberN(int index) {
    return '番号$index';
  }

  @override
  String get fieldSimType => 'SIM種別';

  @override
  String get backSectionValidity => '有効期限';

  @override
  String get fieldValidityType => '種類';

  @override
  String get fieldActivationDate => '開通日';

  @override
  String get fieldExpirationDate => '期限日';

  @override
  String get fieldRollingCycle => '更新周期';

  @override
  String get fieldLastUsed => '最終利用';

  @override
  String daysCount(int days) {
    return '$days日';
  }

  @override
  String get backSectionUsage => '使用量';

  @override
  String get backSectionFeatures => '対応機能';

  @override
  String get backSectionEsim => 'eSIM情報';

  @override
  String get fieldMatchingId => 'マッチングID';

  @override
  String get fieldConfirmationCode => '確認コード';

  @override
  String get backSectionOther => 'その他';

  @override
  String get fieldSource => '入手先';

  @override
  String get fieldNotes => 'メモ';

  @override
  String copiedField(String field) {
    return '$fieldをコピーしました';
  }

  @override
  String get usageData => 'データ';

  @override
  String get usageVoice => '通話';

  @override
  String get usageSms => 'SMS';

  @override
  String get usageBalance => '残高';

  @override
  String usageRemaining(String amount) {
    return '残り $amount';
  }

  @override
  String usageTotal(String amount) {
    return '合計 $amount';
  }

  @override
  String usageMinutes(String amount) {
    return '$amount分';
  }

  @override
  String usageMessages(String amount) {
    return '$amount通';
  }

  @override
  String get cardArchive => 'アーカイブ';

  @override
  String get cardUnarchive => 'アーカイブ解除';

  @override
  String get actionFailed => '操作に失敗しました。もう一度お試しください';

  @override
  String get markUsedDone => '今日の利用を記録しました';

  @override
  String markUsedDoneExtended(String date) {
    return '今日の利用を記録しました。有効期限が$dateまで延長されました';
  }

  @override
  String get archiveDialogTitle => 'SIMカードをアーカイブ';

  @override
  String archiveDialogMessage(String carrier) {
    return '$carrierのSIMカードをアーカイブしますか？「設定 → アーカイブ」から復元できます。';
  }

  @override
  String get archiveFailed => 'アーカイブに失敗しました。もう一度お試しください';

  @override
  String archiveDone(String carrier) {
    return '$carrierをアーカイブしました';
  }

  @override
  String get archiveTitle => 'アーカイブ';

  @override
  String get archiveEmptyTitle => 'アーカイブされたSIMカードはありません';

  @override
  String get archiveEmptySubtitle => 'アーカイブしたSIMカードはここに表示されます';

  @override
  String get archiveRestore => '復元';

  @override
  String archiveRestored(String carrier) {
    return '$carrierを復元しました';
  }

  @override
  String get archiveRestoreFailed => '復元に失敗しました。もう一度お試しください';

  @override
  String get archiveDeleteForever => '完全に削除';

  @override
  String archiveDeleteMessage(String carrier) {
    return '$carrierのSIMカードを完全に削除しますか？\n\nこの操作は元に戻せません。';
  }

  @override
  String archiveDeleted(String carrier) {
    return '$carrierを完全に削除しました';
  }

  @override
  String get archiveDeleteFailed => '削除に失敗しました。もう一度お試しください';

  @override
  String get tagsTitle => 'タグ管理';

  @override
  String get tagsAdd => 'タグを追加';

  @override
  String get tagsEmptyTitle => 'タグがまだありません';

  @override
  String get tagsEmptySubtitle => '右上のボタンから最初のタグを追加してください';

  @override
  String tagsUsage(int count) {
    return '$count枚のSIMカードで使用中';
  }

  @override
  String get tagsEdit => 'タグを編集';

  @override
  String get tagsNameHint => 'タグ名';

  @override
  String get tagsColor => 'タグの色';

  @override
  String tagsNameTaken(String name) {
    return '「$name」というタグは既に存在します';
  }

  @override
  String get commonAdd => '追加';

  @override
  String get tagsSaveFailed => 'タグの保存に失敗しました。もう一度お試しください';

  @override
  String get tagsDeleteTitle => 'タグを削除';

  @override
  String tagsDeleteInUse(String name, int count) {
    return 'タグ「$name」は$count枚のSIMカードで使用されています。削除するとそれらのカードから外れます。削除しますか？';
  }

  @override
  String tagsDeleteConfirm(String name) {
    return 'タグ「$name」を削除しますか？';
  }

  @override
  String get homeSearchClose => '検索を閉じる';

  @override
  String get homeSearchHint => '通信事業者、番号、国、タグを検索…';

  @override
  String get homeSearch => '検索';

  @override
  String get settingsTitle => '設定';

  @override
  String get homeEmptyFiltered => '一致するSIMカードがありません';

  @override
  String get homeEmpty => 'SIMカードがまだ登録されていません';

  @override
  String get homeEmptyFilteredHint => '絞り込み条件を変更してみてください';

  @override
  String get homeEmptyHint => '下のボタンをタップして最初のSIMカードを追加しましょう';

  @override
  String get homeClearFilters => '絞り込みを解除';

  @override
  String get homeAddCard => 'SIM/eSIMを追加';

  @override
  String get settingsSectionTheme => 'テーマ';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get settingsLanguage => '言語 / Language';

  @override
  String get settingsSectionSecurity => 'セキュリティ';

  @override
  String get settingsAppLock => 'アプリロック';

  @override
  String get settingsAppLockOn => 'アプリを開くときに指紋・顔認証または端末のPINで認証します';

  @override
  String get settingsAppLockNeedsDeviceLock => '先に端末の設定で画面ロックを設定してください';

  @override
  String get settingsAutoLock => '自動ロック';

  @override
  String get settingsAutoLockSubtitle => 'アプリを離れてから再認証が必要になるまでの時間';

  @override
  String get autoLockOptionImmediately => 'アプリを離れたらすぐ';

  @override
  String get autoLockOptionSeconds30 => 'アプリを離れてから30秒後';

  @override
  String get autoLockOptionMinute1 => 'アプリを離れてから1分後';

  @override
  String get autoLockOptionMinutes5 => 'アプリを離れてから5分後';

  @override
  String get settingsPrivacyScreen => '覗き見防止';

  @override
  String get settingsPrivacyScreenSubtitle =>
      'アプリ履歴画面で内容を非表示にします（Android 12以下ではスクリーンショットも無効化）';

  @override
  String get settingsSectionReminders => 'リマインダー';

  @override
  String get settingsExpiryReminders => '有効期限リマインダー';

  @override
  String get settingsExpiryRemindersSubtitle => '事前通知日・期限当日・期限翌日にそれぞれ1回通知します';

  @override
  String get settingsReminderTime => '通知時刻';

  @override
  String get settingsNotificationsOff => '通知が許可されていません';

  @override
  String get settingsNotificationsOffSubtitle =>
      '許可するまでリマインダーは表示されません。タップして許可してください';

  @override
  String get settingsSectionData => 'データ';

  @override
  String get settingsExport => 'バックアップをエクスポート';

  @override
  String get settingsExportSubtitle => '機種変更などのために全データを手動で書き出します';

  @override
  String get settingsImport => 'バックアップをインポート';

  @override
  String get settingsImportSubtitle => 'SIMerのバックアップファイルからデータを復元します';

  @override
  String get settingsSectionManage => '管理';

  @override
  String get settingsSectionAbout => 'このアプリについて';

  @override
  String settingsVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get settingsAboutDescription =>
      'SIMカードとeSIMの情報を端末内にオフラインで安全に記録・管理します。';

  @override
  String get settingsLicenses => 'オープンソースライセンス';

  @override
  String get exportIntro =>
      'バックアップにはすべてのSIMカードとタグのデータが含まれ、ICCID、電話番号、eSIMアクティベーションコード、確認コードなどの機密情報も含まれます。';

  @override
  String get exportEncrypt => 'バックアップを暗号化（推奨）';

  @override
  String get exportPassword => 'パスワード';

  @override
  String get exportPasswordConfirm => 'パスワード（確認）';

  @override
  String exportPasswordTooShort(int min) {
    return 'パスワードは$min文字以上で入力してください';
  }

  @override
  String get exportPasswordMismatch => 'パスワードが一致しません';

  @override
  String get exportPasswordWarning => 'このパスワードを忘れないでください。忘れるとバックアップを復元できません。';

  @override
  String get exportPlainWarning =>
      '暗号化しないバックアップは平文のJSONファイルです。信頼できる場所または自分の新しい端末にのみ保存し、インポート後は速やかに削除してください。';

  @override
  String get exportShare => '共有';

  @override
  String get exportSaveToFile => 'ファイルに保存';

  @override
  String get exportEncrypting => '暗号化しています…';

  @override
  String get exportSaveDialogTitle => 'SIMerバックアップを保存';

  @override
  String get exportShareSubject => 'SIMerデータバックアップ';

  @override
  String get exportSaved => 'バックアップを保存しました';

  @override
  String get exportSaveCancelled => '保存をキャンセルしました';

  @override
  String get exportShared => 'バックアップを共有しました';

  @override
  String get exportShareCancelled => '共有をキャンセルしました';

  @override
  String get exportShareOpened => '共有シートを開きました';

  @override
  String get exportFailed => 'エクスポートに失敗しました。もう一度お試しください';

  @override
  String exportUnreadableCards(int count) {
    return '$count 枚のカードを読み取れませんでした。エクスポートを中止するか、残りのカードだけをエクスポートできます。';
  }

  @override
  String get exportPartialConfirm => '残りのカードをエクスポート';

  @override
  String get importPasswordTitle => 'バックアップのパスワードを入力';

  @override
  String get importPasswordMessage =>
      'このバックアップは暗号化されています。エクスポート時に設定したパスワードを入力してください。';

  @override
  String get importDecrypt => '復号';

  @override
  String get importDecrypting => '復号しています…';

  @override
  String get importFailed => 'インポートに失敗しました。既存のデータは変更されていません';

  @override
  String get importDoneTitle => 'インポート完了';

  @override
  String get importSkippedRecords => '以下のレコードは読み取れなかったためスキップされました：';

  @override
  String get commonGotIt => '了解';

  @override
  String importSummary(String details) {
    return 'インポート完了：$details';
  }

  @override
  String get listSeparator => '、';

  @override
  String importSummaryCards(int count) {
    return '$count枚のカードを追加';
  }

  @override
  String importSummaryOverwritten(int count) {
    return '$count枚を上書き';
  }

  @override
  String importSummarySkipped(int count) {
    return '重複$count枚をスキップ';
  }

  @override
  String importSummaryTags(int count) {
    return '$count個のタグを追加';
  }

  @override
  String importSummaryFailed(int count) {
    return '$count件の読み取り不可';
  }

  @override
  String importExportedAt(String time) {
    return 'エクスポート日時：$time';
  }

  @override
  String importCards(int count) {
    return 'カード：$count枚';
  }

  @override
  String importDuplicates(int count) {
    return 'うち$count枚はこの端末に既に存在します（同一UUID）';
  }

  @override
  String importTags(int count) {
    return 'タグ：$count個（同名のタグは自動的に統合されます）';
  }

  @override
  String get importLegacy => 'SIMer 1.0のバックアップです。インポート時に自動で形式変換されます。';

  @override
  String get importWasEncrypted => '暗号化されたバックアップを入力したパスワードで復号しました。';

  @override
  String importUnreadableRecords(int count) {
    return '$count件のレコードが読み取れないためスキップされます：';
  }

  @override
  String importMoreErrors(int count) {
    return '…ほか全$count件';
  }

  @override
  String get importNothing => 'このバックアップにはインポートできるデータがありません。';

  @override
  String get importOverwrite => '重複を上書き';

  @override
  String get importSkip => '重複をスキップ';

  @override
  String get importButton => 'インポート';

  @override
  String recordErrorCard(int index, String detail) {
    return '$index枚目のカード：$detail';
  }

  @override
  String recordErrorTag(int index, String detail) {
    return '$index個目のタグ：$detail';
  }

  @override
  String fieldErrorMissing(String field) {
    return 'フィールド \"$field\" がありません';
  }

  @override
  String fieldErrorNotText(String field) {
    return 'フィールド \"$field\" はテキストである必要があります';
  }

  @override
  String fieldErrorNotInteger(String field) {
    return 'フィールド \"$field\" は整数である必要があります';
  }

  @override
  String fieldErrorNotNumber(String field) {
    return 'フィールド \"$field\" は数値である必要があります';
  }

  @override
  String fieldErrorNotBoolean(String field) {
    return 'フィールド \"$field\" は真偽値である必要があります';
  }

  @override
  String fieldErrorInvalidDate(String field) {
    return 'フィールド \"$field\" は有効な日付ではありません';
  }

  @override
  String fieldErrorInvalidValue(String field) {
    return 'フィールド \"$field\" の値を認識できません';
  }

  @override
  String fieldErrorNotObject(String field) {
    return 'フィールド \"$field\" はオブジェクトである必要があります';
  }

  @override
  String fieldErrorNotTextList(String field) {
    return 'フィールド \"$field\" はテキストのリストである必要があります';
  }

  @override
  String fieldErrorNotIntegerList(String field) {
    return 'フィールド \"$field\" は整数のリストである必要があります';
  }

  @override
  String get recordErrorInvalid => 'レコード形式が不正です';

  @override
  String get backupErrorFileTooLarge =>
      'ファイルサイズが10 MBを超えているため、有効なSIMerバックアップではありません';

  @override
  String get backupErrorNotUtf8 => '文字コードがUTF-8ではないため、有効なSIMerバックアップではありません';

  @override
  String get backupErrorUnreadable => '選択したファイルを読み取れませんでした';

  @override
  String get backupErrorNotJson =>
      '有効なJSONファイルではありません。SIMerのバックアップではない可能性があります';

  @override
  String get backupErrorUnrecognized => '認識できないバックアップファイルです';

  @override
  String get backupErrorNewerVersion =>
      'より新しいバージョンのSIMerで作成されたバックアップです。アプリを更新してからインポートしてください';

  @override
  String get backupErrorUnsupportedVersion => '未対応のバックアップ形式バージョンです';

  @override
  String get backupErrorMissingVersion => '認識できないバックアップファイルです（形式バージョン情報がありません）';

  @override
  String get backupErrorCorrupted => 'バックアップファイルが破損しています';

  @override
  String get backupErrorWrongPassword => 'パスワードが正しくないか、ファイルが破損しています';

  @override
  String get backupErrorUnsupportedEncryption =>
      'このバージョンでは未対応の暗号化方式が使われています。先にアプリを更新してください';

  @override
  String get qrErrorEmpty => 'テキストが空です';

  @override
  String get qrErrorNotActivationCode =>
      'eSIMアクティベーションコードではありません（LPA:1\$で始まる必要があります）';

  @override
  String qrErrorUnsupportedFormat(String version) {
    return '未対応のアクティベーションコード形式「$version」です';
  }

  @override
  String get qrErrorIncomplete =>
      'アクティベーションコードが不完全です（SM-DP+アドレスまたはマッチングIDがありません）';

  @override
  String get qrErrorEmptySmdp => 'SM-DP+アドレスが空です';

  @override
  String qrErrorInvalidSmdp(String address) {
    return 'SM-DP+アドレスの形式が正しくありません：$address';
  }

  @override
  String get qrErrorEmptyMatchingId => 'マッチングIDが空です';

  @override
  String get scanHint => '枠内にeSIMのQRコードを合わせてください';

  @override
  String get scanTitle => 'eSIM QRコードをスキャン';

  @override
  String get scanTorch => 'ライト';

  @override
  String get scanFromImage => '画像から読み取る';

  @override
  String get scanPaste => 'コードを貼り付け';

  @override
  String get scanSwitchCamera => 'カメラ切替';

  @override
  String get scanPermissionDenied => 'QRコードのスキャンにはカメラの権限が必要です';

  @override
  String get scanCameraUnavailable => 'カメラを起動できませんでした';

  @override
  String get scanAlternatives => '下の「画像から読み取る」または「コードを貼り付け」も利用できます。';

  @override
  String get scanOpenSettings => '設定でカメラの権限を許可';

  @override
  String get scanNoQrInImage => '画像からQRコードを検出できませんでした';

  @override
  String get scanImageFailed => 'この画像を読み取れませんでした';

  @override
  String get scanClipboardEmpty => 'クリップボードにテキストがありません';

  @override
  String get scanResultTitle => 'eSIMアクティベーションコードを検出';

  @override
  String get fieldSmdpAddress => 'SM-DP+アドレス';

  @override
  String get scanResultMatchingId => 'マッチングID';

  @override
  String get scanNeedsConfirmationCode =>
      'このeSIMのインストールには確認コードが必要です。QRコードには含まれないため、通信事業者から取得してフォームに入力してください。';

  @override
  String get scanAgain => '再スキャン';

  @override
  String get scanUseResult => 'この情報を使用';

  @override
  String get formErrorIccid => 'ICCIDは18〜22桁の数字で入力してください';

  @override
  String get formErrorNumber => '有効な数値を入力してください';

  @override
  String get formErrorNegative => '負の数は入力できません';

  @override
  String get formErrorInteger => '整数を入力してください';

  @override
  String get formErrorDaysRequired => '日数を入力してください';

  @override
  String get formErrorDaysInteger => '日数は整数で入力してください';

  @override
  String formErrorDaysRange(int min, int max) {
    return '$min〜$maxの間で入力してください';
  }

  @override
  String get formErrorDateInFuture => '今日より後の日付は指定できません';

  @override
  String get formErrorExpirationRequired => '有効期限日を選択してください';

  @override
  String get formSectionUsage => '使用量の記録';

  @override
  String get formSectionEsim => 'eSIM情報';

  @override
  String get formSectionAppearance => '外観とタグ';

  @override
  String get formSectionHasErrors => 'このセクションに修正が必要な項目があります';

  @override
  String get formClearDate => '日付をクリア';

  @override
  String get formEditTitle => 'SIMカードを編集';

  @override
  String get formAddTitle => 'SIM/eSIMを追加';

  @override
  String get formCheckErrors => '赤く表示された項目を確認してください';

  @override
  String get formSaveFailed => '保存に失敗しました。もう一度お試しください';

  @override
  String get formDiscardTitle => '保存されていない変更を破棄しますか？';

  @override
  String get formDiscardMessage => 'この画面を離れると、入力した内容は保存されません。';

  @override
  String get formKeepEditing => '編集を続ける';

  @override
  String get formDiscard => '破棄';

  @override
  String get formSimType => 'SIM種別';

  @override
  String get formActivationStatus => '開通状態';

  @override
  String get formCarrierHint => '通信事業者を選択または入力';

  @override
  String get formCarrierRequired => '通信事業者を選択または入力してください';

  @override
  String get formIccidHint => '18〜22桁の数字（空白可）';

  @override
  String get formPhoneNumbers => '電話番号';

  @override
  String get formRemoveNumber => 'この番号を削除';

  @override
  String get formAddNumber => '番号を追加';

  @override
  String get formValidityType => '有効期限の種類';

  @override
  String get formActivationDate => '開通日';

  @override
  String get formActivationDateHint => '開通日を選択（任意）';

  @override
  String get formExpirationDate => '有効期限日';

  @override
  String get formExpirationDateHint => '有効期限日を選択';

  @override
  String get formExpirationHelper => '有効期限の当日も有効として扱われます';

  @override
  String get formRollingDays => '更新周期（日数）';

  @override
  String get formRollingDaysHint => '例：180';

  @override
  String get formDaysSuffix => '日';

  @override
  String get formRollingDaysHelper => '利用を記録するたび、その日からこの日数分だけ有効期限が延長されます';

  @override
  String get formLastUsedDate => '最終利用日';

  @override
  String get formLastUsedHint => '未入力';

  @override
  String get formLastUsedHelper => '未入力の場合は開通日、開通日も未入力の場合は追加日を基準に計算されます';

  @override
  String get formReminderDays => '事前通知の日数';

  @override
  String get formReminderDaysHint => '例：7';

  @override
  String get formReminderDaysHelper => '期限のこの日数前から通知し、「まもなく期限切れ」と表示します';

  @override
  String formExpirationPreview(String date, String status) {
    return '有効期限：$date（$status）';
  }

  @override
  String get formDataRemaining => 'データ残量 (MB)';

  @override
  String get formDataTotal => 'データ総量 (MB)';

  @override
  String get formDataRemainingHint => '例：1024';

  @override
  String get formDataTotalHint => '例：5120';

  @override
  String get formVoiceRemaining => '通話残り（分）';

  @override
  String get formVoiceTotal => '通話合計（分）';

  @override
  String get formSmsRemaining => 'SMS残り';

  @override
  String get formSmsTotal => 'SMS合計';

  @override
  String get formBalance => 'チャージ残高';

  @override
  String get formCurrency => '通貨';

  @override
  String get formSmdpAddress => 'SM-DP+サーバーアドレス';

  @override
  String get formSmdpHint => '例：rsp.example.com';

  @override
  String get formConfirmationHint => '通信事業者から案内がある場合';

  @override
  String get formConfirmationRequired =>
      'このeSIMのコードにはインストール時に確認コードが必要と指定されています（QRコードには含まれず、通信事業者から別途提供されます）';

  @override
  String get formScanQr => 'QRコードをスキャン';

  @override
  String get formCopiedActivationCode => '完全なアクティベーションコードをコピーしました';

  @override
  String get formCopyActivationCode => '完全なアクティベーションコードをコピー';

  @override
  String get formCardColor => 'カードの色';

  @override
  String get formChangeColor => '色を変更';

  @override
  String get formTags => 'タグ';

  @override
  String get formNoTags => 'タグがまだありません。「設定 → タグ管理」から追加できます';

  @override
  String get formSource => '入手ルート';

  @override
  String get formSourceHint => '例：公式サイト、店舗、友人からの譲渡';

  @override
  String get formNotesHint => 'その他のメモ';

  @override
  String reminderUpcomingTitle(String carrier, int days) {
    return '📅 $carrierはあと$days日で期限切れになります';
  }

  @override
  String reminderUpcomingBodyRolling(String date) {
    return '番号を維持するため、$dateまでに1回利用してください';
  }

  @override
  String reminderUpcomingBodyFixed(String date) {
    return '有効期限：$date';
  }

  @override
  String reminderDueTodayTitle(String carrier) {
    return '⏰ $carrierは今日が有効期限です';
  }

  @override
  String get reminderDueTodayBodyRolling => '今日が最終期限です。更新するため1回利用してください';

  @override
  String get reminderDueTodayBodyFixed => 'お早めに更新またはお手続きを行ってください';

  @override
  String reminderExpiredTitle(String carrier) {
    return '⚠️ $carrierの有効期限が切れました';
  }

  @override
  String reminderExpiredBodyRolling(String date) {
    return '回線維持の期限（$date）を過ぎました。お早めに回線の状態をご確認ください';
  }

  @override
  String reminderExpiredBodyFixed(String date) {
    return '$dateに期限切れになりました';
  }

  @override
  String get notificationChannelName => '有効期限リマインダー';

  @override
  String get notificationChannelDescription => 'SIMカードの期限間近・期限当日・期限切れをお知らせします';

  @override
  String get settingsMaskSensitive => '機密情報を隠す';

  @override
  String get settingsMaskSensitiveSubtitle =>
      '目のアイコンをタップするまで、ICCID・eSIMアクティベーションコード・確認コードを一部伏せて表示します';

  @override
  String sensitiveShow(String field) {
    return '$fieldを表示';
  }

  @override
  String sensitiveHide(String field) {
    return '$fieldを隠す';
  }

  @override
  String copyField(String field) {
    return '$fieldをコピー';
  }

  @override
  String get esimQrShow => 'QRコードを表示';

  @override
  String get esimQrTitle => 'eSIM QRコード';

  @override
  String get esimQrSemantics => 'eSIMアクティベーション用QRコード';

  @override
  String get esimQrHint =>
      '別の端末でこのQRコードをスキャンするとeSIMをインストールできます。多くのアクティベーションコードは1回限りのため、インストール済みのeSIMは通常再ダウンロードできません。';

  @override
  String get esimQrNeedsConfirmation =>
      'インストール時に確認コードの入力も必要です（カード詳細の「確認コード」を参照）。';
}
