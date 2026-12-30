// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get itemDetailTitle => 'פרטי הפריט';

  @override
  String get editItemTitle => 'עריכת פריט';

  @override
  String get reminderChannelName => 'תזכורות מהארון';

  @override
  String get reminderChannelDescription =>
      'תזכורות על כביסה, סיכום שבועי ופריטים שלא נלבשו מזמן';

  @override
  String get errorDataSafeRetry => 'הנתונים השמורים שלכם בטוחים. נסו שוב.';

  @override
  String get retry => 'ניסיון נוסף';

  @override
  String get navHome => 'בית';

  @override
  String get navWardrobe => 'ארון';

  @override
  String get navLaundry => 'כביסה';

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String colorSwatchLabel(String color) {
    return 'צבע: $color';
  }

  @override
  String get cancel => 'ביטול';

  @override
  String get statusClean => 'נקי';

  @override
  String get statusNeedsWash => 'לכביסה';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'חזרה';

  @override
  String get addItemAction => 'הוספת פריט';

  @override
  String get wearDate => 'תאריך לבישה';

  @override
  String get ok => 'אישור';

  @override
  String wearSheetTitle(String day) {
    return 'נלבש: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n הפריטים שנבחרו יירשמו לאותו תאריך.',
      two: 'שני הפריטים שנבחרו יירשמו לאותו תאריך.',
      one: 'הפריט שנבחר יירשם לתאריך הזה.',
    );
    return '$_temp0 אפשר להשאיר את ההערה ריקה.';
  }

  @override
  String get wearSheetSingleHint => 'אפשר להוסיף הערה קצרה, או להשאיר ריק.';

  @override
  String get wearNoteExample => 'לדוגמה: פגישה במשרד, היה קצת חם';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'רישום $n פריטים',
      two: 'רישום שני פריטים',
      one: 'רישום פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'רישום';

  @override
  String get today => 'היום';

  @override
  String get yesterday => 'אתמול';

  @override
  String get pickDate => 'בחירת תאריך';

  @override
  String get itemNotFound => 'הפריט לא נמצא';

  @override
  String get photoLoadFailed =>
      'לא הצלחנו לטעון את התמונה. בדקו את הגישה לתמונות.';

  @override
  String get photoAddFailed => 'לא הצלחנו להוסיף את התמונות. נסו שוב.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'נוספו $n פריטים.',
      two: 'נוספו שני פריטים.',
      one: 'נוסף פריט אחד.',
    );
    return '$_temp0 רוצים לסדר עכשיו?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'נוספו $n פריטים.',
      two: 'נוספו שני פריטים.',
      one: 'נוסף פריט אחד.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed תמונות לא נוספו',
      two: 'שתי תמונות לא נוספו',
      one: 'תמונה אחת לא נוספה',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'לצאת בלי לשמור?';

  @override
  String get discardFormBody => 'כל מה שהזנתם עד עכשיו יימחק.';

  @override
  String get keepEditing => 'המשך עריכה';

  @override
  String get discard => 'יציאה';

  @override
  String get editFailed => 'לא הצלחנו לשמור את השינויים. נסו שוב.';

  @override
  String get addFailed => 'לא הצלחנו להוסיף את הפריט. נסו שוב.';

  @override
  String get itemUpdated => 'הפריט עודכן';

  @override
  String get savedAddNext => 'נשמר. אפשר להוסיף את הפריט הבא';

  @override
  String get itemAdded => 'הפריט נוסף לארון';

  @override
  String get required => 'חובה';

  @override
  String get nameOrPhotoHint => 'מספיק שם או תמונה';

  @override
  String autoNameHint(String name) {
    return 'אם תשאירו ריק, יישמר בשם \"$name\"';
  }

  @override
  String get editItemSubtitle => 'עריכת פריט';

  @override
  String get newItemSubtitle => 'פריט חדש';

  @override
  String get save => 'שמירה';

  @override
  String get addMultiplePhotos => 'הוספת כמה תמונות';

  @override
  String get itemNameLabel => 'שם';

  @override
  String get itemNameExample => 'לדוגמה: מעיל צמר בז׳';

  @override
  String get categoryLabel => 'קטגוריה';

  @override
  String get optional => 'לא חובה';

  @override
  String get subTypeLabel => 'סוג';

  @override
  String get categoryHint => 'עוד לא בטוחים? אפשר להשאיר ללא קטגוריה.';

  @override
  String get colorLabel => 'צבע';

  @override
  String get pickedFromPhoto => 'נבחר מהתמונה. לא מדויק? אפשר לשנות';

  @override
  String get colorLimitHint => 'עד 3 צבעים. הראשון הוא הצבע הראשי';

  @override
  String get seasonLabel => 'עונה';

  @override
  String get purposeLabel => 'שימוש';

  @override
  String get brandLabel => 'מותג';

  @override
  String get brandExample => 'לדוגמה: ZARA';

  @override
  String get materialLabel => 'חומר';

  @override
  String get patternLabel => 'דוגמה';

  @override
  String get tagLabel => 'תגיות';

  @override
  String get tagNote => 'מקומות, אירועים, מה שבא לכם';

  @override
  String get washCycleLabel => 'תדירות כביסה';

  @override
  String get washCycleOnHint => 'אחרי מספר הלבישות הזה הפריט יסומן \"לכביסה\".';

  @override
  String get washCycleOffHint => 'הוסיפו לסל הכביסה בעצמכם, כשצריך.';

  @override
  String get careMethodLabel => 'אופן הכביסה';

  @override
  String get careMethodHint =>
      'פעלו תמיד לפי תווית הטיפול שעל הבגד. לא בטוחים? השאירו \"לא צוין\".';

  @override
  String get purchaseDate => 'תאריך קנייה';

  @override
  String get saving => 'שומרים…';

  @override
  String get saveChanges => 'שמירת השינויים';

  @override
  String get addItemSubmit => 'הוספה';

  @override
  String get saveAndAddNext => 'שמירה והוספת פריט נוסף';

  @override
  String get moreInfoOptional => 'פרטים נוספים (לא חובה)';

  @override
  String get moreInfoSummary =>
      'מותג · חומר · דוגמה · תגיות · תדירות כביסה · אופן הכביסה · תאריך קנייה';

  @override
  String get trackByWears => 'מעקב לפי מספר לבישות';

  @override
  String get pickPurchaseDate => 'בחירת תאריך קנייה';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'מכינים את התמונות… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'מסירים רקעים ובוחרים צבעים';

  @override
  String get saveFailed => 'לא הצלחנו לשמור. נסו שוב.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים סודרו',
      two: 'שני פריטים סודרו',
      one: 'פריט אחד סודר',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'סידור פריטים';

  @override
  String get later => 'אחר כך';

  @override
  String get saveAndFinish => 'שמירה וסיום';

  @override
  String get saveAndNext => 'שמירה והבא';

  @override
  String get nothingToSort => 'אין מה לסדר';

  @override
  String get goBackButton => 'חזרה';

  @override
  String get allSeasons => 'כל העונות';

  @override
  String suggestedSeasons(String seasons) {
    return 'הצעה: $seasons';
  }

  @override
  String get takePhoto => 'צילום תמונה';

  @override
  String get chooseFromAlbum => 'בחירה מהאלבום';

  @override
  String get useOriginalPhoto => 'שימוש בתמונה המקורית';

  @override
  String get useOriginalPhotoHint => 'מציג את התמונה כפי שצולמה, עם הרקע';

  @override
  String get removePhoto => 'הסרת התמונה';

  @override
  String get changeItemPhoto => 'החלפת תמונה';

  @override
  String get addItemPhoto => 'הוספת תמונה';

  @override
  String get addPhotoHint => 'הוסיפו תמונה ונבחר את הצבעים';

  @override
  String get analyzingPhoto => 'מנתחים את התמונה…';

  @override
  String removeTagLabel(String tag) {
    return 'הסרת התגית $tag';
  }

  @override
  String get tagExample => 'לדוגמה: שחור, קיץ';

  @override
  String get addTag => 'הוספת תגית';

  @override
  String attachTagLabel(String tag) {
    return 'הוספת התגית $tag';
  }

  @override
  String get wearCount => 'לבישות';

  @override
  String get decreaseWearCount => 'הפחתת מספר הלבישות';

  @override
  String get increaseWearCount => 'הגדלת מספר הלבישות';

  @override
  String itemUnarchived(String name) {
    return 'חזר לארון: $name';
  }

  @override
  String get unarchiveFailed => 'לא הצלחנו להחזיר את הפריט לארון. נסו שוב.';

  @override
  String get archiveTitle => 'ארכיון';

  @override
  String get archiveLoadFailed => 'לא הצלחנו לטעון את הארכיון';

  @override
  String get archiveIntro =>
      'פריטים בארכיון לא מופיעים בארון, בנתונים שבמסך הבית ובסל הכביסה.\nהיסטוריית הלבישות והכביסות שלהם נשמרת.';

  @override
  String get archiveEmpty => 'אין פריטים בארכיון';

  @override
  String archivedOn(String date) {
    return 'הועבר לארכיון: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n לבישות בסך הכול',
      two: 'שתי לבישות בסך הכול',
      one: 'לבישה אחת בסך הכול',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'הצגת $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'החזרה לארון: $name';
  }

  @override
  String get unarchiveShort => 'החזרה';

  @override
  String get homeLoadFailed => 'לא הצלחנו לטעון את הארון';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'הארון של היום';

  @override
  String get laundryLoadFailed => 'לא הצלחנו לטעון את סל הכביסה';

  @override
  String get laundryBasket => 'סל כביסה';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ממתינים',
      two: 'שני פריטים ממתינים',
      one: 'פריט אחד ממתין',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return 'ועוד $n';
  }

  @override
  String get openLaundry => 'למסך הכביסה ›';

  @override
  String expertTip(String tip) {
    return 'טיפ ממומחים: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'סל הכביסה ריק. לחצו לחיצה ארוכה על פריטים בארון, או הקישו על \"סל כביסה\" במסך הפריט, כדי לאסוף אותם כאן.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים לסידור',
      two: 'שני פריטים לסידור',
      one: 'פריט אחד לסידור',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'בוחרים קטגוריה, צבע ועונה בהקשה';

  @override
  String get statTotal => 'כל הפריטים';

  @override
  String get statClean => 'פריטים נקיים';

  @override
  String get statNeedsCare => 'לכביסה';

  @override
  String get logWearFailed => 'לא הצלחנו לרשום את הלבישה. נסו שוב.';

  @override
  String get noLoggableItems => 'אין פריטים לרישום';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'נרשמו $n פריטים',
      two: 'נרשמו שני פריטים',
      one: 'נרשם פריט אחד',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'ביטול הפעולה';

  @override
  String get wearLogUndone => 'רישום הלבישה בוטל';

  @override
  String get itemsLoadFailed => 'לא הצלחנו לטעון את הפריטים';

  @override
  String get todayWearTitle => 'מה לבשתי היום';

  @override
  String get todayWearEmptyHint =>
      'הוסיפו בגדים ותוכלו לרשום כאן מה אתם לובשים.';

  @override
  String get todayWearHint => 'הקישו על מה שאתם לובשים ורשמו הכול בבת אחת.';

  @override
  String get addFirstItem => 'הוספת הפריט הראשון';

  @override
  String get logging => 'רושמים…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'רישום $n פריטים להיום',
      two: 'רישום שני פריטים להיום',
      one: 'רישום פריט אחד להיום',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'תאריך והערה';

  @override
  String selectItemLabel(String name) {
    return 'בחירת $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'הלבישה נרשמה · $day';
  }

  @override
  String get undoWearFailed => 'לא הצלחנו לבטל את רישום הלבישה. נסו שוב.';

  @override
  String get changeWearDateFailed => 'לא הצלחנו לשנות את התאריך. נסו שוב.';

  @override
  String wearDateChanged(String date) {
    return 'התאריך שונה: $date';
  }

  @override
  String get changeBasketFailed => 'לא הצלחנו לעדכן את סל הכביסה. נסו שוב.';

  @override
  String get removedFromBasket => 'הוסר מסל הכביסה';

  @override
  String get addedToBasket => 'נוסף לסל הכביסה';

  @override
  String get editNoteFailed => 'לא הצלחנו לערוך את ההערה. נסו שוב.';

  @override
  String get noteEdited => 'ההערה עודכנה';

  @override
  String get deleteWearFailed => 'לא הצלחנו למחוק את רישום הלבישה. נסו שוב.';

  @override
  String get wearDeleted => 'רישום הלבישה נמחק';

  @override
  String get archiveFailed => 'לא הצלחנו להעביר את הפריט לארכיון. נסו שוב.';

  @override
  String get itemArchived => 'הועבר לארכיון. ההיסטוריה נשמרת';

  @override
  String get itemBackInWardrobe => 'הפריט חזר לארון';

  @override
  String get deleteItemFailed => 'לא הצלחנו למחוק את הפריט. נסו שוב.';

  @override
  String get itemDeleted => 'הפריט נמחק מהארון';

  @override
  String get itemLoadFailed => 'לא הצלחנו לטעון את הפריט';

  @override
  String get menuEdit => 'עריכה';

  @override
  String get menuUnarchive => 'החזרה לארון';

  @override
  String get menuArchive => 'העברה לארכיון';

  @override
  String get menuDelete => 'מחיקה';

  @override
  String get logWear => 'רישום לבישה';

  @override
  String get logWearShort => 'רישום לבישה';

  @override
  String get removeFromBasketShort => 'הסרה מהכביסה';

  @override
  String get wearHistory => 'היסטוריית לבישות';

  @override
  String get archivedStatus => 'בארכיון';

  @override
  String get archivedNotice =>
      'הפריט לא מופיע בארון, בנתונים שבמסך הבית ובסל הכביסה. היסטוריית הלבישות והכביסות שלו נשמרת.';

  @override
  String get archiveDialogTitle => 'להעביר את הפריט לארכיון?';

  @override
  String get archiveDialogBody =>
      'הפריט לא יופיע בארון, בנתונים שבמסך הבית ובסל הכביסה.\nהתמונה והיסטוריית הלבישות והכביסות יישמרו.\nאפשר להחזיר אותו מהארכיון בכל רגע.';

  @override
  String get archiveReasonOptional => 'סיבה (לא חובה)';

  @override
  String get archiveConfirm => 'העברה לארכיון';

  @override
  String get deleteWearTitle => 'למחוק את רישום הלבישה?';

  @override
  String get deleteWearBody =>
      'גם מספר הלבישות והמצב של הפריט יתעדכנו. אי אפשר לבטל את הפעולה.';

  @override
  String get delete => 'מחיקה';

  @override
  String get deleteItemTitle => 'למחוק את הפריט?';

  @override
  String get deleteItemBody =>
      'התמונה וכל היסטוריית הלבישות והכביסות יימחקו.\nאי אפשר לבטל את הפעולה.\nכדי לשמור את ההיסטוריה, בחרו \"העברה לארכיון\".';

  @override
  String get editNote => 'עריכת הערה';

  @override
  String get editNoteSubtitle =>
      'רק ההערה של הרישום הזה תשתנה. הספירה והמצב יישארו כמו שהם.';

  @override
  String get editNoteExample => 'לדוגמה: אירוע בחוץ, היה קצת חם';

  @override
  String get noPhotoHint => 'אין תמונה · אפשר להוסיף דרך \"עריכה\"';

  @override
  String get editDate => 'שינוי תאריך';

  @override
  String get deleteLog => 'מחיקת הרישום';

  @override
  String get historyLoadFailed => 'לא הצלחנו לטעון את היסטוריית הלבישות';

  @override
  String get historyEmpty => 'עדיין אין רישומים.';

  @override
  String get eventWashed => 'כובס';

  @override
  String get wearLog => 'נלבש';

  @override
  String get manageLog => 'ניהול הרישום';

  @override
  String get wearsSinceWash => 'לבישות מאז הכביסה';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• יעד: כביסה אחרי $n לבישות',
      two: '• יעד: כביסה אחרי שתי לבישות',
      one: '• יעד: כביסה אחרי לבישה אחת',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'סך הלבישות';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'כביסה אחרונה';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים כובסו',
      two: 'שני פריטים כובסו',
      one: 'פריט אחד כובס',
    );
    return '$_temp0';
  }

  @override
  String get washFailed => 'לא הצלחנו לסמן שהפריטים כובסו. נסו שוב.';

  @override
  String get laundryIntro =>
      'פריטים שהוספתם או שצריכים כביסה.\nכבסו אותם לפי צבע ואופן הכביסה, וסמנו כשסיימתם.';

  @override
  String get washing => 'מסמנים שכובסו…';

  @override
  String get markSelectedWashed => 'סימון הנבחרים: כובסו';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים לכביסה',
      two: 'שני פריטים לכביסה',
      one: 'פריט אחד לכביסה',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'ניקוי הבחירה';

  @override
  String get selectAll => 'בחירת הכול';

  @override
  String get laundryEmpty => 'אין מה לכבס.';

  @override
  String get clearGroup => 'ביטול בחירת הקבוצה';

  @override
  String get selectGroup => 'בחירת הקבוצה';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'הצגת $name, $category · $care, לבישות $wears/$cycle';
  }

  @override
  String get backupSubject => 'גיבוי Closetimo';

  @override
  String get backupCreating => 'יוצרים את קובץ הגיבוי';

  @override
  String get backupFailed => 'הגיבוי לא הצליח';

  @override
  String get backupExportFailed => 'לא הצלחנו לייצא את קובץ הגיבוי';

  @override
  String get backupCanceled => 'הגיבוי בוטל';

  @override
  String get backupExported => 'ייצוא הגיבוי הושלם';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n תמונות לא נמצאו',
      two: 'שתי תמונות לא נמצאו',
      one: 'תמונה אחת לא נמצאה',
    );
    return 'ייצוא הגיבוי הושלם · $_temp0';
  }

  @override
  String get restoreCanceled => 'השחזור בוטל';

  @override
  String get backupChecking => 'בודקים את קובץ הגיבוי';

  @override
  String get restoreUnavailable => 'אי אפשר לשחזר';

  @override
  String get restoring => 'משחזרים';

  @override
  String get restoreFailed => 'השחזור לא הצליח';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items פריטים',
      two: 'שני פריטים',
      one: 'פריט אחד',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs רישומים',
      two: 'שני רישומים',
      one: 'רישום אחד',
    );
    return 'הגיבוי שוחזר · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'אי אפשר לקרוא את קובץ הגיבוי.\nייתכן שהוא פגום או שאינו גיבוי של Closetimo.';

  @override
  String get backupErrorNewer =>
      'הגיבוי נוצר בגרסה חדשה יותר של האפליקציה.\nעדכנו את האפליקציה ונסו שוב.';

  @override
  String get backupErrorVersion => 'פורמט הגיבוי הזה לא נתמך.';

  @override
  String get backupErrorStorage =>
      'אין מספיק מקום אחסון.\nפנו קצת מקום ונסו שוב.';

  @override
  String get backupErrorIo => 'לא הצלחנו לעבד את הקובץ.\nנסו שוב מאוחר יותר.';

  @override
  String get backupErrorUnknown => 'משהו השתבש.\nנסו שוב מאוחר יותר.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nהנתונים הקיימים שלכם לא השתנו.';
  }

  @override
  String get restoreDialogTitle => 'לשחזר מהגיבוי?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'גיבוי: $created\nפריטים: $items · רישומים: $logs · תמונות: $photos\n\nהארון הנוכחי (פריטים: $currentItems · רישומים: $currentLogs)\nיימחק כולו ויוחלף בתוכן הגיבוי.\nאי אפשר לבטל את הפעולה.';
  }

  @override
  String get restore => 'שחזור';

  @override
  String get browserOpenFailed =>
      'לא הצלחנו לפתוח את הדפדפן. נסו שוב מאוחר יותר.';

  @override
  String get settingsLoadFailed => 'לא הצלחנו לטעון את ההגדרות';

  @override
  String get settingsIntro => 'התאימו את האפליקציה לטעם שלכם.';

  @override
  String get manageItemsSection => 'ניהול פריטים';

  @override
  String get manageTags => 'ניהול תגיות';

  @override
  String get dataSection => 'נתונים';

  @override
  String get dataSectionCaption =>
      'קובצי הגיבוי נשמרים רק במקום שתבחרו (קבצים, iCloud Drive, Google Drive ועוד). הם כוללים את תמונות הפריטים ואת ההיסטוריה.';

  @override
  String get backupData => 'גיבוי נתונים';

  @override
  String get restoreFromBackup => 'שחזור מגיבוי';

  @override
  String get otherSection => 'אחר';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get appInfo => 'גרסת האפליקציה';

  @override
  String get photoAnalysisSection => 'ניתוח תמונות';

  @override
  String get photoAnalysisCaptionAndroid =>
      'התמונות מנותחות רק במכשיר הזה ולא יוצאות ממנו. ייתכן ש-Google ML Kit ישלח ל-Google נתוני אבחון (כמו דגם המכשיר ומדדי ביצועים). התוצאות הן הצעות בלבד, ואפשר לשנות אותן תמיד.';

  @override
  String get photoAnalysisCaption =>
      'התמונות מנותחות רק במכשיר הזה ולא נשלחות לשום מקום. התוצאות הן הצעות בלבד, ואפשר לשנות אותן תמיד.';

  @override
  String get suggestPhotoColors => 'הצעת צבעים מתמונות';

  @override
  String get alwaysOn => 'תמיד פועל';

  @override
  String get autoRemoveBackground => 'הסרת רקע מתמונות';

  @override
  String get onDeviceAi => 'ניתוח AI מפורט במכשיר';

  @override
  String get onDeviceAiPreparing => 'ניתוח AI מפורט במכשיר (המודל בהכנה)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'כדי להשתמש בזה, הפעילו את Apple Intelligence';

  @override
  String get curatorInitial => 'ה';

  @override
  String get curatorName => 'האוסף שלי';

  @override
  String get curatorSinceToday => 'רק התחלנו';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n חודשים יחד',
      two: 'חודשיים יחד',
      one: 'חודש אחד יחד',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed => 'לא הצלחנו לשנות את התזכורת. נסו שוב.';

  @override
  String get notificationsDeniedTitle => 'ההתראות כבויות';

  @override
  String get notificationsDeniedBody =>
      'אשרו התראות מ-Closetimo בהגדרות הטלפון, ואז הפעילו שוב את התזכורת.';

  @override
  String get close => 'סגירה';

  @override
  String get openSettings => 'פתיחת ההגדרות';

  @override
  String get openSettingsFailed => 'לא הצלחנו לפתוח את הגדרות הטלפון.';

  @override
  String get remindersSection => 'תזכורות';

  @override
  String get remindersCaption => 'מתוזמנות רק במכשיר הזה, בלי אינטרנט.';

  @override
  String get laundryReminder => 'תזכורת כביסה';

  @override
  String get laundryReminderDescription => 'כשיש פריטים לכביסה';

  @override
  String get weeklyReport => 'סיכום שבועי של הארון';

  @override
  String get weeklyReportDescription => 'כל יום ראשון: מה לבשתם השבוע';

  @override
  String get unwornReminder => 'פריטים שלא נלבשו';

  @override
  String unwornReminderDescription(int days) {
    return 'בשבת הראשונה של כל חודש: פריטים שלא נלבשו יותר מ-$days יום';
  }

  @override
  String get reminderTime => 'שעת התזכורת';

  @override
  String get reminderTimeHint => 'כל התזכורות הפעילות נשלחות בשעה הזאת.';

  @override
  String get mergeTagsTitle => 'למזג תגיות?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return 'התגית \"$from\" ($fromCount) תמוזג לתוך \"$to\" ($toCount). בפריטים עם שתי התגיות תישאר רק אחת.';
  }

  @override
  String get merge => 'מיזוג';

  @override
  String get changeTagFailed => 'לא הצלחנו לשנות את התגית. נסו שוב.';

  @override
  String tagMerged(String tag) {
    return 'מוזגה לתוך \"$tag\"';
  }

  @override
  String tagRenamed(String tag) {
    return 'השם שונה ל-\"$tag\"';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'למחוק את התגית \"$tag\"?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'התגית תוסר מ-$n פריטים.',
      two: 'התגית תוסר משני פריטים.',
      one: 'התגית תוסר מפריט אחד.',
    );
    return '$_temp0 הבגדים והיסטוריית הלבישות יישמרו.';
  }

  @override
  String get deleteTagConfirm => 'מחיקה';

  @override
  String get deleteTagFailed => 'לא הצלחנו למחוק את התגית. נסו שוב.';

  @override
  String tagDeleted(String tag) {
    return 'התגית \"$tag\" נמחקה';
  }

  @override
  String get tagsLoadFailed => 'לא הצלחנו לטעון את התגיות';

  @override
  String get tagManageIntro =>
      'שינוי שם של תגית מתעדכן בכל הפריטים שלה. אם בוחרים שם שכבר קיים, שתי התגיות מתמזגות. מחיקת תגית לא מוחקת בגדים או היסטוריית לבישות.';

  @override
  String get tagsEmpty =>
      'עדיין אין תגיות.\nאפשר להוסיף בעריכת פריט, או לבחור כמה פריטים בארון.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים',
      two: 'שני פריטים',
      one: 'פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'שינוי השם של \"$tag\"';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'מחיקת \"$tag\"';
  }

  @override
  String get renameTagTitle => 'שינוי שם תגית';

  @override
  String get newName => 'שם חדש';

  @override
  String get change => 'שינוי';

  @override
  String bucketAll(String bucket) {
    return 'הכול: $bucket';
  }

  @override
  String get readyToWear => 'מוכן ללבישה';

  @override
  String seasonItems(String season) {
    return 'לעונה: $season';
  }

  @override
  String get all => 'הכול';

  @override
  String get noTagToRemove => 'התגית לא הייתה באף אחד מהפריטים';

  @override
  String get tagAlreadyAttached => 'התגית כבר נמצאת בכל הפריטים';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'מ-$n פריטים',
      two: 'משני פריטים',
      one: 'מפריט אחד',
    );
    return 'התגית $tag הוסרה $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ל-$n פריטים',
      two: 'לשני פריטים',
      one: 'לפריט אחד',
    );
    return 'התגית $tag נוספה $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'עריכת תגיות ל-$n פריטים',
      two: 'עריכת תגיות לשני פריטים',
      one: 'עריכת תגיות לפריט אחד',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'תגיות להוספה';

  @override
  String get newTagHint => 'תגית חדשה (לדוגמה: שחור, קיץ)';

  @override
  String get attach => 'הוספה';

  @override
  String get attachExistingTags => 'הוספת תגית קיימת';

  @override
  String get detachFromSelected => 'הסרה מהפריטים שנבחרו';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים',
      two: 'שני פריטים',
      one: 'פריט אחד',
    );
    return 'הסרת התגית $tag, $_temp0';
  }

  @override
  String get detachTagHint => 'הסרת תגית לא מוחקת בגדים או היסטוריית לבישות.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'מעבדים $n פריטים…',
      two: 'מעבדים שני פריטים…',
      one: 'מעבדים פריט אחד…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n נבחרו',
      two: 'נבחרו שניים',
      one: 'נבחר אחד',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'סינון: $summary';
  }

  @override
  String get resetSelection => 'ניקוי';

  @override
  String get exitSelection => 'יציאה מהבחירה';

  @override
  String get actionFailed => 'הפעולה לא הושלמה. נסו שוב.';

  @override
  String get logWearFailedKeepSelection =>
      'לא הצלחנו לרשום את הלבישה. הבחירה שלכם נשמרה.';

  @override
  String skippedItems(int n) {
    return ' (דילגנו על $n)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'נרשמו $n פריטים',
      two: 'נרשמו שני פריטים',
      one: 'נרשם פריט אחד',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed => 'לא הצלחנו להוסיף לסל הכביסה. נסו שוב.';

  @override
  String get allInBasketAlready => 'כולם כבר בסל הכביסה';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים נוספו לסל הכביסה',
      two: 'שני פריטים נוספו לסל הכביסה',
      one: 'פריט אחד נוסף לסל הכביסה',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'לא נמצאו פריטים.';

  @override
  String get wardrobeEmpty =>
      'עדיין אין פריטים.\nהקישו על + למעלה כדי להוסיף את הראשון.';

  @override
  String get myWardrobe => 'הארון שלי';

  @override
  String get wardrobeIntro => 'האוסף שלכם, מסודר לפי ניקיון ותדירות לבישה.';

  @override
  String get wardrobeLoadFailed => 'לא הצלחנו לטעון את הארון';

  @override
  String get addToBasketShort => 'הוספה לכביסה';

  @override
  String get detailFilter => 'סינון';

  @override
  String get detailFilterHint =>
      'מוצגים פריטים שמתאימים לפחות לבחירה אחת בכל שורה שבה בחרתם.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'הצגת $n פריטים',
      two: 'הצגת שני פריטים',
      one: 'הצגת פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n תוצאות',
      two: 'שתי תוצאות',
      one: 'תוצאה אחת',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'איפוס הסינון';

  @override
  String get todayWearLogged => 'הלבישה של היום נרשמה';

  @override
  String quickActionsLabel(String name) {
    return 'פעולות מהירות: $name';
  }

  @override
  String get removeFromBasket => 'הסרה מסל הכביסה';

  @override
  String get addToBasket => 'הוספה לסל הכביסה';

  @override
  String get findByTag => 'חיפוש לפי תגית';

  @override
  String get findByTagHint =>
      'מוצגים פריטים עם לפחות אחת מהתגיות שנבחרו. פועל יחד עם הסינון לפי קטגוריה ושימוש.';

  @override
  String get showAll => 'הצגת הכול';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'החלת $n תגיות',
      two: 'החלת שתי תגיות',
      one: 'החלת תגית אחת',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'סינון, $n מסננים פעילים',
      two: 'סינון, שני מסננים פעילים',
      one: 'סינון, מסנן פעיל אחד',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'פריטים שמתאימים לעונה \"$season\" או שלא הוגדרה להם עונה.';
  }

  @override
  String get readyFilterHint =>
      'פריטים שעוד לא צריכים כביסה ואינם בסל הכביסה. זה מבוסס על הרישומים שלכם, אז כדאי לבדוק את המצב בפועל.';

  @override
  String get searchHint => 'חיפוש שם, צבע, מותג, תגית';

  @override
  String get clearSearch => 'ניקוי החיפוש';

  @override
  String tagFilterSingle(String tag) {
    return 'תגית: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n תגיות',
      two: 'שתי תגיות',
      one: 'תגית אחת',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'מצב';

  @override
  String get sortRecentShort => 'נלבשו לאחרונה';

  @override
  String get sortMostWornShort => 'הכי נלבשים';

  @override
  String get sortStatus => 'מיון: מצב (נקיים קודם)';

  @override
  String get sortRecent => 'מיון: נלבשו לאחרונה';

  @override
  String get sortMostWorn => 'מיון: הכי נלבשים';

  @override
  String get sortPicker => 'בחירת סדר המיון';

  @override
  String sortLabel(String sort) {
    return 'מיון: $sort';
  }

  @override
  String initFailed(String error) {
    return 'לא הצלחנו להפעיל את האפליקציה.\n$error';
  }

  @override
  String get subTypeTshirt => 'טי שירט';

  @override
  String get subTypeShirt => 'מכופתרת/בלוזה';

  @override
  String get subTypeKnit => 'סריג';

  @override
  String get subTypeSweatshirt => 'סווטשירט';

  @override
  String get subTypeHoodie => 'קפוצ׳ון';

  @override
  String get subTypeSleeveless => 'גופייה';

  @override
  String get subTypePolo => 'חולצת פולו';

  @override
  String get subTypeJeans => 'ג׳ינס';

  @override
  String get subTypeSlacks => 'מכנסיים מחויטים';

  @override
  String get subTypeCottonPants => 'מכנסי צ׳ינו';

  @override
  String get subTypeShorts => 'מכנסיים קצרים';

  @override
  String get subTypeSkirt => 'חצאית';

  @override
  String get subTypeJogger => 'מכנסי טרנינג';

  @override
  String get subTypeLeggings => 'טייץ';

  @override
  String get subTypeCoat => 'מעיל ארוך';

  @override
  String get subTypePadding => 'מעיל פוך';

  @override
  String get subTypeJacket => 'ג׳קט';

  @override
  String get subTypeBlazer => 'בלייזר';

  @override
  String get subTypeJumper => 'ג׳קט קז׳ואל';

  @override
  String get subTypeCardigan => 'קרדיגן';

  @override
  String get subTypeVest => 'וסט';

  @override
  String get subTypeDress => 'שמלה';

  @override
  String get subTypeJumpsuit => 'אוברול';

  @override
  String get subTypeSneakers => 'סניקרס';

  @override
  String get subTypeDressShoes => 'נעליים אלגנטיות';

  @override
  String get subTypeBoots => 'מגפיים';

  @override
  String get subTypeSandals => 'סנדלים/כפכפים';

  @override
  String get subTypeLoafers => 'מוקסינים';

  @override
  String get subTypeBackpack => 'תיק גב';

  @override
  String get subTypeShoulderBag => 'תיק כתף';

  @override
  String get subTypeToteBag => 'תיק טוט';

  @override
  String get subTypeCrossBag => 'תיק צד';

  @override
  String get subTypeClutch => 'קלאץ׳';

  @override
  String get subTypeHat => 'כובע';

  @override
  String get subTypeScarf => 'צעיף';

  @override
  String get subTypeBelt => 'חגורה';

  @override
  String get subTypeGloves => 'כפפות';

  @override
  String get subTypeSocks => 'גרביים';

  @override
  String get subTypeJewelry => 'תכשיטים';

  @override
  String get subTypeWatch => 'שעון';

  @override
  String get subTypeEyewear => 'משקפיים';

  @override
  String get subTypeTie => 'עניבה';

  @override
  String get colorBlack => 'שחור';

  @override
  String get colorWhite => 'לבן';

  @override
  String get colorGray => 'אפור';

  @override
  String get colorIvory => 'שנהב';

  @override
  String get colorBeige => 'בז׳';

  @override
  String get colorCamel => 'קאמל';

  @override
  String get colorBrown => 'חום';

  @override
  String get colorNavy => 'כחול כהה';

  @override
  String get colorBlue => 'כחול';

  @override
  String get colorSkyblue => 'תכלת';

  @override
  String get colorDenim => 'כחול ג׳ינס';

  @override
  String get colorGreen => 'ירוק';

  @override
  String get colorKhaki => 'חאקי';

  @override
  String get colorRed => 'אדום';

  @override
  String get colorBurgundy => 'בורדו';

  @override
  String get colorPink => 'ורוד';

  @override
  String get colorPurple => 'סגול';

  @override
  String get colorYellow => 'צהוב';

  @override
  String get colorOrange => 'כתום';

  @override
  String get materialCotton => 'כותנה';

  @override
  String get materialWool => 'צמר/סריג';

  @override
  String get materialCashmere => 'קשמיר';

  @override
  String get materialDenim => 'ג׳ינס';

  @override
  String get materialLeather => 'עור';

  @override
  String get materialLinen => 'פשתן';

  @override
  String get materialSilk => 'משי';

  @override
  String get materialSynthetic => 'טכני/סינתטי';

  @override
  String get patternSolid => 'חלק';

  @override
  String get patternStripe => 'פסים';

  @override
  String get patternCheck => 'משבצות';

  @override
  String get patternDot => 'נקודות';

  @override
  String get patternGraphic => 'הדפס/לוגו';

  @override
  String get patternFloral => 'פרחוני';

  @override
  String get categoryOuter => 'מעילים וג׳קטים';

  @override
  String get categoryTop => 'חלק עליון';

  @override
  String get categoryBottom => 'חלק תחתון';

  @override
  String get categoryOnepiece => 'שמלות';

  @override
  String get categoryShoes => 'נעליים';

  @override
  String get categoryBag => 'תיקים';

  @override
  String get categoryAccessory => 'אקססוריז';

  @override
  String get categoryActivewear => 'בגדי ספורט';

  @override
  String get categoryEtc => 'אחר';

  @override
  String get categoryUncategorized => 'ללא קטגוריה';

  @override
  String get bucketOthers => 'כל השאר';

  @override
  String get seasonSpring => 'אביב';

  @override
  String get seasonSummer => 'קיץ';

  @override
  String get seasonAutumn => 'סתיו';

  @override
  String get seasonWinter => 'חורף';

  @override
  String get archiveReasonNone => 'ללא סיבה';

  @override
  String get archiveReasonSeasonal => 'לא בעונה';

  @override
  String get archiveReasonNoLongerOwned => 'כבר לא אצלי';

  @override
  String get purposeSport => 'ספורט';

  @override
  String get purposeDaily => 'יומיום';

  @override
  String get purposeWork => 'עבודה';

  @override
  String get purposeOuting => 'בילוי';

  @override
  String get purposeFormal => 'רשמי';

  @override
  String get purposeTravel => 'טיולים';

  @override
  String get purposeHome => 'בית';

  @override
  String get careDryClean => 'ניקוי יבש';

  @override
  String get careMachine => 'כביסה במכונה';

  @override
  String get careHandWash => 'כביסה ביד';

  @override
  String get careUnspecified => 'לא צוין';

  @override
  String get washGroupHandCare => 'כביסה ביד/ניקוי יבש';

  @override
  String get washGroupDenim => 'ג׳ינס';

  @override
  String get washGroupLight => 'לבנים ובהירים';

  @override
  String get washGroupDark => 'כהים וצבעוניים';

  @override
  String get washGroupUnsorted => 'ללא צבע מוגדר';

  @override
  String get untitledItem => 'פריט ללא שם';

  @override
  String get autoNameGenericItem => 'פריט';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'בוקר טוב';

  @override
  String get greetingAfternoon => 'צהריים טובים';

  @override
  String get greetingEvening => 'ערב טוב';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'לפני $n ימים',
      two: 'לפני יומיים',
      one: 'לפני יום',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'הגיע הזמן לכביסה';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים מחכים לכביסה.',
      two: 'שני פריטים מחכים לכביסה.',
      one: 'פריט אחד מחכה לכביסה.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'הסיכום השבועי של הארון';

  @override
  String get reminderWeeklyEmptyBody =>
      'עדיין לא נרשם כלום השבוע. אפשר להתחיל במה שאתם לובשים היום.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'פריטים שנלבשו השבוע: $items, סך הלבישות: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'יש בגדים שמתגעגעים אליכם';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פריטים לא נלבשו',
      two: 'שני פריטים לא נלבשו',
      one: 'פריט אחד לא נלבש',
    );
    return '$_temp0 יותר מ-$days יום. אולי שווה להציץ?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a או $b';
  }

  @override
  String filterColors(String values) {
    return 'צבע: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'עונה: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'שימוש: $value';
  }

  @override
  String filterTags(String values) {
    return 'תגיות: $values';
  }

  @override
  String filterQuery(String query) {
    return 'חיפוש: \"$query\"';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo משתמשת במצלמה כדי לצלם את הבגדים שלכם ולהוסיף אותם לארון. התמונות נשמרות רק במכשיר הזה.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo צריכה גישה לתמונות כדי שתוכלו להוסיף תמונות של הבגדים שלכם לארון. התמונות שתבחרו נשמרות רק במכשיר הזה.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=טי שירט,טישירט,טי-שירט,חולצת טי,חולצות טי,חולצה קצרה,חולצה,חולצות,חולצת;shirt=חולצה מכופתרת,חולצות מכופתרות,מכופתרת,חולצת כפתורים,חולצת משי,חולצת סאטן,חולצת פשתן,בלוזה,בלוזות,חולצה אלגנטית,חולצה מחויטת,חולצת ג\'ינס,חולצת ג׳ינס;knit=סריג,סריגים,סוודר,סוודרים,גולף;sweatshirt=סווטשירט,סווטשרט,סווטשירטים,מיזע,פוטר;hoodie=קפוצ\'ון,קפוצ׳ון,קפוצון,קפוצ\'ונים,קפוצ׳ונים,הודי;sleeveless=גופייה,גופיה,גופיות,ללא שרוולים,בלי שרוולים,חולצה ללא שרוולים,חולצה בלי שרוולים;polo=פולו,חולצת פולו,חולצות פולו;jeans=ג\'ינס,ג׳ינס,גינס,ג\'ינסים,ג׳ינסים,מכנסי ג\'ינס,מכנסי ג׳ינס;slacks=מכנסיים מחויטים,מכנס מחויט,מכנסי חליפה,מכנסיים אלגנטיים,מכנסיים,מכנס,מכנסי;cotton_pants=צ\'ינו,צ׳ינו,מכנסי צ\'ינו,מכנסי צ׳ינו,מכנסי כותנה;shorts=מכנסיים קצרים,מכנס קצר,מכנסונים,שורט,שורטס,ברמודה;skirt=חצאית,חצאיות;jogger=טרנינג,מכנסי טרנינג,מכנסי ג\'וגר,מכנסי ג׳וגר,ג\'וגר,ג׳וגר,ג\'וגרים,ג׳וגרים,מכנסי ריצה;leggings=טייץ,טייצים,לגינס;coat=מעיל,מעילים,מעיל ארוך,מעיל צמר,טרנץ\',טרנץ׳;padding=מעיל פוך,מעילי פוך,פוך,פארקה,דובון,מעיל נפוח;jacket=ז\'קט,ז׳קט,ז\'קטים,ז׳קטים,ג\'קט,ג׳קט,ג\'קטים,ג׳קטים,מעיל רוח,מעיל קצר,מעיל עור;blazer=בלייזר,בלייזרים,מקטורן,חליפה,חליפות;jumper=בומבר,ג\'קט בומבר,ג׳קט בומבר,מעיל בומבר,מעיל טייסים,ג\'קט קז\'ואל,ג׳קט קז׳ואל;cardigan=קרדיגן,קרדיגנים,עליונית;vest=אפודה,וסט,וסטים,ווסט,ז\'ילט,ז׳ילט;dress=שמלה,שמלות,שמלת;jumpsuit=אוברול,אוברולים,סרבל,סרבלים;sneakers=סניקרס,סניקרסים,נעלי ספורט,נעלי ריצה,נעלי התעמלות;dress_shoes=נעלי עקב,עקבים,נעליים אלגנטיות,נעלי ערב,נעלי חליפה,אוקספורד;boots=מגף,מגפיים,מגפונים,מגפי;sandals=סנדל,סנדלים,סנדלי,כפכף,כפכפים,כפכפי;loafers=מוקסין,מוקסינים,לואפרס,לופרס;backpack=תיק גב,תיקי גב,תרמיל,ילקוט;shoulder_bag=תיק כתף,תיקי כתף,תיק יד,תיק,תיקים;tote_bag=תיק טוט,טוט,טוט בג,תיק בד,תיק קניות;cross_bag=תיק צד,תיקי צד,קרוסבודי,תיק קרוס;clutch=קלאץ\',קלאץ׳,תיק ערב,תיק קלאץ\',תיק קלאץ׳;hat=כובע,כובעים,כובע מצחייה,מצחייה,כובע גרב,ברט;scarf=צעיף,צעיפים,מטפחת,מטפחות,שאל;belt=חגורה,חגורות,חגורת;gloves=כפפה,כפפות;socks=גרב,גרביים,גרבי,גרביונים,גרביון;jewelry=תכשיט,תכשיטים,שרשרת,שרשראות,טבעת,טבעות,עגיל,עגילים,צמיד,צמידים,סיכה;watch=שעון,שעונים,שעון יד;eyewear=משקפיים,משקפי,משקפי שמש,משקפי ראייה;tie=עניבה,עניבות,עניבת,פפיון';

  @override
  String get nameKeywordsColors =>
      'black=שחור,שחורה,שחורים,שחורות;white=לבן,לבנה,לבנים,לבנות;gray=אפור,אפורה,אפורים,אפורות,אנתרציט,פחם;ivory=שנהב,שמנת,קרם,אוף וויט,אופוויט;beige=בז\',בז׳,ניוד,צבע חול;camel=קאמל,קמל,כאמל,קרמל,קוניאק;brown=חום,חומה,חומים,חומות,שוקולד;navy=כחול כהה,כחולה כהה,כחולים כהים,כחולות כהות,נייבי,כחול נייבי;blue=כחול,כחולה,כחולים,כחולות,קובלט,כחול רויאל;skyblue=תכלת,כחול בהיר,כחולה בהירה,תכולה,תכול;denim=כחול ג\'ינס,כחול ג׳ינס;green=ירוק,ירוקה,ירוקים,ירוקות,מנטה,אזמרגד;khaki=חאקי,זית,ירוק זית,ירוק צבאי;red=אדום,אדומה,אדומים,אדומות;burgundy=בורדו,יין,אדום יין;pink=ורוד,ורודה,ורודים,ורודות,פוקסיה;purple=סגול,סגולה,סגולים,סגולות,לילך,לבנדר,חציל;yellow=צהוב,צהובה,צהובים,צהובות,חרדל;orange=כתום,כתומה,כתומים,כתומות,אפרסק,טרקוטה';

  @override
  String get nameKeywordsMaterials =>
      'cotton=כותנה,ג\'רסי,ג׳רסי;wool=צמר,מרינו,סרוג,סרוגה,טוויד;cashmere=קשמיר;denim=דנים,ג\'ינס,ג׳ינס,גינס;leather=עור,זמש,דמוי עור;linen=פשתן;silk=משי,סאטן;synthetic=פוליאסטר,ניילון,פליז,גורטקס,גור-טקס,סינתטי,סינתטית,לייקרה,ויסקוזה,דרייפיט';

  @override
  String get nameKeywordsPatterns =>
      'solid=חלק,חלקה,חלקים,חלקות;stripe=פסים,פס,מפוספס,מפוספסת,מפוספסים;check=משבצות,משובץ,משובצת,משובצים,סקוטי,סקוטית;dot=נקודות,מנוקד,מנוקדת,פולקה דוטס;graphic=הדפס,לוגו,מודפס,מודפסת,גרפי,כיתוב;floral=פרחוני,פרחונית,פרחוניים,פרחים';

  @override
  String get laundryTip1 => 'כבסו פשתן במים קרים כדי לשמור על הסיבים הטבעיים.';

  @override
  String get laundryTip2 =>
      'כבסו סריגי קשמיר ביד וייבשו אותם בפריסה שטוחה בצל.';

  @override
  String get laundryTip3 =>
      'כבסו ג׳ינס כשהוא הפוך, עם הצד הפנימי כלפי חוץ, ובמים קרים, כדי שהצבע ידהה לאט יותר.';

  @override
  String get laundryTip4 => 'הכי בטוח לכבס חולצות משי ביד, עם חומר כביסה עדין.';

  @override
  String get laundryTip5 =>
      'הפרידו בגדים כהים לפי צבע וכבסו אותם לבד בפעם הראשונה.';

  @override
  String get laundryTip6 =>
      'מסרו מעילי צמר לניקוי יבש בסוף העונה ואחסנו אותם במקום מאוורר.';

  @override
  String get laundryTip7 => 'ייבוש קצר בשמש עוזר לחולצות לבנות להישאר בהירות.';

  @override
  String get laundryTip8 =>
      'כבסו בדים כבדים כמו מגבות ומצעים בנפרד כדי להפחית חיכוך.';

  @override
  String get laundryTip9 => 'סחיטה קצת יותר קצרה עדינה יותר לבגדים.';

  @override
  String get laundryTip10 =>
      'אווררו בגדים 30 דקות לפני שמחזירים אותם לארון, כדי שריחות לא ייספגו.';
}
