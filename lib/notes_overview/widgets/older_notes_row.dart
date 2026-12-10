import 'package:flutter/material.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/models/models.dart';

/// Sits above the oldest note shown while older notes are loading, or
/// failed to: says so, and offers a retry after a failure. Above search or
/// date filter matches it also tells that they are not final yet.
class OlderNotesRow extends StatelessWidget {
  const OlderNotesRow({required this.load, required this.onRetry, super.key});

  final NotesLoad load;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = ColorScheme.of(context).onSurfaceVariant;
    final style = TextTheme.of(context).bodyMedium?.copyWith(color: color);
    return switch (load) {
      LoadingOlder() => _row(
          const SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          Text(l10n.overviewLoadingOlderText, style: style),
        ),
      OlderFailed() => InkWell(
          onTap: onRetry,
          child: _row(
            Icon(Icons.refresh, size: 20, color: color),
            Text(l10n.overviewOlderFailedText, style: style),
          ),
        ),
      LoadingNotes() || LoadFailed() || AllLoaded() => const SizedBox.shrink(),
    };
  }

  Widget _row(Widget leading, Widget text) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [leading, const SizedBox(width: 12), Flexible(child: text)],
        ),
      );
}
