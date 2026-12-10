import 'dart:async';

import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/notes_overview/widgets/action_row.dart';

/// Shows an [OverviewOutcome] to the user. Widgets call it with whatever a
/// controller method returned.
typedef ReportOutcome = void Function(OverviewOutcome outcome);

class NotesOverviewScreen extends StatefulWidget {
  const NotesOverviewScreen({super.key});

  @override
  State<NotesOverviewScreen> createState() => _NotesOverviewScreenState();
}

class _NotesOverviewScreenState extends State<NotesOverviewScreen> {
  late final OverviewController controller;

  @override
  void initState() {
    super.initState();
    final deps = Deps.current;
    controller = OverviewController(
      notes: deps.notes,
      copyText: deps.copyText,
      files: deps.files,
      now: deps.now,
    );
    unawaited(controller.load());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _report(OverviewOutcome outcome) {
    if (!mounted) return;
    final l10n = context.l10n;
    final SnackBarAction? action;
    final String? message;
    switch (outcome) {
      case Done():
        return;
      case NoteDeleted():
        message = l10n.overviewNotificationDeleteText;
        action = SnackBarAction(
          label: l10n.overviewNotificationDeleteUndoButton,
          onPressed: () async => _report(await controller.undoDelete()),
        );
      case InputEmpty():
        message = l10n.overviewNotificationEmptyText;
        action = null;
      case NoteCopied():
        message = l10n.overviewNotificationNoteCopied;
        action = null;
      case NotesExported():
        message = l10n.overviewNotificationExported;
        action = null;
      case NotesImported(:final count):
        message = l10n.overviewNotificationImported(count);
        action = null;
      case BackupMalformed():
        message = l10n.overviewNotificationBackupMalformed;
        action = null;
      case BackupUnsupported():
        message = l10n.overviewNotificationBackupUnsupported;
        action = null;
      case NotesNotLoaded():
        message = l10n.overviewNotificationNotAllLoaded;
        action = null;
      case ActionFailed():
        message = l10n.overviewNotificationActionFailed;
        action = null;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          action: action,
          content: Text(
            message,
            style: TextTheme.of(context).bodyLarge?.copyWith(
                  color: ColorScheme.of(context).onInverseSurface,
                ),
          ),
        ),
      );
  }

  void _showOptionsBottomSheet() {
    final l10n = context.l10n;

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.download),
                title: Text(l10n.overviewImportOptionText),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  _report(
                    await controller.import(
                      dialogTitle: l10n.overviewImportDialogTitle,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.upload),
                title: Text(l10n.overviewExportOptionText),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  _report(
                    await controller.export(
                      dialogTitle: l10n.overviewExportDialogTitle,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<OverviewState, bool>(
      valueListenable: controller.state,
      selector: (state) => state.canPop,
      builder: (context, canPop, child) {
        return PopScope(
          canPop: canPop,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) controller.back();
          },
          child: child!,
        );
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: SelectedBuilder<OverviewState, _Shown>(
            valueListenable: controller.state,
            selector: (state) => switch (state.load) {
              LoadingNotes() => _Shown.spinner,
              LoadFailed() => _Shown.failure,
              LoadingOlder() || OlderFailed() || AllLoaded() => _Shown.notes,
            },
            builder: (context, shown, _) => switch (shown) {
              _Shown.spinner =>
                const Center(child: CircularProgressIndicator()),
              _Shown.failure =>
                Center(child: Text(context.l10n.overviewLoadFailedText)),
              _Shown.notes => _body(context),
            },
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width * 0.6;
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: NotesList(controller: controller, report: _report),
          ),
        ),
        Container(
          height: 1,
          width: width,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: ColorScheme.of(context).onSurface.withAlpha(76),
              ),
            ),
          ),
        ),
        GlobalInputField(controller: controller, report: _report),
        DecoratedBox(
          decoration: BoxDecoration(
            color: ColorScheme.of(context).surfaceContainerLow,
          ),
          child: SafeArea(
            top: false,
            left: false,
            right: false,
            child: ActionRowOrFilter(
              controller: controller,
              onOpenMenu: _showOptionsBottomSheet,
            ),
          ),
        ),
      ],
    );
  }
}

/// What the page body shows. The notes show from the moment the newest are
/// loaded; loading the older ones is the list's to show.
enum _Shown { spinner, failure, notes }
