// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get itemDetailTitle => 'Деталі речі';

  @override
  String get editItemTitle => 'Редагувати річ';

  @override
  String get reminderChannelName => 'Нагадування про гардероб';

  @override
  String get reminderChannelDescription =>
      'Нагадування про прання, тижневий звіт і речі, які давно не носили';

  @override
  String get errorDataSafeRetry =>
      'Збережені дані в безпеці. Спробуйте ще раз.';

  @override
  String get retry => 'Спробувати ще раз';

  @override
  String get navHome => 'Головна';

  @override
  String get navWardrobe => 'Гардероб';

  @override
  String get navLaundry => 'Прання';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String colorSwatchLabel(String color) {
    return 'Колір: $color';
  }

  @override
  String get cancel => 'Скасувати';

  @override
  String get statusClean => 'Чиста';

  @override
  String get statusNeedsWash => 'До прання';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Назад';

  @override
  String get addItemAction => 'Додати річ';

  @override
  String get wearDate => 'Дата носіння';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Носіння: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Запишемо $n вибраної речі на ту саму дату.',
      many: 'Запишемо $n вибраних речей на ту саму дату.',
      few: 'Запишемо $n вибрані речі на ту саму дату.',
      one: 'Запишемо $n вибрану річ на цю дату.',
    );
    return '$_temp0 Нотатку можна залишити порожньою.';
  }

  @override
  String get wearSheetSingleHint =>
      'Додайте коротку нотатку або залиште поле порожнім.';

  @override
  String get wearNoteExample => 'напр. Зустріч в офісі, трохи спекотно';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Записати $_temp0';
  }

  @override
  String get logButton => 'Записати';

  @override
  String get today => 'Сьогодні';

  @override
  String get yesterday => 'Вчора';

  @override
  String get pickDate => 'Вибрати дату';

  @override
  String get itemNotFound => 'Річ не знайдено';

  @override
  String get photoLoadFailed =>
      'Не вдалося завантажити фото. Перевірте доступ до фото.';

  @override
  String get photoAddFailed => 'Не вдалося додати фото. Спробуйте ще раз.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Додано $_temp0. Розібрати по черзі?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Додано $_temp0. Не вдалося додати $failed фото';
  }

  @override
  String get discardFormTitle => 'Вийти без збереження?';

  @override
  String get discardFormBody => 'Усе, що ви ввели, буде втрачено.';

  @override
  String get keepEditing => 'Редагувати далі';

  @override
  String get discard => 'Вийти';

  @override
  String get editFailed => 'Не вдалося зберегти зміни. Спробуйте ще раз.';

  @override
  String get addFailed => 'Не вдалося додати річ. Спробуйте ще раз.';

  @override
  String get itemUpdated => 'Річ оновлено';

  @override
  String get savedAddNext => 'Збережено. Додайте наступну річ';

  @override
  String get itemAdded => 'Додано до гардероба';

  @override
  String get required => 'Обов’язково';

  @override
  String get nameOrPhotoHint => 'Достатньо назви або фото';

  @override
  String autoNameHint(String name) {
    return 'Якщо не заповнити, збережеться як «$name»';
  }

  @override
  String get editItemSubtitle => 'Редагування речі';

  @override
  String get newItemSubtitle => 'Нова річ';

  @override
  String get save => 'Зберегти';

  @override
  String get addMultiplePhotos => 'Додати кілька одразу';

  @override
  String get itemNameLabel => 'Назва';

  @override
  String get itemNameExample => 'напр. Бежеве вовняне пальто';

  @override
  String get categoryLabel => 'Категорія';

  @override
  String get optional => 'Необов’язково';

  @override
  String get subTypeLabel => 'Тип';

  @override
  String get categoryHint => 'Ще не визначилися? Можна залишити без категорії.';

  @override
  String get colorLabel => 'Колір';

  @override
  String get pickedFromPhoto => 'Вибрано з фото. Змініть, якщо не збігається';

  @override
  String get colorLimitHint => 'До 3. Перший — основний колір';

  @override
  String get seasonLabel => 'Сезон';

  @override
  String get purposeLabel => 'Нагода';

  @override
  String get brandLabel => 'Бренд';

  @override
  String get brandExample => 'напр. ZARA';

  @override
  String get materialLabel => 'Матеріал';

  @override
  String get patternLabel => 'Візерунок';

  @override
  String get tagLabel => 'Теги';

  @override
  String get tagNote => 'Місця, нагоди — що завгодно';

  @override
  String get washCycleLabel => 'Частота прання';

  @override
  String get washCycleOnHint =>
      'Після стількох носінь річ отримає позначку «До прання».';

  @override
  String get washCycleOffHint =>
      'Додавайте річ до кошика для прання самостійно, коли це потрібно.';

  @override
  String get careMethodLabel => 'Спосіб догляду';

  @override
  String get careMethodHint =>
      'Завжди дотримуйтеся вказівок на етикетці одягу. Не впевнені? Залиште «Не вказано».';

  @override
  String get purchaseDate => 'Дата купівлі';

  @override
  String get saving => 'Збереження…';

  @override
  String get saveChanges => 'Зберегти зміни';

  @override
  String get addItemSubmit => 'Додати річ';

  @override
  String get saveAndAddNext => 'Зберегти й додати ще';

  @override
  String get moreInfoOptional => 'Додатково (необов’язково)';

  @override
  String get moreInfoSummary =>
      'Бренд · Матеріал · Візерунок · Теги · Частота прання · Догляд · Дата купівлі';

  @override
  String get trackByWears => 'Відстежувати за кількістю носінь';

  @override
  String get pickPurchaseDate => 'Вибрати дату купівлі';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Підготовка фото… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Прибираємо фон і визначаємо кольори';

  @override
  String get saveFailed => 'Не вдалося зберегти. Спробуйте ще раз.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Розібрано $_temp0';
  }

  @override
  String get sortItemsTitle => 'Розібрати речі';

  @override
  String get later => 'Пізніше';

  @override
  String get saveAndFinish => 'Зберегти й завершити';

  @override
  String get saveAndNext => 'Зберегти й далі';

  @override
  String get nothingToSort => 'Немає чого розбирати';

  @override
  String get goBackButton => 'Назад';

  @override
  String get allSeasons => 'Усі сезони';

  @override
  String suggestedSeasons(String seasons) {
    return 'Рекомендовано: $seasons';
  }

  @override
  String get takePhoto => 'Зробити фото';

  @override
  String get chooseFromAlbum => 'Вибрати з альбому';

  @override
  String get useOriginalPhoto => 'Оригінальне фото';

  @override
  String get useOriginalPhotoHint =>
      'Показує фото таким, як його знято, разом із фоном';

  @override
  String get removePhoto => 'Прибрати фото';

  @override
  String get changeItemPhoto => 'Змінити фото речі';

  @override
  String get addItemPhoto => 'Додати фото речі';

  @override
  String get addPhotoHint => 'Додайте фото, а ми визначимо кольори';

  @override
  String get analyzingPhoto => 'Аналіз фото…';

  @override
  String removeTagLabel(String tag) {
    return 'Прибрати тег $tag';
  }

  @override
  String get tagExample => 'напр. чорний, літо';

  @override
  String get addTag => 'Додати тег';

  @override
  String attachTagLabel(String tag) {
    return 'Додати тег $tag';
  }

  @override
  String get wearCount => 'Кількість носінь';

  @override
  String get decreaseWearCount => 'Зменшити кількість носінь';

  @override
  String get increaseWearCount => 'Збільшити кількість носінь';

  @override
  String itemUnarchived(String name) {
    return '$name · знову в гардеробі';
  }

  @override
  String get unarchiveFailed =>
      'Не вдалося повернути річ до гардероба. Спробуйте ще раз.';

  @override
  String get archiveTitle => 'Архів';

  @override
  String get archiveLoadFailed => 'Не вдалося завантажити архів';

  @override
  String get archiveIntro =>
      'Речі з архіву не відображаються в гардеробі, статистиці та кошику для прання.\nІсторія носіння й прання зберігається.';

  @override
  String get archiveEmpty => 'В архіві немає речей';

  @override
  String archivedOn(String date) {
    return 'Архівовано: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n носіння',
      many: '$n носінь',
      few: '$n носіння',
      one: '$n носіння',
    );
    return 'Усього $_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Переглянути $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Повернути до гардероба: $name';
  }

  @override
  String get unarchiveShort => 'Повернути';

  @override
  String get homeLoadFailed => 'Не вдалося завантажити гардероб';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'Гардероб сьогодні';

  @override
  String get laundryLoadFailed => 'Не вдалося завантажити кошик для прання';

  @override
  String get laundryBasket => 'Кошик для прання';

  @override
  String itemsWaiting(int n) {
    return 'Очікує: $n';
  }

  @override
  String moreItems(int n) {
    return 'Ще $n';
  }

  @override
  String get openLaundry => 'Перейти до прання ›';

  @override
  String expertTip(String tip) {
    return 'Порада експерта: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Кошик порожній. Натисніть і утримуйте річ у гардеробі або торкніться «Кошик для прання» на її сторінці — усе збиратиметься тут.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Розібрати: $_temp0';
  }

  @override
  String get sortPendingHint =>
      'Торкніться, щоб указати категорію, колір і сезон';

  @override
  String get statTotal => 'Усі речі';

  @override
  String get statClean => 'Чисті речі';

  @override
  String get statNeedsCare => 'До прання';

  @override
  String get logWearFailed => 'Не вдалося записати носіння. Спробуйте ще раз.';

  @override
  String get noLoggableItems => 'Немає речей для запису';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Записано $_temp0 · $day';
  }

  @override
  String get undo => 'Відмінити';

  @override
  String get wearLogUndone => 'Запис про носіння скасовано';

  @override
  String get itemsLoadFailed => 'Не вдалося завантажити речі';

  @override
  String get todayWearTitle => 'Сьогодні на мені';

  @override
  String get todayWearEmptyHint =>
      'Додайте одяг і записуйте, що носите, просто тут.';

  @override
  String get todayWearHint =>
      'Торкніться речей, які на вас, і запишіть усе одразу.';

  @override
  String get addFirstItem => 'Додати першу річ';

  @override
  String get logging => 'Записуємо…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Записати на сьогодні $_temp0';
  }

  @override
  String get dateAndNote => 'Дата й нотатка';

  @override
  String selectItemLabel(String name) {
    return 'Вибрати $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Носіння записано · $day';
  }

  @override
  String get undoWearFailed =>
      'Не вдалося скасувати запис про носіння. Спробуйте ще раз.';

  @override
  String get changeWearDateFailed =>
      'Не вдалося змінити дату. Спробуйте ще раз.';

  @override
  String wearDateChanged(String date) {
    return 'Нова дата: $date';
  }

  @override
  String get changeBasketFailed =>
      'Не вдалося оновити кошик для прання. Спробуйте ще раз.';

  @override
  String get removedFromBasket => 'Прибрано з кошика для прання';

  @override
  String get addedToBasket => 'Додано до кошика для прання';

  @override
  String get editNoteFailed => 'Не вдалося змінити нотатку. Спробуйте ще раз.';

  @override
  String get noteEdited => 'Нотатку оновлено';

  @override
  String get deleteWearFailed =>
      'Не вдалося видалити запис про носіння. Спробуйте ще раз.';

  @override
  String get wearDeleted => 'Запис про носіння видалено';

  @override
  String get archiveFailed => 'Не вдалося архівувати річ. Спробуйте ще раз.';

  @override
  String get itemArchived => 'Переміщено до архіву. Історія зберігається';

  @override
  String get itemBackInWardrobe => 'Знову в гардеробі';

  @override
  String get deleteItemFailed => 'Не вдалося видалити річ. Спробуйте ще раз.';

  @override
  String get itemDeleted => 'Річ видалено з гардероба';

  @override
  String get itemLoadFailed => 'Не вдалося завантажити річ';

  @override
  String get menuEdit => 'Редагувати';

  @override
  String get menuUnarchive => 'Повернути до гардероба';

  @override
  String get menuArchive => 'Архівувати';

  @override
  String get menuDelete => 'Видалити';

  @override
  String get logWear => 'Записати носіння';

  @override
  String get logWearShort => 'Записати носіння';

  @override
  String get removeFromBasketShort => 'Прибрати з прання';

  @override
  String get wearHistory => 'Історія носіння';

  @override
  String get archivedStatus => 'В архіві';

  @override
  String get archivedNotice =>
      'Не відображається в гардеробі, статистиці та кошику для прання. Історія носіння й прання зберігається.';

  @override
  String get archiveDialogTitle => 'Архівувати цю річ?';

  @override
  String get archiveDialogBody =>
      'Вона не відображатиметься в гардеробі, статистиці та кошику для прання.\nФото та історія носіння й прання збережуться.\nПовернути її з архіву можна будь-коли.';

  @override
  String get archiveReasonOptional => 'Причина (необов’язково)';

  @override
  String get archiveConfirm => 'Архівувати';

  @override
  String get deleteWearTitle => 'Видалити цей запис про носіння?';

  @override
  String get deleteWearBody =>
      'Кількість носінь і стан речі також зміняться. Цю дію не можна скасувати.';

  @override
  String get delete => 'Видалити';

  @override
  String get deleteItemTitle => 'Видалити цю річ?';

  @override
  String get deleteItemBody =>
      'Буде видалено фото та всю історію носіння й прання.\nЦю дію не можна скасувати.\nЩоб зберегти історію, скористайтеся «Архівувати».';

  @override
  String get editNote => 'Редагувати нотатку';

  @override
  String get editNoteSubtitle =>
      'Зміниться лише нотатка цього запису. Лічильники й стан залишаться без змін.';

  @override
  String get editNoteExample => 'напр. Захід надворі, трохи спекотно';

  @override
  String get noPhotoHint => 'Без фото · Додати можна під час редагування';

  @override
  String get editDate => 'Змінити дату';

  @override
  String get deleteLog => 'Видалити запис';

  @override
  String get historyLoadFailed => 'Не вдалося завантажити історію носіння';

  @override
  String get historyEmpty => 'Записів поки немає.';

  @override
  String get eventWashed => 'Випрано';

  @override
  String get wearLog => 'Вдягнено';

  @override
  String get manageLog => 'Керувати записом';

  @override
  String get wearsSinceWash => 'Носінь після прання';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n носіння',
      many: '$n носінь',
      few: '$n носінь',
      one: '$n носіння',
    );
    return '• Мета: прати після $_temp0';
  }

  @override
  String get totalWears => 'Усього носінь';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Останнє прання';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Випрано $_temp0';
  }

  @override
  String get washFailed =>
      'Не вдалося позначити речі як випрані. Спробуйте ще раз.';

  @override
  String get laundryIntro =>
      'Речі, які ви додали або які пора прати.\nПеріть їх окремо за кольором і способом догляду, а потім позначте як випрані.';

  @override
  String get washing => 'Позначаємо як випрані…';

  @override
  String get markSelectedWashed => 'Позначити вибрані як випрані';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'До прання: $_temp0';
  }

  @override
  String get clearSelection => 'Скасувати вибір';

  @override
  String get selectAll => 'Вибрати все';

  @override
  String get laundryEmpty => 'Немає чого прати.';

  @override
  String get clearGroup => 'Скасувати вибір групи';

  @override
  String get selectGroup => 'Вибрати групу';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Переглянути $name, $category · $care, носінь $wears/$cycle';
  }

  @override
  String get backupSubject => 'Резервна копія Closetimo';

  @override
  String get backupCreating => 'Створюємо файл резервної копії';

  @override
  String get backupFailed => 'Не вдалося створити резервну копію';

  @override
  String get backupExportFailed =>
      'Не вдалося експортувати файл резервної копії';

  @override
  String get backupCanceled => 'Резервне копіювання скасовано';

  @override
  String get backupExported => 'Файл резервної копії експортовано';

  @override
  String backupExportedMissing(int n) {
    return 'Файл резервної копії експортовано · не знайдено $n фото';
  }

  @override
  String get restoreCanceled => 'Відновлення скасовано';

  @override
  String get backupChecking => 'Перевіряємо файл резервної копії';

  @override
  String get restoreUnavailable => 'Неможливо відновити';

  @override
  String get restoring => 'Відновлюємо';

  @override
  String get restoreFailed => 'Не вдалося відновити';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items речі',
      many: '$items речей',
      few: '$items речі',
      one: '$items річ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs запису',
      many: '$logs записів',
      few: '$logs записи',
      one: '$logs запис',
    );
    return 'Резервну копію відновлено · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Не вдалося прочитати файл резервної копії.\nМожливо, він пошкоджений або це не копія Closetimo.';

  @override
  String get backupErrorNewer =>
      'Цю копію створено в новішій версії застосунку.\nОновіть застосунок і спробуйте ще раз.';

  @override
  String get backupErrorVersion =>
      'Цей формат резервної копії не підтримується.';

  @override
  String get backupErrorStorage =>
      'Недостатньо місця.\nЗвільніть місце та спробуйте ще раз.';

  @override
  String get backupErrorIo => 'Не вдалося обробити файл.\nСпробуйте пізніше.';

  @override
  String get backupErrorUnknown => 'Щось пішло не так.\nСпробуйте пізніше.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nВаші наявні дані не змінилися.';
  }

  @override
  String get restoreDialogTitle => 'Відновити з резервної копії?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Копія: $created\nРечі: $items · Записи: $logs · Фото: $photos\n\nВаш поточний гардероб (речі: $currentItems · записи: $currentLogs)\nбуде стерто й замінено резервною копією.\nЦю дію не можна скасувати.';
  }

  @override
  String get restore => 'Відновити';

  @override
  String get browserOpenFailed =>
      'Не вдалося відкрити браузер. Спробуйте пізніше.';

  @override
  String get settingsLoadFailed => 'Не вдалося завантажити налаштування';

  @override
  String get settingsIntro => 'Налаштуйте застосунок під себе.';

  @override
  String get manageItemsSection => 'Керування речами';

  @override
  String get manageTags => 'Керувати тегами';

  @override
  String get dataSection => 'Дані';

  @override
  String get dataSectionCaption =>
      'Резервні копії зберігаються лише там, де ви вкажете (Файли, iCloud Drive, Google Drive тощо). Вони містять фото речей та історію.';

  @override
  String get backupData => 'Створити резервну копію';

  @override
  String get restoreFromBackup => 'Відновити з копії';

  @override
  String get otherSection => 'Інше';

  @override
  String get privacyPolicy => 'Політика конфіденційності';

  @override
  String get appInfo => 'Версія застосунку';

  @override
  String get photoAnalysisSection => 'Аналіз фото';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Фото аналізуються лише на цьому пристрої й ніколи його не залишають. Google ML Kit може надсилати до Google діагностичну інформацію (як-от модель пристрою та показники продуктивності). Результати — лише підказки, які можна будь-коли змінити.';

  @override
  String get photoAnalysisCaption =>
      'Фото аналізуються лише на цьому пристрої й нікуди не надсилаються. Результати — лише підказки, які можна будь-коли змінити.';

  @override
  String get suggestPhotoColors => 'Пропонувати кольори з фото';

  @override
  String get alwaysOn => 'Завжди ввімкнено';

  @override
  String get autoRemoveBackground => 'Прибирати фон на фото';

  @override
  String get onDeviceAi => 'Детальний ШІ-аналіз на пристрої';

  @override
  String get onDeviceAiPreparing =>
      'Детальний ШІ-аналіз на пристрої (модель готується)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Щоб користуватися, увімкніть Apple Intelligence';

  @override
  String get curatorInitial => 'М';

  @override
  String get curatorName => 'Мій профіль';

  @override
  String get curatorSinceToday => 'Ми лише починаємо разом';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n місяця',
      many: '$n місяців',
      few: '$n місяці',
      one: '$n місяць',
    );
    return 'Разом уже $_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Не вдалося змінити нагадування. Спробуйте ще раз.';

  @override
  String get notificationsDeniedTitle => 'Сповіщення вимкнено';

  @override
  String get notificationsDeniedBody =>
      'Дозвольте сповіщення для Closetimo в налаштуваннях телефона, а потім знову ввімкніть нагадування.';

  @override
  String get close => 'Закрити';

  @override
  String get openSettings => 'Відкрити налаштування';

  @override
  String get openSettingsFailed => 'Не вдалося відкрити налаштування телефона.';

  @override
  String get remindersSection => 'Нагадування';

  @override
  String get remindersCaption =>
      'Плануються лише на цьому пристрої, без інтернету.';

  @override
  String get laundryReminder => 'Нагадування про прання';

  @override
  String get laundryReminderDescription => 'Коли є речі до прання';

  @override
  String get weeklyReport => 'Тижневий звіт про гардероб';

  @override
  String get weeklyReportDescription => 'Щонеділі: що ви носили за тиждень';

  @override
  String get unwornReminder => 'Речі, які не носите';

  @override
  String unwornReminderDescription(int days) {
    return 'Першої суботи місяця — речі, які не носили понад $days дн.';
  }

  @override
  String get reminderTime => 'Час нагадувань';

  @override
  String get reminderTimeHint =>
      'Усі ввімкнені нагадування надходитимуть у цей час.';

  @override
  String get mergeTagsTitle => 'Об’єднати теги?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '«$from» ($fromCount) буде об’єднано з «$to» ($toCount). На речах з обома тегами залишиться лише один.';
  }

  @override
  String get merge => 'Об’єднати';

  @override
  String get changeTagFailed => 'Не вдалося змінити тег. Спробуйте ще раз.';

  @override
  String tagMerged(String tag) {
    return 'Об’єднано з «$tag»';
  }

  @override
  String tagRenamed(String tag) {
    return 'Перейменовано на «$tag»';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Видалити тег «$tag»?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речей',
      one: '$n речі',
    );
    return 'Тег буде прибрано з $_temp0. Одяг та історія носіння збережуться.';
  }

  @override
  String get deleteTagConfirm => 'Видалити';

  @override
  String get deleteTagFailed => 'Не вдалося видалити тег. Спробуйте ще раз.';

  @override
  String tagDeleted(String tag) {
    return 'Тег «$tag» видалено';
  }

  @override
  String get tagsLoadFailed => 'Не вдалося завантажити теги';

  @override
  String get tagManageIntro =>
      'Нова назва тегу з’явиться на всіх речах, де він є. Якщо ввести наявну назву, два теги об’єднаються. Видалення тегу не вплине на одяг та історію носіння.';

  @override
  String get tagsEmpty =>
      'Тегів поки немає.\nДодайте їх під час редагування речі або вибравши кілька речей у гардеробі.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Перейменувати «$tag»';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Видалити «$tag»';
  }

  @override
  String get renameTagTitle => 'Перейменувати тег';

  @override
  String get newName => 'Нова назва';

  @override
  String get change => 'Змінити';

  @override
  String bucketAll(String bucket) {
    return 'Усе: $bucket';
  }

  @override
  String get readyToWear => 'Можна вдягати';

  @override
  String seasonItems(String season) {
    return 'Сезон: $season';
  }

  @override
  String get all => 'Усі';

  @override
  String get noTagToRemove => 'На жодній із речей не було цього тегу';

  @override
  String get tagAlreadyAttached => 'Цей тег уже є на всіх речах';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Тег $tag прибрано · $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Тег $tag додано · $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Редагувати теги · $_temp0';
  }

  @override
  String get tagsToAdd => 'Додати теги';

  @override
  String get newTagHint => 'Новий тег (напр. чорний, літо)';

  @override
  String get attach => 'Додати';

  @override
  String get attachExistingTags => 'Додати вже наявний тег';

  @override
  String get detachFromSelected => 'Прибрати з вибраних речей';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Прибрати тег $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Якщо прибрати тег, одяг та історія носіння збережуться.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Обробляємо $_temp0…';
  }

  @override
  String selectedCount(int n) {
    return 'Вибрано: $n';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Фільтр: $summary';
  }

  @override
  String get resetSelection => 'Скинути';

  @override
  String get exitSelection => 'Завершити вибір';

  @override
  String get actionFailed => 'Не вдалося завершити дію. Спробуйте ще раз.';

  @override
  String get logWearFailedKeepSelection =>
      'Не вдалося записати носіння. Ваш вибір не змінився.';

  @override
  String skippedItems(int n) {
    return ' (пропущено: $n)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Записано $_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Не вдалося додати до кошика для прання. Спробуйте ще раз.';

  @override
  String get allInBasketAlready => 'Усі вже в кошику для прання';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Додано до кошика для прання: $_temp0';
  }

  @override
  String get noSearchResults => 'Нічого не знайдено.';

  @override
  String get wardrobeEmpty =>
      'Речей поки немає.\nТоркніться + угорі, щоб додати першу.';

  @override
  String get myWardrobe => 'Мій гардероб';

  @override
  String get wardrobeIntro =>
      'Ваша колекція, впорядкована за чистотою та частотою носіння.';

  @override
  String get wardrobeLoadFailed => 'Не вдалося завантажити гардероб';

  @override
  String get addToBasketShort => 'Додати до прання';

  @override
  String get detailFilter => 'Фільтри';

  @override
  String get detailFilterHint =>
      'У межах рядка достатньо збігу з одним значенням, а умови з різних рядків мають виконуватися всі одночасно.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі',
      many: '$n речей',
      few: '$n речі',
      one: '$n річ',
    );
    return 'Показати $_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n результату',
      many: '$n результатів',
      few: '$n результати',
      one: '$n результат',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Скинути фільтри';

  @override
  String get todayWearLogged => 'Сьогоднішнє носіння записано';

  @override
  String quickActionsLabel(String name) {
    return 'Швидкі дії: $name';
  }

  @override
  String get removeFromBasket => 'Прибрати з кошика для прання';

  @override
  String get addToBasket => 'Додати до кошика для прання';

  @override
  String get findByTag => 'Пошук за тегом';

  @override
  String get findByTagHint =>
      'Показує речі з будь-яким із вибраних тегів. Працює разом із фільтрами категорії та нагоди.';

  @override
  String get showAll => 'Показати все';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тегу',
      many: '$n тегів',
      few: '$n теги',
      one: '$n тег',
    );
    return 'Застосувати $_temp0';
  }

  @override
  String detailFilterActive(int n) {
    return 'Фільтри, застосовано: $n';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Речі із сезоном «$season» або без указаного сезону.';
  }

  @override
  String get readyFilterHint =>
      'Речі, які ще не пора прати й яких немає в кошику для прання. Це визначається за вашими записами, тож перевіряйте справжній стан самостійно.';

  @override
  String get searchHint => 'Назва, колір, бренд, тег';

  @override
  String get clearSearch => 'Очистити пошук';

  @override
  String tagFilterSingle(String tag) {
    return 'Тег: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тегу',
      many: '$n тегів',
      few: '$n теги',
      one: '$n тег',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Стан';

  @override
  String get sortRecentShort => 'Нещодавно носили';

  @override
  String get sortMostWornShort => 'Найчастіше носили';

  @override
  String get sortStatus => 'Сортування: Стан (спершу чисті)';

  @override
  String get sortRecent => 'Сортування: Нещодавно носили';

  @override
  String get sortMostWorn => 'Сортування: Найчастіше носили';

  @override
  String get sortPicker => 'Вибрати сортування';

  @override
  String sortLabel(String sort) {
    return 'Сортування: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Не вдалося запустити застосунок.\n$error';
  }

  @override
  String get subTypeTshirt => 'Футболка';

  @override
  String get subTypeShirt => 'Сорочка або блузка';

  @override
  String get subTypeKnit => 'Светр';

  @override
  String get subTypeSweatshirt => 'Світшот';

  @override
  String get subTypeHoodie => 'Худі';

  @override
  String get subTypeSleeveless => 'Майка';

  @override
  String get subTypePolo => 'Поло';

  @override
  String get subTypeJeans => 'Джинси';

  @override
  String get subTypeSlacks => 'Класичні штани';

  @override
  String get subTypeCottonPants => 'Чиноси';

  @override
  String get subTypeShorts => 'Шорти';

  @override
  String get subTypeSkirt => 'Спідниця';

  @override
  String get subTypeJogger => 'Джогери';

  @override
  String get subTypeLeggings => 'Легінси';

  @override
  String get subTypeCoat => 'Пальто';

  @override
  String get subTypePadding => 'Пуховик';

  @override
  String get subTypeJacket => 'Куртка';

  @override
  String get subTypeBlazer => 'Піджак';

  @override
  String get subTypeJumper => 'Легка куртка';

  @override
  String get subTypeCardigan => 'Кардиган';

  @override
  String get subTypeVest => 'Жилет';

  @override
  String get subTypeDress => 'Сукня';

  @override
  String get subTypeJumpsuit => 'Комбінезон';

  @override
  String get subTypeSneakers => 'Кросівки';

  @override
  String get subTypeDressShoes => 'Класичне взуття';

  @override
  String get subTypeBoots => 'Черевики або чоботи';

  @override
  String get subTypeSandals => 'Сандалі або шльопанці';

  @override
  String get subTypeLoafers => 'Лофери';

  @override
  String get subTypeBackpack => 'Рюкзак';

  @override
  String get subTypeShoulderBag => 'Сумка на плече';

  @override
  String get subTypeToteBag => 'Сумка-тоут';

  @override
  String get subTypeCrossBag => 'Сумка-кросбоді';

  @override
  String get subTypeClutch => 'Клатч';

  @override
  String get subTypeHat => 'Головний убір';

  @override
  String get subTypeScarf => 'Шарф або хустка';

  @override
  String get subTypeBelt => 'Пояс';

  @override
  String get subTypeGloves => 'Рукавички';

  @override
  String get subTypeSocks => 'Шкарпетки';

  @override
  String get subTypeJewelry => 'Прикраси';

  @override
  String get subTypeWatch => 'Годинник';

  @override
  String get subTypeEyewear => 'Окуляри';

  @override
  String get subTypeTie => 'Краватка';

  @override
  String get colorBlack => 'Чорний';

  @override
  String get colorWhite => 'Білий';

  @override
  String get colorGray => 'Сірий';

  @override
  String get colorIvory => 'Айворі';

  @override
  String get colorBeige => 'Бежевий';

  @override
  String get colorCamel => 'Кемел';

  @override
  String get colorBrown => 'Коричневий';

  @override
  String get colorNavy => 'Темно-синій';

  @override
  String get colorBlue => 'Синій';

  @override
  String get colorSkyblue => 'Блакитний';

  @override
  String get colorDenim => 'Джинсовий';

  @override
  String get colorGreen => 'Зелений';

  @override
  String get colorKhaki => 'Хакі';

  @override
  String get colorRed => 'Червоний';

  @override
  String get colorBurgundy => 'Бордовий';

  @override
  String get colorPink => 'Рожевий';

  @override
  String get colorPurple => 'Фіолетовий';

  @override
  String get colorYellow => 'Жовтий';

  @override
  String get colorOrange => 'Помаранчевий';

  @override
  String get materialCotton => 'Бавовна';

  @override
  String get materialWool => 'Вовна або трикотаж';

  @override
  String get materialCashmere => 'Кашемір';

  @override
  String get materialDenim => 'Денім';

  @override
  String get materialLeather => 'Шкіра';

  @override
  String get materialLinen => 'Льон';

  @override
  String get materialSilk => 'Шовк';

  @override
  String get materialSynthetic => 'Функціональний або синтетичний';

  @override
  String get patternSolid => 'Однотонний';

  @override
  String get patternStripe => 'У смужку';

  @override
  String get patternCheck => 'У клітинку';

  @override
  String get patternDot => 'У горошок';

  @override
  String get patternGraphic => 'Принт або лого';

  @override
  String get patternFloral => 'Квітковий';

  @override
  String get categoryOuter => 'Верхній одяг';

  @override
  String get categoryTop => 'Верх';

  @override
  String get categoryBottom => 'Низ';

  @override
  String get categoryOnepiece => 'Сукні';

  @override
  String get categoryShoes => 'Взуття';

  @override
  String get categoryBag => 'Сумки';

  @override
  String get categoryAccessory => 'Аксесуари';

  @override
  String get categoryActivewear => 'Спортивне';

  @override
  String get categoryEtc => 'Інше';

  @override
  String get categoryUncategorized => 'Без категорії';

  @override
  String get bucketOthers => 'Інші категорії';

  @override
  String get seasonSpring => 'Весна';

  @override
  String get seasonSummer => 'Літо';

  @override
  String get seasonAutumn => 'Осінь';

  @override
  String get seasonWinter => 'Зима';

  @override
  String get archiveReasonNone => 'Без причини';

  @override
  String get archiveReasonSeasonal => 'Не сезон';

  @override
  String get archiveReasonNoLongerOwned => 'Уже не маю';

  @override
  String get purposeSport => 'Спорт';

  @override
  String get purposeDaily => 'На щодень';

  @override
  String get purposeWork => 'Робота';

  @override
  String get purposeOuting => 'На вихід';

  @override
  String get purposeFormal => 'Офіційна подія';

  @override
  String get purposeTravel => 'Подорожі';

  @override
  String get purposeHome => 'Для дому';

  @override
  String get careDryClean => 'Хімчистка';

  @override
  String get careMachine => 'Машинне прання';

  @override
  String get careHandWash => 'Ручне прання';

  @override
  String get careUnspecified => 'Не вказано';

  @override
  String get washGroupHandCare => 'Ручне прання або хімчистка';

  @override
  String get washGroupDenim => 'Денім';

  @override
  String get washGroupLight => 'Біле та світле';

  @override
  String get washGroupDark => 'Темне та кольорове';

  @override
  String get washGroupUnsorted => 'Колір не вказано';

  @override
  String get untitledItem => 'Річ без назви';

  @override
  String get autoNameGenericItem => 'Одяг';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Доброго ранку';

  @override
  String get greetingAfternoon => 'Доброго дня';

  @override
  String get greetingEvening => 'Доброго вечора';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня тому',
      many: '$n днів тому',
      few: '$n дні тому',
      one: '$n день тому',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Час прати';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі чекають на прання.',
      many: '$n речей чекають на прання.',
      few: '$n речі чекають на прання.',
      one: '$n річ чекає на прання.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Ваш тижневий звіт про гардероб';

  @override
  String get reminderWeeklyEmptyBody =>
      'Цього тижня записів ще немає. Почніть із того, що на вас сьогодні.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items речі',
      many: '$items речей',
      few: '$items речі',
      one: '$items річ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears раза',
      many: '$wears разів',
      few: '$wears рази',
      one: '$wears раз',
    );
    return 'Цього тижня ви носили $_temp0, усього $_temp1.';
  }

  @override
  String get reminderUnwornTitle => 'Деякі речі скучили за вами';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n речі чекають на вас',
      many: '$n речей чекають на вас',
      few: '$n речі чекають на вас',
      one: '$n річ чекає на вас',
    );
    return '$_temp0 уже понад $days дн. Може, зазирнете?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a або $b';
  }

  @override
  String filterColors(String values) {
    return 'Колір: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Сезон: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Нагода: $value';
  }

  @override
  String filterTags(String values) {
    return 'Теги: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Пошук «$query»';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo використовує камеру, щоб фотографувати ваш одяг і додавати його до гардероба. Фото зберігаються лише на цьому пристрої.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo потрібен доступ до фото, щоб ви могли додавати знімки одягу до гардероба. Вибрані фото зберігаються лише на цьому пристрої.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=футболка,футболки,футболку,теніска,лонгслів,лонгсліви;shirt=сорочка,сорочки,сорочку,блузка,блузки,блуза,блузи,вишиванка,вишиванки;knit=светр,светри,светрик,джемпер,пуловер,гольф,водолазка;sweatshirt=світшот,світшоти,свитшот,толстовка,реглан;hoodie=худі,худи,кофта з капюшоном;sleeveless=майка,майки,топ,топи;polo=поло,футболка поло;jeans=джинси,джинс,джинсові штани;slacks=штани,брюки,класичні штани,костюмні штани;cotton_pants=чиноси,чінос,чіноси,бавовняні штани,карго,штани карго;shorts=шорти,бермуди;skirt=спідниця,спідниці,спідничка,юбка;jogger=джогери,джоггери,спортивні штани,треніки;leggings=легінси,лосини;coat=пальто,пальта,плащ,тренч,тренчкот;padding=пуховик,пуховики,зимова куртка,парка,дута куртка;jacket=куртка,куртки,вітровка,вітрівка,косуха,дощовик;blazer=піджак,піджаки,блейзер,жакет;jumper=бомбер,бомбери,олімпійка,легка куртка;cardigan=кардиган,кардигани,кофта;vest=жилет,жилети,жилетка,жилетки,безрукавка;dress=сукня,сукні,плаття,сарафан;jumpsuit=комбінезон,комбінезони,ромпер;sneakers=кросівки,кросівка,кеди,снікерси;dress_shoes=туфлі,класичне взуття,оксфорди,дербі,човники,підбори,балетки;boots=черевики,черевик,чоботи,ботинки,ботильйони,челсі,уги,угги;sandals=сандалі,босоніжки,шльопанці,шльопки,тапочки,капці,в’єтнамки,в\'єтнамки,крокси;loafers=лофери,мокасини;backpack=рюкзак,рюкзаки,наплічник;shoulder_bag=сумка,сумки,сумка на плече,сумочка;tote_bag=тоут,шопер,шопери,еко-сумка,сумка-тоут;cross_bag=кросбоді,кросбоди,сумка через плече,месенджер,бананка;clutch=клатч,клатчі;hat=шапка,шапки,кепка,кепки,капелюх,бейсболка,панама,берет;scarf=шарф,шарфи,хустка,хустки,хустина,палантин,снуд;belt=пояс,пояси,ремінь,ремені,пасок;gloves=рукавички,рукавиці,рукавичка;socks=шкарпетки,шкарпетка,носки,гольфи;jewelry=прикраса,прикраси,намисто,кольє,каблучка,перстень,сережки,браслет,ланцюжок,сережка,підвіска,кулон;watch=годинник,годинники;eyewear=окуляри,сонцезахисні окуляри,сонячні окуляри;tie=краватка,краватки,метелик';

  @override
  String get nameKeywordsColors =>
      'black=чорний,чорна,чорне,чорні,чорну;white=білий,біла,біле,білі,білу;gray=сірий,сіра,сіре,сірі,сіру,графітовий,графітова,графітове,графітові;ivory=айворі,слонова кістка,молочний,молочна,молочне,молочні,кремовий,кремова,кремове,кремові;beige=бежевий,бежева,бежеве,бежеві,беж,пісочний,пісочна,пісочне,пісочні;camel=кемел,кемель,верблюжий,верблюжа,верблюже,верблюжі,карамельний,карамельна,карамельне,карамельні;brown=коричневий,коричнева,коричневе,коричневі,шоколадний,шоколадна;navy=темно-синій,темно-синя,темно-синє,темно-сині,темносиній,темносиня,темносинє,темносині;blue=синій,синя,синє,сині,синю;skyblue=блакитний,блакитна,блакитне,блакитні,голубий,голуба,голубе,голубі,світло-синій,світло-синя,світло-синє,світло-сині;denim=джинсовий колір,денім;green=зелений,зелена,зелене,зелені;khaki=хакі,оливковий,оливкова,оливкове,оливкові;red=червоний,червона,червоне,червоні;burgundy=бордовий,бордова,бордове,бордові,бордо,винний,винна,марсала;pink=рожевий,рожева,рожеве,рожеві,пудровий,пудрова;purple=фіолетовий,фіолетова,фіолетове,фіолетові,бузковий,бузкова,бузкове,бузкові,лавандовий,лавандова;yellow=жовтий,жовта,жовте,жовті,гірчичний,гірчична,гірчичне,гірчичні;orange=помаранчевий,помаранчева,помаранчеве,помаранчеві,оранжевий,оранжева,оранжеве,оранжеві';

  @override
  String get nameKeywordsMaterials =>
      'cotton=бавовна,бавовни,бавовняний,бавовняна,бавовняне,бавовняні,котон,вельвет,вельветовий,вельветова,вельветове,вельветові;wool=вовна,вовни,вовняний,вовняна,вовняне,вовняні,шерсть,шерстяний,шерстяна,меринос,трикотаж,в’язаний,в’язана,в’язане,в’язані,в\'язаний,в\'язана,в\'язане,в\'язані,шерстяне,шерстяні;cashmere=кашемір,кашеміру,кашеміровий,кашемірова,кашемірове,кашемірові;denim=денім,джинсовий,джинсова,джинсове,джинсові;leather=шкіра,шкіри,шкіряний,шкіряна,шкіряне,шкіряні,замша,замшевий,замшева,замшеві,екошкіра,замшеве;linen=льон,льону,лляний,лляна,лляне,лляні,льняний,льняна,льняні,льняне;silk=шовк,шовку,шовковий,шовкова,шовкове,шовкові,атлас,атласний,атласна,сатин,атласне,атласні;synthetic=поліестер,нейлон,нейлоновий,нейлонова,фліс,флісовий,флісова,флісові,синтетика,синтетичний,синтетична,софтшел,gore-tex,синтетичне,синтетичні';

  @override
  String get nameKeywordsPatterns =>
      'solid=однотонний,однотонна,однотонне,однотонні;stripe=смужка,в смужку,у смужку,смугастий,смугаста,смугасте,смугасті,в полоску,у полоску;check=клітинка,в клітинку,у клітинку,клітчастий,клітчаста,картатий,картата,картате,картаті,тартан,клітчасте,клітчасті;dot=горошок,в горошок,у горошок,горох;graphic=принт,з принтом,логотип,лого,з малюнком;floral=квітковий,квіткова,квіткове,квіткові,квіти,у квіти,в квіточку,у квіточку,квітчастий,квітчаста,квітчасте,квітчасті';

  @override
  String get laundryTip1 =>
      'Періть льон у холодній воді, щоб зберегти його природні волокна.';

  @override
  String get laundryTip2 =>
      'Кашемірові светри періть вручну й сушіть у тіні, розклавши на рівній поверхні.';

  @override
  String get laundryTip3 =>
      'Вивертайте денім навиворіт і періть у холодній воді, щоб він довше не вицвітав.';

  @override
  String get laundryTip4 =>
      'Для шовкових блузок найбезпечніше ручне прання з м’яким засобом.';

  @override
  String get laundryTip5 =>
      'Розділяйте темний одяг за кольорами й уперше періть його окремо.';

  @override
  String get laundryTip6 =>
      'Наприкінці сезону здайте вовняні пальта в хімчистку й зберігайте їх у провітрюваному місці.';

  @override
  String get laundryTip7 =>
      'Недовге сушіння на сонці допомагає білим футболкам залишатися яскравими.';

  @override
  String get laundryTip8 =>
      'Періть важкі тканини, як-от рушники й постільну білизну, окремо, щоб зменшити тертя.';

  @override
  String get laundryTip9 => 'Трохи коротший віджим дбайливіший до одягу.';

  @override
  String get laundryTip10 =>
      'Після носіння провітріть одяг 30 хвилин, перш ніж прибирати його в шафу, щоб запахи не в’їдалися.';
}
