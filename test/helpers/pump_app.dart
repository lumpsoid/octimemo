import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/l10n/app_localizations.dart';
import 'package:octimemo/notes_overview/notes_overview.dart';
import 'package:octimemo/settings/settings.dart';

extension PumpApp on WidgetTester {
  Future<void> pumpApp(Widget widget) {
    return pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: widget,
      ),
    );
  }
}

/// The overview screen with [settings], saving to `Deps.current.settings`.
NotesOverviewScreen overviewScreen([Settings settings = const Settings()]) =>
    NotesOverviewScreen(
      settings: SettingsController(
        store: Deps.current.settings,
        initial: settings,
      ),
    );
