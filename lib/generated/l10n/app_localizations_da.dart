// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get itemDetailTitle => 'Detaljer om tøjet';

  @override
  String get editItemTitle => 'Rediger tøj';

  @override
  String get reminderChannelName => 'Garderobepåmindelser';

  @override
  String get reminderChannelDescription =>
      'Påmindelser om vask, ugerapport og tøj, du ikke har brugt i lang tid';

  @override
  String get errorDataSafeRetry => 'Dine gemte data er i sikkerhed. Prøv igen.';

  @override
  String get retry => 'Prøv igen';

  @override
  String get navHome => 'Hjem';

  @override
  String get navWardrobe => 'Garderobe';

  @override
  String get navLaundry => 'Vask';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String colorSwatchLabel(String color) {
    return 'Farve: $color';
  }

  @override
  String get cancel => 'Annuller';

  @override
  String get statusClean => 'Rent';

  @override
  String get statusNeedsWash => 'Skal vaskes';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Tilbage';

  @override
  String get addItemAction => 'Tilføj tøj';

  @override
  String get wearDate => 'Dato for brug';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Brugt: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log de $n valgte stykker tøj på samme dato.',
      one: 'Log det valgte stykke tøj på denne dato.',
    );
    return '$_temp0 Du kan lade noten være tom.';
  }

  @override
  String get wearSheetSingleHint =>
      'Skriv en kort note, hvis du vil, eller lad feltet være tomt.';

  @override
  String get wearNoteExample => 'f.eks. Møde på kontoret, lidt for varmt';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log $n stk. tøj',
      one: 'Log 1 stk. tøj',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Log';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get pickDate => 'Vælg dato';

  @override
  String get itemNotFound => 'Tøjet blev ikke fundet';

  @override
  String get photoLoadFailed =>
      'Billedet kunne ikke indlæses. Tjek adgangen til dine billeder.';

  @override
  String get photoAddFailed => 'Billederne kunne ikke tilføjes. Prøv igen.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj tilføjet.',
      one: '1 stykke tøj tilføjet.',
    );
    return '$_temp0 Vil du sortere et ad gangen?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj tilføjet.',
      one: '1 stykke tøj tilføjet.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed billeder kunne ikke tilføjes',
      one: '1 billede kunne ikke tilføjes',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Vil du forlade siden uden at gemme?';

  @override
  String get discardFormBody => 'Det, du har indtastet indtil nu, går tabt.';

  @override
  String get keepEditing => 'Fortsæt redigering';

  @override
  String get discard => 'Forlad';

  @override
  String get editFailed => 'Ændringerne kunne ikke gemmes. Prøv igen.';

  @override
  String get addFailed => 'Tøjet kunne ikke tilføjes. Prøv igen.';

  @override
  String get itemUpdated => 'Tøjet er opdateret';

  @override
  String get savedAddNext => 'Gemt. Tilføj det næste stykke tøj';

  @override
  String get itemAdded => 'Føjet til din garderobe';

  @override
  String get required => 'Påkrævet';

  @override
  String get nameOrPhotoHint => 'Et navn eller et billede er nok';

  @override
  String autoNameHint(String name) {
    return 'Lad feltet være tomt for at gemme som ”$name”';
  }

  @override
  String get editItemSubtitle => 'Rediger tøj';

  @override
  String get newItemSubtitle => 'Nyt tøj';

  @override
  String get save => 'Gem';

  @override
  String get addMultiplePhotos => 'Tilføj flere på én gang';

  @override
  String get itemNameLabel => 'Navn';

  @override
  String get itemNameExample => 'f.eks. Beige uldfrakke';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get optional => 'Valgfrit';

  @override
  String get subTypeLabel => 'Type';

  @override
  String get categoryHint => 'I tvivl? Du kan lade tøjet være uden kategori.';

  @override
  String get colorLabel => 'Farve';

  @override
  String get pickedFromPhoto =>
      'Valgt ud fra billedet. Ret, hvis det ikke passer';

  @override
  String get colorLimitHint => 'Op til 3. Den første er hovedfarven';

  @override
  String get seasonLabel => 'Sæson';

  @override
  String get purposeLabel => 'Anledning';

  @override
  String get brandLabel => 'Mærke';

  @override
  String get brandExample => 'f.eks. ZARA';

  @override
  String get materialLabel => 'Materiale';

  @override
  String get patternLabel => 'Mønster';

  @override
  String get tagLabel => 'Tags';

  @override
  String get tagNote => 'Steder, anledninger, hvad som helst';

  @override
  String get washCycleLabel => 'Vaskeinterval';

  @override
  String get washCycleOnHint =>
      'Markeres som ”Skal vaskes”, når det er brugt så mange gange.';

  @override
  String get washCycleOffHint =>
      'Læg det selv i vasketøjskurven, når det skal vaskes.';

  @override
  String get careMethodLabel => 'Vaskemetode';

  @override
  String get careMethodHint =>
      'Følg altid vaskeanvisningen i tøjet. I tvivl? Lad det stå som ikke angivet.';

  @override
  String get purchaseDate => 'Købt';

  @override
  String get saving => 'Gemmer…';

  @override
  String get saveChanges => 'Gem ændringer';

  @override
  String get addItemSubmit => 'Tilføj tøj';

  @override
  String get saveAndAddNext => 'Gem og tilføj mere';

  @override
  String get moreInfoOptional => 'Flere oplysninger (valgfrit)';

  @override
  String get moreInfoSummary =>
      'Mærke · Materiale · Mønster · Tags · Vaskeinterval · Vaskemetode · Købsdato';

  @override
  String get trackByWears => 'Følg antal gange brugt';

  @override
  String get pickPurchaseDate => 'Vælg købsdato';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Klargør billeder… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Fjerner baggrunde og vælger farver';

  @override
  String get saveFailed => 'Kunne ikke gemme. Prøv igen.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj sorteret',
      one: '1 stykke tøj sorteret',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Sorter tøj';

  @override
  String get later => 'Senere';

  @override
  String get saveAndFinish => 'Gem og afslut';

  @override
  String get saveAndNext => 'Gem og gå videre';

  @override
  String get nothingToSort => 'Intet at sortere';

  @override
  String get goBackButton => 'Gå tilbage';

  @override
  String get allSeasons => 'Alle sæsoner';

  @override
  String suggestedSeasons(String seasons) {
    return 'Forslag: $seasons';
  }

  @override
  String get takePhoto => 'Tag et billede';

  @override
  String get chooseFromAlbum => 'Vælg fra album';

  @override
  String get useOriginalPhoto => 'Brug originalbilledet';

  @override
  String get useOriginalPhotoHint =>
      'Viser billedet, som det blev taget, med baggrund';

  @override
  String get removePhoto => 'Fjern billede';

  @override
  String get changeItemPhoto => 'Skift billede af tøjet';

  @override
  String get addItemPhoto => 'Tilføj billede af tøjet';

  @override
  String get addPhotoHint => 'Tilføj et billede, så vælger vi farverne';

  @override
  String get analyzingPhoto => 'Analyserer billedet…';

  @override
  String removeTagLabel(String tag) {
    return 'Fjern tagget $tag';
  }

  @override
  String get tagExample => 'f.eks. sort, sommer';

  @override
  String get addTag => 'Tilføj tag';

  @override
  String attachTagLabel(String tag) {
    return 'Tilføj tagget $tag';
  }

  @override
  String get wearCount => 'Gange brugt';

  @override
  String get decreaseWearCount => 'Færre gange brugt';

  @override
  String get increaseWearCount => 'Flere gange brugt';

  @override
  String itemUnarchived(String name) {
    return '$name er tilbage i garderoben';
  }

  @override
  String get unarchiveFailed =>
      'Tøjet kunne ikke flyttes tilbage til garderoben. Prøv igen.';

  @override
  String get archiveTitle => 'Arkiv';

  @override
  String get archiveLoadFailed => 'Arkivet kunne ikke indlæses';

  @override
  String get archiveIntro =>
      'Arkiveret tøj vises ikke i garderoben, statistikken på forsiden eller vasketøjskurven.\nBrugs- og vaskehistorikken bevares.';

  @override
  String get archiveEmpty => 'Intet arkiveret tøj';

  @override
  String archivedOn(String date) {
    return 'Arkiveret $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Brugt $n gange i alt',
      one: 'Brugt 1 gang i alt',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Vis $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Flyt $name tilbage til garderoben';
  }

  @override
  String get unarchiveShort => 'Tag frem';

  @override
  String get homeLoadFailed => 'Garderoben kunne ikke indlæses';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Dagens garderobe';

  @override
  String get laundryLoadFailed => 'Vasketøjskurven kunne ikke indlæses';

  @override
  String get laundryBasket => 'Vasketøjskurv';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n venter',
      one: '1 venter',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n flere';
  }

  @override
  String get openLaundry => 'Åbn vask ›';

  @override
  String expertTip(String tip) {
    return 'Eksperttip: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Kurven er tom. Hold fingeren på tøj i garderoben, eller tryk på ”Vasketøjskurv” ved et stykke tøj for at samle det her.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj at sortere',
      one: '1 stykke tøj at sortere',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Tryk for at vælge kategori, farve og sæson';

  @override
  String get statTotal => 'Alt tøj';

  @override
  String get statClean => 'Rent tøj';

  @override
  String get statNeedsCare => 'Skal vaskes';

  @override
  String get logWearFailed => 'Brugen kunne ikke logges. Prøv igen.';

  @override
  String get noLoggableItems => 'Intet tøj at logge';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj logget',
      one: '1 stykke tøj logget',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Fortryd';

  @override
  String get wearLogUndone => 'Logningen er fortrudt';

  @override
  String get itemsLoadFailed => 'Tøjet kunne ikke indlæses';

  @override
  String get todayWearTitle => 'Dagens tøj';

  @override
  String get todayWearEmptyHint =>
      'Tilføj dit tøj, og log, hvad du har på, lige her.';

  @override
  String get todayWearHint =>
      'Tryk på det, du har på, og log det hele på én gang.';

  @override
  String get addFirstItem => 'Tilføj dit første stykke tøj';

  @override
  String get logging => 'Logger…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log $n stk. tøj for i dag',
      one: 'Log 1 stk. tøj for i dag',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Dato og note';

  @override
  String selectItemLabel(String name) {
    return 'Vælg $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Brug logget · $day';
  }

  @override
  String get undoWearFailed => 'Logningen kunne ikke fortrydes. Prøv igen.';

  @override
  String get changeWearDateFailed => 'Datoen kunne ikke ændres. Prøv igen.';

  @override
  String wearDateChanged(String date) {
    return 'Datoen er ændret til $date';
  }

  @override
  String get changeBasketFailed =>
      'Vasketøjskurven kunne ikke opdateres. Prøv igen.';

  @override
  String get removedFromBasket => 'Fjernet fra vasketøjskurven';

  @override
  String get addedToBasket => 'Lagt i vasketøjskurven';

  @override
  String get editNoteFailed => 'Noten kunne ikke redigeres. Prøv igen.';

  @override
  String get noteEdited => 'Noten er opdateret';

  @override
  String get deleteWearFailed => 'Logningen kunne ikke slettes. Prøv igen.';

  @override
  String get wearDeleted => 'Logningen er slettet';

  @override
  String get archiveFailed => 'Tøjet kunne ikke arkiveres. Prøv igen.';

  @override
  String get itemArchived => 'Flyttet til arkivet. Historikken er bevaret';

  @override
  String get itemBackInWardrobe => 'Tilbage i garderoben';

  @override
  String get deleteItemFailed => 'Tøjet kunne ikke slettes. Prøv igen.';

  @override
  String get itemDeleted => 'Tøjet er slettet fra garderoben';

  @override
  String get itemLoadFailed => 'Tøjet kunne ikke indlæses';

  @override
  String get menuEdit => 'Rediger';

  @override
  String get menuUnarchive => 'Flyt tilbage til garderoben';

  @override
  String get menuArchive => 'Arkiver';

  @override
  String get menuDelete => 'Slet';

  @override
  String get logWear => 'Log brug';

  @override
  String get logWearShort => 'Log brug';

  @override
  String get removeFromBasketShort => 'Fjern fra kurven';

  @override
  String get wearHistory => 'Brugshistorik';

  @override
  String get archivedStatus => 'Arkiveret';

  @override
  String get archivedNotice =>
      'Vises ikke i garderoben, statistikken på forsiden eller vasketøjskurven. Brugs- og vaskehistorikken bevares.';

  @override
  String get archiveDialogTitle => 'Vil du arkivere tøjet?';

  @override
  String get archiveDialogBody =>
      'Det vises ikke længere i garderoben, statistikken på forsiden eller vasketøjskurven.\nBilledet og brugs- og vaskehistorikken bevares.\nDu kan altid tage det frem fra arkivet igen.';

  @override
  String get archiveReasonOptional => 'Årsag (valgfrit)';

  @override
  String get archiveConfirm => 'Arkiver';

  @override
  String get deleteWearTitle => 'Vil du slette denne logning?';

  @override
  String get deleteWearBody =>
      'Antal gange brugt og tøjets status justeres også. Det kan ikke fortrydes.';

  @override
  String get delete => 'Slet';

  @override
  String get deleteItemTitle => 'Vil du slette tøjet?';

  @override
  String get deleteItemBody =>
      'Billedet og al brugs- og vaskehistorik slettes.\nDet kan ikke fortrydes.\nBrug ”Arkiver” i stedet, hvis du vil beholde historikken.';

  @override
  String get editNote => 'Rediger note';

  @override
  String get editNoteSubtitle =>
      'Kun noten til denne logning ændres. Antal og status forbliver de samme.';

  @override
  String get editNoteExample => 'f.eks. Udendørs arrangement, lidt for varmt';

  @override
  String get noPhotoHint => 'Intet billede · Tilføj et via Rediger';

  @override
  String get editDate => 'Rediger dato';

  @override
  String get deleteLog => 'Slet logning';

  @override
  String get historyLoadFailed => 'Brugshistorikken kunne ikke indlæses';

  @override
  String get historyEmpty => 'Intet logget endnu.';

  @override
  String get eventWashed => 'Vasket';

  @override
  String get wearLog => 'Brugt';

  @override
  String get manageLog => 'Administrer logning';

  @override
  String get wearsSinceWash => 'Gange brugt siden vask';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Mål: vask efter $n ganges brug',
      one: '• Mål: vask efter 1 gangs brug',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Gange brugt i alt';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Sidst vasket';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj vasket',
      one: '1 stykke tøj vasket',
    );
    return '$_temp0';
  }

  @override
  String get washFailed => 'Tøjet kunne ikke markeres som vasket. Prøv igen.';

  @override
  String get laundryIntro =>
      'Tøj, du har lagt i kurven, eller som skal vaskes.\nVask det efter farve og vaskemetode, og marker det derefter som vasket.';

  @override
  String get washing => 'Markerer som vasket…';

  @override
  String get markSelectedWashed => 'Marker valgte som vasket';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj til vask',
      one: '1 stykke tøj til vask',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Fravælg alle';

  @override
  String get selectAll => 'Vælg alle';

  @override
  String get laundryEmpty => 'Intet at vaske.';

  @override
  String get clearGroup => 'Fravælg gruppe';

  @override
  String get selectGroup => 'Vælg gruppe';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Vis $name, $category · $care, brugt $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo-sikkerhedskopi';

  @override
  String get backupCreating => 'Opretter sikkerhedskopien';

  @override
  String get backupFailed => 'Kunne ikke sikkerhedskopiere';

  @override
  String get backupExportFailed => 'Sikkerhedskopien kunne ikke eksporteres';

  @override
  String get backupCanceled => 'Sikkerhedskopieringen blev annulleret';

  @override
  String get backupExported => 'Sikkerhedskopien er eksporteret';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n billeder blev ikke fundet',
      one: '1 billede blev ikke fundet',
    );
    return 'Sikkerhedskopien er eksporteret · $_temp0';
  }

  @override
  String get restoreCanceled => 'Gendannelsen blev annulleret';

  @override
  String get backupChecking => 'Tjekker sikkerhedskopien';

  @override
  String get restoreUnavailable => 'Kan ikke gendanne';

  @override
  String get restoring => 'Gendanner';

  @override
  String get restoreFailed => 'Kunne ikke gendanne';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items stykker tøj',
      one: '1 stykke tøj',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs logninger',
      one: '1 logning',
    );
    return 'Sikkerhedskopien er gendannet · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Sikkerhedskopien kan ikke læses.\nDen er muligvis beskadiget eller ikke fra Closetimo.';

  @override
  String get backupErrorNewer =>
      'Sikkerhedskopien er lavet med en nyere version af appen.\nOpdater appen, og prøv igen.';

  @override
  String get backupErrorVersion =>
      'Sikkerhedskopiens format understøttes ikke.';

  @override
  String get backupErrorStorage =>
      'Der er ikke nok lagerplads.\nFrigør plads, og prøv igen.';

  @override
  String get backupErrorIo => 'Filen kunne ikke behandles.\nPrøv igen senere.';

  @override
  String get backupErrorUnknown => 'Noget gik galt.\nPrøv igen senere.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nDine eksisterende data er ikke ændret.';
  }

  @override
  String get restoreDialogTitle => 'Vil du gendanne fra sikkerhedskopi?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Sikkerhedskopi: $created\nTøj: $items · Logninger: $logs · Billeder: $photos\n\nDin nuværende garderobe (tøj: $currentItems · logninger: $currentLogs)\nslettes og erstattes af sikkerhedskopien.\nDet kan ikke fortrydes.';
  }

  @override
  String get restore => 'Gendan';

  @override
  String get browserOpenFailed =>
      'Browseren kunne ikke åbnes. Prøv igen senere.';

  @override
  String get settingsLoadFailed => 'Indstillingerne kunne ikke indlæses';

  @override
  String get settingsIntro => 'Gør appen til din egen.';

  @override
  String get manageItemsSection => 'Administrer tøj';

  @override
  String get manageTags => 'Administrer tags';

  @override
  String get dataSection => 'Data';

  @override
  String get dataSectionCaption =>
      'Sikkerhedskopier gemmes kun der, hvor du vælger (Filer, iCloud Drive, Google Drive osv.). De indeholder dine billeder af tøjet og din historik.';

  @override
  String get backupData => 'Sikkerhedskopier data';

  @override
  String get restoreFromBackup => 'Gendan fra sikkerhedskopi';

  @override
  String get otherSection => 'Andet';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get appInfo => 'Appversion';

  @override
  String get photoAnalysisSection => 'Billedanalyse';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Billederne analyseres kun på denne enhed og forlader den aldrig. Google ML Kit kan sende diagnostiske oplysninger (f.eks. enhedsmodel og ydelsesdata) til Google. Resultaterne er kun forslag, som du altid kan ændre.';

  @override
  String get photoAnalysisCaption =>
      'Billederne analyseres kun på denne enhed og sendes aldrig nogen steder hen. Resultaterne er kun forslag, som du altid kan ændre.';

  @override
  String get suggestPhotoColors => 'Foreslå farver ud fra billeder';

  @override
  String get alwaysOn => 'Altid slået til';

  @override
  String get autoRemoveBackground => 'Fjern billedbaggrunde';

  @override
  String get onDeviceAi => 'Detaljeret AI-analyse på enheden';

  @override
  String get onDeviceAiPreparing =>
      'Detaljeret AI-analyse på enheden (klargør model)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Slå Apple Intelligence til for at bruge dette';

  @override
  String get curatorInitial => 'M';

  @override
  String get curatorName => 'Min garderobe';

  @override
  String get curatorSinceToday => 'Lige begyndt med Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Med Closetimo i $n måneder',
      one: 'Med Closetimo i 1 måned',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Påmindelsen kunne ikke ændres. Prøv igen.';

  @override
  String get notificationsDeniedTitle => 'Notifikationer er slået fra';

  @override
  String get notificationsDeniedBody =>
      'Tillad notifikationer for Closetimo i telefonens indstillinger, og slå derefter dette til igen.';

  @override
  String get close => 'Luk';

  @override
  String get openSettings => 'Åbn indstillinger';

  @override
  String get openSettingsFailed => 'Telefonens indstillinger kunne ikke åbnes.';

  @override
  String get remindersSection => 'Påmindelser';

  @override
  String get remindersCaption =>
      'Planlægges kun på denne enhed, uden internet.';

  @override
  String get laundryReminder => 'Vaskepåmindelse';

  @override
  String get laundryReminderDescription => 'Når du har tøj til vask';

  @override
  String get weeklyReport => 'Garderobens ugerapport';

  @override
  String get weeklyReportDescription => 'Din uge i tøj, hver søndag';

  @override
  String get unwornReminder => 'Tøj, du ikke har brugt i lang tid';

  @override
  String unwornReminderDescription(int days) {
    return 'Den første lørdag i måneden: tøj, der ikke er brugt i over $days dage';
  }

  @override
  String get reminderTime => 'Tidspunkt for påmindelser';

  @override
  String get reminderTimeHint =>
      'Alle aktive påmindelser sendes på dette tidspunkt.';

  @override
  String get mergeTagsTitle => 'Vil du flette tags?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '”$from” ($fromCount) flettes ind i ”$to” ($toCount). Tøj med begge tags beholder kun det ene.';
  }

  @override
  String get merge => 'Flet';

  @override
  String get changeTagFailed => 'Tagget kunne ikke ændres. Prøv igen.';

  @override
  String tagMerged(String tag) {
    return 'Flettet ind i ”$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Omdøbt til ”$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Vil du slette tagget ”$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tagget fjernes fra $n stykker tøj.',
      one: 'Tagget fjernes fra 1 stykke tøj.',
    );
    return '$_temp0 Tøjet og brugshistorikken bevares.';
  }

  @override
  String get deleteTagConfirm => 'Slet';

  @override
  String get deleteTagFailed => 'Tagget kunne ikke slettes. Prøv igen.';

  @override
  String tagDeleted(String tag) {
    return 'Tagget ”$tag” er slettet';
  }

  @override
  String get tagsLoadFailed => 'Tags kunne ikke indlæses';

  @override
  String get tagManageIntro =>
      'Når du omdøber et tag, opdateres alt tøj, der har det. Findes navnet allerede, flettes de to tags. Dit tøj og din brugshistorik bevares, når du sletter et tag.';

  @override
  String get tagsEmpty =>
      'Ingen tags endnu.\nTilføj dem, når du redigerer tøj, eller vælg flere stykker tøj i garderoben.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj',
      one: '1 stykke tøj',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Omdøb ”$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Slet ”$tag”';
  }

  @override
  String get renameTagTitle => 'Omdøb tag';

  @override
  String get newName => 'Nyt navn';

  @override
  String get change => 'Omdøb';

  @override
  String bucketAll(String bucket) {
    return 'Alle: $bucket';
  }

  @override
  String get readyToWear => 'Klar til brug';

  @override
  String seasonItems(String season) {
    return 'Sæson: $season';
  }

  @override
  String get all => 'Alle';

  @override
  String get noTagToRemove => 'Intet af tøjet havde tagget';

  @override
  String get tagAlreadyAttached => 'Alt tøjet har det allerede';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj',
      one: '1 stykke tøj',
    );
    return 'Tagget $tag er fjernet fra $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj',
      one: '1 stykke tøj',
    );
    return 'Tagget $tag er føjet til $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Rediger tags for $n stykker tøj',
      one: 'Rediger tags for 1 stykke tøj',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tags, der skal tilføjes';

  @override
  String get newTagHint => 'Nyt tag (f.eks. sort, sommer)';

  @override
  String get attach => 'Tilføj';

  @override
  String get attachExistingTags => 'Tilføj et tag, du har brugt';

  @override
  String get detachFromSelected => 'Fjern fra valgt tøj';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj',
      one: '1 stykke tøj',
    );
    return 'Fjern tagget $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Dit tøj og din brugshistorik bevares, når du fjerner et tag.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Behandler $n stykker tøj…',
      one: 'Behandler 1 stykke tøj…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return '$n valgt';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filter: $summary';
  }

  @override
  String get resetSelection => 'Fravælg';

  @override
  String get exitSelection => 'Afslut valg';

  @override
  String get actionFailed => 'Handlingen kunne ikke fuldføres. Prøv igen.';

  @override
  String get logWearFailedKeepSelection =>
      'Brugen kunne ikke logges. Dit valg er uændret.';

  @override
  String skippedItems(int n) {
    return ' ($n sprunget over)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj logget',
      one: '1 stykke tøj logget',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Tøjet kunne ikke lægges i vasketøjskurven. Prøv igen.';

  @override
  String get allInBasketAlready => 'Det hele ligger allerede i vasketøjskurven';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj lagt i vasketøjskurven',
      one: '1 stykke tøj lagt i vasketøjskurven',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Intet tøj matcher.';

  @override
  String get wardrobeEmpty =>
      'Intet tøj endnu.\nTryk på + øverst for at tilføje det første.';

  @override
  String get myWardrobe => 'Min garderobe';

  @override
  String get wardrobeIntro =>
      'Din samling, ordnet efter hvor rent tøjet er, og hvor ofte du bruger det.';

  @override
  String get wardrobeLoadFailed => 'Garderoben kunne ikke indlæses';

  @override
  String get addToBasketShort => 'Læg til vask';

  @override
  String get detailFilter => 'Filtre';

  @override
  String get detailFilterHint =>
      'Tøj vises, hvis det matcher mindst ét valg i en række og alle de rækker, du bruger.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vis $n stykker tøj',
      one: 'Vis 1 stykke tøj',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n resultater',
      one: '1 resultat',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Nulstil filtre';

  @override
  String get todayWearLogged => 'Dagens brug er logget';

  @override
  String quickActionsLabel(String name) {
    return 'Hurtige handlinger for $name';
  }

  @override
  String get removeFromBasket => 'Fjern fra vasketøjskurven';

  @override
  String get addToBasket => 'Læg i vasketøjskurven';

  @override
  String get findByTag => 'Filtrer efter tag';

  @override
  String get findByTagHint =>
      'Viser tøj med mindst ét af de valgte tags. Virker sammen med filtrene for kategori og anledning.';

  @override
  String get showAll => 'Vis alle';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Anvend $n tags',
      one: 'Anvend 1 tag',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtre, $n aktive',
      one: 'Filtre, 1 aktivt',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Tøj med sæsonen $season eller uden angivet sæson.';
  }

  @override
  String get readyFilterHint =>
      'Tøj, der ikke skal vaskes endnu og ikke ligger i vasketøjskurven. Det er baseret på dine logninger, så tjek selv tøjets faktiske stand.';

  @override
  String get searchHint => 'Søg på navn, farve, mærke, tag';

  @override
  String get clearSearch => 'Ryd søgning';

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
  String get sortRecentShort => 'Senest brugt';

  @override
  String get sortMostWornShort => 'Mest brugt';

  @override
  String get sortStatus => 'Sortering: Status (rent først)';

  @override
  String get sortRecent => 'Sortering: Senest brugt';

  @override
  String get sortMostWorn => 'Sortering: Mest brugt';

  @override
  String get sortPicker => 'Vælg sortering';

  @override
  String sortLabel(String sort) {
    return 'Sortering: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Appen kunne ikke startes.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Skjorte eller bluse';

  @override
  String get subTypeKnit => 'Strik';

  @override
  String get subTypeSweatshirt => 'Sweatshirt';

  @override
  String get subTypeHoodie => 'Hættetrøje';

  @override
  String get subTypeSleeveless => 'Ærmeløs top';

  @override
  String get subTypePolo => 'Poloshirt';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Habitbukser';

  @override
  String get subTypeCottonPants => 'Chinos';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Nederdel';

  @override
  String get subTypeJogger => 'Joggingbukser';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Frakke';

  @override
  String get subTypePadding => 'Dynejakke';

  @override
  String get subTypeJacket => 'Jakke';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Fritidsjakke';

  @override
  String get subTypeCardigan => 'Cardigan';

  @override
  String get subTypeVest => 'Vest';

  @override
  String get subTypeDress => 'Kjole';

  @override
  String get subTypeJumpsuit => 'Jumpsuit';

  @override
  String get subTypeSneakers => 'Sneakers';

  @override
  String get subTypeDressShoes => 'Pæne sko';

  @override
  String get subTypeBoots => 'Støvler';

  @override
  String get subTypeSandals => 'Sandaler og slippers';

  @override
  String get subTypeLoafers => 'Loafers';

  @override
  String get subTypeBackpack => 'Rygsæk';

  @override
  String get subTypeShoulderBag => 'Skuldertaske';

  @override
  String get subTypeToteBag => 'Totebag';

  @override
  String get subTypeCrossBag => 'Crossbodytaske';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Hat eller hue';

  @override
  String get subTypeScarf => 'Tørklæde';

  @override
  String get subTypeBelt => 'Bælte';

  @override
  String get subTypeGloves => 'Handsker';

  @override
  String get subTypeSocks => 'Strømper';

  @override
  String get subTypeJewelry => 'Smykker';

  @override
  String get subTypeWatch => 'Ur';

  @override
  String get subTypeEyewear => 'Briller og solbriller';

  @override
  String get subTypeTie => 'Slips';

  @override
  String get colorBlack => 'Sort';

  @override
  String get colorWhite => 'Hvid';

  @override
  String get colorGray => 'Grå';

  @override
  String get colorIvory => 'Elfenben';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Brun';

  @override
  String get colorNavy => 'Marineblå';

  @override
  String get colorBlue => 'Blå';

  @override
  String get colorSkyblue => 'Lyseblå';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Grøn';

  @override
  String get colorKhaki => 'Khaki';

  @override
  String get colorRed => 'Rød';

  @override
  String get colorBurgundy => 'Bordeaux';

  @override
  String get colorPink => 'Lyserød';

  @override
  String get colorPurple => 'Lilla';

  @override
  String get colorYellow => 'Gul';

  @override
  String get colorOrange => 'Orange';

  @override
  String get materialCotton => 'Bomuld';

  @override
  String get materialWool => 'Uld eller strik';

  @override
  String get materialCashmere => 'Kashmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Læder';

  @override
  String get materialLinen => 'Hør';

  @override
  String get materialSilk => 'Silke';

  @override
  String get materialSynthetic => 'Teknisk eller syntetisk';

  @override
  String get patternSolid => 'Ensfarvet';

  @override
  String get patternStripe => 'Stribet';

  @override
  String get patternCheck => 'Ternet';

  @override
  String get patternDot => 'Prikket';

  @override
  String get patternGraphic => 'Print eller logo';

  @override
  String get patternFloral => 'Blomstret';

  @override
  String get categoryOuter => 'Overtøj';

  @override
  String get categoryTop => 'Overdele';

  @override
  String get categoryBottom => 'Underdele';

  @override
  String get categoryOnepiece => 'Kjoler';

  @override
  String get categoryShoes => 'Sko';

  @override
  String get categoryBag => 'Tasker';

  @override
  String get categoryAccessory => 'Accessories';

  @override
  String get categoryActivewear => 'Træningstøj';

  @override
  String get categoryEtc => 'Andet';

  @override
  String get categoryUncategorized => 'Uden kategori';

  @override
  String get bucketOthers => 'Alt andet';

  @override
  String get seasonSpring => 'Forår';

  @override
  String get seasonSummer => 'Sommer';

  @override
  String get seasonAutumn => 'Efterår';

  @override
  String get seasonWinter => 'Vinter';

  @override
  String get archiveReasonNone => 'Ingen årsag';

  @override
  String get archiveReasonSeasonal => 'Uden for sæson';

  @override
  String get archiveReasonNoLongerOwned => 'Ejer det ikke længere';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Hverdag';

  @override
  String get purposeWork => 'Arbejde';

  @override
  String get purposeOuting => 'I byen';

  @override
  String get purposeFormal => 'Formelt';

  @override
  String get purposeTravel => 'Rejse';

  @override
  String get purposeHome => 'Hjemme';

  @override
  String get careDryClean => 'Kemisk rens';

  @override
  String get careMachine => 'Maskinvask';

  @override
  String get careHandWash => 'Håndvask';

  @override
  String get careUnspecified => 'Ikke angivet';

  @override
  String get washGroupHandCare => 'Håndvask eller kemisk rens';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Hvidt og lyst';

  @override
  String get washGroupDark => 'Mørkt og kulørt';

  @override
  String get washGroupUnsorted => 'Ingen farve angivet';

  @override
  String get untitledItem => 'Tøj uden navn';

  @override
  String get autoNameGenericItem => 'Tøj';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Godmorgen';

  @override
  String get greetingAfternoon => 'God eftermiddag';

  @override
  String get greetingEvening => 'Godaften';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'for $n dage siden',
      one: 'for 1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Tid til at vaske tøj';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj venter på at blive vasket.',
      one: '1 stykke tøj venter på at blive vasket.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Ugens garderoberapport';

  @override
  String get reminderWeeklyEmptyBody =>
      'Intet logget i denne uge endnu. Begynd med det, du har på i dag.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Tøj brugt i denne uge: $items, gange brugt i alt: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Noget af dit tøj savner dig';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stykker tøj er',
      one: '1 stykke tøj er',
    );
    return '$_temp0 ikke blevet brugt i over $days dage. Hvorfor ikke kigge på det igen?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a eller $b';
  }

  @override
  String filterColors(String values) {
    return 'Farve: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Sæson: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Anledning: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tags: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Søgning: ”$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo bruger kameraet til at fotografere dit tøj og føje det til din garderobe. Billederne gemmes kun på denne enhed.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo skal have adgang til dine billeder, så du kan føje billeder af dit tøj til garderoben. De billeder, du vælger, gemmes kun på denne enhed.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-shirt,tshirt,t-shirts,tee;shirt=skjorte,skjorter,*skjorte,*skjorter,bluse,bluser,*bluse,*bluser;knit=strik,striktrøje,strikket trøje,striksweater,sweater,uldtrøje,uldsweater,rullekrave,trøje,trøjer,pullover;sweatshirt=sweatshirt,sweatshirts,crewneck;hoodie=hoodie,hoodies,hættetrøje,hættetrøjer;sleeveless=tanktop,tank top,ærmeløs,ærmeløst,undertrøje,stroptop,top;polo=polo,poloshirt,polotrøje;jeans=jeans,*jeans,cowboybukser;slacks=habitbukser,pæne bukser,bukser;cotton_pants=chinos,bomuldsbukser;shorts=shorts,*shorts,korte bukser;skirt=nederdel,nederdele,*nederdel,skørt;jogger=joggingbukser,træningsbukser,sweatpants,joggers;leggings=leggings,tights,træningstights;coat=frakke,frakker,*frakke,*frakker,trenchcoat,kåbe,*kåbe;padding=dynejakke,dynejakker,dunjakke,vinterjakke,pufferjakke,parka;jacket=jakke,jakker,*jakke,*jakker,anorak;blazer=blazer,blazere,habitjakke;jumper=bomberjakke,flyverjakke,bomber,fritidsjakke,windbreaker;cardigan=cardigan,cardigans,strikcardigan;vest=vest,veste,*vest;dress=kjole,kjoler,*kjole,*kjoler;jumpsuit=jumpsuit,buksedragt,heldragt,overalls;sneakers=sneakers,sneaker,kondisko,løbesko,gummisko;dress_shoes=pæne sko,højhælede,stiletter,pumps,laksko;boots=støvler,*støvler,støvle,støvletter,boots;sandals=sandaler,sandal,slippers,klipklapper,klip-klapper,badesandaler;loafers=loafers,loafer,mokkasiner;backpack=rygsæk,rygsække,*rygsæk;shoulder_bag=skuldertaske,håndtaske;tote_bag=mulepose,muleposer,stofpose,totebag,tote bag,shopper;cross_bag=crossbody,crossbodytaske,crossover taske;clutch=clutch,aftentaske;hat=hat,hatte,*hat,hue,huer,*hue,kasket,kasketter,bøllehat;scarf=tørklæde,tørklæder,*tørklæde,halstørklæde,sjal;belt=bælte,bælter,*bælte;gloves=handsker,*handsker,handske,vanter,*vanter,luffer;socks=strømper,*strømper,strømpe,sokker,*sokker,strømpebukser;jewelry=smykke,smykker,halskæde,armbånd,øreringe,*øreringe,guldring,sølvring,ring,ringe,ørering,halskæder;watch=ur,ure,armbåndsur;eyewear=briller,*briller,solbriller;tie=slips,*slips,butterfly';

  @override
  String get nameKeywordsColors =>
      'black=sort,sorte,kulsort,kulsorte;white=hvid,hvidt,hvide,kridhvid,kridhvide;gray=grå,gråt,*grå,*gråt,koks,antracit;ivory=elfenben,elfenbenshvid,råhvid,råhvidt,råhvide,knækket hvid,offwhite,off-white,creme;beige=beige,sand,sandfarvet,sandfarvede,havre;camel=camel,kamel,kamelfarvet;brown=brun,brunt,brune,*brun,*brunt,*brune;navy=marineblå,marineblåt,marine,mørkeblå,mørkeblåt,navy;blue=blå,blåt,koboltblå,kongeblå;skyblue=lyseblå,lyseblåt,himmelblå,babyblå;denim=denim,denimblå;green=grøn,grønt,grønne,mørkegrøn,mørkegrønt,mørkegrønne,lysegrøn,lysegrønne,lysegrønt;khaki=khaki,kaki,oliven,olivengrøn,olivengrønt,olivengrønne,armygrøn;red=rød,rødt,røde,knaldrød,knaldrøde;burgundy=bordeaux,vinrød,vinrødt,vinrøde,burgundy,mørkerød,mørkerødt,mørkerøde;pink=lyserød,lyserødt,lyserøde,pink,rosa;purple=lilla,*lilla,violet,lavendel;yellow=gul,gult,gule,*gul,*gult,*gule,sennep;orange=orange,abrikos';

  @override
  String get nameKeywordsMaterials =>
      'cotton=bomuld,*bomuld,bomuldsskjorte,bomuldsbukser,bomuldsbluse;wool=uld,lammeuld,merino,merinould,uldtrøje,uldsweater,uldfrakke,uldsokker,strik,strikket,strikkede;cashmere=kashmir,cashmere,kashmirsweater,cashmeresweater;denim=denim,cowboystof,denimjakke,cowboyjakke,denimskjorte;leather=læder,skind,ruskind,læderjakke,skindjakke,læderbukser;linen=hør,hørskjorte,hørbukser,hørkjole,linned;silk=silke,satin,silkebluse,silkeskjorte,silkekjole;synthetic=syntetisk,polyester,nylon,fleece,gore-tex,fleecetrøje';

  @override
  String get nameKeywordsPatterns =>
      'solid=ensfarvet,ensfarvede;stripe=stribet,stribede,*stribet,*stribede,striber;check=ternet,ternede,*ternet,*ternede,tern,skotskternet,gingham;dot=prikket,prikkede,prikker;graphic=print,logo,tryk,grafisk;floral=blomstret,blomstrede,*blomstret,blomster';

  @override
  String get laundryTip1 =>
      'Vask hør i koldt vand for at beskytte naturfibrene.';

  @override
  String get laundryTip2 =>
      'Vask kashmirstrik i hånden, og tør det derefter fladt i skyggen.';

  @override
  String get laundryTip3 =>
      'Vend dine jeans på vrangen, og vask dem koldt, så falmer de langsommere.';

  @override
  String get laundryTip4 =>
      'Silkebluser har bedst af et mildt vaskemiddel og håndvask.';

  @override
  String get laundryTip5 =>
      'Sorter mørkt tøj efter farve, og vask det for sig selv første gang.';

  @override
  String get laundryTip6 =>
      'Få uldfrakker renset, når sæsonen er slut, og opbevar dem et luftigt sted.';

  @override
  String get laundryTip7 =>
      'Hvide T-shirts kan holde sig hvide længere, hvis de tørrer kort i solen.';

  @override
  String get laundryTip8 =>
      'Vask tykke tekstiler som håndklæder og sengetøj for sig for at mindske friktionen.';

  @override
  String get laundryTip9 =>
      'En lidt kortere centrifugering er mere skånsom mod tøjet.';

  @override
  String get laundryTip10 =>
      'Luft tøjet i 30 minutter, før du lægger det på plads, så lugten ikke sætter sig.';
}
