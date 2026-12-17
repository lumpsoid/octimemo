import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/models/note.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/settings/models/models.dart';

/// The always-visible input. Its text follows `state.input`: typing updates
/// the state, and a state change from elsewhere (start editing, submit,
/// cancel) rewrites the field. Entering edit mode focuses it.
class GlobalInputField extends StatefulWidget {
  const GlobalInputField({
    required this.controller,
    required this.settings,
    required this.now,
    required this.report,
    super.key,
  });

  final OverviewController controller;

  /// Decides what the keyboard's Enter key does, and how the date of the
  /// note being edited reads.
  final ValueListenable<Settings> settings;

  /// The clock, for the edited note's date.
  final DateTime Function() now;
  final ReportOutcome report;

  @override
  State<GlobalInputField> createState() => _GlobalInputFieldState();
}

class _GlobalInputFieldState extends State<GlobalInputField> {
  final _focusNode = FocusNode();
  final _text = TextEditingController();
  late InputMode _shown;

  OverviewController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    _shown = controller.state.value.input;
    _text.text = _shown.text;
    controller.state.addListener(_followInput);
  }

  @override
  void dispose() {
    controller.state.removeListener(_followInput);
    _focusNode.dispose();
    _text.dispose();
    super.dispose();
  }

  void _followInput() {
    final input = controller.state.value.input;
    final previous = _shown;
    _shown = input;
    if (_text.text != input.text) {
      _text.value = TextEditingValue(
        text: input.text,
        selection: TextSelection.collapsed(offset: input.text.length),
      );
    }
    final startedEditing = switch ((previous, input)) {
      (Editing(noteId: final was), Editing(noteId: final now)) => was != now,
      (_, Editing()) => true,
      _ => false,
    };
    if (startedEditing) _openKeyboard();
  }

  void _openKeyboard() {
    final isKeyboardOpen = View.of(context).viewInsets.bottom > 0;
    if (isKeyboardOpen) return;
    if (_focusNode.hasFocus) {
      // Focused but the keyboard was closed by the user: refocus to bring the
      // keyboard back.
      _focusNode.unfocus();
      Future.delayed(const Duration(milliseconds: 1), () {
        if (mounted) _focusNode.requestFocus();
      });
    } else {
      _focusNode.requestFocus();
    }
  }

  Future<void> _submit() async => widget.report(await controller.submit());

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<Settings, bool>(
      valueListenable: widget.settings,
      selector: (settings) => settings.enterSends,
      builder: (context, enterSends, _) => SelectedBuilder<OverviewState, bool>(
        valueListenable: controller.state,
        selector: (state) => state.input is Editing,
        builder: (context, isEditing, _) {
          return Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _EditingLabel(
                  state: controller.state,
                  settings: widget.settings,
                  now: widget.now,
                ),
                _field(context, enterSends: enterSends, isEditing: isEditing),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _field(
    BuildContext context, {
    required bool enterSends,
    required bool isEditing,
  }) {
    final l10n = context.l10n;
    return TextFormField(
      controller: _text,
      focusNode: _focusNode,
      maxLines: null,
      // A multiline keyboard shows a new-line key whatever the
      // action, so Enter can only send from a plain text keyboard.
      keyboardType: enterSends ? TextInputType.text : TextInputType.multiline,
      textInputAction:
          enterSends ? TextInputAction.send : TextInputAction.newline,
      onFieldSubmitted: enterSends ? (_) => _submit() : null,
      // Keeps the keyboard open after sending, for the next note.
      onEditingComplete: enterSends ? () {} : null,
      onChanged: controller.changeInput,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: l10n.overviewGlobalInputHint,
        border: InputBorder.none,
        prefixIcon: isEditing
            ? IconButton(
                onPressed: controller.cancelEdit,
                tooltip: l10n.overviewCancelEditTooltip,
                icon: const Icon(Icons.cancel_outlined),
              )
            : null,
        suffixIcon: SelectedBuilder<OverviewState, bool>(
          valueListenable: controller.state,
          selector: (state) => state.input.canSubmit,
          builder: (context, canSubmit, _) => IconButton(
            onPressed: canSubmit ? _submit : null,
            tooltip: l10n.overviewSendTooltip,
            icon: const Icon(Icons.send),
          ),
        ),
      ),
    );
  }
}

/// While a note is being edited, says so and names it by its date, so it
/// is clear what Send will overwrite.
class _EditingLabel extends StatelessWidget {
  const _EditingLabel({
    required this.state,
    required this.settings,
    required this.now,
  });

  final ValueListenable<OverviewState> state;
  final ValueListenable<Settings> settings;
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    return SelectedBuilder<OverviewState, Note?>(
      valueListenable: state,
      selector: (state) => state.editedNote,
      builder: (context, note, _) {
        if (note == null) return const SizedBox.shrink();
        final l10n = context.l10n;
        final color = ColorScheme.of(context).primary;
        return SelectedBuilder<Settings, DateStyle>(
          valueListenable: settings,
          selector: (settings) => settings.dateStyle,
          builder: (context, dateStyle, _) {
            final date = dateStyle.format(
              note.getDateCreated(),
              now: now(),
              locale: Localizations.localeOf(context).toString(),
              use24h: MediaQuery.alwaysUse24HourFormatOf(context),
              l10n: l10n,
            );
            return Padding(
              padding: const EdgeInsetsDirectional.only(start: 12, bottom: 4),
              child: Row(
                children: [
                  Icon(Icons.edit_outlined, size: 16, color: color),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      l10n.overviewEditingLabel(date),
                      style: TextTheme.of(context)
                          .labelMedium
                          ?.copyWith(color: color),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
