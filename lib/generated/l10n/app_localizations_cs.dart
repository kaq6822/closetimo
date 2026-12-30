// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get itemDetailTitle => 'Detail kousku';

  @override
  String get editItemTitle => 'Upravit kousek';

  @override
  String get reminderChannelName => 'Připomenutí šatníku';

  @override
  String get reminderChannelDescription =>
      'Připomenutí praní, týdenního přehledu a dlouho nenošených kousků';

  @override
  String get errorDataSafeRetry =>
      'Uložená data jsou v bezpečí. Zkuste to prosím znovu.';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get navHome => 'Domů';

  @override
  String get navWardrobe => 'Šatník';

  @override
  String get navLaundry => 'Praní';

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String colorSwatchLabel(String color) {
    return 'Barva: $color';
  }

  @override
  String get cancel => 'Zrušit';

  @override
  String get statusClean => 'Čisté';

  @override
  String get statusNeedsWash => 'K vyprání';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Zpět';

  @override
  String get addItemAction => 'Přidat kousek';

  @override
  String get wearDate => 'Datum nošení';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Nošeno: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapíšeme $n vybraných kousků ke stejnému datu.',
      many: 'Zapíšeme $n vybraného kousku ke stejnému datu.',
      few: 'Zapíšeme $n vybrané kousky ke stejnému datu.',
      one: 'Zapíšeme vybraný kousek k tomuto datu.',
    );
    return '$_temp0 Poznámku můžete nechat prázdnou.';
  }

  @override
  String get wearSheetSingleHint =>
      'Můžete přidat krátkou poznámku, nebo ji nechat prázdnou.';

  @override
  String get wearNoteExample => 'např. Schůzka v kanceláři, trochu teplo';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Zapsat $_temp0';
  }

  @override
  String get logButton => 'Zapsat';

  @override
  String get today => 'Dnes';

  @override
  String get yesterday => 'Včera';

  @override
  String get pickDate => 'Vybrat datum';

  @override
  String get itemNotFound => 'Kousek nenalezen';

  @override
  String get photoLoadFailed =>
      'Fotku se nepodařilo načíst. Zkontrolujte přístup k fotkám.';

  @override
  String get photoAddFailed =>
      'Fotky se nepodařilo přidat. Zkuste to prosím znovu.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Přidáno: $_temp0. Roztřídit postupně?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed fotek',
      many: '$failed fotky',
      few: '$failed fotky',
      one: '$failed fotku',
    );
    return 'Přidáno: $_temp0. Nepodařilo se přidat $_temp1';
  }

  @override
  String get discardFormTitle => 'Zahodit neuložené údaje?';

  @override
  String get discardFormBody => 'Všechny dosud zadané údaje se ztratí.';

  @override
  String get keepEditing => 'Upravovat dál';

  @override
  String get discard => 'Zahodit';

  @override
  String get editFailed =>
      'Změny se nepodařilo uložit. Zkuste to prosím znovu.';

  @override
  String get addFailed =>
      'Kousek se nepodařilo přidat. Zkuste to prosím znovu.';

  @override
  String get itemUpdated => 'Kousek upraven';

  @override
  String get savedAddNext => 'Uloženo. Přidejte další kousek';

  @override
  String get itemAdded => 'Přidáno do šatníku';

  @override
  String get required => 'Povinné';

  @override
  String get nameOrPhotoHint => 'Stačí název nebo fotka';

  @override
  String autoNameHint(String name) {
    return 'Když nic nezadáte, uloží se jako „$name“';
  }

  @override
  String get editItemSubtitle => 'Úprava kousku';

  @override
  String get newItemSubtitle => 'Nový kousek';

  @override
  String get save => 'Uložit';

  @override
  String get addMultiplePhotos => 'Přidat víc najednou';

  @override
  String get itemNameLabel => 'Název';

  @override
  String get itemNameExample => 'např. Béžový vlněný kabát';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get optional => 'Nepovinné';

  @override
  String get subTypeLabel => 'Typ';

  @override
  String get categoryHint => 'Nevíte? Kousek můžete nechat nezařazený.';

  @override
  String get colorLabel => 'Barva';

  @override
  String get pickedFromPhoto =>
      'Vybráno podle fotky. Pokud barva nesedí, změňte ji';

  @override
  String get colorLimitHint => 'Nejvýše 3. První je hlavní barva';

  @override
  String get seasonLabel => 'Sezóna';

  @override
  String get purposeLabel => 'Příležitost';

  @override
  String get brandLabel => 'Značka';

  @override
  String get brandExample => 'např. ZARA';

  @override
  String get materialLabel => 'Materiál';

  @override
  String get patternLabel => 'Vzor';

  @override
  String get tagLabel => 'Štítky';

  @override
  String get tagNote => 'Místa, příležitosti, cokoli';

  @override
  String get washCycleLabel => 'Četnost praní';

  @override
  String get washCycleOnHint =>
      'Po tomto počtu nošení se kousek označí „K vyprání“.';

  @override
  String get washCycleOffHint =>
      'Do koše na prádlo ho přidáte ručně, kdykoli to bude potřeba.';

  @override
  String get careMethodLabel => 'Způsob údržby';

  @override
  String get careMethodHint =>
      'Vždy se řiďte symboly údržby na oděvu. Nevíte? Nechte „Neurčeno“.';

  @override
  String get purchaseDate => 'Zakoupeno';

  @override
  String get saving => 'Ukládání…';

  @override
  String get saveChanges => 'Uložit změny';

  @override
  String get addItemSubmit => 'Přidat kousek';

  @override
  String get saveAndAddNext => 'Uložit a přidat další';

  @override
  String get moreInfoOptional => 'Další údaje (nepovinné)';

  @override
  String get moreInfoSummary =>
      'Značka · Materiál · Vzor · Štítky · Četnost praní · Údržba · Datum nákupu';

  @override
  String get trackByWears => 'Sledovat podle počtu nošení';

  @override
  String get pickPurchaseDate => 'Vybrat datum nákupu';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Příprava fotek… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Odstraňujeme pozadí a vybíráme barvy';

  @override
  String get saveFailed => 'Uložení se nezdařilo. Zkuste to prosím znovu.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Roztříděno: $_temp0';
  }

  @override
  String get sortItemsTitle => 'Roztřídit kousky';

  @override
  String get later => 'Později';

  @override
  String get saveAndFinish => 'Uložit a dokončit';

  @override
  String get saveAndNext => 'Uložit a další';

  @override
  String get nothingToSort => 'Není co třídit';

  @override
  String get goBackButton => 'Zpět';

  @override
  String get allSeasons => 'Celoročně';

  @override
  String suggestedSeasons(String seasons) {
    return 'Doporučeno: $seasons';
  }

  @override
  String get takePhoto => 'Vyfotit';

  @override
  String get chooseFromAlbum => 'Vybrat z alba';

  @override
  String get useOriginalPhoto => 'Použít původní fotku';

  @override
  String get useOriginalPhotoHint =>
      'Zobrazí fotku tak, jak byla pořízena, i s pozadím';

  @override
  String get removePhoto => 'Odebrat fotku';

  @override
  String get changeItemPhoto => 'Změnit fotku kousku';

  @override
  String get addItemPhoto => 'Přidat fotku kousku';

  @override
  String get addPhotoHint => 'Přidejte fotku a barvy vybereme za vás';

  @override
  String get analyzingPhoto => 'Analýza fotky…';

  @override
  String removeTagLabel(String tag) {
    return 'Odebrat štítek $tag';
  }

  @override
  String get tagExample => 'např. černá, léto';

  @override
  String get addTag => 'Přidat štítek';

  @override
  String attachTagLabel(String tag) {
    return 'Přidat štítek $tag';
  }

  @override
  String get wearCount => 'Počet nošení';

  @override
  String get decreaseWearCount => 'Snížit počet nošení';

  @override
  String get increaseWearCount => 'Zvýšit počet nošení';

  @override
  String itemUnarchived(String name) {
    return '$name · zpět v šatníku';
  }

  @override
  String get unarchiveFailed =>
      'Kousek se nepodařilo vrátit do šatníku. Zkuste to prosím znovu.';

  @override
  String get archiveTitle => 'Archiv';

  @override
  String get archiveLoadFailed => 'Archiv se nepodařilo načíst';

  @override
  String get archiveIntro =>
      'Archivované kousky se nezobrazují v šatníku, statistikách ani koši na prádlo.\nHistorie nošení a praní zůstává.';

  @override
  String get archiveEmpty => 'Žádné archivované kousky';

  @override
  String archivedOn(String date) {
    return 'Archivováno: $date';
  }

  @override
  String totalWearsMeta(int n) {
    return 'Nošeno celkem $n×';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Zobrazit $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Vrátit do šatníku: $name';
  }

  @override
  String get unarchiveShort => 'Vrátit';

  @override
  String get homeLoadFailed => 'Šatník se nepodařilo načíst';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Dnešní šatník';

  @override
  String get laundryLoadFailed => 'Koš na prádlo se nepodařilo načíst';

  @override
  String get laundryBasket => 'Koš na prádlo';

  @override
  String itemsWaiting(int n) {
    return 'Čeká: $n';
  }

  @override
  String moreItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n dalších',
      many: '+$n dalšího',
      few: '+$n další',
      one: '+$n další',
    );
    return '$_temp0';
  }

  @override
  String get openLaundry => 'Přejít na praní ›';

  @override
  String expertTip(String tip) {
    return 'Tip odborníka: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Koš je prázdný. Podržte prst na kousku v šatníku nebo v jeho detailu klepněte na „Koš na prádlo“. Přidané kousky se objeví tady.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'K roztřídění: $_temp0';
  }

  @override
  String get sortPendingHint => 'Klepnutím nastavíte kategorii, barvu a sezónu';

  @override
  String get statTotal => 'Všechny kousky';

  @override
  String get statClean => 'Čisté kousky';

  @override
  String get statNeedsCare => 'K vyprání';

  @override
  String get logWearFailed =>
      'Nošení se nepodařilo zapsat. Zkuste to prosím znovu.';

  @override
  String get noLoggableItems => 'Žádné kousky k zapsání';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Zapsáno: $_temp0 · $day';
  }

  @override
  String get undo => 'Vrátit zpět';

  @override
  String get wearLogUndone => 'Zápis nošení zrušen';

  @override
  String get itemsLoadFailed => 'Kousky se nepodařilo načíst';

  @override
  String get todayWearTitle => 'Dnes na sobě';

  @override
  String get todayWearEmptyHint =>
      'Přidejte oblečení a zapisujte přímo tady, co nosíte.';

  @override
  String get todayWearHint =>
      'Klepněte na to, co máte na sobě, a zapište vše najednou.';

  @override
  String get addFirstItem => 'Přidat první kousek';

  @override
  String get logging => 'Zapisování…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Zapsat na dnešek $_temp0';
  }

  @override
  String get dateAndNote => 'Datum a poznámka';

  @override
  String selectItemLabel(String name) {
    return 'Vybrat $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Nošení zapsáno · $day';
  }

  @override
  String get undoWearFailed =>
      'Zápis nošení se nepodařilo zrušit. Zkuste to prosím znovu.';

  @override
  String get changeWearDateFailed =>
      'Datum se nepodařilo změnit. Zkuste to prosím znovu.';

  @override
  String wearDateChanged(String date) {
    return 'Nové datum: $date';
  }

  @override
  String get changeBasketFailed =>
      'Koš na prádlo se nepodařilo upravit. Zkuste to prosím znovu.';

  @override
  String get removedFromBasket => 'Odebráno z koše na prádlo';

  @override
  String get addedToBasket => 'Přidáno do koše na prádlo';

  @override
  String get editNoteFailed =>
      'Poznámku se nepodařilo upravit. Zkuste to prosím znovu.';

  @override
  String get noteEdited => 'Poznámka upravena';

  @override
  String get deleteWearFailed =>
      'Zápis nošení se nepodařilo smazat. Zkuste to prosím znovu.';

  @override
  String get wearDeleted => 'Zápis nošení smazán';

  @override
  String get archiveFailed =>
      'Kousek se nepodařilo archivovat. Zkuste to prosím znovu.';

  @override
  String get itemArchived => 'Přesunuto do archivu. Historie zůstává';

  @override
  String get itemBackInWardrobe => 'Zpět v šatníku';

  @override
  String get deleteItemFailed =>
      'Kousek se nepodařilo smazat. Zkuste to prosím znovu.';

  @override
  String get itemDeleted => 'Kousek smazán ze šatníku';

  @override
  String get itemLoadFailed => 'Kousek se nepodařilo načíst';

  @override
  String get menuEdit => 'Upravit';

  @override
  String get menuUnarchive => 'Vrátit do šatníku';

  @override
  String get menuArchive => 'Archivovat';

  @override
  String get menuDelete => 'Smazat';

  @override
  String get logWear => 'Zapsat nošení';

  @override
  String get logWearShort => 'Zapsat nošení';

  @override
  String get removeFromBasketShort => 'Odebrat z praní';

  @override
  String get wearHistory => 'Historie nošení';

  @override
  String get archivedStatus => 'Archivováno';

  @override
  String get archivedNotice =>
      'Nezobrazuje se v šatníku, statistikách ani koši na prádlo. Historie nošení a praní zůstává.';

  @override
  String get archiveDialogTitle => 'Archivovat tento kousek?';

  @override
  String get archiveDialogBody =>
      'Nebude se zobrazovat v šatníku, statistikách ani koši na prádlo.\nFotka i historie nošení a praní zůstanou.\nZ archivu ho můžete kdykoli vrátit.';

  @override
  String get archiveReasonOptional => 'Důvod (nepovinné)';

  @override
  String get archiveConfirm => 'Archivovat';

  @override
  String get deleteWearTitle => 'Smazat tento zápis nošení?';

  @override
  String get deleteWearBody =>
      'Upraví se i počet nošení a stav kousku. Tuto akci nelze vrátit zpět.';

  @override
  String get delete => 'Smazat';

  @override
  String get deleteItemTitle => 'Smazat tento kousek?';

  @override
  String get deleteItemBody =>
      'Smaže se fotka i celá historie nošení a praní.\nTuto akci nelze vrátit zpět.\nChcete-li historii zachovat, použijte „Archivovat“.';

  @override
  String get editNote => 'Upravit poznámku';

  @override
  String get editNoteSubtitle =>
      'Změní se jen poznámka u tohoto zápisu. Počty a stav zůstanou stejné.';

  @override
  String get editNoteExample => 'např. Akce venku, trochu teplo';

  @override
  String get noPhotoHint => 'Bez fotky · Přidáte ji v úpravách';

  @override
  String get editDate => 'Upravit datum';

  @override
  String get deleteLog => 'Smazat zápis';

  @override
  String get historyLoadFailed => 'Historii nošení se nepodařilo načíst';

  @override
  String get historyEmpty => 'Zatím tu nejsou žádné zápisy.';

  @override
  String get eventWashed => 'Vypráno';

  @override
  String get wearLog => 'Nošeno';

  @override
  String get manageLog => 'Spravovat zápis';

  @override
  String get wearsSinceWash => 'Nošení od praní';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Cíl: vyprat po $n nošeních',
      many: '• Cíl: vyprat po $n nošení',
      few: '• Cíl: vyprat po $n nošeních',
      one: '• Cíl: vyprat po $n nošení',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Celkem nošení';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Naposledy práno';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Vypráno: $_temp0';
  }

  @override
  String get washFailed =>
      'Kousky se nepodařilo označit jako vyprané. Zkuste to prosím znovu.';

  @override
  String get laundryIntro =>
      'Přidané kousky a ty, které potřebují vyprat.\nRozdělte je podle barvy a údržby a po vyprání je označte jako hotové.';

  @override
  String get washing => 'Označování jako vyprané…';

  @override
  String get markSelectedWashed => 'Označit vybrané jako vyprané';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'K vyprání: $_temp0';
  }

  @override
  String get clearSelection => 'Zrušit výběr';

  @override
  String get selectAll => 'Vybrat vše';

  @override
  String get laundryEmpty => 'Není co prát.';

  @override
  String get clearGroup => 'Zrušit výběr skupiny';

  @override
  String get selectGroup => 'Vybrat skupinu';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Zobrazit $name, $category · $care, nošeno $wears/$cycle';
  }

  @override
  String get backupSubject => 'Záloha Closetimo';

  @override
  String get backupCreating => 'Vytváříme soubor zálohy';

  @override
  String get backupFailed => 'Zálohování se nezdařilo';

  @override
  String get backupExportFailed => 'Soubor zálohy se nepodařilo exportovat';

  @override
  String get backupCanceled => 'Zálohování zrušeno';

  @override
  String get backupExported => 'Soubor zálohy exportován';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotek nenalezeno',
      many: '$n fotky nenalezeno',
      few: '$n fotky nenalezeny',
      one: '$n fotka nenalezena',
    );
    return 'Soubor zálohy exportován · $_temp0';
  }

  @override
  String get restoreCanceled => 'Obnovení zrušeno';

  @override
  String get backupChecking => 'Kontrolujeme soubor zálohy';

  @override
  String get restoreUnavailable => 'Nelze obnovit';

  @override
  String get restoring => 'Obnovujeme data';

  @override
  String get restoreFailed => 'Obnovení se nezdařilo';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items kousků',
      many: '$items kousku',
      few: '$items kousky',
      one: '$items kousek',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs zápisů',
      many: '$logs zápisu',
      few: '$logs zápisy',
      one: '$logs zápis',
    );
    return 'Záloha obnovena · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Soubor zálohy nelze přečíst.\nMůže být poškozený nebo to není záloha Closetimo.';

  @override
  String get backupErrorNewer =>
      'Tato záloha vznikla v novější verzi aplikace.\nAktualizujte aplikaci a zkuste to znovu.';

  @override
  String get backupErrorVersion => 'Tento formát zálohy není podporován.';

  @override
  String get backupErrorStorage =>
      'Nedostatek místa v úložišti.\nUvolněte místo a zkuste to znovu.';

  @override
  String get backupErrorIo =>
      'Soubor se nepodařilo zpracovat.\nZkuste to prosím později.';

  @override
  String get backupErrorUnknown =>
      'Něco se pokazilo.\nZkuste to prosím později.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nVaše stávající data se nezměnila.';
  }

  @override
  String get restoreDialogTitle => 'Obnovit ze zálohy?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Záloha: $created\nKousky: $items · Zápisy: $logs · Fotky: $photos\n\nVáš současný šatník (kousky: $currentItems · zápisy: $currentLogs)\nse smaže a nahradí zálohou.\nTuto akci nelze vrátit zpět.';
  }

  @override
  String get restore => 'Obnovit';

  @override
  String get browserOpenFailed =>
      'Prohlížeč se nepodařilo otevřít. Zkuste to prosím později.';

  @override
  String get settingsLoadFailed => 'Nastavení se nepodařilo načíst';

  @override
  String get settingsIntro => 'Přizpůsobte si aplikaci podle sebe.';

  @override
  String get manageItemsSection => 'Správa kousků';

  @override
  String get manageTags => 'Správa štítků';

  @override
  String get dataSection => 'Data';

  @override
  String get dataSectionCaption =>
      'Zálohy se ukládají jen na místo, které zvolíte (Soubory, iCloud Drive, Google Drive apod.). Obsahují fotky oblečení a historii.';

  @override
  String get backupData => 'Zálohovat data';

  @override
  String get restoreFromBackup => 'Obnovit ze zálohy';

  @override
  String get otherSection => 'Ostatní';

  @override
  String get privacyPolicy => 'Zásady ochrany osobních údajů';

  @override
  String get appInfo => 'Verze aplikace';

  @override
  String get photoAnalysisSection => 'Analýza fotek';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Fotky se analyzují jen v tomto zařízení a nikdy ho neopouštějí. Google ML Kit může Googlu odesílat diagnostické údaje (např. model zařízení a údaje o výkonu). Výsledky jsou jen návrhy, které můžete kdykoli změnit.';

  @override
  String get photoAnalysisCaption =>
      'Fotky se analyzují jen v tomto zařízení a nikam se neodesílají. Výsledky jsou jen návrhy, které můžete kdykoli změnit.';

  @override
  String get suggestPhotoColors => 'Navrhovat barvy z fotek';

  @override
  String get alwaysOn => 'Vždy zapnuto';

  @override
  String get autoRemoveBackground => 'Odstraňovat pozadí fotek';

  @override
  String get onDeviceAi => 'Podrobná analýza pomocí AI v zařízení';

  @override
  String get onDeviceAiPreparing =>
      'Podrobná analýza pomocí AI v zařízení (příprava modelu)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'K použití zapněte Apple Intelligence';

  @override
  String get curatorInitial => 'M';

  @override
  String get curatorName => 'Můj profil';

  @override
  String get curatorSinceToday => 'Společně teprve začínáme';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n měsíců',
      many: '$n měsíce',
      few: '$n měsíce',
      one: '$n měsíc',
    );
    return 'Společně už $_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Připomenutí se nepodařilo změnit. Zkuste to prosím znovu.';

  @override
  String get notificationsDeniedTitle => 'Oznámení jsou vypnutá';

  @override
  String get notificationsDeniedBody =>
      'Povolte oznámení pro Closetimo v nastavení telefonu a pak připomenutí znovu zapněte.';

  @override
  String get close => 'Zavřít';

  @override
  String get openSettings => 'Otevřít nastavení';

  @override
  String get openSettingsFailed => 'Nastavení telefonu se nepodařilo otevřít.';

  @override
  String get remindersSection => 'Připomenutí';

  @override
  String get remindersCaption =>
      'Plánují se jen v tomto zařízení, bez internetu.';

  @override
  String get laundryReminder => 'Připomenutí praní';

  @override
  String get laundryReminderDescription => 'Když máte co prát';

  @override
  String get weeklyReport => 'Týdenní přehled šatníku';

  @override
  String get weeklyReportDescription =>
      'Každou neděli souhrn toho, co jste nosili';

  @override
  String get unwornReminder => 'Nenošené kousky';

  @override
  String unwornReminderDescription(int days) {
    return 'Každou první sobotu v měsíci kousky nenošené déle než $days dní';
  }

  @override
  String get reminderTime => 'Čas připomenutí';

  @override
  String get reminderTimeHint =>
      'Všechna zapnutá připomenutí přijdou v tento čas.';

  @override
  String get mergeTagsTitle => 'Sloučit štítky?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return 'Štítek „$from“ ($fromCount) se sloučí do „$to“ ($toCount). Kouskům s oběma štítky zůstane jen jeden.';
  }

  @override
  String get merge => 'Sloučit';

  @override
  String get changeTagFailed =>
      'Štítek se nepodařilo změnit. Zkuste to prosím znovu.';

  @override
  String tagMerged(String tag) {
    return 'Sloučeno do „$tag“';
  }

  @override
  String tagRenamed(String tag) {
    return 'Přejmenováno na „$tag“';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Smazat štítek „$tag“?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousků',
      one: '$n kousku',
    );
    return 'Štítek se odebere u $_temp0. Oblečení i historie nošení zůstanou.';
  }

  @override
  String get deleteTagConfirm => 'Smazat';

  @override
  String get deleteTagFailed =>
      'Štítek se nepodařilo smazat. Zkuste to prosím znovu.';

  @override
  String tagDeleted(String tag) {
    return 'Štítek „$tag“ smazán';
  }

  @override
  String get tagsLoadFailed => 'Štítky se nepodařilo načíst';

  @override
  String get tagManageIntro =>
      'Přejmenování se projeví u všech kousků se štítkem. Použijete-li existující název, oba štítky se sloučí. Smazáním štítku o oblečení ani historii nošení nepřijdete.';

  @override
  String get tagsEmpty =>
      'Zatím žádné štítky.\nPřidáte je při úpravě kousku nebo výběrem více kousků v šatníku.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Přejmenovat „$tag“';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Smazat „$tag“';
  }

  @override
  String get renameTagTitle => 'Přejmenovat štítek';

  @override
  String get newName => 'Nový název';

  @override
  String get change => 'Přejmenovat';

  @override
  String bucketAll(String bucket) {
    return 'Vše: $bucket';
  }

  @override
  String get readyToWear => 'K nošení';

  @override
  String seasonItems(String season) {
    return 'Sezóna: $season';
  }

  @override
  String get all => 'Vše';

  @override
  String get noTagToRemove => 'Žádný z kousků tento štítek neměl';

  @override
  String get tagAlreadyAttached => 'Všechny kousky už ho mají';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Štítek $tag odebrán · $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Štítek $tag přidán · $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Upravit štítky · $_temp0';
  }

  @override
  String get tagsToAdd => 'Štítky k přidání';

  @override
  String get newTagHint => 'Nový štítek (např. černá, léto)';

  @override
  String get attach => 'Přidat';

  @override
  String get attachExistingTags => 'Přidat už použitý štítek';

  @override
  String get detachFromSelected => 'Odebrat z vybraných kousků';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Odebrat štítek $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Odebráním štítku o oblečení ani historii nošení nepřijdete.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Zpracovává se $_temp0…';
  }

  @override
  String selectedCount(int n) {
    return 'Vybráno: $n';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtr: $summary';
  }

  @override
  String get resetSelection => 'Zrušit výběr';

  @override
  String get exitSelection => 'Ukončit výběr';

  @override
  String get actionFailed =>
      'Akci se nepodařilo dokončit. Zkuste to prosím znovu.';

  @override
  String get logWearFailedKeepSelection =>
      'Nošení se nepodařilo zapsat. Výběr zůstal beze změny.';

  @override
  String skippedItems(int n) {
    return ' (vynecháno: $n)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Zapsáno: $_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Do koše na prádlo se nepodařilo přidat. Zkuste to prosím znovu.';

  @override
  String get allInBasketAlready => 'Všechny už jsou v koši na prádlo';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Přidáno do koše na prádlo: $_temp0';
  }

  @override
  String get noSearchResults => 'Žádné odpovídající kousky.';

  @override
  String get wardrobeEmpty =>
      'Zatím žádné kousky.\nPrvní přidáte klepnutím na + nahoře.';

  @override
  String get myWardrobe => 'Můj šatník';

  @override
  String get wardrobeIntro =>
      'Vaše kolekce uspořádaná podle čistoty a četnosti nošení.';

  @override
  String get wardrobeLoadFailed => 'Šatník se nepodařilo načíst';

  @override
  String get addToBasketShort => 'Dát do praní';

  @override
  String get detailFilter => 'Filtry';

  @override
  String get detailFilterHint =>
      'V jednom řádku stačí shoda s kteroukoli hodnotou, podmínky z různých řádků ale musí platit všechny.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků',
      many: '$n kousku',
      few: '$n kousky',
      one: '$n kousek',
    );
    return 'Zobrazit $_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n výsledků',
      many: '$n výsledku',
      few: '$n výsledky',
      one: '$n výsledek',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Zrušit filtry';

  @override
  String get todayWearLogged => 'Dnešní nošení zapsáno';

  @override
  String quickActionsLabel(String name) {
    return 'Rychlé akce: $name';
  }

  @override
  String get removeFromBasket => 'Odebrat z koše na prádlo';

  @override
  String get addToBasket => 'Přidat do koše na prádlo';

  @override
  String get findByTag => 'Hledat podle štítku';

  @override
  String get findByTagHint =>
      'Zobrazí kousky s kterýmkoli z vybraných štítků. Funguje spolu s filtry kategorie a příležitosti.';

  @override
  String get showAll => 'Zobrazit vše';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n štítků',
      many: '$n štítku',
      few: '$n štítky',
      one: '$n štítek',
    );
    return 'Použít $_temp0';
  }

  @override
  String detailFilterActive(int n) {
    return 'Filtry, použito: $n';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Kousky se sezónou „$season“ nebo bez nastavené sezóny.';
  }

  @override
  String get readyFilterHint =>
      'Kousky, které ještě nepotřebují vyprat a nejsou v koši na prádlo. Vychází se z vašich zápisů, skutečný stav proto raději zkontrolujte.';

  @override
  String get searchHint => 'Název, barva, značka, štítek';

  @override
  String get clearSearch => 'Vymazat hledání';

  @override
  String tagFilterSingle(String tag) {
    return 'Štítek: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n štítků',
      many: '$n štítku',
      few: '$n štítky',
      one: '$n štítek',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Stav';

  @override
  String get sortRecentShort => 'Naposledy nošené';

  @override
  String get sortMostWornShort => 'Nejnošenější';

  @override
  String get sortStatus => 'Řazení: Stav (nejdřív čisté)';

  @override
  String get sortRecent => 'Řazení: Naposledy nošené';

  @override
  String get sortMostWorn => 'Řazení: Nejnošenější';

  @override
  String get sortPicker => 'Zvolit řazení';

  @override
  String sortLabel(String sort) {
    return 'Řazení: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Aplikaci se nepodařilo spustit.\n$error';
  }

  @override
  String get subTypeTshirt => 'Tričko';

  @override
  String get subTypeShirt => 'Košile nebo halenka';

  @override
  String get subTypeKnit => 'Svetr';

  @override
  String get subTypeSweatshirt => 'Mikina';

  @override
  String get subTypeHoodie => 'Mikina s kapucí';

  @override
  String get subTypeSleeveless => 'Tílko';

  @override
  String get subTypePolo => 'Polokošile';

  @override
  String get subTypeJeans => 'Džíny';

  @override
  String get subTypeSlacks => 'Společenské kalhoty';

  @override
  String get subTypeCottonPants => 'Chino kalhoty';

  @override
  String get subTypeShorts => 'Kraťasy';

  @override
  String get subTypeSkirt => 'Sukně';

  @override
  String get subTypeJogger => 'Tepláky';

  @override
  String get subTypeLeggings => 'Legíny';

  @override
  String get subTypeCoat => 'Kabát';

  @override
  String get subTypePadding => 'Prošívaná bunda';

  @override
  String get subTypeJacket => 'Bunda';

  @override
  String get subTypeBlazer => 'Sako';

  @override
  String get subTypeJumper => 'Lehká bunda';

  @override
  String get subTypeCardigan => 'Kardigan';

  @override
  String get subTypeVest => 'Vesta';

  @override
  String get subTypeDress => 'Šaty';

  @override
  String get subTypeJumpsuit => 'Overal';

  @override
  String get subTypeSneakers => 'Tenisky';

  @override
  String get subTypeDressShoes => 'Společenské boty';

  @override
  String get subTypeBoots => 'Vysoké boty';

  @override
  String get subTypeSandals => 'Sandály nebo pantofle';

  @override
  String get subTypeLoafers => 'Mokasíny';

  @override
  String get subTypeBackpack => 'Batoh';

  @override
  String get subTypeShoulderBag => 'Kabelka na rameno';

  @override
  String get subTypeToteBag => 'Tote bag';

  @override
  String get subTypeCrossBag => 'Crossbody kabelka';

  @override
  String get subTypeClutch => 'Psaníčko';

  @override
  String get subTypeHat => 'Čepice nebo klobouk';

  @override
  String get subTypeScarf => 'Šála nebo šátek';

  @override
  String get subTypeBelt => 'Pásek';

  @override
  String get subTypeGloves => 'Rukavice';

  @override
  String get subTypeSocks => 'Ponožky';

  @override
  String get subTypeJewelry => 'Šperky';

  @override
  String get subTypeWatch => 'Hodinky';

  @override
  String get subTypeEyewear => 'Brýle';

  @override
  String get subTypeTie => 'Kravata';

  @override
  String get colorBlack => 'Černá';

  @override
  String get colorWhite => 'Bílá';

  @override
  String get colorGray => 'Šedá';

  @override
  String get colorIvory => 'Slonovinová';

  @override
  String get colorBeige => 'Béžová';

  @override
  String get colorCamel => 'Velbloudí';

  @override
  String get colorBrown => 'Hnědá';

  @override
  String get colorNavy => 'Tmavě modrá';

  @override
  String get colorBlue => 'Modrá';

  @override
  String get colorSkyblue => 'Světle modrá';

  @override
  String get colorDenim => 'Džínová';

  @override
  String get colorGreen => 'Zelená';

  @override
  String get colorKhaki => 'Khaki';

  @override
  String get colorRed => 'Červená';

  @override
  String get colorBurgundy => 'Vínová';

  @override
  String get colorPink => 'Růžová';

  @override
  String get colorPurple => 'Fialová';

  @override
  String get colorYellow => 'Žlutá';

  @override
  String get colorOrange => 'Oranžová';

  @override
  String get materialCotton => 'Bavlna';

  @override
  String get materialWool => 'Vlna nebo pletenina';

  @override
  String get materialCashmere => 'Kašmír';

  @override
  String get materialDenim => 'Džínovina';

  @override
  String get materialLeather => 'Kůže';

  @override
  String get materialLinen => 'Len';

  @override
  String get materialSilk => 'Hedvábí';

  @override
  String get materialSynthetic => 'Funkční nebo syntetický';

  @override
  String get patternSolid => 'Jednobarevný';

  @override
  String get patternStripe => 'Pruhovaný';

  @override
  String get patternCheck => 'Kostkovaný';

  @override
  String get patternDot => 'Puntíkovaný';

  @override
  String get patternGraphic => 'Potisk nebo logo';

  @override
  String get patternFloral => 'Květinový';

  @override
  String get categoryOuter => 'Svrchní oděvy';

  @override
  String get categoryTop => 'Vršky';

  @override
  String get categoryBottom => 'Kalhoty a sukně';

  @override
  String get categoryOnepiece => 'Šaty';

  @override
  String get categoryShoes => 'Boty';

  @override
  String get categoryBag => 'Tašky';

  @override
  String get categoryAccessory => 'Doplňky';

  @override
  String get categoryActivewear => 'Sportovní';

  @override
  String get categoryEtc => 'Ostatní';

  @override
  String get categoryUncategorized => 'Nezařazeno';

  @override
  String get bucketOthers => 'Další kategorie';

  @override
  String get seasonSpring => 'Jaro';

  @override
  String get seasonSummer => 'Léto';

  @override
  String get seasonAutumn => 'Podzim';

  @override
  String get seasonWinter => 'Zima';

  @override
  String get archiveReasonNone => 'Bez důvodu';

  @override
  String get archiveReasonSeasonal => 'Mimo sezónu';

  @override
  String get archiveReasonNoLongerOwned => 'Už ho nemám';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Na každý den';

  @override
  String get purposeWork => 'Práce';

  @override
  String get purposeOuting => 'Do společnosti';

  @override
  String get purposeFormal => 'Formální';

  @override
  String get purposeTravel => 'Cestování';

  @override
  String get purposeHome => 'Na doma';

  @override
  String get careDryClean => 'Chemické čištění';

  @override
  String get careMachine => 'Praní v pračce';

  @override
  String get careHandWash => 'Ruční praní';

  @override
  String get careUnspecified => 'Neurčeno';

  @override
  String get washGroupHandCare => 'Ruční praní nebo čistírna';

  @override
  String get washGroupDenim => 'Džínovina';

  @override
  String get washGroupLight => 'Bílé a světlé';

  @override
  String get washGroupDark => 'Tmavé a barevné';

  @override
  String get washGroupUnsorted => 'Bez barvy';

  @override
  String get untitledItem => 'Kousek bez názvu';

  @override
  String get autoNameGenericItem => 'Oblečení';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Dobré ráno';

  @override
  String get greetingAfternoon => 'Dobré odpoledne';

  @override
  String get greetingEvening => 'Dobrý večer';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Před $n dny',
      many: 'Před $n dne',
      few: 'Před $n dny',
      one: 'Před $n dnem',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Je čas prát';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Na vyprání čeká $n kousků.',
      many: 'Na vyprání čeká $n kousku.',
      few: 'Na vyprání čekají $n kousky.',
      one: 'Na vyprání čeká $n kousek.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Váš týdenní přehled šatníku';

  @override
  String get reminderWeeklyEmptyBody =>
      'Tento týden zatím žádné zápisy. Začněte tím, co máte dnes na sobě.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items kousků',
      many: '$items kousku',
      few: '$items kousky',
      one: '$items kousek',
    );
    return 'Tento týden jste nosili $_temp0, celkem $wears×.';
  }

  @override
  String get reminderUnwornTitle => 'Některým kouskům se po vás stýská';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kousků čeká už přes $days dní, až je zase obléknete.',
      many: '$n kousku čeká už přes $days dní, až ho zase obléknete.',
      few: '$n kousky čekají už přes $days dní, až je zase obléknete.',
      one: '$n kousek čeká už přes $days dní, až ho zase obléknete.',
    );
    return '$_temp0 Nepodíváte se do šatníku?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a nebo $b';
  }

  @override
  String filterColors(String values) {
    return 'Barva: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Sezóna: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Příležitost: $value';
  }

  @override
  String filterTags(String values) {
    return 'Štítky: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Hledání „$query“';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo používá fotoaparát k focení oblečení, které si přidáte do šatníku. Fotky se ukládají jen v tomto zařízení.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo potřebuje přístup k fotkám, abyste si mohli do šatníku přidat snímky oblečení. Vybrané fotky se ukládají jen v tomto zařízení.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=tričko,trička,triko,trika,tshirt,t-shirt;shirt=košile,halenka,halenky,blůza,blůzka;knit=svetr,svetry,svetřík,pulovr,rolák,úplet;sweatshirt=mikina,mikiny;hoodie=mikina s kapucí,mikiny s kapucí,hoodie;sleeveless=tílko,tílka,top bez rukávů,nátělník;polo=polokošile,polo,polo tričko;jeans=džíny,džínsy,rifle,jeansy,jeans,džínové kalhoty,riflové kalhoty;slacks=společenské kalhoty,oblekové kalhoty,kalhoty s puky,kalhoty;cotton_pants=chino,chinos,chino kalhoty,plátěné kalhoty,manšestráky,kapsáče,cargo kalhoty;shorts=kraťasy,šortky,bermudy;skirt=sukně,sukýnka,minisukně;jogger=tepláky,teplákové kalhoty,joggery;leggings=legíny,leginy,legínsy,leggings;coat=kabát,kabáty,kabátek,plášť,trenčkot,baloňák;padding=prošívaná bunda,péřovka,péřová bunda,zimní bunda,parka;jacket=bunda,bundy,větrovka,šusťákovka,křivák,džíska;blazer=sako,saka,blejzr,blazer;jumper=bomber,bombera,lehká bunda;cardigan=kardigan,kardigany,cardigan,propínací svetr;vest=vesta,vesty,vestička;dress=šaty,šatičky;jumpsuit=overal,overaly,jumpsuit;sneakers=tenisky,teniska,sneakersy,botasky,kecky,plátěnky;dress_shoes=lodičky,polobotky,společenské boty,podpatky,balerínky,baleríny;boots=kozačky,kotníkové boty,vysoké boty,holínky,boots;sandals=sandály,sandálky,pantofle,žabky,nazouváky,crocsy;loafers=mokasíny,mokasína,loafersy;backpack=batoh,batohy,baťoh,batůžek;shoulder_bag=kabelka,kabelky,kabelka na rameno;tote_bag=plátěná taška,plátěnka,tote,nákupní taška,tote bag,shopper,shopperka;cross_bag=crossbody,crossbody kabelka,ledvinka,kabelka přes rameno,taška přes rameno;clutch=psaníčko,psaníčka,clutch;hat=čepice,klobouk,kšiltovka,kulich,baret,čepička,klobouček,klobouky;scarf=šála,šály,šátek,šátky,nákrčník;belt=pásek,pásky,opasek;gloves=rukavice,palčáky;socks=ponožky,ponožka,podkolenky;jewelry=šperk,šperky,náhrdelník,prsten,náušnice,náramek,řetízek,prstýnek,přívěsek,náramky;watch=hodinky;eyewear=brýle,sluneční brýle;tie=kravata,kravaty,motýlek';

  @override
  String get nameKeywordsColors =>
      'black=černá,černý,černé,černí;white=bílá,bílý,bílé;gray=šedá,šedý,šedé,šedivá,šedivý,šedivé,antracitová,antracitový,antracitové;ivory=slonovinová,slonovinový,slonovinové,slonová kost,smetanová,smetanový,smetanové,krémová,krémový,krémové;beige=béžová,béžový,béžové;camel=velbloudí,camel,karamelová,karamelový,karamelové;brown=hnědá,hnědý,hnědé;navy=námořnická,námořnická modrá,námořnický,námořnické,tmavě modrá,tmavě modrý,tmavě modré,tmavomodrá,tmavomodrý,tmavomodré,navy;blue=modrá,modrý,modré;skyblue=světle modrá,světle modrý,světle modré,světlemodrá,blankytná,blankytný,nebesky modrá,světlemodrý,světlemodré;denim=džínová modrá,denim;green=zelená,zelený,zelené;khaki=khaki,olivová,olivový,olivové;red=červená,červený,červené,rudá,rudý,rudé;burgundy=vínová,vínový,vínové,bordó,burgundy,bordová,bordový,bordové;pink=růžová,růžový,růžové;purple=fialová,fialový,fialové,levandulová,levandulový,levandulové,lila;yellow=žlutá,žlutý,žluté,hořčicová,hořčicový,hořčicové;orange=oranžová,oranžový,oranžové';

  @override
  String get nameKeywordsMaterials =>
      'cotton=bavlna,bavlny,bavlněná,bavlněný,bavlněné,manšestr,manšestrová,manšestrový,manšestrové;wool=vlna,vlny,vlněná,vlněný,vlněné,merino,pletená,pletený,pletené;cashmere=kašmír,kašmírová,kašmírový,kašmírové;denim=džínovina,džínová,džínový,džínové,riflová,riflový,riflové,denim;leather=kůže,kožená,kožený,kožené,semiš,semišová,semišový,semišové,koženka;linen=len,lněná,lněný,lněné;silk=hedvábí,hedvábná,hedvábný,hedvábné,satén,saténová,saténový,saténové;synthetic=polyester,polyesterová,polyesterový,polyesterové,nylon,nylonová,nylonový,fleece,fleecová,fleecový,softshell,gore-tex,funkční,syntetika,syntetická,syntetický,syntetické,nylonové,fleecové';

  @override
  String get nameKeywordsPatterns =>
      'solid=jednobarevná,jednobarevný,jednobarevné;stripe=pruhovaná,pruhovaný,pruhované,proužkovaná,proužkovaný,proužkované,pruhy,proužky,proužek,pruh;check=kostkovaná,kostkovaný,kostkované,károvaná,károvaný,kárované,kostka,káro,tartan;dot=puntíkovaná,puntíkovaný,puntíkované,puntíky,puntík,puntíkatá,puntíkatý,puntíkaté;graphic=potisk,s potiskem,logo,obrázek;floral=květinová,květinový,květinové,květovaná,květovaný,květované,květy,květiny';

  @override
  String get laundryTip1 =>
      'Len perte ve studené vodě, ochráníte tak jeho přírodní vlákna.';

  @override
  String get laundryTip2 =>
      'Kašmírové svetry perte ručně a sušte rozložené naplocho ve stínu.';

  @override
  String get laundryTip3 =>
      'Džínovinu obraťte naruby a perte ve studené vodě, bude pomaleji blednout.';

  @override
  String get laundryTip4 =>
      'Hedvábným halenkám nejvíc svědčí jemný prací prostředek a ruční praní.';

  @override
  String get laundryTip5 =>
      'Tmavé oblečení třiďte podle barev a poprvé ho perte zvlášť.';

  @override
  String get laundryTip6 =>
      'Vlněné kabáty nechte na konci sezóny chemicky vyčistit a uložte je na vzdušné místo.';

  @override
  String get laundryTip7 =>
      'Bílá trička nechte krátce schnout na slunci, déle zůstanou zářivě bílá.';

  @override
  String get laundryTip8 =>
      'Těžké látky, jako jsou ručníky a lůžkoviny, perte zvlášť, omezíte tím tření.';

  @override
  String get laundryTip9 =>
      'O něco kratší odstřeďování je k oblečení šetrnější.';

  @override
  String get laundryTip10 =>
      'Než nošené oblečení uklidíte, nechte ho 30 minut vyvětrat, aby se v něm neusadily pachy.';
}
