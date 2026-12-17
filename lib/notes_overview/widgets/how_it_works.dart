import 'package:flutter/material.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/settings/models/models.dart';

/// The app's flow in reading order: write, swipe, long-press, the bar
/// below. Shown in place of an empty list and on its own page from the
/// options sheet. What it says follows [settings]: what Enter does, and
/// which way each swipe goes.
class HowItWorks extends StatelessWidget {
  const HowItWorks({required this.settings, this.heading, super.key});

  final Settings settings;

  /// Shown above the steps, when given.
  final String? heading;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final heading = this.heading;
    final textTheme = TextTheme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (heading != null) ...[
            Text(heading, style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(l10n.howItWorksIntro, style: textTheme.bodyMedium),
            const SizedBox(height: 16),
          ],
          _Step(
            icon: Icons.send,
            text: settings.enterSends
                ? l10n.howItWorksWriteEnterSends
                : l10n.howItWorksWrite,
          ),
          _Step(
            icon: Icons.swipe,
            text: switch (settings.swipe) {
              SwipeLayout.editTowardEnd => l10n.settingsSwipeEditTowardEnd,
              SwipeLayout.editTowardStart => l10n.settingsSwipeEditTowardStart,
            },
            detail: l10n.howItWorksUndo,
          ),
          _Step(icon: Icons.touch_app_outlined, text: l10n.howItWorksLongPress),
          _Step(icon: Icons.more_vert, text: l10n.howItWorksOptions),
          _Step(icon: Icons.search, text: l10n.howItWorksSearch),
          _Step(icon: Icons.calendar_month, text: l10n.howItWorksDate),
        ],
      ),
    );
  }
}

/// One step: the control's icon, what to do, and maybe what follows.
class _Step extends StatelessWidget {
  const _Step({required this.icon, required this.text, this.detail});

  final IconData icon;
  final String text;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final detail = this.detail;
    final textTheme = TextTheme.of(context);
    final colors = ColorScheme.of(context);
    // One semantics node per step, so a screen reader reads each whole.
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(icon, color: colors.primary)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(text, style: textTheme.bodyLarge),
                  if (detail != null)
                    Text(
                      detail,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
