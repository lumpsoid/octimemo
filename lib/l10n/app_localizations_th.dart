// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get overviewInputSearchHint => 'ค้นหาบันทึก…';

  @override
  String get overviewOptionsMenuLabel => 'ตัวเลือก';

  @override
  String get overviewDatePickerLabel => 'กรองตามวันที่';

  @override
  String get search => 'ค้นหา';

  @override
  String get close => 'ปิด';

  @override
  String get overviewNotificationNoteCopied => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get overviewNotificationDeleteText => 'ลบบันทึกแล้ว';

  @override
  String get overviewNotificationDeleteUndoButton => 'เลิกทำ';

  @override
  String get overviewGlobalInputHint => 'พิมพ์บันทึก…';

  @override
  String get overviewNoNotesText => 'ไม่มีบันทึก';

  @override
  String get overviewImportOptionText => 'นำเข้า';

  @override
  String get overviewExportOptionText => 'ส่งออก';

  @override
  String get transferFailedBackupMalformed =>
      'ไฟล์นี้ไม่ใช่ข้อมูลสำรองของบันทึก';

  @override
  String get transferFailedBackupUnsupported =>
      'ข้อมูลสำรองนี้สร้างจากแอปเวอร์ชันที่ใหม่กว่า อัปเดตแอปเพื่อนำเข้า';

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
  String get transferFailedNotLoaded =>
      'โหลดบันทึกได้ไม่ครบ จึงไม่มีการดำเนินการใดๆ โปรดลองอีกครั้ง';

  @override
  String get overviewNoMatchesText => 'ไม่พบบันทึกที่ตรงกัน';

  @override
  String get transferExportTitle => 'ส่งออกโน้ต';

  @override
  String get transferImportTitle => 'นำเข้าโน้ต';

  @override
  String get transferExportWaitingHint => 'การส่งออกจะดำเนินต่อเมื่อโหลดเสร็จ';

  @override
  String get transferImportWaitingHint => 'การนำเข้าจะดำเนินต่อเมื่อโหลดเสร็จ';

  @override
  String get transferImportingText => 'กำลังนำเข้าโน้ต…';

  @override
  String get transferExportedText => 'ส่งออกโน้ตแล้ว';

  @override
  String get transferImportedText => 'นำเข้าเสร็จแล้ว';

  @override
  String get transferStatFile => 'ไฟล์';

  @override
  String get transferStatNotesSaved => 'โน้ตที่บันทึก';

  @override
  String get transferStatNotesInFile => 'โน้ตในไฟล์';

  @override
  String get transferStatNotesAdded => 'โน้ตใหม่ที่เพิ่ม';

  @override
  String get transferStatNotesSkipped => 'มีอยู่แล้ว ข้ามไป';

  @override
  String get transferDoneButton => 'เสร็จ';

  @override
  String get overviewSettingsOptionText => 'การตั้งค่า';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsAppearanceSection => 'รูปลักษณ์';

  @override
  String get settingsThemeTitle => 'ธีม';

  @override
  String get settingsThemeSystem => 'ตามระบบ';

  @override
  String get settingsThemeLight => 'สว่าง';

  @override
  String get settingsThemeDark => 'มืด';

  @override
  String get settingsThemeBlack => 'ดำสนิท';

  @override
  String get settingsSaveFailedText => 'บันทึกการตั้งค่าไม่สำเร็จ';

  @override
  String get settingsLanguageTitle => 'ภาษา';

  @override
  String get settingsLanguageSystem => 'ภาษาของระบบ';

  @override
  String get settingsNotesSection => 'บันทึก';

  @override
  String get settingsDateTitle => 'รูปแบบวันที่';

  @override
  String get settingsDateIso => 'ปี-เดือน-วัน';

  @override
  String get settingsDateRegional => 'ตามภูมิภาค';

  @override
  String get settingsDateRelative => 'แบบสัมพัทธ์';

  @override
  String get dateJustNow => 'เมื่อสักครู่';

  @override
  String dateMinutesAgo(int count) {
    return '$count นาทีที่แล้ว';
  }

  @override
  String dateHoursAgo(int count) {
    return '$count ชม. ที่แล้ว';
  }

  @override
  String dateDaysAgo(int count) {
    return '$count วันที่แล้ว';
  }

  @override
  String get settingsSwipeTitle => 'การปัด';

  @override
  String get settingsSwipeEditTowardEnd => 'ปัดขวาเพื่อแก้ไข ปัดซ้ายเพื่อลบ';

  @override
  String get settingsSwipeEditTowardStart => 'ปัดซ้ายเพื่อแก้ไข ปัดขวาเพื่อลบ';

  @override
  String get settingsConfirmDeleteTitle => 'ถามก่อนลบ';

  @override
  String get deleteNoteQuestion => 'ลบบันทึกนี้หรือไม่';

  @override
  String get deleteNoteButton => 'ลบ';

  @override
  String get settingsEnterSendsTitle => 'ปุ่ม Enter บันทึกโน้ต';

  @override
  String get settingsEnterSendsSubtitle =>
      'เมื่อปิด ปุ่ม Enter จะขึ้นบรรทัดใหม่';

  @override
  String get settingsTextSizeTitle => 'ขนาดตัวอักษร';

  @override
  String get settingsTextSizeSmall => 'เล็ก';

  @override
  String get settingsTextSizeNormal => 'ค่าเริ่มต้น';

  @override
  String get settingsTextSizeLarge => 'ใหญ่';

  @override
  String get settingsTextSizeLargest => 'ใหญ่ที่สุด';

  @override
  String get settingsCompactListTitle => 'รายการแบบกะทัดรัด';

  @override
  String get settingsCompactListSubtitle => 'ลดระยะห่างระหว่างบันทึก';

  @override
  String get discardEditQuestion =>
      'ทิ้งการเปลี่ยนแปลงของโน้ตที่กำลังแก้ไขหรือไม่';

  @override
  String get discardEditButton => 'ทิ้ง';

  @override
  String get keepEditingButton => 'แก้ไขต่อ';

  @override
  String overviewEditingLabel(String date) {
    return 'กำลังแก้ไขโน้ต · $date';
  }

  @override
  String get overviewSendTooltip => 'บันทึกโน้ต';

  @override
  String get overviewCancelEditTooltip => 'ยกเลิกการแก้ไข';

  @override
  String get overviewDateFilterClear => 'ล้างตัวกรองวันที่';

  @override
  String get overviewNotificationSavedHidden =>
      'บันทึกแล้ว แต่ถูกซ่อนโดยตัวกรองปัจจุบัน';

  @override
  String get overviewNotificationShowButton => 'แสดง';

  @override
  String get noteActionEdit => 'แก้ไข';

  @override
  String get overviewNotificationEditedText => 'อัปเดตโน้ตแล้ว';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get failedSaveText =>
      'บันทึกโน้ตไม่สำเร็จ ข้อความยังอยู่ในช่อง ลองอีกครั้ง';

  @override
  String get failedDeleteText =>
      'ลบโน้ตไม่สำเร็จ โน้ตกลับมาอยู่ในรายการแล้ว ลองอีกครั้ง';

  @override
  String get failedUndoText => 'เลิกทำไม่สำเร็จ แตะลองอีกครั้ง';

  @override
  String get failedCopyText => 'คัดลอกโน้ตไปยังคลิปบอร์ดไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get failedFileWriteText =>
      'เขียนไฟล์สำรองข้อมูลไม่สำเร็จ ลองอีกครั้งหรือเลือกที่บันทึกอื่น';

  @override
  String get failedFileReadText =>
      'อ่านไฟล์นั้นไม่สำเร็จ ลองอีกครั้งหรือเลือกไฟล์อื่น';

  @override
  String get failedImportStoreText =>
      'จัดเก็บโน้ตที่นำเข้าไม่สำเร็จ จึงไม่มีอะไรเปลี่ยนแปลง ลองอีกครั้ง';

  @override
  String get overviewAboutOptionText => 'เกี่ยวกับ';

  @override
  String get howItWorksTitle => 'วิธีใช้งาน';

  @override
  String get howItWorksIntro => 'วิธีใช้ Octimemo:';

  @override
  String get howItWorksWrite =>
      'พิมพ์ในช่องด้านล่าง แล้วแตะลูกศรเพื่อบันทึก ปุ่ม Enter ขึ้นบรรทัดใหม่';

  @override
  String get howItWorksWriteEnterSends =>
      'พิมพ์ในช่องด้านล่าง แล้วกด Enter หรือแตะลูกศรเพื่อบันทึก';

  @override
  String get howItWorksUndo => 'เลิกทำในข้อความที่ตามมาจะนำโน้ตที่ลบกลับมา';

  @override
  String get howItWorksLongPress => 'แตะโน้ตค้างไว้เพื่อแก้ไข คัดลอก หรือลบ';

  @override
  String get howItWorksOptions =>
      'ตัวเลือกในแถบด้านล่าง: สำรองข้อมูล การตั้งค่า และคู่มือนี้';

  @override
  String get howItWorksSearch => 'ค้นหาโน้ตของคุณ';

  @override
  String get howItWorksDate => 'แสดงเฉพาะโน้ตของวันเดียว';

  @override
  String get overviewClearFiltersButton => 'ล้างตัวกรอง';
}
