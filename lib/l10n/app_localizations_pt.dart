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
  String get overviewNoNotesText => 'Nenhuma nota';

  @override
  String get overviewImportOptionText => 'Importar';

  @override
  String get overviewExportOptionText => 'Exportar';

  @override
  String get transferFailedBackupMalformed =>
      'Este arquivo não é um backup de notas';

  @override
  String get transferFailedBackupUnsupported =>
      'Este backup foi criado por uma versão mais recente do app. Atualize o app para importá-lo.';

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
  String get transferFailedNotLoaded =>
      'Nem todas as notas puderam ser carregadas, então nada foi feito. Tente novamente.';

  @override
  String get overviewNoMatchesText => 'Nenhuma nota encontrada';

  @override
  String get transferExportTitle => 'Exportar notas';

  @override
  String get transferImportTitle => 'Importar notas';

  @override
  String get transferExportWaitingHint =>
      'A exportação continuará quando elas terminarem de carregar.';

  @override
  String get transferImportWaitingHint =>
      'A importação continuará quando elas terminarem de carregar.';

  @override
  String get transferImportingText => 'Importando notas…';

  @override
  String get transferExportedText => 'Notas exportadas';

  @override
  String get transferImportedText => 'Importação concluída';

  @override
  String get transferStatFile => 'Arquivo';

  @override
  String get transferStatNotesSaved => 'Notas salvas';

  @override
  String get transferStatNotesInFile => 'Notas no arquivo';

  @override
  String get transferStatNotesAdded => 'Notas novas adicionadas';

  @override
  String get transferStatNotesSkipped => 'Já existiam, ignoradas';

  @override
  String get transferDoneButton => 'Concluído';

  @override
  String get overviewSettingsOptionText => 'Configurações';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsAppearanceSection => 'Aparência';

  @override
  String get settingsThemeTitle => 'Tema';

  @override
  String get settingsThemeSystem => 'Padrão do sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsThemeBlack => 'Preto';

  @override
  String get settingsSaveFailedText => 'Não foi possível salvar a configuração';

  @override
  String get settingsLanguageTitle => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Idioma do sistema';

  @override
  String get settingsNotesSection => 'Notas';

  @override
  String get settingsDateTitle => 'Formato de data';

  @override
  String get settingsDateIso => 'Ano-mês-dia';

  @override
  String get settingsDateRegional => 'Regional';

  @override
  String get settingsDateRelative => 'Relativo';

  @override
  String get dateJustNow => 'agora mesmo';

  @override
  String dateMinutesAgo(int count) {
    return 'há $count min';
  }

  @override
  String dateHoursAgo(int count) {
    return 'há $count h';
  }

  @override
  String dateDaysAgo(int count) {
    return 'há $count d';
  }

  @override
  String get settingsSwipeTitle => 'Ações de deslizar';

  @override
  String get settingsSwipeEditTowardEnd =>
      'Deslize para a direita para editar e para a esquerda para excluir';

  @override
  String get settingsSwipeEditTowardStart =>
      'Deslize para a esquerda para editar e para a direita para excluir';

  @override
  String get settingsConfirmDeleteTitle => 'Perguntar antes de excluir';

  @override
  String get deleteNoteQuestion => 'Excluir esta nota?';

  @override
  String get deleteNoteButton => 'Excluir';

  @override
  String get settingsEnterSendsTitle => 'A tecla Enter salva a nota';

  @override
  String get settingsEnterSendsSubtitle =>
      'Desativado, Enter começa uma nova linha';

  @override
  String get settingsTextSizeTitle => 'Tamanho do texto';

  @override
  String get settingsTextSizeSmall => 'Pequeno';

  @override
  String get settingsTextSizeNormal => 'Padrão';

  @override
  String get settingsTextSizeLarge => 'Grande';

  @override
  String get settingsTextSizeLargest => 'Muito grande';

  @override
  String get settingsCompactListTitle => 'Lista compacta';

  @override
  String get settingsCompactListSubtitle => 'Menos espaço entre as notas';

  @override
  String get discardEditQuestion =>
      'Descartar as alterações na nota em edição?';

  @override
  String get discardEditButton => 'Descartar';

  @override
  String get keepEditingButton => 'Continuar editando';

  @override
  String overviewEditingLabel(String date) {
    return 'Editando nota · $date';
  }

  @override
  String get overviewSendTooltip => 'Salvar nota';

  @override
  String get overviewCancelEditTooltip => 'Cancelar edição';

  @override
  String get overviewDateFilterClear => 'Remover filtro de data';

  @override
  String get overviewNotificationSavedHidden =>
      'Salva, oculta pelo filtro atual';

  @override
  String get overviewNotificationShowButton => 'Mostrar';

  @override
  String get noteActionEdit => 'Editar';

  @override
  String get overviewNotificationEditedText => 'Nota atualizada';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get failedSaveText =>
      'Não foi possível salvar a nota. Seu texto continua no campo; tente novamente.';

  @override
  String get failedDeleteText =>
      'Não foi possível excluir a nota. Ela voltou para a lista; tente novamente.';

  @override
  String get failedUndoText =>
      'Não foi possível desfazer. Toque em Tentar novamente.';

  @override
  String get failedCopyText =>
      'Não foi possível copiar a nota para a área de transferência. Tente novamente.';

  @override
  String get failedFileWriteText =>
      'Não foi possível gravar o arquivo de backup. Tente novamente ou escolha outro local.';

  @override
  String get failedFileReadText =>
      'Não foi possível ler esse arquivo. Tente novamente ou escolha outro arquivo.';

  @override
  String get failedImportStoreText =>
      'Não foi possível salvar as notas importadas, então nada mudou. Tente novamente.';

  @override
  String get overviewAboutOptionText => 'Sobre';

  @override
  String get howItWorksTitle => 'Como funciona';

  @override
  String get howItWorksIntro => 'Veja como o Octimemo funciona:';

  @override
  String get howItWorksWrite =>
      'Escreva no campo de baixo e toque na seta para salvar. Enter começa uma nova linha.';

  @override
  String get howItWorksWriteEnterSends =>
      'Escreva no campo de baixo e pressione Enter ou toque na seta para salvar.';

  @override
  String get howItWorksUndo =>
      'Desfazer, na mensagem que aparece, traz de volta uma nota excluída.';

  @override
  String get howItWorksLongPress =>
      'Toque e segure uma nota para editar, copiar ou excluir.';

  @override
  String get howItWorksOptions =>
      'Opções na barra de baixo: backup, configurações e este guia.';

  @override
  String get howItWorksSearch => 'Pesquise suas notas.';

  @override
  String get howItWorksDate => 'Mostre só as notas de um dia.';

  @override
  String get overviewClearFiltersButton => 'Limpar filtros';
}
