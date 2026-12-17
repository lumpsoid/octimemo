import 'dart:async';

import 'package:flutter/material.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/controller/controller.dart';
import 'package:octimemo/notes_overview/models/models.dart';

/// Runs one export or import of [overview]'s notes and shows how far it
/// has got, then what it did. Closes itself when the user cancels the file
/// dialog.
class TransferPage extends StatefulWidget {
  const TransferPage({required this.kind, required this.overview, super.key});

  final TransferKind kind;
  final OverviewController overview;

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  late final TransferController controller;
  var _started = false;

  @override
  void initState() {
    super.initState();
    final deps = Deps.current;
    controller = TransferController(
      overview: widget.overview,
      files: deps.files,
      now: deps.now,
    );
    controller.step.addListener(_closeIfCancelled);
  }

  /// Starts the transfer here, not in [initState]: the file dialog's title
  /// needs the localizations.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final l10n = context.l10n;
    unawaited(
      switch (widget.kind) {
        TransferKind.export =>
          controller.export(dialogTitle: l10n.overviewExportDialogTitle),
        TransferKind.import =>
          controller.import(dialogTitle: l10n.overviewImportDialogTitle),
      },
    );
  }

  void _closeIfCancelled() {
    if (controller.step.value is TransferCancelled && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    controller.step.removeListener(_closeIfCancelled);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final export = widget.kind == TransferKind.export;
    return Scaffold(
      appBar: AppBar(
        title:
            Text(export ? l10n.transferExportTitle : l10n.transferImportTitle),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ValueListenableBuilder(
            valueListenable: controller.step,
            builder: (context, step, _) => switch (step) {
              ChoosingFile() || TransferCancelled() => _Working(
                  export
                      ? l10n.overviewExportDialogTitle
                      : l10n.overviewImportDialogTitle,
                ),
              WaitingForNotes() => _Working(
                  l10n.overviewLoadingOlderText,
                  hint: export
                      ? l10n.transferExportWaitingHint
                      : l10n.transferImportWaitingHint,
                ),
              Importing() => _Working(l10n.transferImportingText),
              Exported(:final fileName, :final count) => _Result(
                  icon: Icons.check_circle_outline,
                  title: l10n.transferExportedText,
                  stats: [
                    (l10n.transferStatFile, fileName),
                    (l10n.transferStatNotesSaved, '$count'),
                  ],
                ),
              final Imported imported => _Result(
                  icon: Icons.check_circle_outline,
                  title: l10n.transferImportedText,
                  stats: [
                    (l10n.transferStatFile, imported.fileName),
                    (l10n.transferStatNotesInFile, '${imported.inFile}'),
                    (l10n.transferStatNotesAdded, '${imported.added}'),
                    (l10n.transferStatNotesSkipped, '${imported.skipped}'),
                  ],
                ),
              TransferFailed(:final reason) => _Result(
                  icon: Icons.error_outline,
                  title: switch (reason) {
                    TransferFailure.notesNotLoaded =>
                      l10n.transferFailedNotLoaded,
                    TransferFailure.backupMalformed =>
                      l10n.transferFailedBackupMalformed,
                    TransferFailure.backupUnsupported =>
                      l10n.transferFailedBackupUnsupported,
                    TransferFailure.fileNotWritten => l10n.failedFileWriteText,
                    TransferFailure.fileNotRead => l10n.failedFileReadText,
                    TransferFailure.notesNotStored =>
                      l10n.failedImportStoreText,
                  },
                  failed: true,
                  stats: const [],
                ),
            },
          ),
        ),
      ),
    );
  }
}

/// A step under way: a spinner, what is happening and what comes next.
class _Working extends StatelessWidget {
  const _Working(this.text, {this.hint});

  final String text;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final hint = this.hint;
    final textTheme = TextTheme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 24),
          Text(text, style: textTheme.titleMedium, textAlign: TextAlign.center),
          if (hint != null) ...[
            const SizedBox(height: 8),
            Text(
              hint,
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// How the transfer ended, with its [stats] as label and value rows, and a
/// button back to the notes.
class _Result extends StatelessWidget {
  const _Result({
    required this.icon,
    required this.title,
    required this.stats,
    this.failed = false,
  });

  final IconData icon;

  /// Whether the transfer failed: the icon takes the error colour.
  final bool failed;
  final String title;
  final List<(String, String)> stats;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Icon(
          icon,
          size: 48,
          color: failed
              ? ColorScheme.of(context).error
              : ColorScheme.of(context).primary,
        ),
        const SizedBox(height: 16),
        Text(title, style: textTheme.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: 24),
        for (final (label, value) in stats)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Text(label, style: textTheme.bodyLarge)),
                const SizedBox(width: 16),
                Flexible(
                  child: Text(
                    value,
                    style: textTheme.bodyLarge,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
        const Spacer(),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.transferDoneButton),
        ),
      ],
    );
  }
}
