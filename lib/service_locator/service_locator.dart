import 'package:get_it/get_it.dart';
import 'package:octimemo/data/note_sqflite_api.dart';
import 'package:octimemo/notes_overview/view_model/notes_overview_view_model.dart';

final getIt = GetIt.instance;

void setupGetIt({
  required NoteSqfliteApi notesService,
}) {
  getIt
    // state management layer
    ..registerLazySingleton<NotesOverviewViewModel>(NotesOverviewViewModel.new)
    // data layer
    ..registerSingleton<NoteSqfliteApi>(notesService);
}
