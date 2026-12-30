// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get itemDetailTitle => 'Plagginfo';

  @override
  String get editItemTitle => 'Redigera plagg';

  @override
  String get reminderChannelName => 'Garderobspåminnelser';

  @override
  String get reminderChannelDescription =>
      'Påminnelser om tvätt, veckorapport och plagg du inte använt på länge';

  @override
  String get errorDataSafeRetry =>
      'Dina sparade data är i säkerhet. Försök igen.';

  @override
  String get retry => 'Försök igen';

  @override
  String get navHome => 'Hem';

  @override
  String get navWardrobe => 'Garderob';

  @override
  String get navLaundry => 'Tvätt';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String colorSwatchLabel(String color) {
    return 'Färg: $color';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get statusClean => 'Rent';

  @override
  String get statusNeedsWash => 'Att tvätta';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Tillbaka';

  @override
  String get addItemAction => 'Lägg till plagg';

  @override
  String get wearDate => 'Användningsdatum';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Använt: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Logga de $n valda plaggen för samma datum.',
      one: 'Logga det valda plagget för det här datumet.',
    );
    return '$_temp0 Du kan lämna anteckningen tom.';
  }

  @override
  String get wearSheetSingleHint =>
      'Skriv en kort anteckning om du vill, eller lämna tomt.';

  @override
  String get wearNoteExample => 't.ex. Möte på kontoret, lite för varmt';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Logga $n plagg',
      one: 'Logga 1 plagg',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Logga';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get pickDate => 'Välj datum';

  @override
  String get itemNotFound => 'Plagget hittades inte';

  @override
  String get photoLoadFailed =>
      'Det gick inte att läsa in bilden. Kontrollera bildåtkomsten.';

  @override
  String get photoAddFailed =>
      'Det gick inte att lägga till bilderna. Försök igen.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg har lagts till.',
      one: '1 plagg har lagts till.',
    );
    return '$_temp0 Vill du sortera ett i taget?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg har lagts till.',
      one: '1 plagg har lagts till.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed bilder kunde inte läggas till',
      one: '1 bild kunde inte läggas till',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Lämna utan att spara?';

  @override
  String get discardFormBody => 'Det du har fyllt i hittills försvinner.';

  @override
  String get keepEditing => 'Fortsätt redigera';

  @override
  String get discard => 'Lämna';

  @override
  String get editFailed => 'Det gick inte att spara ändringarna. Försök igen.';

  @override
  String get addFailed => 'Det gick inte att lägga till plagget. Försök igen.';

  @override
  String get itemUpdated => 'Plagget har uppdaterats';

  @override
  String get savedAddNext => 'Sparat. Lägg till nästa plagg';

  @override
  String get itemAdded => 'Tillagt i garderoben';

  @override
  String get required => 'Krävs';

  @override
  String get nameOrPhotoHint => 'Det räcker med ett namn eller en bild';

  @override
  String autoNameHint(String name) {
    return 'Lämna tomt för att spara som ”$name”';
  }

  @override
  String get editItemSubtitle => 'Redigera plagg';

  @override
  String get newItemSubtitle => 'Nytt plagg';

  @override
  String get save => 'Spara';

  @override
  String get addMultiplePhotos => 'Lägg till flera samtidigt';

  @override
  String get itemNameLabel => 'Namn';

  @override
  String get itemNameExample => 't.ex. Beige ullkappa';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get optional => 'Valfritt';

  @override
  String get subTypeLabel => 'Typ';

  @override
  String get categoryHint => 'Osäker? Du kan lämna plagget utan kategori.';

  @override
  String get colorLabel => 'Färg';

  @override
  String get pickedFromPhoto => 'Vald från bilden. Ändra om det inte stämmer';

  @override
  String get colorLimitHint => 'Upp till 3. Den första är huvudfärgen';

  @override
  String get seasonLabel => 'Säsong';

  @override
  String get purposeLabel => 'Tillfälle';

  @override
  String get brandLabel => 'Märke';

  @override
  String get brandExample => 't.ex. ZARA';

  @override
  String get materialLabel => 'Material';

  @override
  String get patternLabel => 'Mönster';

  @override
  String get tagLabel => 'Taggar';

  @override
  String get tagNote => 'Platser, tillfällen, vad som helst';

  @override
  String get washCycleLabel => 'Tvättintervall';

  @override
  String get washCycleOnHint =>
      'Markeras som ”Att tvätta” efter så här många användningar.';

  @override
  String get washCycleOffHint =>
      'Lägg det i tvättkorgen själv när det behöver tvättas.';

  @override
  String get careMethodLabel => 'Tvättmetod';

  @override
  String get careMethodHint =>
      'Följ alltid plaggets tvättråd. Osäker? Lämna det ej angivet.';

  @override
  String get purchaseDate => 'Köpt';

  @override
  String get saving => 'Sparar…';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get addItemSubmit => 'Lägg till plagg';

  @override
  String get saveAndAddNext => 'Spara och lägg till ett till';

  @override
  String get moreInfoOptional => 'Mer information (valfritt)';

  @override
  String get moreInfoSummary =>
      'Märke · Material · Mönster · Taggar · Tvättintervall · Tvättmetod · Köpdatum';

  @override
  String get trackByWears => 'Följ antal användningar';

  @override
  String get pickPurchaseDate => 'Välj köpdatum';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Förbereder bilder… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Tar bort bakgrunder och väljer färger';

  @override
  String get saveFailed => 'Det gick inte att spara. Försök igen.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg sorterade',
      one: '1 plagg sorterat',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Sortera plagg';

  @override
  String get later => 'Senare';

  @override
  String get saveAndFinish => 'Spara och avsluta';

  @override
  String get saveAndNext => 'Spara och gå vidare';

  @override
  String get nothingToSort => 'Inget att sortera';

  @override
  String get goBackButton => 'Gå tillbaka';

  @override
  String get allSeasons => 'Alla säsonger';

  @override
  String suggestedSeasons(String seasons) {
    return 'Förslag: $seasons';
  }

  @override
  String get takePhoto => 'Ta en bild';

  @override
  String get chooseFromAlbum => 'Välj från album';

  @override
  String get useOriginalPhoto => 'Använd originalbilden';

  @override
  String get useOriginalPhotoHint => 'Visar bilden som den togs, med bakgrund';

  @override
  String get removePhoto => 'Ta bort bild';

  @override
  String get changeItemPhoto => 'Byt bild på plagget';

  @override
  String get addItemPhoto => 'Lägg till bild på plagget';

  @override
  String get addPhotoHint => 'Lägg till en bild så väljer vi färgerna';

  @override
  String get analyzingPhoto => 'Analyserar bilden…';

  @override
  String removeTagLabel(String tag) {
    return 'Ta bort taggen $tag';
  }

  @override
  String get tagExample => 't.ex. svart, sommar';

  @override
  String get addTag => 'Lägg till tagg';

  @override
  String attachTagLabel(String tag) {
    return 'Lägg till taggen $tag';
  }

  @override
  String get wearCount => 'Användningar';

  @override
  String get decreaseWearCount => 'Minska antalet användningar';

  @override
  String get increaseWearCount => 'Öka antalet användningar';

  @override
  String itemUnarchived(String name) {
    return '$name är tillbaka i garderoben';
  }

  @override
  String get unarchiveFailed =>
      'Det gick inte att flytta tillbaka plagget till garderoben. Försök igen.';

  @override
  String get archiveTitle => 'Arkiv';

  @override
  String get archiveLoadFailed => 'Det gick inte att läsa in arkivet';

  @override
  String get archiveIntro =>
      'Arkiverade plagg visas inte i garderoben, statistiken på startsidan eller tvättkorgen.\nAnvändnings- och tvätthistoriken finns kvar.';

  @override
  String get archiveEmpty => 'Inga arkiverade plagg';

  @override
  String archivedOn(String date) {
    return 'Arkiverat $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Använt $n gånger totalt',
      one: 'Använt 1 gång totalt',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Visa $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Flytta tillbaka $name till garderoben';
  }

  @override
  String get unarchiveShort => 'Ta fram';

  @override
  String get homeLoadFailed => 'Det gick inte att läsa in garderoben';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Dagens garderob';

  @override
  String get laundryLoadFailed => 'Det gick inte att läsa in tvättkorgen';

  @override
  String get laundryBasket => 'Tvättkorg';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n väntar',
      one: '1 väntar',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n till';
  }

  @override
  String get openLaundry => 'Öppna tvätten ›';

  @override
  String expertTip(String tip) {
    return 'Experttips: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Tvättkorgen är tom. Håll ned plagg i garderoben, eller tryck på ”Tvättkorg” på ett plagg, för att samla dem här.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg att sortera',
      one: '1 plagg att sortera',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Tryck för att ange kategori, färg och säsong';

  @override
  String get statTotal => 'Alla plagg';

  @override
  String get statClean => 'Rena plagg';

  @override
  String get statNeedsCare => 'Att tvätta';

  @override
  String get logWearFailed =>
      'Det gick inte att logga användningen. Försök igen.';

  @override
  String get noLoggableItems => 'Inga plagg att logga';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg loggade',
      one: '1 plagg loggat',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Ångra';

  @override
  String get wearLogUndone => 'Loggningen har ångrats';

  @override
  String get itemsLoadFailed => 'Det gick inte att läsa in plaggen';

  @override
  String get todayWearTitle => 'Dagens kläder';

  @override
  String get todayWearEmptyHint =>
      'Lägg till dina kläder och logga vad du har på dig direkt här.';

  @override
  String get todayWearHint =>
      'Tryck på det du har på dig och logga allt på en gång.';

  @override
  String get addFirstItem => 'Lägg till ditt första plagg';

  @override
  String get logging => 'Loggar…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Logga $n plagg för i dag',
      one: 'Logga 1 plagg för i dag',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Datum och anteckning';

  @override
  String selectItemLabel(String name) {
    return 'Välj $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Användning loggad · $day';
  }

  @override
  String get undoWearFailed =>
      'Det gick inte att ångra loggningen. Försök igen.';

  @override
  String get changeWearDateFailed =>
      'Det gick inte att ändra datumet. Försök igen.';

  @override
  String wearDateChanged(String date) {
    return 'Datumet har ändrats till $date';
  }

  @override
  String get changeBasketFailed =>
      'Det gick inte att uppdatera tvättkorgen. Försök igen.';

  @override
  String get removedFromBasket => 'Borttaget från tvättkorgen';

  @override
  String get addedToBasket => 'Lagt i tvättkorgen';

  @override
  String get editNoteFailed =>
      'Det gick inte att ändra anteckningen. Försök igen.';

  @override
  String get noteEdited => 'Anteckningen har uppdaterats';

  @override
  String get deleteWearFailed =>
      'Det gick inte att radera loggningen. Försök igen.';

  @override
  String get wearDeleted => 'Loggningen har raderats';

  @override
  String get archiveFailed =>
      'Det gick inte att arkivera plagget. Försök igen.';

  @override
  String get itemArchived => 'Flyttat till arkivet. Historiken finns kvar';

  @override
  String get itemBackInWardrobe => 'Tillbaka i garderoben';

  @override
  String get deleteItemFailed =>
      'Det gick inte att radera plagget. Försök igen.';

  @override
  String get itemDeleted => 'Plagget har raderats från garderoben';

  @override
  String get itemLoadFailed => 'Det gick inte att läsa in plagget';

  @override
  String get menuEdit => 'Redigera';

  @override
  String get menuUnarchive => 'Flytta tillbaka till garderoben';

  @override
  String get menuArchive => 'Arkivera';

  @override
  String get menuDelete => 'Radera';

  @override
  String get logWear => 'Logga användning';

  @override
  String get logWearShort => 'Logga användning';

  @override
  String get removeFromBasketShort => 'Ta ur tvättkorgen';

  @override
  String get wearHistory => 'Användningshistorik';

  @override
  String get archivedStatus => 'Arkiverat';

  @override
  String get archivedNotice =>
      'Visas inte i garderoben, statistiken på startsidan eller tvättkorgen. Användnings- och tvätthistoriken finns kvar.';

  @override
  String get archiveDialogTitle => 'Arkivera plagget?';

  @override
  String get archiveDialogBody =>
      'Det visas inte längre i garderoben, statistiken på startsidan eller tvättkorgen.\nBilden samt användnings- och tvätthistoriken finns kvar.\nDu kan ta fram det ur arkivet när som helst.';

  @override
  String get archiveReasonOptional => 'Anledning (valfritt)';

  @override
  String get archiveConfirm => 'Arkivera';

  @override
  String get deleteWearTitle => 'Radera den här loggningen?';

  @override
  String get deleteWearBody =>
      'Plaggets antal användningar och status justeras också. Det går inte att ångra.';

  @override
  String get delete => 'Radera';

  @override
  String get deleteItemTitle => 'Radera plagget?';

  @override
  String get deleteItemBody =>
      'Bilden och all användnings- och tvätthistorik raderas.\nDet går inte att ångra.\nVill du behålla historiken väljer du ”Arkivera” i stället.';

  @override
  String get editNote => 'Redigera anteckning';

  @override
  String get editNoteSubtitle =>
      'Bara anteckningen för den här loggningen ändras. Antal och status påverkas inte.';

  @override
  String get editNoteExample => 't.ex. Utomhusevent, lite för varmt';

  @override
  String get noPhotoHint => 'Ingen bild · Lägg till en via Redigera';

  @override
  String get editDate => 'Ändra datum';

  @override
  String get deleteLog => 'Radera loggning';

  @override
  String get historyLoadFailed =>
      'Det gick inte att läsa in användningshistoriken';

  @override
  String get historyEmpty => 'Inget loggat än.';

  @override
  String get eventWashed => 'Tvättat';

  @override
  String get wearLog => 'Använt';

  @override
  String get manageLog => 'Hantera loggning';

  @override
  String get wearsSinceWash => 'Användningar sedan tvätt';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Mål: tvätta efter $n användningar',
      one: '• Mål: tvätta efter 1 användning',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Användningar totalt';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Senast tvättat';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg tvättade',
      one: '1 plagg tvättat',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Det gick inte att markera plaggen som tvättade. Försök igen.';

  @override
  String get laundryIntro =>
      'Plagg du har lagt till eller som behöver tvättas.\nTvätta dem efter färg och tvättmetod och markera dem sedan som klara.';

  @override
  String get washing => 'Markerar som tvättat…';

  @override
  String get markSelectedWashed => 'Markera valda som tvättade';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg att tvätta',
      one: '1 plagg att tvätta',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Avmarkera alla';

  @override
  String get selectAll => 'Markera alla';

  @override
  String get laundryEmpty => 'Inget att tvätta.';

  @override
  String get clearGroup => 'Avmarkera gruppen';

  @override
  String get selectGroup => 'Markera gruppen';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Visa $name, $category · $care, använt $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo-säkerhetskopia';

  @override
  String get backupCreating => 'Skapar säkerhetskopian';

  @override
  String get backupFailed => 'Det gick inte att säkerhetskopiera';

  @override
  String get backupExportFailed =>
      'Det gick inte att exportera säkerhetskopian';

  @override
  String get backupCanceled => 'Säkerhetskopieringen avbröts';

  @override
  String get backupExported => 'Säkerhetskopian har exporterats';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bilder hittades inte',
      one: '1 bild hittades inte',
    );
    return 'Säkerhetskopian har exporterats · $_temp0';
  }

  @override
  String get restoreCanceled => 'Återställningen avbröts';

  @override
  String get backupChecking => 'Kontrollerar säkerhetskopian';

  @override
  String get restoreUnavailable => 'Det går inte att återställa';

  @override
  String get restoring => 'Återställer';

  @override
  String get restoreFailed => 'Det gick inte att återställa';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items plagg',
      one: '1 plagg',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs loggningar',
      one: '1 loggning',
    );
    return 'Säkerhetskopian har återställts · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Det går inte att läsa säkerhetskopian.\nDen är kanske skadad eller inte en säkerhetskopia från Closetimo.';

  @override
  String get backupErrorNewer =>
      'Säkerhetskopian gjordes med en nyare version av appen.\nUppdatera appen och försök igen.';

  @override
  String get backupErrorVersion => 'Formatet på säkerhetskopian stöds inte.';

  @override
  String get backupErrorStorage =>
      'Det finns inte tillräckligt med lagringsutrymme.\nFrigör utrymme och försök igen.';

  @override
  String get backupErrorIo =>
      'Det gick inte att bearbeta filen.\nFörsök igen senare.';

  @override
  String get backupErrorUnknown => 'Något gick fel.\nFörsök igen senare.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nDina befintliga data har inte ändrats.';
  }

  @override
  String get restoreDialogTitle => 'Återställa från säkerhetskopia?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Säkerhetskopia: $created\nPlagg: $items · Loggningar: $logs · Bilder: $photos\n\nDin nuvarande garderob (plagg: $currentItems · loggningar: $currentLogs)\nraderas och ersätts med säkerhetskopian.\nDet går inte att ångra.';
  }

  @override
  String get restore => 'Återställ';

  @override
  String get browserOpenFailed =>
      'Det gick inte att öppna webbläsaren. Försök igen senare.';

  @override
  String get settingsLoadFailed => 'Det gick inte att läsa in inställningarna';

  @override
  String get settingsIntro => 'Gör appen till din egen.';

  @override
  String get manageItemsSection => 'Hantera plagg';

  @override
  String get manageTags => 'Hantera taggar';

  @override
  String get dataSection => 'Data';

  @override
  String get dataSectionCaption =>
      'Säkerhetskopior sparas bara där du väljer (Filer, iCloud Drive, Google Drive osv.). De innehåller dina bilder på plagg och din historik.';

  @override
  String get backupData => 'Säkerhetskopiera data';

  @override
  String get restoreFromBackup => 'Återställ från säkerhetskopia';

  @override
  String get otherSection => 'Övrigt';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get appInfo => 'Appversion';

  @override
  String get photoAnalysisSection => 'Bildanalys';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Bilderna analyseras bara på den här enheten och lämnar den aldrig. Google ML Kit kan skicka diagnostikinformation (till exempel enhetsmodell och prestandamått) till Google. Resultaten är bara förslag som du kan ändra när som helst.';

  @override
  String get photoAnalysisCaption =>
      'Bilderna analyseras bara på den här enheten och skickas aldrig någonstans. Resultaten är bara förslag som du kan ändra när som helst.';

  @override
  String get suggestPhotoColors => 'Föreslå färger från bilder';

  @override
  String get alwaysOn => 'Alltid på';

  @override
  String get autoRemoveBackground => 'Ta bort bildbakgrunder';

  @override
  String get onDeviceAi => 'Detaljerad AI-analys på enheten';

  @override
  String get onDeviceAiPreparing =>
      'Detaljerad AI-analys på enheten (förbereder modellen)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Slå på Apple Intelligence för att använda detta';

  @override
  String get curatorInitial => 'M';

  @override
  String get curatorName => 'Min garderob';

  @override
  String get curatorSinceToday => 'Precis börjat med Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Med Closetimo i $n månader',
      one: 'Med Closetimo i 1 månad',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Det gick inte att ändra påminnelsen. Försök igen.';

  @override
  String get notificationsDeniedTitle => 'Notiser är avstängda';

  @override
  String get notificationsDeniedBody =>
      'Tillåt notiser för Closetimo i telefonens inställningar och slå sedan på det här igen.';

  @override
  String get close => 'Stäng';

  @override
  String get openSettings => 'Öppna inställningar';

  @override
  String get openSettingsFailed =>
      'Det gick inte att öppna telefonens inställningar.';

  @override
  String get remindersSection => 'Påminnelser';

  @override
  String get remindersCaption =>
      'Schemaläggs bara på den här enheten, utan internet.';

  @override
  String get laundryReminder => 'Tvättpåminnelse';

  @override
  String get laundryReminderDescription => 'När du har plagg att tvätta';

  @override
  String get weeklyReport => 'Garderobens veckorapport';

  @override
  String get weeklyReportDescription => 'Din vecka i kläder, varje söndag';

  @override
  String get unwornReminder => 'Plagg du inte använt på länge';

  @override
  String unwornReminderDescription(int days) {
    return 'Första lördagen i månaden: plagg som inte använts på över $days dagar';
  }

  @override
  String get reminderTime => 'Tid för påminnelser';

  @override
  String get reminderTimeHint =>
      'Alla aktiva påminnelser skickas vid den här tiden.';

  @override
  String get mergeTagsTitle => 'Slå ihop taggar?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '”$from” ($fromCount) slås ihop med ”$to” ($toCount). Plagg med båda taggarna behåller bara ”$to”.';
  }

  @override
  String get merge => 'Slå ihop';

  @override
  String get changeTagFailed => 'Det gick inte att ändra taggen. Försök igen.';

  @override
  String tagMerged(String tag) {
    return 'Sammanslagen med ”$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Namnet har ändrats till ”$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Radera taggen ”$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Taggen tas bort från $n plagg.',
      one: 'Taggen tas bort från 1 plagg.',
    );
    return '$_temp0 Kläderna och deras användningshistorik finns kvar.';
  }

  @override
  String get deleteTagConfirm => 'Radera';

  @override
  String get deleteTagFailed => 'Det gick inte att radera taggen. Försök igen.';

  @override
  String tagDeleted(String tag) {
    return 'Taggen ”$tag” har raderats';
  }

  @override
  String get tagsLoadFailed => 'Det gick inte att läsa in taggarna';

  @override
  String get tagManageIntro =>
      'När du byter namn på en tagg uppdateras alla plagg som har den. Om namnet redan finns slås taggarna ihop. Kläder och användningshistorik finns kvar när du raderar en tagg.';

  @override
  String get tagsEmpty =>
      'Inga taggar än.\nLägg till dem när du redigerar ett plagg, eller markera flera plagg i garderoben.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Byt namn på ”$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Radera ”$tag”';
  }

  @override
  String get renameTagTitle => 'Byt namn på tagg';

  @override
  String get newName => 'Nytt namn';

  @override
  String get change => 'Byt namn';

  @override
  String bucketAll(String bucket) {
    return 'Alla: $bucket';
  }

  @override
  String get readyToWear => 'Redo att användas';

  @override
  String seasonItems(String season) {
    return 'Säsong: $season';
  }

  @override
  String get all => 'Alla';

  @override
  String get noTagToRemove => 'Inget av plaggen hade taggen';

  @override
  String get tagAlreadyAttached => 'Alla plagg har den redan';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return 'Taggen $tag har tagits bort från $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return 'Taggen $tag har lagts till på $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Redigera taggar för $n plagg',
      one: 'Redigera taggar för 1 plagg',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Taggar att lägga till';

  @override
  String get newTagHint => 'Ny tagg (t.ex. svart, sommar)';

  @override
  String get attach => 'Lägg till';

  @override
  String get attachExistingTags => 'Lägg till en tagg du har använt';

  @override
  String get detachFromSelected => 'Ta bort från valda plagg';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return 'Ta bort taggen $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Kläder och användningshistorik finns kvar när du tar bort en tagg.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bearbetar $n plagg…',
      one: 'Bearbetar 1 plagg…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n valda',
      one: '$n valt',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filter: $summary';
  }

  @override
  String get resetSelection => 'Avmarkera';

  @override
  String get exitSelection => 'Avsluta markering';

  @override
  String get actionFailed =>
      'Det gick inte att slutföra åtgärden. Försök igen.';

  @override
  String get logWearFailedKeepSelection =>
      'Det gick inte att logga användningen. Ditt val är oförändrat.';

  @override
  String skippedItems(int n) {
    return ' ($n hoppades över)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg loggade',
      one: '1 plagg loggat',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Det gick inte att lägga till i tvättkorgen. Försök igen.';

  @override
  String get allInBasketAlready => 'Alla ligger redan i tvättkorgen';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg lagda i tvättkorgen',
      one: '1 plagg lagt i tvättkorgen',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Inga plagg matchar.';

  @override
  String get wardrobeEmpty =>
      'Inga plagg än.\nTryck på + högst upp för att lägga till ditt första.';

  @override
  String get myWardrobe => 'Min garderob';

  @override
  String get wardrobeIntro =>
      'Din samling, ordnad efter hur rena plaggen är och hur ofta du använder dem.';

  @override
  String get wardrobeLoadFailed => 'Det gick inte att läsa in garderoben';

  @override
  String get addToBasketShort => 'Lägg i tvätten';

  @override
  String get detailFilter => 'Filter';

  @override
  String get detailFilterHint =>
      'Plagg visas om de matchar något av valen på en rad, och alla rader du använder.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Visa $n plagg',
      one: 'Visa 1 plagg',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n resultat',
      one: '1 resultat',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Återställ filter';

  @override
  String get todayWearLogged => 'Dagens användning har loggats';

  @override
  String quickActionsLabel(String name) {
    return 'Snabbåtgärder för $name';
  }

  @override
  String get removeFromBasket => 'Ta bort från tvättkorgen';

  @override
  String get addToBasket => 'Lägg i tvättkorgen';

  @override
  String get findByTag => 'Filtrera efter tagg';

  @override
  String get findByTagHint =>
      'Visar plagg med någon av de valda taggarna. Fungerar tillsammans med filtren för kategori och tillfälle.';

  @override
  String get showAll => 'Visa alla';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Använd $n taggar',
      one: 'Använd 1 tagg',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filter, $n aktiva',
      one: 'Filter, 1 aktivt',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Plagg med säsongen $season, eller utan angiven säsong.';
  }

  @override
  String get readyFilterHint =>
      'Plagg som inte behöver tvättas än och inte ligger i tvättkorgen. Det bygger på dina loggningar, så kontrollera själv hur plagget ser ut.';

  @override
  String get searchHint => 'Sök på namn, färg, märke, tagg';

  @override
  String get clearSearch => 'Rensa sökning';

  @override
  String tagFilterSingle(String tag) {
    return 'Tagg: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n taggar',
      one: '1 tagg',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Status';

  @override
  String get sortRecentShort => 'Senast använt';

  @override
  String get sortMostWornShort => 'Mest använt';

  @override
  String get sortStatus => 'Sortering: Status (rent först)';

  @override
  String get sortRecent => 'Sortering: Senast använt';

  @override
  String get sortMostWorn => 'Sortering: Mest använt';

  @override
  String get sortPicker => 'Välj sorteringsordning';

  @override
  String sortLabel(String sort) {
    return 'Sortering: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Det gick inte att starta appen.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Skjorta eller blus';

  @override
  String get subTypeKnit => 'Stickat';

  @override
  String get subTypeSweatshirt => 'Sweatshirt';

  @override
  String get subTypeHoodie => 'Huvtröja';

  @override
  String get subTypeSleeveless => 'Ärmlös topp';

  @override
  String get subTypePolo => 'Pikétröja';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Kostymbyxor';

  @override
  String get subTypeCottonPants => 'Chinos';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Kjol';

  @override
  String get subTypeJogger => 'Joggingbyxor';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Kappa eller rock';

  @override
  String get subTypePadding => 'Dunjacka';

  @override
  String get subTypeJacket => 'Jacka';

  @override
  String get subTypeBlazer => 'Kavaj';

  @override
  String get subTypeJumper => 'Fritidsjacka';

  @override
  String get subTypeCardigan => 'Kofta';

  @override
  String get subTypeVest => 'Väst';

  @override
  String get subTypeDress => 'Klänning';

  @override
  String get subTypeJumpsuit => 'Jumpsuit';

  @override
  String get subTypeSneakers => 'Sneakers';

  @override
  String get subTypeDressShoes => 'Finskor';

  @override
  String get subTypeBoots => 'Stövlar och kängor';

  @override
  String get subTypeSandals => 'Sandaler och tofflor';

  @override
  String get subTypeLoafers => 'Loafers';

  @override
  String get subTypeBackpack => 'Ryggsäck';

  @override
  String get subTypeShoulderBag => 'Axelväska';

  @override
  String get subTypeToteBag => 'Totebag';

  @override
  String get subTypeCrossBag => 'Crossbodyväska';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Mössa eller hatt';

  @override
  String get subTypeScarf => 'Halsduk';

  @override
  String get subTypeBelt => 'Bälte';

  @override
  String get subTypeGloves => 'Handskar';

  @override
  String get subTypeSocks => 'Strumpor';

  @override
  String get subTypeJewelry => 'Smycken';

  @override
  String get subTypeWatch => 'Klocka';

  @override
  String get subTypeEyewear => 'Glasögon och solglasögon';

  @override
  String get subTypeTie => 'Slips';

  @override
  String get colorBlack => 'Svart';

  @override
  String get colorWhite => 'Vit';

  @override
  String get colorGray => 'Grå';

  @override
  String get colorIvory => 'Elfenben';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Kamel';

  @override
  String get colorBrown => 'Brun';

  @override
  String get colorNavy => 'Marinblå';

  @override
  String get colorBlue => 'Blå';

  @override
  String get colorSkyblue => 'Ljusblå';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Grön';

  @override
  String get colorKhaki => 'Kaki';

  @override
  String get colorRed => 'Röd';

  @override
  String get colorBurgundy => 'Vinröd';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorPurple => 'Lila';

  @override
  String get colorYellow => 'Gul';

  @override
  String get colorOrange => 'Orange';

  @override
  String get materialCotton => 'Bomull';

  @override
  String get materialWool => 'Ull eller stickat';

  @override
  String get materialCashmere => 'Kashmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Skinn';

  @override
  String get materialLinen => 'Linne';

  @override
  String get materialSilk => 'Siden';

  @override
  String get materialSynthetic => 'Funktion eller syntet';

  @override
  String get patternSolid => 'Enfärgat';

  @override
  String get patternStripe => 'Randigt';

  @override
  String get patternCheck => 'Rutigt';

  @override
  String get patternDot => 'Prickigt';

  @override
  String get patternGraphic => 'Tryck eller logga';

  @override
  String get patternFloral => 'Blommigt';

  @override
  String get categoryOuter => 'Ytterkläder';

  @override
  String get categoryTop => 'Överdelar';

  @override
  String get categoryBottom => 'Underdelar';

  @override
  String get categoryOnepiece => 'Klänningar';

  @override
  String get categoryShoes => 'Skor';

  @override
  String get categoryBag => 'Väskor';

  @override
  String get categoryAccessory => 'Accessoarer';

  @override
  String get categoryActivewear => 'Träningskläder';

  @override
  String get categoryEtc => 'Övrigt';

  @override
  String get categoryUncategorized => 'Utan kategori';

  @override
  String get bucketOthers => 'Allt annat';

  @override
  String get seasonSpring => 'Vår';

  @override
  String get seasonSummer => 'Sommar';

  @override
  String get seasonAutumn => 'Höst';

  @override
  String get seasonWinter => 'Vinter';

  @override
  String get archiveReasonNone => 'Ingen anledning';

  @override
  String get archiveReasonSeasonal => 'Säsongsförvaring';

  @override
  String get archiveReasonNoLongerOwned => 'Äger det inte längre';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Vardag';

  @override
  String get purposeWork => 'Jobb';

  @override
  String get purposeOuting => 'Socialt';

  @override
  String get purposeFormal => 'Formellt';

  @override
  String get purposeTravel => 'Resa';

  @override
  String get purposeHome => 'Hemma';

  @override
  String get careDryClean => 'Kemtvätt';

  @override
  String get careMachine => 'Maskintvätt';

  @override
  String get careHandWash => 'Handtvätt';

  @override
  String get careUnspecified => 'Ej angivet';

  @override
  String get washGroupHandCare => 'Handtvätt eller kemtvätt';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Vitt och ljust';

  @override
  String get washGroupDark => 'Mörkt och färgat';

  @override
  String get washGroupUnsorted => 'Ingen färg angiven';

  @override
  String get untitledItem => 'Namnlöst plagg';

  @override
  String get autoNameGenericItem => 'Plagg';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'God morgon';

  @override
  String get greetingAfternoon => 'God eftermiddag';

  @override
  String get greetingEvening => 'God kväll';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'för $n dagar sedan',
      one: 'för 1 dag sedan',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Dags att tvätta';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg väntar på att tvättas.',
      one: '1 plagg väntar på att tvättas.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Veckans garderobsrapport';

  @override
  String get reminderWeeklyEmptyBody =>
      'Inget loggat den här veckan än. Börja med det du har på dig i dag.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Veckans använda plagg: $items, användningar totalt: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Några kläder saknar dig';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg har',
      one: '1 plagg har',
    );
    return '$_temp0 inte använts på över $days dagar. Varför inte ta en titt?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a eller $b';
  }

  @override
  String filterColors(String values) {
    return 'Färg: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Säsong: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Tillfälle: $value';
  }

  @override
  String filterTags(String values) {
    return 'Taggar: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Sökning: ”$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo använder kameran för att fotografera dina kläder och lägga till dem i garderoben. Bilderna sparas bara på den här enheten.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo behöver åtkomst till dina bilder så att du kan lägga till bilder på dina kläder i garderoben. Bilderna du väljer sparas bara på den här enheten.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-shirt,tshirt,t-shirts,t-tröja,t-tröjor;shirt=skjorta,skjortor,*skjorta,*skjortor,blus,blusar,*blus,*blusar;knit=stickat,stickad tröja,stickade tröjor,ylletröja,ulltröja,polotröja,tröja,tröjor,pullover,jumper;sweatshirt=sweatshirt,sweatshirts,collegetröja;hoodie=hoodie,hoodies,huvtröja,huvtröjor,luvtröja,munkjacka;sleeveless=linne,linnen,ribblinne,sportlinne,ärmlös,ärmlöst,topp,toppar,tanktop;polo=piké,pikétröja,pikéskjorta,polo;jeans=jeans,*jeans,jeansbyxor;slacks=kostymbyxor,kostymbyxa,finbyxor,byxor;cotton_pants=chinos,bomullsbyxor;shorts=shorts,*shorts,kortbyxor;skirt=kjol,kjolar,*kjol,*kjolar;jogger=joggingbyxor,mjukisbyxor,träningsbyxor,joggers,mysbyxor;leggings=leggings,tights,träningstights;coat=kappa,kappor,*kappa,*kappor,rock,rockar,ullrock,överrock,trenchcoat;padding=dunjacka,dunjackor,täckjacka,vinterjacka,pufferjacka,parkas;jacket=jacka,jackor,*jacka,*jackor,anorak;blazer=kavaj,kavajer,blazer,*kavaj;jumper=bomberjacka,fritidsjacka,windbreaker;cardigan=kofta,koftor,*kofta,cardigan;vest=väst,västar,*väst;dress=klänning,klänningar,*klänning,*klänningar;jumpsuit=jumpsuit,byxdress,overall,hängselbyxor;sneakers=sneakers,gympaskor,löparskor,träningsskor,joggingskor;dress_shoes=finskor,klackskor,högklackat,pumps,lackskor;boots=stövlar,*stövlar,boots,kängor,*kängor,stövletter;sandals=sandaler,sandal,tofflor,badtofflor,flip-flops;loafers=loafers,loafer,mockasiner;backpack=ryggsäck,ryggsäckar,*ryggsäck;shoulder_bag=axelväska,axelremsväska,handväska;tote_bag=tygkasse,tygväska,tygpåse,totebag,tote bag,shoppingväska,toteväska;cross_bag=crossbody,crossbodyväska,crossbodybag;clutch=clutch,kuvertväska,aftonväska;hat=mössa,mössor,*mössa,hatt,hattar,*hatt,keps,kepsar,basker;scarf=halsduk,halsdukar,*halsduk,scarf,sjal,sjalar;belt=bälte,bälten,*bälte,skärp;gloves=handskar,*handskar,handske,vantar,*vantar;socks=strumpor,*strumpor,strumpa,sockor,*sockor,sockar,strumpbyxor;jewelry=smycke,smycken,halsband,armband,örhängen,berlock,guldring,silverring,ring,ringar,örhänge,*halsband,*armband;watch=klocka,klockor,*klocka,armbandsur;eyewear=glasögon,*glasögon,solglasögon,solbrillor;tie=slips,slipsar,*slips,fluga';

  @override
  String get nameKeywordsColors =>
      'black=svart,svarta,*svart,*svarta;white=vit,vitt,vita,kritvit,kritvita;gray=grå,grått,gråa,*grå,*grått,*gråa,antracit;ivory=elfenben,elfenbensvit,benvit,benvita,offwhite,off-white,krämvit,gräddvit;beige=beige,beiga,sand,sandfärgad,sandfärgade,havre;camel=kamel,camel,kamelfärgad;brown=brun,brunt,bruna,*brun,*brunt,*bruna;navy=marinblå,marinblått,marinblåa,marin,mörkblå,mörkblått,mörkblåa,navy;blue=blå,blått,blåa,koboltblå,kungsblå;skyblue=ljusblå,ljusblått,ljusblåa,himmelsblå,babyblå;denim=denim,denimblå,jeansblå;green=grön,grönt,gröna,mörkgrön,mörkgröna,ljusgrön,ljusgröna,mörkgrönt,ljusgrönt;khaki=kaki,khaki,oliv,olivgrön,olivgrönt,olivgröna,militärgrön;red=röd,rött,röda,klarröd,klarröda;burgundy=vinröd,vinrött,vinröda,burgundy,bordeaux,mörkröd,mörkrött,mörkröda;pink=rosa,*rosa,cerise,pink;purple=lila,*lila,lavendel;yellow=gul,gult,gula,*gul,*gult,*gula,senap;orange=orange,orangea,aprikos';

  @override
  String get nameKeywordsMaterials =>
      'cotton=bomull,bomulls,bomullströja,bomullsskjorta,bomullsbyxor;wool=ull,ylle,merino,merinoull,ylletröja,ulltröja,ullkappa,ullrock,ullsockor,stickad,stickat,stickade,lammull;cashmere=kashmir,cashmere,kashmirtröja;denim=denim,jeanstyg,jeansjacka,jeansskjorta;leather=skinn,läder,mocka,skinnjacka,läderjacka,skinnbyxor;linen=lin,linnetyg,linneskjorta,linnebyxor,linneklänning,linnekavaj;silk=siden,silke,satin,sidenblus,sidenskjorta,sidenklänning;synthetic=syntet,polyester,nylon,fleece,gore-tex,funktionsmaterial,fleecetröja';

  @override
  String get nameKeywordsPatterns =>
      'solid=enfärgad,enfärgat,enfärgade;stripe=randig,randigt,randiga,*randig,*randigt,*randiga,ränder;check=rutig,rutigt,rutiga,*rutig,*rutigt,*rutiga,tartan,gingham;dot=prickig,prickigt,prickiga,prickar;graphic=tryck,logga,logotyp,grafisk,grafiskt;floral=blommig,blommigt,blommiga,*blommig,blommor';

  @override
  String get laundryTip1 =>
      'Tvätta linne i kallt vatten för att skydda naturfibrerna.';

  @override
  String get laundryTip2 =>
      'Handtvätta kashmirplagg och torka dem sedan plant i skuggan.';

  @override
  String get laundryTip3 =>
      'Vänd denim ut och in och tvätta kallt så bleknar den långsammare.';

  @override
  String get laundryTip4 =>
      'Sidenblusar mår bäst av milt tvättmedel och handtvätt.';

  @override
  String get laundryTip5 =>
      'Sortera mörka kläder efter färg och tvätta dem separat första gången.';

  @override
  String get laundryTip6 =>
      'Kemtvätta ullkappor när säsongen är slut och förvara dem luftigt.';

  @override
  String get laundryTip7 =>
      'Att torka vita T-shirtar en kort stund i solen kan hjälpa dem att hålla sig vita.';

  @override
  String get laundryTip8 =>
      'Tvätta tjocka textilier som handdukar och sängkläder separat för att minska friktionen.';

  @override
  String get laundryTip9 =>
      'Lite kortare centrifugering är skonsammare mot kläderna.';

  @override
  String get laundryTip10 =>
      'Vädra kläderna i 30 minuter innan du hänger in dem, så fastnar inte lukten.';
}
