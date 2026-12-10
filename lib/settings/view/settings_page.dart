import 'package:flutter/material.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/settings/controller/controller.dart';
import 'package:octimemo/settings/models/models.dart';
import 'package:octimemo/settings/widgets/choice_tile.dart';

/// Shows every setting and changes them through [settings]. A change shows
/// once it is saved; a failed save says so and leaves the setting as it was.
class SettingsPage extends StatelessWidget {
  const SettingsPage({required this.settings, required this.now, super.key});

  final SettingsController settings;

  /// The clock, for the date format examples.
  final DateTime Function() now;

  Future<void> _change(
    BuildContext context,
    Settings Function(Settings) edit,
  ) async {
    final outcome = await settings.change(edit);
    if (!context.mounted) return;
    switch (outcome) {
      case SettingsSaved():
        return;
      case SettingsSaveFailed():
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(context.l10n.settingsSaveFailedText)),
          );
    }
  }

  /// A note written five minutes ago, dated in [style].
  String _example(BuildContext context, DateStyle style) {
    final at = now();
    return style.format(
      at.subtract(const Duration(minutes: 5)),
      now: at,
      locale: Localizations.localeOf(context).toString(),
      use24h: MediaQuery.alwaysUse24HourFormatOf(context),
      l10n: context.l10n,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ValueListenableBuilder<Settings>(
        valueListenable: settings.state,
        builder: (context, current, _) => ListView(
          children: [
            _SectionHeader(l10n.settingsAppearanceSection),
            ChoiceTile<ThemeChoice>(
              icon: Icons.contrast,
              title: l10n.settingsThemeTitle,
              current: current.theme,
              values: ThemeChoice.values,
              label: (choice) => switch (choice) {
                ThemeChoice.system => l10n.settingsThemeSystem,
                ThemeChoice.light => l10n.settingsThemeLight,
                ThemeChoice.dark => l10n.settingsThemeDark,
                ThemeChoice.black => l10n.settingsThemeBlack,
              },
              onChanged: (choice) =>
                  _change(context, (s) => s.withTheme(choice)),
            ),
            ChoiceTile<Locale?>(
              icon: Icons.language,
              title: l10n.settingsLanguageTitle,
              current: current.language,
              values: const [null, ...Settings.languages],
              label: (language) => language == null
                  ? l10n.settingsLanguageSystem
                  : _languageNames[language.languageCode]!,
              onChanged: (language) =>
                  _change(context, (s) => s.withLanguage(language)),
            ),
            ChoiceTile<TextSize>(
              icon: Icons.format_size,
              title: l10n.settingsTextSizeTitle,
              current: current.textSize,
              values: TextSize.values,
              label: (size) => switch (size) {
                TextSize.small => l10n.settingsTextSizeSmall,
                TextSize.normal => l10n.settingsTextSizeNormal,
                TextSize.large => l10n.settingsTextSizeLarge,
                TextSize.largest => l10n.settingsTextSizeLargest,
              },
              onChanged: (size) =>
                  _change(context, (s) => s.withTextSize(size)),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.density_small),
              title: Text(l10n.settingsCompactListTitle),
              subtitle: Text(l10n.settingsCompactListSubtitle),
              value: current.compactList,
              onChanged: (compact) => _change(
                context,
                (s) => s.withCompactList(compact: compact),
              ),
            ),
            _SectionHeader(l10n.settingsNotesSection),
            ChoiceTile<DateStyle>(
              icon: Icons.schedule,
              title: l10n.settingsDateTitle,
              current: current.dateStyle,
              values: DateStyle.values,
              label: (style) => '${switch (style) {
                DateStyle.iso => l10n.settingsDateIso,
                DateStyle.regional => l10n.settingsDateRegional,
                DateStyle.relative => l10n.settingsDateRelative,
              }} · ${_example(context, style)}',
              onChanged: (style) =>
                  _change(context, (s) => s.withDateStyle(style)),
            ),
            ChoiceTile<SwipeLayout>(
              icon: Icons.swipe,
              title: l10n.settingsSwipeTitle,
              current: current.swipe,
              values: SwipeLayout.values,
              label: (layout) => switch (layout) {
                SwipeLayout.editTowardEnd => l10n.settingsSwipeEditTowardEnd,
                SwipeLayout.editTowardStart =>
                  l10n.settingsSwipeEditTowardStart,
              },
              onChanged: (layout) =>
                  _change(context, (s) => s.withSwipe(layout)),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.delete_outline),
              title: Text(l10n.settingsConfirmDeleteTitle),
              value: current.confirmDelete,
              onChanged: (confirm) => _change(
                context,
                (s) => s.withConfirmDelete(confirm: confirm),
              ),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.keyboard_return),
              title: Text(l10n.settingsEnterSendsTitle),
              subtitle: Text(l10n.settingsEnterSendsSubtitle),
              value: current.enterSends,
              onChanged: (sends) =>
                  _change(context, (s) => s.withEnterSends(sends: sends)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Each language by its own name, so whoever reads it can find theirs
/// whatever the app's language is now.
const _languageNames = {
  'ar': 'العربية',
  'de': 'Deutsch',
  'en': 'English',
  'es': 'Español',
  'fr': 'Français',
  'it': 'Italiano',
  'ja': '日本語',
  'ko': '한국어',
  'nl': 'Nederlands',
  'pt': 'Português',
  'ru': 'Русский',
  'sr': 'Српски',
  'th': 'ไทย',
  'uk': 'Українська',
  'zh': '中文',
};

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: TextTheme.of(context).titleSmall?.copyWith(
              color: ColorScheme.of(context).primary,
            ),
      ),
    );
  }
}
