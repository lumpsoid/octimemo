// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Buscar notas…';

  @override
  String get overviewOptionsMenuLabel => 'Opciones';

  @override
  String get overviewDatePickerLabel => 'Filtrar por fecha';

  @override
  String get search => 'Buscar';

  @override
  String get close => 'Cerrar';

  @override
  String get overviewNotificationNoteCopied => 'Copiado al portapapeles';

  @override
  String get overviewNotificationDeleteText => 'Nota eliminada';

  @override
  String get overviewNotificationDeleteUndoButton => 'Deshacer';

  @override
  String get overviewGlobalInputHint => 'Escribe una nota…';

  @override
  String get overviewNoNotesText => 'No hay notas';

  @override
  String get overviewImportOptionText => 'Importar';

  @override
  String get overviewExportOptionText => 'Exportar';

  @override
  String get transferFailedBackupMalformed =>
      'Este archivo no es una copia de seguridad de notas';

  @override
  String get transferFailedBackupUnsupported =>
      'Esta copia de seguridad se creó con una versión más reciente de la aplicación. Actualiza la aplicación para importarla.';

  @override
  String get overviewLoadFailedText => 'No se pudieron cargar las notas';

  @override
  String get overviewExportDialogTitle =>
      'Elige dónde guardar la copia de seguridad';

  @override
  String get overviewImportDialogTitle =>
      'Elige una copia de seguridad de notas para importar';

  @override
  String get overviewLoadingOlderText => 'Cargando notas anteriores…';

  @override
  String get overviewOlderFailedText =>
      'No se pudieron cargar las notas anteriores. Toca para reintentar.';

  @override
  String get transferFailedNotLoaded =>
      'No se pudieron cargar todas las notas, así que no se hizo nada. Inténtalo de nuevo.';

  @override
  String get overviewNoMatchesText => 'No hay notas que coincidan';

  @override
  String get transferExportTitle => 'Exportar notas';

  @override
  String get transferImportTitle => 'Importar notas';

  @override
  String get transferExportWaitingHint =>
      'La exportación continuará cuando terminen de cargarse.';

  @override
  String get transferImportWaitingHint =>
      'La importación continuará cuando terminen de cargarse.';

  @override
  String get transferImportingText => 'Importando notas…';

  @override
  String get transferExportedText => 'Notas exportadas';

  @override
  String get transferImportedText => 'Importación terminada';

  @override
  String get transferStatFile => 'Archivo';

  @override
  String get transferStatNotesSaved => 'Notas guardadas';

  @override
  String get transferStatNotesInFile => 'Notas en el archivo';

  @override
  String get transferStatNotesAdded => 'Notas nuevas añadidas';

  @override
  String get transferStatNotesSkipped => 'Ya estaban, omitidas';

  @override
  String get transferDoneButton => 'Listo';

  @override
  String get overviewSettingsOptionText => 'Ajustes';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearanceSection => 'Apariencia';

  @override
  String get settingsThemeTitle => 'Tema';

  @override
  String get settingsThemeSystem => 'Predeterminado del sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsThemeBlack => 'Negro';

  @override
  String get settingsSaveFailedText => 'No se pudo guardar el ajuste';

  @override
  String get settingsLanguageTitle => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Idioma del sistema';

  @override
  String get settingsNotesSection => 'Notas';

  @override
  String get settingsDateTitle => 'Formato de fecha';

  @override
  String get settingsDateIso => 'Año-mes-día';

  @override
  String get settingsDateRegional => 'Regional';

  @override
  String get settingsDateRelative => 'Relativo';

  @override
  String get dateJustNow => 'ahora mismo';

  @override
  String dateMinutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String dateHoursAgo(int count) {
    return 'hace $count h';
  }

  @override
  String dateDaysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String get settingsSwipeTitle => 'Acciones al deslizar';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Desliza a la derecha para editar y a la izquierda para eliminar';

  @override
  String get settingsSwipeEditTowardStart =>
      'Desliza a la izquierda para editar y a la derecha para eliminar';

  @override
  String get settingsConfirmDeleteTitle => 'Preguntar antes de eliminar';

  @override
  String get deleteNoteQuestion => '¿Eliminar esta nota?';

  @override
  String get deleteNoteButton => 'Eliminar';

  @override
  String get settingsEnterSendsTitle => 'La tecla Intro guarda la nota';

  @override
  String get settingsEnterSendsSubtitle =>
      'Si está desactivado, Intro empieza una línea nueva';

  @override
  String get settingsTextSizeTitle => 'Tamaño del texto';

  @override
  String get settingsTextSizeSmall => 'Pequeño';

  @override
  String get settingsTextSizeNormal => 'Predeterminado';

  @override
  String get settingsTextSizeLarge => 'Grande';

  @override
  String get settingsTextSizeLargest => 'Muy grande';

  @override
  String get settingsCompactListTitle => 'Lista compacta';

  @override
  String get settingsCompactListSubtitle => 'Menos espacio entre notas';

  @override
  String get discardEditQuestion =>
      '¿Descartar los cambios en la nota que estás editando?';

  @override
  String get discardEditButton => 'Descartar';

  @override
  String get keepEditingButton => 'Seguir editando';

  @override
  String overviewEditingLabel(String date) {
    return 'Editando nota · $date';
  }

  @override
  String get overviewSendTooltip => 'Guardar nota';

  @override
  String get overviewCancelEditTooltip => 'Cancelar edición';

  @override
  String get overviewDateFilterClear => 'Quitar filtro de fecha';

  @override
  String get overviewNotificationSavedHidden =>
      'Guardada, oculta por el filtro actual';

  @override
  String get overviewNotificationShowButton => 'Mostrar';

  @override
  String get noteActionEdit => 'Editar';

  @override
  String get overviewNotificationEditedText => 'Nota actualizada';

  @override
  String get retry => 'Reintentar';

  @override
  String get failedSaveText =>
      'No se pudo guardar la nota. Tu texto sigue en el campo; inténtalo de nuevo.';

  @override
  String get failedDeleteText =>
      'No se pudo eliminar la nota. Ha vuelto a la lista; inténtalo de nuevo.';

  @override
  String get failedUndoText =>
      'No se pudo deshacer. Toca Reintentar para volver a intentarlo.';

  @override
  String get failedCopyText =>
      'No se pudo copiar la nota al portapapeles. Inténtalo de nuevo.';

  @override
  String get failedFileWriteText =>
      'No se pudo escribir el archivo de copia de seguridad. Inténtalo de nuevo o elige otro lugar para guardarlo.';

  @override
  String get failedFileReadText =>
      'No se pudo leer ese archivo. Inténtalo de nuevo o elige otro archivo.';

  @override
  String get failedImportStoreText =>
      'No se pudieron guardar las notas importadas, así que no cambió nada. Inténtalo de nuevo.';

  @override
  String get overviewAboutOptionText => 'Acerca de';

  @override
  String get howItWorksTitle => 'Cómo funciona';

  @override
  String get howItWorksIntro => 'Así funciona Octimemo:';

  @override
  String get howItWorksWrite =>
      'Escribe en el campo de abajo y toca la flecha para guardar. Intro empieza una línea nueva.';

  @override
  String get howItWorksWriteEnterSends =>
      'Escribe en el campo de abajo y pulsa Intro o toca la flecha para guardar.';

  @override
  String get howItWorksUndo =>
      'Deshacer, en el mensaje que aparece, recupera una nota eliminada.';

  @override
  String get howItWorksLongPress =>
      'Mantén pulsada una nota para editarla, copiarla o eliminarla.';

  @override
  String get howItWorksOptions =>
      'Opciones en la barra de abajo: copia de seguridad, ajustes y esta guía.';

  @override
  String get howItWorksSearch => 'Busca en tus notas.';

  @override
  String get howItWorksDate => 'Muestra solo las notas de un día.';

  @override
  String get overviewClearFiltersButton => 'Quitar filtros';
}
