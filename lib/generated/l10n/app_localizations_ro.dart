// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get itemDetailTitle => 'Detalii articol';

  @override
  String get editItemTitle => 'Editează articolul';

  @override
  String get reminderChannelName => 'Mementouri pentru garderobă';

  @override
  String get reminderChannelDescription =>
      'Mementouri despre spălat, raportul săptămânal și articolele nepurtate';

  @override
  String get errorDataSafeRetry =>
      'Datele salvate sunt în siguranță. Încearcă din nou.';

  @override
  String get retry => 'Încearcă din nou';

  @override
  String get navHome => 'Acasă';

  @override
  String get navWardrobe => 'Garderobă';

  @override
  String get navLaundry => 'Rufe';

  @override
  String get settingsTitle => 'Setări';

  @override
  String colorSwatchLabel(String color) {
    return 'Culoare: $color';
  }

  @override
  String get cancel => 'Anulează';

  @override
  String get statusClean => 'Curat';

  @override
  String get statusNeedsWash => 'De spălat';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Înapoi';

  @override
  String get addItemAction => 'Adaugă articol';

  @override
  String get wearDate => 'Data purtării';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Purtare · $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Înregistrează cele $n de articole selectate la aceeași dată.',
      few: 'Înregistrează cele $n articole selectate la aceeași dată.',
      one: 'Înregistrează articolul selectat la această dată.',
    );
    return '$_temp0 Nota poate rămâne goală.';
  }

  @override
  String get wearSheetSingleHint =>
      'Adaugă o notă scurtă, dacă vrei, sau las-o goală.';

  @override
  String get wearNoteExample => 'ex.: ședință la birou, puțin cam cald';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Înregistrează $n de articole',
      few: 'Înregistrează $n articole',
      one: 'Înregistrează 1 articol',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Înregistrează';

  @override
  String get today => 'Azi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get pickDate => 'Alege data';

  @override
  String get itemNotFound => 'Articolul nu a fost găsit';

  @override
  String get photoLoadFailed =>
      'Fotografia nu a putut fi încărcată. Verifică accesul la fotografii.';

  @override
  String get photoAddFailed =>
      'Fotografiile nu au putut fi adăugate. Încearcă din nou.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole adăugate.',
      few: '$n articole adăugate.',
      one: '1 articol adăugat.',
    );
    return '$_temp0 Le sortezi pe rând?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole adăugate.',
      few: '$n articole adăugate.',
      one: '1 articol adăugat.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed de fotografii nu au putut fi adăugate',
      few: '$failed fotografii nu au putut fi adăugate',
      one: '1 fotografie nu a putut fi adăugată',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Ieși fără să salvezi?';

  @override
  String get discardFormBody => 'Ce ai completat până acum se va pierde.';

  @override
  String get keepEditing => 'Continuă editarea';

  @override
  String get discard => 'Ieși';

  @override
  String get editFailed =>
      'Modificările nu au putut fi salvate. Încearcă din nou.';

  @override
  String get addFailed => 'Articolul nu a putut fi adăugat. Încearcă din nou.';

  @override
  String get itemUpdated => 'Articol actualizat';

  @override
  String get savedAddNext => 'Salvat. Adaugă următorul articol';

  @override
  String get itemAdded => 'Adăugat în garderobă';

  @override
  String get required => 'Obligatoriu';

  @override
  String get nameOrPhotoHint => 'Ajunge un nume sau o fotografie';

  @override
  String autoNameHint(String name) {
    return 'Lasă gol pentru a salva ca „$name”';
  }

  @override
  String get editItemSubtitle => 'Editează articolul';

  @override
  String get newItemSubtitle => 'Articol nou';

  @override
  String get save => 'Salvează';

  @override
  String get addMultiplePhotos => 'Adaugă mai multe odată';

  @override
  String get itemNameLabel => 'Nume';

  @override
  String get itemNameExample => 'ex.: palton bej din lână';

  @override
  String get categoryLabel => 'Categorie';

  @override
  String get optional => 'Opțional';

  @override
  String get subTypeLabel => 'Tip';

  @override
  String get categoryHint => 'Nu știi încă? Îl poți lăsa necategorizat.';

  @override
  String get colorLabel => 'Culoare';

  @override
  String get pickedFromPhoto =>
      'Aleasă din fotografie. Schimb-o dacă nu e corectă';

  @override
  String get colorLimitHint => 'Maximum 3. Prima este culoarea principală';

  @override
  String get seasonLabel => 'Sezon';

  @override
  String get purposeLabel => 'Ocazie';

  @override
  String get brandLabel => 'Marcă';

  @override
  String get brandExample => 'ex.: ZARA';

  @override
  String get materialLabel => 'Material';

  @override
  String get patternLabel => 'Model';

  @override
  String get tagLabel => 'Etichete';

  @override
  String get tagNote => 'Locuri, ocazii, orice vrei';

  @override
  String get washCycleLabel => 'Frecvența spălării';

  @override
  String get washCycleOnHint =>
      'Marcat „De spălat” după acest număr de purtări.';

  @override
  String get washCycleOffHint => 'Pune-l în coșul de rufe când trebuie spălat.';

  @override
  String get careMethodLabel => 'Mod de spălare';

  @override
  String get careMethodHint =>
      'Respectă întotdeauna eticheta de întreținere a articolului. Nu știi? Lasă nespecificat.';

  @override
  String get purchaseDate => 'Data cumpărării';

  @override
  String get saving => 'Se salvează…';

  @override
  String get saveChanges => 'Salvează modificările';

  @override
  String get addItemSubmit => 'Adaugă articolul';

  @override
  String get saveAndAddNext => 'Salvează și adaugă altul';

  @override
  String get moreInfoOptional => 'Mai multe detalii (opțional)';

  @override
  String get moreInfoSummary =>
      'Marcă · Material · Model · Etichete · Frecvența spălării · Mod de spălare · Data cumpărării';

  @override
  String get trackByWears => 'Urmărește după numărul de purtări';

  @override
  String get pickPurchaseDate => 'Alege data cumpărării';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Se pregătesc fotografiile… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Se elimină fundalurile și se aleg culorile';

  @override
  String get saveFailed => 'Nu s-a putut salva. Încearcă din nou.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole sortate',
      few: '$n articole sortate',
      one: '1 articol sortat',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Sortează articolele';

  @override
  String get later => 'Mai târziu';

  @override
  String get saveAndFinish => 'Salvează și încheie';

  @override
  String get saveAndNext => 'Salvează și continuă';

  @override
  String get nothingToSort => 'Nimic de sortat';

  @override
  String get goBackButton => 'Înapoi';

  @override
  String get allSeasons => 'Toate sezoanele';

  @override
  String suggestedSeasons(String seasons) {
    return 'Sugestie: $seasons';
  }

  @override
  String get takePhoto => 'Fă o fotografie';

  @override
  String get chooseFromAlbum => 'Alege din album';

  @override
  String get useOriginalPhoto => 'Folosește fotografia originală';

  @override
  String get useOriginalPhotoHint =>
      'Afișează fotografia așa cum a fost făcută, cu fundal';

  @override
  String get removePhoto => 'Elimină fotografia';

  @override
  String get changeItemPhoto => 'Schimbă fotografia articolului';

  @override
  String get addItemPhoto => 'Adaugă fotografia articolului';

  @override
  String get addPhotoHint => 'Adaugă o fotografie și alegem noi culorile';

  @override
  String get analyzingPhoto => 'Se analizează fotografia…';

  @override
  String removeTagLabel(String tag) {
    return 'Elimină eticheta $tag';
  }

  @override
  String get tagExample => 'ex.: negru, vară';

  @override
  String get addTag => 'Adaugă etichetă';

  @override
  String attachTagLabel(String tag) {
    return 'Adaugă eticheta $tag';
  }

  @override
  String get wearCount => 'Purtări';

  @override
  String get decreaseWearCount => 'Scade numărul de purtări';

  @override
  String get increaseWearCount => 'Crește numărul de purtări';

  @override
  String itemUnarchived(String name) {
    return 'Înapoi în garderobă: $name';
  }

  @override
  String get unarchiveFailed =>
      'Nu a putut fi readus în garderobă. Încearcă din nou.';

  @override
  String get archiveTitle => 'Arhivă';

  @override
  String get archiveLoadFailed => 'Arhiva nu a putut fi încărcată';

  @override
  String get archiveIntro =>
      'Articolele arhivate nu apar în garderobă, în statisticile de pe ecranul Acasă sau în coșul de rufe.\nIstoricul de purtare și spălare se păstrează.';

  @override
  String get archiveEmpty => 'Niciun articol arhivat';

  @override
  String archivedOn(String date) {
    return 'Arhivat: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de purtări în total',
      few: '$n purtări în total',
      one: '1 purtare în total',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Vezi $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Readu în garderobă: $name';
  }

  @override
  String get unarchiveShort => 'Dezarhivează';

  @override
  String get homeLoadFailed => 'Garderoba nu a putut fi încărcată';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Garderoba de azi';

  @override
  String get laundryLoadFailed => 'Coșul de rufe nu a putut fi încărcat';

  @override
  String get laundryBasket => 'Coș de rufe';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n în așteptare',
      few: '$n în așteptare',
      one: '1 în așteptare',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return 'și încă $n';
  }

  @override
  String get openLaundry => 'Vezi rufele ›';

  @override
  String expertTip(String tip) {
    return 'Sfatul expertului: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Coșul tău e gol. Ține apăsat pe articole în garderobă sau atinge „Coș de rufe” la un articol ca să le aduni aici.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole de sortat',
      few: '$n articole de sortat',
      one: '1 articol de sortat',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint =>
      'Atinge pentru a seta categoria, culoarea și sezonul';

  @override
  String get statTotal => 'Total articole';

  @override
  String get statClean => 'Curate';

  @override
  String get statNeedsCare => 'De spălat';

  @override
  String get logWearFailed =>
      'Purtarea nu a putut fi înregistrată. Încearcă din nou.';

  @override
  String get noLoggableItems => 'Niciun articol de înregistrat';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole înregistrate',
      few: '$n articole înregistrate',
      one: '1 articol înregistrat',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Anulează';

  @override
  String get wearLogUndone => 'Înregistrarea a fost anulată';

  @override
  String get itemsLoadFailed => 'Articolele nu au putut fi încărcate';

  @override
  String get todayWearTitle => 'Purtate azi';

  @override
  String get todayWearEmptyHint =>
      'Adaugă-ți hainele și înregistrează chiar aici ce porți.';

  @override
  String get todayWearHint =>
      'Atinge ce porți azi, apoi înregistrează totul odată.';

  @override
  String get addFirstItem => 'Adaugă primul articol';

  @override
  String get logging => 'Se înregistrează…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Înregistrează $n de articole azi',
      few: 'Înregistrează $n articole azi',
      one: 'Înregistrează 1 articol azi',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Dată și notă';

  @override
  String selectItemLabel(String name) {
    return 'Selectează $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Purtare înregistrată · $day';
  }

  @override
  String get undoWearFailed =>
      'Înregistrarea nu a putut fi anulată. Încearcă din nou.';

  @override
  String get changeWearDateFailed =>
      'Data nu a putut fi schimbată. Încearcă din nou.';

  @override
  String wearDateChanged(String date) {
    return 'Data nouă: $date';
  }

  @override
  String get changeBasketFailed =>
      'Coșul de rufe nu a putut fi actualizat. Încearcă din nou.';

  @override
  String get removedFromBasket => 'Scos din coșul de rufe';

  @override
  String get addedToBasket => 'Adăugat în coșul de rufe';

  @override
  String get editNoteFailed => 'Nota nu a putut fi editată. Încearcă din nou.';

  @override
  String get noteEdited => 'Notă actualizată';

  @override
  String get deleteWearFailed =>
      'Înregistrarea nu a putut fi ștearsă. Încearcă din nou.';

  @override
  String get wearDeleted => 'Înregistrarea a fost ștearsă';

  @override
  String get archiveFailed =>
      'Articolul nu a putut fi arhivat. Încearcă din nou.';

  @override
  String get itemArchived => 'Mutat în arhivă. Istoricul se păstrează';

  @override
  String get itemBackInWardrobe => 'Înapoi în garderobă';

  @override
  String get deleteItemFailed =>
      'Articolul nu a putut fi șters. Încearcă din nou.';

  @override
  String get itemDeleted => 'Articol șters din garderobă';

  @override
  String get itemLoadFailed => 'Articolul nu a putut fi încărcat';

  @override
  String get menuEdit => 'Editează';

  @override
  String get menuUnarchive => 'Readu în garderobă';

  @override
  String get menuArchive => 'Arhivează';

  @override
  String get menuDelete => 'Șterge';

  @override
  String get logWear => 'Înregistrează purtarea';

  @override
  String get logWearShort => 'Adaugă purtare';

  @override
  String get removeFromBasketShort => 'Scoate din coș';

  @override
  String get wearHistory => 'Istoricul purtărilor';

  @override
  String get archivedStatus => 'Arhivat';

  @override
  String get archivedNotice =>
      'Nu apare în garderobă, în statisticile de pe ecranul Acasă sau în coșul de rufe. Istoricul de purtare și spălare se păstrează.';

  @override
  String get archiveDialogTitle => 'Arhivezi acest articol?';

  @override
  String get archiveDialogBody =>
      'Nu va mai apărea în garderobă, în statisticile de pe ecranul Acasă sau în coșul de rufe.\nFotografia și istoricul de purtare și spălare se păstrează.\nÎl poți readuce oricând din arhivă.';

  @override
  String get archiveReasonOptional => 'Motiv (opțional)';

  @override
  String get archiveConfirm => 'Arhivează';

  @override
  String get deleteWearTitle => 'Ștergi această înregistrare?';

  @override
  String get deleteWearBody =>
      'Numărul de purtări și starea articolului se vor ajusta și ele. Acțiunea nu poate fi anulată.';

  @override
  String get delete => 'Șterge';

  @override
  String get deleteItemTitle => 'Ștergi acest articol?';

  @override
  String get deleteItemBody =>
      'Fotografia și tot istoricul de purtare și spălare vor fi șterse.\nAcțiunea nu poate fi anulată.\nCa să păstrezi istoricul, folosește „Arhivează”.';

  @override
  String get editNote => 'Editează nota';

  @override
  String get editNoteSubtitle =>
      'Se schimbă doar nota acestei înregistrări. Numărul de purtări și starea rămân la fel.';

  @override
  String get editNoteExample => 'ex.: eveniment în aer liber, puțin cam cald';

  @override
  String get noPhotoHint => 'Fără fotografie · Adaugă una din Editează';

  @override
  String get editDate => 'Editează data';

  @override
  String get deleteLog => 'Șterge înregistrarea';

  @override
  String get historyLoadFailed => 'Istoricul purtărilor nu a putut fi încărcat';

  @override
  String get historyEmpty => 'Nicio înregistrare încă.';

  @override
  String get eventWashed => 'Spălat';

  @override
  String get wearLog => 'Purtat';

  @override
  String get manageLog => 'Gestionează înregistrarea';

  @override
  String get wearsSinceWash => 'Purtări de la spălare';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Țintă: spălare după $n de purtări',
      few: '• Țintă: spălare după $n purtări',
      one: '• Țintă: spălare după o purtare',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Total purtări';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Ultima spălare';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole spălate',
      few: '$n articole spălate',
      one: '1 articol spălat',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Articolele nu au putut fi marcate ca spălate. Încearcă din nou.';

  @override
  String get laundryIntro =>
      'Articole adăugate de tine sau care trebuie spălate.\nSpală-le pe culori și mod de spălare, apoi marchează-le ca spălate.';

  @override
  String get washing => 'Se marchează ca spălate…';

  @override
  String get markSelectedWashed => 'Marchează selecția ca spălată';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole de spălat',
      few: '$n articole de spălat',
      one: '1 articol de spălat',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Deselectează tot';

  @override
  String get selectAll => 'Selectează tot';

  @override
  String get laundryEmpty => 'Nimic de spălat.';

  @override
  String get clearGroup => 'Deselectează grupul';

  @override
  String get selectGroup => 'Selectează grupul';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Vezi $name, $category · $care, purtări: $wears/$cycle';
  }

  @override
  String get backupSubject => 'Backup Closetimo';

  @override
  String get backupCreating => 'Se creează fișierul de backup';

  @override
  String get backupFailed => 'Backupul nu a reușit';

  @override
  String get backupExportFailed => 'Fișierul de backup nu a putut fi exportat';

  @override
  String get backupCanceled => 'Backup anulat';

  @override
  String get backupExported => 'Fișier de backup exportat';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de fotografii nu au fost găsite',
      few: '$n fotografii nu au fost găsite',
      one: '1 fotografie nu a fost găsită',
    );
    return 'Fișier de backup exportat · $_temp0';
  }

  @override
  String get restoreCanceled => 'Restaurare anulată';

  @override
  String get backupChecking => 'Se verifică fișierul de backup';

  @override
  String get restoreUnavailable => 'Nu se poate restaura';

  @override
  String get restoring => 'Se restaurează';

  @override
  String get restoreFailed => 'Restaurarea nu a reușit';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items de articole',
      few: '$items articole',
      one: '1 articol',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs de înregistrări',
      few: '$logs înregistrări',
      one: '1 înregistrare',
    );
    return 'Backup restaurat · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Fișierul de backup nu poate fi citit.\nPoate fi deteriorat sau nu este un backup Closetimo.';

  @override
  String get backupErrorNewer =>
      'Acest backup a fost creat cu o versiune mai nouă a aplicației.\nActualizează aplicația și încearcă din nou.';

  @override
  String get backupErrorVersion => 'Acest format de backup nu este acceptat.';

  @override
  String get backupErrorStorage =>
      'Spațiu de stocare insuficient.\nEliberează spațiu și încearcă din nou.';

  @override
  String get backupErrorIo =>
      'Fișierul nu a putut fi procesat.\nÎncearcă din nou mai târziu.';

  @override
  String get backupErrorUnknown =>
      'Ceva n-a mers bine.\nÎncearcă din nou mai târziu.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nDatele tale actuale nu s-au schimbat.';
  }

  @override
  String get restoreDialogTitle => 'Restaurezi din backup?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Backup: $created\nArticole: $items · Înregistrări: $logs · Fotografii: $photos\n\nGarderoba actuală (articole: $currentItems · înregistrări: $currentLogs)\nva fi ștearsă și înlocuită cu backupul.\nAcțiunea nu poate fi anulată.';
  }

  @override
  String get restore => 'Restaurează';

  @override
  String get browserOpenFailed =>
      'Browserul nu a putut fi deschis. Încearcă din nou mai târziu.';

  @override
  String get settingsLoadFailed => 'Setările nu au putut fi încărcate';

  @override
  String get settingsIntro => 'Adaptează aplicația stilului tău.';

  @override
  String get manageItemsSection => 'Gestionează articolele';

  @override
  String get manageTags => 'Gestionează etichetele';

  @override
  String get dataSection => 'Date';

  @override
  String get dataSectionCaption =>
      'Fișierele de backup se salvează doar unde alegi tu (Fișiere, iCloud Drive, Google Drive etc.). Conțin fotografiile și istoricul articolelor tale.';

  @override
  String get backupData => 'Fă backup datelor';

  @override
  String get restoreFromBackup => 'Restaurează din backup';

  @override
  String get otherSection => 'Altele';

  @override
  String get privacyPolicy => 'Politica de confidențialitate';

  @override
  String get appInfo => 'Versiunea aplicației';

  @override
  String get photoAnalysisSection => 'Analiza fotografiilor';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Fotografiile sunt analizate doar pe acest dispozitiv și nu îl părăsesc niciodată. Google ML Kit poate trimite către Google informații de diagnosticare (precum modelul dispozitivului și indicatori de performanță). Rezultatele sunt doar sugestii pe care le poți schimba oricând.';

  @override
  String get photoAnalysisCaption =>
      'Fotografiile sunt analizate doar pe acest dispozitiv și nu sunt trimise nicăieri. Rezultatele sunt doar sugestii pe care le poți schimba oricând.';

  @override
  String get suggestPhotoColors => 'Sugerează culori din fotografii';

  @override
  String get alwaysOn => 'Mereu activ';

  @override
  String get autoRemoveBackground => 'Elimină fundalul fotografiilor';

  @override
  String get onDeviceAi => 'Analiză detaliată cu AI pe dispozitiv';

  @override
  String get onDeviceAiPreparing =>
      'Analiză detaliată cu AI pe dispozitiv (se pregătește modelul)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Activează Apple Intelligence pentru a folosi funcția';

  @override
  String get curatorInitial => 'P';

  @override
  String get curatorName => 'Profilul tău';

  @override
  String get curatorSinceToday => 'Abia ai început cu Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cu Closetimo de $n de luni',
      few: 'Cu Closetimo de $n luni',
      one: 'Cu Closetimo de o lună',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Mementoul nu a putut fi schimbat. Încearcă din nou.';

  @override
  String get notificationsDeniedTitle => 'Notificările sunt dezactivate';

  @override
  String get notificationsDeniedBody =>
      'Permite notificările pentru Closetimo în setările telefonului, apoi activează din nou opțiunea.';

  @override
  String get close => 'Închide';

  @override
  String get openSettings => 'Deschide setările';

  @override
  String get openSettingsFailed =>
      'Setările telefonului nu au putut fi deschise.';

  @override
  String get remindersSection => 'Mementouri';

  @override
  String get remindersCaption =>
      'Programate doar pe acest dispozitiv, fără internet.';

  @override
  String get laundryReminder => 'Memento pentru rufe';

  @override
  String get laundryReminderDescription => 'Când ai articole de spălat';

  @override
  String get weeklyReport => 'Raport săptămânal al garderobei';

  @override
  String get weeklyReportDescription =>
      'Săptămâna ta în ținute, în fiecare duminică';

  @override
  String get unwornReminder => 'Articole nepurtate';

  @override
  String unwornReminderDescription(int days) {
    return 'În prima sâmbătă din fiecare lună, articole nepurtate de peste $days de zile';
  }

  @override
  String get reminderTime => 'Ora mementourilor';

  @override
  String get reminderTimeHint =>
      'Toate mementourile active se trimit la această oră.';

  @override
  String get mergeTagsTitle => 'Unești etichetele?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '„$from” ($fromCount) va fi unită cu „$to” ($toCount). Articolele cu ambele etichete vor păstra doar una.';
  }

  @override
  String get merge => 'Unește';

  @override
  String get changeTagFailed =>
      'Eticheta nu a putut fi schimbată. Încearcă din nou.';

  @override
  String tagMerged(String tag) {
    return 'Etichete unite în „$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Etichetă redenumită: „$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Ștergi eticheta „$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Eticheta va fi eliminată de la $n de articole.',
      few: 'Eticheta va fi eliminată de la $n articole.',
      one: 'Eticheta va fi eliminată de la 1 articol.',
    );
    return '$_temp0 Hainele și istoricul purtărilor se păstrează.';
  }

  @override
  String get deleteTagConfirm => 'Șterge';

  @override
  String get deleteTagFailed =>
      'Eticheta nu a putut fi ștearsă. Încearcă din nou.';

  @override
  String tagDeleted(String tag) {
    return 'Eticheta „$tag” a fost ștearsă';
  }

  @override
  String get tagsLoadFailed => 'Etichetele nu au putut fi încărcate';

  @override
  String get tagManageIntro =>
      'Când redenumești o etichetă, se actualizează toate articolele care o au. Dacă folosești un nume existent, cele două etichete se unesc. Ștergerea unei etichete nu afectează hainele și istoricul purtărilor.';

  @override
  String get tagsEmpty =>
      'Nicio etichetă încă.\nAdaugă-le când editezi un articol sau selectează mai multe articole în garderobă.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole',
      few: '$n articole',
      one: '1 articol',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Redenumește „$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Șterge „$tag”';
  }

  @override
  String get renameTagTitle => 'Redenumește eticheta';

  @override
  String get newName => 'Nume nou';

  @override
  String get change => 'Redenumește';

  @override
  String bucketAll(String bucket) {
    return 'Toate: $bucket';
  }

  @override
  String get readyToWear => 'Gata de purtat';

  @override
  String seasonItems(String season) {
    return 'Sezon: $season';
  }

  @override
  String get all => 'Toate';

  @override
  String get noTagToRemove => 'Niciunul dintre articole nu avea eticheta';

  @override
  String get tagAlreadyAttached => 'Toate articolele o au deja';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole',
      few: '$n articole',
      one: '1 articol',
    );
    return 'Eticheta „$tag” a fost eliminată de la $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole',
      few: '$n articole',
      one: '1 articol',
    );
    return 'Eticheta „$tag” a fost adăugată la $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Editează etichetele pentru $n de articole',
      few: 'Editează etichetele pentru $n articole',
      one: 'Editează etichetele pentru 1 articol',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Etichete de adăugat';

  @override
  String get newTagHint => 'Etichetă nouă (ex.: negru, vară)';

  @override
  String get attach => 'Adaugă';

  @override
  String get attachExistingTags => 'Adaugă o etichetă deja folosită';

  @override
  String get detachFromSelected => 'Elimină de la articolele selectate';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole',
      few: '$n articole',
      one: '1 articol',
    );
    return 'Elimină eticheta $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Eliminarea unei etichete nu afectează hainele și istoricul purtărilor.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Se procesează $n de articole…',
      few: 'Se procesează $n articole…',
      one: 'Se procesează 1 articol…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selectate',
      few: '$n selectate',
      one: '1 selectat',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtru: $summary';
  }

  @override
  String get resetSelection => 'Deselectează';

  @override
  String get exitSelection => 'Ieși din selecție';

  @override
  String get actionFailed =>
      'Acțiunea nu a putut fi finalizată. Încearcă din nou.';

  @override
  String get logWearFailedKeepSelection =>
      'Purtarea nu a putut fi înregistrată. Selecția a rămas neschimbată.';

  @override
  String skippedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n omise',
      few: '$n omise',
      one: '1 omis',
    );
    return ' ($_temp0)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole înregistrate',
      few: '$n articole înregistrate',
      one: '1 articol înregistrat',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Nu s-a putut adăuga în coșul de rufe. Încearcă din nou.';

  @override
  String get allInBasketAlready => 'Toate sunt deja în coșul de rufe';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole adăugate în coșul de rufe',
      few: '$n articole adăugate în coșul de rufe',
      one: '1 articol adăugat în coșul de rufe',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Niciun articol găsit.';

  @override
  String get wardrobeEmpty =>
      'Niciun articol încă.\nAtinge + în partea de sus ca să-l adaugi pe primul.';

  @override
  String get myWardrobe => 'Garderoba mea';

  @override
  String get wardrobeIntro =>
      'Colecția ta, aranjată după curățenie și cât de des o porți.';

  @override
  String get wardrobeLoadFailed => 'Garderoba nu a putut fi încărcată';

  @override
  String get addToBasketShort => 'Pune în coș';

  @override
  String get detailFilter => 'Filtre';

  @override
  String get detailFilterHint =>
      'Apar articolele care au cel puțin o valoare aleasă din fiecare rând folosit.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Arată $n de articole',
      few: 'Arată $n articole',
      one: 'Arată 1 articol',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de rezultate',
      few: '$n rezultate',
      one: '1 rezultat',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Resetează filtrele';

  @override
  String get todayWearLogged => 'Purtarea de azi a fost înregistrată';

  @override
  String quickActionsLabel(String name) {
    return 'Acțiuni rapide: $name';
  }

  @override
  String get removeFromBasket => 'Scoate din coșul de rufe';

  @override
  String get addToBasket => 'Pune în coșul de rufe';

  @override
  String get findByTag => 'Caută după etichetă';

  @override
  String get findByTagHint =>
      'Afișează articolele cu oricare dintre etichetele alese. Se combină cu filtrele de categorie și ocazie.';

  @override
  String get showAll => 'Arată tot';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Aplică $n de etichete',
      few: 'Aplică $n etichete',
      one: 'Aplică 1 etichetă',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtre, $n aplicate',
      few: 'Filtre, $n aplicate',
      one: 'Filtre, 1 aplicat',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Articole cu sezonul „$season” sau fără sezon setat.';
  }

  @override
  String get readyFilterHint =>
      'Articole care nu trebuie încă spălate și nu sunt în coșul de rufe. Ne bazăm pe înregistrările tale, așa că verifică și starea reală.';

  @override
  String get searchHint => 'Caută nume, culoare, marcă, etichetă';

  @override
  String get clearSearch => 'Șterge căutarea';

  @override
  String tagFilterSingle(String tag) {
    return 'Etichetă: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de etichete',
      few: '$n etichete',
      one: '1 etichetă',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Stare';

  @override
  String get sortRecentShort => 'Purtate recent';

  @override
  String get sortMostWornShort => 'Cele mai purtate';

  @override
  String get sortStatus => 'Sortare: Stare (întâi cele curate)';

  @override
  String get sortRecent => 'Sortare: Purtate recent';

  @override
  String get sortMostWorn => 'Sortare: Cele mai purtate';

  @override
  String get sortPicker => 'Alege ordinea de sortare';

  @override
  String sortLabel(String sort) {
    return 'Sortare: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Aplicația nu a putut porni.\n$error';
  }

  @override
  String get subTypeTshirt => 'Tricou';

  @override
  String get subTypeShirt => 'Cămașă sau bluză';

  @override
  String get subTypeKnit => 'Pulover';

  @override
  String get subTypeSweatshirt => 'Bluză de trening';

  @override
  String get subTypeHoodie => 'Hanorac cu glugă';

  @override
  String get subTypeSleeveless => 'Maiou';

  @override
  String get subTypePolo => 'Tricou polo';

  @override
  String get subTypeJeans => 'Blugi';

  @override
  String get subTypeSlacks => 'Pantaloni eleganți';

  @override
  String get subTypeCottonPants => 'Pantaloni chino';

  @override
  String get subTypeShorts => 'Pantaloni scurți';

  @override
  String get subTypeSkirt => 'Fustă';

  @override
  String get subTypeJogger => 'Pantaloni de trening';

  @override
  String get subTypeLeggings => 'Colanți';

  @override
  String get subTypeCoat => 'Palton';

  @override
  String get subTypePadding => 'Geacă matlasată';

  @override
  String get subTypeJacket => 'Jachetă';

  @override
  String get subTypeBlazer => 'Sacou';

  @override
  String get subTypeJumper => 'Geacă casual';

  @override
  String get subTypeCardigan => 'Cardigan';

  @override
  String get subTypeVest => 'Vestă';

  @override
  String get subTypeDress => 'Rochie';

  @override
  String get subTypeJumpsuit => 'Salopetă';

  @override
  String get subTypeSneakers => 'Sneakers';

  @override
  String get subTypeDressShoes => 'Pantofi eleganți';

  @override
  String get subTypeBoots => 'Cizme sau ghete';

  @override
  String get subTypeSandals => 'Sandale sau șlapi';

  @override
  String get subTypeLoafers => 'Mocasini';

  @override
  String get subTypeBackpack => 'Rucsac';

  @override
  String get subTypeShoulderBag => 'Geantă de umăr';

  @override
  String get subTypeToteBag => 'Geantă tote';

  @override
  String get subTypeCrossBag => 'Geantă crossbody';

  @override
  String get subTypeClutch => 'Geantă plic';

  @override
  String get subTypeHat => 'Pălărie sau șapcă';

  @override
  String get subTypeScarf => 'Fular sau eșarfă';

  @override
  String get subTypeBelt => 'Curea';

  @override
  String get subTypeGloves => 'Mănuși';

  @override
  String get subTypeSocks => 'Șosete';

  @override
  String get subTypeJewelry => 'Bijuterii';

  @override
  String get subTypeWatch => 'Ceas';

  @override
  String get subTypeEyewear => 'Ochelari';

  @override
  String get subTypeTie => 'Cravată';

  @override
  String get colorBlack => 'Negru';

  @override
  String get colorWhite => 'Alb';

  @override
  String get colorGray => 'Gri';

  @override
  String get colorIvory => 'Ivoriu';

  @override
  String get colorBeige => 'Bej';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Maro';

  @override
  String get colorNavy => 'Bleumarin';

  @override
  String get colorBlue => 'Albastru';

  @override
  String get colorSkyblue => 'Bleu';

  @override
  String get colorDenim => 'Albastru denim';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorKhaki => 'Kaki';

  @override
  String get colorRed => 'Roșu';

  @override
  String get colorBurgundy => 'Vișiniu';

  @override
  String get colorPink => 'Roz';

  @override
  String get colorPurple => 'Mov';

  @override
  String get colorYellow => 'Galben';

  @override
  String get colorOrange => 'Portocaliu';

  @override
  String get materialCotton => 'Bumbac';

  @override
  String get materialWool => 'Lână sau tricot';

  @override
  String get materialCashmere => 'Cașmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Piele';

  @override
  String get materialLinen => 'In';

  @override
  String get materialSilk => 'Mătase';

  @override
  String get materialSynthetic => 'Tehnic sau sintetic';

  @override
  String get patternSolid => 'Uni';

  @override
  String get patternStripe => 'Dungi';

  @override
  String get patternCheck => 'Carouri';

  @override
  String get patternDot => 'Buline';

  @override
  String get patternGraphic => 'Imprimeu sau logo';

  @override
  String get patternFloral => 'Floral';

  @override
  String get categoryOuter => 'Paltoane și geci';

  @override
  String get categoryTop => 'Tricouri și bluze';

  @override
  String get categoryBottom => 'Pantaloni și fuste';

  @override
  String get categoryOnepiece => 'Rochii';

  @override
  String get categoryShoes => 'Încălțăminte';

  @override
  String get categoryBag => 'Genți';

  @override
  String get categoryAccessory => 'Accesorii';

  @override
  String get categoryActivewear => 'Haine sport';

  @override
  String get categoryEtc => 'Altele';

  @override
  String get categoryUncategorized => 'Necategorizat';

  @override
  String get bucketOthers => 'Restul';

  @override
  String get seasonSpring => 'Primăvară';

  @override
  String get seasonSummer => 'Vară';

  @override
  String get seasonAutumn => 'Toamnă';

  @override
  String get seasonWinter => 'Iarnă';

  @override
  String get archiveReasonNone => 'Fără motiv';

  @override
  String get archiveReasonSeasonal => 'În afara sezonului';

  @override
  String get archiveReasonNoLongerOwned => 'Nu îl mai am';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Zi de zi';

  @override
  String get purposeWork => 'Serviciu';

  @override
  String get purposeOuting => 'Ieșiri în oraș';

  @override
  String get purposeFormal => 'Formal';

  @override
  String get purposeTravel => 'Călătorie';

  @override
  String get purposeHome => 'De casă';

  @override
  String get careDryClean => 'Curățare chimică';

  @override
  String get careMachine => 'La mașină';

  @override
  String get careHandWash => 'De mână';

  @override
  String get careUnspecified => 'Nespecificat';

  @override
  String get washGroupHandCare => 'De mână sau curățare chimică';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Albe și deschise';

  @override
  String get washGroupDark => 'Închise și colorate';

  @override
  String get washGroupUnsorted => 'Fără culoare setată';

  @override
  String get untitledItem => 'Articol fără nume';

  @override
  String get autoNameGenericItem => 'Articol';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Bună dimineața';

  @override
  String get greetingAfternoon => 'Bună ziua';

  @override
  String get greetingEvening => 'Bună seara';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'acum $n de zile',
      few: 'acum $n zile',
      one: 'acum o zi',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'E timpul pentru spălat';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole așteaptă să fie spălate.',
      few: '$n articole așteaptă să fie spălate.',
      one: '1 articol așteaptă să fie spălat.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Raportul săptămânal al garderobei tale';

  @override
  String get reminderWeeklyEmptyBody =>
      'Nimic înregistrat săptămâna asta. Începe cu ce porți azi.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items de articole',
      few: '$items articole',
      one: '1 articol',
    );
    String _temp1 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears de purtări',
      few: '$wears purtări',
      one: 'o purtare',
    );
    return 'Săptămâna aceasta ai purtat $_temp0, cu $_temp1 în total.';
  }

  @override
  String get reminderUnwornTitle => 'Unor haine le e dor de tine';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de articole nu au mai fost purtate',
      few: '$n articole nu au mai fost purtate',
      one: '1 articol nu a mai fost purtat',
    );
    return '$_temp0 de peste $days de zile. Ce-ar fi să arunci o privire?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a sau $b';
  }

  @override
  String filterColors(String values) {
    return 'Culoare: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Sezon: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Ocazie: $value';
  }

  @override
  String filterTags(String values) {
    return 'Etichete: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Căutare „$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo folosește camera pentru a-ți fotografia hainele și a le adăuga în garderobă. Fotografiile sunt stocate doar pe acest dispozitiv.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo are nevoie de acces la fotografii ca să poți adăuga în garderobă imagini cu hainele tale. Fotografiile alese sunt stocate doar pe acest dispozitiv.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=tricou,tricouri,t-shirt,tshirt;shirt=cămașă,cămăși,camasa,camasi,bluză,bluze,bluza,ie;knit=pulover,pulovere,tricotaj,tricotaje,helancă,helanca,maletă,jerseu,jerseuri,pulover tricotat;sweatshirt=bluză de trening,bluză de molton,bluza de trening,hanorac fără glugă,hanorac fara gluga,sweatshirt;hoodie=hanorac,hanorace,hanorac cu glugă,hanorac cu gluga,bluză cu glugă,hoodie;sleeveless=maiou,maiouri,maieu,maieuri,top,bluză fără mâneci,tricou fără mâneci;polo=polo,tricou polo,tricouri polo;jeans=blugi,blugii,jeans,jeanși,pantaloni de blugi;slacks=pantaloni eleganți,pantaloni eleganti,pantaloni de costum,pantaloni la dungă,pantaloni de stofă,pantaloni de stofa;cotton_pants=chino,pantaloni chino,pantaloni de bumbac,pantaloni din bumbac;shorts=pantaloni scurți,pantaloni scurti,șort,șorturi,sort,sorturi,bermude;skirt=fustă,fuste,fusta;jogger=pantaloni de trening,pantaloni trening,pantaloni sport,joggeri,jogger,trening;leggings=colanți,colanti,leggings,leginși,leginsi;coat=palton,paltoane,pardesiu,pardesie,trenci,trench;padding=geacă de iarnă,geaca de iarna,geacă matlasată,geaca matlasata,geacă de puf,geaca de puf,geacă puffer,puffer,parka;jacket=jachetă,jachete,jacheta,geacă de piele,geaca de piele,geacă de blugi,geaca de blugi,windbreaker;blazer=sacou,sacouri,blazer,blazere;jumper=geacă,geci,geaca,bomber,geacă bomber,geaca bomber;cardigan=cardigan,cardigane;vest=vestă,veste,vesta,ilic;dress=rochie,rochii,rochița,rochiță;jumpsuit=salopetă,salopete,salopeta,jumpsuit;sneakers=sneakers,sneakerși,adidași,adidasi,teniși,tenisi,pantofi sport,pantofi de sport;dress_shoes=pantofi,pantof,pantofi eleganți,pantofi eleganti,pantofi cu toc,stiletto,balerini,oxford;boots=cizme,cizmă,cizma,ghete,gheată,bocanci,botine;sandals=sandale,sandală,șlapi,slapi,papuci,saboți;loafers=mocasini,mocasin,loafers,loaferi;backpack=rucsac,rucsacuri,ghiozdan;shoulder_bag=geantă,genți,geanta,genti,geantă de umăr,geanta de umar,poșetă,poșete,poseta;tote_bag=tote,geantă tote,geanta tote,sacoșă,sacosa,geantă shopper;cross_bag=crossbody,geantă crossbody,geanta crossbody,geantă de poștaș,borsetă,borseta;clutch=clutch,geantă plic,geanta plic,poșetă plic;hat=pălărie,pălării,palarie,șapcă,șepci,sapca,căciulă,căciuli,caciula,bască;scarf=fular,fulare,eșarfă,eșarfe,esarfa,șal,șaluri;belt=curea,curele,centură,centura,cordon;gloves=mănuși,mănușă,manusi;socks=șosete,șosetă,sosete,ciorapi,dresuri;jewelry=bijuterii,bijuterie,colier,coliere,lănțișor,inel,inele,cercei,brățară,brățări,bratara;watch=ceas,ceasuri;eyewear=ochelari,ochelari de soare;tie=cravată,cravate,cravata,papion,papioane';

  @override
  String get nameKeywordsColors =>
      'black=negru,neagră,neagra,negri,negre;white=alb,albă,alba,albi,albe;gray=gri,cenușiu,cenușie,antracit;ivory=ivoriu,ivoire,ivory,crem,alb-murdar;beige=bej,nude,nisipiu;camel=camel,cămiliu;brown=maro,maron,cafeniu,cafenie,ciocolatiu;navy=bleumarin,navy;blue=albastru,albastră,albastra,albaștri,albastre,cobalt;skyblue=bleu,albastru deschis,albastră deschis;denim=albastru denim,albastru blugi;green=verde,verzi,smarald;khaki=kaki,khaki,oliv,olive,măsliniu,măslinie;red=roșu,roșie,roșii,rosu,rosie,rosii;burgundy=vișiniu,vișinie,visiniu,visinie,bordo,burgundy,grena;pink=roz,fucsia,somon;purple=mov,violet,lila,lavandă,purpuriu;yellow=galben,galbenă,galbena,galbeni,galbene,muștar;orange=portocaliu,portocalie,portocalii,oranj,corai,cărămiziu';

  @override
  String get nameKeywordsMaterials =>
      'cotton=bumbac;wool=lână,lana,merinos,lână merinos,stofă;cashmere=cașmir,casmir,cashmere;denim=denim,blugi,blug;leather=piele,piele întoarsă,piele intoarsa,piele ecologică,velur,nubuc;linen=din in,de in;silk=mătase,matase,satin,saten;synthetic=poliester,nailon,nylon,poliamidă,elastan,fleece,polar,viscoză,acril,sintetic,sintetică,gore-tex';

  @override
  String get nameKeywordsPatterns =>
      'solid=uni,simplu,simplă,fără imprimeu;stripe=dungi,cu dungi,în dungi,dungat,dungată;check=carouri,cu carouri,în carouri,ecosez,tartan,pepit;dot=buline,cu buline,picouri;graphic=imprimeu,imprimat,imprimată,cu imprimeu,logo,grafic;floral=floral,florală,florali,florale,flori,cu flori,înflorat,înflorată';

  @override
  String get laundryTip1 =>
      'Spală inul cu apă rece ca să-i protejezi fibrele naturale.';

  @override
  String get laundryTip2 =>
      'Spală tricotajele din cașmir de mână, apoi usucă-le întinse, la umbră.';

  @override
  String get laundryTip3 =>
      'Întoarce denimul pe dos și spală-l la rece ca să se decoloreze mai greu.';

  @override
  String get laundryTip4 =>
      'Pentru bluzele de mătase, cel mai sigur e spălatul de mână cu un detergent delicat.';

  @override
  String get laundryTip5 =>
      'Sortează hainele închise pe culori și spală-le separat prima dată.';

  @override
  String get laundryTip6 =>
      'La final de sezon, dă paltoanele de lână la curățat chimic și păstrează-le într-un loc aerisit.';

  @override
  String get laundryTip7 =>
      'Uscarea scurtă la soare ajută tricourile albe să rămână luminoase.';

  @override
  String get laundryTip8 =>
      'Spală separat țesăturile grele, precum prosoapele și lenjeria de pat, ca să reduci frecarea.';

  @override
  String get laundryTip9 =>
      'O stoarcere puțin mai scurtă e mai blândă cu hainele tale.';

  @override
  String get laundryTip10 =>
      'Aerisește hainele 30 de minute înainte să le pui la loc, ca să nu rețină mirosuri.';
}
