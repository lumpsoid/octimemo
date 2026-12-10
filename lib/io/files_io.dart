import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

/// User-chosen files: the system picker plus the disk read/write behind it.
abstract interface class FilesIo {
  /// Lets the user pick a file with one of [extensions] and returns its text,
  /// or `null` if the user cancelled.
  Future<String?> pickText({
    required String dialogTitle,
    required List<String> extensions,
  });

  /// Lets the user choose where to save [bytes] as [fileName]. Returns
  /// `false` if the user cancelled.
  Future<bool> saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
  });
}

final class PickerFiles implements FilesIo {
  const PickerFiles();

  @override
  Future<String?> pickText({
    required String dialogTitle,
    required List<String> extensions,
  }) async {
    final file = await FilePicker.pickFile(
      dialogTitle: dialogTitle,
      type: FileType.custom,
      allowedExtensions: extensions,
    );
    if (file == null) return null;
    final path = file.path;
    if (path == null) {
      throw const FileSystemException('Picked file has no path');
    }
    return File(path).readAsString();
  }

  @override
  Future<bool> saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
  }) async {
    final path = await FilePicker.saveFile(
      dialogTitle: dialogTitle,
      fileName: fileName,
      initialDirectory: 'Download',
      bytes: bytes,
    );
    return path != null;
  }
}
