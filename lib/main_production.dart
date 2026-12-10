import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:octimemo/app/app.dart';
import 'package:octimemo/bootstrap.dart';
import 'package:octimemo/deps.dart';
import 'package:octimemo/io/clipboard_io.dart';
import 'package:octimemo/io/files_io.dart';
import 'package:octimemo/io/sqflite_notes_store.dart';
import 'package:octimemo/io/sqflite_settings_store.dart';
import 'package:octimemo/settings/settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Logger.root.level = Level.WARNING;
  Logger.root.onRecord.listen((record) {
    log('${record.level.name}: ${record.time}: ${record.message}');
  });

  final logger = Logger('Octimemo');

  final deps = Deps.current = Deps(
    notes: await SqfliteNotesStore.open(),
    settings: await SqfliteSettingsStore.open(),
    copyText: copyToSystemClipboard,
    files: const PickerFiles(),
    now: DateTime.now,
  );

  await bootstrap(
    () async => App(settings: await SettingsController.load(deps.settings)),
    logger,
  );
}
