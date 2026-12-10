import 'package:flutter/services.dart';

/// Puts [text] on the clipboard. A function type rather than an interface:
/// the border is a single call.
typedef CopyText = Future<void> Function(String text);

/// [CopyText] backed by the system clipboard (a platform channel, so it can't
/// run in tests).
Future<void> copyToSystemClipboard(String text) =>
    Clipboard.setData(ClipboardData(text: text));
