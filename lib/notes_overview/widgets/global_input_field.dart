import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/common/selected_builder.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/settings/models/models.dart';

/// The always-visible input. Its text follows `state.input`: typing updates
/// the state, and a state change from elsewhere (start editing, submit,
/// cancel) rewrites the field. Entering edit mode focuses it.
class GlobalInputField extends StatefulWidget {
  const GlobalInputField({
    required this.controller,
    required this.settings,
    required this.report,
    super.key,
  });

  final OverviewController controller;

  /// Decides what the keyboard's Enter key does.
  final ValueListenable<Settings> settings;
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
    final l10n = context.l10n;

    return SelectedBuilder<Settings, bool>(
      valueListenable: widget.settings,
      selector: (settings) => settings.enterSends,
      builder: (context, enterSends, _) => SelectedBuilder<OverviewState, bool>(
        valueListenable: controller.state,
        selector: (state) => state.input is Editing,
        builder: (context, isEditing, _) {
          return Padding(
            padding: const EdgeInsets.all(8),
            child: TextFormField(
              controller: _text,
              focusNode: _focusNode,
              maxLines: null,
              // A multiline keyboard shows a new-line key whatever the
              // action, so Enter can only send from a plain text keyboard.
              keyboardType:
                  enterSends ? TextInputType.text : TextInputType.multiline,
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
                        icon: const Icon(Icons.cancel_outlined),
                      )
                    : null,
                suffixIcon: IconButton(
                  onPressed: _submit,
                  icon: const Icon(Icons.send),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
