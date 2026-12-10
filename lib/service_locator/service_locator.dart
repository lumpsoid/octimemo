import 'package:get_it/get_it.dart';
import 'package:octimemo/io/notes_store.dart';
import 'package:octimemo/notes_overview/view_model/notes_overview_view_model.dart';

final getIt = GetIt.instance;

void setupGetIt({
  required NotesStore notesStore,
}) {
  getIt
    // state management layer
    ..registerLazySingleton<NotesOverviewViewModel>(NotesOverviewViewModel.new)
    // io layer
    ..registerSingleton<NotesStore>(notesStore);
}
