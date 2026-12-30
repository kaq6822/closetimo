// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get itemDetailTitle => 'Details';

  @override
  String get editItemTitle => 'Teil bearbeiten';

  @override
  String get reminderChannelName => 'Kleiderschrank-Erinnerungen';

  @override
  String get reminderChannelDescription =>
      'Erinnerungen an Wäsche, Wochenbericht und lange nicht getragene Teile';

  @override
  String get errorDataSafeRetry =>
      'Deine gespeicherten Daten sind sicher. Bitte versuch es noch einmal.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get navHome => 'Start';

  @override
  String get navWardrobe => 'Schrank';

  @override
  String get navLaundry => 'Wäsche';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String colorSwatchLabel(String color) {
    return 'Farbe: $color';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get statusClean => 'Sauber';

  @override
  String get statusNeedsWash => 'Zu waschen';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Zurück';

  @override
  String get addItemAction => 'Teil hinzufügen';

  @override
  String get wearDate => 'Getragen am';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Getragen: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Trage die $n ausgewählten Teile für dasselbe Datum ein.',
      one: 'Trage das ausgewählte Teil für dieses Datum ein.',
    );
    return '$_temp0 Die Notiz kannst du leer lassen.';
  }

  @override
  String get wearSheetSingleHint =>
      'Wenn du magst, ergänze eine kurze Notiz – oder lass sie leer.';

  @override
  String get wearNoteExample => 'z. B. Meeting im Büro, etwas zu warm';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile eintragen',
      one: '1 Teil eintragen',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Eintragen';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get pickDate => 'Datum wählen';

  @override
  String get itemNotFound => 'Teil nicht gefunden';

  @override
  String get photoLoadFailed =>
      'Das Foto konnte nicht geladen werden. Bitte prüfe den Fotozugriff.';

  @override
  String get photoAddFailed =>
      'Die Fotos konnten nicht hinzugefügt werden. Bitte versuch es noch einmal.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile hinzugefügt.',
      one: '1 Teil hinzugefügt.',
    );
    return '$_temp0 Jetzt nacheinander einsortieren?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile hinzugefügt.',
      one: '1 Teil hinzugefügt.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed Fotos konnten nicht hinzugefügt werden',
      one: '1 Foto konnte nicht hinzugefügt werden',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Eingaben verwerfen?';

  @override
  String get discardFormBody => 'Was du bisher eingegeben hast, geht verloren.';

  @override
  String get keepEditing => 'Weiter bearbeiten';

  @override
  String get discard => 'Verwerfen';

  @override
  String get editFailed =>
      'Die Änderungen konnten nicht gespeichert werden. Bitte versuch es noch einmal.';

  @override
  String get addFailed =>
      'Das Teil konnte nicht hinzugefügt werden. Bitte versuch es noch einmal.';

  @override
  String get itemUpdated => 'Teil aktualisiert';

  @override
  String get savedAddNext => 'Gespeichert. Weiter mit dem nächsten Teil';

  @override
  String get itemAdded => 'Zum Kleiderschrank hinzugefügt';

  @override
  String get required => 'Pflichtfeld';

  @override
  String get nameOrPhotoHint => 'Ein Name oder ein Foto genügt';

  @override
  String autoNameHint(String name) {
    return 'Leer lassen, um als „$name“ zu speichern';
  }

  @override
  String get editItemSubtitle => 'Teil bearbeiten';

  @override
  String get newItemSubtitle => 'Neues Teil';

  @override
  String get save => 'Speichern';

  @override
  String get addMultiplePhotos => 'Mehrere auf einmal';

  @override
  String get itemNameLabel => 'Name';

  @override
  String get itemNameExample => 'z. B. Beiger Wollmantel';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get optional => 'Optional';

  @override
  String get subTypeLabel => 'Art';

  @override
  String get categoryHint =>
      'Noch unsicher? Du kannst es ohne Kategorie lassen.';

  @override
  String get colorLabel => 'Farbe';

  @override
  String get pickedFromPhoto =>
      'Aus deinem Foto erkannt. Passt nicht? Einfach ändern';

  @override
  String get colorLimitHint => 'Bis zu 3. Die erste ist die Hauptfarbe';

  @override
  String get seasonLabel => 'Jahreszeit';

  @override
  String get purposeLabel => 'Anlass';

  @override
  String get brandLabel => 'Marke';

  @override
  String get brandExample => 'z. B. ZARA';

  @override
  String get materialLabel => 'Material';

  @override
  String get patternLabel => 'Muster';

  @override
  String get tagLabel => 'Tags';

  @override
  String get tagNote => 'Orte, Anlässe, was du willst';

  @override
  String get washCycleLabel => 'Waschrhythmus';

  @override
  String get washCycleOnHint =>
      'Sobald du das Teil so oft getragen hast, wird es als „Zu waschen“ markiert.';

  @override
  String get washCycleOffHint =>
      'Leg es selbst in den Wäschekorb, wenn es gewaschen werden muss.';

  @override
  String get careMethodLabel => 'Pflege';

  @override
  String get careMethodHint =>
      'Richte dich immer nach dem Pflegeetikett. Nicht sicher? Lass es ohne Angabe.';

  @override
  String get purchaseDate => 'Gekauft am';

  @override
  String get saving => 'Wird gespeichert …';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get addItemSubmit => 'Hinzufügen';

  @override
  String get saveAndAddNext => 'Speichern und nächstes Teil';

  @override
  String get moreInfoOptional => 'Weitere Details (optional)';

  @override
  String get moreInfoSummary =>
      'Marke · Material · Muster · Tags · Waschrhythmus · Pflege · Kaufdatum';

  @override
  String get trackByWears => 'Nach Tragehäufigkeit';

  @override
  String get pickPurchaseDate => 'Kaufdatum wählen';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Fotos werden vorbereitet … $done / $total';
  }

  @override
  String get sortingPhotosHint =>
      'Hintergründe werden entfernt und Farben erkannt';

  @override
  String get saveFailed =>
      'Speichern hat nicht geklappt. Bitte versuch es noch einmal.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile einsortiert',
      one: '1 Teil einsortiert',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Einsortieren';

  @override
  String get later => 'Später';

  @override
  String get saveAndFinish => 'Speichern und fertig';

  @override
  String get saveAndNext => 'Speichern und weiter';

  @override
  String get nothingToSort => 'Nichts einzusortieren';

  @override
  String get goBackButton => 'Zurück';

  @override
  String get allSeasons => 'Ganzjährig';

  @override
  String suggestedSeasons(String seasons) {
    return 'Vorschlag: $seasons';
  }

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get chooseFromAlbum => 'Aus Album wählen';

  @override
  String get useOriginalPhoto => 'Originalfoto verwenden';

  @override
  String get useOriginalPhotoHint =>
      'Zeigt das Foto wie aufgenommen, mit Hintergrund';

  @override
  String get removePhoto => 'Foto entfernen';

  @override
  String get changeItemPhoto => 'Foto ändern';

  @override
  String get addItemPhoto => 'Foto hinzufügen';

  @override
  String get addPhotoHint => 'Füge ein Foto hinzu und wir erkennen die Farben';

  @override
  String get analyzingPhoto => 'Foto wird analysiert …';

  @override
  String removeTagLabel(String tag) {
    return 'Tag $tag entfernen';
  }

  @override
  String get tagExample => 'z. B. schwarz, Sommer';

  @override
  String get addTag => 'Tag hinzufügen';

  @override
  String attachTagLabel(String tag) {
    return 'Tag $tag hinzufügen';
  }

  @override
  String get wearCount => 'Getragen';

  @override
  String get decreaseWearCount => 'Tragezähler verringern';

  @override
  String get increaseWearCount => 'Tragezähler erhöhen';

  @override
  String itemUnarchived(String name) {
    return '$name ist zurück im Kleiderschrank';
  }

  @override
  String get unarchiveFailed =>
      'Das Teil konnte nicht in den Kleiderschrank zurückgelegt werden. Bitte versuch es noch einmal.';

  @override
  String get archiveTitle => 'Archiv';

  @override
  String get archiveLoadFailed => 'Das Archiv konnte nicht geladen werden';

  @override
  String get archiveIntro =>
      'Archivierte Teile erscheinen nicht im Kleiderschrank, in der Statistik auf der Startseite oder im Wäschekorb.\nIhr Trage- und Waschverlauf bleibt erhalten.';

  @override
  String get archiveEmpty => 'Keine archivierten Teile';

  @override
  String archivedOn(String date) {
    return 'Archiviert: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Insgesamt $n× getragen',
      one: 'Insgesamt 1× getragen',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return '$name ansehen, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return '$name zurück in den Kleiderschrank legen';
  }

  @override
  String get unarchiveShort => 'Zurückholen';

  @override
  String get homeLoadFailed =>
      'Dein Kleiderschrank konnte nicht geladen werden';

  @override
  String homeGreeting(String greeting) {
    return '$greeting, Stilprofi';
  }

  @override
  String get todaysWardrobe => 'Dein Kleiderschrank heute';

  @override
  String get laundryLoadFailed => 'Der Wäschekorb konnte nicht geladen werden';

  @override
  String get laundryBasket => 'Wäschekorb';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile warten',
      one: '1 Teil wartet',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n weitere';
  }

  @override
  String get openLaundry => 'Zur Wäsche ›';

  @override
  String expertTip(String tip) {
    return 'Profi-Tipp: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Dein Wäschekorb ist leer. Halte Teile im Kleiderschrank gedrückt oder tippe bei einem Teil auf „Wäschekorb“, um sie hier zu sammeln.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch $n Teile einsortieren',
      one: 'Noch 1 Teil einsortieren',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint =>
      'Kategorie, Farbe und Jahreszeit einfach antippen';

  @override
  String get statTotal => 'Gesamt';

  @override
  String get statClean => 'Sauber';

  @override
  String get statNeedsCare => 'Zu waschen';

  @override
  String get logWearFailed =>
      'Der Trageeintrag konnte nicht gespeichert werden. Bitte versuch es noch einmal.';

  @override
  String get noLoggableItems => 'Keine Teile zum Eintragen';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile eingetragen',
      one: '1 Teil eingetragen',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Rückgängig';

  @override
  String get wearLogUndone => 'Trageeintrag rückgängig gemacht';

  @override
  String get itemsLoadFailed => 'Deine Teile konnten nicht geladen werden';

  @override
  String get todayWearTitle => 'Heute getragen';

  @override
  String get todayWearEmptyHint =>
      'Füge deine Kleidung hinzu und trag direkt hier ein, was du anhast.';

  @override
  String get todayWearHint =>
      'Tippe an, was du trägst, und trag alles auf einmal ein.';

  @override
  String get addFirstItem => 'Erstes Teil hinzufügen';

  @override
  String get logging => 'Wird eingetragen …';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile für heute eintragen',
      one: '1 Teil für heute eintragen',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Datum & Notiz';

  @override
  String selectItemLabel(String name) {
    return '$name auswählen';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Trageeintrag gespeichert · $day';
  }

  @override
  String get undoWearFailed =>
      'Der Trageeintrag konnte nicht rückgängig gemacht werden. Bitte versuch es noch einmal.';

  @override
  String get changeWearDateFailed =>
      'Das Datum konnte nicht geändert werden. Bitte versuch es noch einmal.';

  @override
  String wearDateChanged(String date) {
    return 'Datum geändert: $date';
  }

  @override
  String get changeBasketFailed =>
      'Der Wäschekorb konnte nicht aktualisiert werden. Bitte versuch es noch einmal.';

  @override
  String get removedFromBasket => 'Aus dem Wäschekorb genommen';

  @override
  String get addedToBasket => 'In den Wäschekorb gelegt';

  @override
  String get editNoteFailed =>
      'Die Notiz konnte nicht bearbeitet werden. Bitte versuch es noch einmal.';

  @override
  String get noteEdited => 'Notiz aktualisiert';

  @override
  String get deleteWearFailed =>
      'Der Trageeintrag konnte nicht gelöscht werden. Bitte versuch es noch einmal.';

  @override
  String get wearDeleted => 'Trageeintrag gelöscht';

  @override
  String get archiveFailed =>
      'Das Teil konnte nicht archiviert werden. Bitte versuch es noch einmal.';

  @override
  String get itemArchived =>
      'Ins Archiv verschoben. Der Verlauf bleibt erhalten';

  @override
  String get itemBackInWardrobe => 'Zurück im Kleiderschrank';

  @override
  String get deleteItemFailed =>
      'Das Teil konnte nicht gelöscht werden. Bitte versuch es noch einmal.';

  @override
  String get itemDeleted => 'Teil aus dem Kleiderschrank gelöscht';

  @override
  String get itemLoadFailed => 'Das Teil konnte nicht geladen werden';

  @override
  String get menuEdit => 'Bearbeiten';

  @override
  String get menuUnarchive => 'Zurück in den Kleiderschrank';

  @override
  String get menuArchive => 'Archivieren';

  @override
  String get menuDelete => 'Löschen';

  @override
  String get logWear => 'Als getragen markieren';

  @override
  String get logWearShort => 'Getragen';

  @override
  String get removeFromBasketShort => 'Aus Korb nehmen';

  @override
  String get wearHistory => 'Trageverlauf';

  @override
  String get archivedStatus => 'Archiviert';

  @override
  String get archivedNotice =>
      'Erscheint nicht im Kleiderschrank, in der Statistik auf der Startseite oder im Wäschekorb. Der Trage- und Waschverlauf bleibt erhalten.';

  @override
  String get archiveDialogTitle => 'Dieses Teil archivieren?';

  @override
  String get archiveDialogBody =>
      'Es erscheint dann nicht mehr im Kleiderschrank, in der Statistik auf der Startseite oder im Wäschekorb.\nFoto sowie Trage- und Waschverlauf bleiben erhalten.\nDu kannst es jederzeit aus dem Archiv zurückholen.';

  @override
  String get archiveReasonOptional => 'Grund (optional)';

  @override
  String get archiveConfirm => 'Archivieren';

  @override
  String get deleteWearTitle => 'Diesen Trageeintrag löschen?';

  @override
  String get deleteWearBody =>
      'Tragezähler und Status des Teils werden ebenfalls angepasst. Das lässt sich nicht rückgängig machen.';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteItemTitle => 'Dieses Teil löschen?';

  @override
  String get deleteItemBody =>
      'Das Foto und der gesamte Trage- und Waschverlauf werden gelöscht.\nDas lässt sich nicht rückgängig machen.\nWenn du den Verlauf behalten möchtest, wähle stattdessen „Archivieren“.';

  @override
  String get editNote => 'Notiz bearbeiten';

  @override
  String get editNoteSubtitle =>
      'Nur die Notiz dieses Eintrags ändert sich. Zähler und Status bleiben gleich.';

  @override
  String get editNoteExample => 'z. B. Event im Freien, etwas zu warm';

  @override
  String get noPhotoHint => 'Kein Foto · Über „Bearbeiten“ hinzufügen';

  @override
  String get editDate => 'Datum ändern';

  @override
  String get deleteLog => 'Eintrag löschen';

  @override
  String get historyLoadFailed =>
      'Der Trageverlauf konnte nicht geladen werden';

  @override
  String get historyEmpty => 'Noch nichts eingetragen.';

  @override
  String get eventWashed => 'Gewaschen';

  @override
  String get wearLog => 'Getragen';

  @override
  String get manageLog => 'Eintrag verwalten';

  @override
  String get wearsSinceWash => 'Seit der letzten Wäsche getragen';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Ziel: nach $n× Tragen waschen',
      one: '• Ziel: nach 1× Tragen waschen',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Insgesamt getragen';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Zuletzt gewaschen';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile gewaschen',
      one: '1 Teil gewaschen',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Die Teile konnten nicht als gewaschen markiert werden. Bitte versuch es noch einmal.';

  @override
  String get laundryIntro =>
      'Teile, die du hineingelegt hast oder die gewaschen werden müssen.\nWasche sie nach Farbe und Pflege getrennt und markiere sie danach als erledigt.';

  @override
  String get washing => 'Wird als gewaschen markiert …';

  @override
  String get markSelectedWashed => 'Auswahl als gewaschen markieren';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile zu waschen',
      one: '1 Teil zu waschen',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Auswahl aufheben';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get laundryEmpty => 'Nichts zu waschen.';

  @override
  String get clearGroup => 'Gruppe abwählen';

  @override
  String get selectGroup => 'Gruppe auswählen';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return '$name ansehen, $category · $care, getragen $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo-Backup';

  @override
  String get backupCreating => 'Backup-Datei wird erstellt';

  @override
  String get backupFailed => 'Backup fehlgeschlagen';

  @override
  String get backupExportFailed =>
      'Die Backup-Datei konnte nicht exportiert werden';

  @override
  String get backupCanceled => 'Backup abgebrochen';

  @override
  String get backupExported => 'Backup-Datei exportiert';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Fotos wurden nicht gefunden',
      one: '1 Foto wurde nicht gefunden',
    );
    return 'Backup-Datei exportiert · $_temp0';
  }

  @override
  String get restoreCanceled => 'Wiederherstellung abgebrochen';

  @override
  String get backupChecking => 'Backup-Datei wird geprüft';

  @override
  String get restoreUnavailable => 'Wiederherstellung nicht möglich';

  @override
  String get restoring => 'Wird wiederhergestellt';

  @override
  String get restoreFailed => 'Wiederherstellung fehlgeschlagen';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items Teile',
      one: '1 Teil',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs Einträge',
      one: '1 Eintrag',
    );
    return 'Backup wiederhergestellt · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Die Backup-Datei kann nicht gelesen werden.\nSie ist beschädigt oder kein Closetimo-Backup.';

  @override
  String get backupErrorNewer =>
      'Dieses Backup wurde mit einer neueren Version der App erstellt.\nAktualisiere die App und versuch es noch einmal.';

  @override
  String get backupErrorVersion =>
      'Dieses Backup-Format wird nicht unterstützt.';

  @override
  String get backupErrorStorage =>
      'Nicht genug Speicherplatz.\nGib etwas Platz frei und versuch es noch einmal.';

  @override
  String get backupErrorIo =>
      'Die Datei konnte nicht verarbeitet werden.\nBitte versuch es später noch einmal.';

  @override
  String get backupErrorUnknown =>
      'Etwas ist schiefgelaufen.\nBitte versuch es später noch einmal.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nDeine vorhandenen Daten sind unverändert.';
  }

  @override
  String get restoreDialogTitle => 'Aus Backup wiederherstellen?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Backup: $created\nTeile: $items · Einträge: $logs · Fotos: $photos\n\nDein aktueller Kleiderschrank (Teile: $currentItems · Einträge: $currentLogs)\nwird vollständig gelöscht und durch das Backup ersetzt.\nDas lässt sich nicht rückgängig machen.';
  }

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get browserOpenFailed =>
      'Der Browser konnte nicht geöffnet werden. Bitte versuch es später noch einmal.';

  @override
  String get settingsLoadFailed =>
      'Die Einstellungen konnten nicht geladen werden';

  @override
  String get settingsIntro => 'Richte die App so ein, wie du sie magst.';

  @override
  String get manageItemsSection => 'Teile verwalten';

  @override
  String get manageTags => 'Tags verwalten';

  @override
  String get dataSection => 'Daten';

  @override
  String get dataSectionCaption =>
      'Backup-Dateien werden nur dort gespeichert, wo du es möchtest (Dateien, iCloud Drive, Google Drive usw.). Sie enthalten die Fotos deiner Teile und deinen Verlauf.';

  @override
  String get backupData => 'Daten sichern';

  @override
  String get restoreFromBackup => 'Aus Backup wiederherstellen';

  @override
  String get otherSection => 'Sonstiges';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get appInfo => 'App-Version';

  @override
  String get photoAnalysisSection => 'Fotoanalyse';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Fotos werden nur auf diesem Gerät analysiert und verlassen es nie. Google ML Kit kann Diagnosedaten (z. B. Gerätemodell und Leistungswerte) an Google senden. Die Ergebnisse sind nur Vorschläge, die du jederzeit ändern kannst.';

  @override
  String get photoAnalysisCaption =>
      'Fotos werden nur auf diesem Gerät analysiert und nirgendwohin gesendet. Die Ergebnisse sind nur Vorschläge, die du jederzeit ändern kannst.';

  @override
  String get suggestPhotoColors => 'Farben aus Fotos vorschlagen';

  @override
  String get alwaysOn => 'Immer an';

  @override
  String get autoRemoveBackground => 'Fotohintergrund entfernen';

  @override
  String get onDeviceAi => 'Detaillierte KI-Analyse auf dem Gerät';

  @override
  String get onDeviceAiPreparing =>
      'Detaillierte KI-Analyse auf dem Gerät (Modell wird vorbereitet)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Schalte dafür Apple Intelligence ein';

  @override
  String get curatorInitial => 'S';

  @override
  String get curatorName => 'Stilprofi';

  @override
  String get curatorSinceToday => 'Gerade erst dabei';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Seit $n Monaten dabei',
      one: 'Seit 1 Monat dabei',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Die Erinnerung konnte nicht geändert werden. Bitte versuch es noch einmal.';

  @override
  String get notificationsDeniedTitle => 'Mitteilungen sind aus';

  @override
  String get notificationsDeniedBody =>
      'Erlaube Mitteilungen für Closetimo in den Einstellungen deines Handys und schalte die Erinnerung dann wieder ein.';

  @override
  String get close => 'Schließen';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get openSettingsFailed =>
      'Die Handy-Einstellungen konnten nicht geöffnet werden.';

  @override
  String get remindersSection => 'Erinnerungen';

  @override
  String get remindersCaption =>
      'Werden nur auf diesem Gerät geplant, ganz ohne Internet.';

  @override
  String get laundryReminder => 'Wäsche-Erinnerung';

  @override
  String get laundryReminderDescription => 'Wenn Teile gewaschen werden müssen';

  @override
  String get weeklyReport => 'Wochenbericht';

  @override
  String get weeklyReportDescription =>
      'Jeden Sonntag: was du in der Woche getragen hast';

  @override
  String get unwornReminder => 'Lange nicht getragen';

  @override
  String unwornReminderDescription(int days) {
    return 'Am ersten Samstag im Monat: Teile, die du seit über $days Tagen nicht getragen hast';
  }

  @override
  String get reminderTime => 'Uhrzeit';

  @override
  String get reminderTimeHint =>
      'Alle aktiven Erinnerungen kommen zu dieser Uhrzeit.';

  @override
  String get mergeTagsTitle => 'Tags zusammenführen?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '„$from“ ($fromCount) wird mit „$to“ ($toCount) zusammengeführt. Teile mit beiden Tags behalten nur eines.';
  }

  @override
  String get merge => 'Zusammenführen';

  @override
  String get changeTagFailed =>
      'Das Tag konnte nicht geändert werden. Bitte versuch es noch einmal.';

  @override
  String tagMerged(String tag) {
    return 'Mit „$tag“ zusammengeführt';
  }

  @override
  String tagRenamed(String tag) {
    return 'In „$tag“ umbenannt';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Tag „$tag“ löschen?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Das Tag wird von $n Teilen entfernt.',
      one: 'Das Tag wird von 1 Teil entfernt.',
    );
    return '$_temp0 Die Kleidung und ihr Trageverlauf bleiben erhalten.';
  }

  @override
  String get deleteTagConfirm => 'Löschen';

  @override
  String get deleteTagFailed =>
      'Das Tag konnte nicht gelöscht werden. Bitte versuch es noch einmal.';

  @override
  String tagDeleted(String tag) {
    return 'Tag „$tag“ gelöscht';
  }

  @override
  String get tagsLoadFailed => 'Die Tags konnten nicht geladen werden';

  @override
  String get tagManageIntro =>
      'Wenn du ein Tag umbenennst, ändert es sich bei allen Teilen. Bei einem schon vorhandenen Namen werden beide Tags zusammengeführt. Löschst du ein Tag, bleiben Kleidung und Trageverlauf erhalten.';

  @override
  String get tagsEmpty =>
      'Noch keine Tags.\nFüge sie beim Bearbeiten eines Teils hinzu oder wähle im Kleiderschrank mehrere Teile aus.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile',
      one: '1 Teil',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return '„$tag“ umbenennen';
  }

  @override
  String deleteTagLabel(String tag) {
    return '„$tag“ löschen';
  }

  @override
  String get renameTagTitle => 'Tag umbenennen';

  @override
  String get newName => 'Neuer Name';

  @override
  String get change => 'Umbenennen';

  @override
  String bucketAll(String bucket) {
    return '$bucket';
  }

  @override
  String get readyToWear => 'Tragebereit';

  @override
  String seasonItems(String season) {
    return 'Für den $season';
  }

  @override
  String get all => 'Alle';

  @override
  String get noTagToRemove => 'Keines dieser Teile hatte das Tag';

  @override
  String get tagAlreadyAttached => 'Alle Teile haben dieses Tag schon';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teilen',
      one: '1 Teil',
    );
    return 'Tag „$tag“ von $_temp0 entfernt';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teilen',
      one: '1 Teil',
    );
    return 'Tag „$tag“ zu $_temp0 hinzugefügt';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tags für $n Teile bearbeiten',
      one: 'Tags für 1 Teil bearbeiten',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tags zum Hinzufügen';

  @override
  String get newTagHint => 'Neues Tag (z. B. schwarz, Sommer)';

  @override
  String get attach => 'Hinzufügen';

  @override
  String get attachExistingTags => 'Schon verwendetes Tag hinzufügen';

  @override
  String get detachFromSelected => 'Von ausgewählten Teilen entfernen';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile',
      one: '1 Teil',
    );
    return 'Tag $tag entfernen, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Wenn du ein Tag entfernst, bleiben Kleidung und Trageverlauf erhalten.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile werden bearbeitet …',
      one: '1 Teil wird bearbeitet …',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return '$n ausgewählt';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filter: $summary';
  }

  @override
  String get resetSelection => 'Abwählen';

  @override
  String get exitSelection => 'Auswahl beenden';

  @override
  String get actionFailed =>
      'Das hat nicht geklappt. Bitte versuch es noch einmal.';

  @override
  String get logWearFailedKeepSelection =>
      'Der Trageeintrag konnte nicht gespeichert werden. Deine Auswahl ist unverändert.';

  @override
  String skippedItems(int n) {
    return ' ($n übersprungen)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile eingetragen',
      one: '1 Teil eingetragen',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Konnte nicht in den Wäschekorb gelegt werden. Bitte versuch es noch einmal.';

  @override
  String get allInBasketAlready => 'Alle liegen schon im Wäschekorb';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile in den Wäschekorb gelegt',
      one: '1 Teil in den Wäschekorb gelegt',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Keine passenden Teile.';

  @override
  String get wardrobeEmpty =>
      'Noch keine Teile.\nTippe oben auf +, um dein erstes hinzuzufügen.';

  @override
  String get myWardrobe => 'Mein Kleiderschrank';

  @override
  String get wardrobeIntro =>
      'Deine Sammlung, sortiert nach Sauberkeit und danach, wie oft du sie trägst.';

  @override
  String get wardrobeLoadFailed =>
      'Dein Kleiderschrank konnte nicht geladen werden';

  @override
  String get addToBasketShort => 'In den Korb';

  @override
  String get detailFilter => 'Filter';

  @override
  String get detailFilterHint =>
      'Pro Zeile genügt ein Treffer, aber jede genutzte Zeile muss passen.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile anzeigen',
      one: '1 Teil anzeigen',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Filter zurücksetzen';

  @override
  String get todayWearLogged => 'Für heute eingetragen';

  @override
  String quickActionsLabel(String name) {
    return 'Schnellaktionen für $name';
  }

  @override
  String get removeFromBasket => 'Aus dem Wäschekorb nehmen';

  @override
  String get addToBasket => 'In den Wäschekorb legen';

  @override
  String get findByTag => 'Nach Tag suchen';

  @override
  String get findByTagHint =>
      'Zeigt Teile mit mindestens einem der gewählten Tags. Lässt sich mit den Filtern für Kategorie und Anlass kombinieren.';

  @override
  String get showAll => 'Alle anzeigen';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tags anwenden',
      one: '1 Tag anwenden',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filter, $n aktiv',
      one: 'Filter, 1 aktiv',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Teile für den $season oder ohne Angabe der Jahreszeit.';
  }

  @override
  String get readyFilterHint =>
      'Teile, bei denen noch keine Wäsche fällig ist und die nicht im Wäschekorb liegen. Grundlage sind deine Einträge – prüfe den tatsächlichen Zustand bitte selbst.';

  @override
  String get searchHint => 'Name, Farbe, Marke, Tag suchen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String tagFilterSingle(String tag) {
    return 'Tag: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tags',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Status';

  @override
  String get sortRecentShort => 'Zuletzt getragen';

  @override
  String get sortMostWornShort => 'Meistgetragen';

  @override
  String get sortStatus => 'Sortierung: Status (Sauberes zuerst)';

  @override
  String get sortRecent => 'Sortierung: Zuletzt getragen';

  @override
  String get sortMostWorn => 'Sortierung: Meistgetragen';

  @override
  String get sortPicker => 'Sortierung wählen';

  @override
  String sortLabel(String sort) {
    return 'Sortierung: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Die App konnte nicht gestartet werden.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-Shirt';

  @override
  String get subTypeShirt => 'Hemd/Bluse';

  @override
  String get subTypeKnit => 'Strickpullover';

  @override
  String get subTypeSweatshirt => 'Sweatshirt';

  @override
  String get subTypeHoodie => 'Hoodie';

  @override
  String get subTypeSleeveless => 'Ärmelloses Top';

  @override
  String get subTypePolo => 'Poloshirt';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Anzughose';

  @override
  String get subTypeCottonPants => 'Chino';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Rock';

  @override
  String get subTypeJogger => 'Jogginghose';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Mantel';

  @override
  String get subTypePadding => 'Steppjacke';

  @override
  String get subTypeJacket => 'Jacke';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Blouson';

  @override
  String get subTypeCardigan => 'Strickjacke';

  @override
  String get subTypeVest => 'Weste';

  @override
  String get subTypeDress => 'Kleid';

  @override
  String get subTypeJumpsuit => 'Jumpsuit';

  @override
  String get subTypeSneakers => 'Sneaker';

  @override
  String get subTypeDressShoes => 'Elegante Schuhe';

  @override
  String get subTypeBoots => 'Stiefel';

  @override
  String get subTypeSandals => 'Sandalen/Slides';

  @override
  String get subTypeLoafers => 'Loafer';

  @override
  String get subTypeBackpack => 'Rucksack';

  @override
  String get subTypeShoulderBag => 'Schultertasche';

  @override
  String get subTypeToteBag => 'Shopper';

  @override
  String get subTypeCrossBag => 'Umhängetasche';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Mütze/Hut';

  @override
  String get subTypeScarf => 'Schal/Tuch';

  @override
  String get subTypeBelt => 'Gürtel';

  @override
  String get subTypeGloves => 'Handschuhe';

  @override
  String get subTypeSocks => 'Socken';

  @override
  String get subTypeJewelry => 'Schmuck';

  @override
  String get subTypeWatch => 'Uhr';

  @override
  String get subTypeEyewear => 'Brille/Sonnenbrille';

  @override
  String get subTypeTie => 'Krawatte';

  @override
  String get colorBlack => 'Schwarz';

  @override
  String get colorWhite => 'Weiß';

  @override
  String get colorGray => 'Grau';

  @override
  String get colorIvory => 'Elfenbein';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Braun';

  @override
  String get colorNavy => 'Marineblau';

  @override
  String get colorBlue => 'Blau';

  @override
  String get colorSkyblue => 'Hellblau';

  @override
  String get colorDenim => 'Jeansblau';

  @override
  String get colorGreen => 'Grün';

  @override
  String get colorKhaki => 'Khaki';

  @override
  String get colorRed => 'Rot';

  @override
  String get colorBurgundy => 'Bordeaux';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorPurple => 'Lila';

  @override
  String get colorYellow => 'Gelb';

  @override
  String get colorOrange => 'Orange';

  @override
  String get materialCotton => 'Baumwolle';

  @override
  String get materialWool => 'Wolle/Strick';

  @override
  String get materialCashmere => 'Kaschmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Leder';

  @override
  String get materialLinen => 'Leinen';

  @override
  String get materialSilk => 'Seide';

  @override
  String get materialSynthetic => 'Funktionsstoff/Synthetik';

  @override
  String get patternSolid => 'Einfarbig';

  @override
  String get patternStripe => 'Gestreift';

  @override
  String get patternCheck => 'Kariert';

  @override
  String get patternDot => 'Gepunktet';

  @override
  String get patternGraphic => 'Print/Logo';

  @override
  String get patternFloral => 'Geblümt';

  @override
  String get categoryOuter => 'Jacken & Mäntel';

  @override
  String get categoryTop => 'Oberteile';

  @override
  String get categoryBottom => 'Hosen & Röcke';

  @override
  String get categoryOnepiece => 'Kleider';

  @override
  String get categoryShoes => 'Schuhe';

  @override
  String get categoryBag => 'Taschen';

  @override
  String get categoryAccessory => 'Accessoires';

  @override
  String get categoryActivewear => 'Sportkleidung';

  @override
  String get categoryEtc => 'Sonstiges';

  @override
  String get categoryUncategorized => 'Ohne Kategorie';

  @override
  String get bucketOthers => 'Alles andere';

  @override
  String get seasonSpring => 'Frühling';

  @override
  String get seasonSummer => 'Sommer';

  @override
  String get seasonAutumn => 'Herbst';

  @override
  String get seasonWinter => 'Winter';

  @override
  String get archiveReasonNone => 'Kein Grund';

  @override
  String get archiveReasonSeasonal => 'Außerhalb der Saison';

  @override
  String get archiveReasonNoLongerOwned => 'Habe ich nicht mehr';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Alltag';

  @override
  String get purposeWork => 'Arbeit';

  @override
  String get purposeOuting => 'Ausgehen';

  @override
  String get purposeFormal => 'Festlich';

  @override
  String get purposeTravel => 'Reise';

  @override
  String get purposeHome => 'Zuhause';

  @override
  String get careDryClean => 'Reinigung';

  @override
  String get careMachine => 'Maschinenwäsche';

  @override
  String get careHandWash => 'Handwäsche';

  @override
  String get careUnspecified => 'Ohne Angabe';

  @override
  String get washGroupHandCare => 'Handwäsche/Reinigung';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Weißes und Helles';

  @override
  String get washGroupDark => 'Dunkles und Buntes';

  @override
  String get washGroupUnsorted => 'Ohne Farbangabe';

  @override
  String get untitledItem => 'Teil ohne Namen';

  @override
  String get autoNameGenericItem => 'Teil';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind in $color';
  }

  @override
  String get greetingMorning => 'Guten Morgen';

  @override
  String get greetingAfternoon => 'Guten Tag';

  @override
  String get greetingEvening => 'Guten Abend';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'vor $n Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Zeit zum Waschen';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile warten auf die Wäsche.',
      one: '1 Teil wartet auf die Wäsche.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Dein Kleiderschrank-Wochenbericht';

  @override
  String get reminderWeeklyEmptyBody =>
      'Diese Woche ist noch nichts eingetragen. Fang doch mit dem an, was du heute trägst.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items Teile',
      one: '1 Teil',
    );
    return 'Diese Woche hast du $_temp0 getragen, insgesamt $wears×.';
  }

  @override
  String get reminderUnwornTitle => 'Zeit für ein Comeback?';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile hast du',
      one: '1 Teil hast du',
    );
    return '$_temp0 seit über $days Tagen nicht getragen. Schau doch mal wieder rein!';
  }

  @override
  String filterOr(String a, String b) {
    return '$a oder $b';
  }

  @override
  String filterColors(String values) {
    return 'Farbe: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Jahreszeit: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Anlass: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tags: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Suche „$query“';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo nutzt die Kamera, damit du deine Kleidung fotografieren und zum Kleiderschrank hinzufügen kannst. Die Fotos werden nur auf diesem Gerät gespeichert.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo benötigt Zugriff auf deine Fotos, damit du Bilder deiner Kleidung zum Kleiderschrank hinzufügen kannst. Die ausgewählten Fotos werden nur auf diesem Gerät gespeichert.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=*t-shirt,*t-shirts,*tshirt,*tshirts,*longsleeve,*shirt,*shirts;shirt=*hemd,*hemden,*bluse,*blusen,overshirt,overshirts;knit=*pullover,*pulli,*pullis,*strickpulli,strick,rollkragen;sweatshirt=*sweatshirt,*sweatshirts,sweater;hoodie=*hoodie,*hoodies,kapuzenpullover,kapuzenpulli;sleeveless=tanktop,tanktops,tank top,trägertop,*unterhemd,ärmellos,ärmelloses,trägershirt,trägershirts,top,tops;polo=polo,polos,*poloshirt,*poloshirts,*polohemd;jeans=*jeans,jeanshose,jeanshosen;slacks=anzughose,anzughosen,stoffhose,stoffhosen,bundfaltenhose;cotton_pants=*chino,*chinos,chinohose,chinohosen,baumwollhose;shorts=*shorts,kurze hose,kurze hosen,*bermuda,*bermudas;skirt=*rock,*röcke,*minirock;jogger=jogginghose,jogginghosen,jogger,trainingshose,trainingshosen,sweatpants,sporthose;leggings=*leggings,*leggins,*legging;coat=*mantel,*mäntel,trenchcoat;padding=daunenjacke,daunenjacken,steppjacke,steppjacken,pufferjacke,winterjacke,winterjacken,daunenmantel,steppmantel,parka,parkas;jacket=*jacke,*jacken,windbreaker,anorak;blazer=*blazer,sakko,sakkos,*jackett,*jacketts;jumper=blouson,blousons,bomberjacke,bomberjacken,collegejacke,fliegerjacke,sweatjacke,sweatjacken,kapuzenjacke,kapuzenjacken;cardigan=*cardigan,*cardigans,strickjacke,strickjacken;vest=*weste,*westen;dress=*kleid,*kleider;jumpsuit=*jumpsuit,*jumpsuits,*overall,*overalls,latzhose,einteiler;sneakers=*sneaker,*sneakers,turnschuh,turnschuhe,laufschuhe,sportschuhe;dress_shoes=pumps,*high heels,oxfords,anzugschuhe,businessschuhe,abendschuhe,elegante schuhe,schnürschuhe,ballerina,ballerinas;boots=*stiefel,*stiefeletten,*stiefelette,*boots;sandals=*sandale,*sandalen,*sandaletten,*pantoletten,badelatschen,schlappen,flip-flops,zehentrenner,birkenstocks,hausschuh,hausschuhe;loafers=*loafer,*loafers,*slipper,*mokassins;backpack=*rucksack,*rucksäcke,backpack;shoulder_bag=schultertasche,schultertaschen,handtasche,handtaschen;tote_bag=shopper,tote bag,tote,stoffbeutel,tragetasche,einkaufstasche;cross_bag=umhängetasche,umhängetaschen,crossbody,kuriertasche;clutch=*clutch,*clutches,unterarmtasche;hat=*hut,*hüte,*mütze,*mützen,cap,caps,beanie,kappe,basecap,*kappe,*kappen;scarf=*schal,*schals,*halstuch,*tuch,*tücher;belt=*gürtel;gloves=*handschuh,*handschuhe,fäustlinge;socks=*socke,*socken,*strumpf,*strümpfe,*strumpfhose;jewelry=*schmuck,*kette,*ketten,*ring,*ringe,*ohrringe,*armband,*armreif,*brosche,*armbänder,*ohrring,ohrstecker;watch=*uhr,*uhren;eyewear=*brille,*brillen;tie=*krawatte,*krawatten,schlips,fliege';

  @override
  String get nameKeywordsColors =>
      'black=schwarz,schwarze,schwarzer,schwarzes,schwarzen;white=weiß,weiße,weißer,weißes,weißen,weiss,weisse,weisser,weisses,weissen;gray=grau,graue,grauer,graues,grauen,hellgrau,hellgraue,hellgrauer,hellgraues,hellgrauen,dunkelgrau,dunkelgraue,dunkelgrauer,dunkelgraues,dunkelgrauen,anthrazit,graphit;ivory=elfenbein,elfenbeinfarben,creme,cremefarben,cremeweiß,ecru,ivory,offwhite,off-white,cremefarbene,cremefarbener,cremefarbenes,cremefarbenen;beige=beige,beiger,beiges,beigen,sandfarben,sand,nude;camel=camel,kamel,cognac,karamell;brown=braun,braune,brauner,braunes,braunen,dunkelbraun,dunkelbraune,dunkelbrauner,dunkelbraunes,dunkelbraunen,hellbraun,hellbraune,hellbrauner,hellbraunes,hellbraunen,schokobraun;navy=navy,marine,marineblau,marineblaue,marineblauer,marineblaues,marineblauen,dunkelblau,dunkelblaue,dunkelblauer,dunkelblaues,dunkelblauen,nachtblau,navyblau;blue=blau,blaue,blauer,blaues,blauen,kobalt,kobaltblau,royalblau,königsblau;skyblue=hellblau,hellblaue,hellblauer,hellblaues,hellblauen,himmelblau,babyblau,eisblau;denim=jeansblau,denimblau;green=grün,grüne,grüner,grünes,grünen,dunkelgrün,dunkelgrüne,dunkelgrüner,dunkelgrünes,dunkelgrünen,hellgrün,hellgrüne,hellgrüner,hellgrünes,hellgrünen,mint,mintgrün,smaragd;khaki=khaki,oliv,olivgrün,olivgrüne,olivgrüner,olivgrünes,olivgrünen,armeegrün;red=rot,rote,roter,rotes,roten,dunkelrot,dunkelrote,dunkelroter,dunkelrotes,dunkelroten,hellrot,hellrote,hellroter,hellrotes,hellroten,knallrot,knallrote,knallroter,knallrotes,knallroten;burgundy=bordeaux,bordeauxrot,burgund,burgunder,weinrot,weinrote,weinroter,weinrotes,weinroten;pink=rosa,pink,altrosa,rosé,rosafarben,rosafarbene,rosafarbener,rosafarbenes,rosafarbenen,pinke,pinker,pinkes,pinken,fuchsia;purple=lila,violett,violette,violetter,violettes,violetten,lavendel,flieder,aubergine;yellow=gelb,gelbe,gelber,gelbes,gelben,senf,senfgelb,hellgelb,hellgelbe,hellgelber,hellgelbes,hellgelben;orange=orange,oranger,oranges,orangen,apricot,terrakotta,orangefarben';

  @override
  String get nameKeywordsMaterials =>
      'cotton=*baumwolle,cotton,jersey,baumwollhemd,baumwollhose,baumwollshirt,baumwollkleid;wool=*wolle,woll,merino,strick,gestrickt,tweed,wollmantel,wollpullover,wollpulli,wolljacke,wollmütze,wollschal,wollsocken,strickjacke,strickpullover,strickpulli,strickkleid,strickmütze;cashmere=kaschmir,cashmere,kaschmirpullover,kaschmirpulli,kaschmirschal,kaschmirmantel;denim=denim,jeansstoff,jeansjacke,jeanshemd,jeansrock,jeanskleid;leather=*leder,wildleder,veloursleder,lederjacke,lederhose,lederrock,ledertasche,ledergürtel,lederschuhe,lederstiefel,lederhandschuhe;linen=*leinen,leinenstoff,leinenhemd,leinenhose,leinenbluse,leinenkleid;silk=*seide,satin,seiden,seidenbluse,seidenkleid,seidenhemd,seidenschal,seidentuch,satinkleid,satinrock;synthetic=polyester,nylon,fleece,gore-tex,synthetik,elasthan,viskose,polyamid,*kunstfaser,softshell,fleecejacke,fleecepullover';

  @override
  String get nameKeywordsPatterns =>
      'solid=einfarbig,einfarbige,einfarbiger,einfarbiges,uni,unifarben;stripe=gestreift,gestreifte,gestreifter,gestreiftes,gestreiften,*streifen,nadelstreifen,ringel,geringelt,streifenshirt,streifenhemd,ringelshirt;check=kariert,karierte,karierter,kariertes,karierten,karo,karomuster,vichy,schottenkaro,tartan,glencheck,karohemd,karobluse;dot=gepunktet,gepunktete,gepunkteter,gepunktetes,gepunkteten,punkte,polka dots,tupfen,getupft;graphic=print,*logo,grafik,bedruckt,bedruckte,bedruckter,bedrucktes,bedruckten,*aufdruck;floral=geblümt,geblümte,geblümter,geblümtes,geblümten,blumen,*blumenmuster,*blümchen,floral,florales,blumenprint,blumenkleid';

  @override
  String get laundryTip1 =>
      'Wasche Leinen kalt, um die Naturfasern zu schonen.';

  @override
  String get laundryTip2 =>
      'Wasche Kaschmirstrick von Hand und trockne ihn liegend im Schatten.';

  @override
  String get laundryTip3 =>
      'Drehe Denim auf links und wasche ihn kalt, dann verblasst er langsamer.';

  @override
  String get laundryTip4 =>
      'Seidenblusen wäschst du am sichersten von Hand mit einem milden Waschmittel.';

  @override
  String get laundryTip5 =>
      'Sortiere dunkle Kleidung nach Farben und wasche sie beim ersten Mal separat.';

  @override
  String get laundryTip6 =>
      'Gib Wollmäntel am Ende der Saison in die Reinigung und bewahre sie luftig auf.';

  @override
  String get laundryTip7 =>
      'Weiße T-Shirts bleiben strahlender, wenn du sie kurz in der Sonne trocknest.';

  @override
  String get laundryTip8 =>
      'Wasche schwere Stoffe wie Handtücher und Bettwäsche separat, um Reibung zu verringern.';

  @override
  String get laundryTip9 => 'Etwas kürzeres Schleudern schont deine Kleidung.';

  @override
  String get laundryTip10 =>
      'Lüfte Kleidung 30 Minuten, bevor du sie wegräumst, damit sich keine Gerüche festsetzen.';
}
