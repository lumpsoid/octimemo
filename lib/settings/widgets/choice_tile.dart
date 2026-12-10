import 'package:flutter/material.dart';

/// A setting with one of a few [values]: shows the [current] one and, on
/// tap, a dialog to pick another. Calls [onChanged] only when the pick
/// differs.
class ChoiceTile<T> extends StatelessWidget {
  const ChoiceTile({
    required this.title,
    required this.current,
    required this.values,
    required this.label,
    required this.onChanged,
    this.icon,
    super.key,
  });

  final String title;
  final T current;
  final List<T> values;
  final String Function(T value) label;
  final ValueChanged<T> onChanged;
  final IconData? icon;

  Future<void> _pick(BuildContext context) async {
    // The pick comes back wrapped: a value can itself be null (the system
    // language), and a bare null would read as the dialog dismissed.
    final picked = await showDialog<(T,)>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        content: SingleChildScrollView(
          child: RadioGroup<T>(
            groupValue: current,
            // RadioGroup reports T? for toggleable radios, which can be
            // cleared; these are not, so the value is always one of values.
            onChanged: (value) => Navigator.pop(dialogContext, (value as T,)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final value in values)
                  RadioListTile<T>(value: value, title: Text(label(value))),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked == null) return;
    final (value,) = picked;
    if (value != current) onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon == null ? null : Icon(icon),
      title: Text(title),
      subtitle: Text(label(current)),
      onTap: () => _pick(context),
    );
  }
}
