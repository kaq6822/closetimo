// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get itemDetailTitle => 'Detalhes da peça';

  @override
  String get editItemTitle => 'Editar peça';

  @override
  String get reminderChannelName => 'Lembretes do guarda-roupa';

  @override
  String get reminderChannelDescription =>
      'Lembretes de lavagem, resumo semanal e peças sem uso';

  @override
  String get errorDataSafeRetry =>
      'Seus dados salvos estão seguros. Tente de novo.';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get navHome => 'Início';

  @override
  String get navWardrobe => 'Guarda-roupa';

  @override
  String get navLaundry => 'Lavagem';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String colorSwatchLabel(String color) {
    return 'Cor: $color';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get statusClean => 'Limpa';

  @override
  String get statusNeedsWash => 'Para lavar';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Voltar';

  @override
  String get addItemAction => 'Adicionar peça';

  @override
  String get wearDate => 'Data de uso';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Uso · $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registre as $n peças selecionadas na mesma data.',
      one: 'Registre a peça selecionada nesta data.',
    );
    return '$_temp0 A nota pode ficar em branco.';
  }

  @override
  String get wearSheetSingleHint =>
      'Escreva uma nota curta, se quiser, ou deixe em branco.';

  @override
  String get wearNoteExample => 'Ex.: reunião no escritório, um pouco quente';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registrar $n peças',
      one: 'Registrar $n peça',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Registrar';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get pickDate => 'Escolher data';

  @override
  String get itemNotFound => 'Peça não encontrada';

  @override
  String get photoLoadFailed =>
      'Não foi possível carregar a foto. Verifique o acesso às fotos.';

  @override
  String get photoAddFailed =>
      'Não foi possível adicionar as fotos. Tente de novo.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças adicionadas.',
      one: '$n peça adicionada.',
    );
    return '$_temp0 Quer organizar uma por uma?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças adicionadas.',
      one: '$n peça adicionada.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed fotos não puderam ser adicionadas',
      one: '$failed foto não pôde ser adicionada',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Sair sem salvar?';

  @override
  String get discardFormBody => 'O que você preencheu até agora será perdido.';

  @override
  String get keepEditing => 'Continuar editando';

  @override
  String get discard => 'Sair';

  @override
  String get editFailed =>
      'Não foi possível salvar as alterações. Tente de novo.';

  @override
  String get addFailed => 'Não foi possível adicionar a peça. Tente de novo.';

  @override
  String get itemUpdated => 'Peça atualizada';

  @override
  String get savedAddNext => 'Salvo. Adicione a próxima peça';

  @override
  String get itemAdded => 'Adicionada ao guarda-roupa';

  @override
  String get required => 'Obrigatório';

  @override
  String get nameOrPhotoHint => 'Basta um nome ou uma foto';

  @override
  String autoNameHint(String name) {
    return 'Deixe em branco para salvar como “$name”';
  }

  @override
  String get editItemSubtitle => 'Editar peça';

  @override
  String get newItemSubtitle => 'Nova peça';

  @override
  String get save => 'Salvar';

  @override
  String get addMultiplePhotos => 'Adicionar várias de uma vez';

  @override
  String get itemNameLabel => 'Nome';

  @override
  String get itemNameExample => 'Ex.: casaco de lã bege';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get optional => 'Opcional';

  @override
  String get subTypeLabel => 'Tipo';

  @override
  String get categoryHint => 'Ainda não sabe? Pode deixar sem categoria.';

  @override
  String get colorLabel => 'Cor';

  @override
  String get pickedFromPhoto =>
      'Escolhida pela foto. Troque se não estiver certa';

  @override
  String get colorLimitHint => 'Até 3. A primeira é a cor principal';

  @override
  String get seasonLabel => 'Estação';

  @override
  String get purposeLabel => 'Ocasião';

  @override
  String get brandLabel => 'Marca';

  @override
  String get brandExample => 'Ex.: ZARA';

  @override
  String get materialLabel => 'Material';

  @override
  String get patternLabel => 'Estampa';

  @override
  String get tagLabel => 'Tags';

  @override
  String get tagNote => 'Lugares, ocasiões, o que quiser';

  @override
  String get washCycleLabel => 'Frequência de lavagem';

  @override
  String get washCycleOnHint =>
      'Marcada como “Para lavar” depois deste número de usos.';

  @override
  String get washCycleOffHint =>
      'Coloque no cesto de roupas quando precisar lavar.';

  @override
  String get careMethodLabel => 'Como lavar';

  @override
  String get careMethodHint =>
      'Siga sempre a etiqueta de cuidados da peça. Não sabe? Deixe como não definido.';

  @override
  String get purchaseDate => 'Data da compra';

  @override
  String get saving => 'Salvando…';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get addItemSubmit => 'Adicionar peça';

  @override
  String get saveAndAddNext => 'Salvar e adicionar outra';

  @override
  String get moreInfoOptional => 'Mais detalhes (opcional)';

  @override
  String get moreInfoSummary =>
      'Marca · Material · Estampa · Tags · Frequência de lavagem · Como lavar · Data da compra';

  @override
  String get trackByWears => 'Controlar pelo número de usos';

  @override
  String get pickPurchaseDate => 'Escolher data da compra';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Preparando fotos… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Removendo fundos e identificando cores';

  @override
  String get saveFailed => 'Não foi possível salvar. Tente de novo.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças organizadas',
      one: '$n peça organizada',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Organizar peças';

  @override
  String get later => 'Depois';

  @override
  String get saveAndFinish => 'Salvar e concluir';

  @override
  String get saveAndNext => 'Salvar e ir à próxima';

  @override
  String get nothingToSort => 'Nada para organizar';

  @override
  String get goBackButton => 'Voltar';

  @override
  String get allSeasons => 'Todas as estações';

  @override
  String suggestedSeasons(String seasons) {
    return 'Sugestão: $seasons';
  }

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get chooseFromAlbum => 'Escolher do álbum';

  @override
  String get useOriginalPhoto => 'Usar foto original';

  @override
  String get useOriginalPhotoHint =>
      'Mostra a foto como foi tirada, com o fundo';

  @override
  String get removePhoto => 'Remover foto';

  @override
  String get changeItemPhoto => 'Trocar foto da peça';

  @override
  String get addItemPhoto => 'Adicionar foto da peça';

  @override
  String get addPhotoHint => 'Adicione uma foto e nós escolhemos as cores';

  @override
  String get analyzingPhoto => 'Analisando foto…';

  @override
  String removeTagLabel(String tag) {
    return 'Remover tag $tag';
  }

  @override
  String get tagExample => 'Ex.: preto, verão';

  @override
  String get addTag => 'Adicionar tag';

  @override
  String attachTagLabel(String tag) {
    return 'Adicionar tag $tag';
  }

  @override
  String get wearCount => 'Usos';

  @override
  String get decreaseWearCount => 'Diminuir número de usos';

  @override
  String get increaseWearCount => 'Aumentar número de usos';

  @override
  String itemUnarchived(String name) {
    return 'De volta ao guarda-roupa: $name';
  }

  @override
  String get unarchiveFailed =>
      'Não foi possível devolver ao guarda-roupa. Tente de novo.';

  @override
  String get archiveTitle => 'Peças arquivadas';

  @override
  String get archiveLoadFailed =>
      'Não foi possível carregar as peças arquivadas';

  @override
  String get archiveIntro =>
      'Peças arquivadas não aparecem no guarda-roupa, nas estatísticas do Início nem no cesto de roupas.\nO histórico de uso e lavagem é mantido.';

  @override
  String get archiveEmpty => 'Nenhuma peça arquivada';

  @override
  String archivedOn(String date) {
    return 'Arquivada: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n usos no total',
      one: '$n uso no total',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Ver $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Devolver ao guarda-roupa: $name';
  }

  @override
  String get unarchiveShort => 'Desarquivar';

  @override
  String get homeLoadFailed => 'Não foi possível carregar seu guarda-roupa';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Guarda-roupa de hoje';

  @override
  String get laundryLoadFailed => 'Não foi possível carregar o cesto de roupas';

  @override
  String get laundryBasket => 'Cesto de roupas';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aguardando',
      one: '$n aguardando',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return 'e mais $n';
  }

  @override
  String get openLaundry => 'Ver lavagem ›';

  @override
  String expertTip(String tip) {
    return 'Dica de especialista: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Seu cesto está vazio. Toque e segure peças no guarda-roupa ou toque em “Cesto de roupas” em uma peça para reuni-las aqui.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças para organizar',
      one: '$n peça para organizar',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Toque para definir categoria, cor e estação';

  @override
  String get statTotal => 'Total de peças';

  @override
  String get statClean => 'Peças limpas';

  @override
  String get statNeedsCare => 'Para lavar';

  @override
  String get logWearFailed =>
      'Não foi possível registrar o uso. Tente de novo.';

  @override
  String get noLoggableItems => 'Nenhuma peça para registrar';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças registradas',
      one: '$n peça registrada',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Desfazer';

  @override
  String get wearLogUndone => 'Registro de uso desfeito';

  @override
  String get itemsLoadFailed => 'Não foi possível carregar suas peças';

  @override
  String get todayWearTitle => 'Usadas hoje';

  @override
  String get todayWearEmptyHint =>
      'Adicione suas roupas e registre aqui o que você usa.';

  @override
  String get todayWearHint =>
      'Toque no que está usando e registre tudo de uma vez.';

  @override
  String get addFirstItem => 'Adicionar primeira peça';

  @override
  String get logging => 'Registrando…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registrar $n peças hoje',
      one: 'Registrar $n peça hoje',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Data e nota';

  @override
  String selectItemLabel(String name) {
    return 'Selecionar $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Uso registrado · $day';
  }

  @override
  String get undoWearFailed =>
      'Não foi possível desfazer o registro de uso. Tente de novo.';

  @override
  String get changeWearDateFailed =>
      'Não foi possível alterar a data. Tente de novo.';

  @override
  String wearDateChanged(String date) {
    return 'Nova data de uso: $date';
  }

  @override
  String get changeBasketFailed =>
      'Não foi possível atualizar o cesto de roupas. Tente de novo.';

  @override
  String get removedFromBasket => 'Retirada do cesto de roupas';

  @override
  String get addedToBasket => 'Adicionada ao cesto de roupas';

  @override
  String get editNoteFailed => 'Não foi possível editar a nota. Tente de novo.';

  @override
  String get noteEdited => 'Nota atualizada';

  @override
  String get deleteWearFailed =>
      'Não foi possível excluir o registro de uso. Tente de novo.';

  @override
  String get wearDeleted => 'Registro de uso excluído';

  @override
  String get archiveFailed =>
      'Não foi possível arquivar a peça. Tente de novo.';

  @override
  String get itemArchived => 'Peça arquivada. O histórico foi mantido';

  @override
  String get itemBackInWardrobe => 'De volta ao guarda-roupa';

  @override
  String get deleteItemFailed =>
      'Não foi possível excluir a peça. Tente de novo.';

  @override
  String get itemDeleted => 'Peça excluída do guarda-roupa';

  @override
  String get itemLoadFailed => 'Não foi possível carregar a peça';

  @override
  String get menuEdit => 'Editar';

  @override
  String get menuUnarchive => 'Devolver ao guarda-roupa';

  @override
  String get menuArchive => 'Arquivar';

  @override
  String get menuDelete => 'Excluir';

  @override
  String get logWear => 'Registrar uso';

  @override
  String get logWearShort => 'Registrar uso';

  @override
  String get removeFromBasketShort => 'Tirar do cesto';

  @override
  String get wearHistory => 'Histórico de uso';

  @override
  String get archivedStatus => 'Arquivada';

  @override
  String get archivedNotice =>
      'Fora do guarda-roupa, das estatísticas do Início e do cesto de roupas. O histórico de uso e lavagem é mantido.';

  @override
  String get archiveDialogTitle => 'Arquivar esta peça?';

  @override
  String get archiveDialogBody =>
      'Ela sairá do guarda-roupa, das estatísticas do Início e do cesto de roupas.\nA foto e o histórico de uso e lavagem são mantidos.\nVocê pode trazê-la de volta quando quiser em “Peças arquivadas”.';

  @override
  String get archiveReasonOptional => 'Motivo (opcional)';

  @override
  String get archiveConfirm => 'Arquivar';

  @override
  String get deleteWearTitle => 'Excluir este registro de uso?';

  @override
  String get deleteWearBody =>
      'A contagem de usos e o status da peça também serão ajustados. Não é possível desfazer.';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteItemTitle => 'Excluir esta peça?';

  @override
  String get deleteItemBody =>
      'A foto e todo o histórico de uso e lavagem serão excluídos.\nNão é possível desfazer.\nPara manter o histórico, use “Arquivar”.';

  @override
  String get editNote => 'Editar nota';

  @override
  String get editNoteSubtitle =>
      'Só a nota deste registro muda. Contagem e status continuam iguais.';

  @override
  String get editNoteExample => 'Ex.: evento ao ar livre, um pouco quente';

  @override
  String get noPhotoHint => 'Sem foto · Adicione em Editar';

  @override
  String get editDate => 'Editar data';

  @override
  String get deleteLog => 'Excluir registro';

  @override
  String get historyLoadFailed =>
      'Não foi possível carregar o histórico de uso';

  @override
  String get historyEmpty => 'Nada registrado ainda.';

  @override
  String get eventWashed => 'Lavada';

  @override
  String get wearLog => 'Usada';

  @override
  String get manageLog => 'Gerenciar registro';

  @override
  String get wearsSinceWash => 'Usos desde a lavagem';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Meta: lavar após $n usos',
      one: '• Meta: lavar após $n uso',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Total de usos';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Última lavagem';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças lavadas',
      one: '$n peça lavada',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Não foi possível marcar as peças como lavadas. Tente de novo.';

  @override
  String get laundryIntro =>
      'Peças que você colocou no cesto ou que precisam de lavagem.\nLave por cor e tipo de cuidado e depois marque como lavadas.';

  @override
  String get washing => 'Marcando como lavadas…';

  @override
  String get markSelectedWashed => 'Marcar seleção como lavada';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças para lavar',
      one: '$n peça para lavar',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Desmarcar tudo';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get laundryEmpty => 'Nada para lavar.';

  @override
  String get clearGroup => 'Desmarcar grupo';

  @override
  String get selectGroup => 'Selecionar grupo';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Ver $name, $category · $care, usos: $wears/$cycle';
  }

  @override
  String get backupSubject => 'Backup do Closetimo';

  @override
  String get backupCreating => 'Criando o arquivo de backup';

  @override
  String get backupFailed => 'Não foi possível fazer o backup';

  @override
  String get backupExportFailed =>
      'Não foi possível exportar o arquivo de backup';

  @override
  String get backupCanceled => 'Backup cancelado';

  @override
  String get backupExported => 'Arquivo de backup exportado';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotos não encontradas',
      one: '$n foto não encontrada',
    );
    return 'Arquivo de backup exportado · $_temp0';
  }

  @override
  String get restoreCanceled => 'Restauração cancelada';

  @override
  String get backupChecking => 'Verificando o arquivo de backup';

  @override
  String get restoreUnavailable => 'Não é possível restaurar';

  @override
  String get restoring => 'Restaurando';

  @override
  String get restoreFailed => 'Não foi possível restaurar';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items peças',
      one: '$items peça',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs registros',
      one: '$logs registro',
    );
    return 'Backup restaurado · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Não foi possível ler o arquivo de backup.\nEle pode estar danificado ou não ser um backup do Closetimo.';

  @override
  String get backupErrorNewer =>
      'Este backup foi feito em uma versão mais nova do app.\nAtualize o app e tente de novo.';

  @override
  String get backupErrorVersion => 'Este formato de backup não é compatível.';

  @override
  String get backupErrorStorage =>
      'Espaço de armazenamento insuficiente.\nLibere espaço e tente de novo.';

  @override
  String get backupErrorIo =>
      'Não foi possível processar o arquivo.\nTente de novo mais tarde.';

  @override
  String get backupErrorUnknown =>
      'Algo deu errado.\nTente de novo mais tarde.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nSeus dados atuais não foram alterados.';
  }

  @override
  String get restoreDialogTitle => 'Restaurar do backup?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Backup: $created\nPeças: $items · Registros: $logs · Fotos: $photos\n\nSeu guarda-roupa atual (peças: $currentItems · registros: $currentLogs)\nserá apagado e substituído pelo backup.\nNão é possível desfazer.';
  }

  @override
  String get restore => 'Restaurar';

  @override
  String get browserOpenFailed =>
      'Não foi possível abrir o navegador. Tente de novo mais tarde.';

  @override
  String get settingsLoadFailed => 'Não foi possível carregar os ajustes';

  @override
  String get settingsIntro => 'Deixe o app do seu jeito.';

  @override
  String get manageItemsSection => 'Gerenciar peças';

  @override
  String get manageTags => 'Gerenciar tags';

  @override
  String get dataSection => 'Dados';

  @override
  String get dataSectionCaption =>
      'Os arquivos de backup são salvos apenas onde você escolher (Arquivos, iCloud Drive, Google Drive etc.). Eles contêm as fotos e o histórico das suas peças.';

  @override
  String get backupData => 'Fazer backup dos dados';

  @override
  String get restoreFromBackup => 'Restaurar do backup';

  @override
  String get otherSection => 'Outros';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appInfo => 'Versão do app';

  @override
  String get photoAnalysisSection => 'Análise de fotos';

  @override
  String get photoAnalysisCaptionAndroid =>
      'As fotos são analisadas somente neste aparelho e nunca saem dele. O Google ML Kit pode enviar informações de diagnóstico (como modelo do aparelho e métricas de desempenho) ao Google. Os resultados são apenas sugestões, e você pode alterá-los quando quiser.';

  @override
  String get photoAnalysisCaption =>
      'As fotos são analisadas somente neste aparelho e nunca são enviadas a lugar nenhum. Os resultados são apenas sugestões, e você pode alterá-los quando quiser.';

  @override
  String get suggestPhotoColors => 'Sugerir cores pelas fotos';

  @override
  String get alwaysOn => 'Sempre ativo';

  @override
  String get autoRemoveBackground => 'Remover fundo das fotos';

  @override
  String get onDeviceAi => 'Análise detalhada com IA no aparelho';

  @override
  String get onDeviceAiPreparing =>
      'Análise detalhada com IA no aparelho (preparando modelo)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Ative o Apple Intelligence para usar';

  @override
  String get curatorInitial => 'S';

  @override
  String get curatorName => 'Seu perfil';

  @override
  String get curatorSinceToday => 'Começando agora com o Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Com o Closetimo há $n meses',
      one: 'Com o Closetimo há $n mês',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Não foi possível alterar o lembrete. Tente de novo.';

  @override
  String get notificationsDeniedTitle => 'As notificações estão desativadas';

  @override
  String get notificationsDeniedBody =>
      'Permita as notificações do Closetimo nos ajustes do celular e ative esta opção de novo.';

  @override
  String get close => 'Fechar';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get openSettingsFailed =>
      'Não foi possível abrir os ajustes do celular.';

  @override
  String get remindersSection => 'Lembretes';

  @override
  String get remindersCaption =>
      'Agendados só neste aparelho, sem usar a internet.';

  @override
  String get laundryReminder => 'Lembrete de lavagem';

  @override
  String get laundryReminderDescription => 'Quando houver peças para lavar';

  @override
  String get weeklyReport => 'Resumo semanal do guarda-roupa';

  @override
  String get weeklyReportDescription => 'Seus looks da semana, todo domingo';

  @override
  String get unwornReminder => 'Peças sem uso';

  @override
  String unwornReminderDescription(int days) {
    return 'No primeiro sábado de cada mês, peças sem uso há mais de $days dias';
  }

  @override
  String get reminderTime => 'Horário dos lembretes';

  @override
  String get reminderTimeHint =>
      'Todos os lembretes ativos são enviados neste horário.';

  @override
  String get mergeTagsTitle => 'Juntar tags?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '“$from” ($fromCount) será incorporada a “$to” ($toCount). Peças com as duas tags ficarão com uma só.';
  }

  @override
  String get merge => 'Juntar';

  @override
  String get changeTagFailed =>
      'Não foi possível alterar a tag. Tente de novo.';

  @override
  String tagMerged(String tag) {
    return 'Tags reunidas em “$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Novo nome da tag: “$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Excluir a tag “$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'A tag será removida de $n peças.',
      one: 'A tag será removida de $n peça.',
    );
    return '$_temp0 As roupas e o histórico de uso são mantidos.';
  }

  @override
  String get deleteTagConfirm => 'Excluir';

  @override
  String get deleteTagFailed =>
      'Não foi possível excluir a tag. Tente de novo.';

  @override
  String tagDeleted(String tag) {
    return 'Tag “$tag” excluída';
  }

  @override
  String get tagsLoadFailed => 'Não foi possível carregar as tags';

  @override
  String get tagManageIntro =>
      'Ao renomear uma tag, todas as peças com ela são atualizadas. Usar um nome que já existe junta as duas tags. Excluir uma tag não apaga suas roupas nem o histórico de uso.';

  @override
  String get tagsEmpty =>
      'Nenhuma tag ainda.\nAdicione ao editar uma peça ou selecione várias no guarda-roupa.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças',
      one: '$n peça',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Renomear “$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Excluir “$tag”';
  }

  @override
  String get renameTagTitle => 'Renomear tag';

  @override
  String get newName => 'Novo nome';

  @override
  String get change => 'Renomear';

  @override
  String bucketAll(String bucket) {
    return 'Tudo: $bucket';
  }

  @override
  String get readyToWear => 'Prontas para usar';

  @override
  String seasonItems(String season) {
    return 'Estação: $season';
  }

  @override
  String get all => 'Tudo';

  @override
  String get noTagToRemove => 'Nenhuma destas peças tinha a tag';

  @override
  String get tagAlreadyAttached => 'Todas as peças já têm essa tag';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças',
      one: '$n peça',
    );
    return 'Tag “$tag” removida de $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças',
      one: '$n peça',
    );
    return 'Tag “$tag” adicionada a $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Editar tags de $n peças',
      one: 'Editar tags de $n peça',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tags para adicionar';

  @override
  String get newTagHint => 'Nova tag (ex.: preto, verão)';

  @override
  String get attach => 'Adicionar';

  @override
  String get attachExistingTags => 'Adicionar uma tag já usada';

  @override
  String get detachFromSelected => 'Remover das peças selecionadas';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças',
      one: '$n peça',
    );
    return 'Remover tag $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Remover uma tag não apaga suas roupas nem o histórico de uso.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Processando $n peças…',
      one: 'Processando $n peça…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selecionadas',
      one: '$n selecionada',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtro: $summary';
  }

  @override
  String get resetSelection => 'Desmarcar';

  @override
  String get exitSelection => 'Sair da seleção';

  @override
  String get actionFailed => 'Não foi possível concluir. Tente de novo.';

  @override
  String get logWearFailedKeepSelection =>
      'Não foi possível registrar o uso. Sua seleção foi mantida.';

  @override
  String skippedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ignoradas',
      one: '$n ignorada',
    );
    return ' ($_temp0)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças registradas',
      one: '$n peça registrada',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Não foi possível adicionar ao cesto de roupas. Tente de novo.';

  @override
  String get allInBasketAlready => 'Todas já estão no cesto de roupas';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças adicionadas ao cesto de roupas',
      one: '$n peça adicionada ao cesto de roupas',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Nenhuma peça encontrada.';

  @override
  String get wardrobeEmpty =>
      'Nenhuma peça ainda.\nToque em + no topo para adicionar a primeira.';

  @override
  String get myWardrobe => 'Meu guarda-roupa';

  @override
  String get wardrobeIntro =>
      'Sua coleção, organizada por limpeza e frequência de uso.';

  @override
  String get wardrobeLoadFailed => 'Não foi possível carregar seu guarda-roupa';

  @override
  String get addToBasketShort => 'Pôr no cesto';

  @override
  String get detailFilter => 'Filtros';

  @override
  String get detailFilterHint =>
      'Mostra peças com qualquer opção escolhida em cada linha, atendendo a todas as linhas usadas.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mostrar $n peças',
      one: 'Mostrar $n peça',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n resultados',
      one: '$n resultado',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Limpar filtros';

  @override
  String get todayWearLogged => 'Uso de hoje registrado';

  @override
  String quickActionsLabel(String name) {
    return 'Ações rápidas: $name';
  }

  @override
  String get removeFromBasket => 'Tirar do cesto de roupas';

  @override
  String get addToBasket => 'Pôr no cesto de roupas';

  @override
  String get findByTag => 'Buscar por tag';

  @override
  String get findByTagHint =>
      'Mostra peças com qualquer uma das tags escolhidas. Funciona junto com os filtros de categoria e ocasião.';

  @override
  String get showAll => 'Mostrar tudo';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Aplicar $n tags',
      one: 'Aplicar $n tag',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtros, $n aplicados',
      one: 'Filtros, $n aplicado',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Peças marcadas com a estação $season ou sem estação definida.';
  }

  @override
  String get readyFilterHint =>
      'Peças que ainda não precisam de lavagem e não estão no cesto de roupas. Isso se baseia nos seus registros, então confira o estado real da peça.';

  @override
  String get searchHint => 'Busque por nome, cor, marca, tag';

  @override
  String get clearSearch => 'Limpar busca';

  @override
  String tagFilterSingle(String tag) {
    return 'Tag: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tags',
      one: '$n tag',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Status';

  @override
  String get sortRecentShort => 'Uso recente';

  @override
  String get sortMostWornShort => 'Mais usadas';

  @override
  String get sortStatus => 'Ordenar: Status (limpas primeiro)';

  @override
  String get sortRecent => 'Ordenar: Uso recente';

  @override
  String get sortMostWorn => 'Ordenar: Mais usadas';

  @override
  String get sortPicker => 'Escolher ordenação';

  @override
  String sortLabel(String sort) {
    return 'Ordenar: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Não foi possível iniciar o app.\n$error';
  }

  @override
  String get subTypeTshirt => 'Camiseta';

  @override
  String get subTypeShirt => 'Camisa ou blusa';

  @override
  String get subTypeKnit => 'Tricô';

  @override
  String get subTypeSweatshirt => 'Moletom';

  @override
  String get subTypeHoodie => 'Moletom com capuz';

  @override
  String get subTypeSleeveless => 'Regata';

  @override
  String get subTypePolo => 'Polo';

  @override
  String get subTypeJeans => 'Calça jeans';

  @override
  String get subTypeSlacks => 'Calça social';

  @override
  String get subTypeCottonPants => 'Calça de sarja';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Saia';

  @override
  String get subTypeJogger => 'Calça de moletom';

  @override
  String get subTypeLeggings => 'Legging';

  @override
  String get subTypeCoat => 'Casaco';

  @override
  String get subTypePadding => 'Jaqueta puffer';

  @override
  String get subTypeJacket => 'Jaqueta';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Jaqueta casual';

  @override
  String get subTypeCardigan => 'Cardigã';

  @override
  String get subTypeVest => 'Colete';

  @override
  String get subTypeDress => 'Vestido';

  @override
  String get subTypeJumpsuit => 'Macacão';

  @override
  String get subTypeSneakers => 'Tênis';

  @override
  String get subTypeDressShoes => 'Sapato social';

  @override
  String get subTypeBoots => 'Botas';

  @override
  String get subTypeSandals => 'Sandália ou chinelo';

  @override
  String get subTypeLoafers => 'Mocassim';

  @override
  String get subTypeBackpack => 'Mochila';

  @override
  String get subTypeShoulderBag => 'Bolsa de ombro';

  @override
  String get subTypeToteBag => 'Bolsa tote';

  @override
  String get subTypeCrossBag => 'Bolsa transversal';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Chapéu ou boné';

  @override
  String get subTypeScarf => 'Cachecol ou lenço';

  @override
  String get subTypeBelt => 'Cinto';

  @override
  String get subTypeGloves => 'Luvas';

  @override
  String get subTypeSocks => 'Meias';

  @override
  String get subTypeJewelry => 'Joias';

  @override
  String get subTypeWatch => 'Relógio';

  @override
  String get subTypeEyewear => 'Óculos';

  @override
  String get subTypeTie => 'Gravata';

  @override
  String get colorBlack => 'Preto';

  @override
  String get colorWhite => 'Branco';

  @override
  String get colorGray => 'Cinza';

  @override
  String get colorIvory => 'Marfim';

  @override
  String get colorBeige => 'Bege';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Marrom';

  @override
  String get colorNavy => 'Azul-marinho';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorSkyblue => 'Azul-claro';

  @override
  String get colorDenim => 'Azul jeans';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorKhaki => 'Verde-oliva';

  @override
  String get colorRed => 'Vermelho';

  @override
  String get colorBurgundy => 'Vinho';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorPurple => 'Roxo';

  @override
  String get colorYellow => 'Amarelo';

  @override
  String get colorOrange => 'Laranja';

  @override
  String get materialCotton => 'Algodão';

  @override
  String get materialWool => 'Lã ou tricô';

  @override
  String get materialCashmere => 'Caxemira';

  @override
  String get materialDenim => 'Jeans';

  @override
  String get materialLeather => 'Couro';

  @override
  String get materialLinen => 'Linho';

  @override
  String get materialSilk => 'Seda';

  @override
  String get materialSynthetic => 'Técnico ou sintético';

  @override
  String get patternSolid => 'Liso';

  @override
  String get patternStripe => 'Listrado';

  @override
  String get patternCheck => 'Xadrez';

  @override
  String get patternDot => 'Poá';

  @override
  String get patternGraphic => 'Estampado ou logo';

  @override
  String get patternFloral => 'Floral';

  @override
  String get categoryOuter => 'Casacos e jaquetas';

  @override
  String get categoryTop => 'Partes de cima';

  @override
  String get categoryBottom => 'Partes de baixo';

  @override
  String get categoryOnepiece => 'Vestidos';

  @override
  String get categoryShoes => 'Calçados';

  @override
  String get categoryBag => 'Bolsas';

  @override
  String get categoryAccessory => 'Acessórios';

  @override
  String get categoryActivewear => 'Roupa esportiva';

  @override
  String get categoryEtc => 'Outros';

  @override
  String get categoryUncategorized => 'Sem categoria';

  @override
  String get bucketOthers => 'Demais peças';

  @override
  String get seasonSpring => 'Primavera';

  @override
  String get seasonSummer => 'Verão';

  @override
  String get seasonAutumn => 'Outono';

  @override
  String get seasonWinter => 'Inverno';

  @override
  String get archiveReasonNone => 'Sem motivo';

  @override
  String get archiveReasonSeasonal => 'Fora de estação';

  @override
  String get archiveReasonNoLongerOwned => 'Não tenho mais';

  @override
  String get purposeSport => 'Esporte';

  @override
  String get purposeDaily => 'Dia a dia';

  @override
  String get purposeWork => 'Trabalho';

  @override
  String get purposeOuting => 'Passeio';

  @override
  String get purposeFormal => 'Formal';

  @override
  String get purposeTravel => 'Viagem';

  @override
  String get purposeHome => 'Ficar em casa';

  @override
  String get careDryClean => 'Lavar a seco';

  @override
  String get careMachine => 'Lavar à máquina';

  @override
  String get careHandWash => 'Lavar à mão';

  @override
  String get careUnspecified => 'Não definido';

  @override
  String get washGroupHandCare => 'À mão ou a seco';

  @override
  String get washGroupDenim => 'Jeans';

  @override
  String get washGroupLight => 'Brancas e claras';

  @override
  String get washGroupDark => 'Escuras e coloridas';

  @override
  String get washGroupUnsorted => 'Sem cor definida';

  @override
  String get untitledItem => 'Peça sem nome';

  @override
  String get autoNameGenericItem => 'Peça';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Bom dia';

  @override
  String get greetingAfternoon => 'Boa tarde';

  @override
  String get greetingEvening => 'Boa noite';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias atrás',
      one: '$n dia atrás',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Hora de lavar roupa';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças estão esperando para ser lavadas.',
      one: '$n peça está esperando para ser lavada.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Seu resumo semanal do guarda-roupa';

  @override
  String get reminderWeeklyEmptyBody =>
      'Nada registrado nesta semana ainda. Comece pelo que está usando hoje.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items peças',
      one: '$items peça',
    );
    String _temp1 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears usos',
      one: '$wears uso',
    );
    return 'Nesta semana, você usou $_temp0, com $_temp1 no total.';
  }

  @override
  String get reminderUnwornTitle => 'Tem roupa com saudade de você';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n peças estão sem uso',
      one: '$n peça está sem uso',
    );
    return '$_temp0 há mais de $days dias. Que tal dar uma olhada?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a ou $b';
  }

  @override
  String filterColors(String values) {
    return 'Cor: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Estação: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Ocasião: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tags: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Busca “$query”';
  }

  @override
  String get iosCameraUsage =>
      'O Closetimo usa a câmera para fotografar suas roupas e adicioná-las ao guarda-roupa. As fotos ficam salvas somente neste aparelho.';

  @override
  String get iosPhotoLibraryUsage =>
      'O Closetimo precisa de acesso às fotos para você adicionar imagens das suas roupas ao guarda-roupa. As fotos escolhidas ficam salvas somente neste aparelho.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=camiseta,camisetas,t-shirt,tshirt,blusinha,baby look;shirt=camisa,camisas,blusa,blusas,camisa social,camisete,bata;knit=tricô,trico,suéter,sueter,pulôver,pulover,blusa de lã,blusa de tricô,gola alta,cacharrel;sweatshirt=moletom,moletons,blusa de moletom,moletom careca;hoodie=moletom com capuz,blusa com capuz,blusa de capuz,canguru,hoodie;sleeveless=regata,regatas,camiseta regata,blusa regata,camiseta sem manga,cropped,top,blusa de alcinha;polo=polo,polos,camisa polo,camiseta polo;jeans=calça jeans,calças jeans,calca jeans,jeans;slacks=calça social,calças sociais,calça de alfaiataria,calça alfaiataria,pantalona;cotton_pants=calça de sarja,calça sarja,calça chino,chino,calça cáqui,calça de algodão;shorts=short,shorts,bermuda,bermudas,short jeans,bermuda jeans;skirt=saia,saias,minissaia,saia jeans;jogger=calça de moletom,calça moletom,jogger,calça jogger,calça de treino,calça esportiva;leggings=legging,leggings,calça legging;coat=casaco,casacos,sobretudo,sobretudos,trench coat,casacão;padding=puffer,jaqueta puffer,jaqueta acolchoada,casaco acolchoado,jaqueta matelassê,parka;jacket=jaqueta,jaquetas,jaqueta jeans,jaqueta de couro,corta-vento,corta vento;blazer=blazer,blazers,paletó,paletós,terno;jumper=bomber,jaqueta bomber,jaqueta casual,jaqueta college;cardigan=cardigã,cardigãs,cardigan,cardigans;vest=colete,coletes,colete puffer;dress=vestido,vestidos,vestido longo;jumpsuit=macacão,macacões,macacao,macaquinho,macaquinhos,jardineira;sneakers=tênis,tenis,sneaker,sneakers;dress_shoes=sapato,sapatos,sapato social,sapatos sociais,salto alto,scarpin,oxford,sapatilha,sapatilhas;boots=bota,botas,coturno,coturnos,botinha,galocha;sandals=sandália,sandálias,sandalia,sandalias,chinelo,chinelos,rasteirinha,papete;loafers=mocassim,mocassins,loafer,loafers;backpack=mochila,mochilas;shoulder_bag=bolsa,bolsas,bolsa de ombro;tote_bag=tote,bolsa tote,ecobag,sacola,bolsa sacola;cross_bag=bolsa transversal,transversal,bolsa tiracolo,tiracolo,bolsa carteiro;clutch=clutch,carteira de mão,bolsa de mão;hat=chapéu,chapéus,chapeu,boné,bonés,bone,gorro,gorros,boina,touca;scarf=cachecol,cachecóis,lenço,lenços,echarpe,xale;belt=cinto,cintos;gloves=luva,luvas;socks=meia,meias,meia-calça;jewelry=joia,joias,colar,colares,anel,anéis,brinco,brincos,pulseira,pulseiras,bijuteria;watch=relógio,relógios,relogio;eyewear=óculos,oculos,óculos de sol,óculos escuros;tie=gravata,gravatas,gravata-borboleta,gravata borboleta';

  @override
  String get nameKeywordsColors =>
      'black=preto,preta,pretos,pretas,negro,negra;white=branco,branca,brancos,brancas;gray=cinza,cinzas,grafite,chumbo,mescla;ivory=marfim,off white,off-white,creme,cru;beige=bege,beges,nude,areia;camel=camel,caramelo;brown=marrom,marrons,café,chocolate;navy=azul-marinho,azul marinho,marinho;blue=azul,azuis,azul royal,azul-royal,azul escuro,cobalto;skyblue=azul-claro,azul claro,azul-celeste,azul celeste,azul bebê;denim=azul jeans,azul denim;green=verde,verdes,verde-escuro,verde claro,esmeralda;khaki=cáqui,caqui,verde-oliva,verde oliva,oliva,verde militar,verde-militar;red=vermelho,vermelha,vermelhos,vermelhas;burgundy=vinho,bordô,bordo,marsala,borgonha;pink=rosa,rosas,pink,rosa-claro,rosa claro,salmão;purple=roxo,roxa,roxos,roxas,lilás,lilas,lavanda,violeta;yellow=amarelo,amarela,amarelos,amarelas,mostarda;orange=laranja,laranjas,coral,terracota';

  @override
  String get nameKeywordsMaterials =>
      'cotton=algodão,algodao,sarja,malha de algodão;wool=lã,merino,lã merino,tricô;cashmere=caxemira,cashmere,cashmira;denim=jeans,denim;leather=couro,camurça,couro sintético,nobuck;linen=linho;silk=seda,cetim;synthetic=poliéster,poliester,nylon,náilon,poliamida,elastano,fleece,viscose,acrílico,sintético,dry fit,dry-fit,gore-tex';

  @override
  String get nameKeywordsPatterns =>
      'solid=liso,lisa,lisos,lisas;stripe=listrado,listrada,listrados,listradas,listras,risca de giz;check=xadrez,quadriculado,quadriculada,vichy,príncipe de gales,tartan;dot=poá,poa,bolinha,bolinhas,de bolinhas;graphic=estampado,estampada,estampados,estampadas,estampa,logo,logotipo;floral=floral,florais,florido,florida,floridos,floridas,flores,de flores';

  @override
  String get laundryTip1 =>
      'Lave linho com água fria para proteger as fibras naturais.';

  @override
  String get laundryTip2 =>
      'Lave tricôs de caxemira à mão e seque-os na horizontal, à sombra.';

  @override
  String get laundryTip3 =>
      'Vire o jeans do avesso e lave com água fria para desbotar menos.';

  @override
  String get laundryTip4 =>
      'Para blusas de seda, o mais seguro é lavar à mão com sabão neutro.';

  @override
  String get laundryTip5 =>
      'Separe as roupas escuras por cor e lave-as à parte na primeira vez.';

  @override
  String get laundryTip6 =>
      'No fim da estação, mande os casacos de lã para lavagem a seco e guarde-os em local arejado.';

  @override
  String get laundryTip7 =>
      'Secar camisetas brancas por um tempinho ao sol ajuda a mantê-las claras.';

  @override
  String get laundryTip8 =>
      'Lave tecidos pesados, como toalhas e roupa de cama, separadamente para reduzir o atrito.';

  @override
  String get laundryTip9 =>
      'Uma centrifugação um pouco mais curta cuida melhor das suas roupas.';

  @override
  String get laundryTip10 =>
      'Deixe as roupas arejarem por 30 minutos antes de guardar para não fixar odores.';
}
