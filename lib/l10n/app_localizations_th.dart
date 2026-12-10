// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get overviewInputSearchHint => 'ค้นหา';

  @override
  String get overviewOptionsMenuLabel => 'ตัวเลือก';

  @override
  String get overviewDatePickerLabel => 'กรองตามวันที่';

  @override
  String get search => 'ค้นหา';

  @override
  String get close => 'ปิด';

  @override
  String get overviewNotificationNoteCopied =>
      'คัดลอกข้อความบันทึกไปยังคลิปบอร์ดแล้ว';

  @override
  String get overviewNotificationDeleteText => 'บันทึกถูกลบ';

  @override
  String get overviewNotificationDeleteUndoButton => 'เลิกทำ';

  @override
  String get overviewGlobalInputHint => 'กรอกบันทึกของคุณ...';

  @override
  String get overviewNotificationEmptyText => 'ช่องข้อความว่างเปล่า';

  @override
  String get overviewNoNotesText => 'ไม่มีบันทึก';

  @override
  String get overviewImportOptionText => 'นำเข้า';

  @override
  String get overviewExportOptionText => 'ส่งออก';

  @override
  String get overviewTitleText => 'บันทึกย่อ';

  @override
  String get overviewTitleFilteredText => 'บันทึกย่อที่กรองแล้ว';

  @override
  String get overviewNotificationExported => 'ส่งออกบันทึกแล้ว';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้าบันทึก $count รายการแล้ว',
      zero: 'ไม่มีบันทึกใหม่ให้นำเข้า',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'ไฟล์นี้ไม่ใช่ข้อมูลสำรองของบันทึก';

  @override
  String get overviewNotificationBackupUnsupported =>
      'ข้อมูลสำรองนี้สร้างจากแอปเวอร์ชันที่ใหม่กว่า';

  @override
  String get overviewNotificationActionFailed =>
      'เกิดข้อผิดพลาด โปรดลองอีกครั้ง';

  @override
  String get overviewLoadFailedText => 'โหลดบันทึกไม่ได้';

  @override
  String get overviewExportDialogTitle => 'เลือกตำแหน่งที่จะจัดเก็บข้อมูลสำรอง';

  @override
  String get overviewImportDialogTitle =>
      'เลือกข้อมูลสำรองของบันทึกที่จะนำเข้า';

  @override
  String get overviewLoadingOlderText => 'กำลังโหลดบันทึกที่เก่ากว่า…';

  @override
  String get overviewOlderFailedText =>
      'โหลดบันทึกที่เก่ากว่าไม่ได้ แตะเพื่อลองอีกครั้ง';

  @override
  String get overviewNotificationNotAllLoaded =>
      'โหลดบันทึกได้ไม่ครบ จึงไม่มีการดำเนินการใดๆ โปรดลองอีกครั้ง';
}
