import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:octimemo/app/services/services.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/l10n/app_localizations.dart';
import 'package:octimemo/notes_overview/view/notes_overview_page.dart';
import 'package:octimemo/settings/settings.dart';
import 'package:octimemo/theme/theme.dart';

class App extends StatefulWidget {
  const App({required this.settings, super.key});

  /// The settings as loaded before the first frame, so it shows the right
  /// theme from the start.
  final Settings settings;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final SettingsController settings;

  @override
  void initState() {
    super.initState();
    settings = SettingsController(
      store: Deps.current.settings,
      initial: widget.settings,
    );
  }

  @override
  void dispose() {
    settings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Settings>(
      valueListenable: settings.state,
      builder: (context, current, _) => MaterialApp(
        theme: NotesTheme.light,
        darkTheme: current.theme.pureBlack ? NotesTheme.black : NotesTheme.dark,
        themeMode: current.theme.mode,
        locale: current.language,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // The theme in force, whichever way it was chosen. Annotating the
        // whole app gives the navigation bar its colour under every page,
        // app bar or not; see SystemUiService.styleFor.
        builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiService.styleFor(Theme.of(context)),
          child: child!,
        ),
        home: NotesOverviewScreen(settings: settings),
      ),
    );
  }
}
