// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Buscar';

  @override
  String get overviewOptionsMenuLabel => 'Opciones';

  @override
  String get overviewDatePickerLabel => 'Filtrar por fecha';

  @override
  String get search => 'Buscar';

  @override
  String get close => 'Cerrar';

  @override
  String get overviewNotificationNoteCopied =>
      'Texto de la nota copiado al portapapeles';

  @override
  String get overviewNotificationDeleteText => 'La nota fue eliminada';

  @override
  String get overviewNotificationDeleteUndoButton => 'Deshacer';

  @override
  String get overviewGlobalInputHint => 'Introduce tu nota...';

  @override
  String get overviewNotificationEmptyText => 'El campo de texto está vacío';

  @override
  String get overviewNoNotesText => 'No hay notas';

  @override
  String get overviewImportOptionText => 'Importar';

  @override
  String get overviewExportOptionText => 'Exportar';

  @override
  String get overviewTitleText => 'Notas';

  @override
  String get overviewTitleFilteredText => 'Notas filtradas';

  @override
  String get overviewNotificationExported => 'Notas exportadas';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron $count notas',
      one: 'Se importó 1 nota',
      zero: 'No hay notas nuevas para importar',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Este archivo no es una copia de seguridad de notas';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Esta copia de seguridad se creó con una versión más reciente de la aplicación';

  @override
  String get overviewNotificationActionFailed =>
      'Algo salió mal. Inténtalo de nuevo.';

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
  String get overviewNotificationNotAllLoaded =>
      'No se pudieron cargar todas las notas, así que no se hizo nada. Inténtalo de nuevo.';
}
