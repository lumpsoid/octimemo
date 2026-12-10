// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get overviewInputSearchHint => 'Pesquisar notas…';

  @override
  String get overviewOptionsMenuLabel => 'Opções';

  @override
  String get overviewDatePickerLabel => 'Filtrar por data';

  @override
  String get search => 'Pesquisar';

  @override
  String get close => 'Fechar';

  @override
  String get overviewNotificationNoteCopied =>
      'Copiado para a área de transferência';

  @override
  String get overviewNotificationDeleteText => 'Nota excluída';

  @override
  String get overviewNotificationDeleteUndoButton => 'Desfazer';

  @override
  String get overviewGlobalInputHint => 'Digite uma nota…';

  @override
  String get overviewNotificationEmptyText => 'Digite algo primeiro';

  @override
  String get overviewNoNotesText => 'Nenhuma nota';

  @override
  String get overviewImportOptionText => 'Importar';

  @override
  String get overviewExportOptionText => 'Exportar';

  @override
  String get overviewNotificationExported => 'Notas exportadas';

  @override
  String overviewNotificationImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas importadas',
      one: '1 nota importada',
      zero: 'Nenhuma nota nova para importar',
    );
    return '$_temp0';
  }

  @override
  String get overviewNotificationBackupMalformed =>
      'Este arquivo não é um backup de notas';

  @override
  String get overviewNotificationBackupUnsupported =>
      'Este backup foi criado por uma versão mais recente do app';

  @override
  String get overviewNotificationActionFailed =>
      'Algo deu errado. Tente novamente.';

  @override
  String get overviewLoadFailedText => 'Não foi possível carregar as notas';

  @override
  String get overviewExportDialogTitle => 'Escolha onde salvar o backup';

  @override
  String get overviewImportDialogTitle =>
      'Escolha um backup de notas para importar';

  @override
  String get overviewLoadingOlderText => 'Carregando notas mais antigas…';

  @override
  String get overviewOlderFailedText =>
      'Não foi possível carregar as notas mais antigas. Toque para tentar novamente.';

  @override
  String get overviewNotificationNotAllLoaded =>
      'Nem todas as notas puderam ser carregadas, então nada foi feito. Tente novamente.';

  @override
  String get overviewNoMatchesText => 'Nenhuma nota encontrada';
}
