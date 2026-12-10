import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';
import 'package:octimemo/app/app.dart';
import 'package:octimemo/bootstrap.dart';
import 'package:octimemo/io/sqflite_notes_store.dart';
import 'package:octimemo/service_locator/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Logger.root.level = Level.WARNING;
  Logger.root.onRecord.listen((record) {
    log('${record.level.name}: ${record.time}: ${record.message}');
  });

  final logger = Logger('Octimemo');

  setupGetIt(
    notesStore: await SqfliteNotesStore.open(),
  );

  await bootstrap(
    () => const App(),
    logger,
  );
}
