import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/settings/models/models.dart';

class NoteCard extends StatefulWidget {
  const NoteCard({
    required this.note,
    required this.settings,
    required this.now,
    required this.controller,
    required this.report,
    super.key,
  });

  final Note note;

  /// How the card reads and what its gestures do.
  final Settings settings;

  /// The clock, for a date that reads relative to now.
  final DateTime Function() now;
  final OverviewController controller;
  final ReportOutcome report;

  @override
  State<NoteCard> createState() => _NoteCardState();
}

class _NoteCardState extends State<NoteCard> {
  bool _touching = false;
  bool _pastThreshold = false;
  bool _releasedPastThreshold = false;

  // Dismissible acts on a fast flick however short the drag, and a vertical
  // scroll that curves sideways is such a flick. So a swipe acts only if the
  // finger lifted with the card dragged past the threshold. onUpdate keeps
  // firing while the fling animates the card out, so the snapshot is taken
  // at pointer up: Listener sees it before the drag recognizer ends the drag.
  void _onUpdate(DismissUpdateDetails details) {
    _pastThreshold = details.reached;
    if (_touching && details.reached && !details.previousReached) {
      HapticFeedback.mediumImpact();
    }
  }

  void _onPointerDown(PointerDownEvent _) {
    _touching = true;
    _releasedPastThreshold = false;
  }

  void _onPointerEnd(PointerEvent _) {
    _touching = false;
    _releasedPastThreshold = _pastThreshold;
  }

  /// What shows behind the card swiped in [direction]: the edit or the
  /// delete icon, on the side the swipe uncovers.
  Widget _swipeBackground(DismissDirection direction) {
    final edits = direction == widget.settings.swipe.edit;
    final fromStart = direction == DismissDirection.startToEnd;
    return Container(
      alignment: fromStart
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: edits
          ? const Icon(Icons.edit_outlined, color: Colors.green)
          : const Icon(Icons.delete_outline, color: Colors.red),
    );
  }

  /// Asks whether to delete the note; null when the dialog is dismissed.
  Future<bool?> _askDelete(BuildContext context) {
    final l10n = context.l10n;
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: Text(l10n.deleteNoteQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              MaterialLocalizations.of(dialogContext).cancelButtonLabel,
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.deleteNoteButton),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: widget.settings.noteSpacing),
      child: Listener(
        onPointerDown: _onPointerDown,
        onPointerUp: _onPointerEnd,
        onPointerCancel: _onPointerEnd,
        child: Dismissible(
          key: Key(note.id.toString()),
          resizeDuration: const Duration(milliseconds: 200),
          background: _swipeBackground(DismissDirection.startToEnd),
          secondaryBackground: _swipeBackground(DismissDirection.endToStart),
          onUpdate: _onUpdate,
          confirmDismiss: (direction) async {
            if (!_releasedPastThreshold) return false;
            final swipe = widget.settings.swipe;
            if (direction == swipe.edit) {
              widget.report(widget.controller.startEdit(note));
              return false;
            }
            if (direction != swipe.delete) return false;
            if (!widget.settings.confirmDelete) return true;
            return await _askDelete(context) ?? false;
          },
          // The controller removes the note from state synchronously, before
          // the store call, so the dismissed card leaves the list at once.
          onDismissed: (_) async =>
              widget.report(await widget.controller.delete(note.id)),
          child: InkWell(
            borderRadius: BorderRadius.circular(3),
            overlayColor: WidgetStateProperty.all(
              Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest
                  .withAlpha(40),
            ),
            onLongPress: () async =>
                widget.report(await widget.controller.copy(note)),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.settings.dateStyle.format(
                      note.getDateCreated(),
                      now: widget.now(),
                      locale: Localizations.localeOf(context).toString(),
                      use24h: MediaQuery.alwaysUse24HourFormatOf(context),
                      l10n: context.l10n,
                    ),
                    style: TextTheme.of(context).bodySmall!.copyWith(
                          color: ColorScheme.of(context).secondary,
                        ),
                  ),
                  Text(
                    note.body,
                    style: TextTheme.of(context).bodyLarge,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
