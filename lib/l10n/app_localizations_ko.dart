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
  String get overviewNotificationEmptyText => '메모 내용을 입력하세요';

  @override
  String get overviewNoNotesText => '메모가 없습니다';

  @override
  String get overviewImportOptionText => '가져오기';

  @override
  String get overviewExportOptionText => '내보내기';

  @override
  String get overviewNotificationExported => '메모를 내보냈습니다';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메모 $count개를 가져왔습니다',
      zero: '가져올 새 메모가 없습니다',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed => '이 파일은 메모 백업이 아닙니다';

  @override
  String get overviewNotificationBackupUnsupported =>
      '이 백업은 최신 버전의 앱에서 만들어졌습니다';

  @override
  String get overviewNotificationActionFailed => '문제가 발생했습니다. 다시 시도해 주세요.';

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
  String get overviewNotificationNotAllLoaded =>
      '일부 메모를 불러올 수 없어 아무 작업도 하지 않았습니다. 다시 시도해 주세요.';

  @override
  String get overviewNoMatchesText => '일치하는 메모가 없습니다';
}
