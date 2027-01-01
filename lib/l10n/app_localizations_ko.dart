// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'SIMer';

  @override
  String get commonCancel => '취소';

  @override
  String get commonConfirm => '확인';

  @override
  String get commonSave => '저장';

  @override
  String get commonDelete => '삭제';

  @override
  String get commonEdit => '편집';

  @override
  String get commonClose => '닫기';

  @override
  String get commonCopy => '복사';

  @override
  String get commonUndo => '실행 취소';

  @override
  String get commonRetry => '다시 시도';

  @override
  String get commonFollowSystem => '시스템 기본값';

  @override
  String get commonNotSet => '미설정';

  @override
  String get simTypePhysical => '실물 SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get activationActive => '개통됨';

  @override
  String get activationInactive => '미개통';

  @override
  String get validityUnlimited => '무기한';

  @override
  String get validityUnknown => '미설정';

  @override
  String get validityValid => '유효';

  @override
  String get validityExpiringSoon => '만료 임박';

  @override
  String get validityExpired => '만료됨';

  @override
  String get validityTypeFixedDate => '고정 만료일';

  @override
  String get validityTypeRolling => '롤링 유효기간';

  @override
  String get validityTypeNoExpiration => '무기한';

  @override
  String get validityTypeFixedDateDesc => '특정 만료일을 지정하며, 만료일 당일까지 유효합니다';

  @override
  String get validityTypeRollingDesc => 'N일마다 한 번씩 사용해야 하며, 사용할 때마다 자동 연장됩니다';

  @override
  String get validityTypeNoExpirationDesc => '이 SIM 카드는 유효기간 제한이 없습니다';

  @override
  String get sortByCreatedAt => '추가일';

  @override
  String get sortByExpirationDate => '만료일';

  @override
  String get sortByCarrierName => '통신사';

  @override
  String get sortByCountryCode => '국가/지역';

  @override
  String get sortOrderAscending => '오름차순';

  @override
  String get sortOrderDescending => '내림차순';

  @override
  String get featureVoice => '음성 통화';

  @override
  String get featureSms => '문자(SMS)';

  @override
  String get featureData => '모바일 데이터';

  @override
  String get featureWifiCalling => 'Wi-Fi 통화';

  @override
  String get featureVolte => 'VoLTE';

  @override
  String get featureHotspot => '핫스팟';

  @override
  String get featureEsimTransfer => 'eSIM 이전';

  @override
  String get featureIntlRoaming => '국제 로밍';

  @override
  String get lockTimeoutImmediately => '즉시';

  @override
  String get lockTimeoutSeconds30 => '30초 후';

  @override
  String get lockTimeoutMinute1 => '1분 후';

  @override
  String get lockTimeoutMinutes5 => '5분 후';

  @override
  String get authPromptTitle => '본인 인증';

  @override
  String get authPromptHint => '지문, 얼굴 인식 또는 기기 비밀번호 사용';

  @override
  String get authPromptReason => 'SIMer에 접근하려면 본인 인증을 진행해 주세요';

  @override
  String get authNoticeLockDisabled =>
      '기기에 화면 잠금이나 생체 인증이 해제되어 앱 잠금이 자동으로 꺼졌습니다';

  @override
  String get authErrorLockedOut =>
      '시도 횟수가 너무 많습니다. 잠시 후 다시 시도하거나 기기 PIN/비밀번호를 사용해 주세요';

  @override
  String get authErrorFailed => '인증에 실패했습니다. 다시 시도해 주세요';

  @override
  String get lockToggleNeedsDeviceLock => '먼저 시스템 설정에서 화면 잠금 또는 생체 인증을 설정해 주세요';

  @override
  String get lockToggleAuthFailed => '본인 인증 실패';

  @override
  String get countryPickerTitle => '국가/지역 선택';

  @override
  String get countryPickerSearchHint => '국가/지역 검색…';

  @override
  String get carrierPickerTitle => '통신사 선택';

  @override
  String get carrierPickerSearchHint => '통신사나 국가를 검색하거나 직접 입력';

  @override
  String carrierPickerUseCustom(String name) {
    return '‘$name’을(를) 사용자 지정 통신사로 사용';
  }

  @override
  String get carrierPickerEmpty => '기본 제공 통신사가 없습니다';

  @override
  String get filterAll => '전체';

  @override
  String get sortTooltip => '정렬';

  @override
  String get cardFlipHintToFront => '카드 앞면으로 돌아가기';

  @override
  String get cardFlipHintToDetails => '카드 상세 정보 보기';

  @override
  String get featureNoteHint => '메모 (선택)';

  @override
  String get cardDetailDeleted => '이 카드는 삭제되었습니다';

  @override
  String get cardArchivedBadge => '보관됨';

  @override
  String get cardMarkUsed => '사용 완료 표시';

  @override
  String countdownExpiredDays(int days) {
    return '만료 후 $days일 경과';
  }

  @override
  String countdownDaysLeft(int days) {
    return '$days일 남음';
  }

  @override
  String get countdownDueToday => '오늘 만료';

  @override
  String countdownRollingCycle(int days) {
    return '$days일마다 사용';
  }

  @override
  String get colorPickerTitle => '카드 색상 선택';

  @override
  String colorPickerCarrierSuggested(String carrier) {
    return '$carrier 추천 색상';
  }

  @override
  String get colorPickerCarrierSuggestedGeneric => '통신사 추천 색상';

  @override
  String get colorPickerPresets => '기본 색상';

  @override
  String get colorPickerCustom => '사용자 지정 색상';

  @override
  String get lockScreenTitle => 'SIMer 잠김';

  @override
  String get lockScreenPrompt => '계속하려면 본인 인증을 진행해 주세요';

  @override
  String get lockScreenUnlock => '잠금 해제';

  @override
  String get backSectionBasic => '기본 정보';

  @override
  String get fieldCarrier => '통신사';

  @override
  String get fieldCountry => '국가/지역';

  @override
  String get fieldPrimaryNumber => '대표 번호';

  @override
  String fieldNumberN(int index) {
    return '번호 $index';
  }

  @override
  String get fieldSimType => 'SIM 유형';

  @override
  String get backSectionValidity => '유효기간';

  @override
  String get fieldValidityType => '유형';

  @override
  String get fieldActivationDate => '개통일';

  @override
  String get fieldExpirationDate => '만료일';

  @override
  String get fieldRollingCycle => '갱신 주기';

  @override
  String get fieldLastUsed => '마지막 사용';

  @override
  String daysCount(int days) {
    return '$days일';
  }

  @override
  String get backSectionUsage => '사용량';

  @override
  String get backSectionFeatures => '지원 기능';

  @override
  String get backSectionEsim => 'eSIM 정보';

  @override
  String get fieldMatchingId => '매칭 ID';

  @override
  String get fieldConfirmationCode => '확인 코드';

  @override
  String get backSectionOther => '기타';

  @override
  String get fieldSource => '구매처';

  @override
  String get fieldNotes => '메모';

  @override
  String copiedField(String field) {
    return '$field 복사됨';
  }

  @override
  String get usageData => '데이터';

  @override
  String get usageVoice => '통화';

  @override
  String get usageSms => '문자';

  @override
  String get usageBalance => '잔액';

  @override
  String usageRemaining(String amount) {
    return '$amount 남음';
  }

  @override
  String usageTotal(String amount) {
    return '총 $amount';
  }

  @override
  String usageMinutes(String amount) {
    return '$amount분';
  }

  @override
  String usageMessages(String amount) {
    return '$amount건';
  }

  @override
  String get cardArchive => '보관';

  @override
  String get cardUnarchive => '보관 해제';

  @override
  String get actionFailed => '작업에 실패했습니다. 다시 시도해 주세요';

  @override
  String get markUsedDone => '오늘 사용 기록됨';

  @override
  String markUsedDoneExtended(String date) {
    return '오늘 사용이 기록되어 유효기간이 $date까지 연장되었습니다';
  }

  @override
  String get archiveDialogTitle => 'SIM 카드 보관';

  @override
  String archiveDialogMessage(String carrier) {
    return '$carrier SIM 카드를 보관할까요? ‘설정 → 보관함’에서 언제든 복원할 수 있습니다.';
  }

  @override
  String get archiveFailed => '보관에 실패했습니다. 다시 시도해 주세요';

  @override
  String archiveDone(String carrier) {
    return '$carrier 보관됨';
  }

  @override
  String get archiveTitle => '보관함';

  @override
  String get archiveEmptyTitle => '보관된 SIM 카드가 없습니다';

  @override
  String get archiveEmptySubtitle => '보관한 SIM 카드가 여기에 표시됩니다';

  @override
  String get archiveRestore => '복원';

  @override
  String archiveRestored(String carrier) {
    return '$carrier 복원됨';
  }

  @override
  String get archiveRestoreFailed => '복원에 실패했습니다. 다시 시도해 주세요';

  @override
  String get archiveDeleteForever => '영구 삭제';

  @override
  String archiveDeleteMessage(String carrier) {
    return '$carrier SIM 카드를 영구적으로 삭제할까요?\n\n이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String archiveDeleted(String carrier) {
    return '$carrier 영구 삭제됨';
  }

  @override
  String get archiveDeleteFailed => '삭제에 실패했습니다. 다시 시도해 주세요';

  @override
  String get tagsTitle => '태그 관리';

  @override
  String get tagsAdd => '태그 추가';

  @override
  String get tagsEmptyTitle => '아직 태그가 없습니다';

  @override
  String get tagsEmptySubtitle => '오른쪽 상단 버튼을 눌러 첫 번째 태그를 추가해 보세요';

  @override
  String tagsUsage(int count) {
    return 'SIM 카드 $count개에 연결됨';
  }

  @override
  String get tagsEdit => '태그 편집';

  @override
  String get tagsNameHint => '태그 이름';

  @override
  String get tagsColor => '태그 색상';

  @override
  String tagsNameTaken(String name) {
    return '‘$name’ 태그가 이미 존재합니다';
  }

  @override
  String get commonAdd => '추가';

  @override
  String get tagsSaveFailed => '태그 저장에 실패했습니다. 다시 시도해 주세요';

  @override
  String get tagsDeleteTitle => '태그 삭제';

  @override
  String tagsDeleteInUse(String name, int count) {
    return '‘$name’ 태그가 SIM 카드 $count개에서 사용 중입니다. 삭제하면 해당 카드에서 태그가 제거됩니다. 삭제할까요?';
  }

  @override
  String tagsDeleteConfirm(String name) {
    return '‘$name’ 태그를 삭제할까요?';
  }

  @override
  String get homeSearchClose => '검색 닫기';

  @override
  String get homeSearchHint => '통신사, 번호, 국가, 태그 검색…';

  @override
  String get homeSearch => '검색';

  @override
  String get settingsTitle => '설정';

  @override
  String get homeEmptyFiltered => '일치하는 SIM 카드가 없습니다';

  @override
  String get homeEmpty => '등록된 SIM 카드가 없습니다';

  @override
  String get homeEmptyFilteredHint => '필터 조건을 변경해 보세요';

  @override
  String get homeEmptyHint => '아래 버튼을 눌러 첫 번째 SIM 카드를 추가해 보세요';

  @override
  String get homeClearFilters => '필터 초기화';

  @override
  String get homeAddCard => 'SIM/eSIM 추가';

  @override
  String get settingsSectionTheme => '테마';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get settingsLanguage => '언어 / Language';

  @override
  String get settingsSectionSecurity => '보안';

  @override
  String get settingsAppLock => '앱 잠금';

  @override
  String get settingsAppLockOn => '앱을 열 때 지문, 얼굴 인식 또는 기기 비밀번호로 인증';

  @override
  String get settingsAppLockNeedsDeviceLock => '먼저 시스템 설정에서 화면 잠금을 설정해야 합니다';

  @override
  String get settingsAutoLock => '자동 잠금';

  @override
  String get settingsAutoLockSubtitle => '앱을 벗어난 뒤 다시 인증을 요구하기까지의 시간';

  @override
  String get autoLockOptionImmediately => '앱을 벗어나면 즉시';

  @override
  String get autoLockOptionSeconds30 => '앱을 벗어난 지 30초 후';

  @override
  String get autoLockOptionMinute1 => '앱을 벗어난 지 1분 후';

  @override
  String get autoLockOptionMinutes5 => '앱을 벗어난 지 5분 후';

  @override
  String get settingsPrivacyScreen => '화면 보호';

  @override
  String get settingsPrivacyScreenSubtitle =>
      '최근 앱 목록에서 화면 내용을 숨깁니다 (Android 12 이하에서는 스크린샷도 차단)';

  @override
  String get settingsSectionReminders => '알림';

  @override
  String get settingsExpiryReminders => '만료 알림';

  @override
  String get settingsExpiryRemindersSubtitle =>
      '사전 알림일, 만료 당일, 만료 다음 날에 각각 한 번씩 알림을 보냅니다';

  @override
  String get settingsReminderTime => '알림 시간';

  @override
  String get settingsNotificationsOff => '알림 권한이 꺼져 있습니다';

  @override
  String get settingsNotificationsOffSubtitle =>
      '권한을 허용해야 알림이 표시됩니다. 탭하여 허용해 주세요';

  @override
  String get settingsSectionData => '데이터';

  @override
  String get settingsExport => '백업 내보내기';

  @override
  String get settingsExportSubtitle => '새 기기로 이전할 수 있도록 모든 데이터를 수동으로 내보냅니다';

  @override
  String get settingsImport => '백업 가져오기';

  @override
  String get settingsImportSubtitle => 'SIMer 백업 파일에서 데이터를 복원합니다';

  @override
  String get settingsSectionManage => '관리';

  @override
  String get settingsSectionAbout => '정보';

  @override
  String settingsVersion(String version) {
    return '버전 $version';
  }

  @override
  String get settingsAboutDescription =>
      'SIM 카드와 eSIM 정보를 기기 내에 오프라인으로 안전하게 보관하고 관리합니다.';

  @override
  String get settingsLicenses => '오픈소스 라이선스';

  @override
  String get exportIntro =>
      '백업에는 ICCID, 전화번호, eSIM 활성화 코드 및 확인 코드 등 민감한 정보를 포함한 모든 SIM 카드와 태그 데이터가 들어 있습니다.';

  @override
  String get exportEncrypt => '백업 암호화 (권장)';

  @override
  String get exportPassword => '비밀번호';

  @override
  String get exportPasswordConfirm => '비밀번호 확인';

  @override
  String exportPasswordTooShort(int min) {
    return '비밀번호를 $min자 이상 입력해 주세요';
  }

  @override
  String get exportPasswordMismatch => '비밀번호가 일치하지 않습니다';

  @override
  String get exportPasswordWarning => '비밀번호를 꼭 기억해 주세요. 분실하면 이 백업을 복원할 수 없습니다.';

  @override
  String get exportPlainWarning =>
      '암호화하지 않은 백업은 평문 JSON 파일입니다. 신뢰할 수 있는 위치에 저장하거나 본인의 새 기기로만 직접 전송하고, 가져오기가 끝나면 즉시 삭제해 주세요.';

  @override
  String get exportShare => '공유';

  @override
  String get exportSaveToFile => '파일로 저장';

  @override
  String get exportEncrypting => '암호화 중…';

  @override
  String get exportSaveDialogTitle => 'SIMer 백업 저장';

  @override
  String get exportShareSubject => 'SIMer 데이터 백업';

  @override
  String get exportSaved => '백업이 저장되었습니다';

  @override
  String get exportSaveCancelled => '저장이 취소되었습니다';

  @override
  String get exportShared => '백업이 공유되었습니다';

  @override
  String get exportShareCancelled => '공유가 취소되었습니다';

  @override
  String get exportShareOpened => '공유 시트를 열었습니다';

  @override
  String get exportFailed => '내보내기에 실패했습니다. 다시 시도해 주세요';

  @override
  String exportUnreadableCards(int count) {
    return '카드 $count장을 읽을 수 없습니다. 내보내기를 취소하거나 나머지 카드만 내보낼 수 있습니다.';
  }

  @override
  String get exportPartialConfirm => '나머지 카드 내보내기';

  @override
  String get importPasswordTitle => '백업 비밀번호 입력';

  @override
  String get importPasswordMessage => '암호화된 백업입니다. 내보낼 때 설정한 비밀번호를 입력해 주세요.';

  @override
  String get importDecrypt => '복호화';

  @override
  String get importDecrypting => '복호화 중…';

  @override
  String get importFailed => '가져오기에 실패했습니다. 기존 데이터는 변경되지 않았습니다';

  @override
  String get importDoneTitle => '가져오기 완료';

  @override
  String get importSkippedRecords => '다음 항목은 읽을 수 없어 건너뛰었습니다:';

  @override
  String get commonGotIt => '확인';

  @override
  String importSummary(String details) {
    return '가져오기 완료: $details';
  }

  @override
  String get listSeparator => ', ';

  @override
  String importSummaryCards(int count) {
    return '카드 $count개 추가';
  }

  @override
  String importSummaryOverwritten(int count) {
    return '$count개 덮어씀';
  }

  @override
  String importSummarySkipped(int count) {
    return '중복 $count개 건너뜀';
  }

  @override
  String importSummaryTags(int count) {
    return '태그 $count개 추가';
  }

  @override
  String importSummaryFailed(int count) {
    return '$count개 항목 읽기 실패';
  }

  @override
  String importExportedAt(String time) {
    return '내보낸 시각: $time';
  }

  @override
  String importCards(int count) {
    return '카드: $count개';
  }

  @override
  String importDuplicates(int count) {
    return '이 중 $count개는 이미 이 기기에 있습니다 (동일한 UUID)';
  }

  @override
  String importTags(int count) {
    return '태그: $count개 (같은 이름의 태그는 자동으로 병합됨)';
  }

  @override
  String get importLegacy => 'SIMer 1.0에서 만든 백업이며 가져올 때 형식이 자동 변환됩니다.';

  @override
  String get importWasEncrypted => '입력한 비밀번호로 암호화된 백업을 복호화했습니다.';

  @override
  String importUnreadableRecords(int count) {
    return '$count개 항목을 읽을 수 없어 건너뜁니다:';
  }

  @override
  String importMoreErrors(int count) {
    return '…외 총 $count개';
  }

  @override
  String get importNothing => '이 백업에는 가져올 데이터가 없습니다.';

  @override
  String get importOverwrite => '중복 덮어쓰기';

  @override
  String get importSkip => '중복 건너뛰기';

  @override
  String get importButton => '가져오기';

  @override
  String recordErrorCard(int index, String detail) {
    return '$index번째 카드: $detail';
  }

  @override
  String recordErrorTag(int index, String detail) {
    return '$index번째 태그: $detail';
  }

  @override
  String fieldErrorMissing(String field) {
    return '\"$field\" 필드가 없습니다';
  }

  @override
  String fieldErrorNotText(String field) {
    return '\"$field\" 필드는 텍스트여야 합니다';
  }

  @override
  String fieldErrorNotInteger(String field) {
    return '\"$field\" 필드는 정수여야 합니다';
  }

  @override
  String fieldErrorNotNumber(String field) {
    return '\"$field\" 필드는 숫자여야 합니다';
  }

  @override
  String fieldErrorNotBoolean(String field) {
    return '\"$field\" 필드는 참/거짓 값이어야 합니다';
  }

  @override
  String fieldErrorInvalidDate(String field) {
    return '\"$field\" 필드는 올바른 날짜가 아닙니다';
  }

  @override
  String fieldErrorInvalidValue(String field) {
    return '\"$field\" 필드의 값을 인식할 수 없습니다';
  }

  @override
  String fieldErrorNotObject(String field) {
    return '\"$field\" 필드는 객체여야 합니다';
  }

  @override
  String fieldErrorNotTextList(String field) {
    return '\"$field\" 필드는 텍스트 목록이어야 합니다';
  }

  @override
  String fieldErrorNotIntegerList(String field) {
    return '\"$field\" 필드는 정수 목록이어야 합니다';
  }

  @override
  String get recordErrorInvalid => '잘못된 레코드 형식';

  @override
  String get backupErrorFileTooLarge => '파일 크기가 10MB를 초과하여 올바른 SIMer 백업이 아닙니다';

  @override
  String get backupErrorNotUtf8 => 'UTF-8 인코딩 파일이 아니므로 올바른 SIMer 백업이 아닙니다';

  @override
  String get backupErrorUnreadable => '선택한 파일을 읽을 수 없습니다';

  @override
  String get backupErrorNotJson => '올바른 JSON 파일이 아닙니다. SIMer 백업 파일이 아닐 수 있습니다';

  @override
  String get backupErrorUnrecognized => '인식할 수 없는 백업 파일입니다';

  @override
  String get backupErrorNewerVersion =>
      '더 최신 버전의 SIMer에서 내보낸 백업입니다. 앱을 업데이트한 뒤 다시 가져와 주세요';

  @override
  String get backupErrorUnsupportedVersion => '지원하지 않는 백업 형식 버전입니다';

  @override
  String get backupErrorMissingVersion => '인식할 수 없는 백업 파일입니다 (형식 버전 정보 누락)';

  @override
  String get backupErrorCorrupted => '백업 파일이 손상되었습니다';

  @override
  String get backupErrorWrongPassword => '비밀번호가 올바르지 않거나 파일이 손상되었습니다';

  @override
  String get backupErrorUnsupportedEncryption =>
      '현재 버전에서 지원하지 않는 암호화 방식이 사용되었습니다. 먼저 앱을 업데이트해 주세요';

  @override
  String get qrErrorEmpty => '내용이 비어 있습니다';

  @override
  String get qrErrorNotActivationCode => 'eSIM 활성화 코드가 아닙니다 (LPA:1\$로 시작해야 함)';

  @override
  String qrErrorUnsupportedFormat(String version) {
    return '지원하지 않는 활성화 코드 형식 버전 ‘$version’입니다';
  }

  @override
  String get qrErrorIncomplete => '활성화 코드가 불완전합니다 (SM-DP+ 주소 또는 매칭 ID 누락)';

  @override
  String get qrErrorEmptySmdp => 'SM-DP+ 주소가 비어 있습니다';

  @override
  String qrErrorInvalidSmdp(String address) {
    return '잘못된 SM-DP+ 주소 형식: $address';
  }

  @override
  String get qrErrorEmptyMatchingId => '매칭 ID가 비어 있습니다';

  @override
  String get scanHint => '사각형 안에 eSIM QR 코드를 맞춰 주세요';

  @override
  String get scanTitle => 'eSIM QR 코드 스캔';

  @override
  String get scanTorch => '손전등';

  @override
  String get scanFromImage => '앨범에서 인식';

  @override
  String get scanPaste => '코드 붙여넣기';

  @override
  String get scanSwitchCamera => '카메라 전환';

  @override
  String get scanPermissionDenied => 'QR 코드를 스캔하려면 카메라 권한이 필요합니다';

  @override
  String get scanCameraUnavailable => '카메라를 시작할 수 없습니다';

  @override
  String get scanAlternatives => '아래의 ‘앨범에서 인식’ 또는 ‘코드 붙여넣기’도 사용할 수 있습니다.';

  @override
  String get scanOpenSettings => '설정에서 카메라 권한 허용';

  @override
  String get scanNoQrInImage => '이미지에서 QR 코드를 찾지 못했습니다';

  @override
  String get scanImageFailed => '이 이미지를 읽을 수 없습니다';

  @override
  String get scanClipboardEmpty => '클립보드에 텍스트가 없습니다';

  @override
  String get scanResultTitle => 'eSIM 활성화 코드 인식됨';

  @override
  String get fieldSmdpAddress => 'SM-DP+ 주소';

  @override
  String get scanResultMatchingId => '매칭 ID';

  @override
  String get scanNeedsConfirmationCode =>
      '이 eSIM을 설치하려면 확인 코드가 필요합니다. QR 코드에는 포함되어 있지 않으므로 통신사에서 확인한 뒤 입력란에 적어 주세요.';

  @override
  String get scanAgain => '다시 스캔';

  @override
  String get scanUseResult => '이 정보 사용';

  @override
  String get formErrorIccid => 'ICCID는 18~22자리 숫자여야 합니다';

  @override
  String get formErrorNumber => '올바른 숫자를 입력해 주세요';

  @override
  String get formErrorNegative => '음수는 입력할 수 없습니다';

  @override
  String get formErrorInteger => '정수를 입력해 주세요';

  @override
  String get formErrorDaysRequired => '일수를 입력해 주세요';

  @override
  String get formErrorDaysInteger => '일수는 정수로 입력해 주세요';

  @override
  String formErrorDaysRange(int min, int max) {
    return '$min~$max 사이의 값을 입력해 주세요';
  }

  @override
  String get formErrorDateInFuture => '오늘 이후 날짜는 선택할 수 없습니다';

  @override
  String get formErrorExpirationRequired => '만료일을 선택해 주세요';

  @override
  String get formSectionUsage => '사용량 기록';

  @override
  String get formSectionEsim => 'eSIM 정보';

  @override
  String get formSectionAppearance => '외관 및 분류';

  @override
  String get formSectionHasErrors => '이 섹션에 수정이 필요한 항목이 있습니다';

  @override
  String get formClearDate => '날짜 지우기';

  @override
  String get formEditTitle => 'SIM 카드 편집';

  @override
  String get formAddTitle => 'SIM/eSIM 추가';

  @override
  String get formCheckErrors => '빨간색으로 표시된 항목을 확인해 주세요';

  @override
  String get formSaveFailed => '저장에 실패했습니다. 다시 시도해 주세요';

  @override
  String get formDiscardTitle => '저장하지 않은 변경 사항을 버릴까요?';

  @override
  String get formDiscardMessage => '지금 나가면 입력한 내용이 저장되지 않습니다.';

  @override
  String get formKeepEditing => '계속 편집';

  @override
  String get formDiscard => '버리기';

  @override
  String get formSimType => 'SIM 유형';

  @override
  String get formActivationStatus => '개통 상태';

  @override
  String get formCarrierHint => '통신사 선택 또는 입력';

  @override
  String get formCarrierRequired => '통신사를 선택하거나 입력해 주세요';

  @override
  String get formIccidHint => '18~22자리 숫자 (공백 허용)';

  @override
  String get formPhoneNumbers => '전화번호';

  @override
  String get formRemoveNumber => '이 번호 삭제';

  @override
  String get formAddNumber => '번호 추가';

  @override
  String get formValidityType => '유효기간 유형';

  @override
  String get formActivationDate => '개통일';

  @override
  String get formActivationDateHint => '개통일 선택 (선택)';

  @override
  String get formExpirationDate => '만료일';

  @override
  String get formExpirationDateHint => '만료일 선택';

  @override
  String get formExpirationHelper => '만료일 당일까지 유효합니다';

  @override
  String get formRollingDays => '롤링 주기(일)';

  @override
  String get formRollingDaysHint => '예: 180';

  @override
  String get formDaysSuffix => '일';

  @override
  String get formRollingDaysHelper => '사용할 때마다 사용한 날로부터 이 일수만큼 유효기간이 다시 계산됩니다';

  @override
  String get formLastUsedDate => '마지막 사용일';

  @override
  String get formLastUsedHint => '미입력';

  @override
  String get formLastUsedHelper => '비워 두면 개통일 기준, 개통일도 없으면 카드 추가일 기준으로 계산됩니다';

  @override
  String get formReminderDays => '사전 알림 일수';

  @override
  String get formReminderDaysHint => '예: 7';

  @override
  String get formReminderDaysHelper => '만료 며칠 전부터 알림을 보내고 ‘만료 임박’으로 표시합니다';

  @override
  String formExpirationPreview(String date, String status) {
    return '만료일: $date ($status)';
  }

  @override
  String get formDataRemaining => '남은 데이터 (MB)';

  @override
  String get formDataTotal => '전체 데이터 (MB)';

  @override
  String get formDataRemainingHint => '예: 1024';

  @override
  String get formDataTotalHint => '예: 5120';

  @override
  String get formVoiceRemaining => '남은 통화 (분)';

  @override
  String get formVoiceTotal => '전체 통화 (분)';

  @override
  String get formSmsRemaining => '남은 문자';

  @override
  String get formSmsTotal => '전체 문자';

  @override
  String get formBalance => '충전 잔액';

  @override
  String get formCurrency => '통화';

  @override
  String get formSmdpAddress => 'SM-DP+ 서버 주소';

  @override
  String get formSmdpHint => '예: rsp.example.com';

  @override
  String get formConfirmationHint => '통신사에서 제공한 경우';

  @override
  String get formConfirmationRequired =>
      '이 eSIM의 활성화 코드에는 설치 시 확인 코드가 필요하다고 표시되어 있습니다 (QR 코드에 포함되지 않으며 통신사에서 별도 제공)';

  @override
  String get formScanQr => 'QR 코드 스캔';

  @override
  String get formCopiedActivationCode => '전체 활성화 코드가 복사되었습니다';

  @override
  String get formCopyActivationCode => '전체 활성화 코드 복사';

  @override
  String get formCardColor => '카드 색상';

  @override
  String get formChangeColor => '색상 변경';

  @override
  String get formTags => '태그';

  @override
  String get formNoTags => '아직 태그가 없습니다. ‘설정 → 태그 관리’에서 추가할 수 있습니다';

  @override
  String get formSource => '구매 경로';

  @override
  String get formSourceHint => '예: 공식 홈페이지, 오프라인 매장, 지인 양도';

  @override
  String get formNotesHint => '기타 메모';

  @override
  String reminderUpcomingTitle(String carrier, int days) {
    return '📅 $carrier 만료 $days일 전';
  }

  @override
  String reminderUpcomingBodyRolling(String date) {
    return '번호를 유지하려면 $date 전에 한 번 사용해 주세요';
  }

  @override
  String reminderUpcomingBodyFixed(String date) {
    return '만료일: $date';
  }

  @override
  String reminderDueTodayTitle(String carrier) {
    return '⏰ $carrier 오늘 만료';
  }

  @override
  String get reminderDueTodayBodyRolling => '오늘이 마지막 기한입니다. 연장하려면 한 번 사용해 주세요';

  @override
  String get reminderDueTodayBodyFixed => '제때 충전하거나 연장해 주세요';

  @override
  String reminderExpiredTitle(String carrier) {
    return '⚠️ $carrier 만료됨';
  }

  @override
  String reminderExpiredBodyRolling(String date) {
    return '번호 유지 기한($date)이 지났습니다. 빠른 시일 내에 회선 상태를 확인해 주세요';
  }

  @override
  String reminderExpiredBodyFixed(String date) {
    return '$date에 만료되었습니다';
  }

  @override
  String get notificationChannelName => '만료 알림';

  @override
  String get notificationChannelDescription => 'SIM 카드 만료 임박, 당일 만료 또는 만료 후 알림';

  @override
  String get settingsMaskSensitive => '민감한 정보 숨기기';

  @override
  String get settingsMaskSensitiveSubtitle =>
      '눈 아이콘을 누르기 전까지 ICCID, eSIM 활성화 코드 및 확인 코드의 일부를 가립니다';

  @override
  String sensitiveShow(String field) {
    return '$field 표시';
  }

  @override
  String sensitiveHide(String field) {
    return '$field 숨기기';
  }

  @override
  String copyField(String field) {
    return '$field 복사';
  }

  @override
  String get esimQrShow => 'QR 코드 보기';

  @override
  String get esimQrTitle => 'eSIM QR 코드';

  @override
  String get esimQrSemantics => 'eSIM 활성화 QR 코드';

  @override
  String get esimQrHint =>
      '다른 기기에서 이 QR 코드를 스캔하여 eSIM을 설치할 수 있습니다. 대부분의 활성화 코드는 일회용이므로 이미 설치한 eSIM은 다시 다운로드할 수 없는 경우가 많습니다.';

  @override
  String get esimQrNeedsConfirmation =>
      '설치 시 확인 코드도 입력해야 합니다 (카드 상세 정보의 ‘확인 코드’ 참고).';
}
