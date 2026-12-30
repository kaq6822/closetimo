// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get itemDetailTitle => 'Itemdetails';

  @override
  String get editItemTitle => 'Item bewerken';

  @override
  String get reminderChannelName => 'Kledingkastherinneringen';

  @override
  String get reminderChannelDescription =>
      'Herinneringen voor de was, het weekoverzicht en lang niet gedragen items';

  @override
  String get errorDataSafeRetry =>
      'Je opgeslagen gegevens zijn veilig. Probeer het opnieuw.';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get navHome => 'Home';

  @override
  String get navWardrobe => 'Kledingkast';

  @override
  String get navLaundry => 'Was';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String colorSwatchLabel(String color) {
    return 'Kleur: $color';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get statusClean => 'Schoon';

  @override
  String get statusNeedsWash => 'Te wassen';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Terug';

  @override
  String get addItemAction => 'Item toevoegen';

  @override
  String get wearDate => 'Gedragen op';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Gedragen: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noteer de $n geselecteerde items voor dezelfde datum.',
      one: 'Noteer het geselecteerde item voor deze datum.',
    );
    return '$_temp0 Je mag de notitie leeg laten.';
  }

  @override
  String get wearSheetSingleHint =>
      'Voeg als je wilt een korte notitie toe, of laat het veld leeg.';

  @override
  String get wearNoteExample => 'bijv. Vergadering op kantoor, beetje warm';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items noteren',
      one: '1 item noteren',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Noteren';

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get pickDate => 'Kies een datum';

  @override
  String get itemNotFound => 'Item niet gevonden';

  @override
  String get photoLoadFailed =>
      'De foto kan niet worden geladen. Controleer de toegang tot je foto’s.';

  @override
  String get photoAddFailed =>
      'De foto’s konden niet worden toegevoegd. Probeer het opnieuw.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items toegevoegd.',
      one: '1 item toegevoegd.',
    );
    return '$_temp0 Wil je nu gaan indelen?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items toegevoegd.',
      one: '1 item toegevoegd.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed foto’s konden niet worden toegevoegd',
      one: '1 foto kon niet worden toegevoegd',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Stoppen zonder op te slaan?';

  @override
  String get discardFormBody =>
      'Wat je tot nu toe hebt ingevuld, gaat verloren.';

  @override
  String get keepEditing => 'Verder bewerken';

  @override
  String get discard => 'Stoppen';

  @override
  String get editFailed =>
      'De wijzigingen konden niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get addFailed =>
      'Het item kon niet worden toegevoegd. Probeer het opnieuw.';

  @override
  String get itemUpdated => 'Item bijgewerkt';

  @override
  String get savedAddNext => 'Opgeslagen. Voeg je volgende item toe';

  @override
  String get itemAdded => 'Toegevoegd aan je kledingkast';

  @override
  String get required => 'Verplicht';

  @override
  String get nameOrPhotoHint => 'Een naam of een foto is genoeg';

  @override
  String autoNameHint(String name) {
    return 'Laat leeg om op te slaan als ‘$name’';
  }

  @override
  String get editItemSubtitle => 'Item bewerken';

  @override
  String get newItemSubtitle => 'Nieuw item';

  @override
  String get save => 'Opslaan';

  @override
  String get addMultiplePhotos => 'Meerdere tegelijk';

  @override
  String get itemNameLabel => 'Naam';

  @override
  String get itemNameExample => 'bijv. Beige wollen jas';

  @override
  String get categoryLabel => 'Categorie';

  @override
  String get optional => 'Optioneel';

  @override
  String get subTypeLabel => 'Type';

  @override
  String get categoryHint =>
      'Weet je het nog niet? Dan mag je dit zonder categorie laten.';

  @override
  String get colorLabel => 'Kleur';

  @override
  String get pickedFromPhoto =>
      'Uit je foto gehaald. Klopt het niet? Pas het aan';

  @override
  String get colorLimitHint => 'Maximaal 3. De eerste is de hoofdkleur';

  @override
  String get seasonLabel => 'Seizoen';

  @override
  String get purposeLabel => 'Gelegenheid';

  @override
  String get brandLabel => 'Merk';

  @override
  String get brandExample => 'bijv. ZARA';

  @override
  String get materialLabel => 'Materiaal';

  @override
  String get patternLabel => 'Patroon';

  @override
  String get tagLabel => 'Tags';

  @override
  String get tagNote => 'Plekken, gelegenheden, wat je maar wilt';

  @override
  String get washCycleLabel => 'Wasfrequentie';

  @override
  String get washCycleOnHint =>
      'Na dit aantal keer dragen krijgt het item de status ‘Te wassen’.';

  @override
  String get washCycleOffHint =>
      'Doe het zelf in de wasmand als het gewassen moet worden.';

  @override
  String get careMethodLabel => 'Wasmethode';

  @override
  String get careMethodHint =>
      'Volg altijd het waslabel in het kledingstuk. Weet je het niet? Laat het dan op ‘Niet opgegeven’ staan.';

  @override
  String get purchaseDate => 'Gekocht op';

  @override
  String get saving => 'Opslaan…';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get addItemSubmit => 'Toevoegen';

  @override
  String get saveAndAddNext => 'Opslaan en nog een toevoegen';

  @override
  String get moreInfoOptional => 'Meer details (optioneel)';

  @override
  String get moreInfoSummary =>
      'Merk · Materiaal · Patroon · Tags · Wasfrequentie · Wasmethode · Aankoopdatum';

  @override
  String get trackByWears => 'Op basis van aantal keer gedragen';

  @override
  String get pickPurchaseDate => 'Kies aankoopdatum';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Foto’s voorbereiden… $done / $total';
  }

  @override
  String get sortingPhotosHint =>
      'Achtergronden verwijderen en kleuren herkennen';

  @override
  String get saveFailed => 'Opslaan is niet gelukt. Probeer het opnieuw.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items ingedeeld',
      one: '1 item ingedeeld',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Items indelen';

  @override
  String get later => 'Later';

  @override
  String get saveAndFinish => 'Opslaan en klaar';

  @override
  String get saveAndNext => 'Opslaan en volgende';

  @override
  String get nothingToSort => 'Niets om in te delen';

  @override
  String get goBackButton => 'Terug';

  @override
  String get allSeasons => 'Alle seizoenen';

  @override
  String suggestedSeasons(String seasons) {
    return 'Suggestie: $seasons';
  }

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get chooseFromAlbum => 'Kiezen uit album';

  @override
  String get useOriginalPhoto => 'Originele foto gebruiken';

  @override
  String get useOriginalPhotoHint =>
      'Toont de foto zoals gemaakt, met achtergrond';

  @override
  String get removePhoto => 'Foto verwijderen';

  @override
  String get changeItemPhoto => 'Foto wijzigen';

  @override
  String get addItemPhoto => 'Foto toevoegen';

  @override
  String get addPhotoHint => 'Voeg een foto toe, dan herkennen we de kleuren';

  @override
  String get analyzingPhoto => 'Foto analyseren…';

  @override
  String removeTagLabel(String tag) {
    return 'Tag $tag verwijderen';
  }

  @override
  String get tagExample => 'bijv. zwart, zomer';

  @override
  String get addTag => 'Tag toevoegen';

  @override
  String attachTagLabel(String tag) {
    return 'Tag $tag toevoegen';
  }

  @override
  String get wearCount => 'Keer gedragen';

  @override
  String get decreaseWearCount => 'Aantal keer gedragen verlagen';

  @override
  String get increaseWearCount => 'Aantal keer gedragen verhogen';

  @override
  String itemUnarchived(String name) {
    return '$name zit weer in je kledingkast';
  }

  @override
  String get unarchiveFailed =>
      'Het item kon niet terug naar je kledingkast. Probeer het opnieuw.';

  @override
  String get archiveTitle => 'Archief';

  @override
  String get archiveLoadFailed => 'Het archief kan niet worden geladen';

  @override
  String get archiveIntro =>
      'Gearchiveerde items zie je niet in je kledingkast, de statistieken op Home en de wasmand.\nHun draag- en wasgeschiedenis blijft bewaard.';

  @override
  String get archiveEmpty => 'Geen gearchiveerde items';

  @override
  String archivedOn(String date) {
    return 'Gearchiveerd: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In totaal $n keer gedragen',
      one: 'In totaal 1 keer gedragen',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return '$name bekijken, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return '$name terug naar kledingkast';
  }

  @override
  String get unarchiveShort => 'Terugzetten';

  @override
  String get homeLoadFailed => 'Je kledingkast kan niet worden geladen';

  @override
  String homeGreeting(String greeting) {
    return '$greeting, stijlicoon';
  }

  @override
  String get todaysWardrobe => 'Je kledingkast vandaag';

  @override
  String get laundryLoadFailed => 'De wasmand kan niet worden geladen';

  @override
  String get laundryBasket => 'Wasmand';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items wachten',
      one: '1 item wacht',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return 'En nog $n';
  }

  @override
  String get openLaundry => 'Naar de was ›';

  @override
  String expertTip(String tip) {
    return 'Tip van de expert: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Je wasmand is leeg. Houd items in je kledingkast ingedrukt, of tik bij een item op ‘Wasmand’, om ze hier te verzamelen.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items in te delen',
      one: '1 item in te delen',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Tik om categorie, kleur en seizoen te kiezen';

  @override
  String get statTotal => 'Totaal';

  @override
  String get statClean => 'Schoon';

  @override
  String get statNeedsCare => 'Te wassen';

  @override
  String get logWearFailed =>
      'De draagbeurt kon niet worden genoteerd. Probeer het opnieuw.';

  @override
  String get noLoggableItems => 'Geen items om te noteren';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items genoteerd',
      one: '1 item genoteerd',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get wearLogUndone => 'Draagbeurt ongedaan gemaakt';

  @override
  String get itemsLoadFailed => 'Je items kunnen niet worden geladen';

  @override
  String get todayWearTitle => 'Vandaag gedragen';

  @override
  String get todayWearEmptyHint =>
      'Voeg je kleding toe en noteer hier meteen wat je draagt.';

  @override
  String get todayWearHint =>
      'Tik aan wat je draagt en noteer alles in één keer.';

  @override
  String get addFirstItem => 'Voeg je eerste item toe';

  @override
  String get logging => 'Noteren…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items noteren voor vandaag',
      one: '1 item noteren voor vandaag',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Datum en notitie';

  @override
  String selectItemLabel(String name) {
    return '$name selecteren';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Draagbeurt genoteerd · $day';
  }

  @override
  String get undoWearFailed =>
      'De draagbeurt kon niet ongedaan worden gemaakt. Probeer het opnieuw.';

  @override
  String get changeWearDateFailed =>
      'De datum kon niet worden gewijzigd. Probeer het opnieuw.';

  @override
  String wearDateChanged(String date) {
    return 'Datum gewijzigd: $date';
  }

  @override
  String get changeBasketFailed =>
      'De wasmand kon niet worden bijgewerkt. Probeer het opnieuw.';

  @override
  String get removedFromBasket => 'Uit de wasmand gehaald';

  @override
  String get addedToBasket => 'In de wasmand gedaan';

  @override
  String get editNoteFailed =>
      'De notitie kon niet worden bewerkt. Probeer het opnieuw.';

  @override
  String get noteEdited => 'Notitie bijgewerkt';

  @override
  String get deleteWearFailed =>
      'De draagbeurt kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get wearDeleted => 'Draagbeurt verwijderd';

  @override
  String get archiveFailed =>
      'Het item kon niet worden gearchiveerd. Probeer het opnieuw.';

  @override
  String get itemArchived =>
      'Naar het archief verplaatst. De geschiedenis blijft bewaard';

  @override
  String get itemBackInWardrobe => 'Terug in je kledingkast';

  @override
  String get deleteItemFailed =>
      'Het item kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get itemDeleted => 'Item verwijderd uit je kledingkast';

  @override
  String get itemLoadFailed => 'Het item kan niet worden geladen';

  @override
  String get menuEdit => 'Bewerken';

  @override
  String get menuUnarchive => 'Terug naar kledingkast';

  @override
  String get menuArchive => 'Archiveren';

  @override
  String get menuDelete => 'Verwijderen';

  @override
  String get logWear => 'Draagbeurt noteren';

  @override
  String get logWearShort => 'Draagbeurt noteren';

  @override
  String get removeFromBasketShort => 'Uit wasmand';

  @override
  String get wearHistory => 'Draaggeschiedenis';

  @override
  String get archivedStatus => 'Gearchiveerd';

  @override
  String get archivedNotice =>
      'Niet zichtbaar in je kledingkast, de statistieken op Home en de wasmand. De draag- en wasgeschiedenis blijft bewaard.';

  @override
  String get archiveDialogTitle => 'Dit item archiveren?';

  @override
  String get archiveDialogBody =>
      'Je ziet het dan niet meer in je kledingkast, de statistieken op Home en de wasmand.\nDe foto en de draag- en wasgeschiedenis blijven bewaard.\nJe kunt het altijd terughalen uit het archief.';

  @override
  String get archiveReasonOptional => 'Reden (optioneel)';

  @override
  String get archiveConfirm => 'Archiveren';

  @override
  String get deleteWearTitle => 'Deze draagbeurt verwijderen?';

  @override
  String get deleteWearBody =>
      'Het aantal keer gedragen en de status van het item worden ook aangepast. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get delete => 'Verwijderen';

  @override
  String get deleteItemTitle => 'Dit item verwijderen?';

  @override
  String get deleteItemBody =>
      'De foto en de hele draag- en wasgeschiedenis worden verwijderd.\nDit kan niet ongedaan worden gemaakt.\nWil je de geschiedenis bewaren? Kies dan ‘Archiveren’.';

  @override
  String get editNote => 'Notitie bewerken';

  @override
  String get editNoteSubtitle =>
      'Alleen de notitie bij deze draagbeurt verandert. Aantallen en status blijven gelijk.';

  @override
  String get editNoteExample => 'bijv. Evenement buiten, beetje warm';

  @override
  String get noPhotoHint => 'Geen foto · Voeg er een toe via ‘Bewerken’';

  @override
  String get editDate => 'Datum wijzigen';

  @override
  String get deleteLog => 'Draagbeurt verwijderen';

  @override
  String get historyLoadFailed =>
      'De draaggeschiedenis kan niet worden geladen';

  @override
  String get historyEmpty => 'Nog niets genoteerd.';

  @override
  String get eventWashed => 'Gewassen';

  @override
  String get wearLog => 'Gedragen';

  @override
  String get manageLog => 'Draagbeurt beheren';

  @override
  String get wearsSinceWash => 'Gedragen sinds wasbeurt';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Doel: wassen na $n keer dragen',
      one: '• Doel: wassen na 1 keer dragen',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Totaal gedragen';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Laatst gewassen';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items gewassen',
      one: '1 item gewassen',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'De items konden niet als gewassen worden gemarkeerd. Probeer het opnieuw.';

  @override
  String get laundryIntro =>
      'Items die je hebt toegevoegd of die in de was moeten.\nWas ze per kleur en wasmethode en vink ze daarna af.';

  @override
  String get washing => 'Markeren als gewassen…';

  @override
  String get markSelectedWashed => 'Selectie markeren als gewassen';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items te wassen',
      one: '1 item te wassen',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Selectie opheffen';

  @override
  String get selectAll => 'Alles selecteren';

  @override
  String get laundryEmpty => 'Niets te wassen.';

  @override
  String get clearGroup => 'Groep deselecteren';

  @override
  String get selectGroup => 'Groep selecteren';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return '$name bekijken, $category · $care, gedragen $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo-back-up';

  @override
  String get backupCreating => 'Back-upbestand wordt gemaakt';

  @override
  String get backupFailed => 'Back-up maken is niet gelukt';

  @override
  String get backupExportFailed =>
      'Het back-upbestand kon niet worden geëxporteerd';

  @override
  String get backupCanceled => 'Back-up geannuleerd';

  @override
  String get backupExported => 'Back-upbestand geëxporteerd';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foto’s niet gevonden',
      one: '1 foto niet gevonden',
    );
    return 'Back-upbestand geëxporteerd · $_temp0';
  }

  @override
  String get restoreCanceled => 'Terugzetten geannuleerd';

  @override
  String get backupChecking => 'Back-upbestand wordt gecontroleerd';

  @override
  String get restoreUnavailable => 'Terugzetten is niet mogelijk';

  @override
  String get restoring => 'Back-up wordt teruggezet';

  @override
  String get restoreFailed => 'Terugzetten is niet gelukt';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs draag- en wasbeurten',
      one: '1 draag- of wasbeurt',
    );
    return 'Back-up teruggezet · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Het back-upbestand kan niet worden gelezen.\nHet is beschadigd of geen Closetimo-back-up.';

  @override
  String get backupErrorNewer =>
      'Deze back-up is gemaakt met een nieuwere versie van de app.\nWerk de app bij en probeer het opnieuw.';

  @override
  String get backupErrorVersion => 'Dit back-upformaat wordt niet ondersteund.';

  @override
  String get backupErrorStorage =>
      'Niet genoeg opslagruimte.\nMaak wat ruimte vrij en probeer het opnieuw.';

  @override
  String get backupErrorIo =>
      'Het bestand kon niet worden verwerkt.\nProbeer het later opnieuw.';

  @override
  String get backupErrorUnknown =>
      'Er ging iets mis.\nProbeer het later opnieuw.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nJe bestaande gegevens zijn niet gewijzigd.';
  }

  @override
  String get restoreDialogTitle => 'Back-up terugzetten?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Back-up: $created\nItems: $items · Draag- en wasbeurten: $logs · Foto’s: $photos\n\nJe huidige kledingkast (items: $currentItems · draag- en wasbeurten: $currentLogs)\nwordt volledig gewist en vervangen door de back-up.\nDit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get restore => 'Terugzetten';

  @override
  String get browserOpenFailed =>
      'De browser kan niet worden geopend. Probeer het later opnieuw.';

  @override
  String get settingsLoadFailed => 'De instellingen kunnen niet worden geladen';

  @override
  String get settingsIntro => 'Stel de app in zoals jij het wilt.';

  @override
  String get manageItemsSection => 'Items beheren';

  @override
  String get manageTags => 'Tags beheren';

  @override
  String get dataSection => 'Gegevens';

  @override
  String get dataSectionCaption =>
      'Back-upbestanden worden alleen opgeslagen waar jij dat wilt (Bestanden, iCloud Drive, Google Drive enzovoort). Ze bevatten de foto’s van je items en je geschiedenis.';

  @override
  String get backupData => 'Back-up maken';

  @override
  String get restoreFromBackup => 'Back-up terugzetten';

  @override
  String get otherSection => 'Overig';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get appInfo => 'App-versie';

  @override
  String get photoAnalysisSection => 'Fotoanalyse';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Foto’s worden alleen op dit apparaat geanalyseerd en verlaten het nooit. Google ML Kit kan diagnostische gegevens (zoals apparaatmodel en prestatiegegevens) naar Google sturen. De resultaten zijn slechts suggesties die je altijd kunt aanpassen.';

  @override
  String get photoAnalysisCaption =>
      'Foto’s worden alleen op dit apparaat geanalyseerd en nergens naartoe gestuurd. De resultaten zijn slechts suggesties die je altijd kunt aanpassen.';

  @override
  String get suggestPhotoColors => 'Kleuren uit foto’s voorstellen';

  @override
  String get alwaysOn => 'Altijd aan';

  @override
  String get autoRemoveBackground => 'Fotoachtergrond verwijderen';

  @override
  String get onDeviceAi => 'Uitgebreide AI-analyse op het apparaat';

  @override
  String get onDeviceAiPreparing =>
      'Uitgebreide AI-analyse op het apparaat (model wordt voorbereid)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Zet Apple Intelligence aan om dit te gebruiken';

  @override
  String get curatorInitial => 'S';

  @override
  String get curatorName => 'Stijlicoon';

  @override
  String get curatorSinceToday => 'Net erbij';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Al $n maanden erbij',
      one: 'Al 1 maand erbij',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'De herinnering kon niet worden gewijzigd. Probeer het opnieuw.';

  @override
  String get notificationsDeniedTitle => 'Meldingen staan uit';

  @override
  String get notificationsDeniedBody =>
      'Sta meldingen voor Closetimo toe in de instellingen van je telefoon en zet de herinnering daarna weer aan.';

  @override
  String get close => 'Sluiten';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get openSettingsFailed =>
      'De instellingen van je telefoon konden niet worden geopend.';

  @override
  String get remindersSection => 'Herinneringen';

  @override
  String get remindersCaption =>
      'Worden alleen op dit apparaat gepland, zonder internet.';

  @override
  String get laundryReminder => 'Washerinnering';

  @override
  String get laundryReminderDescription => 'Als er items in de was moeten';

  @override
  String get weeklyReport => 'Weekoverzicht';

  @override
  String get weeklyReportDescription => 'Elke zondag: wat je die week droeg';

  @override
  String get unwornReminder => 'Lang niet gedragen';

  @override
  String unwornReminderDescription(int days) {
    return 'Op de eerste zaterdag van de maand: items die je al meer dan $days dagen niet hebt gedragen';
  }

  @override
  String get reminderTime => 'Tijdstip';

  @override
  String get reminderTimeHint =>
      'Alle actieve herinneringen komen op dit tijdstip.';

  @override
  String get mergeTagsTitle => 'Tags samenvoegen?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '‘$from’ ($fromCount) wordt samengevoegd met ‘$to’ ($toCount). Items met beide tags houden er één over.';
  }

  @override
  String get merge => 'Samenvoegen';

  @override
  String get changeTagFailed =>
      'De tag kon niet worden gewijzigd. Probeer het opnieuw.';

  @override
  String tagMerged(String tag) {
    return 'Samengevoegd met ‘$tag’';
  }

  @override
  String tagRenamed(String tag) {
    return 'Naam gewijzigd in ‘$tag’';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Tag ‘$tag’ verwijderen?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'De tag wordt van $n items verwijderd.',
      one: 'De tag wordt van 1 item verwijderd.',
    );
    return '$_temp0 De kleding en de draaggeschiedenis blijven bewaard.';
  }

  @override
  String get deleteTagConfirm => 'Verwijderen';

  @override
  String get deleteTagFailed =>
      'De tag kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String tagDeleted(String tag) {
    return 'Tag ‘$tag’ verwijderd';
  }

  @override
  String get tagsLoadFailed => 'De tags kunnen niet worden geladen';

  @override
  String get tagManageIntro =>
      'Als je een tag een andere naam geeft, verandert die bij alle items. Kies je een naam die al bestaat, dan worden de twee tags samengevoegd. Als je een tag verwijdert, blijven je kleding en draaggeschiedenis bewaard.';

  @override
  String get tagsEmpty =>
      'Nog geen tags.\nVoeg ze toe als je een item bewerkt, of selecteer meerdere items in je kledingkast.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Naam van ‘$tag’ wijzigen';
  }

  @override
  String deleteTagLabel(String tag) {
    return '‘$tag’ verwijderen';
  }

  @override
  String get renameTagTitle => 'Tagnaam wijzigen';

  @override
  String get newName => 'Nieuwe naam';

  @override
  String get change => 'Wijzigen';

  @override
  String bucketAll(String bucket) {
    return '$bucket';
  }

  @override
  String get readyToWear => 'Klaar om te dragen';

  @override
  String seasonItems(String season) {
    return 'Seizoen: $season';
  }

  @override
  String get all => 'Alles';

  @override
  String get noTagToRemove => 'Geen van deze items had de tag';

  @override
  String get tagAlreadyAttached => 'Alle items hebben deze tag al';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return 'Tag ‘$tag’ verwijderd van $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return 'Tag ‘$tag’ toegevoegd aan $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tags van $n items bewerken',
      one: 'Tags van 1 item bewerken',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Toe te voegen tags';

  @override
  String get newTagHint => 'Nieuwe tag (bijv. zwart, zomer)';

  @override
  String get attach => 'Toevoegen';

  @override
  String get attachExistingTags => 'Eerder gebruikte tag toevoegen';

  @override
  String get detachFromSelected => 'Verwijderen van geselecteerde items';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return 'Tag $tag verwijderen, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Als je een tag verwijdert, blijven je kleding en draaggeschiedenis bewaard.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items verwerken…',
      one: '1 item verwerken…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return '$n geselecteerd';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filter: $summary';
  }

  @override
  String get resetSelection => 'Deselecteren';

  @override
  String get exitSelection => 'Selectie sluiten';

  @override
  String get actionFailed => 'Dat is niet gelukt. Probeer het opnieuw.';

  @override
  String get logWearFailedKeepSelection =>
      'De draagbeurt kon niet worden genoteerd. Je selectie is niet gewijzigd.';

  @override
  String skippedItems(int n) {
    return ' ($n overgeslagen)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items genoteerd',
      one: '1 item genoteerd',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Toevoegen aan de wasmand is niet gelukt. Probeer het opnieuw.';

  @override
  String get allInBasketAlready => 'Alles zit al in de wasmand';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items in de wasmand gedaan',
      one: '1 item in de wasmand gedaan',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Geen passende items.';

  @override
  String get wardrobeEmpty =>
      'Nog geen items.\nTik bovenaan op + om je eerste toe te voegen.';

  @override
  String get myWardrobe => 'Mijn kledingkast';

  @override
  String get wardrobeIntro =>
      'Je collectie, geordend op hoe schoon alles is en hoe vaak je het draagt.';

  @override
  String get wardrobeLoadFailed => 'Je kledingkast kan niet worden geladen';

  @override
  String get addToBasketShort => 'In wasmand';

  @override
  String get detailFilter => 'Filters';

  @override
  String get detailFilterHint =>
      'Items moeten in elke rij die je gebruikt aan minstens één keuze voldoen.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items tonen',
      one: '1 item tonen',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n resultaten',
      one: '1 resultaat',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Filters wissen';

  @override
  String get todayWearLogged => 'Genoteerd voor vandaag';

  @override
  String quickActionsLabel(String name) {
    return 'Snelle acties voor $name';
  }

  @override
  String get removeFromBasket => 'Uit de wasmand halen';

  @override
  String get addToBasket => 'In de wasmand doen';

  @override
  String get findByTag => 'Zoeken op tag';

  @override
  String get findByTagHint =>
      'Toont items met minstens één van de gekozen tags. Werkt samen met de filters voor categorie en gelegenheid.';

  @override
  String get showAll => 'Alles tonen';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tags toepassen',
      one: '1 tag toepassen',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filters, $n actief',
      one: 'Filters, 1 actief',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Items voor ‘$season’ of zonder opgegeven seizoen.';
  }

  @override
  String get readyFilterHint =>
      'Items die nog niet in de was hoeven en niet in de wasmand zitten. Dit is gebaseerd op wat je hebt genoteerd, dus controleer zelf hoe schoon ze echt zijn.';

  @override
  String get searchHint => 'Zoek op naam, kleur, merk, tag';

  @override
  String get clearSearch => 'Zoekopdracht wissen';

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
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Status';

  @override
  String get sortRecentShort => 'Laatst gedragen';

  @override
  String get sortMostWornShort => 'Meest gedragen';

  @override
  String get sortStatus => 'Sortering: Status (schoon eerst)';

  @override
  String get sortRecent => 'Sortering: Laatst gedragen';

  @override
  String get sortMostWorn => 'Sortering: Meest gedragen';

  @override
  String get sortPicker => 'Sortering kiezen';

  @override
  String sortLabel(String sort) {
    return 'Sortering: $sort';
  }

  @override
  String initFailed(String error) {
    return 'De app kan niet worden gestart.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Overhemd/blouse';

  @override
  String get subTypeKnit => 'Gebreide trui';

  @override
  String get subTypeSweatshirt => 'Sweater';

  @override
  String get subTypeHoodie => 'Hoodie';

  @override
  String get subTypeSleeveless => 'Mouwloze top';

  @override
  String get subTypePolo => 'Polo';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Pantalon';

  @override
  String get subTypeCottonPants => 'Chino';

  @override
  String get subTypeShorts => 'Korte broek';

  @override
  String get subTypeSkirt => 'Rok';

  @override
  String get subTypeJogger => 'Joggingbroek';

  @override
  String get subTypeLeggings => 'Legging';

  @override
  String get subTypeCoat => 'Lange jas';

  @override
  String get subTypePadding => 'Pufferjas';

  @override
  String get subTypeJacket => 'Jack';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Bomberjack';

  @override
  String get subTypeCardigan => 'Vest';

  @override
  String get subTypeVest => 'Gilet';

  @override
  String get subTypeDress => 'Jurk';

  @override
  String get subTypeJumpsuit => 'Jumpsuit';

  @override
  String get subTypeSneakers => 'Sneakers';

  @override
  String get subTypeDressShoes => 'Nette schoenen';

  @override
  String get subTypeBoots => 'Laarzen';

  @override
  String get subTypeSandals => 'Sandalen/slippers';

  @override
  String get subTypeLoafers => 'Loafers';

  @override
  String get subTypeBackpack => 'Rugzak';

  @override
  String get subTypeShoulderBag => 'Schoudertas';

  @override
  String get subTypeToteBag => 'Shopper';

  @override
  String get subTypeCrossBag => 'Crossbodytas';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Pet/muts/hoed';

  @override
  String get subTypeScarf => 'Sjaal';

  @override
  String get subTypeBelt => 'Riem';

  @override
  String get subTypeGloves => 'Handschoenen';

  @override
  String get subTypeSocks => 'Sokken';

  @override
  String get subTypeJewelry => 'Sieraden';

  @override
  String get subTypeWatch => 'Horloge';

  @override
  String get subTypeEyewear => 'Bril/zonnebril';

  @override
  String get subTypeTie => 'Stropdas';

  @override
  String get colorBlack => 'Zwart';

  @override
  String get colorWhite => 'Wit';

  @override
  String get colorGray => 'Grijs';

  @override
  String get colorIvory => 'Ivoor';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Bruin';

  @override
  String get colorNavy => 'Marineblauw';

  @override
  String get colorBlue => 'Blauw';

  @override
  String get colorSkyblue => 'Lichtblauw';

  @override
  String get colorDenim => 'Denimblauw';

  @override
  String get colorGreen => 'Groen';

  @override
  String get colorKhaki => 'Kaki';

  @override
  String get colorRed => 'Rood';

  @override
  String get colorBurgundy => 'Bordeaux';

  @override
  String get colorPink => 'Roze';

  @override
  String get colorPurple => 'Paars';

  @override
  String get colorYellow => 'Geel';

  @override
  String get colorOrange => 'Oranje';

  @override
  String get materialCotton => 'Katoen';

  @override
  String get materialWool => 'Wol/gebreid';

  @override
  String get materialCashmere => 'Kasjmier';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Leer';

  @override
  String get materialLinen => 'Linnen';

  @override
  String get materialSilk => 'Zijde';

  @override
  String get materialSynthetic => 'Technisch/synthetisch';

  @override
  String get patternSolid => 'Effen';

  @override
  String get patternStripe => 'Gestreept';

  @override
  String get patternCheck => 'Geruit';

  @override
  String get patternDot => 'Gestippeld';

  @override
  String get patternGraphic => 'Print/logo';

  @override
  String get patternFloral => 'Gebloemd';

  @override
  String get categoryOuter => 'Jassen';

  @override
  String get categoryTop => 'Shirts & truien';

  @override
  String get categoryBottom => 'Broeken & rokken';

  @override
  String get categoryOnepiece => 'Jurken';

  @override
  String get categoryShoes => 'Schoenen';

  @override
  String get categoryBag => 'Tassen';

  @override
  String get categoryAccessory => 'Accessoires';

  @override
  String get categoryActivewear => 'Sportkleding';

  @override
  String get categoryEtc => 'Overig';

  @override
  String get categoryUncategorized => 'Zonder categorie';

  @override
  String get bucketOthers => 'Al het andere';

  @override
  String get seasonSpring => 'Lente';

  @override
  String get seasonSummer => 'Zomer';

  @override
  String get seasonAutumn => 'Herfst';

  @override
  String get seasonWinter => 'Winter';

  @override
  String get archiveReasonNone => 'Geen reden';

  @override
  String get archiveReasonSeasonal => 'Buiten het seizoen';

  @override
  String get archiveReasonNoLongerOwned => 'Heb ik niet meer';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Dagelijks';

  @override
  String get purposeWork => 'Werk';

  @override
  String get purposeOuting => 'Uitgaan';

  @override
  String get purposeFormal => 'Formeel';

  @override
  String get purposeTravel => 'Reizen';

  @override
  String get purposeHome => 'Thuis';

  @override
  String get careDryClean => 'Stomerij';

  @override
  String get careMachine => 'Machinewas';

  @override
  String get careHandWash => 'Handwas';

  @override
  String get careUnspecified => 'Niet opgegeven';

  @override
  String get washGroupHandCare => 'Handwas/stomerij';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Wit en licht';

  @override
  String get washGroupDark => 'Donker en gekleurd';

  @override
  String get washGroupUnsorted => 'Geen kleur opgegeven';

  @override
  String get untitledItem => 'Naamloos item';

  @override
  String get autoNameGenericItem => 'Item';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Goedemorgen';

  @override
  String get greetingAfternoon => 'Goedemiddag';

  @override
  String get greetingEvening => 'Goedenavond';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen geleden',
      one: '1 dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Tijd om te wassen';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items moeten in de was.',
      one: '1 item moet in de was.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Je weekoverzicht';

  @override
  String get reminderWeeklyEmptyBody =>
      'Deze week is er nog niets genoteerd. Begin met wat je vandaag draagt.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    return 'Deze week droeg je $_temp0, in totaal $wears keer.';
  }

  @override
  String get reminderUnwornTitle => 'Tijd voor een comeback?';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items heb je',
      one: '1 item heb je',
    );
    return '$_temp0 al meer dan $days dagen niet gedragen. Neem eens een kijkje!';
  }

  @override
  String filterOr(String a, String b) {
    return '$a of $b';
  }

  @override
  String filterColors(String values) {
    return 'Kleur: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Seizoen: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Gelegenheid: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tags: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Zoeken: ‘$query’';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo gebruikt de camera zodat je je kleding kunt fotograferen en aan je kledingkast kunt toevoegen. De foto’s worden alleen op dit apparaat bewaard.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo heeft toegang tot je foto’s nodig zodat je foto’s van je kleding aan je kledingkast kunt toevoegen. De foto’s die je kiest, worden alleen op dit apparaat bewaard.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=*t-shirt,*t-shirts,*tshirt,*tshirts,*longsleeve,*shirt,*shirts;shirt=*overhemd,*overhemden,*blouse,*blouses,*bloes,overshirt,overshirts;knit=*trui,*truien,*pullover,*pullovers,coltrui,coltruien;sweatshirt=*sweatshirt,*sweatshirts,sweater,sweaters;hoodie=*hoodie,*hoodies,capuchontrui,hooded sweater;sleeveless=tanktop,tanktops,tank top,singlet,*hemdje,hemdjes,mouwloos,mouwloze,top,tops,topje,topjes;polo=polo,polo\'s,*poloshirt,*poloshirts;jeans=*jeans,*spijkerbroek,*spijkerbroeken;slacks=*pantalon,*pantalons,nette broek,pakbroek;cotton_pants=*chino,*chino\'s,katoenen broek;shorts=*shorts,*short,korte broek,korte broeken,*bermuda;skirt=*rok,*rokken,*rokje,*rokjes;jogger=joggingbroek,joggingbroeken,*jogger,*joggers,trainingsbroek,trainingsbroeken,sweatpants;leggings=*legging,*leggings;coat=*mantel,*mantels,winterjas,winterjassen,trenchcoat,regenjas,lange jas,overjas,wollen jas,wollen jassen,regenjassen;padding=pufferjas,pufferjassen,donsjas,donsjassen,gewatteerde jas,pufferjack,parka,parka\'s;jacket=*jas,*jassen,*jasje,*jasjes,*jack,windjack,windbreaker,anorak;blazer=*blazer,*blazers,*colbert,*colberts;jumper=bomberjack,bomberjas,bomber,baseballjack,vliegeniersjack;cardigan=*vest,*vesten,*vestje,*cardigan,*cardigans;vest=*gilet,*gilets,bodywarmer,bodywarmers;dress=*jurk,*jurken,*jurkje,*jurkjes;jumpsuit=*jumpsuit,*jumpsuits,*playsuit,tuinbroek,overall;sneakers=*sneaker,*sneakers,gympen,sportschoenen,hardloopschoenen;dress_shoes=pumps,*hakken,nette schoenen,veterschoenen,oxfords,ballerina\'s;boots=*laars,*laarzen,*laarsjes,*boots;sandals=*sandaal,*sandalen,*slipper,*slippers,teenslippers,flip-flops,birkenstocks;loafers=*loafer,*loafers,*instappers,*mocassins;backpack=*rugzak,*rugzakken,*rugtas,backpack;shoulder_bag=schoudertas,schoudertassen,handtas,handtassen;tote_bag=shopper,shoppers,tote bag,totebag,tote,katoenen tas,draagtas;cross_bag=crossbodytas,crossbody,crossbody tas,messengertas;clutch=*clutch,*clutches,enveloptas;hat=*hoed,*hoeden,*muts,*mutsen,*pet,petten,cap,beanie;scarf=*sjaal,*sjaals,*sjaaltje;belt=*riem,*riemen,*ceintuur;gloves=*handschoen,*handschoenen,*wanten;socks=*sok,*sokken,*kousen,*panty;jewelry=sieraad,sieraden,*ketting,*kettingen,*ring,*ringen,*oorbellen,*armband,*armbanden,broche,*oorbel;watch=*horloge,*horloges;eyewear=*bril,*brillen;tie=*stropdas,*stropdassen,*strik,vlinderdas';

  @override
  String get nameKeywordsColors =>
      'black=zwart,zwarte;white=wit,witte;gray=grijs,grijze,lichtgrijs,lichtgrijze,donkergrijs,donkergrijze,antraciet;ivory=ivoor,ivoorwit,crème,creme,crèmekleurig,ecru,gebroken wit,offwhite,off-white,crèmekleurige;beige=beige,zandkleurig,zandkleurige,nude;camel=camel,cognac,karamel;brown=bruin,bruine,lichtbruin,donkerbruin,donkerbruine,chocoladebruin,lichtbruine;navy=navy,marine,marineblauw,marineblauwe,donkerblauw,donkerblauwe;blue=blauw,blauwe,kobalt,kobaltblauw,kobaltblauwe,koningsblauw;skyblue=lichtblauw,lichtblauwe,hemelsblauw,hemelsblauwe,babyblauw;denim=denimblauw,denimblauwe,jeansblauw;green=groen,groene,lichtgroen,donkergroen,donkergroene,mint,mintgroen,smaragd,lichtgroene;khaki=kaki,khaki,olijf,olijfgroen,olijfgroene,legergroen,legergroene;red=rood,rode,donkerrood,donkerrode,felrood,felrode;burgundy=bordeaux,bordeauxrood,bordeauxrode,wijnrood,wijnrode;pink=roze,lichtroze,oudroze,fuchsia;purple=paars,paarse,lila,lavendel,violet,aubergine;yellow=geel,gele,lichtgeel,okergeel,oker,mosterd,mosterdgeel,lichtgele;orange=oranje,abrikoos,terracotta';

  @override
  String get nameKeywordsMaterials =>
      'cotton=*katoen,katoenen,jersey;wool=*wol,wollen,merino,gebreid,gebreide,tweed;cashmere=kasjmier,cashmere,kasjmieren;denim=denim,spijkerstof,spijkerbroek,spijkerbroeken,spijkerjack,spijkerjasje,spijkerjas;leather=*leer,*leder,leren,lederen,suède,suede;linen=linnen;silk=zijde,zijden,satijn,satijnen;synthetic=polyester,nylon,fleece,gore-tex,synthetisch,synthetische,elastaan,viscose,softshell';

  @override
  String get nameKeywordsPatterns =>
      'solid=effen,egaal,egale,eenkleurig,eenkleurige;stripe=gestreept,gestreepte,*streep,*strepen,krijtstreep,*streepjes;check=geruit,geruite,ruit,*ruitjes,schotse ruit,tartan;dot=gestippeld,gestippelde,*stippen,*stip,stippels,polkadot,*stipjes;graphic=print,*logo,*opdruk,bedrukt,bedrukte,grafisch;floral=bloemen,*bloemenprint,gebloemd,gebloemde,bloemetjes,bloemenjurk,bloemetjesjurk';

  @override
  String get laundryTip1 =>
      'Was linnen met koud water om de natuurlijke vezels te beschermen.';

  @override
  String get laundryTip2 =>
      'Was kasjmieren truien met de hand en laat ze liggend in de schaduw drogen.';

  @override
  String get laundryTip3 =>
      'Keer denim binnenstebuiten en was het koud, dan vervaagt de kleur minder snel.';

  @override
  String get laundryTip4 =>
      'Zijden blouses was je het veiligst met de hand en een mild wasmiddel.';

  @override
  String get laundryTip5 =>
      'Sorteer donkere kleding op kleur en was die de eerste keer apart.';

  @override
  String get laundryTip6 =>
      'Breng wollen jassen aan het eind van het seizoen naar de stomerij en berg ze luchtig op.';

  @override
  String get laundryTip7 =>
      'Witte T-shirts blijven helderder als je ze even in de zon laat drogen.';

  @override
  String get laundryTip8 =>
      'Was zware stoffen zoals handdoeken en beddengoed apart om wrijving te verminderen.';

  @override
  String get laundryTip9 =>
      'Iets korter centrifugeren is beter voor je kleding.';

  @override
  String get laundryTip10 =>
      'Laat kleding 30 minuten luchten voordat je die opbergt, zodat geurtjes niet blijven hangen.';
}
