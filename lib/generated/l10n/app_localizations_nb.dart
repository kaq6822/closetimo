// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get itemDetailTitle => 'Plaggdetaljer';

  @override
  String get editItemTitle => 'Rediger plagg';

  @override
  String get reminderChannelName => 'Garderobepåminnelser';

  @override
  String get reminderChannelDescription =>
      'Påminnelser om vask, ukesrapport og plagg du ikke har brukt på lenge';

  @override
  String get errorDataSafeRetry =>
      'De lagrede dataene dine er trygge. Prøv igjen.';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get navHome => 'Hjem';

  @override
  String get navWardrobe => 'Garderobe';

  @override
  String get navLaundry => 'Vask';

  @override
  String get settingsTitle => 'Innstillinger';

  @override
  String colorSwatchLabel(String color) {
    return 'Farge: $color';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get statusClean => 'Rent';

  @override
  String get statusNeedsWash => 'Må vaskes';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Tilbake';

  @override
  String get addItemAction => 'Legg til plagg';

  @override
  String get wearDate => 'Dato for bruk';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Brukt: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Loggfør de $n valgte plaggene på samme dato.',
      one: 'Loggfør det valgte plagget på denne datoen.',
    );
    return '$_temp0 Du kan la notatet stå tomt.';
  }

  @override
  String get wearSheetSingleHint =>
      'Skriv et kort notat hvis du vil, eller la feltet stå tomt.';

  @override
  String get wearNoteExample => 'f.eks. Møte på kontoret, litt for varmt';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Loggfør $n plagg',
      one: 'Loggfør 1 plagg',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Loggfør';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get pickDate => 'Velg dato';

  @override
  String get itemNotFound => 'Fant ikke plagget';

  @override
  String get photoLoadFailed =>
      'Kunne ikke laste inn bildet. Sjekk tilgangen til bilder.';

  @override
  String get photoAddFailed => 'Kunne ikke legge til bildene. Prøv igjen.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg er lagt til.',
      one: '1 plagg er lagt til.',
    );
    return '$_temp0 Vil du sortere ett om gangen?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg er lagt til.',
      one: '1 plagg er lagt til.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed bilder kunne ikke legges til',
      one: '1 bilde kunne ikke legges til',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Vil du avslutte uten å lagre?';

  @override
  String get discardFormBody => 'Det du har fylt inn så langt, går tapt.';

  @override
  String get keepEditing => 'Fortsett å redigere';

  @override
  String get discard => 'Avslutt';

  @override
  String get editFailed => 'Kunne ikke lagre endringene. Prøv igjen.';

  @override
  String get addFailed => 'Kunne ikke legge til plagget. Prøv igjen.';

  @override
  String get itemUpdated => 'Plagget er oppdatert';

  @override
  String get savedAddNext => 'Lagret. Legg til neste plagg';

  @override
  String get itemAdded => 'Lagt til i garderoben';

  @override
  String get required => 'Påkrevd';

  @override
  String get nameOrPhotoHint => 'Det holder med et navn eller et bilde';

  @override
  String autoNameHint(String name) {
    return 'La feltet stå tomt for å lagre som «$name»';
  }

  @override
  String get editItemSubtitle => 'Rediger plagg';

  @override
  String get newItemSubtitle => 'Nytt plagg';

  @override
  String get save => 'Lagre';

  @override
  String get addMultiplePhotos => 'Legg til flere samtidig';

  @override
  String get itemNameLabel => 'Navn';

  @override
  String get itemNameExample => 'f.eks. Beige ullkåpe';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get optional => 'Valgfritt';

  @override
  String get subTypeLabel => 'Type';

  @override
  String get categoryHint => 'Usikker? Du kan la plagget stå uten kategori.';

  @override
  String get colorLabel => 'Farge';

  @override
  String get pickedFromPhoto =>
      'Valgt ut fra bildet. Endre hvis det ikke stemmer';

  @override
  String get colorLimitHint => 'Opptil 3. Den første er hovedfargen';

  @override
  String get seasonLabel => 'Sesong';

  @override
  String get purposeLabel => 'Anledning';

  @override
  String get brandLabel => 'Merke';

  @override
  String get brandExample => 'f.eks. ZARA';

  @override
  String get materialLabel => 'Materiale';

  @override
  String get patternLabel => 'Mønster';

  @override
  String get tagLabel => 'Tagger';

  @override
  String get tagNote => 'Steder, anledninger, hva som helst';

  @override
  String get washCycleLabel => 'Vaskeintervall';

  @override
  String get washCycleOnHint =>
      'Merkes som «Må vaskes» når det er brukt så mange ganger.';

  @override
  String get washCycleOffHint =>
      'Legg det i vaskekurven selv når det må vaskes.';

  @override
  String get careMethodLabel => 'Vaskemetode';

  @override
  String get careMethodHint =>
      'Følg alltid vaskeanvisningen i plagget. Usikker? La det stå som ikke angitt.';

  @override
  String get purchaseDate => 'Kjøpt';

  @override
  String get saving => 'Lagrer…';

  @override
  String get saveChanges => 'Lagre endringer';

  @override
  String get addItemSubmit => 'Legg til plagg';

  @override
  String get saveAndAddNext => 'Lagre og legg til et til';

  @override
  String get moreInfoOptional => 'Flere detaljer (valgfritt)';

  @override
  String get moreInfoSummary =>
      'Merke · Materiale · Mønster · Tagger · Vaskeintervall · Vaskemetode · Kjøpsdato';

  @override
  String get trackByWears => 'Følg antall ganger brukt';

  @override
  String get pickPurchaseDate => 'Velg kjøpsdato';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Klargjør bilder… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Fjerner bakgrunner og velger farger';

  @override
  String get saveFailed => 'Kunne ikke lagre. Prøv igjen.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg sortert',
      one: '1 plagg sortert',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Sorter plagg';

  @override
  String get later => 'Senere';

  @override
  String get saveAndFinish => 'Lagre og avslutt';

  @override
  String get saveAndNext => 'Lagre og gå videre';

  @override
  String get nothingToSort => 'Ingenting å sortere';

  @override
  String get goBackButton => 'Gå tilbake';

  @override
  String get allSeasons => 'Alle sesonger';

  @override
  String suggestedSeasons(String seasons) {
    return 'Forslag: $seasons';
  }

  @override
  String get takePhoto => 'Ta et bilde';

  @override
  String get chooseFromAlbum => 'Velg fra album';

  @override
  String get useOriginalPhoto => 'Bruk originalbildet';

  @override
  String get useOriginalPhotoHint =>
      'Viser bildet slik det ble tatt, med bakgrunn';

  @override
  String get removePhoto => 'Fjern bilde';

  @override
  String get changeItemPhoto => 'Bytt bilde av plagget';

  @override
  String get addItemPhoto => 'Legg til bilde av plagget';

  @override
  String get addPhotoHint => 'Legg til et bilde, så velger vi fargene';

  @override
  String get analyzingPhoto => 'Analyserer bildet…';

  @override
  String removeTagLabel(String tag) {
    return 'Fjern taggen $tag';
  }

  @override
  String get tagExample => 'f.eks. svart, sommer';

  @override
  String get addTag => 'Legg til tagg';

  @override
  String attachTagLabel(String tag) {
    return 'Legg til taggen $tag';
  }

  @override
  String get wearCount => 'Ganger brukt';

  @override
  String get decreaseWearCount => 'Færre ganger brukt';

  @override
  String get increaseWearCount => 'Flere ganger brukt';

  @override
  String itemUnarchived(String name) {
    return '$name er tilbake i garderoben';
  }

  @override
  String get unarchiveFailed =>
      'Kunne ikke flytte plagget tilbake til garderoben. Prøv igjen.';

  @override
  String get archiveTitle => 'Arkiv';

  @override
  String get archiveLoadFailed => 'Kunne ikke laste inn arkivet';

  @override
  String get archiveIntro =>
      'Arkiverte plagg vises ikke i garderoben, statistikken på hjemskjermen eller vaskekurven.\nBruks- og vaskehistorikken beholdes.';

  @override
  String get archiveEmpty => 'Ingen arkiverte plagg';

  @override
  String archivedOn(String date) {
    return 'Arkivert $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Brukt $n ganger totalt',
      one: 'Brukt 1 gang totalt',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Vis $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Flytt $name tilbake til garderoben';
  }

  @override
  String get unarchiveShort => 'Ta frem';

  @override
  String get homeLoadFailed => 'Kunne ikke laste inn garderoben';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Dagens garderobe';

  @override
  String get laundryLoadFailed => 'Kunne ikke laste inn vaskekurven';

  @override
  String get laundryBasket => 'Vaskekurv';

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
    return '+$n til';
  }

  @override
  String get openLaundry => 'Åpne vask ›';

  @override
  String expertTip(String tip) {
    return 'Eksperttips: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Kurven er tom. Hold inne plagg i garderoben, eller trykk på «Vaskekurv» på et plagg, for å samle dem her.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg å sortere',
      one: '1 plagg å sortere',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Trykk for å velge kategori, farge og sesong';

  @override
  String get statTotal => 'Alle plagg';

  @override
  String get statClean => 'Rene plagg';

  @override
  String get statNeedsCare => 'Må vaskes';

  @override
  String get logWearFailed => 'Kunne ikke loggføre bruken. Prøv igjen.';

  @override
  String get noLoggableItems => 'Ingen plagg å loggføre';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg loggført',
      one: '1 plagg loggført',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Angre';

  @override
  String get wearLogUndone => 'Loggføringen er angret';

  @override
  String get itemsLoadFailed => 'Kunne ikke laste inn plaggene';

  @override
  String get todayWearTitle => 'Dagens klær';

  @override
  String get todayWearEmptyHint =>
      'Legg til klærne dine og loggfør det du har på deg, rett her.';

  @override
  String get todayWearHint =>
      'Trykk på det du har på deg, og loggfør alt på én gang.';

  @override
  String get addFirstItem => 'Legg til ditt første plagg';

  @override
  String get logging => 'Loggfører…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Loggfør $n plagg for i dag',
      one: 'Loggfør 1 plagg for i dag',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Dato og notat';

  @override
  String selectItemLabel(String name) {
    return 'Velg $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Bruk loggført · $day';
  }

  @override
  String get undoWearFailed => 'Kunne ikke angre loggføringen. Prøv igjen.';

  @override
  String get changeWearDateFailed => 'Kunne ikke endre datoen. Prøv igjen.';

  @override
  String wearDateChanged(String date) {
    return 'Datoen er endret til $date';
  }

  @override
  String get changeBasketFailed =>
      'Kunne ikke oppdatere vaskekurven. Prøv igjen.';

  @override
  String get removedFromBasket => 'Fjernet fra vaskekurven';

  @override
  String get addedToBasket => 'Lagt i vaskekurven';

  @override
  String get editNoteFailed => 'Kunne ikke redigere notatet. Prøv igjen.';

  @override
  String get noteEdited => 'Notatet er oppdatert';

  @override
  String get deleteWearFailed => 'Kunne ikke slette loggføringen. Prøv igjen.';

  @override
  String get wearDeleted => 'Loggføringen er slettet';

  @override
  String get archiveFailed => 'Kunne ikke arkivere plagget. Prøv igjen.';

  @override
  String get itemArchived => 'Flyttet til arkivet. Historikken er beholdt';

  @override
  String get itemBackInWardrobe => 'Tilbake i garderoben';

  @override
  String get deleteItemFailed => 'Kunne ikke slette plagget. Prøv igjen.';

  @override
  String get itemDeleted => 'Plagget er slettet fra garderoben';

  @override
  String get itemLoadFailed => 'Kunne ikke laste inn plagget';

  @override
  String get menuEdit => 'Rediger';

  @override
  String get menuUnarchive => 'Flytt tilbake til garderoben';

  @override
  String get menuArchive => 'Arkiver';

  @override
  String get menuDelete => 'Slett';

  @override
  String get logWear => 'Loggfør bruk';

  @override
  String get logWearShort => 'Loggfør bruk';

  @override
  String get removeFromBasketShort => 'Fjern fra kurven';

  @override
  String get wearHistory => 'Brukshistorikk';

  @override
  String get archivedStatus => 'Arkivert';

  @override
  String get archivedNotice =>
      'Vises ikke i garderoben, statistikken på hjemskjermen eller vaskekurven. Bruks- og vaskehistorikken beholdes.';

  @override
  String get archiveDialogTitle => 'Vil du arkivere plagget?';

  @override
  String get archiveDialogBody =>
      'Det vises ikke lenger i garderoben, statistikken på hjemskjermen eller vaskekurven.\nBildet og bruks- og vaskehistorikken beholdes.\nDu kan når som helst ta det frem fra arkivet igjen.';

  @override
  String get archiveReasonOptional => 'Årsak (valgfritt)';

  @override
  String get archiveConfirm => 'Arkiver';

  @override
  String get deleteWearTitle => 'Vil du slette denne loggføringen?';

  @override
  String get deleteWearBody =>
      'Antall ganger brukt og statusen til plagget justeres også. Dette kan ikke angres.';

  @override
  String get delete => 'Slett';

  @override
  String get deleteItemTitle => 'Vil du slette plagget?';

  @override
  String get deleteItemBody =>
      'Bildet og all bruks- og vaskehistorikk slettes.\nDette kan ikke angres.\nBruk «Arkiver» i stedet hvis du vil beholde historikken.';

  @override
  String get editNote => 'Rediger notat';

  @override
  String get editNoteSubtitle =>
      'Bare notatet for denne loggføringen endres. Antall og status forblir de samme.';

  @override
  String get editNoteExample => 'f.eks. Utendørs arrangement, litt for varmt';

  @override
  String get noPhotoHint => 'Ingen bilde · Legg til et via Rediger';

  @override
  String get editDate => 'Endre dato';

  @override
  String get deleteLog => 'Slett loggføring';

  @override
  String get historyLoadFailed => 'Kunne ikke laste inn brukshistorikken';

  @override
  String get historyEmpty => 'Ingenting loggført ennå.';

  @override
  String get eventWashed => 'Vasket';

  @override
  String get wearLog => 'Brukt';

  @override
  String get manageLog => 'Administrer loggføring';

  @override
  String get wearsSinceWash => 'Ganger brukt siden vask';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Mål: vask etter $n gangers bruk',
      one: '• Mål: vask etter 1 gangs bruk',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Ganger brukt totalt';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Sist vasket';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg vasket',
      one: '1 plagg vasket',
    );
    return '$_temp0';
  }

  @override
  String get washFailed => 'Kunne ikke merke plaggene som vasket. Prøv igjen.';

  @override
  String get laundryIntro =>
      'Plagg du har lagt i kurven, eller som må vaskes.\nVask dem etter farge og vaskemetode, og merk dem deretter som vasket.';

  @override
  String get washing => 'Merker som vasket…';

  @override
  String get markSelectedWashed => 'Merk valgte som vasket';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg til vask',
      one: '1 plagg til vask',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Fjern valg';

  @override
  String get selectAll => 'Velg alle';

  @override
  String get laundryEmpty => 'Ingenting å vaske.';

  @override
  String get clearGroup => 'Fjern valg av gruppe';

  @override
  String get selectGroup => 'Velg gruppe';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Vis $name, $category · $care, brukt $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo-sikkerhetskopi';

  @override
  String get backupCreating => 'Oppretter sikkerhetskopien';

  @override
  String get backupFailed => 'Kunne ikke sikkerhetskopiere';

  @override
  String get backupExportFailed => 'Kunne ikke eksportere sikkerhetskopien';

  @override
  String get backupCanceled => 'Sikkerhetskopieringen ble avbrutt';

  @override
  String get backupExported => 'Sikkerhetskopien er eksportert';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bilder ble ikke funnet',
      one: '1 bilde ble ikke funnet',
    );
    return 'Sikkerhetskopien er eksportert · $_temp0';
  }

  @override
  String get restoreCanceled => 'Gjenopprettingen ble avbrutt';

  @override
  String get backupChecking => 'Sjekker sikkerhetskopien';

  @override
  String get restoreUnavailable => 'Kan ikke gjenopprette';

  @override
  String get restoring => 'Gjenoppretter';

  @override
  String get restoreFailed => 'Kunne ikke gjenopprette';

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
      other: '$logs loggføringer',
      one: '1 loggføring',
    );
    return 'Sikkerhetskopien er gjenopprettet · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Kan ikke lese sikkerhetskopien.\nDen er kanskje skadet eller ikke en sikkerhetskopi fra Closetimo.';

  @override
  String get backupErrorNewer =>
      'Sikkerhetskopien ble laget med en nyere versjon av appen.\nOppdater appen og prøv igjen.';

  @override
  String get backupErrorVersion => 'Formatet på sikkerhetskopien støttes ikke.';

  @override
  String get backupErrorStorage =>
      'Ikke nok lagringsplass.\nFrigjør plass og prøv igjen.';

  @override
  String get backupErrorIo => 'Kunne ikke behandle filen.\nPrøv igjen senere.';

  @override
  String get backupErrorUnknown => 'Noe gikk galt.\nPrøv igjen senere.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nDe eksisterende dataene dine er ikke endret.';
  }

  @override
  String get restoreDialogTitle => 'Vil du gjenopprette fra sikkerhetskopi?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Sikkerhetskopi: $created\nPlagg: $items · Loggføringer: $logs · Bilder: $photos\n\nDen nåværende garderoben (plagg: $currentItems · loggføringer: $currentLogs)\nslettes og erstattes med sikkerhetskopien.\nDette kan ikke angres.';
  }

  @override
  String get restore => 'Gjenopprett';

  @override
  String get browserOpenFailed =>
      'Kunne ikke åpne nettleseren. Prøv igjen senere.';

  @override
  String get settingsLoadFailed => 'Kunne ikke laste inn innstillingene';

  @override
  String get settingsIntro => 'Gjør appen til din egen.';

  @override
  String get manageItemsSection => 'Administrer plagg';

  @override
  String get manageTags => 'Administrer tagger';

  @override
  String get dataSection => 'Data';

  @override
  String get dataSectionCaption =>
      'Sikkerhetskopier lagres bare der du velger (Filer, iCloud Drive, Google Drive osv.). De inneholder bildene av plaggene dine og historikken.';

  @override
  String get backupData => 'Sikkerhetskopier data';

  @override
  String get restoreFromBackup => 'Gjenopprett fra sikkerhetskopi';

  @override
  String get otherSection => 'Annet';

  @override
  String get privacyPolicy => 'Personvernerklæring';

  @override
  String get appInfo => 'Appversjon';

  @override
  String get photoAnalysisSection => 'Bildeanalyse';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Bildene analyseres bare på denne enheten og forlater den aldri. Google ML Kit kan sende diagnostisk informasjon (for eksempel enhetsmodell og ytelsesdata) til Google. Resultatene er bare forslag som du når som helst kan endre.';

  @override
  String get photoAnalysisCaption =>
      'Bildene analyseres bare på denne enheten og sendes aldri noe sted. Resultatene er bare forslag som du når som helst kan endre.';

  @override
  String get suggestPhotoColors => 'Foreslå farger fra bilder';

  @override
  String get alwaysOn => 'Alltid på';

  @override
  String get autoRemoveBackground => 'Fjern bildebakgrunner';

  @override
  String get onDeviceAi => 'Detaljert AI-analyse på enheten';

  @override
  String get onDeviceAiPreparing =>
      'Detaljert AI-analyse på enheten (klargjør modellen)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Slå på Apple Intelligence for å bruke dette';

  @override
  String get curatorInitial => 'M';

  @override
  String get curatorName => 'Min garderobe';

  @override
  String get curatorSinceToday => 'Nettopp begynt med Closetimo';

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
      'Kunne ikke endre påminnelsen. Prøv igjen.';

  @override
  String get notificationsDeniedTitle => 'Varsler er slått av';

  @override
  String get notificationsDeniedBody =>
      'Tillat varsler for Closetimo i telefonens innstillinger, og slå deretter på dette igjen.';

  @override
  String get close => 'Lukk';

  @override
  String get openSettings => 'Åpne innstillinger';

  @override
  String get openSettingsFailed => 'Kunne ikke åpne telefonens innstillinger.';

  @override
  String get remindersSection => 'Påminnelser';

  @override
  String get remindersCaption =>
      'Planlegges bare på denne enheten, uten internett.';

  @override
  String get laundryReminder => 'Vaskepåminnelse';

  @override
  String get laundryReminderDescription => 'Når du har plagg til vask';

  @override
  String get weeklyReport => 'Ukesrapport for garderoben';

  @override
  String get weeklyReportDescription => 'Uken din i klær, hver søndag';

  @override
  String get unwornReminder => 'Plagg du ikke har brukt på lenge';

  @override
  String unwornReminderDescription(int days) {
    return 'Første lørdag i måneden: plagg som ikke er brukt på over $days dager';
  }

  @override
  String get reminderTime => 'Tidspunkt for påminnelser';

  @override
  String get reminderTimeHint =>
      'Alle aktive påminnelser sendes på dette tidspunktet.';

  @override
  String get mergeTagsTitle => 'Vil du slå sammen tagger?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '«$from» ($fromCount) slås sammen med «$to» ($toCount). Plagg med begge taggene beholder bare «$to».';
  }

  @override
  String get merge => 'Slå sammen';

  @override
  String get changeTagFailed => 'Kunne ikke endre taggen. Prøv igjen.';

  @override
  String tagMerged(String tag) {
    return 'Slått sammen med «$tag»';
  }

  @override
  String tagRenamed(String tag) {
    return 'Navnet er endret til «$tag»';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Vil du slette taggen «$tag»?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Taggen fjernes fra $n plagg.',
      one: 'Taggen fjernes fra 1 plagg.',
    );
    return '$_temp0 Klærne og brukshistorikken beholdes.';
  }

  @override
  String get deleteTagConfirm => 'Slett';

  @override
  String get deleteTagFailed => 'Kunne ikke slette taggen. Prøv igjen.';

  @override
  String tagDeleted(String tag) {
    return 'Taggen «$tag» er slettet';
  }

  @override
  String get tagsLoadFailed => 'Kunne ikke laste inn taggene';

  @override
  String get tagManageIntro =>
      'Når du gir en tagg nytt navn, oppdateres alle plagg som har den. Finnes navnet fra før, slås de to taggene sammen. Klærne og brukshistorikken beholdes når du sletter en tagg.';

  @override
  String get tagsEmpty =>
      'Ingen tagger ennå.\nLegg dem til når du redigerer et plagg, eller velg flere plagg i garderoben.';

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
    return 'Gi «$tag» nytt navn';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Slett «$tag»';
  }

  @override
  String get renameTagTitle => 'Gi taggen nytt navn';

  @override
  String get newName => 'Nytt navn';

  @override
  String get change => 'Endre';

  @override
  String bucketAll(String bucket) {
    return 'Alle: $bucket';
  }

  @override
  String get readyToWear => 'Klar til bruk';

  @override
  String seasonItems(String season) {
    return 'Sesong: $season';
  }

  @override
  String get all => 'Alle';

  @override
  String get noTagToRemove => 'Ingen av plaggene hadde taggen';

  @override
  String get tagAlreadyAttached => 'Alle plaggene har den allerede';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return 'Taggen $tag er fjernet fra $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return 'Taggen $tag er lagt til på $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Rediger tagger for $n plagg',
      one: 'Rediger tagger for 1 plagg',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tagger som skal legges til';

  @override
  String get newTagHint => 'Ny tagg (f.eks. svart, sommer)';

  @override
  String get attach => 'Legg til';

  @override
  String get attachExistingTags => 'Legg til en tagg du har brukt';

  @override
  String get detachFromSelected => 'Fjern fra valgte plagg';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg',
      one: '1 plagg',
    );
    return 'Fjern taggen $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Klærne og brukshistorikken beholdes når du fjerner en tagg.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Behandler $n plagg…',
      one: 'Behandler 1 plagg…',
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
  String get resetSelection => 'Fjern valg';

  @override
  String get exitSelection => 'Avslutt valg';

  @override
  String get actionFailed => 'Kunne ikke fullføre handlingen. Prøv igjen.';

  @override
  String get logWearFailedKeepSelection =>
      'Kunne ikke loggføre bruken. Valget ditt er uendret.';

  @override
  String skippedItems(int n) {
    return ' ($n hoppet over)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg loggført',
      one: '1 plagg loggført',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Kunne ikke legge til i vaskekurven. Prøv igjen.';

  @override
  String get allInBasketAlready => 'Alle ligger allerede i vaskekurven';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg lagt i vaskekurven',
      one: '1 plagg lagt i vaskekurven',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Ingen plagg passer til søket.';

  @override
  String get wardrobeEmpty =>
      'Ingen plagg ennå.\nTrykk på + øverst for å legge til det første.';

  @override
  String get myWardrobe => 'Min garderobe';

  @override
  String get wardrobeIntro =>
      'Samlingen din, ordnet etter hvor rene plaggene er og hvor ofte du bruker dem.';

  @override
  String get wardrobeLoadFailed => 'Kunne ikke laste inn garderoben';

  @override
  String get addToBasketShort => 'Legg i kurven';

  @override
  String get detailFilter => 'Filtre';

  @override
  String get detailFilterHint =>
      'Plagg vises hvis de passer med minst ett valg i en rad, og med alle radene du bruker.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vis $n plagg',
      one: 'Vis 1 plagg',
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
  String get resetFilters => 'Nullstill filtre';

  @override
  String get todayWearLogged => 'Dagens bruk er loggført';

  @override
  String quickActionsLabel(String name) {
    return 'Hurtighandlinger for $name';
  }

  @override
  String get removeFromBasket => 'Fjern fra vaskekurven';

  @override
  String get addToBasket => 'Legg i vaskekurven';

  @override
  String get findByTag => 'Filtrer etter tagg';

  @override
  String get findByTagHint =>
      'Viser plagg med minst én av de valgte taggene. Fungerer sammen med filtrene for kategori og anledning.';

  @override
  String get showAll => 'Vis alle';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bruk $n tagger',
      one: 'Bruk 1 tagg',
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
    return 'Plagg med sesongen $season, eller uten angitt sesong.';
  }

  @override
  String get readyFilterHint =>
      'Plagg som ikke trenger vask ennå, og som ikke ligger i vaskekurven. Dette er basert på loggføringene dine, så sjekk selv hvordan plagget faktisk er.';

  @override
  String get searchHint => 'Søk på navn, farge, merke, tagg';

  @override
  String get clearSearch => 'Tøm søk';

  @override
  String tagFilterSingle(String tag) {
    return 'Tagg: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tagger',
      one: '1 tagg',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Status';

  @override
  String get sortRecentShort => 'Sist brukt';

  @override
  String get sortMostWornShort => 'Mest brukt';

  @override
  String get sortStatus => 'Sortering: Status (rent først)';

  @override
  String get sortRecent => 'Sortering: Sist brukt';

  @override
  String get sortMostWorn => 'Sortering: Mest brukt';

  @override
  String get sortPicker => 'Velg sortering';

  @override
  String sortLabel(String sort) {
    return 'Sortering: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Kunne ikke starte appen.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-skjorte';

  @override
  String get subTypeShirt => 'Skjorte eller bluse';

  @override
  String get subTypeKnit => 'Strikk';

  @override
  String get subTypeSweatshirt => 'Collegegenser';

  @override
  String get subTypeHoodie => 'Hettegenser';

  @override
  String get subTypeSleeveless => 'Ermeløs topp';

  @override
  String get subTypePolo => 'Pikéskjorte';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Dressbukse';

  @override
  String get subTypeCottonPants => 'Chinos';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Skjørt';

  @override
  String get subTypeJogger => 'Joggebukse';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Kåpe eller frakk';

  @override
  String get subTypePadding => 'Boblejakke';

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
  String get subTypeSneakers => 'Joggesko';

  @override
  String get subTypeDressShoes => 'Pensko';

  @override
  String get subTypeBoots => 'Støvler';

  @override
  String get subTypeSandals => 'Sandaler og slippers';

  @override
  String get subTypeLoafers => 'Loafers';

  @override
  String get subTypeBackpack => 'Ryggsekk';

  @override
  String get subTypeShoulderBag => 'Skulderveske';

  @override
  String get subTypeToteBag => 'Totebag';

  @override
  String get subTypeCrossBag => 'Crossbodyveske';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Lue eller hatt';

  @override
  String get subTypeScarf => 'Skjerf';

  @override
  String get subTypeBelt => 'Belte';

  @override
  String get subTypeGloves => 'Hansker';

  @override
  String get subTypeSocks => 'Sokker';

  @override
  String get subTypeJewelry => 'Smykker';

  @override
  String get subTypeWatch => 'Klokke';

  @override
  String get subTypeEyewear => 'Briller og solbriller';

  @override
  String get subTypeTie => 'Slips';

  @override
  String get colorBlack => 'Svart';

  @override
  String get colorWhite => 'Hvit';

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
  String get colorNavy => 'Marineblå';

  @override
  String get colorBlue => 'Blå';

  @override
  String get colorSkyblue => 'Lyseblå';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Grønn';

  @override
  String get colorKhaki => 'Kaki';

  @override
  String get colorRed => 'Rød';

  @override
  String get colorBurgundy => 'Burgunder';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorPurple => 'Lilla';

  @override
  String get colorYellow => 'Gul';

  @override
  String get colorOrange => 'Oransje';

  @override
  String get materialCotton => 'Bomull';

  @override
  String get materialWool => 'Ull eller strikk';

  @override
  String get materialCashmere => 'Kasjmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Skinn';

  @override
  String get materialLinen => 'Lin';

  @override
  String get materialSilk => 'Silke';

  @override
  String get materialSynthetic => 'Teknisk eller syntetisk';

  @override
  String get patternSolid => 'Ensfarget';

  @override
  String get patternStripe => 'Stripete';

  @override
  String get patternCheck => 'Rutete';

  @override
  String get patternDot => 'Prikkete';

  @override
  String get patternGraphic => 'Trykk eller logo';

  @override
  String get patternFloral => 'Blomstrete';

  @override
  String get categoryOuter => 'Yttertøy';

  @override
  String get categoryTop => 'Overdeler';

  @override
  String get categoryBottom => 'Underdeler';

  @override
  String get categoryOnepiece => 'Kjoler';

  @override
  String get categoryShoes => 'Sko';

  @override
  String get categoryBag => 'Vesker';

  @override
  String get categoryAccessory => 'Tilbehør';

  @override
  String get categoryActivewear => 'Treningsklær';

  @override
  String get categoryEtc => 'Annet';

  @override
  String get categoryUncategorized => 'Uten kategori';

  @override
  String get bucketOthers => 'Alt annet';

  @override
  String get seasonSpring => 'Vår';

  @override
  String get seasonSummer => 'Sommer';

  @override
  String get seasonAutumn => 'Høst';

  @override
  String get seasonWinter => 'Vinter';

  @override
  String get archiveReasonNone => 'Ingen årsak';

  @override
  String get archiveReasonSeasonal => 'Utenfor sesong';

  @override
  String get archiveReasonNoLongerOwned => 'Eier det ikke lenger';

  @override
  String get purposeSport => 'Trening';

  @override
  String get purposeDaily => 'Hverdag';

  @override
  String get purposeWork => 'Jobb';

  @override
  String get purposeOuting => 'Sosialt';

  @override
  String get purposeFormal => 'Formelt';

  @override
  String get purposeTravel => 'Reise';

  @override
  String get purposeHome => 'Hjemme';

  @override
  String get careDryClean => 'Kjemisk rens';

  @override
  String get careMachine => 'Maskinvask';

  @override
  String get careHandWash => 'Håndvask';

  @override
  String get careUnspecified => 'Ikke angitt';

  @override
  String get washGroupHandCare => 'Håndvask eller kjemisk rens';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Hvitt og lyst';

  @override
  String get washGroupDark => 'Mørkt og farget';

  @override
  String get washGroupUnsorted => 'Ingen farge angitt';

  @override
  String get untitledItem => 'Plagg uten navn';

  @override
  String get autoNameGenericItem => 'Plagg';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'God morgen';

  @override
  String get greetingAfternoon => 'God ettermiddag';

  @override
  String get greetingEvening => 'God kveld';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'for $n dager siden',
      one: 'for 1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'På tide å vaske klær';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg venter på å bli vasket.',
      one: '1 plagg venter på å bli vasket.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Ukens garderoberapport';

  @override
  String get reminderWeeklyEmptyBody =>
      'Ingenting loggført denne uken ennå. Begynn med det du har på deg i dag.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Plagg brukt denne uken: $items, ganger brukt totalt: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Noen av klærne savner deg';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plagg har',
      one: '1 plagg har',
    );
    return '$_temp0 ikke blitt brukt på over $days dager. Hva med å ta en titt?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a eller $b';
  }

  @override
  String filterColors(String values) {
    return 'Farge: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Sesong: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Anledning: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tagger: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Søk: «$query»';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo bruker kameraet til å fotografere klærne dine og legge dem til i garderoben. Bildene lagres bare på denne enheten.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo trenger tilgang til bildene dine så du kan legge til bilder av klærne i garderoben. Bildene du velger, lagres bare på denne enheten.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-skjorte,t-skjorter,t-shirt,tskjorte,tshirt,t-trøye;shirt=skjorte,skjorter,*skjorte,*skjorter,bluse,bluser,*bluse,*bluser;knit=strikk,strikkegenser,strikkegensere,strikket genser,ullgenser,høyhalser,genser,gensere,pullover;sweatshirt=collegegenser,sweatshirt,sweatshirts,college;hoodie=hettegenser,hettegensere,hoodie,hoodies,hettejakke;sleeveless=singlet,singleter,ermeløs,ermeløst,tanktop,topp,topper;polo=piké,pikéskjorte,poloskjorte,polo,pique;jeans=jeans,*jeans,olabukse,olabukser,dongeribukse,dongeribukser;slacks=dressbukse,dressbukser,penbukse,penbukser,bukse,bukser;cotton_pants=chinos,chinosbukse,bomullsbukse;shorts=shorts,*shorts,kortbukse;skirt=skjørt,*skjørt;jogger=joggebukse,joggebukser,treningsbukse,treningsbukser,kosebukse,joggers;leggings=leggings,tights,treningstights;coat=kåpe,kåper,*kåpe,*kåper,frakk,frakker,*frakk,trenchcoat;padding=boblejakke,boblejakker,dunjakke,dunjakker,vinterjakke,parkas;jacket=jakke,jakker,*jakke,*jakker,anorakk;blazer=dress,dresser,blazer,blazere,dressjakke;jumper=bomberjakke,bomber,fritidsjakke,vindjakke;cardigan=cardigan,cardigans,strikkejakke,kofte,*kofte,lusekofte;vest=vest,vester,*vest;dress=kjole,kjoler,*kjole,*kjoler;jumpsuit=jumpsuit,buksedress,kjeledress,overall,snekkerbukse;sneakers=joggesko,sneakers,sneaker,løpesko,treningssko;dress_shoes=pensko,finsko,høyhælte,høye hæler,pumps,lakksko;boots=støvler,*støvler,støvel,støvletter,boots,skoletter;sandals=sandaler,sandal,slippers,flip-flops,tøfler;loafers=loafers,loafer,mokasiner;backpack=ryggsekk,ryggsekker,*ryggsekk,sekk;shoulder_bag=skulderveske,håndveske;tote_bag=tote bag,totebag,handlenett,bærenett,tøyveske;cross_bag=crossbody,crossbodyveske,crossover veske;clutch=clutch,selskapsveske;hat=lue,luer,strikkelue,topplue,ullue,hatt,hatter,*hatt,caps,skyggelue,bøttehatt;scarf=skjerf,*skjerf,sjal,tørkle;belt=belte,belter,*belte;gloves=hansker,*hansker,hanske,votter,*votter,vanter;socks=sokker,*sokker,sokk,strømper,*strømper,strømpebukse;jewelry=smykke,smykker,halskjede,armbånd,øredobber,*øredobber,gullring,sølvring,ring,ringer,ørering,øreringer;watch=klokke,klokker,*klokke,armbåndsur;eyewear=briller,*briller,solbriller;tie=slips,*slips,sløyfe,tversoversløyfe';

  @override
  String get nameKeywordsColors =>
      'black=svart,svarte,*svart,*svarte,sort,sorte;white=hvit,hvitt,hvite,kritthvit,kritthvite;gray=grå,grått,gråe,*grå,*grått,koksgrå,antrasitt;ivory=elfenben,elfenbenshvit,offwhite,off-white,kremhvit,benhvit,krem;beige=beige,sand,sandfarget,sandfargede,havre;camel=kamel,camel,kamelfarget;brown=brun,brunt,brune,*brun,*brunt,*brune;navy=marineblå,marineblått,marine,mørkeblå,mørkeblått,navy;blue=blå,blått,blåe,koboltblå,kongeblå;skyblue=lyseblå,lyseblått,himmelblå,babyblå;denim=denim,denimblå,dongeriblå;green=grønn,grønt,grønne,mørkegrønn,mørkegrønt,mørkegrønne,lysegrønn,lysegrønne,lysegrønt;khaki=kaki,khaki,oliven,olivengrønn,olivengrønt,olivengrønne,militærgrønn;red=rød,rødt,røde,knallrød,knallrøde;burgundy=burgunder,vinrød,vinrødt,vinrøde,bordeaux,mørkerød,mørkerødt,mørkerøde;pink=rosa,*rosa,pink;purple=lilla,*lilla,fiolett,lavendel;yellow=gul,gult,gule,*gul,*gult,*gule,sennep;orange=oransje,orange,aprikos';

  @override
  String get nameKeywordsMaterials =>
      'cotton=bomull,bomullsskjorte,bomullsbukse,bomullsgenser;wool=ull,ullgenser,ullkåpe,ullfrakk,ullsokker,merino,merinoull,lammeull,strikk,strikket,strikkede;cashmere=kasjmir,kashmir,cashmere,kasjmirgenser;denim=denim,dongeri,olabukse,dongerijakke,denimjakke,dongeriskjorte;leather=skinn,lær,semsket,skinnjakke,lærjakke,skinnbukse;linen=lin,linskjorte,linbukse,linkjole;silk=silke,sateng,satin,silkebluse,silkeskjorte,silkekjole;synthetic=syntetisk,polyester,nylon,fleece,gore-tex,fleecejakke';

  @override
  String get nameKeywordsPatterns =>
      'solid=ensfarget,ensfargede;stripe=stripete,stripet,stripede,*stripete,*stripet,striper;check=rutete,rutet,rutede,*rutete,*rutet,ruter,tartan,gingham;dot=prikkete,prikket,prikkede,prikker;graphic=trykk,logo,grafisk;floral=blomstrete,blomstret,blomstrede,*blomstrete,blomster';

  @override
  String get laundryTip1 =>
      'Vask lin i kaldt vann for å beskytte naturfibrene.';

  @override
  String get laundryTip2 =>
      'Vask kasjmirplagg for hånd, og tørk dem deretter flatt i skyggen.';

  @override
  String get laundryTip3 =>
      'Vreng jeansen og vask den kaldt, så falmer den saktere.';

  @override
  String get laundryTip4 =>
      'Silkebluser har det best med mildt vaskemiddel og håndvask.';

  @override
  String get laundryTip5 =>
      'Sorter mørke klær etter farge, og vask dem for seg selv første gang.';

  @override
  String get laundryTip6 =>
      'Rens ullkåper når sesongen er over, og oppbevar dem luftig.';

  @override
  String get laundryTip7 =>
      'Hvite T-skjorter kan holde seg hvite lenger hvis de tørker en kort stund i solen.';

  @override
  String get laundryTip8 =>
      'Vask tykke tekstiler som håndklær og sengetøy for seg for å redusere friksjonen.';

  @override
  String get laundryTip9 =>
      'Litt kortere sentrifugering er mer skånsomt for klærne.';

  @override
  String get laundryTip10 =>
      'Luft klærne i 30 minutter før du legger dem på plass, så setter ikke lukten seg.';
}
