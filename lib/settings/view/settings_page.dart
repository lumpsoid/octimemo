import 'package:flutter/material.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/settings/controller/controller.dart';
import 'package:octimemo/settings/models/models.dart';
import 'package:octimemo/settings/widgets/choice_tile.dart';

/// Shows every setting and changes them through [settings]. A change shows
/// once it is saved; a failed save says so and leaves the setting as it was.
class SettingsPage extends StatelessWidget {
  const SettingsPage({required this.settings, super.key});

  final SettingsController settings;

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
