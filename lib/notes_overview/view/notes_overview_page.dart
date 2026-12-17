import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/app/app_version.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/notes_overview/widgets/action_row.dart';
import 'package:octimemo/settings/settings.dart';

/// Shows an [OverviewOutcome] to the user. Widgets call it with whatever a
/// controller method returned.
typedef ReportOutcome = void Function(OverviewOutcome outcome);

class NotesOverviewScreen extends StatefulWidget {
  const NotesOverviewScreen({required this.settings, super.key});

  /// The app's settings: what the notes look like, and the settings page.
  final SettingsController settings;

  @override
  State<NotesOverviewScreen> createState() => _NotesOverviewScreenState();
}

class _NotesOverviewScreenState extends State<NotesOverviewScreen> {
  late final OverviewController controller;
  late final DateTime Function() _now;

  @override
  void initState() {
    super.initState();
    final deps = Deps.current;
    _now = deps.now;
    controller = OverviewController(
      notes: deps.notes,
      copyText: deps.copyText,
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
      case UnsavedEdit(:final note):
        unawaited(_askSwitchEdit(note));
        return;
      case NoteDeleted():
        message = l10n.overviewNotificationDeleteText;
        action = SnackBarAction(
          label: l10n.overviewNotificationDeleteUndoButton,
          onPressed: () async => _report(await controller.undo()),
        );
      case NoteEdited():
        message = l10n.overviewNotificationEditedText;
        action = SnackBarAction(
          label: l10n.overviewNotificationDeleteUndoButton,
          onPressed: () async => _report(await controller.undo()),
        );
      case SavedButHidden():
        message = l10n.overviewNotificationSavedHidden;
        action = SnackBarAction(
          label: l10n.overviewNotificationShowButton,
          onPressed: controller.clearFilters,
        );
      case NoteCopied():
        message = l10n.overviewNotificationNoteCopied;
        action = null;
      case ActionFailed(action: FailedAction.save):
        message = l10n.failedSaveText;
        action = null;
      case ActionFailed(action: FailedAction.delete):
        message = l10n.failedDeleteText;
        action = null;
      case ActionFailed(action: FailedAction.undo):
        message = l10n.failedUndoText;
        action = SnackBarAction(
          label: l10n.retry,
          onPressed: () async => _report(await controller.undo()),
        );
      case ActionFailed(action: FailedAction.copy):
        message = l10n.failedCopyText;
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

  /// Asks whether to drop the open edit's changes and edit [note] instead.
  Future<void> _askSwitchEdit(Note note) async {
    final l10n = context.l10n;
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: Text(l10n.discardEditQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.keepEditingButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.discardEditButton),
          ),
        ],
      ),
    );
    if (discard ?? false) controller.switchEdit(note);
  }

  /// Closes the options sheet and opens the export or import page.
  void _openTransfer(BuildContext sheetContext, TransferKind kind) {
    Navigator.pop(sheetContext);
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => TransferPage(kind: kind, overview: controller),
        ),
      ),
    );
  }

  /// Closes the options sheet and opens the settings page.
  void _openSettings(BuildContext sheetContext) {
    Navigator.pop(sheetContext);
    _openSettingsPage();
  }

  void _openSettingsPage() {
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => SettingsPage(settings: widget.settings, now: _now),
        ),
      ),
    );
  }

  /// Closes the options sheet and opens the introduction.
  void _openHowItWorks(BuildContext sheetContext) {
    Navigator.pop(sheetContext);
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => HowItWorksPage(settings: widget.settings.state),
        ),
      ),
    );
  }

  /// Closes the options sheet and shows the app's name, version and
  /// licences.
  void _showAbout(BuildContext sheetContext) {
    Navigator.pop(sheetContext);
    showAboutDialog(
      context: context,
      applicationName: _appName,
      applicationVersion: appVersion(),
    );
  }

  /// The app's name, as the launcher shows the production build.
  static const _appName = 'Octimemo';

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
                leading: const Icon(Icons.settings_backup_restore),
                title: Text(l10n.overviewImportOptionText),
                onTap: () => _openTransfer(sheetContext, TransferKind.import),
              ),
              ListTile(
                leading: const Icon(Icons.save_alt),
                title: Text(l10n.overviewExportOptionText),
                onTap: () => _openTransfer(sheetContext, TransferKind.export),
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: Text(l10n.overviewSettingsOptionText),
                onTap: () => _openSettings(sheetContext),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: Text(l10n.howItWorksTitle),
                onTap: () => _openHowItWorks(sheetContext),
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.overviewAboutOptionText),
                onTap: () => _showAbout(sheetContext),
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
              _Shown.failure => _LoadFailure(
                  onRetry: () => unawaited(controller.retryLoad()),
                  onSettings: _openSettingsPage,
                ),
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
            child: _SizedText(
              settings: widget.settings.state,
              child: NotesList(
                controller: controller,
                settings: widget.settings.state,
                now: _now,
                report: _report,
              ),
            ),
          ),
        ),
        DateFilterChip(
          controller: controller,
          settings: widget.settings.state,
          now: _now,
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
        _SizedText(
          settings: widget.settings.state,
          child: GlobalInputField(
            controller: controller,
            settings: widget.settings.state,
            now: _now,
            report: _report,
          ),
        ),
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
              now: _now,
            ),
          ),
        ),
      ],
    );
  }
}

/// Scales the text in [child] by the text size setting, on top of the
/// phone's own.
class _SizedText extends StatelessWidget {
  const _SizedText({required this.settings, required this.child});

  final ValueListenable<Settings> settings;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<Settings, TextSize>(
      valueListenable: settings,
      selector: (settings) => settings.textSize,
      builder: (context, size, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: size.scale(MediaQuery.textScalerOf(context)),
        ),
        child: child!,
      ),
      child: child,
    );
  }
}

/// Shown when the notes could not load: says so, and offers a retry and
/// the settings, which work without notes.
class _LoadFailure extends StatelessWidget {
  const _LoadFailure({required this.onRetry, required this.onSettings});

  final VoidCallback onRetry;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: ColorScheme.of(context).error),
            const SizedBox(height: 12),
            Text(l10n.overviewLoadFailedText, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: Text(l10n.retry)),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: onSettings,
              icon: const Icon(Icons.settings_outlined),
              label: Text(l10n.overviewSettingsOptionText),
            ),
          ],
        ),
      ),
    );
  }
}

/// What the page body shows. The notes show from the moment the newest are
/// loaded; loading the older ones is the list's to show.
enum _Shown { spinner, failure, notes }
