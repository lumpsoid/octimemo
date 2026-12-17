// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get overviewInputSearchHint => '메모 검색…';

  @override
  String get overviewOptionsMenuLabel => '옵션';

  @override
  String get overviewDatePickerLabel => '날짜로 필터링';

  @override
  String get search => '검색';

  @override
  String get close => '닫기';

  @override
  String get overviewNotificationNoteCopied => '클립보드에 복사되었습니다';

  @override
  String get overviewNotificationDeleteText => '메모가 삭제되었습니다';

  @override
  String get overviewNotificationDeleteUndoButton => '실행 취소';

  @override
  String get overviewGlobalInputHint => '메모를 입력하세요…';

  @override
  String get overviewNoNotesText => '메모가 없습니다';

  @override
  String get overviewImportOptionText => '가져오기';

  @override
  String get overviewExportOptionText => '내보내기';

  @override
  String get transferFailedBackupMalformed => '이 파일은 메모 백업이 아닙니다';

  @override
  String get transferFailedBackupUnsupported =>
      '이 백업은 최신 버전의 앱에서 만들어졌습니다. 가져오려면 앱을 업데이트하세요.';

  @override
  String get overviewLoadFailedText => '메모를 불러올 수 없습니다';

  @override
  String get overviewExportDialogTitle => '백업을 저장할 위치를 선택하세요';

  @override
  String get overviewImportDialogTitle => '가져올 메모 백업을 선택하세요';

  @override
  String get overviewLoadingOlderText => '이전 메모를 불러오는 중…';

  @override
  String get overviewOlderFailedText => '이전 메모를 불러올 수 없습니다. 탭하여 다시 시도하세요.';

  @override
  String get transferFailedNotLoaded =>
      '일부 메모를 불러올 수 없어 아무 작업도 하지 않았습니다. 다시 시도해 주세요.';

  @override
  String get overviewNoMatchesText => '일치하는 메모가 없습니다';

  @override
  String get transferExportTitle => '메모 내보내기';

  @override
  String get transferImportTitle => '메모 가져오기';

  @override
  String get transferExportWaitingHint => '불러오기가 끝나면 내보내기를 계속합니다.';

  @override
  String get transferImportWaitingHint => '불러오기가 끝나면 가져오기를 계속합니다.';

  @override
  String get transferImportingText => '메모를 가져오는 중…';

  @override
  String get transferExportedText => '메모를 내보냈습니다';

  @override
  String get transferImportedText => '가져오기 완료';

  @override
  String get transferStatFile => '파일';

  @override
  String get transferStatNotesSaved => '저장한 메모';

  @override
  String get transferStatNotesInFile => '파일의 메모';

  @override
  String get transferStatNotesAdded => '추가된 새 메모';

  @override
  String get transferStatNotesSkipped => '이미 있어 건너뜀';

  @override
  String get transferDoneButton => '완료';

  @override
  String get overviewSettingsOptionText => '설정';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsAppearanceSection => '화면';

  @override
  String get settingsThemeTitle => '테마';

  @override
  String get settingsThemeSystem => '시스템 기본값';

  @override
  String get settingsThemeLight => '밝게';

  @override
  String get settingsThemeDark => '어둡게';

  @override
  String get settingsThemeBlack => '검정';

  @override
  String get settingsSaveFailedText => '설정을 저장하지 못했습니다';

  @override
  String get settingsLanguageTitle => '언어';

  @override
  String get settingsLanguageSystem => '시스템 언어';

  @override
  String get settingsNotesSection => '메모';

  @override
  String get settingsDateTitle => '날짜 형식';

  @override
  String get settingsDateIso => '연-월-일';

  @override
  String get settingsDateRegional => '지역 형식';

  @override
  String get settingsDateRelative => '상대 시간';

  @override
  String get dateJustNow => '방금';

  @override
  String dateMinutesAgo(int count) {
    return '$count분 전';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count시간 전';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count일 전';
  }

  @override
  String get settingsSwipeTitle => '스와이프 동작';

  @override
  String get settingsSwipeEditTowardEnd => '오른쪽으로 밀어 편집, 왼쪽으로 밀어 삭제';

  @override
  String get settingsSwipeEditTowardStart => '왼쪽으로 밀어 편집, 오른쪽으로 밀어 삭제';

  @override
  String get settingsConfirmDeleteTitle => '삭제 전에 확인';

  @override
  String get deleteNoteQuestion => '이 메모를 삭제할까요?';

  @override
  String get deleteNoteButton => '삭제';

  @override
  String get settingsEnterSendsTitle => 'Enter 키로 메모 저장';

  @override
  String get settingsEnterSendsSubtitle => '끄면 Enter 키로 줄을 바꿉니다';

  @override
  String get settingsTextSizeTitle => '글자 크기';

  @override
  String get settingsTextSizeSmall => '작게';

  @override
  String get settingsTextSizeNormal => '기본';

  @override
  String get settingsTextSizeLarge => '크게';

  @override
  String get settingsTextSizeLargest => '아주 크게';

  @override
  String get settingsCompactListTitle => '좁게 보기';

  @override
  String get settingsCompactListSubtitle => '메모 사이 간격을 줄입니다';

  @override
  String get discardEditQuestion => '편집 중인 메모의 변경 사항을 삭제할까요?';

  @override
  String get discardEditButton => '버리기';

  @override
  String get keepEditingButton => '계속 편집';

  @override
  String overviewEditingLabel(String date) {
    return '메모 편집 중 · $date';
  }

  @override
  String get overviewSendTooltip => '메모 저장';

  @override
  String get overviewCancelEditTooltip => '편집 취소';

  @override
  String get overviewDateFilterClear => '날짜 필터 해제';

  @override
  String get overviewNotificationSavedHidden => '저장됨, 현재 필터로 숨겨짐';

  @override
  String get overviewNotificationShowButton => '보기';

  @override
  String get noteActionEdit => '편집';

  @override
  String get overviewNotificationEditedText => '메모를 수정했습니다';

  @override
  String get retry => '다시 시도';

  @override
  String get failedSaveText => '메모를 저장하지 못했습니다. 입력한 내용은 그대로 있습니다. 다시 시도하세요.';

  @override
  String get failedDeleteText => '메모를 삭제하지 못했습니다. 목록에 다시 표시됩니다. 다시 시도하세요.';

  @override
  String get failedUndoText => '실행 취소하지 못했습니다. 다시 시도를 누르세요.';

  @override
  String get failedCopyText => '메모를 클립보드에 복사하지 못했습니다. 다시 시도하세요.';

  @override
  String get failedFileWriteText =>
      '백업 파일을 쓰지 못했습니다. 다시 시도하거나 다른 저장 위치를 선택하세요.';

  @override
  String get failedFileReadText => '파일을 읽지 못했습니다. 다시 시도하거나 다른 파일을 선택하세요.';

  @override
  String get failedImportStoreText =>
      '가져온 메모를 저장하지 못해 아무것도 바뀌지 않았습니다. 다시 시도하세요.';

  @override
  String get overviewAboutOptionText => '정보';

  @override
  String get howItWorksTitle => '사용 방법';

  @override
  String get howItWorksIntro => 'Octimemo 사용 방법:';

  @override
  String get howItWorksWrite => '아래 입력란에 쓰고 화살표를 눌러 저장하세요. Enter 키는 줄을 바꿉니다.';

  @override
  String get howItWorksWriteEnterSends => '아래 입력란에 쓰고 Enter 키나 화살표를 눌러 저장하세요.';

  @override
  String get howItWorksUndo => '이어서 나오는 메시지의 실행 취소로 삭제한 메모를 되돌릴 수 있습니다.';

  @override
  String get howItWorksLongPress => '메모를 길게 누르면 편집, 복사, 삭제할 수 있습니다.';

  @override
  String get howItWorksOptions => '아래 막대의 옵션: 백업, 설정, 이 안내.';

  @override
  String get howItWorksSearch => '메모를 검색합니다.';

  @override
  String get howItWorksDate => '하루치 메모만 표시합니다.';

  @override
  String get overviewClearFiltersButton => '필터 해제';
}
