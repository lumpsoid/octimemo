import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

/// A file the user picked: its `name` (no directory) and its `text`.
typedef PickedText = ({String name, String text});

/// User-chosen files: the system picker plus the disk read/write behind it.
abstract interface class FilesIo {
  /// Lets the user pick a file with one of [extensions] and returns it, or
  /// `null` if the user cancelled.
  Future<PickedText?> pickText({
    required String dialogTitle,
    required List<String> extensions,
  });

  /// Lets the user choose where to save [bytes] as [fileName]. Returns the
  /// saved file's name to show the user, or `null` if the user cancelled.
  Future<String?> saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
  });
}

final class PickerFiles implements FilesIo {
  const PickerFiles();

  @override
  Future<PickedText?> pickText({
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
    return (name: file.name, text: await File(path).readAsString());
  }

  @override
  Future<String?> saveBytes({
    required String dialogTitle,
    required String fileName,
    required Uint8List bytes,
  }) async {
    final uri = await FilePicker.saveFile(
      dialogTitle: dialogTitle,
      fileName: fileName,
      initialDirectory: 'Download',
      bytes: bytes,
    );
    if (uri == null) return null;
    // On Android this is a document's path: the name is usually its last
    // part (`/document/primary:Download/notes.json`, renamed by the provider
    // on a clash), but some providers give an opaque id
    // (`/document/msf:1234`). Show the asked-for name then.
    final segments = uri.pathSegments;
    final last = segments.isEmpty ? '' : segments.last.split(':').last;
    return last.contains('.') ? last : fileName;
  }
}
