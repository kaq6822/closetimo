// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get itemDetailTitle => 'تفاصيل القطعة';

  @override
  String get editItemTitle => 'تعديل القطعة';

  @override
  String get reminderChannelName => 'تذكيرات الخزانة';

  @override
  String get reminderChannelDescription =>
      'تذكيرات الغسيل والتقرير الأسبوعي والقطع التي لم تُرتدَ منذ فترة';

  @override
  String get errorDataSafeRetry => 'بياناتك المحفوظة بأمان. حاول مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navWardrobe => 'الخزانة';

  @override
  String get navLaundry => 'الغسيل';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String colorSwatchLabel(String color) {
    return 'اللون: $color';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get statusClean => 'نظيفة';

  @override
  String get statusNeedsWash => 'تحتاج إلى غسل';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'رجوع';

  @override
  String get addItemAction => 'إضافة قطعة';

  @override
  String get wearDate => 'تاريخ الارتداء';

  @override
  String get ok => 'حسنًا';

  @override
  String wearSheetTitle(String day) {
    return 'الارتداء: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'سنسجّل $n قطعة محددة في التاريخ نفسه.',
      many: 'سنسجّل $n قطعة محددة في التاريخ نفسه.',
      few: 'سنسجّل $n قطع محددة في التاريخ نفسه.',
      two: 'سنسجّل القطعتين المحددتين في التاريخ نفسه.',
      one: 'سنسجّل القطعة المحددة في هذا التاريخ.',
      zero: 'لا توجد قطع محددة.',
    );
    return '$_temp0 يمكنك ترك الملاحظة فارغة.';
  }

  @override
  String get wearSheetSingleHint =>
      'أضف ملاحظة قصيرة إن أردت، أو اتركها فارغة.';

  @override
  String get wearNoteExample => 'مثال: اجتماع في المكتب، الجو دافئ قليلًا';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تسجيل $n قطعة',
      many: 'تسجيل $n قطعة',
      few: 'تسجيل $n قطع',
      two: 'تسجيل قطعتين',
      one: 'تسجيل قطعة واحدة',
      zero: 'تسجيل 0 قطعة',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'تسجيل';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get pickDate => 'اختيار التاريخ';

  @override
  String get itemNotFound => 'لم يتم العثور على القطعة';

  @override
  String get photoLoadFailed =>
      'تعذّر تحميل الصورة. تحقق من إذن الوصول إلى الصور.';

  @override
  String get photoAddFailed => 'تعذّرت إضافة الصور. حاول مرة أخرى.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُضيفت $n قطعة.',
      many: 'أُضيفت $n قطعة.',
      few: 'أُضيفت $n قطع.',
      two: 'أُضيفت قطعتان.',
      one: 'أُضيفت قطعة واحدة.',
      zero: 'لم تُضف أي قطعة.',
    );
    return '$_temp0 هل تريد ترتيبها الآن؟';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُضيفت $n قطعة.',
      many: 'أُضيفت $n قطعة.',
      few: 'أُضيفت $n قطع.',
      two: 'أُضيفت قطعتان.',
      one: 'أُضيفت قطعة واحدة.',
      zero: 'لم تُضف أي قطعة.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: 'تعذّرت إضافة $failed صورة',
      many: 'تعذّرت إضافة $failed صورة',
      few: 'تعذّرت إضافة $failed صور',
      two: 'تعذّرت إضافة صورتين',
      one: 'تعذّرت إضافة صورة واحدة',
      zero: 'أُضيفت كل الصور',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'هل تريد الخروج دون حفظ؟';

  @override
  String get discardFormBody => 'ستفقد كل ما أدخلته حتى الآن.';

  @override
  String get keepEditing => 'متابعة التعديل';

  @override
  String get discard => 'خروج';

  @override
  String get editFailed => 'تعذّر حفظ التغييرات. حاول مرة أخرى.';

  @override
  String get addFailed => 'تعذّرت إضافة القطعة. حاول مرة أخرى.';

  @override
  String get itemUpdated => 'تم تحديث القطعة';

  @override
  String get savedAddNext => 'تم الحفظ. أضف القطعة التالية';

  @override
  String get itemAdded => 'أُضيفت إلى خزانتك';

  @override
  String get required => 'مطلوب';

  @override
  String get nameOrPhotoHint => 'يكفي اسم أو صورة';

  @override
  String autoNameHint(String name) {
    return 'اتركه فارغًا ليُحفظ باسم «$name»';
  }

  @override
  String get editItemSubtitle => 'تعديل القطعة';

  @override
  String get newItemSubtitle => 'قطعة جديدة';

  @override
  String get save => 'حفظ';

  @override
  String get addMultiplePhotos => 'إضافة عدة صور معًا';

  @override
  String get itemNameLabel => 'الاسم';

  @override
  String get itemNameExample => 'مثال: معطف صوف بيج';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get optional => 'اختياري';

  @override
  String get subTypeLabel => 'النوع';

  @override
  String get categoryHint => 'لست متأكدًا بعد؟ يمكنك تركها بلا تصنيف.';

  @override
  String get colorLabel => 'اللون';

  @override
  String get pickedFromPhoto => 'اخترناه من صورتك. غيّره إن لم يكن دقيقًا';

  @override
  String get colorLimitHint => 'حتى 3 ألوان، والأول هو اللون الرئيسي';

  @override
  String get seasonLabel => 'الموسم';

  @override
  String get purposeLabel => 'المناسبة';

  @override
  String get brandLabel => 'العلامة التجارية';

  @override
  String get brandExample => 'مثال: ZARA';

  @override
  String get materialLabel => 'الخامة';

  @override
  String get patternLabel => 'النقشة';

  @override
  String get tagLabel => 'الوسوم';

  @override
  String get tagNote => 'أماكن أو مناسبات أو أي شيء';

  @override
  String get washCycleLabel => 'وتيرة الغسل';

  @override
  String get washCycleOnHint =>
      'تظهر عليها علامة «تحتاج إلى غسل» بعد هذا العدد من مرات الارتداء.';

  @override
  String get washCycleOffHint =>
      'أضفها بنفسك إلى سلة الغسيل كلما احتاجت إلى غسل.';

  @override
  String get careMethodLabel => 'طريقة العناية';

  @override
  String get careMethodHint =>
      'اتبع دائمًا ملصق العناية على القطعة. لست متأكدًا؟ اتركها غير محددة.';

  @override
  String get purchaseDate => 'تاريخ الشراء';

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get addItemSubmit => 'إضافة القطعة';

  @override
  String get saveAndAddNext => 'حفظ وإضافة أخرى';

  @override
  String get moreInfoOptional => 'تفاصيل إضافية (اختياري)';

  @override
  String get moreInfoSummary =>
      'العلامة التجارية · الخامة · النقشة · الوسوم · وتيرة الغسل · طريقة العناية · تاريخ الشراء';

  @override
  String get trackByWears => 'التتبع حسب مرات الارتداء';

  @override
  String get pickPurchaseDate => 'اختيار تاريخ الشراء';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'جارٍ تجهيز الصور… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'نزيل الخلفيات ونختار الألوان';

  @override
  String get saveFailed => 'تعذّر الحفظ. حاول مرة أخرى.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'رُتّبت $n قطعة',
      many: 'رُتّبت $n قطعة',
      few: 'رُتّبت $n قطع',
      two: 'رُتّبت قطعتان',
      one: 'رُتّبت قطعة واحدة',
      zero: 'لم تُرتّب أي قطعة',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'ترتيب القطع';

  @override
  String get later => 'لاحقًا';

  @override
  String get saveAndFinish => 'حفظ وإنهاء';

  @override
  String get saveAndNext => 'حفظ والتالي';

  @override
  String get nothingToSort => 'لا يوجد ما يحتاج إلى ترتيب';

  @override
  String get goBackButton => 'رجوع';

  @override
  String get allSeasons => 'كل المواسم';

  @override
  String suggestedSeasons(String seasons) {
    return 'مقترح: $seasons';
  }

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromAlbum => 'اختيار من الألبوم';

  @override
  String get useOriginalPhoto => 'استخدام الصورة الأصلية';

  @override
  String get useOriginalPhotoHint => 'تُعرض الصورة كما التُقطت مع خلفيتها';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get changeItemPhoto => 'تغيير صورة القطعة';

  @override
  String get addItemPhoto => 'إضافة صورة للقطعة';

  @override
  String get addPhotoHint => 'أضف صورة وسنختار الألوان لك';

  @override
  String get analyzingPhoto => 'جارٍ تحليل الصورة…';

  @override
  String removeTagLabel(String tag) {
    return 'إزالة الوسم $tag';
  }

  @override
  String get tagExample => 'مثال: أسود، صيف';

  @override
  String get addTag => 'إضافة وسم';

  @override
  String attachTagLabel(String tag) {
    return 'إضافة الوسم $tag';
  }

  @override
  String get wearCount => 'مرات الارتداء';

  @override
  String get decreaseWearCount => 'تقليل مرات الارتداء';

  @override
  String get increaseWearCount => 'زيادة مرات الارتداء';

  @override
  String itemUnarchived(String name) {
    return '$name · عادت إلى خزانتك';
  }

  @override
  String get unarchiveFailed =>
      'تعذّرت إعادة القطعة إلى خزانتك. حاول مرة أخرى.';

  @override
  String get archiveTitle => 'الأرشيف';

  @override
  String get archiveLoadFailed => 'تعذّر تحميل الأرشيف';

  @override
  String get archiveIntro =>
      'لا تظهر القطع المؤرشفة في خزانتك ولا في إحصاءات الشاشة الرئيسية ولا في سلة الغسيل.\nويبقى سجل ارتدائها وغسلها محفوظًا.';

  @override
  String get archiveEmpty => 'لا توجد قطع مؤرشفة';

  @override
  String archivedOn(String date) {
    return 'تاريخ الأرشفة: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ارتُديت $n مرة',
      many: 'ارتُديت $n مرة',
      few: 'ارتُديت $n مرات',
      two: 'ارتُديت مرتين',
      one: 'ارتُديت مرة واحدة',
      zero: 'لم تُرتدَ بعد',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'عرض $name، $category، $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'إعادة إلى الخزانة: $name';
  }

  @override
  String get unarchiveShort => 'إعادة';

  @override
  String get homeLoadFailed => 'تعذّر تحميل خزانتك';

  @override
  String homeGreeting(String greeting) {
    return '$greeting!';
  }

  @override
  String get todaysWardrobe => 'خزانة اليوم';

  @override
  String get laundryLoadFailed => 'تعذّر تحميل سلة الغسيل';

  @override
  String get laundryBasket => 'سلة الغسيل';

  @override
  String itemsWaiting(int n) {
    return 'في الانتظار: $n';
  }

  @override
  String moreItems(int n) {
    return '+$n أخرى';
  }

  @override
  String get openLaundry => 'فتح الغسيل ›';

  @override
  String expertTip(String tip) {
    return 'نصيحة خبير: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'سلتك فارغة. اضغط مطولًا على القطع في خزانتك، أو اضغط على «سلة الغسيل» في صفحة القطعة، لتجمعها هنا.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قطعة للترتيب',
      many: '$n قطعة للترتيب',
      few: '$n قطع للترتيب',
      two: 'قطعتان للترتيب',
      one: 'قطعة واحدة للترتيب',
      zero: 'لا قطع للترتيب',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'اضغط لتحديد الفئة واللون والموسم';

  @override
  String get statTotal => 'كل القطع';

  @override
  String get statClean => 'قطع نظيفة';

  @override
  String get statNeedsCare => 'تحتاج إلى غسل';

  @override
  String get logWearFailed => 'تعذّر تسجيل الارتداء. حاول مرة أخرى.';

  @override
  String get noLoggableItems => 'لا توجد قطع لتسجيلها';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تسجيل $n قطعة · $day',
      many: 'تم تسجيل $n قطعة · $day',
      few: 'تم تسجيل $n قطع · $day',
      two: 'تم تسجيل قطعتين · $day',
      one: 'تم تسجيل قطعة واحدة · $day',
      zero: 'تم تسجيل 0 قطعة · $day',
    );
    return '$_temp0';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get wearLogUndone => 'تم التراجع عن تسجيل الارتداء';

  @override
  String get itemsLoadFailed => 'تعذّر تحميل قطعك';

  @override
  String get todayWearTitle => 'ملابس اليوم';

  @override
  String get todayWearEmptyHint => 'أضف ملابسك وسجّل ما ترتديه من هنا مباشرة.';

  @override
  String get todayWearHint => 'اضغط على ما ترتديه، ثم سجّله دفعة واحدة.';

  @override
  String get addFirstItem => 'أضف أول قطعة';

  @override
  String get logging => 'جارٍ التسجيل…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تسجيل $n قطعة لليوم',
      many: 'تسجيل $n قطعة لليوم',
      few: 'تسجيل $n قطع لليوم',
      two: 'تسجيل قطعتين لليوم',
      one: 'تسجيل قطعة واحدة لليوم',
      zero: 'تسجيل 0 قطعة لليوم',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'التاريخ والملاحظة';

  @override
  String selectItemLabel(String name) {
    return 'تحديد $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'تم تسجيل الارتداء · $day';
  }

  @override
  String get undoWearFailed =>
      'تعذّر التراجع عن تسجيل الارتداء. حاول مرة أخرى.';

  @override
  String get changeWearDateFailed => 'تعذّر تغيير التاريخ. حاول مرة أخرى.';

  @override
  String wearDateChanged(String date) {
    return 'التاريخ الجديد: $date';
  }

  @override
  String get changeBasketFailed => 'تعذّر تحديث سلة الغسيل. حاول مرة أخرى.';

  @override
  String get removedFromBasket => 'أُزيلت من سلة الغسيل';

  @override
  String get addedToBasket => 'أُضيفت إلى سلة الغسيل';

  @override
  String get editNoteFailed => 'تعذّر تعديل الملاحظة. حاول مرة أخرى.';

  @override
  String get noteEdited => 'تم تحديث الملاحظة';

  @override
  String get deleteWearFailed => 'تعذّر حذف سجل الارتداء. حاول مرة أخرى.';

  @override
  String get wearDeleted => 'تم حذف سجل الارتداء';

  @override
  String get archiveFailed => 'تعذّرت أرشفة القطعة. حاول مرة أخرى.';

  @override
  String get itemArchived => 'نُقلت إلى الأرشيف مع الاحتفاظ بسجلها';

  @override
  String get itemBackInWardrobe => 'عادت إلى خزانتك';

  @override
  String get deleteItemFailed => 'تعذّر حذف القطعة. حاول مرة أخرى.';

  @override
  String get itemDeleted => 'حُذفت القطعة من خزانتك';

  @override
  String get itemLoadFailed => 'تعذّر تحميل القطعة';

  @override
  String get menuEdit => 'تعديل';

  @override
  String get menuUnarchive => 'إعادة إلى الخزانة';

  @override
  String get menuArchive => 'أرشفة';

  @override
  String get menuDelete => 'حذف';

  @override
  String get logWear => 'تسجيل الارتداء';

  @override
  String get logWearShort => 'تسجيل الارتداء';

  @override
  String get removeFromBasketShort => 'إزالة من الغسيل';

  @override
  String get wearHistory => 'سجل الارتداء';

  @override
  String get archivedStatus => 'مؤرشفة';

  @override
  String get archivedNotice =>
      'لا تظهر في خزانتك ولا في إحصاءات الشاشة الرئيسية ولا في سلة الغسيل. ويبقى سجل ارتدائها وغسلها محفوظًا.';

  @override
  String get archiveDialogTitle => 'هل تريد أرشفة هذه القطعة؟';

  @override
  String get archiveDialogBody =>
      'لن تظهر في خزانتك ولا في إحصاءات الشاشة الرئيسية ولا في سلة الغسيل.\nوستبقى صورتها وسجل ارتدائها وغسلها محفوظة.\nويمكنك إعادتها من الأرشيف في أي وقت.';

  @override
  String get archiveReasonOptional => 'السبب (اختياري)';

  @override
  String get archiveConfirm => 'أرشفة';

  @override
  String get deleteWearTitle => 'هل تريد حذف سجل الارتداء هذا؟';

  @override
  String get deleteWearBody =>
      'سيُعدَّل أيضًا عدد مرات ارتداء القطعة وحالتها. لا يمكن التراجع عن ذلك.';

  @override
  String get delete => 'حذف';

  @override
  String get deleteItemTitle => 'هل تريد حذف هذه القطعة؟';

  @override
  String get deleteItemBody =>
      'ستُحذف صورتها وكل سجلات ارتدائها وغسلها.\nلا يمكن التراجع عن ذلك.\nللاحتفاظ بالسجل، استخدم «أرشفة» بدلًا من ذلك.';

  @override
  String get editNote => 'تعديل الملاحظة';

  @override
  String get editNoteSubtitle =>
      'تتغير ملاحظة هذا السجل فقط، ويبقى العدد والحالة كما هما.';

  @override
  String get editNoteExample => 'مثال: مناسبة في الخارج، الجو دافئ قليلًا';

  @override
  String get noPhotoHint => 'لا توجد صورة · أضفها من «تعديل»';

  @override
  String get editDate => 'تعديل التاريخ';

  @override
  String get deleteLog => 'حذف السجل';

  @override
  String get historyLoadFailed => 'تعذّر تحميل سجل الارتداء';

  @override
  String get historyEmpty => 'لا توجد سجلات بعد.';

  @override
  String get eventWashed => 'تم الغسل';

  @override
  String get wearLog => 'تم الارتداء';

  @override
  String get manageLog => 'إدارة السجل';

  @override
  String get wearsSinceWash => 'الارتداء منذ الغسل';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• الهدف: الغسل بعد ارتدائها $n مرة',
      many: '• الهدف: الغسل بعد ارتدائها $n مرة',
      few: '• الهدف: الغسل بعد ارتدائها $n مرات',
      two: '• الهدف: الغسل بعد ارتدائها مرتين',
      one: '• الهدف: الغسل بعد ارتدائها مرة واحدة',
      zero: '• الهدف: بلا غسل دوري',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'إجمالي الارتداء';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'آخر غسل';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم غسل $n قطعة',
      many: 'تم غسل $n قطعة',
      few: 'تم غسل $n قطع',
      two: 'تم غسل قطعتين',
      one: 'تم غسل قطعة واحدة',
      zero: 'لم تُغسل أي قطعة',
    );
    return '$_temp0';
  }

  @override
  String get washFailed => 'تعذّر تمييز القطع كمغسولة. حاول مرة أخرى.';

  @override
  String get laundryIntro =>
      'قطع أضفتها أو تحتاج إلى غسل.\nاغسلها حسب اللون وطريقة العناية، ثم ميّزها كمغسولة.';

  @override
  String get washing => 'جارٍ تمييزها كمغسولة…';

  @override
  String get markSelectedWashed => 'تمييز القطع المحددة كمغسولة';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قطعة للغسل',
      many: '$n قطعة للغسل',
      few: '$n قطع للغسل',
      two: 'قطعتان للغسل',
      one: 'قطعة واحدة للغسل',
      zero: 'لا قطع للغسل',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'إلغاء التحديد';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get laundryEmpty => 'لا يوجد ما يحتاج إلى غسل.';

  @override
  String get clearGroup => 'إلغاء تحديد المجموعة';

  @override
  String get selectGroup => 'تحديد المجموعة';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'عرض $name، $category · $care، مرات الارتداء $wears/$cycle';
  }

  @override
  String get backupSubject => 'نسخة Closetimo الاحتياطية';

  @override
  String get backupCreating => 'جارٍ إنشاء ملف النسخة الاحتياطية';

  @override
  String get backupFailed => 'تعذّر النسخ الاحتياطي';

  @override
  String get backupExportFailed => 'تعذّر تصدير ملف النسخة الاحتياطية';

  @override
  String get backupCanceled => 'أُلغي النسخ الاحتياطي';

  @override
  String get backupExported => 'تم تصدير ملف النسخة الاحتياطية';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n صورة مفقودة',
      many: '$n صورة مفقودة',
      few: '$n صور مفقودة',
      two: 'صورتان مفقودتان',
      one: 'صورة واحدة مفقودة',
      zero: 'كل الصور موجودة',
    );
    return 'تم تصدير ملف النسخة الاحتياطية · $_temp0';
  }

  @override
  String get restoreCanceled => 'أُلغيت الاستعادة';

  @override
  String get backupChecking => 'جارٍ فحص ملف النسخة الاحتياطية';

  @override
  String get restoreUnavailable => 'لا يمكن الاستعادة';

  @override
  String get restoring => 'جارٍ الاستعادة';

  @override
  String get restoreFailed => 'تعذّرت الاستعادة';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: 'تمت استعادة النسخة الاحتياطية · $items قطعة',
      many: 'تمت استعادة النسخة الاحتياطية · $items قطعة',
      few: 'تمت استعادة النسخة الاحتياطية · $items قطع',
      two: 'تمت استعادة النسخة الاحتياطية · قطعتان',
      one: 'تمت استعادة النسخة الاحتياطية · قطعة واحدة',
      zero: 'تمت استعادة النسخة الاحتياطية · لا قطع',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '، $logs سجل',
      many: '، $logs سجلًا',
      few: '، $logs سجلات',
      two: '، سجلان',
      one: '، سجل واحد',
      zero: '، لا سجلات',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get backupErrorFormat =>
      'تعذّرت قراءة ملف النسخة الاحتياطية.\nقد يكون تالفًا أو ليس نسخة احتياطية من Closetimo.';

  @override
  String get backupErrorNewer =>
      'أُنشئت هذه النسخة الاحتياطية بإصدار أحدث من التطبيق.\nحدّث التطبيق ثم حاول مرة أخرى.';

  @override
  String get backupErrorVersion => 'صيغة النسخة الاحتياطية هذه غير مدعومة.';

  @override
  String get backupErrorStorage =>
      'مساحة التخزين غير كافية.\nوفّر بعض المساحة ثم حاول مرة أخرى.';

  @override
  String get backupErrorIo => 'تعذّرت معالجة الملف.\nحاول مرة أخرى لاحقًا.';

  @override
  String get backupErrorUnknown => 'حدث خطأ ما.\nحاول مرة أخرى لاحقًا.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nلم تتغير بياناتك الحالية.';
  }

  @override
  String get restoreDialogTitle => 'هل تريد الاستعادة من النسخة الاحتياطية؟';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'النسخة الاحتياطية: $created\nالقطع: $items · السجلات: $logs · الصور: $photos\n\nستُمحى بالكامل خزانتك الحالية (القطع: $currentItems · السجلات: $currentLogs)\nوتحل محلها النسخة الاحتياطية.\nلا يمكن التراجع عن ذلك.';
  }

  @override
  String get restore => 'استعادة';

  @override
  String get browserOpenFailed => 'تعذّر فتح المتصفح. حاول مرة أخرى لاحقًا.';

  @override
  String get settingsLoadFailed => 'تعذّر تحميل الإعدادات';

  @override
  String get settingsIntro => 'خصّص التطبيق على ذوقك.';

  @override
  String get manageItemsSection => 'إدارة القطع';

  @override
  String get manageTags => 'إدارة الوسوم';

  @override
  String get dataSection => 'البيانات';

  @override
  String get dataSectionCaption =>
      'تُحفظ ملفات النسخ الاحتياطي فقط في المكان الذي تختاره (الملفات أو iCloud Drive أو Google Drive وغيرها). وهي تحتوي على صور قطعك وسجلاتها.';

  @override
  String get backupData => 'نسخ البيانات احتياطيًا';

  @override
  String get restoreFromBackup => 'استعادة من نسخة احتياطية';

  @override
  String get otherSection => 'أخرى';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get appInfo => 'إصدار التطبيق';

  @override
  String get photoAnalysisSection => 'تحليل الصور';

  @override
  String get photoAnalysisCaptionAndroid =>
      'تُحلَّل الصور على هذا الجهاز فقط ولا تغادره أبدًا. قد يرسل Google ML Kit معلومات تشخيصية (مثل طراز الجهاز ومقاييس الأداء) إلى Google. النتائج مجرد اقتراحات يمكنك تغييرها في أي وقت.';

  @override
  String get photoAnalysisCaption =>
      'تُحلَّل الصور على هذا الجهاز فقط ولا تُرسل إلى أي مكان. النتائج مجرد اقتراحات يمكنك تغييرها في أي وقت.';

  @override
  String get suggestPhotoColors => 'اقتراح الألوان من الصور';

  @override
  String get alwaysOn => 'مفعّل دائمًا';

  @override
  String get autoRemoveBackground => 'إزالة خلفيات الصور';

  @override
  String get onDeviceAi => 'تحليل مفصّل بالذكاء الاصطناعي على الجهاز';

  @override
  String get onDeviceAiPreparing =>
      'تحليل مفصّل بالذكاء الاصطناعي على الجهاز (جارٍ تجهيز النموذج)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'فعّل Apple Intelligence لاستخدام هذه الميزة';

  @override
  String get curatorInitial => 'م';

  @override
  String get curatorName => 'مجموعتي';

  @override
  String get curatorSinceToday => 'بدأت رحلتنا للتو';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'معًا منذ $n شهر',
      many: 'معًا منذ $n شهرًا',
      few: 'معًا منذ $n أشهر',
      two: 'معًا منذ شهرين',
      one: 'معًا منذ شهر',
      zero: 'معًا منذ أقل من شهر',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed => 'تعذّر تغيير التذكير. حاول مرة أخرى.';

  @override
  String get notificationsDeniedTitle => 'الإشعارات متوقفة';

  @override
  String get notificationsDeniedBody =>
      'اسمح بإشعارات Closetimo من إعدادات هاتفك، ثم فعّل هذا الخيار مجددًا.';

  @override
  String get close => 'إغلاق';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get openSettingsFailed => 'تعذّر فتح إعدادات هاتفك.';

  @override
  String get remindersSection => 'التذكيرات';

  @override
  String get remindersCaption => 'تُجدول على هذا الجهاز فقط ودون إنترنت.';

  @override
  String get laundryReminder => 'تذكير الغسيل';

  @override
  String get laundryReminderDescription => 'عندما تكون لديك قطع للغسل';

  @override
  String get weeklyReport => 'تقرير الخزانة الأسبوعي';

  @override
  String get weeklyReportDescription => 'إطلالات أسبوعك كل يوم أحد';

  @override
  String get unwornReminder => 'قطع لم تُرتدَ';

  @override
  String unwornReminderDescription(int days) {
    return 'في أول سبت من كل شهر، القطع التي لم تُرتدَ منذ أكثر من $days يومًا';
  }

  @override
  String get reminderTime => 'وقت التذكير';

  @override
  String get reminderTimeHint => 'تُرسل كل التذكيرات المفعّلة في هذا الوقت.';

  @override
  String get mergeTagsTitle => 'هل تريد دمج الوسمين؟';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return 'سيُدمج «$from» ($fromCount) في «$to» ($toCount). القطع التي تحمل الوسمين ستحتفظ بواحد فقط.';
  }

  @override
  String get merge => 'دمج';

  @override
  String get changeTagFailed => 'تعذّر تغيير الوسم. حاول مرة أخرى.';

  @override
  String tagMerged(String tag) {
    return 'تم الدمج في «$tag»';
  }

  @override
  String tagRenamed(String tag) {
    return 'تم تغيير الاسم إلى «$tag»';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'هل تريد حذف الوسم «$tag»؟';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'سيُزال الوسم من $n قطعة.',
      many: 'سيُزال الوسم من $n قطعة.',
      few: 'سيُزال الوسم من $n قطع.',
      two: 'سيُزال الوسم من قطعتين.',
      one: 'سيُزال الوسم من قطعة واحدة.',
      zero: 'لا توجد قطع تحمل هذا الوسم.',
    );
    return '$_temp0 ستبقى الملابس وسجل ارتدائها محفوظة.';
  }

  @override
  String get deleteTagConfirm => 'حذف';

  @override
  String get deleteTagFailed => 'تعذّر حذف الوسم. حاول مرة أخرى.';

  @override
  String tagDeleted(String tag) {
    return 'تم حذف الوسم «$tag»';
  }

  @override
  String get tagsLoadFailed => 'تعذّر تحميل الوسوم';

  @override
  String get tagManageIntro =>
      'تغيير اسم الوسم يحدّث كل القطع التي تحمله. واستخدام اسم موجود يدمج الوسمين. أما حذف الوسم فلا يؤثر في ملابسك وسجل ارتدائها.';

  @override
  String get tagsEmpty =>
      'لا توجد وسوم بعد.\nأضفها عند تعديل قطعة، أو بتحديد عدة قطع في خزانتك.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قطعة',
      many: '$n قطعة',
      few: '$n قطع',
      two: 'قطعتان',
      one: 'قطعة واحدة',
      zero: 'لا قطع',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'تغيير اسم «$tag»';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'حذف «$tag»';
  }

  @override
  String get renameTagTitle => 'تغيير اسم الوسم';

  @override
  String get newName => 'الاسم الجديد';

  @override
  String get change => 'تغيير';

  @override
  String bucketAll(String bucket) {
    return 'الكل: $bucket';
  }

  @override
  String get readyToWear => 'جاهزة للارتداء';

  @override
  String seasonItems(String season) {
    return 'الموسم: $season';
  }

  @override
  String get all => 'الكل';

  @override
  String get noTagToRemove => 'لا تحمل أي من هذه القطع الوسم';

  @override
  String get tagAlreadyAttached => 'كل القطع تحمله بالفعل';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُزيل الوسم $tag · $n قطعة',
      many: 'أُزيل الوسم $tag · $n قطعة',
      few: 'أُزيل الوسم $tag · $n قطع',
      two: 'أُزيل الوسم $tag · قطعتان',
      one: 'أُزيل الوسم $tag · قطعة واحدة',
      zero: 'أُزيل الوسم $tag · لا قطع',
    );
    return '$_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُضيف الوسم $tag · $n قطعة',
      many: 'أُضيف الوسم $tag · $n قطعة',
      few: 'أُضيف الوسم $tag · $n قطع',
      two: 'أُضيف الوسم $tag · قطعتان',
      one: 'أُضيف الوسم $tag · قطعة واحدة',
      zero: 'أُضيف الوسم $tag · لا قطع',
    );
    return '$_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تعديل الوسوم · $n قطعة',
      many: 'تعديل الوسوم · $n قطعة',
      few: 'تعديل الوسوم · $n قطع',
      two: 'تعديل الوسوم · قطعتان',
      one: 'تعديل الوسوم · قطعة واحدة',
      zero: 'تعديل الوسوم · لا قطع',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'وسوم للإضافة';

  @override
  String get newTagHint => 'وسم جديد (مثال: أسود، صيف)';

  @override
  String get attach => 'إضافة';

  @override
  String get attachExistingTags => 'إضافة وسم سبق استخدامه';

  @override
  String get detachFromSelected => 'إزالة من القطع المحددة';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'إزالة الوسم $tag، $n قطعة',
      many: 'إزالة الوسم $tag، $n قطعة',
      few: 'إزالة الوسم $tag، $n قطع',
      two: 'إزالة الوسم $tag، قطعتان',
      one: 'إزالة الوسم $tag، قطعة واحدة',
      zero: 'إزالة الوسم $tag، لا قطع',
    );
    return '$_temp0';
  }

  @override
  String get detachTagHint => 'إزالة الوسم لا تؤثر في ملابسك وسجل ارتدائها.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'جارٍ معالجة $n قطعة…',
      many: 'جارٍ معالجة $n قطعة…',
      few: 'جارٍ معالجة $n قطع…',
      two: 'جارٍ معالجة قطعتين…',
      one: 'جارٍ معالجة قطعة واحدة…',
      zero: 'جارٍ معالجة 0 قطعة…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return 'المحدد: $n';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'التصفية: $summary';
  }

  @override
  String get resetSelection => 'مسح التحديد';

  @override
  String get exitSelection => 'إنهاء التحديد';

  @override
  String get actionFailed => 'تعذّر إتمام ذلك. حاول مرة أخرى.';

  @override
  String get logWearFailedKeepSelection =>
      'تعذّر تسجيل الارتداء. لم يتغير تحديدك.';

  @override
  String skippedItems(int n) {
    return ' (تم تخطي $n)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تسجيل $n قطعة · $day$skipped',
      many: 'تم تسجيل $n قطعة · $day$skipped',
      few: 'تم تسجيل $n قطع · $day$skipped',
      two: 'تم تسجيل قطعتين · $day$skipped',
      one: 'تم تسجيل قطعة واحدة · $day$skipped',
      zero: 'تم تسجيل 0 قطعة · $day$skipped',
    );
    return '$_temp0';
  }

  @override
  String get addToBasketFailed =>
      'تعذّرت الإضافة إلى سلة الغسيل. حاول مرة أخرى.';

  @override
  String get allInBasketAlready => 'كلها في سلة الغسيل بالفعل';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُضيفت $n قطعة إلى سلة الغسيل',
      many: 'أُضيفت $n قطعة إلى سلة الغسيل',
      few: 'أُضيفت $n قطع إلى سلة الغسيل',
      two: 'أُضيفت قطعتان إلى سلة الغسيل',
      one: 'أُضيفت قطعة واحدة إلى سلة الغسيل',
      zero: 'لم تُضف أي قطعة إلى سلة الغسيل',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'لا توجد قطع مطابقة.';

  @override
  String get wardrobeEmpty =>
      'لا توجد قطع بعد.\nاضغط على + في الأعلى لإضافة أول قطعة.';

  @override
  String get myWardrobe => 'خزانتي';

  @override
  String get wardrobeIntro => 'مجموعتك مرتبة حسب النظافة وعدد مرات الارتداء.';

  @override
  String get wardrobeLoadFailed => 'تعذّر تحميل خزانتك';

  @override
  String get addToBasketShort => 'إضافة إلى الغسيل';

  @override
  String get detailFilter => 'التصفية';

  @override
  String get detailFilterHint =>
      'تظهر القطع التي تطابق قيمة واحدة على الأقل في كل صف تستخدمه.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'عرض $n قطعة',
      many: 'عرض $n قطعة',
      few: 'عرض $n قطع',
      two: 'عرض قطعتين',
      one: 'عرض قطعة واحدة',
      zero: 'عرض 0 قطعة',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n نتيجة',
      many: '$n نتيجة',
      few: '$n نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'إعادة ضبط التصفية';

  @override
  String get todayWearLogged => 'تم تسجيل ارتداء اليوم';

  @override
  String quickActionsLabel(String name) {
    return 'إجراءات سريعة: $name';
  }

  @override
  String get removeFromBasket => 'إزالة من سلة الغسيل';

  @override
  String get addToBasket => 'إضافة إلى سلة الغسيل';

  @override
  String get findByTag => 'البحث بالوسم';

  @override
  String get findByTagHint =>
      'يعرض القطع التي تحمل أيًا من الوسوم المختارة، ويعمل مع تصفية الفئة والمناسبة.';

  @override
  String get showAll => 'عرض الكل';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تطبيق $n وسم',
      many: 'تطبيق $n وسمًا',
      few: 'تطبيق $n وسوم',
      two: 'تطبيق وسمين',
      one: 'تطبيق وسم واحد',
      zero: 'تطبيق بلا وسوم',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    return 'التصفية، المطبّق: $n';
  }

  @override
  String seasonFilterHint(String season) {
    return 'القطع المحددة لموسم «$season» أو التي لم يُحدد لها موسم.';
  }

  @override
  String get readyFilterHint =>
      'قطع لم يحن وقت غسلها وليست في سلة الغسيل. يعتمد ذلك على سجلاتك، لذا تحقق من حالتها الفعلية بنفسك.';

  @override
  String get searchHint => 'ابحث بالاسم أو اللون أو العلامة أو الوسم';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String tagFilterSingle(String tag) {
    return 'الوسم: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n وسم',
      many: '$n وسمًا',
      few: '$n وسوم',
      two: 'وسمان',
      one: 'وسم واحد',
      zero: 'لا وسوم',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'الحالة';

  @override
  String get sortRecentShort => 'الأحدث ارتداءً';

  @override
  String get sortMostWornShort => 'الأكثر ارتداءً';

  @override
  String get sortStatus => 'الترتيب: الحالة (النظيفة أولًا)';

  @override
  String get sortRecent => 'الترتيب: الأحدث ارتداءً';

  @override
  String get sortMostWorn => 'الترتيب: الأكثر ارتداءً';

  @override
  String get sortPicker => 'اختيار الترتيب';

  @override
  String sortLabel(String sort) {
    return 'الترتيب: $sort';
  }

  @override
  String initFailed(String error) {
    return 'تعذّر بدء التطبيق.\n$error';
  }

  @override
  String get subTypeTshirt => 'تيشيرت';

  @override
  String get subTypeShirt => 'قميص أو بلوزة';

  @override
  String get subTypeKnit => 'تريكو';

  @override
  String get subTypeSweatshirt => 'سويت شيرت';

  @override
  String get subTypeHoodie => 'هودي';

  @override
  String get subTypeSleeveless => 'توب بلا أكمام';

  @override
  String get subTypePolo => 'قميص بولو';

  @override
  String get subTypeJeans => 'جينز';

  @override
  String get subTypeSlacks => 'بنطال رسمي';

  @override
  String get subTypeCottonPants => 'بنطال قطني';

  @override
  String get subTypeShorts => 'شورت';

  @override
  String get subTypeSkirt => 'تنورة';

  @override
  String get subTypeJogger => 'بنطال رياضي';

  @override
  String get subTypeLeggings => 'ليجنز';

  @override
  String get subTypeCoat => 'معطف';

  @override
  String get subTypePadding => 'جاكيت مبطّن';

  @override
  String get subTypeJacket => 'جاكيت';

  @override
  String get subTypeBlazer => 'بليزر';

  @override
  String get subTypeJumper => 'جاكيت كاجوال';

  @override
  String get subTypeCardigan => 'كارديغان';

  @override
  String get subTypeVest => 'صديري';

  @override
  String get subTypeDress => 'فستان';

  @override
  String get subTypeJumpsuit => 'جمبسوت';

  @override
  String get subTypeSneakers => 'حذاء رياضي';

  @override
  String get subTypeDressShoes => 'حذاء رسمي';

  @override
  String get subTypeBoots => 'بوت';

  @override
  String get subTypeSandals => 'صندل أو شبشب';

  @override
  String get subTypeLoafers => 'لوفر';

  @override
  String get subTypeBackpack => 'حقيبة ظهر';

  @override
  String get subTypeShoulderBag => 'حقيبة كتف';

  @override
  String get subTypeToteBag => 'حقيبة توت';

  @override
  String get subTypeCrossBag => 'حقيبة كروس';

  @override
  String get subTypeClutch => 'كلاتش';

  @override
  String get subTypeHat => 'قبعة';

  @override
  String get subTypeScarf => 'وشاح';

  @override
  String get subTypeBelt => 'حزام';

  @override
  String get subTypeGloves => 'قفازات';

  @override
  String get subTypeSocks => 'جوارب';

  @override
  String get subTypeJewelry => 'مجوهرات';

  @override
  String get subTypeWatch => 'ساعة';

  @override
  String get subTypeEyewear => 'نظارات';

  @override
  String get subTypeTie => 'ربطة عنق';

  @override
  String get colorBlack => 'أسود';

  @override
  String get colorWhite => 'أبيض';

  @override
  String get colorGray => 'رمادي';

  @override
  String get colorIvory => 'عاجي';

  @override
  String get colorBeige => 'بيج';

  @override
  String get colorCamel => 'جملي';

  @override
  String get colorBrown => 'بني';

  @override
  String get colorNavy => 'كحلي';

  @override
  String get colorBlue => 'أزرق';

  @override
  String get colorSkyblue => 'أزرق فاتح';

  @override
  String get colorDenim => 'أزرق جينز';

  @override
  String get colorGreen => 'أخضر';

  @override
  String get colorKhaki => 'كاكي';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorBurgundy => 'عنابي';

  @override
  String get colorPink => 'وردي';

  @override
  String get colorPurple => 'بنفسجي';

  @override
  String get colorYellow => 'أصفر';

  @override
  String get colorOrange => 'برتقالي';

  @override
  String get materialCotton => 'قطن';

  @override
  String get materialWool => 'صوف أو تريكو';

  @override
  String get materialCashmere => 'كشمير';

  @override
  String get materialDenim => 'دنيم';

  @override
  String get materialLeather => 'جلد';

  @override
  String get materialLinen => 'كتان';

  @override
  String get materialSilk => 'حرير';

  @override
  String get materialSynthetic => 'تقني أو صناعي';

  @override
  String get patternSolid => 'سادة';

  @override
  String get patternStripe => 'مخطط';

  @override
  String get patternCheck => 'كاروهات';

  @override
  String get patternDot => 'منقّط';

  @override
  String get patternGraphic => 'رسومات أو شعار';

  @override
  String get patternFloral => 'مورّد';

  @override
  String get categoryOuter => 'ملابس خارجية';

  @override
  String get categoryTop => 'قطع علوية';

  @override
  String get categoryBottom => 'قطع سفلية';

  @override
  String get categoryOnepiece => 'فساتين';

  @override
  String get categoryShoes => 'أحذية';

  @override
  String get categoryBag => 'حقائب';

  @override
  String get categoryAccessory => 'إكسسوارات';

  @override
  String get categoryActivewear => 'ملابس رياضية';

  @override
  String get categoryEtc => 'أخرى';

  @override
  String get categoryUncategorized => 'بلا تصنيف';

  @override
  String get bucketOthers => 'كل ما عدا ذلك';

  @override
  String get seasonSpring => 'الربيع';

  @override
  String get seasonSummer => 'الصيف';

  @override
  String get seasonAutumn => 'الخريف';

  @override
  String get seasonWinter => 'الشتاء';

  @override
  String get archiveReasonNone => 'بلا سبب';

  @override
  String get archiveReasonSeasonal => 'خارج الموسم';

  @override
  String get archiveReasonNoLongerOwned => 'لم أعد أملكها';

  @override
  String get purposeSport => 'رياضة';

  @override
  String get purposeDaily => 'يومي';

  @override
  String get purposeWork => 'عمل';

  @override
  String get purposeOuting => 'نزهات ولقاءات';

  @override
  String get purposeFormal => 'رسمي';

  @override
  String get purposeTravel => 'سفر';

  @override
  String get purposeHome => 'ملابس منزلية';

  @override
  String get careDryClean => 'تنظيف جاف';

  @override
  String get careMachine => 'غسل بالغسالة';

  @override
  String get careHandWash => 'غسل يدوي';

  @override
  String get careUnspecified => 'غير محدد';

  @override
  String get washGroupHandCare => 'غسل يدوي أو تنظيف جاف';

  @override
  String get washGroupDenim => 'دنيم';

  @override
  String get washGroupLight => 'الأبيض والفاتح';

  @override
  String get washGroupDark => 'الداكن والملوّن';

  @override
  String get washGroupUnsorted => 'بلا لون محدد';

  @override
  String get untitledItem => 'قطعة بلا اسم';

  @override
  String get autoNameGenericItem => 'قطعة ملابس';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingAfternoon => 'طاب نهارك';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قبل $n يوم',
      many: 'قبل $n يومًا',
      few: 'قبل $n أيام',
      two: 'قبل يومين',
      one: 'قبل يوم',
      zero: 'قبل أقل من يوم',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'حان وقت الغسيل';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قطعة تنتظر الغسل.',
      many: '$n قطعة تنتظر الغسل.',
      few: '$n قطع تنتظر الغسل.',
      two: 'قطعتان تنتظران الغسل.',
      one: 'قطعة واحدة تنتظر الغسل.',
      zero: 'لا توجد قطع تنتظر الغسل.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'تقرير خزانتك الأسبوعي';

  @override
  String get reminderWeeklyEmptyBody =>
      'لا توجد سجلات هذا الأسبوع بعد. ابدأ بما ترتديه اليوم.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'القطع التي ارتديتها هذا الأسبوع: $items، إجمالي مرات الارتداء: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'بعض ملابسك اشتاقت إليك';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قطعة لم ترتدِها',
      many: '$n قطعة لم ترتدِها',
      few: '$n قطع لم ترتدِها',
      two: 'قطعتان لم ترتدِهما',
      one: 'قطعة واحدة لم ترتدِها',
      zero: 'لا توجد قطع لم ترتدِها',
    );
    return '$_temp0 منذ أكثر من $days يومًا. ما رأيك في إلقاء نظرة؟';
  }

  @override
  String filterOr(String a, String b) {
    return '$a أو $b';
  }

  @override
  String filterColors(String values) {
    return 'اللون: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'الموسم: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'المناسبة: $value';
  }

  @override
  String filterTags(String values) {
    return 'الوسوم: $values';
  }

  @override
  String filterQuery(String query) {
    return 'البحث: «$query»';
  }

  @override
  String get iosCameraUsage =>
      'يستخدم Closetimo الكاميرا لتصوير ملابسك وإضافتها إلى خزانتك. تُحفظ الصور على هذا الجهاز فقط.';

  @override
  String get iosPhotoLibraryUsage =>
      'يحتاج Closetimo إلى الوصول إلى الصور لتتمكن من إضافة صور ملابسك إلى خزانتك. تُحفظ الصور التي تختارها على هذا الجهاز فقط.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=تيشيرت,تيشرت,تي شيرت,تشيرت,تيشيرتات,تيشرتات;shirt=قميص,قمصان,بلوزة,بلوزه,بلوزات,بلايز;knit=تريكو,بلوفر,كنزة,كنزه,كنزات,سترة صوف,هاي نك;sweatshirt=سويت شيرت,سويتشيرت,سويت شيرتات;hoodie=هودي,هوديز,هوديات;sleeveless=توب بلا أكمام,بدون أكمام,بلا أكمام,بدون اكمام,كت,تانك توب;polo=بولو,قميص بولو,تيشيرت بولو;jeans=جينز,بنطلون جينز,بنطال جينز;slacks=بنطال,بنطلون,بناطيل,بنطال رسمي,بنطلون رسمي,بنطلون قماش;cotton_pants=بنطال قطني,بنطلون قطن,بنطال قطن,تشينو,شينو;shorts=شورت,شورتات,برمودا;skirt=تنورة,تنوره,تنانير,جيبة,جيبه,جونلة;jogger=بنطال رياضي,بنطلون رياضي,بدلة رياضية,بدله رياضيه,جوجر,جوغر,سويت بانتس;leggings=ليقنز,ليجنز,ليغنز,ليغنغز,ليجن,ليقنق;coat=معطف,معاطف,بالطو,ترنش,كوت;padding=جاكيت مبطن,جاكيت مبطّن,جاكيت منفوخ,بافر,باركا;jacket=جاكيت,جاكت,جاكيتات,سترة,ستره,جاكيت جلد;blazer=بليزر,بليزرات,جاكيت رسمي,بدلة,بدله,بدلات;jumper=بومبر,جاكيت بومبر,جاكيت كاجوال;cardigan=كارديغان,كارديجان,كارديقان,كاردجان;vest=صديري,صدرية,صدريه,فيست,جيليه;dress=فستان,فساتين;jumpsuit=جمبسوت,جامبسوت,أفرول,افرول,سالوبيت;sneakers=حذاء رياضي,أحذية رياضية,سنيكرز,كوتشي,سبورت شوز;dress_shoes=حذاء رسمي,أحذية رسمية,كعب,كعب عالي,كعب عالٍ,جزمة رسمية;boots=بوت,بوتات,جزمة طويلة;sandals=صندل,صنادل,شبشب,شباشب,نعال;loafers=لوفر,لوفرز,موكاسين;backpack=حقيبة ظهر,حقيبه ظهر,شنطة ظهر,شنطه ظهر,باك باك;shoulder_bag=حقيبة,حقيبه,شنطة,شنطه,حقيبة كتف,شنطة كتف,حقيبة يد,شنطة يد;tote_bag=حقيبة توت,شنطة توت,توت باق,توت باغ;cross_bag=حقيبة كروس,شنطة كروس,كروس,كروس بودي;clutch=كلاتش,كلتش,حقيبة سهرة;hat=قبعة,قبعه,قبعات,كاب,طاقية,طاقيه,بيريه;scarf=وشاح,أوشحة,شال,سكارف,كوفية,إيشارب,ايشارب,حجاب,طرحة,طرحه;belt=حزام,أحزمة,احزمة;gloves=قفازات,قفاز,جوانتي;socks=جوارب,جورب,شراب,شرابات;jewelry=مجوهرات,قلادة,عقد,خاتم,أقراط,حلق,سوار,إسوارة,اسوارة,سلسلة;watch=ساعة,ساعه,ساعات,ساعة يد;eyewear=نظارة,نظاره,نظارات,نظارة شمسية,نظارات شمسية;tie=ربطة عنق,كرافتة,كرفتة,كرافات,ببيون';

  @override
  String get nameKeywordsColors =>
      'black=أسود,اسود,سوداء,سودا,سود;white=أبيض,ابيض,بيضاء,بيضا,بيض;gray=رمادي,رمادية,رماديه,رصاصي,رصاصية,فحمي;ivory=عاجي,عاجية,عاجيه,أوف وايت,اوف وايت,كريمي,كريمية;beige=بيج,بيجي,بيجية;camel=جملي,جملية,جمليه,كاميل;brown=بني,بنية,بنيه,بنّي;navy=كحلي,كحلية,كحليه,نيفي;blue=أزرق,ازرق,زرقاء,زرقا,زرق;skyblue=أزرق فاتح,ازرق فاتح,زرقاء فاتحة,سماوي,سماوية,سماويه,لبني;denim=أزرق جينز,أزرق دنيم;green=أخضر,اخضر,خضراء,خضرا,خضر;khaki=كاكي,كاكية,زيتي,زيتية,زيتوني,زيتونية;red=أحمر,احمر,حمراء,حمرا,حمر;burgundy=عنابي,عنابية,عنابيه,خمري,خمرية,نبيتي,برغندي;pink=وردي,وردية,ورديه,زهري,زهرية,بمبي,بينك;purple=بنفسجي,بنفسجية,بنفسجيه,موف,أرجواني,ليلكي,لافندر;yellow=أصفر,اصفر,صفراء,صفرا,صفر,خردلي,خردلية;orange=برتقالي,برتقالية,برتقاليه,أورنج';

  @override
  String get nameKeywordsMaterials =>
      'cotton=قطن,قطني,قطنية,قطنيه;wool=صوف,صوفي,صوفية,صوفيه,ميرينو;cashmere=كشمير,كشميري;denim=دنيم,جينز;leather=جلد,جلدي,جلدية,جلديه,شمواه,شامواه,سويد;linen=كتان,كتّان,كتاني,كتانية;silk=حرير,حريري,حريرية,ساتان;synthetic=بوليستر,نايلون,فليس,صناعي,غور تكس';

  @override
  String get nameKeywordsPatterns =>
      'solid=سادة,ساده;stripe=مخطط,مخططة,مخططه,مقلم,مقلمة,خطوط;check=كاروهات,كارو,مربعات;dot=منقط,منقّط,منقطة,منقطه,نقاط,بولكا;graphic=مطبوع,مطبوعة,رسومات,رسمة,شعار,لوجو,لوغو;floral=مورد,مورّد,موردة,مورده,ورود,زهور,أزهار,مشجر,مشجرة';

  @override
  String get laundryTip1 => 'اغسل الكتان بالماء البارد لحماية أليافه الطبيعية.';

  @override
  String get laundryTip2 => 'اغسل الكشمير يدويًا، ثم جفّفه مسطحًا في الظل.';

  @override
  String get laundryTip3 =>
      'اقلب الجينز بحيث يصبح وجهه الداخلي للخارج واغسله بالماء البارد لإبطاء بهتان لونه.';

  @override
  String get laundryTip4 =>
      'الأكثر أمانًا لبلوزات الحرير هو غسلها يدويًا بمنظف لطيف.';

  @override
  String get laundryTip5 =>
      'افصل الملابس الداكنة حسب اللون واغسلها وحدها في المرة الأولى.';

  @override
  String get laundryTip6 =>
      'نظّف معاطف الصوف تنظيفًا جافًا في نهاية الموسم واحفظها في مكان جيد التهوية.';

  @override
  String get laundryTip7 =>
      'تجفيف التيشيرتات البيضاء قليلًا تحت الشمس يساعد في الحفاظ على بياضها.';

  @override
  String get laundryTip8 =>
      'اغسل الأقمشة الثقيلة كالمناشف وأغطية السرير على حدة لتقليل الاحتكاك.';

  @override
  String get laundryTip9 => 'تقصير مدة العصر قليلًا ألطف على ملابسك.';

  @override
  String get laundryTip10 =>
      'هوِّ ملابسك 30 دقيقة قبل إعادتها إلى الخزانة حتى لا تعلق بها الروائح.';
}
