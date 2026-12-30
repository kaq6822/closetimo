// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get itemDetailTitle => 'Dettagli capo';

  @override
  String get editItemTitle => 'Modifica capo';

  @override
  String get reminderChannelName => 'Promemoria dell’armadio';

  @override
  String get reminderChannelDescription =>
      'Promemoria per bucato, report settimanale e capi non indossati';

  @override
  String get errorDataSafeRetry => 'I tuoi dati sono al sicuro. Riprova.';

  @override
  String get retry => 'Riprova';

  @override
  String get navHome => 'Home';

  @override
  String get navWardrobe => 'Armadio';

  @override
  String get navLaundry => 'Bucato';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String colorSwatchLabel(String color) {
    return 'Colore: $color';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get statusClean => 'Pulito';

  @override
  String get statusNeedsWash => 'Da lavare';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Indietro';

  @override
  String get addItemAction => 'Aggiungi capo';

  @override
  String get wearDate => 'Indossato il';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Indossato · $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registra i $n capi selezionati nella stessa data.',
      one: 'Registra il capo selezionato in questa data.',
    );
    return '$_temp0 Puoi lasciare vuota la nota.';
  }

  @override
  String get wearSheetSingleHint =>
      'Aggiungi una breve nota, se vuoi, o lascia vuoto.';

  @override
  String get wearNoteExample => 'es. Riunione in ufficio, un po’ caldo';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registra $n capi',
      one: 'Registra $n capo',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Registra';

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get pickDate => 'Scegli una data';

  @override
  String get itemNotFound => 'Capo non trovato';

  @override
  String get photoLoadFailed =>
      'Impossibile caricare la foto. Controlla l’accesso alle foto.';

  @override
  String get photoAddFailed => 'Impossibile aggiungere le foto. Riprova.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi aggiunti.',
      one: '$n capo aggiunto.',
    );
    return '$_temp0 Vuoi sistemarli uno alla volta?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi aggiunti.',
      one: '$n capo aggiunto.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: 'Impossibile aggiungere $failed foto',
      one: 'Impossibile aggiungere $failed foto',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Uscire senza salvare?';

  @override
  String get discardFormBody => 'Quello che hai inserito finora andrà perso.';

  @override
  String get keepEditing => 'Continua a modificare';

  @override
  String get discard => 'Esci';

  @override
  String get editFailed => 'Impossibile salvare le modifiche. Riprova.';

  @override
  String get addFailed => 'Impossibile aggiungere il capo. Riprova.';

  @override
  String get itemUpdated => 'Capo aggiornato';

  @override
  String get savedAddNext => 'Salvato. Aggiungi il prossimo capo';

  @override
  String get itemAdded => 'Capo aggiunto all’armadio';

  @override
  String get required => 'Obbligatorio';

  @override
  String get nameOrPhotoHint => 'Basta un nome o una foto';

  @override
  String autoNameHint(String name) {
    return 'Lascia vuoto per salvare come “$name”';
  }

  @override
  String get editItemSubtitle => 'Modifica capo';

  @override
  String get newItemSubtitle => 'Nuovo capo';

  @override
  String get save => 'Salva';

  @override
  String get addMultiplePhotos => 'Aggiungine più di uno';

  @override
  String get itemNameLabel => 'Nome';

  @override
  String get itemNameExample => 'es. Cappotto di lana beige';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get optional => 'Facoltativo';

  @override
  String get subTypeLabel => 'Tipo';

  @override
  String get categoryHint => 'Non sai ancora? Puoi lasciarlo senza categoria.';

  @override
  String get colorLabel => 'Colore';

  @override
  String get pickedFromPhoto =>
      'Scelto dalla foto. Cambialo se non corrisponde';

  @override
  String get colorLimitHint => 'Fino a 3. Il primo è il colore principale';

  @override
  String get seasonLabel => 'Stagione';

  @override
  String get purposeLabel => 'Occasione';

  @override
  String get brandLabel => 'Marca';

  @override
  String get brandExample => 'es. ZARA';

  @override
  String get materialLabel => 'Materiale';

  @override
  String get patternLabel => 'Fantasia';

  @override
  String get tagLabel => 'Tag';

  @override
  String get tagNote => 'Luoghi, occasioni, quello che vuoi';

  @override
  String get washCycleLabel => 'Frequenza di lavaggio';

  @override
  String get washCycleOnHint =>
      'Diventa “Da lavare” dopo questo numero di utilizzi.';

  @override
  String get washCycleOffHint =>
      'Mettilo tu nella cesta del bucato quando serve un lavaggio.';

  @override
  String get careMethodLabel => 'Tipo di lavaggio';

  @override
  String get careMethodHint =>
      'Segui sempre l’etichetta di lavaggio del capo. In caso di dubbio, lascia “Non specificato”.';

  @override
  String get purchaseDate => 'Data di acquisto';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get addItemSubmit => 'Aggiungi capo';

  @override
  String get saveAndAddNext => 'Salva e aggiungi un altro';

  @override
  String get moreInfoOptional => 'Altri dettagli (facoltativo)';

  @override
  String get moreInfoSummary =>
      'Marca · Materiale · Fantasia · Tag · Frequenza di lavaggio · Tipo di lavaggio · Data di acquisto';

  @override
  String get trackByWears => 'Conta gli utilizzi';

  @override
  String get pickPurchaseDate => 'Scegli la data di acquisto';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Preparazione foto… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Rimozione degli sfondi e scelta dei colori';

  @override
  String get saveFailed => 'Impossibile salvare. Riprova.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi sistemati',
      one: '$n capo sistemato',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Sistema i capi';

  @override
  String get later => 'Più tardi';

  @override
  String get saveAndFinish => 'Salva e termina';

  @override
  String get saveAndNext => 'Salva e continua';

  @override
  String get nothingToSort => 'Niente da sistemare';

  @override
  String get goBackButton => 'Torna indietro';

  @override
  String get allSeasons => 'Tutte le stagioni';

  @override
  String suggestedSeasons(String seasons) {
    return 'Suggerimento: $seasons';
  }

  @override
  String get takePhoto => 'Scatta una foto';

  @override
  String get chooseFromAlbum => 'Scegli dall’album';

  @override
  String get useOriginalPhoto => 'Usa la foto originale';

  @override
  String get useOriginalPhotoHint => 'Mostra la foto così com’è, con lo sfondo';

  @override
  String get removePhoto => 'Rimuovi foto';

  @override
  String get changeItemPhoto => 'Cambia la foto del capo';

  @override
  String get addItemPhoto => 'Aggiungi una foto del capo';

  @override
  String get addPhotoHint => 'Aggiungi una foto e sceglieremo i colori';

  @override
  String get analyzingPhoto => 'Analisi della foto…';

  @override
  String removeTagLabel(String tag) {
    return 'Rimuovi il tag $tag';
  }

  @override
  String get tagExample => 'es. nero, estate';

  @override
  String get addTag => 'Aggiungi tag';

  @override
  String attachTagLabel(String tag) {
    return 'Aggiungi il tag $tag';
  }

  @override
  String get wearCount => 'Utilizzi';

  @override
  String get decreaseWearCount => 'Riduci il numero di utilizzi';

  @override
  String get increaseWearCount => 'Aumenta il numero di utilizzi';

  @override
  String itemUnarchived(String name) {
    return '$name è di nuovo nell’armadio';
  }

  @override
  String get unarchiveFailed => 'Impossibile rimetterlo nell’armadio. Riprova.';

  @override
  String get archiveTitle => 'Archivio';

  @override
  String get archiveLoadFailed => 'Impossibile caricare l’archivio';

  @override
  String get archiveIntro =>
      'I capi archiviati non compaiono nell’armadio, nelle statistiche della Home né nella cesta del bucato.\nLa cronologia di utilizzi e lavaggi resta salvata.';

  @override
  String get archiveEmpty => 'Nessun capo archiviato';

  @override
  String archivedOn(String date) {
    return 'Archiviato · $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n utilizzi in totale',
      one: '$n utilizzo in totale',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Vedi $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Rimetti nell’armadio: $name';
  }

  @override
  String get unarchiveShort => 'Ripristina';

  @override
  String get homeLoadFailed => 'Impossibile caricare l’armadio';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'L’armadio di oggi';

  @override
  String get laundryLoadFailed => 'Impossibile caricare la cesta del bucato';

  @override
  String get laundryBasket => 'Cesta del bucato';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n in attesa',
      one: '$n in attesa',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n altri',
      one: '+$n altro',
    );
    return '$_temp0';
  }

  @override
  String get openLaundry => 'Vai al bucato ›';

  @override
  String expertTip(String tip) {
    return 'Consiglio dell’esperto: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'La cesta è vuota. Tieni premuti i capi nell’armadio, o tocca “Cesta del bucato” in un capo, per raccoglierli qui.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi da sistemare',
      one: '$n capo da sistemare',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint =>
      'Tocca per scegliere categoria, colore e stagione';

  @override
  String get statTotal => 'Totale';

  @override
  String get statClean => 'Puliti';

  @override
  String get statNeedsCare => 'Da lavare';

  @override
  String get logWearFailed => 'Impossibile registrare l’utilizzo. Riprova.';

  @override
  String get noLoggableItems => 'Nessun capo da registrare';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi registrati',
      one: '$n capo registrato',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Annulla';

  @override
  String get wearLogUndone => 'Registrazione annullata';

  @override
  String get itemsLoadFailed => 'Impossibile caricare i capi';

  @override
  String get todayWearTitle => 'Indossati oggi';

  @override
  String get todayWearEmptyHint =>
      'Aggiungi i tuoi capi e registra qui cosa indossi.';

  @override
  String get todayWearHint =>
      'Tocca quello che indossi, poi registra tutto insieme.';

  @override
  String get addFirstItem => 'Aggiungi il primo capo';

  @override
  String get logging => 'Registrazione…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Registra $n capi per oggi',
      one: 'Registra $n capo per oggi',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Data e nota';

  @override
  String selectItemLabel(String name) {
    return 'Seleziona $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Segnato come indossato · $day';
  }

  @override
  String get undoWearFailed =>
      'Impossibile annullare la registrazione. Riprova.';

  @override
  String get changeWearDateFailed => 'Impossibile cambiare la data. Riprova.';

  @override
  String wearDateChanged(String date) {
    return 'Nuova data: $date';
  }

  @override
  String get changeBasketFailed =>
      'Impossibile aggiornare la cesta del bucato. Riprova.';

  @override
  String get removedFromBasket => 'Capo tolto dalla cesta del bucato';

  @override
  String get addedToBasket => 'Capo aggiunto alla cesta del bucato';

  @override
  String get editNoteFailed => 'Impossibile modificare la nota. Riprova.';

  @override
  String get noteEdited => 'Nota aggiornata';

  @override
  String get deleteWearFailed =>
      'Impossibile eliminare la registrazione. Riprova.';

  @override
  String get wearDeleted => 'Registrazione eliminata';

  @override
  String get archiveFailed => 'Impossibile archiviare il capo. Riprova.';

  @override
  String get itemArchived => 'Capo archiviato. La cronologia resta salvata';

  @override
  String get itemBackInWardrobe => 'Di nuovo nell’armadio';

  @override
  String get deleteItemFailed => 'Impossibile eliminare il capo. Riprova.';

  @override
  String get itemDeleted => 'Capo eliminato dall’armadio';

  @override
  String get itemLoadFailed => 'Impossibile caricare il capo';

  @override
  String get menuEdit => 'Modifica';

  @override
  String get menuUnarchive => 'Rimetti nell’armadio';

  @override
  String get menuArchive => 'Archivia';

  @override
  String get menuDelete => 'Elimina';

  @override
  String get logWear => 'Segna come indossato';

  @override
  String get logWearShort => 'Registra utilizzo';

  @override
  String get removeFromBasketShort => 'Togli dalla cesta';

  @override
  String get wearHistory => 'Cronologia utilizzi';

  @override
  String get archivedStatus => 'Archiviato';

  @override
  String get archivedNotice =>
      'Non compare nell’armadio, nelle statistiche della Home né nella cesta del bucato. La cronologia di utilizzi e lavaggi resta salvata.';

  @override
  String get archiveDialogTitle => 'Archiviare questo capo?';

  @override
  String get archiveDialogBody =>
      'Non comparirà nell’armadio, nelle statistiche della Home né nella cesta del bucato.\nLa foto e la cronologia di utilizzi e lavaggi restano salvate.\nPuoi ripristinarlo dall’archivio quando vuoi.';

  @override
  String get archiveReasonOptional => 'Motivo (facoltativo)';

  @override
  String get archiveConfirm => 'Archivia';

  @override
  String get deleteWearTitle => 'Eliminare questa registrazione?';

  @override
  String get deleteWearBody =>
      'Verranno aggiornati anche il numero di utilizzi e lo stato del capo. L’azione non può essere annullata.';

  @override
  String get delete => 'Elimina';

  @override
  String get deleteItemTitle => 'Eliminare questo capo?';

  @override
  String get deleteItemBody =>
      'Verranno eliminate la foto e tutta la cronologia di utilizzi e lavaggi.\nL’azione non può essere annullata.\nPer conservare la cronologia, usa “Archivia”.';

  @override
  String get editNote => 'Modifica nota';

  @override
  String get editNoteSubtitle =>
      'Cambia solo la nota di questa registrazione. Conteggio e stato restano uguali.';

  @override
  String get editNoteExample => 'es. Evento all’aperto, un po’ caldo';

  @override
  String get noPhotoHint => 'Nessuna foto · Aggiungila da Modifica';

  @override
  String get editDate => 'Modifica data';

  @override
  String get deleteLog => 'Elimina registrazione';

  @override
  String get historyLoadFailed => 'Impossibile caricare la cronologia utilizzi';

  @override
  String get historyEmpty => 'Ancora nessuna registrazione.';

  @override
  String get eventWashed => 'Lavato';

  @override
  String get wearLog => 'Indossato';

  @override
  String get manageLog => 'Gestisci registrazione';

  @override
  String get wearsSinceWash => 'Utilizzi dal lavaggio';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Obiettivo: lavare dopo $n utilizzi',
      one: '• Obiettivo: lavare dopo $n utilizzo',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Utilizzi totali';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Ultimo lavaggio';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi lavati',
      one: '$n capo lavato',
    );
    return '$_temp0';
  }

  @override
  String get washFailed => 'Impossibile segnare i capi come lavati. Riprova.';

  @override
  String get laundryIntro =>
      'I capi che hai aggiunto o che sono da lavare.\nLavali per colore e tipo di lavaggio, poi segnali come lavati.';

  @override
  String get washing => 'Aggiornamento…';

  @override
  String get markSelectedWashed => 'Segna come lavati';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi da lavare',
      one: '$n capo da lavare',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Deseleziona tutto';

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get laundryEmpty => 'Niente da lavare.';

  @override
  String get clearGroup => 'Deseleziona gruppo';

  @override
  String get selectGroup => 'Seleziona gruppo';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Vedi $name, $category · $care, utilizzi: $wears/$cycle';
  }

  @override
  String get backupSubject => 'Backup di Closetimo';

  @override
  String get backupCreating => 'Creazione del file di backup';

  @override
  String get backupFailed => 'Backup non riuscito';

  @override
  String get backupExportFailed => 'Impossibile esportare il file di backup';

  @override
  String get backupCanceled => 'Backup annullato';

  @override
  String get backupExported => 'File di backup esportato';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foto non trovate',
      one: '$n foto non trovata',
    );
    return 'File di backup esportato · $_temp0';
  }

  @override
  String get restoreCanceled => 'Ripristino annullato';

  @override
  String get backupChecking => 'Controllo del file di backup';

  @override
  String get restoreUnavailable => 'Impossibile ripristinare';

  @override
  String get restoring => 'Ripristino in corso';

  @override
  String get restoreFailed => 'Ripristino non riuscito';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items capi',
      one: '$items capo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs registrazioni',
      one: '$logs registrazione',
    );
    return 'Backup ripristinato · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Impossibile leggere il file di backup.\nPotrebbe essere danneggiato o non essere di Closetimo.';

  @override
  String get backupErrorNewer =>
      'Questo backup è stato creato con una versione più recente dell’app.\nAggiorna l’app e riprova.';

  @override
  String get backupErrorVersion => 'Questo formato di backup non è supportato.';

  @override
  String get backupErrorStorage =>
      'Spazio di archiviazione insufficiente.\nLibera un po’ di spazio e riprova.';

  @override
  String get backupErrorIo =>
      'Impossibile elaborare il file.\nRiprova più tardi.';

  @override
  String get backupErrorUnknown =>
      'Qualcosa è andato storto.\nRiprova più tardi.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nI tuoi dati attuali non sono cambiati.';
  }

  @override
  String get restoreDialogTitle => 'Ripristinare dal backup?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Backup: $created\nCapi: $items · Registrazioni: $logs · Foto: $photos\n\nIl tuo armadio attuale (capi: $currentItems · registrazioni: $currentLogs)\nverrà cancellato e sostituito dal backup.\nL’azione non può essere annullata.';
  }

  @override
  String get restore => 'Ripristina';

  @override
  String get browserOpenFailed =>
      'Impossibile aprire il browser. Riprova più tardi.';

  @override
  String get settingsLoadFailed => 'Impossibile caricare le impostazioni';

  @override
  String get settingsIntro => 'Personalizza l’app come vuoi.';

  @override
  String get manageItemsSection => 'Gestione capi';

  @override
  String get manageTags => 'Gestisci tag';

  @override
  String get dataSection => 'Dati';

  @override
  String get dataSectionCaption =>
      'I file di backup vengono salvati solo dove scegli tu (File, iCloud Drive, Google Drive e così via). Contengono le foto dei capi e la cronologia.';

  @override
  String get backupData => 'Esegui backup dei dati';

  @override
  String get restoreFromBackup => 'Ripristina dal backup';

  @override
  String get otherSection => 'Altro';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get appInfo => 'Versione dell’app';

  @override
  String get photoAnalysisSection => 'Analisi delle foto';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Le foto vengono analizzate solo su questo dispositivo e non lo lasciano mai. Google ML Kit può inviare a Google informazioni di diagnostica (come modello del dispositivo e dati sulle prestazioni). I risultati sono solo suggerimenti che puoi cambiare quando vuoi.';

  @override
  String get photoAnalysisCaption =>
      'Le foto vengono analizzate solo su questo dispositivo e non vengono mai inviate altrove. I risultati sono solo suggerimenti che puoi cambiare quando vuoi.';

  @override
  String get suggestPhotoColors => 'Suggerisci i colori dalle foto';

  @override
  String get alwaysOn => 'Sempre attivo';

  @override
  String get autoRemoveBackground => 'Rimuovi lo sfondo dalle foto';

  @override
  String get onDeviceAi => 'Analisi dettagliata con IA sul dispositivo';

  @override
  String get onDeviceAiPreparing =>
      'Analisi dettagliata con IA sul dispositivo (preparazione del modello)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Attiva Apple Intelligence per usarla';

  @override
  String get curatorInitial => 'I';

  @override
  String get curatorName => 'Il mio armadio';

  @override
  String get curatorSinceToday => 'Hai appena iniziato con Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Con Closetimo da $n mesi',
      one: 'Con Closetimo da $n mese',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Impossibile modificare il promemoria. Riprova.';

  @override
  String get notificationsDeniedTitle => 'Le notifiche sono disattivate';

  @override
  String get notificationsDeniedBody =>
      'Consenti le notifiche di Closetimo nelle impostazioni del telefono, poi riattiva questa opzione.';

  @override
  String get close => 'Chiudi';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get openSettingsFailed =>
      'Impossibile aprire le impostazioni del telefono.';

  @override
  String get remindersSection => 'Promemoria';

  @override
  String get remindersCaption =>
      'Programmati solo su questo dispositivo, senza Internet.';

  @override
  String get laundryReminder => 'Promemoria bucato';

  @override
  String get laundryReminderDescription => 'Quando hai capi da lavare';

  @override
  String get weeklyReport => 'Report settimanale dell’armadio';

  @override
  String get weeklyReportDescription =>
      'I tuoi look della settimana, ogni domenica';

  @override
  String get unwornReminder => 'Capi non indossati';

  @override
  String unwornReminderDescription(int days) {
    return 'Il primo sabato del mese, i capi non indossati da oltre $days giorni';
  }

  @override
  String get reminderTime => 'Orario dei promemoria';

  @override
  String get reminderTimeHint =>
      'Tutti i promemoria attivi arrivano a quest’ora.';

  @override
  String get mergeTagsTitle => 'Unire i tag?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '“$from” ($fromCount) verrà unito a “$to” ($toCount). I capi con entrambi i tag ne manterranno uno solo.';
  }

  @override
  String get merge => 'Unisci';

  @override
  String get changeTagFailed => 'Impossibile modificare il tag. Riprova.';

  @override
  String tagMerged(String tag) {
    return 'Unito a “$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Rinominato in “$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Eliminare il tag “$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Il tag verrà rimosso da $n capi.',
      one: 'Il tag verrà rimosso da $n capo.',
    );
    return '$_temp0 I capi e la cronologia utilizzi restano salvati.';
  }

  @override
  String get deleteTagConfirm => 'Elimina';

  @override
  String get deleteTagFailed => 'Impossibile eliminare il tag. Riprova.';

  @override
  String tagDeleted(String tag) {
    return 'Tag “$tag” eliminato';
  }

  @override
  String get tagsLoadFailed => 'Impossibile caricare i tag';

  @override
  String get tagManageIntro =>
      'Rinominando un tag si aggiornano tutti i capi che lo hanno. Se usi un nome già esistente, i due tag vengono uniti. Eliminando un tag, i capi e la cronologia utilizzi restano salvati.';

  @override
  String get tagsEmpty =>
      'Ancora nessun tag.\nAggiungili modificando un capo o selezionando più capi nell’armadio.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi',
      one: '$n capo',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Rinomina “$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Elimina “$tag”';
  }

  @override
  String get renameTagTitle => 'Rinomina tag';

  @override
  String get newName => 'Nuovo nome';

  @override
  String get change => 'Rinomina';

  @override
  String bucketAll(String bucket) {
    return 'Tutto: $bucket';
  }

  @override
  String get readyToWear => 'Pronti da indossare';

  @override
  String seasonItems(String season) {
    return 'Stagione: $season';
  }

  @override
  String get all => 'Tutto';

  @override
  String get noTagToRemove => 'Nessuno di questi capi aveva il tag';

  @override
  String get tagAlreadyAttached => 'Tutti i capi ce l’hanno già';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi',
      one: '$n capo',
    );
    return 'Tag $tag rimosso da $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi',
      one: '$n capo',
    );
    return 'Tag $tag aggiunto a $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Modifica i tag di $n capi',
      one: 'Modifica i tag di $n capo',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tag da aggiungere';

  @override
  String get newTagHint => 'Nuovo tag (es. nero, estate)';

  @override
  String get attach => 'Aggiungi';

  @override
  String get attachExistingTags => 'Aggiungi un tag già usato';

  @override
  String get detachFromSelected => 'Rimuovi dai capi selezionati';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi',
      one: '$n capo',
    );
    return 'Rimuovi il tag $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Rimuovendo un tag, i capi e la cronologia utilizzi restano salvati.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Elaborazione di $n capi…',
      one: 'Elaborazione di $n capo…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selezionati',
      one: '$n selezionato',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtro: $summary';
  }

  @override
  String get resetSelection => 'Azzera';

  @override
  String get exitSelection => 'Esci dalla selezione';

  @override
  String get actionFailed => 'Impossibile completare l’operazione. Riprova.';

  @override
  String get logWearFailedKeepSelection =>
      'Impossibile registrare l’utilizzo. La selezione non è cambiata.';

  @override
  String skippedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: ' ($n esclusi)',
      one: ' ($n escluso)',
    );
    return '$_temp0';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi registrati',
      one: '$n capo registrato',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Impossibile aggiungere alla cesta del bucato. Riprova.';

  @override
  String get allInBasketAlready => 'Sono già tutti nella cesta del bucato';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi aggiunti alla cesta del bucato',
      one: '$n capo aggiunto alla cesta del bucato',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Nessun capo trovato.';

  @override
  String get wardrobeEmpty =>
      'Ancora nessun capo.\nTocca + in alto per aggiungere il primo.';

  @override
  String get myWardrobe => 'Il mio armadio';

  @override
  String get wardrobeIntro =>
      'La tua collezione, ordinata per pulizia e frequenza di utilizzo.';

  @override
  String get wardrobeLoadFailed => 'Impossibile caricare l’armadio';

  @override
  String get addToBasketShort => 'Metti nella cesta';

  @override
  String get detailFilter => 'Filtri';

  @override
  String get detailFilterHint =>
      'Basta un valore per riga, ma tutte le righe usate devono corrispondere.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mostra $n capi',
      one: 'Mostra $n capo',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n risultati',
      one: '$n risultato',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Azzera filtri';

  @override
  String get todayWearLogged => 'Segnato come indossato oggi';

  @override
  String quickActionsLabel(String name) {
    return 'Azioni rapide per $name';
  }

  @override
  String get removeFromBasket => 'Togli dalla cesta del bucato';

  @override
  String get addToBasket => 'Aggiungi alla cesta del bucato';

  @override
  String get findByTag => 'Cerca per tag';

  @override
  String get findByTagHint =>
      'Mostra i capi con almeno uno dei tag scelti. Si combina con i filtri per categoria e occasione.';

  @override
  String get showAll => 'Mostra tutto';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Applica $n tag',
      one: 'Applica $n tag',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtri, $n applicati',
      one: 'Filtri, $n applicato',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Capi con stagione “$season” o senza stagione impostata.';
  }

  @override
  String get readyFilterHint =>
      'Capi non ancora da lavare e non presenti nella cesta del bucato. Si basa sulle tue registrazioni: controlla di persona le condizioni reali.';

  @override
  String get searchHint => 'Cerca nome, colore, marca, tag';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String tagFilterSingle(String tag) {
    return 'Tag: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tag',
      one: '$n tag',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Stato';

  @override
  String get sortRecentShort => 'Indossati di recente';

  @override
  String get sortMostWornShort => 'Più indossati';

  @override
  String get sortStatus => 'Ordina: Stato (prima i puliti)';

  @override
  String get sortRecent => 'Ordina: Indossati di recente';

  @override
  String get sortMostWorn => 'Ordina: Più indossati';

  @override
  String get sortPicker => 'Scegli l’ordinamento';

  @override
  String sortLabel(String sort) {
    return 'Ordina: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Impossibile avviare l’app.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Camicia o blusa';

  @override
  String get subTypeKnit => 'Maglione';

  @override
  String get subTypeSweatshirt => 'Felpa';

  @override
  String get subTypeHoodie => 'Felpa con cappuccio';

  @override
  String get subTypeSleeveless => 'Canotta';

  @override
  String get subTypePolo => 'Polo';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Pantaloni eleganti';

  @override
  String get subTypeCottonPants => 'Chino';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Gonna';

  @override
  String get subTypeJogger => 'Joggers';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Cappotto';

  @override
  String get subTypePadding => 'Piumino';

  @override
  String get subTypeJacket => 'Giacca';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Giubbotto';

  @override
  String get subTypeCardigan => 'Cardigan';

  @override
  String get subTypeVest => 'Gilet';

  @override
  String get subTypeDress => 'Vestito';

  @override
  String get subTypeJumpsuit => 'Tuta intera';

  @override
  String get subTypeSneakers => 'Sneakers';

  @override
  String get subTypeDressShoes => 'Scarpe eleganti';

  @override
  String get subTypeBoots => 'Stivali';

  @override
  String get subTypeSandals => 'Sandali o ciabatte';

  @override
  String get subTypeLoafers => 'Mocassini';

  @override
  String get subTypeBackpack => 'Zaino';

  @override
  String get subTypeShoulderBag => 'Borsa a spalla';

  @override
  String get subTypeToteBag => 'Tote bag';

  @override
  String get subTypeCrossBag => 'Borsa a tracolla';

  @override
  String get subTypeClutch => 'Pochette';

  @override
  String get subTypeHat => 'Cappello';

  @override
  String get subTypeScarf => 'Sciarpa o foulard';

  @override
  String get subTypeBelt => 'Cintura';

  @override
  String get subTypeGloves => 'Guanti';

  @override
  String get subTypeSocks => 'Calzini';

  @override
  String get subTypeJewelry => 'Gioielli';

  @override
  String get subTypeWatch => 'Orologio';

  @override
  String get subTypeEyewear => 'Occhiali';

  @override
  String get subTypeTie => 'Cravatta';

  @override
  String get colorBlack => 'Nero';

  @override
  String get colorWhite => 'Bianco';

  @override
  String get colorGray => 'Grigio';

  @override
  String get colorIvory => 'Avorio';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Cammello';

  @override
  String get colorBrown => 'Marrone';

  @override
  String get colorNavy => 'Blu navy';

  @override
  String get colorBlue => 'Blu';

  @override
  String get colorSkyblue => 'Azzurro';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorKhaki => 'Verde oliva';

  @override
  String get colorRed => 'Rosso';

  @override
  String get colorBurgundy => 'Bordeaux';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorPurple => 'Viola';

  @override
  String get colorYellow => 'Giallo';

  @override
  String get colorOrange => 'Arancione';

  @override
  String get materialCotton => 'Cotone';

  @override
  String get materialWool => 'Lana o maglia';

  @override
  String get materialCashmere => 'Cashmere';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Pelle';

  @override
  String get materialLinen => 'Lino';

  @override
  String get materialSilk => 'Seta';

  @override
  String get materialSynthetic => 'Tecnico o sintetico';

  @override
  String get patternSolid => 'Tinta unita';

  @override
  String get patternStripe => 'Righe';

  @override
  String get patternCheck => 'Quadri';

  @override
  String get patternDot => 'Pois';

  @override
  String get patternGraphic => 'Grafica o logo';

  @override
  String get patternFloral => 'Fiori';

  @override
  String get categoryOuter => 'Capispalla';

  @override
  String get categoryTop => 'Maglie e camicie';

  @override
  String get categoryBottom => 'Pantaloni e gonne';

  @override
  String get categoryOnepiece => 'Abiti';

  @override
  String get categoryShoes => 'Scarpe';

  @override
  String get categoryBag => 'Borse';

  @override
  String get categoryAccessory => 'Accessori';

  @override
  String get categoryActivewear => 'Sportswear';

  @override
  String get categoryEtc => 'Altro';

  @override
  String get categoryUncategorized => 'Senza categoria';

  @override
  String get bucketOthers => 'Tutto il resto';

  @override
  String get seasonSpring => 'Primavera';

  @override
  String get seasonSummer => 'Estate';

  @override
  String get seasonAutumn => 'Autunno';

  @override
  String get seasonWinter => 'Inverno';

  @override
  String get archiveReasonNone => 'Nessun motivo';

  @override
  String get archiveReasonSeasonal => 'Fuori stagione';

  @override
  String get archiveReasonNoLongerOwned => 'Non ce l’ho più';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Quotidiano';

  @override
  String get purposeWork => 'Lavoro';

  @override
  String get purposeOuting => 'Uscite';

  @override
  String get purposeFormal => 'Formale';

  @override
  String get purposeTravel => 'Viaggio';

  @override
  String get purposeHome => 'Casa';

  @override
  String get careDryClean => 'Lavaggio a secco';

  @override
  String get careMachine => 'In lavatrice';

  @override
  String get careHandWash => 'Lavaggio a mano';

  @override
  String get careUnspecified => 'Non specificato';

  @override
  String get washGroupHandCare => 'A mano o a secco';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Bianchi e chiari';

  @override
  String get washGroupDark => 'Scuri e colorati';

  @override
  String get washGroupUnsorted => 'Colore non impostato';

  @override
  String get untitledItem => 'Capo senza nome';

  @override
  String get autoNameGenericItem => 'Capo';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Buongiorno';

  @override
  String get greetingAfternoon => 'Buon pomeriggio';

  @override
  String get greetingEvening => 'Buonasera';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giorni fa',
      one: '$n giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'È ora di fare il bucato';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi aspettano di essere lavati.',
      one: '$n capo aspetta di essere lavato.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Il report settimanale del tuo armadio';

  @override
  String get reminderWeeklyEmptyBody =>
      'Ancora nessuna registrazione questa settimana. Inizia da quello che indossi oggi.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Questa settimana, capi indossati: $items, utilizzi totali: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Alcuni capi sentono la tua mancanza';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n capi non vengono indossati',
      one: '$n capo non viene indossato',
    );
    return '$_temp0 da oltre $days giorni. Perché non dare un’occhiata?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a o $b';
  }

  @override
  String filterColors(String values) {
    return 'Colore: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Stagione: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Occasione: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tag: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Ricerca “$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo usa la fotocamera per fotografare i tuoi capi e aggiungerli all’armadio. Le foto vengono salvate solo su questo dispositivo.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo ha bisogno di accedere alle foto per permetterti di aggiungere immagini dei tuoi capi all’armadio. Le foto che scegli vengono salvate solo su questo dispositivo.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-shirt,tshirt,maglietta,magliette,maglia a maniche corte,maglie a maniche corte;shirt=camicia,camicie,camicetta,camicette,blusa,bluse;knit=maglione,maglioni,maglioncino,maglioncini,pullover,dolcevita,lupetto,maglia di lana,maglie di lana,maglia in lana,maglie in lana,maglia a collo alto;sweatshirt=felpa,felpe;hoodie=hoodie,felpa con cappuccio,felpe con cappuccio;sleeveless=canotta,canotte,canottiera,canottiere,senza maniche,top,smanicata,maglia smanicata,maglia senza maniche;polo=polo;jeans=jeans,pantaloni di jeans;slacks=pantalone,pantaloni,pantaloni eleganti,pantaloni classici;cotton_pants=chino,chinos,pantaloni di cotone,pantaloni chino;shorts=shorts,pantaloncino,pantaloncini,bermuda,pantaloni corti;skirt=gonna,gonne,minigonna,minigonne;jogger=jogger,joggers,pantaloni della tuta,pantaloni tuta,pantalone della tuta;leggings=leggings,leggins;coat=cappotto,cappotti,trench,impermeabile,giaccone,giacconi;padding=piumino,piumini,parka;jacket=giacca,giacche,giacca a vento;blazer=blazer;jumper=giubbotto,giubbotti,giubbino,giubbini,bomber;cardigan=cardigan;vest=gilet,panciotto,smanicato,smanicati;dress=vestito,vestiti,abito,abiti,vestitino;jumpsuit=tuta intera,jumpsuit,salopette;sneakers=sneaker,sneakers,scarpe da ginnastica,scarpe da tennis;dress_shoes=scarpe eleganti,stringate,décolleté,scarpe col tacco,tacchi;boots=stivale,stivali,stivaletto,stivaletti,anfibi;sandals=sandalo,sandali,ciabatta,ciabatte,infradito;loafers=mocassino,mocassini;backpack=zaino,zaini,zainetto;shoulder_bag=borsa a spalla,borse a spalla;tote_bag=tote,tote bag,shopper;cross_bag=tracolla,borsa a tracolla;clutch=pochette,clutch;hat=cappello,cappelli,cappellino,cappellini,berretto,berretti,cuffia;scarf=sciarpa,sciarpe,foulard;belt=cintura,cinture;gloves=guanto,guanti;socks=calzino,calzini,calza,calze;jewelry=gioiello,gioielli,collana,collane,anello,anelli,bracciale,bracciali,braccialetto,orecchino,orecchini;watch=orologio,orologi;eyewear=occhiali,occhiali da sole;tie=cravatta,cravatte,papillon';

  @override
  String get nameKeywordsColors =>
      'black=nero,nera,neri,nere;white=bianco,bianca,bianchi,bianche;gray=grigio,grigia,grigi,grigie,antracite;ivory=avorio,panna,crema,bianco panna,bianco sporco;beige=beige,sabbia;camel=cammello,camel;brown=marrone,marroni,cioccolato;navy=blu navy,navy,blu scuro,blu notte,blu marino;blue=blu,cobalto;skyblue=azzurro,azzurra,azzurri,azzurre,celeste,celesti,blu chiaro;denim=denim,blu jeans;green=verde,verdi;khaki=kaki,cachi,oliva,verde oliva,verde militare,verde kaki,verde cachi;red=rosso,rossa,rossi,rosse;burgundy=bordeaux,bordò,vinaccia,rosso bordeaux;pink=rosa,fucsia;purple=viola,lilla,lavanda;yellow=giallo,gialla,gialli,gialle,senape;orange=arancione,arancioni,arancio';

  @override
  String get nameKeywordsMaterials =>
      'cotton=cotone;wool=lana,merino;cashmere=cashmere,cachemire;denim=denim,jeans;leather=pelle,cuoio,camoscio,scamosciato,scamosciata;linen=lino;silk=seta,raso;synthetic=sintetico,sintetica,nylon,poliestere,pile,gore-tex,acrilico,ecopelle,finta pelle,similpelle';

  @override
  String get nameKeywordsPatterns =>
      'solid=tinta unita;stripe=righe,a righe,rigato,rigata,rigati,rigate;check=quadri,a quadri,quadretti,scozzese,vichy,tartan,pied de poule;dot=pois,a pois;graphic=grafica,stampa,logo,stampato,stampata;floral=fiori,a fiori,floreale,floreali';

  @override
  String get laundryTip1 =>
      'Lava il lino in acqua fredda per proteggerne le fibre naturali.';

  @override
  String get laundryTip2 =>
      'Lava a mano la maglieria in cashmere, poi asciugala in piano all’ombra.';

  @override
  String get laundryTip3 =>
      'Metti al rovescio i capi in denim e lavali a freddo per rallentare lo scolorimento.';

  @override
  String get laundryTip4 =>
      'Per le bluse di seta, la scelta più sicura è il lavaggio a mano con un detersivo delicato.';

  @override
  String get laundryTip5 =>
      'Separa i capi scuri per colore e lavali a parte la prima volta.';

  @override
  String get laundryTip6 =>
      'A fine stagione, porta i cappotti di lana in lavanderia per il lavaggio a secco e riponili in un luogo arieggiato.';

  @override
  String get laundryTip7 =>
      'Asciugare per poco le T-shirt bianche al sole può aiutare a preservarne il candore.';

  @override
  String get laundryTip8 =>
      'Lava a parte i tessuti pesanti, come asciugamani e biancheria da letto, per ridurre l’attrito.';

  @override
  String get laundryTip9 =>
      'Una centrifuga un po’ più breve è più delicata sui capi.';

  @override
  String get laundryTip10 =>
      'Fai arieggiare i capi per 30 minuti prima di riporli, così gli odori non si fissano.';
}
