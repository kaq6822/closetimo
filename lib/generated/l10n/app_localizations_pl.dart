// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get itemDetailTitle => 'Szczegóły ubrania';

  @override
  String get editItemTitle => 'Edytuj ubranie';

  @override
  String get reminderChannelName => 'Przypomnienia o szafie';

  @override
  String get reminderChannelDescription =>
      'Przypomnienia o praniu, raporcie tygodniowym i nienoszonych ubraniach';

  @override
  String get errorDataSafeRetry =>
      'Zapisane dane są bezpieczne. Spróbuj ponownie.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get navHome => 'Start';

  @override
  String get navWardrobe => 'Szafa';

  @override
  String get navLaundry => 'Pranie';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String colorSwatchLabel(String color) {
    return 'Kolor: $color';
  }

  @override
  String get cancel => 'Anuluj';

  @override
  String get statusClean => 'Czyste';

  @override
  String get statusNeedsWash => 'Do prania';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Wstecz';

  @override
  String get addItemAction => 'Dodaj ubranie';

  @override
  String get wearDate => 'Data noszenia';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Noszone: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisz $n wybranego ubrania pod tą samą datą.',
      many: 'Zapisz $n wybranych ubrań pod tą samą datą.',
      few: 'Zapisz $n wybrane ubrania pod tą samą datą.',
      one: 'Zapisz wybrane ubranie pod tą datą.',
    );
    return '$_temp0 Notatkę możesz zostawić pustą.';
  }

  @override
  String get wearSheetSingleHint =>
      'Jeśli chcesz, dodaj krótką notatkę albo zostaw puste pole.';

  @override
  String get wearNoteExample => 'np. Spotkanie w biurze, trochę za ciepło';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisz $n ubrania',
      many: 'Zapisz $n ubrań',
      few: 'Zapisz $n ubrania',
      one: 'Zapisz 1 ubranie',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Zapisz';

  @override
  String get today => 'Dzisiaj';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get pickDate => 'Wybierz datę';

  @override
  String get itemNotFound => 'Nie znaleziono ubrania';

  @override
  String get photoLoadFailed =>
      'Nie udało się wczytać zdjęcia. Sprawdź dostęp do zdjęć.';

  @override
  String get photoAddFailed => 'Nie udało się dodać zdjęć. Spróbuj ponownie.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n ubrania.',
      many: 'Dodano $n ubrań.',
      few: 'Dodano $n ubrania.',
      one: 'Dodano 1 ubranie.',
    );
    return '$_temp0 Uporządkować po kolei?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n ubrania.',
      many: 'Dodano $n ubrań.',
      few: 'Dodano $n ubrania.',
      one: 'Dodano 1 ubranie.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: 'Nie udało się dodać $failed zdjęcia',
      many: 'Nie udało się dodać $failed zdjęć',
      few: 'Nie udało się dodać $failed zdjęć',
      one: 'Nie udało się dodać 1 zdjęcia',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Odrzucić zmiany?';

  @override
  String get discardFormBody => 'Wprowadzone dotąd dane przepadną.';

  @override
  String get keepEditing => 'Edytuj dalej';

  @override
  String get discard => 'Odrzuć';

  @override
  String get editFailed => 'Nie udało się zapisać zmian. Spróbuj ponownie.';

  @override
  String get addFailed => 'Nie udało się dodać ubrania. Spróbuj ponownie.';

  @override
  String get itemUpdated => 'Zaktualizowano ubranie';

  @override
  String get savedAddNext => 'Zapisano. Dodaj kolejne ubranie';

  @override
  String get itemAdded => 'Dodano do szafy';

  @override
  String get required => 'Wymagane';

  @override
  String get nameOrPhotoHint => 'Wystarczy nazwa lub zdjęcie';

  @override
  String autoNameHint(String name) {
    return 'Zostaw puste, aby zapisać jako „$name”';
  }

  @override
  String get editItemSubtitle => 'Edycja ubrania';

  @override
  String get newItemSubtitle => 'Nowe ubranie';

  @override
  String get save => 'Zapisz';

  @override
  String get addMultiplePhotos => 'Dodaj kilka naraz';

  @override
  String get itemNameLabel => 'Nazwa';

  @override
  String get itemNameExample => 'np. Beżowy wełniany płaszcz';

  @override
  String get categoryLabel => 'Kategoria';

  @override
  String get optional => 'Opcjonalne';

  @override
  String get subTypeLabel => 'Rodzaj';

  @override
  String get categoryHint =>
      'Jeszcze nie wiesz? Możesz zostawić bez kategorii.';

  @override
  String get colorLabel => 'Kolor';

  @override
  String get pickedFromPhoto =>
      'Rozpoznano na zdjęciu. Zmień, jeśli się nie zgadza';

  @override
  String get colorLimitHint => 'Maks. 3. Pierwszy to kolor główny';

  @override
  String get seasonLabel => 'Sezon';

  @override
  String get purposeLabel => 'Okazja';

  @override
  String get brandLabel => 'Marka';

  @override
  String get brandExample => 'np. ZARA';

  @override
  String get materialLabel => 'Materiał';

  @override
  String get patternLabel => 'Wzór';

  @override
  String get tagLabel => 'Tagi';

  @override
  String get tagNote => 'Miejsca, okazje, cokolwiek';

  @override
  String get washCycleLabel => 'Częstotliwość prania';

  @override
  String get washCycleOnHint =>
      'Po tylu założeniach pojawi się oznaczenie „Do prania”.';

  @override
  String get washCycleOffHint =>
      'Gdy ubranie wymaga prania, samodzielnie dodaj je do kosza na pranie.';

  @override
  String get careMethodLabel => 'Sposób prania';

  @override
  String get careMethodHint =>
      'Zawsze przestrzegaj zaleceń z metki. Nie masz pewności? Zostaw nieokreślone.';

  @override
  String get purchaseDate => 'Data zakupu';

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get addItemSubmit => 'Dodaj ubranie';

  @override
  String get saveAndAddNext => 'Zapisz i dodaj kolejne';

  @override
  String get moreInfoOptional => 'Więcej szczegółów (opcjonalnie)';

  @override
  String get moreInfoSummary =>
      'Marka · Materiał · Wzór · Tagi · Częstotliwość prania · Sposób prania · Data zakupu';

  @override
  String get trackByWears => 'Według liczby założeń';

  @override
  String get pickPurchaseDate => 'Wybierz datę zakupu';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Przygotowywanie zdjęć… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Usuwanie tła i rozpoznawanie kolorów';

  @override
  String get saveFailed => 'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Uporządkowano $n ubrania',
      many: 'Uporządkowano $n ubrań',
      few: 'Uporządkowano $n ubrania',
      one: 'Uporządkowano 1 ubranie',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Uporządkuj ubrania';

  @override
  String get later => 'Później';

  @override
  String get saveAndFinish => 'Zapisz i zakończ';

  @override
  String get saveAndNext => 'Zapisz i dalej';

  @override
  String get nothingToSort => 'Nie ma nic do uporządkowania';

  @override
  String get goBackButton => 'Wróć';

  @override
  String get allSeasons => 'Cały rok';

  @override
  String suggestedSeasons(String seasons) {
    return 'Sugestia: $seasons';
  }

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get chooseFromAlbum => 'Wybierz z albumu';

  @override
  String get useOriginalPhoto => 'Użyj oryginalnego zdjęcia';

  @override
  String get useOriginalPhotoHint => 'Pokazuje zdjęcie bez zmian, razem z tłem';

  @override
  String get removePhoto => 'Usuń zdjęcie';

  @override
  String get changeItemPhoto => 'Zmień zdjęcie ubrania';

  @override
  String get addItemPhoto => 'Dodaj zdjęcie ubrania';

  @override
  String get addPhotoHint => 'Dodaj zdjęcie, a my rozpoznamy kolory';

  @override
  String get analyzingPhoto => 'Analizowanie zdjęcia…';

  @override
  String removeTagLabel(String tag) {
    return 'Usuń tag $tag';
  }

  @override
  String get tagExample => 'np. czarny, lato';

  @override
  String get addTag => 'Dodaj tag';

  @override
  String attachTagLabel(String tag) {
    return 'Dodaj tag $tag';
  }

  @override
  String get wearCount => 'Liczba założeń';

  @override
  String get decreaseWearCount => 'Zmniejsz liczbę założeń';

  @override
  String get increaseWearCount => 'Zwiększ liczbę założeń';

  @override
  String itemUnarchived(String name) {
    return 'Przywrócono do szafy: $name';
  }

  @override
  String get unarchiveFailed =>
      'Nie udało się przywrócić do szafy. Spróbuj ponownie.';

  @override
  String get archiveTitle => 'Archiwum';

  @override
  String get archiveLoadFailed => 'Nie udało się wczytać archiwum';

  @override
  String get archiveIntro =>
      'Zarchiwizowane ubrania nie pojawiają się w szafie, statystykach na ekranie Start ani w koszu na pranie.\nIch historia noszenia i prania zostaje zachowana.';

  @override
  String get archiveEmpty => 'Brak zarchiwizowanych ubrań';

  @override
  String archivedOn(String date) {
    return 'W archiwum od $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noszone $n raza',
      many: 'Noszone $n razy',
      few: 'Noszone $n razy',
      one: 'Noszone 1 raz',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Pokaż: $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Przywróć do szafy: $name';
  }

  @override
  String get unarchiveShort => 'Przywróć';

  @override
  String get homeLoadFailed => 'Nie udało się wczytać szafy';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Twoja szafa dziś';

  @override
  String get laundryLoadFailed => 'Nie udało się wczytać kosza na pranie';

  @override
  String get laundryBasket => 'Kosz na pranie';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n czeka',
      many: '$n czeka',
      few: '$n czekają',
      one: '1 czeka',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return 'i jeszcze $n';
  }

  @override
  String get openLaundry => 'Przejdź do prania ›';

  @override
  String expertTip(String tip) {
    return 'Rada eksperta: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Kosz na pranie jest pusty. Przytrzymaj ubrania w szafie lub stuknij „Kosz na pranie” w szczegółach ubrania, aby zebrać je tutaj.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania do uporządkowania',
      many: '$n ubrań do uporządkowania',
      few: '$n ubrania do uporządkowania',
      one: '1 ubranie do uporządkowania',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Stuknij, aby ustawić kategorię, kolor i sezon';

  @override
  String get statTotal => 'Wszystkie ubrania';

  @override
  String get statClean => 'Czyste ubrania';

  @override
  String get statNeedsCare => 'Do prania';

  @override
  String get logWearFailed => 'Nie udało się zapisać wpisu. Spróbuj ponownie.';

  @override
  String get noLoggableItems => 'Brak ubrań do zapisania';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisano $n ubrania',
      many: 'Zapisano $n ubrań',
      few: 'Zapisano $n ubrania',
      one: 'Zapisano 1 ubranie',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Cofnij';

  @override
  String get wearLogUndone => 'Cofnięto wpis';

  @override
  String get itemsLoadFailed => 'Nie udało się wczytać ubrań';

  @override
  String get todayWearTitle => 'Noszone dzisiaj';

  @override
  String get todayWearEmptyHint => 'Dodaj ubrania i zapisuj tutaj, co nosisz.';

  @override
  String get todayWearHint =>
      'Stuknij to, co masz dziś na sobie, i zapisz wszystko naraz.';

  @override
  String get addFirstItem => 'Dodaj pierwsze ubranie';

  @override
  String get logging => 'Zapisywanie…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisz na dziś $n ubrania',
      many: 'Zapisz na dziś $n ubrań',
      few: 'Zapisz na dziś $n ubrania',
      one: 'Zapisz na dziś 1 ubranie',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Data i notatka';

  @override
  String selectItemLabel(String name) {
    return 'Wybierz: $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Oznaczono jako noszone · $day';
  }

  @override
  String get undoWearFailed => 'Nie udało się cofnąć wpisu. Spróbuj ponownie.';

  @override
  String get changeWearDateFailed =>
      'Nie udało się zmienić daty. Spróbuj ponownie.';

  @override
  String wearDateChanged(String date) {
    return 'Nowa data: $date';
  }

  @override
  String get changeBasketFailed =>
      'Nie udało się zaktualizować kosza na pranie. Spróbuj ponownie.';

  @override
  String get removedFromBasket => 'Usunięto z kosza na pranie';

  @override
  String get addedToBasket => 'Dodano do kosza na pranie';

  @override
  String get editNoteFailed =>
      'Nie udało się zmienić notatki. Spróbuj ponownie.';

  @override
  String get noteEdited => 'Zaktualizowano notatkę';

  @override
  String get deleteWearFailed =>
      'Nie udało się usunąć wpisu. Spróbuj ponownie.';

  @override
  String get wearDeleted => 'Usunięto wpis';

  @override
  String get archiveFailed =>
      'Nie udało się zarchiwizować ubrania. Spróbuj ponownie.';

  @override
  String get itemArchived =>
      'Przeniesiono do archiwum. Historia została zachowana';

  @override
  String get itemBackInWardrobe => 'Ubranie wróciło do szafy';

  @override
  String get deleteItemFailed =>
      'Nie udało się usunąć ubrania. Spróbuj ponownie.';

  @override
  String get itemDeleted => 'Usunięto ubranie z szafy';

  @override
  String get itemLoadFailed => 'Nie udało się wczytać ubrania';

  @override
  String get menuEdit => 'Edytuj';

  @override
  String get menuUnarchive => 'Przywróć do szafy';

  @override
  String get menuArchive => 'Archiwizuj';

  @override
  String get menuDelete => 'Usuń';

  @override
  String get logWear => 'Oznacz jako noszone';

  @override
  String get logWearShort => 'Oznacz jako noszone';

  @override
  String get removeFromBasketShort => 'Usuń z prania';

  @override
  String get wearHistory => 'Historia noszenia';

  @override
  String get archivedStatus => 'W archiwum';

  @override
  String get archivedNotice =>
      'Nie pojawia się w szafie, statystykach na ekranie Start ani w koszu na pranie. Historia noszenia i prania zostaje zachowana.';

  @override
  String get archiveDialogTitle => 'Zarchiwizować to ubranie?';

  @override
  String get archiveDialogBody =>
      'Nie będzie widoczne w szafie, statystykach na ekranie Start ani w koszu na pranie.\nZdjęcie oraz historia noszenia i prania zostaną zachowane.\nW każdej chwili możesz przywrócić je z archiwum.';

  @override
  String get archiveReasonOptional => 'Powód (opcjonalnie)';

  @override
  String get archiveConfirm => 'Archiwizuj';

  @override
  String get deleteWearTitle => 'Usunąć ten wpis?';

  @override
  String get deleteWearBody =>
      'Liczba założeń i stan ubrania też się zmienią. Tej operacji nie można cofnąć.';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteItemTitle => 'Usunąć to ubranie?';

  @override
  String get deleteItemBody =>
      'Zdjęcie oraz cała historia noszenia i prania zostaną usunięte.\nTej operacji nie można cofnąć.\nAby zachować historię, wybierz „Archiwizuj”.';

  @override
  String get editNote => 'Edytuj notatkę';

  @override
  String get editNoteSubtitle =>
      'Zmieni się tylko notatka tego wpisu. Liczba założeń i stan pozostaną bez zmian.';

  @override
  String get editNoteExample => 'np. Impreza w plenerze, trochę za ciepło';

  @override
  String get noPhotoHint => 'Brak zdjęcia · Dodaj je, wybierając Edytuj';

  @override
  String get editDate => 'Zmień datę';

  @override
  String get deleteLog => 'Usuń wpis';

  @override
  String get historyLoadFailed => 'Nie udało się wczytać historii noszenia';

  @override
  String get historyEmpty => 'Nie ma jeszcze żadnych wpisów.';

  @override
  String get eventWashed => 'Wyprane';

  @override
  String get wearLog => 'Noszone';

  @override
  String get manageLog => 'Zarządzaj wpisem';

  @override
  String get wearsSinceWash => 'Noszone od prania';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Cel: pranie po $n założenia',
      many: '• Cel: pranie po $n założeniach',
      few: '• Cel: pranie po $n założeniach',
      one: '• Cel: pranie po 1 założeniu',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Noszone łącznie';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Ostatnie pranie';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Wyprano $n ubrania',
      many: 'Wyprano $n ubrań',
      few: 'Wyprano $n ubrania',
      one: 'Wyprano 1 ubranie',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Nie udało się oznaczyć ubrań jako wypranych. Spróbuj ponownie.';

  @override
  String get laundryIntro =>
      'Ubrania dodane do kosza na pranie lub wymagające prania.\nPierz je według koloru i sposobu prania, a potem oznacz jako wyprane.';

  @override
  String get washing => 'Oznaczanie jako wyprane…';

  @override
  String get markSelectedWashed => 'Oznacz wybrane jako wyprane';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania do prania',
      many: '$n ubrań do prania',
      few: '$n ubrania do prania',
      one: '1 ubranie do prania',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Odznacz wszystko';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get laundryEmpty => 'Nie ma nic do prania.';

  @override
  String get clearGroup => 'Odznacz grupę';

  @override
  String get selectGroup => 'Zaznacz grupę';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Pokaż: $name, $category · $care, noszone $wears/$cycle';
  }

  @override
  String get backupSubject => 'Kopia zapasowa Closetimo';

  @override
  String get backupCreating => 'Tworzenie kopii zapasowej';

  @override
  String get backupFailed => 'Nie udało się utworzyć kopii zapasowej';

  @override
  String get backupExportFailed =>
      'Nie udało się wyeksportować kopii zapasowej';

  @override
  String get backupCanceled => 'Anulowano tworzenie kopii zapasowej';

  @override
  String get backupExported => 'Wyeksportowano kopię zapasową';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nie znaleziono $n zdjęcia',
      many: 'Nie znaleziono $n zdjęć',
      few: 'Nie znaleziono $n zdjęć',
      one: 'Nie znaleziono 1 zdjęcia',
    );
    return 'Wyeksportowano kopię zapasową · $_temp0';
  }

  @override
  String get restoreCanceled => 'Anulowano przywracanie';

  @override
  String get backupChecking => 'Sprawdzanie kopii zapasowej';

  @override
  String get restoreUnavailable => 'Nie można przywrócić';

  @override
  String get restoring => 'Przywracanie';

  @override
  String get restoreFailed => 'Nie udało się przywrócić';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items ubrania',
      many: '$items ubrań',
      few: '$items ubrania',
      one: '1 ubranie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs wpisu',
      many: '$logs wpisów',
      few: '$logs wpisy',
      one: '1 wpis',
    );
    return 'Przywrócono kopię zapasową · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Nie można odczytać kopii zapasowej.\nPlik może być uszkodzony lub nie być kopią zapasową Closetimo.';

  @override
  String get backupErrorNewer =>
      'Tę kopię utworzono w nowszej wersji aplikacji.\nZaktualizuj aplikację i spróbuj ponownie.';

  @override
  String get backupErrorVersion =>
      'Ten format kopii zapasowej nie jest obsługiwany.';

  @override
  String get backupErrorStorage =>
      'Za mało miejsca.\nZwolnij trochę pamięci i spróbuj ponownie.';

  @override
  String get backupErrorIo =>
      'Nie udało się przetworzyć pliku.\nSpróbuj ponownie później.';

  @override
  String get backupErrorUnknown =>
      'Coś poszło nie tak.\nSpróbuj ponownie później.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nObecne dane pozostały bez zmian.';
  }

  @override
  String get restoreDialogTitle => 'Przywrócić z kopii zapasowej?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Kopia zapasowa: $created\nUbrania: $items · Wpisy: $logs · Zdjęcia: $photos\n\nObecna szafa (ubrania: $currentItems · wpisy: $currentLogs)\nzostanie usunięta i zastąpiona kopią zapasową.\nTej operacji nie można cofnąć.';
  }

  @override
  String get restore => 'Przywróć';

  @override
  String get browserOpenFailed =>
      'Nie udało się otworzyć przeglądarki. Spróbuj ponownie później.';

  @override
  String get settingsLoadFailed => 'Nie udało się wczytać ustawień';

  @override
  String get settingsIntro => 'Dopasuj aplikację do siebie.';

  @override
  String get manageItemsSection => 'Zarządzanie ubraniami';

  @override
  String get manageTags => 'Zarządzaj tagami';

  @override
  String get dataSection => 'Dane';

  @override
  String get dataSectionCaption =>
      'Kopie zapasowe są zapisywane tylko w wybranym przez Ciebie miejscu (Pliki, iCloud Drive, Google Drive itp.). Zawierają zdjęcia ubrań i historię.';

  @override
  String get backupData => 'Utwórz kopię zapasową';

  @override
  String get restoreFromBackup => 'Przywróć z kopii zapasowej';

  @override
  String get otherSection => 'Inne';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get appInfo => 'Wersja aplikacji';

  @override
  String get photoAnalysisSection => 'Analiza zdjęć';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Zdjęcia są analizowane tylko na tym urządzeniu i nigdy go nie opuszczają. Google ML Kit może wysyłać do Google informacje diagnostyczne (np. model urządzenia i dane o wydajności). Wyniki to tylko sugestie, które możesz w każdej chwili zmienić.';

  @override
  String get photoAnalysisCaption =>
      'Zdjęcia są analizowane tylko na tym urządzeniu i nigdzie nie są wysyłane. Wyniki to tylko sugestie, które możesz w każdej chwili zmienić.';

  @override
  String get suggestPhotoColors => 'Sugeruj kolory ze zdjęć';

  @override
  String get alwaysOn => 'Zawsze włączone';

  @override
  String get autoRemoveBackground => 'Usuwaj tło ze zdjęć';

  @override
  String get onDeviceAi => 'Szczegółowa analiza AI na urządzeniu';

  @override
  String get onDeviceAiPreparing =>
      'Szczegółowa analiza AI na urządzeniu (przygotowywanie modelu)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Włącz Apple Intelligence, aby z tego korzystać';

  @override
  String get curatorInitial => 'I';

  @override
  String get curatorName => 'Ikona stylu';

  @override
  String get curatorSinceToday => 'Twoja przygoda właśnie się zaczyna';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Z nami od $n miesiąca',
      many: 'Z nami od $n miesięcy',
      few: 'Z nami od $n miesięcy',
      one: 'Z nami od 1 miesiąca',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Nie udało się zmienić przypomnienia. Spróbuj ponownie.';

  @override
  String get notificationsDeniedTitle => 'Powiadomienia są wyłączone';

  @override
  String get notificationsDeniedBody =>
      'Zezwól na powiadomienia Closetimo w ustawieniach telefonu, a potem włącz tę opcję ponownie.';

  @override
  String get close => 'Zamknij';

  @override
  String get openSettings => 'Otwórz ustawienia';

  @override
  String get openSettingsFailed => 'Nie udało się otworzyć ustawień telefonu.';

  @override
  String get remindersSection => 'Przypomnienia';

  @override
  String get remindersCaption =>
      'Planowane tylko na tym urządzeniu, bez internetu.';

  @override
  String get laundryReminder => 'Przypomnienie o praniu';

  @override
  String get laundryReminderDescription => 'Gdy masz ubrania do prania';

  @override
  String get weeklyReport => 'Tygodniowy raport o szafie';

  @override
  String get weeklyReportDescription =>
      'Twój tydzień w ubraniach, w każdą niedzielę';

  @override
  String get unwornReminder => 'Nienoszone ubrania';

  @override
  String unwornReminderDescription(int days) {
    return 'W pierwszą sobotę miesiąca: ubrania nienoszone od ponad $days dni';
  }

  @override
  String get reminderTime => 'Godzina przypomnień';

  @override
  String get reminderTimeHint =>
      'Wszystkie włączone przypomnienia przychodzą o tej godzinie.';

  @override
  String get mergeTagsTitle => 'Połączyć tagi?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return 'Tag „$from” ($fromCount) zostanie połączony z tagiem „$to” ($toCount). Na ubraniach z oboma tagami zostanie tylko jeden.';
  }

  @override
  String get merge => 'Połącz';

  @override
  String get changeTagFailed => 'Nie udało się zmienić tagu. Spróbuj ponownie.';

  @override
  String tagMerged(String tag) {
    return 'Połączono z tagiem „$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Zmieniono nazwę na „$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Usunąć tag „$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tag zostanie usunięty z $n ubrania.',
      many: 'Tag zostanie usunięty z $n ubrań.',
      few: 'Tag zostanie usunięty z $n ubrań.',
      one: 'Tag zostanie usunięty z 1 ubrania.',
    );
    return '$_temp0 Ubrania i historia noszenia zostaną zachowane.';
  }

  @override
  String get deleteTagConfirm => 'Usuń';

  @override
  String get deleteTagFailed => 'Nie udało się usunąć tagu. Spróbuj ponownie.';

  @override
  String tagDeleted(String tag) {
    return 'Usunięto tag „$tag”';
  }

  @override
  String get tagsLoadFailed => 'Nie udało się wczytać tagów';

  @override
  String get tagManageIntro =>
      'Zmiana nazwy tagu obejmie wszystkie ubrania, które go mają. Użycie istniejącej nazwy połączy oba tagi. Usunięcie tagu nie usuwa ubrań ani historii noszenia.';

  @override
  String get tagsEmpty =>
      'Nie masz jeszcze tagów.\nDodaj je podczas edycji ubrania lub zaznacz kilka ubrań w szafie.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania',
      many: '$n ubrań',
      few: '$n ubrania',
      one: '1 ubranie',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Zmień nazwę „$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Usuń „$tag”';
  }

  @override
  String get renameTagTitle => 'Zmień nazwę tagu';

  @override
  String get newName => 'Nowa nazwa';

  @override
  String get change => 'Zmień';

  @override
  String bucketAll(String bucket) {
    return 'Wszystkie: $bucket';
  }

  @override
  String get readyToWear => 'Gotowe do noszenia';

  @override
  String seasonItems(String season) {
    return 'Sezon: $season';
  }

  @override
  String get all => 'Wszystkie';

  @override
  String get noTagToRemove => 'Żadne z tych ubrań nie miało tego tagu';

  @override
  String get tagAlreadyAttached => 'Wszystkie ubrania mają już ten tag';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania',
      many: '$n ubrań',
      few: '$n ubrań',
      one: '1 ubrania',
    );
    return 'Usunięto tag $tag z $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania',
      many: '$n ubrań',
      few: '$n ubrań',
      one: '1 ubrania',
    );
    return 'Dodano tag $tag do $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Edytuj tagi $n ubrania',
      many: 'Edytuj tagi $n ubrań',
      few: 'Edytuj tagi $n ubrań',
      one: 'Edytuj tagi 1 ubrania',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tagi do dodania';

  @override
  String get newTagHint => 'Nowy tag (np. czarny, lato)';

  @override
  String get attach => 'Dodaj';

  @override
  String get attachExistingTags => 'Dodaj wcześniej używany tag';

  @override
  String get detachFromSelected => 'Usuń z wybranych ubrań';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania',
      many: '$n ubrań',
      few: '$n ubrania',
      one: '1 ubranie',
    );
    return 'Usuń tag $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Usunięcie tagu nie usuwa ubrań ani historii noszenia.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Przetwarzanie $n ubrania…',
      many: 'Przetwarzanie $n ubrań…',
      few: 'Przetwarzanie $n ubrań…',
      one: 'Przetwarzanie 1 ubrania…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return 'Wybrano: $n';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtr: $summary';
  }

  @override
  String get resetSelection => 'Odznacz';

  @override
  String get exitSelection => 'Zakończ zaznaczanie';

  @override
  String get actionFailed =>
      'Nie udało się wykonać tej operacji. Spróbuj ponownie.';

  @override
  String get logWearFailedKeepSelection =>
      'Nie udało się zapisać wpisu. Zaznaczenie pozostało bez zmian.';

  @override
  String skippedItems(int n) {
    return ' (pominięto: $n)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisano $n ubrania',
      many: 'Zapisano $n ubrań',
      few: 'Zapisano $n ubrania',
      one: 'Zapisano 1 ubranie',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Nie udało się dodać do kosza na pranie. Spróbuj ponownie.';

  @override
  String get allInBasketAlready => 'Wszystkie są już w koszu na pranie';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n ubrania do kosza na pranie',
      many: 'Dodano $n ubrań do kosza na pranie',
      few: 'Dodano $n ubrania do kosza na pranie',
      one: 'Dodano 1 ubranie do kosza na pranie',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Brak pasujących ubrań.';

  @override
  String get wardrobeEmpty =>
      'Nie masz jeszcze ubrań.\nStuknij + u góry, aby dodać pierwsze.';

  @override
  String get myWardrobe => 'Moja szafa';

  @override
  String get wardrobeIntro =>
      'Twoja kolekcja uporządkowana według czystości i częstości noszenia.';

  @override
  String get wardrobeLoadFailed => 'Nie udało się wczytać szafy';

  @override
  String get addToBasketShort => 'Dodaj do prania';

  @override
  String get detailFilter => 'Filtry';

  @override
  String get detailFilterHint =>
      'W jednym wierszu wystarczy dowolna z wybranych wartości, ale pasować musi każdy użyty wiersz.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Pokaż $n ubrania',
      many: 'Pokaż $n ubrań',
      few: 'Pokaż $n ubrania',
      one: 'Pokaż 1 ubranie',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n wyniku',
      many: '$n wyników',
      few: '$n wyniki',
      one: '1 wynik',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Resetuj filtry';

  @override
  String get todayWearLogged => 'Oznaczono jako noszone dzisiaj';

  @override
  String quickActionsLabel(String name) {
    return 'Szybkie działania: $name';
  }

  @override
  String get removeFromBasket => 'Usuń z kosza na pranie';

  @override
  String get addToBasket => 'Dodaj do kosza na pranie';

  @override
  String get findByTag => 'Szukaj po tagu';

  @override
  String get findByTagHint =>
      'Pokazuje ubrania z dowolnym z wybranych tagów. Działa razem z filtrami kategorii i okazji.';

  @override
  String get showAll => 'Pokaż wszystkie';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zastosuj $n tagu',
      many: 'Zastosuj $n tagów',
      few: 'Zastosuj $n tagi',
      one: 'Zastosuj 1 tag',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtry, $n aktywnego',
      many: 'Filtry, $n aktywnych',
      few: 'Filtry, $n aktywne',
      one: 'Filtry, 1 aktywny',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Ubrania oznaczone sezonem „$season” lub bez ustawionego sezonu.';
  }

  @override
  String get readyFilterHint =>
      'Ubrania, które nie wymagają jeszcze prania i nie są w koszu na pranie. To ocena na podstawie Twoich wpisów, więc sprawdź ich faktyczny stan.';

  @override
  String get searchHint => 'Szukaj: nazwa, kolor, marka, tag';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String tagFilterSingle(String tag) {
    return 'Tag: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tagu',
      many: '$n tagów',
      few: '$n tagi',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Stan';

  @override
  String get sortRecentShort => 'Ostatnio noszone';

  @override
  String get sortMostWornShort => 'Najczęściej noszone';

  @override
  String get sortStatus => 'Sortuj: Stan (najpierw czyste)';

  @override
  String get sortRecent => 'Sortuj: Ostatnio noszone';

  @override
  String get sortMostWorn => 'Sortuj: Najczęściej noszone';

  @override
  String get sortPicker => 'Wybierz sortowanie';

  @override
  String sortLabel(String sort) {
    return 'Sortuj: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Nie udało się uruchomić aplikacji.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Koszula lub bluzka';

  @override
  String get subTypeKnit => 'Sweter';

  @override
  String get subTypeSweatshirt => 'Bluza';

  @override
  String get subTypeHoodie => 'Bluza z kapturem';

  @override
  String get subTypeSleeveless => 'Top bez rękawów';

  @override
  String get subTypePolo => 'Koszulka polo';

  @override
  String get subTypeJeans => 'Jeansy';

  @override
  String get subTypeSlacks => 'Spodnie eleganckie';

  @override
  String get subTypeCottonPants => 'Chinosy';

  @override
  String get subTypeShorts => 'Szorty';

  @override
  String get subTypeSkirt => 'Spódnica';

  @override
  String get subTypeJogger => 'Spodnie dresowe';

  @override
  String get subTypeLeggings => 'Legginsy';

  @override
  String get subTypeCoat => 'Płaszcz';

  @override
  String get subTypePadding => 'Kurtka puchowa';

  @override
  String get subTypeJacket => 'Kurtka';

  @override
  String get subTypeBlazer => 'Marynarka';

  @override
  String get subTypeJumper => 'Lekka kurtka';

  @override
  String get subTypeCardigan => 'Kardigan';

  @override
  String get subTypeVest => 'Kamizelka';

  @override
  String get subTypeDress => 'Sukienka';

  @override
  String get subTypeJumpsuit => 'Kombinezon';

  @override
  String get subTypeSneakers => 'Sneakersy';

  @override
  String get subTypeDressShoes => 'Buty wizytowe';

  @override
  String get subTypeBoots => 'Botki lub kozaki';

  @override
  String get subTypeSandals => 'Sandały lub klapki';

  @override
  String get subTypeLoafers => 'Mokasyny';

  @override
  String get subTypeBackpack => 'Plecak';

  @override
  String get subTypeShoulderBag => 'Torebka na ramię';

  @override
  String get subTypeToteBag => 'Torba shopper';

  @override
  String get subTypeCrossBag => 'Listonoszka';

  @override
  String get subTypeClutch => 'Kopertówka';

  @override
  String get subTypeHat => 'Nakrycie głowy';

  @override
  String get subTypeScarf => 'Szalik lub chusta';

  @override
  String get subTypeBelt => 'Pasek';

  @override
  String get subTypeGloves => 'Rękawiczki';

  @override
  String get subTypeSocks => 'Skarpetki';

  @override
  String get subTypeJewelry => 'Biżuteria';

  @override
  String get subTypeWatch => 'Zegarek';

  @override
  String get subTypeEyewear => 'Okulary';

  @override
  String get subTypeTie => 'Krawat';

  @override
  String get colorBlack => 'Czarny';

  @override
  String get colorWhite => 'Biały';

  @override
  String get colorGray => 'Szary';

  @override
  String get colorIvory => 'Ecru';

  @override
  String get colorBeige => 'Beżowy';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Brązowy';

  @override
  String get colorNavy => 'Granatowy';

  @override
  String get colorBlue => 'Niebieski';

  @override
  String get colorSkyblue => 'Błękitny';

  @override
  String get colorDenim => 'Jeansowy';

  @override
  String get colorGreen => 'Zielony';

  @override
  String get colorKhaki => 'Khaki';

  @override
  String get colorRed => 'Czerwony';

  @override
  String get colorBurgundy => 'Bordowy';

  @override
  String get colorPink => 'Różowy';

  @override
  String get colorPurple => 'Fioletowy';

  @override
  String get colorYellow => 'Żółty';

  @override
  String get colorOrange => 'Pomarańczowy';

  @override
  String get materialCotton => 'Bawełna';

  @override
  String get materialWool => 'Wełna lub dzianina';

  @override
  String get materialCashmere => 'Kaszmir';

  @override
  String get materialDenim => 'Jeans';

  @override
  String get materialLeather => 'Skóra';

  @override
  String get materialLinen => 'Len';

  @override
  String get materialSilk => 'Jedwab';

  @override
  String get materialSynthetic => 'Techniczny lub syntetyczny';

  @override
  String get patternSolid => 'Gładki';

  @override
  String get patternStripe => 'W paski';

  @override
  String get patternCheck => 'W kratę';

  @override
  String get patternDot => 'W kropki';

  @override
  String get patternGraphic => 'Nadruk lub logo';

  @override
  String get patternFloral => 'W kwiaty';

  @override
  String get categoryOuter => 'Okrycia';

  @override
  String get categoryTop => 'Góra';

  @override
  String get categoryBottom => 'Dół';

  @override
  String get categoryOnepiece => 'Sukienki';

  @override
  String get categoryShoes => 'Buty';

  @override
  String get categoryBag => 'Torby';

  @override
  String get categoryAccessory => 'Dodatki';

  @override
  String get categoryActivewear => 'Odzież sportowa';

  @override
  String get categoryEtc => 'Inne';

  @override
  String get categoryUncategorized => 'Bez kategorii';

  @override
  String get bucketOthers => 'Pozostałe';

  @override
  String get seasonSpring => 'Wiosna';

  @override
  String get seasonSummer => 'Lato';

  @override
  String get seasonAutumn => 'Jesień';

  @override
  String get seasonWinter => 'Zima';

  @override
  String get archiveReasonNone => 'Bez podania powodu';

  @override
  String get archiveReasonSeasonal => 'Poza sezonem';

  @override
  String get archiveReasonNoLongerOwned => 'Już tego nie mam';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Na co dzień';

  @override
  String get purposeWork => 'Praca';

  @override
  String get purposeOuting => 'Na wyjście';

  @override
  String get purposeFormal => 'Formalne';

  @override
  String get purposeTravel => 'Podróż';

  @override
  String get purposeHome => 'Po domu';

  @override
  String get careDryClean => 'Pranie chemiczne';

  @override
  String get careMachine => 'Pranie w pralce';

  @override
  String get careHandWash => 'Pranie ręczne';

  @override
  String get careUnspecified => 'Nieokreślone';

  @override
  String get washGroupHandCare => 'Pranie ręczne lub chemiczne';

  @override
  String get washGroupDenim => 'Jeans';

  @override
  String get washGroupLight => 'Białe i jasne';

  @override
  String get washGroupDark => 'Ciemne i kolorowe';

  @override
  String get washGroupUnsorted => 'Kolor nieokreślony';

  @override
  String get untitledItem => 'Ubranie bez nazwy';

  @override
  String get autoNameGenericItem => 'Ubranie';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Dzień dobry';

  @override
  String get greetingAfternoon => 'Dzień dobry';

  @override
  String get greetingEvening => 'Dobry wieczór';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia temu',
      many: '$n dni temu',
      few: '$n dni temu',
      one: '1 dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Czas na pranie';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania czeka na pranie.',
      many: '$n ubrań czeka na pranie.',
      few: '$n ubrania czekają na pranie.',
      one: '1 ubranie czeka na pranie.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Twój tygodniowy raport o szafie';

  @override
  String get reminderWeeklyEmptyBody =>
      'W tym tygodniu nie ma jeszcze wpisów. Zacznij od tego, co masz dziś na sobie.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Ubrania noszone w tym tygodniu: $items. Łączna liczba założeń: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Niektóre ubrania tęsknią za Tobą';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ubrania nie było noszone od ponad $days dni.',
      many: '$n ubrań nie było noszonych od ponad $days dni.',
      few: '$n ubrania nie były noszone od ponad $days dni.',
      one: '1 ubranie nie było noszone od ponad $days dni.',
    );
    return '$_temp0 Może czas po nie sięgnąć?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a lub $b';
  }

  @override
  String filterColors(String values) {
    return 'Kolor: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Sezon: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Okazja: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tagi: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Szukaj „$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo używa aparatu, aby robić zdjęcia ubrań i dodawać je do szafy. Zdjęcia są przechowywane tylko na tym urządzeniu.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo potrzebuje dostępu do zdjęć, aby można było dodawać zdjęcia ubrań do szafy. Wybrane zdjęcia są przechowywane tylko na tym urządzeniu.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-shirt,t-shirty,tshirt,koszulka,koszulki,podkoszulek;shirt=koszula,koszule,bluzka,bluzki;knit=sweter,swetry,sweterek,golf,półgolf,pulower,dzianina;sweatshirt=bluza,bluzy;hoodie=bluza z kapturem,bluzy z kapturem,hoodie,kangurka;sleeveless=top,topy,top bez rękawów,koszulka bez rękawów,bluzka bez rękawów,tank top,top na ramiączkach,bokserka;polo=polo,polówka,polówki,koszulka polo;jeans=jeansy,dżinsy,spodnie jeansowe,spodnie dżinsowe;slacks=spodnie eleganckie,eleganckie spodnie,spodnie garniturowe,spodnie w kant,spodnie materiałowe,cygaretki,spodnie;cotton_pants=chinosy,chino,spodnie bawełniane;shorts=szorty,spodenki,krótkie spodenki,bermudy;skirt=spódnica,spódnice,spódniczka,spódniczki;jogger=dresy,spodnie dresowe,joggery,dres;leggings=legginsy,leginsy,getry;coat=płaszcz,płaszcze,płaszczyk,trencz,prochowiec;padding=kurtka puchowa,kurtki puchowe,puchówka,kurtka zimowa,kurtka pikowana,parka,kurtki zimowe;jacket=kurtka,kurtki,wiatrówka,ramoneska,katana,kurtka jeansowa;blazer=marynarka,marynarki,żakiet,żakiety,blezer;jumper=bomberka,bomberki,kurtka bomberka,bomber,lekka kurtka,kurtka przejściowa;cardigan=kardigan,kardigany,sweter rozpinany;vest=kamizelka,kamizelki,bezrękawnik,bezrękawniki;dress=sukienka,sukienki,suknia,suknie;jumpsuit=kombinezon,kombinezony,ogrodniczki;sneakers=sneakersy,sneakery,trampki,adidasy,tenisówki,buty sportowe,buty do biegania;dress_shoes=buty wizytowe,eleganckie buty,szpilki,czółenka,oksfordy,półbuty,lakierki,buty na obcasie,baleriny,balerinki;boots=botki,kozaki,kozaczki,trapery,sztyblety,glany,buty zimowe,kalosze,śniegowce;sandals=sandały,sandałki,klapki,japonki,kapcie;loafers=mokasyny,loafersy;backpack=plecak,plecaki,plecaczek;shoulder_bag=torebka,torebki,torebka na ramię,torba na ramię;tote_bag=torba,torby,shopper,shopperka,tote,torba na zakupy;cross_bag=listonoszka,listonoszki,crossbody,torebka crossbody,torebka przez ramię,torba przez ramię;clutch=kopertówka,kopertówki;hat=czapka,czapki,kapelusz,kapelusze,beret,czapka z daszkiem,bejsbolówka;scarf=szalik,szaliki,szal,szale,chusta,chusty,apaszka,komin;belt=pasek,pas;gloves=rękawiczki,rękawice,rękawiczka;socks=skarpetki,skarpety,skarpetka,podkolanówki;jewelry=biżuteria,naszyjnik,naszyjniki,pierścionek,pierścionki,kolczyki,bransoletka,bransoletki,wisiorek,łańcuszek;watch=zegarek,zegarki;eyewear=okulary,okulary przeciwsłoneczne;tie=krawat,krawaty,mucha,muszka';

  @override
  String get nameKeywordsColors =>
      'black=czarny,czarna,czarne,czerń;white=biały,biała,białe,biel;gray=szary,szara,szare,popielaty,popielata,popielate,grafitowy,grafitowa,grafitowe,jasnoszary,jasnoszara,jasnoszare,ciemnoszary,ciemnoszara,ciemnoszare;ivory=ecru,kremowy,kremowa,kremowe,kość słoniowa,śmietankowy,śmietankowa,śmietankowe;beige=beżowy,beżowa,beżowe,beż,piaskowy,piaskowa,piaskowe;camel=camel,camelowy,camelowa,camelowe,karmelowy,karmelowa,karmelowe;brown=brązowy,brązowa,brązowe,brąz,czekoladowy,czekoladowa,czekoladowe,jasnobrązowy,jasnobrązowa,jasnobrązowe,ciemnobrązowy,ciemnobrązowa,ciemnobrązowe;navy=granatowy,granatowa,granatowe,granat,ciemnoniebieski,ciemnoniebieska,ciemnoniebieskie;blue=niebieski,niebieska,niebieskie,kobaltowy,kobaltowa,kobaltowe,chabrowy,chabrowa,chabrowe;skyblue=błękitny,błękitna,błękitne,błękit,jasnoniebieski,jasnoniebieska,jasnoniebieskie;denim=dżinsowy,dżinsowa,dżinsowe,jeansowy,jeansowa,jeansowe;green=zielony,zielona,zielone,zieleń,miętowy,miętowa,miętowe,butelkowa zieleń,ciemnozielony,ciemnozielona,ciemnozielone,jasnozielony,jasnozielona,jasnozielone;khaki=khaki,oliwkowy,oliwkowa,oliwkowe;red=czerwony,czerwona,czerwone,czerwień;burgundy=bordowy,bordowa,bordowe,bordo,burgundowy,burgundowa,burgundowe;pink=różowy,różowa,różowe,róż,pudrowy róż;purple=fioletowy,fioletowa,fioletowe,fiolet,liliowy,liliowa,liliowe,lawendowy,lawendowa,lawendowe;yellow=żółty,żółta,żółte,musztardowy,musztardowa,musztardowe;orange=pomarańczowy,pomarańczowa,pomarańczowe';

  @override
  String get nameKeywordsMaterials =>
      'cotton=bawełna,bawełniany,bawełniana,bawełniane,z bawełny;wool=wełna,wełniany,wełniana,wełniane,z wełny,merino,merynos,dzianina,dzianinowy,dzianinowa,dzianinowe;cashmere=kaszmir,kaszmirowy,kaszmirowa,kaszmirowe,z kaszmiru;denim=dżins,jeans,denim,denimowy,denimowa,denimowe,dżinsowy,dżinsowa,dżinsowe,jeansowy,jeansowa,jeansowe,jeansy,dżinsy,z dżinsu;leather=skóra,skórzany,skórzana,skórzane,zamsz,zamszowy,zamszowa,zamszowe,ze skóry,z zamszu;linen=len,lniany,lniana,lniane,z lnu;silk=jedwab,jedwabny,jedwabna,jedwabne,satyna,satynowy,satynowa,satynowe,z jedwabiu;synthetic=poliester,poliestrowy,poliestrowa,poliestrowe,nylon,nylonowy,nylonowa,nylonowe,polar,polarowy,polarowa,polarowe,akryl,gore-tex,syntetyczny,syntetyczna,syntetyczne,z poliestru';

  @override
  String get nameKeywordsPatterns =>
      'solid=gładki,gładka,gładkie,jednolity,jednolita,jednolite;stripe=w paski,paski,w prążki,prążki,prążkowany,prążkowana,prążkowane,pasiasty,pasiasta,pasiaste,w pasy;check=w kratę,w kratkę,krata,kratka,kraciasty,kraciasta,kraciaste,tartan,w pepitkę;dot=w kropki,kropki,w groszki,groszki,w grochy,grochy;graphic=nadruk,z nadrukiem,logo,grafika;floral=w kwiaty,kwiaty,w kwiatki,kwiatki,kwiatowy,kwiatowa,kwiatowe,kwiecisty,kwiecista,kwieciste';

  @override
  String get laundryTip1 =>
      'Pierz len w zimnej wodzie, aby chronić jego naturalne włókna.';

  @override
  String get laundryTip2 =>
      'Kaszmirowe swetry pierz ręcznie, a potem susz na płasko w cieniu.';

  @override
  String get laundryTip3 =>
      'Wywróć jeansy na lewą stronę i pierz w zimnej wodzie, aby wolniej traciły kolor.';

  @override
  String get laundryTip4 =>
      'Dla jedwabnych bluzek najbezpieczniejsze są łagodny detergent i pranie ręczne.';

  @override
  String get laundryTip5 =>
      'Podziel ciemne ubrania według kolorów i za pierwszym razem pierz je osobno.';

  @override
  String get laundryTip6 =>
      'Pod koniec sezonu oddaj wełniane płaszcze do pralni chemicznej i przechowuj je w przewiewnym miejscu.';

  @override
  String get laundryTip7 =>
      'Krótkie suszenie białych T-shirtów na słońcu pomaga zachować ich biel.';

  @override
  String get laundryTip8 =>
      'Ciężkie tkaniny, takie jak ręczniki i pościel, pierz osobno, aby ograniczyć tarcie.';

  @override
  String get laundryTip9 =>
      'Nieco krótsze wirowanie jest łagodniejsze dla ubrań.';

  @override
  String get laundryTip10 =>
      'Po całym dniu noszenia wietrz ubrania przez 30 minut, zanim schowasz je do szafy, aby nie przesiąkły zapachami.';
}
