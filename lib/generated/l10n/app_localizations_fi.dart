// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get itemDetailTitle => 'Vaatteen tiedot';

  @override
  String get editItemTitle => 'Muokkaa vaatetta';

  @override
  String get reminderChannelName => 'Vaatekaapin muistutukset';

  @override
  String get reminderChannelDescription =>
      'Muistutukset pyykistä, viikkoraportista ja käyttämättömistä vaatteista';

  @override
  String get errorDataSafeRetry => 'Tietosi ovat tallessa. Yritä uudelleen.';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get navHome => 'Koti';

  @override
  String get navWardrobe => 'Vaatekaappi';

  @override
  String get navLaundry => 'Pyykki';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String colorSwatchLabel(String color) {
    return 'Väri: $color';
  }

  @override
  String get cancel => 'Peruuta';

  @override
  String get statusClean => 'Puhdas';

  @override
  String get statusNeedsWash => 'Pestävä';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Takaisin';

  @override
  String get addItemAction => 'Lisää vaate';

  @override
  String get wearDate => 'Käyttöpäivä';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Käytetty: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kirjaa $n valittua vaatetta samalle päivälle.',
      one: 'Kirjaa valittu vaate tälle päivämäärälle.',
    );
    return '$_temp0 Muistiinpanon voi jättää tyhjäksi.';
  }

  @override
  String get wearSheetSingleHint =>
      'Lisää halutessasi lyhyt muistiinpano tai jätä tyhjäksi.';

  @override
  String get wearNoteExample => 'esim. Palaveri toimistolla, vähän kuuma';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kirjaa $n vaatetta',
      one: 'Kirjaa 1 vaate',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Kirjaa';

  @override
  String get today => 'Tänään';

  @override
  String get yesterday => 'Eilen';

  @override
  String get pickDate => 'Valitse päivä';

  @override
  String get itemNotFound => 'Vaatetta ei löytynyt';

  @override
  String get photoLoadFailed =>
      'Kuvan lataaminen ei onnistunut. Tarkista kuvien käyttöoikeus.';

  @override
  String get photoAddFailed =>
      'Kuvien lisääminen ei onnistunut. Yritä uudelleen.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta lisätty.',
      one: '1 vaate lisätty.',
    );
    return '$_temp0 Järjestelläänkö yksi kerrallaan?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta lisätty.',
      one: '1 vaate lisätty.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed kuvan lisääminen ei onnistunut',
      one: '1 kuvan lisääminen ei onnistunut',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Hylätäänkö muutokset?';

  @override
  String get discardFormBody => 'Tähän mennessä syötetyt tiedot katoavat.';

  @override
  String get keepEditing => 'Jatka muokkausta';

  @override
  String get discard => 'Hylkää';

  @override
  String get editFailed =>
      'Muutosten tallentaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get addFailed => 'Vaatteen lisääminen ei onnistunut. Yritä uudelleen.';

  @override
  String get itemUpdated => 'Vaatteen tiedot päivitetty';

  @override
  String get savedAddNext => 'Tallennettu. Lisää seuraava vaate';

  @override
  String get itemAdded => 'Lisätty vaatekaappiisi';

  @override
  String get required => 'Pakollinen';

  @override
  String get nameOrPhotoHint => 'Pelkkä nimi tai kuva riittää';

  @override
  String autoNameHint(String name) {
    return 'Jos jätät tyhjäksi, nimeksi tulee ”$name”';
  }

  @override
  String get editItemSubtitle => 'Muokkaa vaatetta';

  @override
  String get newItemSubtitle => 'Uusi vaate';

  @override
  String get save => 'Tallenna';

  @override
  String get addMultiplePhotos => 'Lisää useita kerralla';

  @override
  String get itemNameLabel => 'Nimi';

  @override
  String get itemNameExample => 'esim. Beige villakangastakki';

  @override
  String get categoryLabel => 'Luokka';

  @override
  String get optional => 'Valinnainen';

  @override
  String get subTypeLabel => 'Tyyppi';

  @override
  String get categoryHint =>
      'Etkö ole vielä varma? Voit jättää vaatteen luokittelematta.';

  @override
  String get colorLabel => 'Väri';

  @override
  String get pickedFromPhoto => 'Poimittu kuvastasi. Vaihda, jos se ei täsmää';

  @override
  String get colorLimitHint => 'Enintään 3. Ensimmäinen on pääväri';

  @override
  String get seasonLabel => 'Kausi';

  @override
  String get purposeLabel => 'Tilanne';

  @override
  String get brandLabel => 'Merkki';

  @override
  String get brandExample => 'esim. ZARA';

  @override
  String get materialLabel => 'Materiaali';

  @override
  String get patternLabel => 'Kuosi';

  @override
  String get tagLabel => 'Tunnisteet';

  @override
  String get tagNote => 'Paikat, tilanteet, mitä vain';

  @override
  String get washCycleLabel => 'Pesuväli';

  @override
  String get washCycleOnHint =>
      'Vaate saa merkinnän ”Pestävä” näin monen käyttökerran jälkeen.';

  @override
  String get washCycleOffHint =>
      'Lisää vaate itse pyykkikoriin aina, kun se kaipaa pesua.';

  @override
  String get careMethodLabel => 'Pesutapa';

  @override
  String get careMethodHint =>
      'Noudata aina vaatteen hoito-ohjetta. Etkö ole varma? Jätä määrittämättä.';

  @override
  String get purchaseDate => 'Ostettu';

  @override
  String get saving => 'Tallennetaan…';

  @override
  String get saveChanges => 'Tallenna muutokset';

  @override
  String get addItemSubmit => 'Lisää vaate';

  @override
  String get saveAndAddNext => 'Tallenna ja lisää toinen';

  @override
  String get moreInfoOptional => 'Lisätietoja (valinnainen)';

  @override
  String get moreInfoSummary =>
      'Merkki · Materiaali · Kuosi · Tunnisteet · Pesuväli · Pesutapa · Ostopäivä';

  @override
  String get trackByWears => 'Seuraa käyttökertojen mukaan';

  @override
  String get pickPurchaseDate => 'Valitse ostopäivä';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Valmistellaan kuvia… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Poistetaan taustoja ja poimitaan värejä';

  @override
  String get saveFailed => 'Tallentaminen ei onnistunut. Yritä uudelleen.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta järjestelty',
      one: '1 vaate järjestelty',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Järjestele vaatteet';

  @override
  String get later => 'Myöhemmin';

  @override
  String get saveAndFinish => 'Tallenna ja lopeta';

  @override
  String get saveAndNext => 'Tallenna ja jatka';

  @override
  String get nothingToSort => 'Ei järjesteltävää';

  @override
  String get goBackButton => 'Palaa takaisin';

  @override
  String get allSeasons => 'Kaikki kaudet';

  @override
  String suggestedSeasons(String seasons) {
    return 'Ehdotus: $seasons';
  }

  @override
  String get takePhoto => 'Ota kuva';

  @override
  String get chooseFromAlbum => 'Valitse albumista';

  @override
  String get useOriginalPhoto => 'Käytä alkuperäistä kuvaa';

  @override
  String get useOriginalPhotoHint =>
      'Näyttää kuvan sellaisena kuin se otettiin, taustoineen';

  @override
  String get removePhoto => 'Poista kuva';

  @override
  String get changeItemPhoto => 'Vaihda vaatteen kuva';

  @override
  String get addItemPhoto => 'Lisää vaatteen kuva';

  @override
  String get addPhotoHint => 'Lisää kuva, niin poimimme värit';

  @override
  String get analyzingPhoto => 'Analysoidaan kuvaa…';

  @override
  String removeTagLabel(String tag) {
    return 'Poista tunniste $tag';
  }

  @override
  String get tagExample => 'esim. musta, kesä';

  @override
  String get addTag => 'Lisää tunniste';

  @override
  String attachTagLabel(String tag) {
    return 'Lisää tunniste $tag';
  }

  @override
  String get wearCount => 'Käyttökerrat';

  @override
  String get decreaseWearCount => 'Vähennä käyttökertoja';

  @override
  String get increaseWearCount => 'Lisää käyttökertoja';

  @override
  String itemUnarchived(String name) {
    return 'Palautettu vaatekaappiin: $name';
  }

  @override
  String get unarchiveFailed =>
      'Palauttaminen vaatekaappiin ei onnistunut. Yritä uudelleen.';

  @override
  String get archiveTitle => 'Arkisto';

  @override
  String get archiveLoadFailed => 'Arkiston lataaminen ei onnistunut';

  @override
  String get archiveIntro =>
      'Arkistoidut vaatteet eivät näy vaatekaapissa, kotinäkymän tilastoissa eivätkä pyykkikorissa.\nNiiden käyttö- ja pesuhistoria säilyy.';

  @override
  String get archiveEmpty => 'Ei arkistoituja vaatteita';

  @override
  String archivedOn(String date) {
    return 'Arkistoitu $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Yhteensä $n käyttökertaa',
      one: 'Yhteensä 1 käyttökerta',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Näytä: $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Palauta vaatekaappiin: $name';
  }

  @override
  String get unarchiveShort => 'Palauta';

  @override
  String get homeLoadFailed => 'Vaatekaapin lataaminen ei onnistunut';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Vaatekaappisi tänään';

  @override
  String get laundryLoadFailed => 'Pyykkikorin lataaminen ei onnistunut';

  @override
  String get laundryBasket => 'Pyykkikori';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n odottaa',
      one: '1 odottaa',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n muuta';
  }

  @override
  String get openLaundry => 'Avaa pyykit ›';

  @override
  String expertTip(String tip) {
    return 'Asiantuntijan vinkki: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Pyykkikorisi on tyhjä. Kerää vaatteita tänne painamalla niitä pitkään vaatekaapissa tai napauttamalla vaatteen tiedoissa ”Pyykkikori”.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta järjesteltävänä',
      one: '1 vaate järjesteltävänä',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Valitse luokka, väri ja kausi napauttamalla';

  @override
  String get statTotal => 'Kaikki';

  @override
  String get statClean => 'Puhtaat';

  @override
  String get statNeedsCare => 'Pestävät';

  @override
  String get logWearFailed =>
      'Käytön kirjaaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get noLoggableItems => 'Ei kirjattavia vaatteita';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta kirjattu',
      one: '1 vaate kirjattu',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Kumoa';

  @override
  String get wearLogUndone => 'Käyttömerkintä kumottu';

  @override
  String get itemsLoadFailed => 'Vaatteiden lataaminen ei onnistunut';

  @override
  String get todayWearTitle => 'Tänään päällä';

  @override
  String get todayWearEmptyHint =>
      'Lisää vaatteesi ja kirjaa niiden käyttö suoraan tässä.';

  @override
  String get todayWearHint =>
      'Napauta päälläsi olevia vaatteita ja kirjaa kaikki kerralla.';

  @override
  String get addFirstItem => 'Lisää ensimmäinen vaate';

  @override
  String get logging => 'Kirjataan…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kirjaa $n vaatetta tälle päivälle',
      one: 'Kirjaa 1 vaate tälle päivälle',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Päivä ja muistiinpano';

  @override
  String selectItemLabel(String name) {
    return 'Valitse: $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Käyttö kirjattu · $day';
  }

  @override
  String get undoWearFailed =>
      'Käyttömerkinnän kumoaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get changeWearDateFailed =>
      'Päivän vaihtaminen ei onnistunut. Yritä uudelleen.';

  @override
  String wearDateChanged(String date) {
    return 'Uusi käyttöpäivä: $date';
  }

  @override
  String get changeBasketFailed =>
      'Pyykkikorin päivittäminen ei onnistunut. Yritä uudelleen.';

  @override
  String get removedFromBasket => 'Poistettu pyykkikorista';

  @override
  String get addedToBasket => 'Lisätty pyykkikoriin';

  @override
  String get editNoteFailed =>
      'Muistiinpanon muokkaaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get noteEdited => 'Muistiinpano päivitetty';

  @override
  String get deleteWearFailed =>
      'Käyttömerkinnän poistaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get wearDeleted => 'Käyttömerkintä poistettu';

  @override
  String get archiveFailed =>
      'Vaatteen arkistointi ei onnistunut. Yritä uudelleen.';

  @override
  String get itemArchived => 'Siirretty arkistoon. Historia säilyy';

  @override
  String get itemBackInWardrobe => 'Taas vaatekaapissasi';

  @override
  String get deleteItemFailed =>
      'Vaatteen poistaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get itemDeleted => 'Vaate poistettu vaatekaapista';

  @override
  String get itemLoadFailed => 'Vaatteen lataaminen ei onnistunut';

  @override
  String get menuEdit => 'Muokkaa';

  @override
  String get menuUnarchive => 'Palauta vaatekaappiin';

  @override
  String get menuArchive => 'Arkistoi';

  @override
  String get menuDelete => 'Poista';

  @override
  String get logWear => 'Kirjaa käyttö';

  @override
  String get logWearShort => 'Kirjaa käyttö';

  @override
  String get removeFromBasketShort => 'Poista pyykistä';

  @override
  String get wearHistory => 'Käyttöhistoria';

  @override
  String get archivedStatus => 'Arkistoitu';

  @override
  String get archivedNotice =>
      'Ei näy vaatekaapissa, kotinäkymän tilastoissa eikä pyykkikorissa. Käyttö- ja pesuhistoria säilyy.';

  @override
  String get archiveDialogTitle => 'Arkistoidaanko tämä vaate?';

  @override
  String get archiveDialogBody =>
      'Se ei enää näy vaatekaapissa, kotinäkymän tilastoissa eikä pyykkikorissa.\nKuva sekä käyttö- ja pesuhistoria säilyvät.\nVoit palauttaa sen arkistosta milloin tahansa.';

  @override
  String get archiveReasonOptional => 'Syy (valinnainen)';

  @override
  String get archiveConfirm => 'Arkistoi';

  @override
  String get deleteWearTitle => 'Poistetaanko tämä käyttömerkintä?';

  @override
  String get deleteWearBody =>
      'Myös vaatteen käyttökerrat ja tila päivittyvät. Tätä ei voi kumota.';

  @override
  String get delete => 'Poista';

  @override
  String get deleteItemTitle => 'Poistetaanko tämä vaate?';

  @override
  String get deleteItemBody =>
      'Kuva sekä koko käyttö- ja pesuhistoria poistetaan.\nTätä ei voi kumota.\nJos haluat säilyttää historian, valitse ”Arkistoi”.';

  @override
  String get editNote => 'Muokkaa muistiinpanoa';

  @override
  String get editNoteSubtitle =>
      'Vain tämän merkinnän muistiinpano muuttuu. Käyttökerrat ja tila pysyvät ennallaan.';

  @override
  String get editNoteExample => 'esim. Ulkoilmatapahtuma, vähän kuuma';

  @override
  String get noPhotoHint => 'Ei kuvaa · Lisää se kohdasta Muokkaa';

  @override
  String get editDate => 'Muokkaa päivää';

  @override
  String get deleteLog => 'Poista merkintä';

  @override
  String get historyLoadFailed => 'Käyttöhistorian lataaminen ei onnistunut';

  @override
  String get historyEmpty => 'Ei vielä merkintöjä.';

  @override
  String get eventWashed => 'Pesty';

  @override
  String get wearLog => 'Käytetty';

  @override
  String get manageLog => 'Hallitse merkintää';

  @override
  String get wearsSinceWash => 'Käytöt pesun jälkeen';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Tavoite: pesu $n käyttökerran jälkeen',
      one: '• Tavoite: pesu 1 käyttökerran jälkeen',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Käyttökerrat yhteensä';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Viimeksi pesty';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta pesty',
      one: '1 vaate pesty',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Vaatteiden merkitseminen pestyiksi ei onnistunut. Yritä uudelleen.';

  @override
  String get laundryIntro =>
      'Koriin lisäämäsi tai pesua kaipaavat vaatteet.\nPese ne värin ja pesutavan mukaan ja merkitse sitten pestyiksi.';

  @override
  String get washing => 'Merkitään pestyiksi…';

  @override
  String get markSelectedWashed => 'Merkitse valitut pestyiksi';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta pestävänä',
      one: '1 vaate pestävänä',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Tyhjennä valinta';

  @override
  String get selectAll => 'Valitse kaikki';

  @override
  String get laundryEmpty => 'Ei pestävää.';

  @override
  String get clearGroup => 'Poista ryhmän valinta';

  @override
  String get selectGroup => 'Valitse ryhmä';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Näytä: $name, $category · $care, käytetty $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo-varmuuskopio';

  @override
  String get backupCreating => 'Luodaan varmuuskopiota';

  @override
  String get backupFailed => 'Varmuuskopiointi ei onnistunut';

  @override
  String get backupExportFailed => 'Varmuuskopion vienti ei onnistunut';

  @override
  String get backupCanceled => 'Varmuuskopiointi peruutettu';

  @override
  String get backupExported => 'Varmuuskopio viety';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kuvaa ei löytynyt',
      one: '1 kuvaa ei löytynyt',
    );
    return 'Varmuuskopio viety · $_temp0';
  }

  @override
  String get restoreCanceled => 'Palautus peruutettu';

  @override
  String get backupChecking => 'Tarkistetaan varmuuskopiota';

  @override
  String get restoreUnavailable => 'Palautus ei ole mahdollinen';

  @override
  String get restoring => 'Palautetaan';

  @override
  String get restoreFailed => 'Palautus ei onnistunut';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items vaatetta',
      one: '1 vaate',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs merkintää',
      one: '1 merkintä',
    );
    return 'Varmuuskopio palautettu · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Varmuuskopiota ei voi lukea.\nSe voi olla vioittunut tai muu kuin Closetimo-varmuuskopio.';

  @override
  String get backupErrorNewer =>
      'Tämä varmuuskopio on tehty sovelluksen uudemmalla versiolla.\nPäivitä sovellus ja yritä uudelleen.';

  @override
  String get backupErrorVersion => 'Tätä varmuuskopion muotoa ei tueta.';

  @override
  String get backupErrorStorage =>
      'Tallennustila ei riitä.\nVapauta tilaa ja yritä uudelleen.';

  @override
  String get backupErrorIo =>
      'Tiedoston käsittely ei onnistunut.\nYritä myöhemmin uudelleen.';

  @override
  String get backupErrorUnknown =>
      'Jokin meni pieleen.\nYritä myöhemmin uudelleen.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nNykyiset tietosi ovat ennallaan.';
  }

  @override
  String get restoreDialogTitle => 'Palautetaanko varmuuskopiosta?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Varmuuskopio: $created\nVaatteet: $items · Merkinnät: $logs · Kuvat: $photos\n\nNykyinen vaatekaappisi (vaatteet: $currentItems · merkinnät: $currentLogs)\npoistetaan ja korvataan varmuuskopiolla.\nTätä ei voi kumota.';
  }

  @override
  String get restore => 'Palauta';

  @override
  String get browserOpenFailed =>
      'Selaimen avaaminen ei onnistunut. Yritä myöhemmin uudelleen.';

  @override
  String get settingsLoadFailed => 'Asetusten lataaminen ei onnistunut';

  @override
  String get settingsIntro => 'Tee sovelluksesta omannäköisesi.';

  @override
  String get manageItemsSection => 'Vaatteiden hallinta';

  @override
  String get manageTags => 'Hallitse tunnisteita';

  @override
  String get dataSection => 'Tiedot';

  @override
  String get dataSectionCaption =>
      'Varmuuskopiot tallennetaan vain valitsemaasi paikkaan (esim. Tiedostot, iCloud Drive tai Google Drive). Ne sisältävät vaatteidesi kuvat ja historian.';

  @override
  String get backupData => 'Varmuuskopioi tiedot';

  @override
  String get restoreFromBackup => 'Palauta varmuuskopiosta';

  @override
  String get otherSection => 'Muut';

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get appInfo => 'Sovelluksen versio';

  @override
  String get photoAnalysisSection => 'Kuva-analyysi';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Kuvat analysoidaan vain tällä laitteella, eivätkä ne poistu siltä. Google ML Kit voi lähettää Googlelle diagnostiikkatietoja (kuten laitteen mallin ja suorituskykytietoja). Tulokset ovat vain ehdotuksia, joita voit muuttaa milloin tahansa.';

  @override
  String get photoAnalysisCaption =>
      'Kuvat analysoidaan vain tällä laitteella, eikä niitä lähetetä minnekään. Tulokset ovat vain ehdotuksia, joita voit muuttaa milloin tahansa.';

  @override
  String get suggestPhotoColors => 'Ehdota värejä kuvista';

  @override
  String get alwaysOn => 'Aina päällä';

  @override
  String get autoRemoveBackground => 'Poista kuvien taustat';

  @override
  String get onDeviceAi => 'Tarkka tekoälyanalyysi laitteella';

  @override
  String get onDeviceAiPreparing =>
      'Tarkka tekoälyanalyysi laitteella (mallia valmistellaan)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Ota Apple Intelligence käyttöön, jos haluat käyttää tätä';

  @override
  String get curatorInitial => 'T';

  @override
  String get curatorName => 'Tyylitaituri';

  @override
  String get curatorSinceToday => 'Tyylimatkasi alkaa tästä';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tyylitaiturina $n kuukautta',
      one: 'Tyylitaiturina 1 kuukauden',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Muistutuksen muuttaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get notificationsDeniedTitle => 'Ilmoitukset ovat pois päältä';

  @override
  String get notificationsDeniedBody =>
      'Salli Closetimon ilmoitukset puhelimen asetuksissa ja ota tämä sitten uudelleen käyttöön.';

  @override
  String get close => 'Sulje';

  @override
  String get openSettings => 'Avaa asetukset';

  @override
  String get openSettingsFailed =>
      'Puhelimen asetusten avaaminen ei onnistunut.';

  @override
  String get remindersSection => 'Muistutukset';

  @override
  String get remindersCaption =>
      'Ajastetaan vain tällä laitteella, ilman internetiä.';

  @override
  String get laundryReminder => 'Pyykkimuistutus';

  @override
  String get laundryReminderDescription => 'Kun sinulla on pestäviä vaatteita';

  @override
  String get weeklyReport => 'Vaatekaapin viikkoraportti';

  @override
  String get weeklyReportDescription => 'Kooste viikon asuista joka sunnuntai';

  @override
  String get unwornReminder => 'Käyttämättömät vaatteet';

  @override
  String unwornReminderDescription(int days) {
    return 'Kuukauden ensimmäisenä lauantaina: vaatteet, joita et ole käyttänyt yli $days päivään';
  }

  @override
  String get reminderTime => 'Muistutusaika';

  @override
  String get reminderTimeHint =>
      'Kaikki käytössä olevat muistutukset lähetetään tähän aikaan.';

  @override
  String get mergeTagsTitle => 'Yhdistetäänkö tunnisteet?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '”$from” ($fromCount) yhdistetään tunnisteeseen ”$to” ($toCount). Jos vaatteella on molemmat, siihen jää vain yksi.';
  }

  @override
  String get merge => 'Yhdistä';

  @override
  String get changeTagFailed =>
      'Tunnisteen muuttaminen ei onnistunut. Yritä uudelleen.';

  @override
  String tagMerged(String tag) {
    return 'Yhdistetty tunnisteeseen ”$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Uusi nimi: ”$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Poistetaanko tunniste ”$tag”?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tunniste poistetaan $n vaatteesta.',
      one: 'Tunniste poistetaan 1 vaatteesta.',
    );
    return '$_temp0 Vaatteet ja niiden käyttöhistoria säilyvät.';
  }

  @override
  String get deleteTagConfirm => 'Poista';

  @override
  String get deleteTagFailed =>
      'Tunnisteen poistaminen ei onnistunut. Yritä uudelleen.';

  @override
  String tagDeleted(String tag) {
    return 'Tunniste ”$tag” poistettu';
  }

  @override
  String get tagsLoadFailed => 'Tunnisteiden lataaminen ei onnistunut';

  @override
  String get tagManageIntro =>
      'Kun nimeät tunnisteen uudelleen, se päivittyy kaikkiin vaatteisiin, joissa se on. Jos nimi on jo käytössä, tunnisteet yhdistetään. Tunnisteen poistaminen ei vaikuta vaatteisiin eikä käyttöhistoriaan.';

  @override
  String get tagsEmpty =>
      'Ei vielä tunnisteita.\nLisää niitä vaatetta muokatessasi tai valitse useita vaatteita vaatekaapissa.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta',
      one: '1 vaate',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Nimeä uudelleen: ”$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Poista ”$tag”';
  }

  @override
  String get renameTagTitle => 'Nimeä tunniste uudelleen';

  @override
  String get newName => 'Uusi nimi';

  @override
  String get change => 'Nimeä';

  @override
  String bucketAll(String bucket) {
    return 'Kaikki: $bucket';
  }

  @override
  String get readyToWear => 'Käyttövalmiit';

  @override
  String seasonItems(String season) {
    return 'Kausi: $season';
  }

  @override
  String get all => 'Kaikki';

  @override
  String get noTagToRemove => 'Tunnistetta ei ollut missään näistä vaatteista';

  @override
  String get tagAlreadyAttached => 'Tunniste on jo kaikissa vaatteissa';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatteesta',
      one: '1 vaatteesta',
    );
    return 'Tunniste $tag poistettu $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatteeseen',
      one: '1 vaatteeseen',
    );
    return 'Tunniste $tag lisätty $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Muokkaa $n vaatteen tunnisteita',
      one: 'Muokkaa 1 vaatteen tunnisteita',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Lisättävät tunnisteet';

  @override
  String get newTagHint => 'Uusi tunniste (esim. musta, kesä)';

  @override
  String get attach => 'Lisää';

  @override
  String get attachExistingTags => 'Lisää aiemmin käytetty tunniste';

  @override
  String get detachFromSelected => 'Poista valituista vaatteista';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta',
      one: '1 vaate',
    );
    return 'Poista tunniste $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Tunnisteen poistaminen ei vaikuta vaatteisiin eikä käyttöhistoriaan.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Käsitellään $n vaatetta…',
      one: 'Käsitellään 1 vaatetta…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return 'Valittu: $n';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Suodatin: $summary';
  }

  @override
  String get resetSelection => 'Tyhjennä';

  @override
  String get exitSelection => 'Lopeta valinta';

  @override
  String get actionFailed => 'Toiminto ei onnistunut. Yritä uudelleen.';

  @override
  String get logWearFailedKeepSelection =>
      'Käytön kirjaaminen ei onnistunut. Valintasi on ennallaan.';

  @override
  String skippedItems(int n) {
    return ' (ohitettu: $n)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta kirjattu',
      one: '1 vaate kirjattu',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Pyykkikoriin lisääminen ei onnistunut. Yritä uudelleen.';

  @override
  String get allInBasketAlready => 'Kaikki ovat jo pyykkikorissa';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta lisätty pyykkikoriin',
      one: '1 vaate lisätty pyykkikoriin',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Ei hakutuloksia.';

  @override
  String get wardrobeEmpty =>
      'Ei vielä vaatteita.\nLisää ensimmäinen napauttamalla yläreunan +-painiketta.';

  @override
  String get myWardrobe => 'Oma vaatekaappi';

  @override
  String get wardrobeIntro =>
      'Kokoelmasi puhtauden ja käyttötiheyden mukaan järjestettynä.';

  @override
  String get wardrobeLoadFailed => 'Vaatekaapin lataaminen ei onnistunut';

  @override
  String get addToBasketShort => 'Laita pyykkiin';

  @override
  String get detailFilter => 'Suodattimet';

  @override
  String get detailFilterHint =>
      'Riittää, että yksi rivin valinnoista täsmää, mutta jokaisen käytetyn rivin on täsmättävä.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Näytä $n vaatetta',
      one: 'Näytä 1 vaate',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tulosta',
      one: '1 tulos',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Nollaa suodattimet';

  @override
  String get todayWearLogged => 'Käyttö kirjattu tälle päivälle';

  @override
  String quickActionsLabel(String name) {
    return 'Pikatoiminnot: $name';
  }

  @override
  String get removeFromBasket => 'Poista pyykkikorista';

  @override
  String get addToBasket => 'Lisää pyykkikoriin';

  @override
  String get findByTag => 'Hae tunnisteella';

  @override
  String get findByTagHint =>
      'Näyttää vaatteet, joissa on jokin valituista tunnisteista. Toimii yhdessä luokka- ja tilannesuodattimien kanssa.';

  @override
  String get showAll => 'Näytä kaikki';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Käytä $n tunnistetta',
      one: 'Käytä 1 tunnistetta',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Suodattimet, $n käytössä',
      one: 'Suodattimet, 1 käytössä',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Vaatteet, joiden kausi on ”$season” tai joille ei ole valittu kautta.';
  }

  @override
  String get readyFilterHint =>
      'Vaatteet, jotka eivät vielä kaipaa pesua eivätkä ole pyykkikorissa. Tämä perustuu merkintöihisi, joten tarkista todellinen kunto itse.';

  @override
  String get searchHint => 'Hae: nimi, väri, merkki, tunniste';

  @override
  String get clearSearch => 'Tyhjennä haku';

  @override
  String tagFilterSingle(String tag) {
    return 'Tunniste: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tunnistetta',
      one: '1 tunniste',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Tila';

  @override
  String get sortRecentShort => 'Viimeksi käytetyt';

  @override
  String get sortMostWornShort => 'Käytetyimmät';

  @override
  String get sortStatus => 'Järjestys: Tila (puhtaat ensin)';

  @override
  String get sortRecent => 'Järjestys: Viimeksi käytetyt';

  @override
  String get sortMostWorn => 'Järjestys: Käytetyimmät';

  @override
  String get sortPicker => 'Valitse järjestys';

  @override
  String sortLabel(String sort) {
    return 'Järjestys: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Sovelluksen käynnistäminen ei onnistunut.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-paita';

  @override
  String get subTypeShirt => 'Kauluspaita tai pusero';

  @override
  String get subTypeKnit => 'Neule';

  @override
  String get subTypeSweatshirt => 'Collegepaita';

  @override
  String get subTypeHoodie => 'Huppari';

  @override
  String get subTypeSleeveless => 'Hihaton toppi';

  @override
  String get subTypePolo => 'Pikeepaita';

  @override
  String get subTypeJeans => 'Farkut';

  @override
  String get subTypeSlacks => 'Suorat housut';

  @override
  String get subTypeCottonPants => 'Chinot';

  @override
  String get subTypeShorts => 'Shortsit';

  @override
  String get subTypeSkirt => 'Hame';

  @override
  String get subTypeJogger => 'Collegehousut';

  @override
  String get subTypeLeggings => 'Leggingsit';

  @override
  String get subTypeCoat => 'Päällystakki';

  @override
  String get subTypePadding => 'Toppatakki';

  @override
  String get subTypeJacket => 'Takki';

  @override
  String get subTypeBlazer => 'Bleiseri';

  @override
  String get subTypeJumper => 'Pusakka';

  @override
  String get subTypeCardigan => 'Neuletakki';

  @override
  String get subTypeVest => 'Liivi';

  @override
  String get subTypeDress => 'Mekko';

  @override
  String get subTypeJumpsuit => 'Haalari';

  @override
  String get subTypeSneakers => 'Tennarit';

  @override
  String get subTypeDressShoes => 'Juhlakengät';

  @override
  String get subTypeBoots => 'Saappaat';

  @override
  String get subTypeSandals => 'Sandaalit tai läpsyt';

  @override
  String get subTypeLoafers => 'Loaferit';

  @override
  String get subTypeBackpack => 'Reppu';

  @override
  String get subTypeShoulderBag => 'Olkalaukku';

  @override
  String get subTypeToteBag => 'Kassi';

  @override
  String get subTypeCrossBag => 'Crossbody-laukku';

  @override
  String get subTypeClutch => 'Kirjekuorilaukku';

  @override
  String get subTypeHat => 'Päähine';

  @override
  String get subTypeScarf => 'Huivi';

  @override
  String get subTypeBelt => 'Vyö';

  @override
  String get subTypeGloves => 'Käsineet';

  @override
  String get subTypeSocks => 'Sukat';

  @override
  String get subTypeJewelry => 'Korut';

  @override
  String get subTypeWatch => 'Kello';

  @override
  String get subTypeEyewear => 'Silmä- tai aurinkolasit';

  @override
  String get subTypeTie => 'Solmio';

  @override
  String get colorBlack => 'Musta';

  @override
  String get colorWhite => 'Valkoinen';

  @override
  String get colorGray => 'Harmaa';

  @override
  String get colorIvory => 'Luonnonvalkoinen';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Kamelinruskea';

  @override
  String get colorBrown => 'Ruskea';

  @override
  String get colorNavy => 'Tummansininen';

  @override
  String get colorBlue => 'Sininen';

  @override
  String get colorSkyblue => 'Vaaleansininen';

  @override
  String get colorDenim => 'Farkunsininen';

  @override
  String get colorGreen => 'Vihreä';

  @override
  String get colorKhaki => 'Khakinvihreä';

  @override
  String get colorRed => 'Punainen';

  @override
  String get colorBurgundy => 'Viininpunainen';

  @override
  String get colorPink => 'Vaaleanpunainen';

  @override
  String get colorPurple => 'Violetti';

  @override
  String get colorYellow => 'Keltainen';

  @override
  String get colorOrange => 'Oranssi';

  @override
  String get materialCotton => 'Puuvilla';

  @override
  String get materialWool => 'Villa tai neulos';

  @override
  String get materialCashmere => 'Kašmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Nahka';

  @override
  String get materialLinen => 'Pellava';

  @override
  String get materialSilk => 'Silkki';

  @override
  String get materialSynthetic => 'Tekninen tai synteettinen';

  @override
  String get patternSolid => 'Yksivärinen';

  @override
  String get patternStripe => 'Raidallinen';

  @override
  String get patternCheck => 'Ruudullinen';

  @override
  String get patternDot => 'Pilkullinen';

  @override
  String get patternGraphic => 'Printti tai logo';

  @override
  String get patternFloral => 'Kukallinen';

  @override
  String get categoryOuter => 'Ulkovaatteet';

  @override
  String get categoryTop => 'Yläosat';

  @override
  String get categoryBottom => 'Alaosat';

  @override
  String get categoryOnepiece => 'Mekot';

  @override
  String get categoryShoes => 'Kengät';

  @override
  String get categoryBag => 'Laukut';

  @override
  String get categoryAccessory => 'Asusteet';

  @override
  String get categoryActivewear => 'Urheiluvaatteet';

  @override
  String get categoryEtc => 'Muu';

  @override
  String get categoryUncategorized => 'Luokittelematon';

  @override
  String get bucketOthers => 'Muut luokat';

  @override
  String get seasonSpring => 'Kevät';

  @override
  String get seasonSummer => 'Kesä';

  @override
  String get seasonAutumn => 'Syksy';

  @override
  String get seasonWinter => 'Talvi';

  @override
  String get archiveReasonNone => 'Syytä ei annettu';

  @override
  String get archiveReasonSeasonal => 'Kausisäilytys';

  @override
  String get archiveReasonNoLongerOwned => 'En omista enää';

  @override
  String get purposeSport => 'Urheilu';

  @override
  String get purposeDaily => 'Arki';

  @override
  String get purposeWork => 'Työ';

  @override
  String get purposeOuting => 'Vapaa-aika';

  @override
  String get purposeFormal => 'Juhla';

  @override
  String get purposeTravel => 'Matkat';

  @override
  String get purposeHome => 'Kotioleilu';

  @override
  String get careDryClean => 'Kemiallinen pesu';

  @override
  String get careMachine => 'Konepesu';

  @override
  String get careHandWash => 'Käsinpesu';

  @override
  String get careUnspecified => 'Ei määritetty';

  @override
  String get washGroupHandCare => 'Käsinpesu tai kemiallinen pesu';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Valkoiset ja vaaleat';

  @override
  String get washGroupDark => 'Tummat ja värilliset';

  @override
  String get washGroupUnsorted => 'Ei väriä valittuna';

  @override
  String get untitledItem => 'Nimetön vaate';

  @override
  String get autoNameGenericItem => 'Vaate';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Hyvää huomenta';

  @override
  String get greetingAfternoon => 'Hyvää iltapäivää';

  @override
  String get greetingEvening => 'Hyvää iltaa';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n päivää sitten',
      one: '1 päivä sitten',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Aika pestä pyykkiä';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta odottaa pesua.',
      one: '1 vaate odottaa pesua.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Vaatekaappisi viikkoraportti';

  @override
  String get reminderWeeklyEmptyBody =>
      'Tällä viikolla ei ole vielä merkintöjä. Aloita siitä, mitä sinulla on tänään päällä.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Tällä viikolla käytettyjä vaatteita: $items, käyttökertoja yhteensä: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Osa vaatteista kaipaa sinua';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vaatetta on ollut käyttämättä yli $days päivää.',
      one: '1 vaate on ollut käyttämättä yli $days päivää.',
    );
    return '$_temp0 Vilkaise vaatekaappiisi!';
  }

  @override
  String filterOr(String a, String b) {
    return '$a tai $b';
  }

  @override
  String filterColors(String values) {
    return 'Väri: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Kausi: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Tilanne: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tunnisteet: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Haku: ”$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo käyttää kameraa vaatteidesi kuvaamiseen ja lisäämiseen vaatekaappiin. Kuvat tallennetaan vain tälle laitteelle.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo tarvitsee kuvien käyttöoikeuden, jotta voit lisätä vaatteidesi kuvia vaatekaappiin. Valitsemasi kuvat tallennetaan vain tälle laitteelle.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-paidat,tpaita,teepaita,*t-paita;shirt=paita,paidat,*kauluspaita,kauluspaidat,*paitapusero,flanellipaita,*pusero,*puserot,ruutupaita,farkkupaita;knit=*neule,neuleet,neulepaita,*villapaita,villapaidat,poolo,poolopaita,pullover;sweatshirt=*collegepaita,collegepaidat,college,svetari;hoodie=*huppari,hupparit,hupputakki,hupputakit;sleeveless=*toppi,topit,hihaton,hihaton paita;polo=*pikeepaita,pikeepaidat,pikee,polo;jeans=*farkut,*farkku,farmarit,farmarihousut;slacks=suorat housut,*pukuhousut,prässihousut,kangashousut,housut;cotton_pants=chinot,chinohousut,*puuvillahousut;shorts=*shortsit,*sortsit;skirt=*hame,*hameet;jogger=collegehousut,verkkarit,verryttelyhousut,joggerit,*treenihousut,lökärit;leggings=leggingsit,legginsit,*trikoot;coat=*villakangastakki,trenssi,trenssitakki,kangastakki,ulsteri,*päällystakki,päällystakit,villakangastakit;padding=*toppatakki,toppatakit,*untuvatakki,untuvatakit,*talvitakki,parka,talvitakit;jacket=*farkkutakki,*nahkatakki,*tuulitakki,*sadetakki,*kuoritakki,rotsi,*takki,*takit;blazer=*bleiseri,bleiserit,*pikkutakki,puvuntakki,jakku,pikkutakit;jumper=*pusakka,pusakat,bomber,bombertakki;cardigan=*neuletakki,neuletakit,*villatakki,villatakit;vest=*liivi,*liivit;dress=*mekko,*mekot,leninki,leningit;jumpsuit=*haalari,*haalarit,jumpsuit,housupuku;sneakers=*tennarit,tennari,*lenkkarit,lenkkari,sneakerit,*juoksukengät;dress_shoes=*juhlakengät,*korkokengät,korkkarit,avokkaat,pukukengät,nauhakengät,ballerinat;boots=*saappaat,saapas,*nilkkurit,*maiharit,*talvikengät,buutsit;sandals=*sandaalit,sandaali,*sandaletit,*varvastossut,*läpsyt,*tohvelit;loafers=loaferit,mokkasiinit;backpack=*reppu,*reput;shoulder_bag=*olkalaukku,olkalaukut,käsilaukku;tote_bag=*kassi,*kassit,tote,totebag;cross_bag=crossbody,crossbody-laukku,postilaukku;clutch=*kirjekuorilaukku,clutch,iltalaukku;hat=*pipo,*pipot,*hattu,*hatut,*lippis,lippikset,*lakki,baskeri,päähine;scarf=*huivi,*huivit,kaulaliina;belt=*vyö,*vyöt;gloves=*käsineet,käsine,*hanskat,hanska,*rukkaset,*lapaset;socks=*sukat,*sukka;jewelry=*koru,*korut,*sormus,*sormukset,*korvis,*korvikset,*korvakorut,rannekoru,riipus;watch=*kello,rannekello,*kellot;eyewear=*silmälasit,*aurinkolasit,arskat,lasit;tie=*solmio,*solmiot,kravatti,*rusetti';

  @override
  String get nameKeywordsColors =>
      'black=*musta,mustat;white=*valkoinen,valkoiset,valkea;gray=*harmaa,antrasiitti,*harmaat;ivory=norsunluu,norsunluunvalkoinen,luonnonvalkoinen,kermanvalkoinen,kerma;beige=beige,beiget,beesi,hiekka;camel=kameli,kamelinruskea,camel;brown=*ruskea,ruskeat,konjakki;navy=tummansininen,tummansiniset,laivastonsininen,navy;blue=sininen,siniset,koboltinsininen,koboltti;skyblue=vaaleansininen,vaaleansiniset,taivaansininen;denim=farkunsininen,denim;green=*vihreä,vihreät;khaki=khaki,khakinvihreä,oliivi,oliivinvihreä,armeijanvihreä;red=punainen,punaiset,kirkkaanpunainen;burgundy=viininpunainen,viininpunaiset,burgundi,tummanpunainen;pink=pinkki,pinkit,vaaleanpunainen,vaaleanpunaiset,roosa;purple=violetti,violetit,lila,liila,laventeli;yellow=*keltainen,keltaiset,sinappi;orange=*oranssi,oranssit';

  @override
  String get nameKeywordsMaterials =>
      'cotton=*puuvilla,puuvillainen,puuvillaa,puuvillapaita;wool=*villa,villainen,villaa,merino,*neulos,villakangas,villapaita,villatakki,villakangastakki,villahuivi,villasukat;cashmere=kašmir,kashmir,kasmir;denim=denim,farkku,farkkukangas,farkkutakki,farkut,farkkupaita;leather=*nahka,nahkainen,nahkaa,mokka,mokkanahka,nahkatakki,nahkalaukku,nahkavyö,nahkakengät;linen=*pellava,pellavainen,pellavaa,pellavapaita;silk=*silkki,silkkinen,silkkiä,satiini,silkkipaita,silkkihuivi;synthetic=polyesteri,nailon,nylon,fleece,akryyli,gore-tex,tekokuitu,synteettinen';

  @override
  String get nameKeywordsPatterns =>
      'solid=yksivärinen,yksiväriset;stripe=*raidallinen,raidalliset,*raitainen,raitaiset,raita,raidat,raitapaita;check=*ruudullinen,ruudulliset,*ruutu,ruutuinen,skottiruutu,tartaani,ruutupaita;dot=*pilkullinen,pilkulliset,pilkku,pallokuvio,polka dot,pallokuvioinen;graphic=printti,printtipaita,logo,painokuva,kuvallinen;floral=*kukallinen,kukalliset,*kukka,kukkakuvio,kukkamekko,kukkakuvioinen';

  @override
  String get laundryTip1 =>
      'Pese pellava kylmässä vedessä, niin luonnonkuidut pysyvät hyvinä.';

  @override
  String get laundryTip2 =>
      'Pese kašmirneuleet käsin ja kuivata ne tasossa varjossa.';

  @override
  String get laundryTip3 =>
      'Käännä farkut nurin ja pese kylmässä, niin väri haalistuu hitaammin.';

  @override
  String get laundryTip4 =>
      'Silkkipuserolle turvallisinta on mieto pesuaine ja käsinpesu.';

  @override
  String get laundryTip5 =>
      'Lajittele tummat vaatteet värin mukaan ja pese ne ensimmäisellä kerralla erikseen.';

  @override
  String get laundryTip6 =>
      'Vie villakangastakit kauden lopussa kemialliseen pesuun ja säilytä ne ilmavassa paikassa.';

  @override
  String get laundryTip7 =>
      'Valkoisten T-paitojen kuivattaminen hetki auringossa voi auttaa pitämään ne kirkkaina.';

  @override
  String get laundryTip8 =>
      'Pese paksut tekstiilit, kuten pyyhkeet ja vuodevaatteet, erikseen, niin vaatteet hankautuvat vähemmän.';

  @override
  String get laundryTip9 =>
      'Hieman lyhyempi linkous on vaatteille hellävaraisempi.';

  @override
  String get laundryTip10 =>
      'Tuuleta käytettyjä vaatteita 30 minuuttia ennen kuin laitat ne kaappiin, niin hajut eivät tartu.';
}
