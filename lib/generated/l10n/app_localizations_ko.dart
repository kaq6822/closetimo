// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get itemDetailTitle => '옷 상세';

  @override
  String get editItemTitle => '옷 수정';

  @override
  String get reminderChannelName => '옷장 알림';

  @override
  String get reminderChannelDescription => '세탁, 주간 리포트, 오래 입지 않은 옷 알림';

  @override
  String get errorDataSafeRetry => '저장된 데이터는 그대로예요. 다시 시도해 주세요.';

  @override
  String get retry => '다시 시도';

  @override
  String get navHome => '홈';

  @override
  String get navWardrobe => '옷장';

  @override
  String get navLaundry => '세탁';

  @override
  String get settingsTitle => '설정';

  @override
  String colorSwatchLabel(String color) {
    return '$color 색';
  }

  @override
  String get cancel => '취소';

  @override
  String get statusClean => '깨끗함';

  @override
  String get statusNeedsWash => '세탁 필요';

  @override
  String get appName => '옷장이모';

  @override
  String get goBack => '뒤로 가기';

  @override
  String get addItemAction => '옷 등록';

  @override
  String get wearDate => '착용 날짜';

  @override
  String get ok => '확인';

  @override
  String wearSheetTitle(String day) {
    return '$day의 착용';
  }

  @override
  String wearSheetMultiHint(int n) {
    return '선택한 $n벌을 같은 날짜로 기록해요. 메모는 비워 두어도 괜찮아요.';
  }

  @override
  String get wearSheetSingleHint => '한 줄 메모를 함께 남길 수 있어요. 비워 두어도 괜찮아요.';

  @override
  String get wearNoteExample => '예: 오피스 미팅, 약간 더웠음';

  @override
  String logItemsButton(int n) {
    return '$n벌 기록';
  }

  @override
  String get logButton => '기록';

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get pickDate => '날짜 선택';

  @override
  String get itemNotFound => '옷을 찾을 수 없어요';

  @override
  String get photoLoadFailed => '사진을 불러오지 못했어요. 사진 접근 권한을 확인해 주세요.';

  @override
  String get photoAddFailed => '사진을 등록하지 못했어요. 다시 시도해 주세요.';

  @override
  String batchCreated(int n) {
    return '$n벌을 만들었어요. 하나씩 정리해 볼까요?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    return '$n벌을 만들었어요. $failed장은 등록하지 못했어요';
  }

  @override
  String get discardFormTitle => '작성을 그만두시겠어요?';

  @override
  String get discardFormBody => '지금까지 입력한 내용이 사라져요.';

  @override
  String get keepEditing => '계속 작성';

  @override
  String get discard => '나가기';

  @override
  String get editFailed => '수정에 실패했어요. 다시 시도해 주세요.';

  @override
  String get addFailed => '등록에 실패했어요. 다시 시도해 주세요.';

  @override
  String get itemUpdated => '옷 정보를 수정했어요';

  @override
  String get savedAddNext => '저장했어요. 다음 옷을 등록해 주세요';

  @override
  String get itemAdded => '새 옷이 옷장에 등록됐어요';

  @override
  String get required => '필수';

  @override
  String get nameOrPhotoHint => '이름 또는 사진 중 하나만 있어도 돼요';

  @override
  String autoNameHint(String name) {
    return '비워 두면 \'$name\'(으)로 저장돼요';
  }

  @override
  String get editItemSubtitle => '옷 정보 수정';

  @override
  String get newItemSubtitle => '신규 옷 등록';

  @override
  String get save => '저장';

  @override
  String get addMultiplePhotos => '여러 장 한 번에 등록';

  @override
  String get itemNameLabel => '의류 명칭';

  @override
  String get itemNameExample => '예) 베이지 울 코트';

  @override
  String get categoryLabel => '종류';

  @override
  String get optional => '선택';

  @override
  String get subTypeLabel => '세부 종류';

  @override
  String get categoryHint => '아직 정하지 않았다면 미분류로 두어도 돼요.';

  @override
  String get colorLabel => '색상';

  @override
  String get pickedFromPhoto => '사진에서 골랐어요. 맞지 않으면 바꿔 주세요';

  @override
  String get colorLimitHint => '최대 3개, 첫 색이 대표 색';

  @override
  String get seasonLabel => '계절';

  @override
  String get purposeLabel => '용도';

  @override
  String get brandLabel => '브랜드';

  @override
  String get brandExample => '예) ZARA';

  @override
  String get materialLabel => '소재';

  @override
  String get patternLabel => '패턴';

  @override
  String get tagLabel => '태그';

  @override
  String get tagNote => '장소·상황 등 자유롭게';

  @override
  String get washCycleLabel => '세탁 주기 설정';

  @override
  String get washCycleOnHint => '설정한 횟수만큼 착용하면 \'세탁 필요\'로 표시돼요.';

  @override
  String get washCycleOffHint => '횟수와 관계없이 필요할 때 세탁 바구니에 직접 담아요.';

  @override
  String get careMethodLabel => '세탁 방법';

  @override
  String get careMethodHint => '실제 세탁 조건은 옷의 케어 라벨을 따라 주세요. 모르면 미지정으로 두어도 돼요.';

  @override
  String get purchaseDate => '구매일';

  @override
  String get saving => '저장 중…';

  @override
  String get saveChanges => '수정 완료';

  @override
  String get addItemSubmit => '등록하기';

  @override
  String get saveAndAddNext => '저장하고 다음 옷 등록';

  @override
  String get moreInfoOptional => '추가 정보 (선택)';

  @override
  String get moreInfoSummary => '브랜드 · 소재 · 패턴 · 태그 · 세탁 주기 · 세탁 방법 · 구매일';

  @override
  String get trackByWears => '착용 횟수로 관리';

  @override
  String get pickPurchaseDate => '구매일 선택';

  @override
  String sortingPhotosProgress(int done, int total) {
    return '사진 정리 중… $done / $total';
  }

  @override
  String get sortingPhotosHint => '배경을 지우고 색상을 고르고 있어요';

  @override
  String get saveFailed => '저장하지 못했어요. 다시 시도해 주세요.';

  @override
  String sortedItems(int n) {
    return '$n벌을 정리했어요';
  }

  @override
  String get sortItemsTitle => '정리하기';

  @override
  String get later => '나중에';

  @override
  String get saveAndFinish => '저장하고 끝내기';

  @override
  String get saveAndNext => '저장하고 다음';

  @override
  String get nothingToSort => '정리할 옷이 없어요';

  @override
  String get goBackButton => '돌아가기';

  @override
  String get allSeasons => '사계절';

  @override
  String suggestedSeasons(String seasons) {
    return '추천: $seasons';
  }

  @override
  String get takePhoto => '카메라로 촬영';

  @override
  String get chooseFromAlbum => '앨범에서 선택';

  @override
  String get useOriginalPhoto => '원본 사진 사용';

  @override
  String get useOriginalPhotoHint => '배경을 지운 사진 대신 찍은 그대로 보여요';

  @override
  String get removePhoto => '사진 제거';

  @override
  String get changeItemPhoto => '의류 사진 변경';

  @override
  String get addItemPhoto => '의류 사진 등록';

  @override
  String get addPhotoHint => '사진을 넣으면 색상을 골라 드려요';

  @override
  String get analyzingPhoto => '사진 분석 중…';

  @override
  String removeTagLabel(String tag) {
    return '$tag 태그 빼기';
  }

  @override
  String get tagExample => '예) 검정, 여름';

  @override
  String get addTag => '태그 추가';

  @override
  String attachTagLabel(String tag) {
    return '$tag 태그 붙이기';
  }

  @override
  String get wearCount => '착용 횟수';

  @override
  String get decreaseWearCount => '착용 횟수 줄이기';

  @override
  String get increaseWearCount => '착용 횟수 늘리기';

  @override
  String itemUnarchived(String name) {
    return '$name을(를) 옷장으로 꺼냈어요';
  }

  @override
  String get unarchiveFailed => '옷장으로 꺼내지 못했어요. 다시 시도해 주세요.';

  @override
  String get archiveTitle => '보관함';

  @override
  String get archiveLoadFailed => '보관함을 불러오지 못했어요';

  @override
  String get archiveIntro => '보관한 옷은 옷장·홈 통계·세탁 바구니에서 빠지고\n착용·세탁 기록은 그대로 남아요.';

  @override
  String get archiveEmpty => '보관한 옷이 없어요';

  @override
  String archivedOn(String date) {
    return '$date 보관';
  }

  @override
  String totalWearsMeta(int n) {
    return '총 착용 $n회';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return '$name 상세 보기, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return '$name 옷장으로 꺼내기';
  }

  @override
  String get unarchiveShort => '꺼내기';

  @override
  String get homeLoadFailed => '옷장 정보를 불러오지 못했어요';

  @override
  String homeGreeting(String greeting) {
    return '$greeting, 큐레이터님';
  }

  @override
  String get todaysWardrobe => '오늘의 옷장';

  @override
  String get laundryLoadFailed => '세탁 바구니를 불러오지 못했어요';

  @override
  String get laundryBasket => '세탁 바구니';

  @override
  String itemsWaiting(int n) {
    return '$n점 대기';
  }

  @override
  String moreItems(int n) {
    return '외 $n점';
  }

  @override
  String get openLaundry => '세탁 화면으로 ›';

  @override
  String expertTip(String tip) {
    return '전문가의 팁: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      '바구니가 비어 있어요. 옷장에서 옷을 길게 눌러 담거나 상세에서 \"세탁 바구니\"를 누르면 여기에 모여요.';

  @override
  String sortPending(int n) {
    return '정리 대기 $n벌';
  }

  @override
  String get sortPendingHint => '종류·색상·계절을 탭으로 골라 정리해요';

  @override
  String get statTotal => '전체 아이템';

  @override
  String get statClean => '깨끗한 의류';

  @override
  String get statNeedsCare => '관리 필요';

  @override
  String get logWearFailed => '착용을 기록하지 못했어요. 다시 시도해 주세요.';

  @override
  String get noLoggableItems => '기록할 수 있는 옷이 없어요';

  @override
  String loggedItemsForDay(String day, int n) {
    return '$day의 착용을 $n벌 기록했어요';
  }

  @override
  String get undo => '실행 취소';

  @override
  String get wearLogUndone => '착용 기록을 취소했어요';

  @override
  String get itemsLoadFailed => '옷 목록을 불러오지 못했어요';

  @override
  String get todayWearTitle => '오늘 입은 옷';

  @override
  String get todayWearEmptyHint => '옷을 등록하면 여기서 바로 착용을 기록할 수 있어요.';

  @override
  String get todayWearHint => '입은 옷을 눌러 고른 뒤 한 번에 기록하세요.';

  @override
  String get addFirstItem => '첫 옷 등록하기';

  @override
  String get logging => '기록 중…';

  @override
  String logTodayItems(int n) {
    return '오늘 $n벌 기록';
  }

  @override
  String get dateAndNote => '날짜·메모';

  @override
  String selectItemLabel(String name) {
    return '$name 선택';
  }

  @override
  String wearLoggedForDay(String day) {
    return '$day의 착용이 기록되었어요';
  }

  @override
  String get undoWearFailed => '착용 기록을 취소하지 못했어요. 다시 시도해 주세요.';

  @override
  String get changeWearDateFailed => '착용 날짜를 바꾸지 못했어요. 다시 시도해 주세요.';

  @override
  String wearDateChanged(String date) {
    return '착용 날짜를 $date로 바꿨어요';
  }

  @override
  String get changeBasketFailed => '세탁 바구니를 바꾸지 못했어요. 다시 시도해 주세요.';

  @override
  String get removedFromBasket => '세탁 바구니에서 제외됐어요';

  @override
  String get addedToBasket => '세탁 바구니에 담겼어요';

  @override
  String get editNoteFailed => '메모를 수정하지 못했어요. 다시 시도해 주세요.';

  @override
  String get noteEdited => '메모를 수정했어요';

  @override
  String get deleteWearFailed => '착용 기록을 삭제하지 못했어요. 다시 시도해 주세요.';

  @override
  String get wearDeleted => '착용 기록을 삭제했어요';

  @override
  String get archiveFailed => '보관하지 못했어요. 다시 시도해 주세요.';

  @override
  String get itemArchived => '보관함으로 옮겼어요. 기록은 그대로 남아요';

  @override
  String get itemBackInWardrobe => '옷장으로 다시 꺼냈어요';

  @override
  String get deleteItemFailed => '옷을 삭제하지 못했어요. 다시 시도해 주세요.';

  @override
  String get itemDeleted => '옷을 옷장에서 삭제했어요';

  @override
  String get itemLoadFailed => '옷 정보를 불러오지 못했어요';

  @override
  String get menuEdit => '수정하기';

  @override
  String get menuUnarchive => '옷장으로 꺼내기';

  @override
  String get menuArchive => '보관하기';

  @override
  String get menuDelete => '삭제하기';

  @override
  String get logWear => '착용 기록하기';

  @override
  String get logWearShort => '착용 기록';

  @override
  String get removeFromBasketShort => '바구니에서 제외';

  @override
  String get wearHistory => '착용 히스토리';

  @override
  String get archivedStatus => '보관 중';

  @override
  String get archivedNotice => '옷장·홈 통계·세탁 바구니에서 빠져 있어요. 착용·세탁 기록은 그대로 남아 있어요.';

  @override
  String get archiveDialogTitle => '이 옷을 보관할까요?';

  @override
  String get archiveDialogBody =>
      '옷장·홈 통계·세탁 바구니에서 빠지고\n사진과 착용·세탁 기록은 그대로 남아요.\n보관함에서 언제든 다시 꺼낼 수 있어요.';

  @override
  String get archiveReasonOptional => '보관 사유(선택)';

  @override
  String get archiveConfirm => '보관';

  @override
  String get deleteWearTitle => '이 착용 기록을 삭제할까요?';

  @override
  String get deleteWearBody => '삭제하면 옷의 착용 카운터와 상태가 함께 조정돼요. 되돌릴 수 없어요.';

  @override
  String get delete => '삭제';

  @override
  String get deleteItemTitle => '이 옷을 삭제할까요?';

  @override
  String get deleteItemBody =>
      '사진과 착용·세탁 기록까지 모두 지워지고\n되돌릴 수 없어요.\n기록을 남기려면 \'보관하기\'를 이용하세요.';

  @override
  String get editNote => '메모 편집';

  @override
  String get editNoteSubtitle => '이 착용 기록의 메모만 수정해요. 카운터·상태는 그대로 유지돼요.';

  @override
  String get editNoteExample => '예: 외부 행사, 약간 더웠음';

  @override
  String get noPhotoHint => '사진 없음 · 수정하기에서 추가할 수 있어요';

  @override
  String get editDate => '날짜 수정';

  @override
  String get deleteLog => '기록 삭제';

  @override
  String get historyLoadFailed => '착용 히스토리를 불러오지 못했어요';

  @override
  String get historyEmpty => '아직 기록된 이벤트가 없어요.';

  @override
  String get eventWashed => '세탁 완료';

  @override
  String get wearLog => '착용 기록';

  @override
  String get manageLog => '기록 관리';

  @override
  String get wearsSinceWash => '세탁 후 착용 횟수';

  @override
  String wearsOfCycle(int n) {
    return ' /$n회';
  }

  @override
  String washGoal(int n) {
    return '• 목표: $n회 착용 후 세탁';
  }

  @override
  String get totalWears => '총 착용 횟수';

  @override
  String get timesSuffix => '회';

  @override
  String get lastWashed => '마지막 세탁';

  @override
  String washedItems(int n) {
    return '$n점의 세탁이 완료됐어요';
  }

  @override
  String get washFailed => '세탁 완료 처리에 실패했어요. 다시 시도해 주세요.';

  @override
  String get laundryIntro =>
      '바구니에 담았거나 관리가 필요한 옷이에요.\n색과 관리 방법별로 나눠 빨고, 끝나면 완료 처리하세요.';

  @override
  String get washing => '세탁 완료 처리 중…';

  @override
  String get markSelectedWashed => '선택 항목 세탁 완료 처리';

  @override
  String laundryWaiting(int n) {
    return '세탁 대기 $n점';
  }

  @override
  String get clearSelection => '선택 해제';

  @override
  String get selectAll => '모두 선택';

  @override
  String get laundryEmpty => '세탁할 옷이 없어요.';

  @override
  String get clearGroup => '그룹 해제';

  @override
  String get selectGroup => '그룹 선택';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return '$name 상세 보기, $category · $care, 착용 $wears/$cycle';
  }

  @override
  String get backupSubject => '옷장이모 백업';

  @override
  String get backupCreating => '백업 파일을 만들고 있어요';

  @override
  String get backupFailed => '백업하지 못했어요';

  @override
  String get backupExportFailed => '백업 파일을 내보내지 못했어요';

  @override
  String get backupCanceled => '백업 저장을 취소했어요';

  @override
  String get backupExported => '백업 파일을 내보냈어요';

  @override
  String backupExportedMissing(int n) {
    return '백업 파일을 내보냈어요 · 사진 $n장은 찾지 못했어요';
  }

  @override
  String get restoreCanceled => '복원을 취소했어요';

  @override
  String get backupChecking => '백업 파일을 확인하고 있어요';

  @override
  String get restoreUnavailable => '복원할 수 없어요';

  @override
  String get restoring => '복원하고 있어요';

  @override
  String get restoreFailed => '복원하지 못했어요';

  @override
  String restoreDone(int items, int logs) {
    return '백업을 복원했어요 · 옷 $items벌, 기록 $logs건';
  }

  @override
  String get backupErrorFormat => '백업 파일을 읽을 수 없어요.\n손상되었거나 옷장이모 백업 파일이 아니에요.';

  @override
  String get backupErrorNewer =>
      '더 새로운 버전의 앱에서 만든 백업이에요.\n앱을 최신 버전으로 업데이트한 뒤 다시 시도해 주세요.';

  @override
  String get backupErrorVersion => '지원하지 않는 백업 형식이에요.';

  @override
  String get backupErrorStorage => '저장 공간이 부족해요.\n공간을 확보한 뒤 다시 시도해 주세요.';

  @override
  String get backupErrorIo => '파일을 처리하지 못했어요.\n잠시 후 다시 시도해 주세요.';

  @override
  String get backupErrorUnknown => '알 수 없는 문제가 생겼어요.\n잠시 후 다시 시도해 주세요.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\n기존 데이터는 그대로예요.';
  }

  @override
  String get restoreDialogTitle => '백업으로 복원할까요?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return '백업: $created\n옷 $items벌 · 기록 $logs건 · 사진 $photos장\n\n지금 옷장(옷 $currentItems벌 · 기록 $currentLogs건)은\n모두 지워지고 백업 내용으로 바뀌어요.\n되돌릴 수 없어요.';
  }

  @override
  String get restore => '복원';

  @override
  String get browserOpenFailed => '브라우저를 열 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get settingsLoadFailed => '설정을 불러오지 못했어요';

  @override
  String get settingsIntro => '앱 환경을 취향에 맞게 조정하세요.';

  @override
  String get manageItemsSection => '옷 관리';

  @override
  String get manageTags => '태그 관리';

  @override
  String get dataSection => '데이터';

  @override
  String get dataSectionCaption =>
      '백업 파일은 직접 고른 위치(파일 앱, iCloud Drive, Google Drive 등)에만 저장돼요. 옷 사진과 기록이 들어 있어요.';

  @override
  String get backupData => '데이터 백업';

  @override
  String get restoreFromBackup => '백업에서 복원';

  @override
  String get otherSection => '기타';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get appInfo => '앱 정보';

  @override
  String get photoAnalysisSection => '사진 분석';

  @override
  String get photoAnalysisCaptionAndroid =>
      '사진은 이 기기 안에서만 분석하고 밖으로 보내지 않아요. 다만 Google ML Kit가 기능 진단 정보(기기 모델·성능 지표 등)를 Google에 보낼 수 있어요. 분석 결과는 제안일 뿐이라 언제든 바꿀 수 있어요.';

  @override
  String get photoAnalysisCaption =>
      '사진은 이 기기 안에서만 분석하고 어디에도 보내지 않아요. 분석 결과는 제안일 뿐이라 언제든 바꿀 수 있어요.';

  @override
  String get suggestPhotoColors => '사진 색상 추천';

  @override
  String get alwaysOn => '항상 켜짐';

  @override
  String get autoRemoveBackground => '사진 배경 자동 제거';

  @override
  String get onDeviceAi => '기기 내 AI로 자세히 분석';

  @override
  String get onDeviceAiPreparing => '기기 내 AI로 자세히 분석 (모델 준비 중)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Apple Intelligence를 켜면 쓸 수 있어요';

  @override
  String get curatorInitial => '큐';

  @override
  String get curatorName => '큐레이터님';

  @override
  String get curatorSinceToday => '오늘부터 함께해요';

  @override
  String curatorMonths(int n) {
    return '$n개월 함께한 큐레이터';
  }

  @override
  String get reminderChangeFailed => '알림 설정을 바꾸지 못했어요. 다시 시도해 주세요.';

  @override
  String get notificationsDeniedTitle => '알림이 허용되지 않았어요';

  @override
  String get notificationsDeniedBody => '휴대폰 설정에서 옷장이모 알림을 허용한 뒤 다시 켜 주세요.';

  @override
  String get close => '닫기';

  @override
  String get openSettings => '설정 열기';

  @override
  String get openSettingsFailed => '휴대폰 설정을 열지 못했어요.';

  @override
  String get remindersSection => '알림';

  @override
  String get remindersCaption => '이 기기 안에서만 예약하고, 인터넷은 쓰지 않아요.';

  @override
  String get laundryReminder => '세탁 알림';

  @override
  String get laundryReminderDescription => '세탁할 옷이 있으면 알려요';

  @override
  String get weeklyReport => '주간 옷장 리포트';

  @override
  String get weeklyReportDescription => '일요일마다 한 주의 착용 기록을 알려요';

  @override
  String get unwornReminder => '오래 입지 않은 옷';

  @override
  String unwornReminderDescription(int days) {
    return '매달 첫 토요일에 $days일 넘게 안 입은 옷을 알려요';
  }

  @override
  String get reminderTime => '알림 시간';

  @override
  String get reminderTimeHint => '켜 둔 알림을 모두 이 시간에 보내요.';

  @override
  String get mergeTagsTitle => '태그를 합칠까요?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '\'$from\'($fromCount벌)을 \'$to\'($toCount벌)에 합쳐요. 두 태그가 모두 붙은 옷은 하나로 정리돼요.';
  }

  @override
  String get merge => '합치기';

  @override
  String get changeTagFailed => '태그를 바꾸지 못했어요. 다시 시도해 주세요.';

  @override
  String tagMerged(String tag) {
    return '\'$tag\' 태그로 합쳤어요';
  }

  @override
  String tagRenamed(String tag) {
    return '\'$tag\'(으)로 이름을 바꿨어요';
  }

  @override
  String deleteTagTitle(String tag) {
    return '\'$tag\' 태그를 지울까요?';
  }

  @override
  String deleteTagBody(int n) {
    return '$n벌에서 태그만 떼어요. 옷과 착용 기록은 그대로 남아요.';
  }

  @override
  String get deleteTagConfirm => '지우기';

  @override
  String get deleteTagFailed => '태그를 지우지 못했어요. 다시 시도해 주세요.';

  @override
  String tagDeleted(String tag) {
    return '\'$tag\' 태그를 지웠어요';
  }

  @override
  String get tagsLoadFailed => '태그를 불러오지 못했어요';

  @override
  String get tagManageIntro =>
      '이름을 바꾸면 태그가 붙은 모든 옷에 반영돼요. 이미 있는 이름으로 바꾸면 두 태그를 합쳐요. 태그를 지워도 옷과 착용 기록은 남아요.';

  @override
  String get tagsEmpty => '아직 만든 태그가 없어요.\n옷 수정 화면이나 옷장 다중 선택에서 붙일 수 있어요.';

  @override
  String itemCount(int n) {
    return '$n벌';
  }

  @override
  String renameTagLabel(String tag) {
    return '\'$tag\' 이름 변경';
  }

  @override
  String deleteTagLabel(String tag) {
    return '\'$tag\' 삭제';
  }

  @override
  String get renameTagTitle => '태그 이름 변경';

  @override
  String get newName => '새 이름';

  @override
  String get change => '변경';

  @override
  String bucketAll(String bucket) {
    return '$bucket 전체';
  }

  @override
  String get readyToWear => '입을 수 있음';

  @override
  String seasonItems(String season) {
    return '$season 옷';
  }

  @override
  String get all => '전체';

  @override
  String get noTagToRemove => '뗄 태그가 없었어요';

  @override
  String get tagAlreadyAttached => '이미 모두 붙어 있어요';

  @override
  String tagRemovedFromItems(int n, String tag) {
    return '$n벌에서 $tag 태그를 뗐어요';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    return '$n벌에 $tag 태그를 붙였어요';
  }

  @override
  String editTagsForSelected(int n) {
    return '선택한 $n벌 태그 편집';
  }

  @override
  String get tagsToAdd => '붙일 태그';

  @override
  String get newTagHint => '새 태그 입력 (예: 검정, 여름)';

  @override
  String get attach => '붙이기';

  @override
  String get attachExistingTags => '이미 쓴 태그 붙이기';

  @override
  String get detachFromSelected => '선택한 옷에서 떼기';

  @override
  String detachTagLabel(String tag, int n) {
    return '$tag 태그 떼기, $n벌';
  }

  @override
  String get detachTagHint => '태그를 떼도 옷과 착용 기록은 그대로 남아요.';

  @override
  String processingCount(int n) {
    return '$n개 처리 중…';
  }

  @override
  String selectedCount(int n) {
    return '$n개 선택';
  }

  @override
  String filterSummaryLabel(String summary) {
    return '필터: $summary';
  }

  @override
  String get resetSelection => '선택 초기화';

  @override
  String get exitSelection => '선택 종료';

  @override
  String get actionFailed => '작업을 완료하지 못했어요. 다시 시도해 주세요.';

  @override
  String get logWearFailedKeepSelection => '착용을 기록하지 못했어요. 선택은 그대로 두었어요.';

  @override
  String skippedItems(int n) {
    return ' ($n벌 제외)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    return '$day의 착용을 $n벌 기록했어요$skipped';
  }

  @override
  String get addToBasketFailed => '세탁 바구니에 담지 못했어요. 다시 시도해 주세요.';

  @override
  String get allInBasketAlready => '이미 모두 세탁 바구니에 있어요';

  @override
  String itemsAddedToBasket(int n) {
    return '$n점을 세탁 바구니에 담았어요';
  }

  @override
  String get noSearchResults => '검색 결과가 없습니다.';

  @override
  String get wardrobeEmpty => '아직 등록된 옷이 없어요.\n오른쪽 위 + 버튼으로 첫 옷을 등록해 보세요.';

  @override
  String get myWardrobe => '내 옷장';

  @override
  String get wardrobeIntro => '청결도와 착용 빈도에 따라 정리된 컬렉션입니다.';

  @override
  String get wardrobeLoadFailed => '옷장을 불러오지 못했어요';

  @override
  String get addToBasketShort => '바구니에 담기';

  @override
  String get detailFilter => '상세 필터';

  @override
  String get detailFilterHint => '같은 줄에서 고른 값은 하나라도 맞으면, 다른 줄과는 모두 맞아야 보여요.';

  @override
  String showItems(int n) {
    return '$n벌 보기';
  }

  @override
  String resultCount(int n) {
    return '결과 $n벌';
  }

  @override
  String get resetFilters => '조건 초기화';

  @override
  String get todayWearLogged => '오늘의 착용이 기록되었어요';

  @override
  String quickActionsLabel(String name) {
    return '$name 빠른 동작';
  }

  @override
  String get removeFromBasket => '세탁 바구니에서 빼기';

  @override
  String get addToBasket => '세탁 바구니에 담기';

  @override
  String get findByTag => '태그로 찾기';

  @override
  String get findByTagHint => '고른 태그 중 하나라도 붙은 옷을 보여줘요. 종류·용도 조건과는 함께 적용돼요.';

  @override
  String get showAll => '전체 보기';

  @override
  String applyTags(int n) {
    return '$n개 태그 적용';
  }

  @override
  String detailFilterActive(int n) {
    return '상세 필터 $n개 적용됨';
  }

  @override
  String seasonFilterHint(String season) {
    return '계절에 $season이 있거나 계절을 정하지 않은 옷이에요.';
  }

  @override
  String get readyFilterHint =>
      '관리 권장(세탁 필요) 전이고 세탁 바구니에 없는 옷이에요. 기록된 상태 기준이니 실제 상태는 직접 확인해 주세요.';

  @override
  String get searchHint => '옷 이름·색상·브랜드·태그 검색';

  @override
  String get clearSearch => '검색어 지우기';

  @override
  String tagFilterSingle(String tag) {
    return '태그: $tag';
  }

  @override
  String tagFilterCount(int n) {
    return '태그 $n개';
  }

  @override
  String get sortStatusShort => '상태순';

  @override
  String get sortRecentShort => '최근 착용순';

  @override
  String get sortMostWornShort => '착용 빈도순';

  @override
  String get sortStatus => '정렬: 상태순 (깨끗한 옷 먼저)';

  @override
  String get sortRecent => '정렬: 최근 착용순';

  @override
  String get sortMostWorn => '정렬: 착용 빈도순';

  @override
  String get sortPicker => '정렬 방식 선택';

  @override
  String sortLabel(String sort) {
    return '정렬: $sort';
  }

  @override
  String initFailed(String error) {
    return '앱 초기화에 실패했어요.\n$error';
  }

  @override
  String get subTypeTshirt => '티셔츠';

  @override
  String get subTypeShirt => '셔츠·블라우스';

  @override
  String get subTypeKnit => '니트';

  @override
  String get subTypeSweatshirt => '맨투맨';

  @override
  String get subTypeHoodie => '후드티';

  @override
  String get subTypeSleeveless => '민소매';

  @override
  String get subTypePolo => '폴로';

  @override
  String get subTypeJeans => '청바지';

  @override
  String get subTypeSlacks => '슬랙스';

  @override
  String get subTypeCottonPants => '면바지';

  @override
  String get subTypeShorts => '반바지';

  @override
  String get subTypeSkirt => '스커트';

  @override
  String get subTypeJogger => '트레이닝 바지';

  @override
  String get subTypeLeggings => '레깅스';

  @override
  String get subTypeCoat => '코트';

  @override
  String get subTypePadding => '패딩';

  @override
  String get subTypeJacket => '재킷';

  @override
  String get subTypeBlazer => '블레이저';

  @override
  String get subTypeJumper => '점퍼';

  @override
  String get subTypeCardigan => '카디건';

  @override
  String get subTypeVest => '조끼';

  @override
  String get subTypeDress => '원피스';

  @override
  String get subTypeJumpsuit => '점프수트';

  @override
  String get subTypeSneakers => '운동화';

  @override
  String get subTypeDressShoes => '구두';

  @override
  String get subTypeBoots => '부츠';

  @override
  String get subTypeSandals => '샌들·슬리퍼';

  @override
  String get subTypeLoafers => '로퍼';

  @override
  String get subTypeBackpack => '백팩';

  @override
  String get subTypeShoulderBag => '숄더백';

  @override
  String get subTypeToteBag => '토트백';

  @override
  String get subTypeCrossBag => '크로스백';

  @override
  String get subTypeClutch => '클러치';

  @override
  String get subTypeHat => '모자';

  @override
  String get subTypeScarf => '머플러·스카프';

  @override
  String get subTypeBelt => '벨트';

  @override
  String get subTypeGloves => '장갑';

  @override
  String get subTypeSocks => '양말';

  @override
  String get subTypeJewelry => '주얼리';

  @override
  String get subTypeWatch => '시계';

  @override
  String get subTypeEyewear => '안경·선글라스';

  @override
  String get subTypeTie => '넥타이';

  @override
  String get colorBlack => '검정';

  @override
  String get colorWhite => '흰색';

  @override
  String get colorGray => '회색';

  @override
  String get colorIvory => '아이보리';

  @override
  String get colorBeige => '베이지';

  @override
  String get colorCamel => '카멜';

  @override
  String get colorBrown => '브라운';

  @override
  String get colorNavy => '네이비';

  @override
  String get colorBlue => '파랑';

  @override
  String get colorSkyblue => '하늘';

  @override
  String get colorDenim => '데님';

  @override
  String get colorGreen => '초록';

  @override
  String get colorKhaki => '카키';

  @override
  String get colorRed => '빨강';

  @override
  String get colorBurgundy => '버건디';

  @override
  String get colorPink => '분홍';

  @override
  String get colorPurple => '보라';

  @override
  String get colorYellow => '노랑';

  @override
  String get colorOrange => '주황';

  @override
  String get materialCotton => '면';

  @override
  String get materialWool => '울·니트';

  @override
  String get materialCashmere => '캐시미어';

  @override
  String get materialDenim => '데님';

  @override
  String get materialLeather => '가죽';

  @override
  String get materialLinen => '린넨';

  @override
  String get materialSilk => '실크';

  @override
  String get materialSynthetic => '기능성·합성';

  @override
  String get patternSolid => '무지';

  @override
  String get patternStripe => '스트라이프';

  @override
  String get patternCheck => '체크';

  @override
  String get patternDot => '도트';

  @override
  String get patternGraphic => '그래픽·로고';

  @override
  String get patternFloral => '플로럴';

  @override
  String get categoryOuter => '아우터';

  @override
  String get categoryTop => '상의';

  @override
  String get categoryBottom => '하의';

  @override
  String get categoryOnepiece => '원피스';

  @override
  String get categoryShoes => '신발';

  @override
  String get categoryBag => '가방';

  @override
  String get categoryAccessory => '액세서리';

  @override
  String get categoryActivewear => '운동복';

  @override
  String get categoryEtc => '기타';

  @override
  String get categoryUncategorized => '미분류';

  @override
  String get bucketOthers => '그 외';

  @override
  String get seasonSpring => '봄';

  @override
  String get seasonSummer => '여름';

  @override
  String get seasonAutumn => '가을';

  @override
  String get seasonWinter => '겨울';

  @override
  String get archiveReasonNone => '사유 없음';

  @override
  String get archiveReasonSeasonal => '계절 보관';

  @override
  String get archiveReasonNoLongerOwned => '더 이상 갖고 있지 않음';

  @override
  String get purposeSport => '운동';

  @override
  String get purposeDaily => '데일리';

  @override
  String get purposeWork => '출근';

  @override
  String get purposeOuting => '외출·모임';

  @override
  String get purposeFormal => '격식';

  @override
  String get purposeTravel => '여행';

  @override
  String get purposeHome => '홈웨어';

  @override
  String get careDryClean => '드라이클리닝';

  @override
  String get careMachine => '기계세탁';

  @override
  String get careHandWash => '핸드워시';

  @override
  String get careUnspecified => '미지정';

  @override
  String get washGroupHandCare => '손세탁·드라이';

  @override
  String get washGroupDenim => '데님';

  @override
  String get washGroupLight => '흰옷·밝은색';

  @override
  String get washGroupDark => '어두운색·색깔 옷';

  @override
  String get washGroupUnsorted => '색상 미지정';

  @override
  String get untitledItem => '이름 없는 옷';

  @override
  String get autoNameGenericItem => '옷';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$color $kind';
  }

  @override
  String get greetingMorning => '좋은 아침입니다';

  @override
  String get greetingAfternoon => '좋은 오후입니다';

  @override
  String get greetingEvening => '좋은 저녁입니다';

  @override
  String daysAgo(int n) {
    return '$n일 전';
  }

  @override
  String get reminderLaundryTitle => '세탁할 옷이 있어요';

  @override
  String reminderLaundryBody(int n) {
    return '세탁을 기다리는 옷이 $n벌이에요.';
  }

  @override
  String get reminderWeeklyTitle => '이번 주 옷장 리포트';

  @override
  String get reminderWeeklyEmptyBody => '이번 주 착용 기록이 아직 없어요. 오늘 입은 옷부터 남겨 보세요.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return '이번 주에 옷 $items벌을 $wears번 입었어요.';
  }

  @override
  String get reminderUnwornTitle => '오래 입지 않은 옷이 있어요';

  @override
  String reminderUnwornBody(int days, int n) {
    return '$days일 넘게 입지 않은 옷이 $n벌이에요. 한번 꺼내 보세요.';
  }

  @override
  String filterOr(String a, String b) {
    return '$a 또는 $b';
  }

  @override
  String filterColors(String values) {
    return '색상: $values';
  }

  @override
  String filterSeasons(String values) {
    return '계절: $values';
  }

  @override
  String filterPurpose(String value) {
    return '용도: $value';
  }

  @override
  String filterTags(String values) {
    return '태그: $values';
  }

  @override
  String filterQuery(String query) {
    return '검색 \"$query\"';
  }

  @override
  String get iosCameraUsage =>
      '옷 사진을 촬영해 옷장에 등록하려면 카메라 접근이 필요해요. 촬영한 사진은 이 기기에만 저장돼요.';

  @override
  String get iosPhotoLibraryUsage =>
      '옷 사진을 앨범에서 골라 옷장에 등록하려면 사진 접근이 필요해요. 선택한 사진은 이 기기에만 저장돼요.';

  @override
  String get nameKeywordsSubTypes => '';

  @override
  String get nameKeywordsColors => '';

  @override
  String get nameKeywordsMaterials => '';

  @override
  String get nameKeywordsPatterns => '';

  @override
  String get laundryTip1 => '린넨 소재는 찬물에 세탁하여 천연 섬유의 조직을 보호하세요.';

  @override
  String get laundryTip2 => '캐시미어 니트는 핸드워시 후 평평하게 펼쳐 그늘에서 말리세요.';

  @override
  String get laundryTip3 => '데님은 뒤집어서 찬물 세탁하면 색바램을 늦출 수 있어요.';

  @override
  String get laundryTip4 => '실크 블라우스는 중성 세제와 핸드워시가 가장 안전해요.';

  @override
  String get laundryTip5 => '다크 컬러 의류는 색상별로 분리해 첫 세탁을 따로 진행하세요.';

  @override
  String get laundryTip6 => '울 코트는 시즌 종료 시 드라이클리닝 후 통풍 좋은 곳에 보관하세요.';

  @override
  String get laundryTip7 => '흰 티셔츠는 햇볕에 잠시 말려 자연 표백 효과를 얻을 수 있어요.';

  @override
  String get laundryTip8 => '타월·이불 등 두꺼운 천은 다른 옷과 따로 세탁해야 마찰을 줄일 수 있어요.';

  @override
  String get laundryTip9 => '탈수 시간을 1분 줄이면 의류 수명이 길어진다는 연구가 있어요.';

  @override
  String get laundryTip10 => '외출 후 옷을 옷장에 바로 넣지 말고 30분 환기를 시키면 냄새 흡착이 줄어요.';
}
