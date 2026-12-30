// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get itemDetailTitle => 'Item details';

  @override
  String get editItemTitle => 'Edit item';

  @override
  String get reminderChannelName => 'Wardrobe reminders';

  @override
  String get reminderChannelDescription =>
      'Laundry, weekly report and unworn item reminders';

  @override
  String get errorDataSafeRetry => 'Your saved data is safe. Please try again.';

  @override
  String get retry => 'Try again';

  @override
  String get navHome => 'Home';

  @override
  String get navWardrobe => 'Wardrobe';

  @override
  String get navLaundry => 'Laundry';

  @override
  String get settingsTitle => 'Settings';

  @override
  String colorSwatchLabel(String color) {
    return 'Color: $color';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get statusClean => 'Clean';

  @override
  String get statusNeedsWash => 'To wash';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Back';

  @override
  String get addItemAction => 'Add item';

  @override
  String get wearDate => 'Date worn';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Worn: $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log the $n selected items for the same date.',
      one: 'Log the selected item for this date.',
    );
    return '$_temp0 You can leave the note empty.';
  }

  @override
  String get wearSheetSingleHint =>
      'Add a short note if you like, or leave it empty.';

  @override
  String get wearNoteExample => 'e.g. Office meeting, a bit warm';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log $n items',
      one: 'Log 1 item',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Log';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get pickDate => 'Pick a date';

  @override
  String get itemNotFound => 'Item not found';

  @override
  String get photoLoadFailed =>
      'Couldn\'t load the photo. Please check photo access.';

  @override
  String get photoAddFailed => 'Couldn\'t add the photos. Please try again.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items added.',
      one: '1 item added.',
    );
    return '$_temp0 Organize them one by one?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items added.',
      one: '1 item added.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed photos couldn\'t be added',
      one: '1 photo couldn\'t be added',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Leave without saving?';

  @override
  String get discardFormBody => 'What you\'ve entered so far will be lost.';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get discard => 'Leave';

  @override
  String get editFailed => 'Couldn\'t save changes. Please try again.';

  @override
  String get addFailed => 'Couldn\'t add the item. Please try again.';

  @override
  String get itemUpdated => 'Item updated';

  @override
  String get savedAddNext => 'Saved. Add your next item';

  @override
  String get itemAdded => 'Added to your wardrobe';

  @override
  String get required => 'Required';

  @override
  String get nameOrPhotoHint => 'A name or a photo is enough';

  @override
  String autoNameHint(String name) {
    return 'Leave empty to save as \"$name\"';
  }

  @override
  String get editItemSubtitle => 'Edit item';

  @override
  String get newItemSubtitle => 'New item';

  @override
  String get save => 'Save';

  @override
  String get addMultiplePhotos => 'Add several at once';

  @override
  String get itemNameLabel => 'Name';

  @override
  String get itemNameExample => 'e.g. Beige wool coat';

  @override
  String get categoryLabel => 'Category';

  @override
  String get optional => 'Optional';

  @override
  String get subTypeLabel => 'Type';

  @override
  String get categoryHint => 'Not sure yet? You can leave it uncategorized.';

  @override
  String get colorLabel => 'Color';

  @override
  String get pickedFromPhoto =>
      'Picked from your photo. Change it if it\'s off';

  @override
  String get colorLimitHint => 'Up to 3. The first is the main color';

  @override
  String get seasonLabel => 'Season';

  @override
  String get purposeLabel => 'Occasion';

  @override
  String get brandLabel => 'Brand';

  @override
  String get brandExample => 'e.g. ZARA';

  @override
  String get materialLabel => 'Material';

  @override
  String get patternLabel => 'Pattern';

  @override
  String get tagLabel => 'Tags';

  @override
  String get tagNote => 'Places, situations, anything';

  @override
  String get washCycleLabel => 'Wash frequency';

  @override
  String get washCycleOnHint => 'Marked \"To wash\" after this many wears.';

  @override
  String get washCycleOffHint =>
      'Add it to the laundry basket yourself whenever it needs a wash.';

  @override
  String get careMethodLabel => 'Care method';

  @override
  String get careMethodHint =>
      'Always follow the care label on the garment. Not sure? Leave it unspecified.';

  @override
  String get purchaseDate => 'Purchased';

  @override
  String get saving => 'Saving…';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get addItemSubmit => 'Add item';

  @override
  String get saveAndAddNext => 'Save and add another';

  @override
  String get moreInfoOptional => 'More details (optional)';

  @override
  String get moreInfoSummary =>
      'Brand · Material · Pattern · Tags · Wash frequency · Care · Purchase date';

  @override
  String get trackByWears => 'Track by number of wears';

  @override
  String get pickPurchaseDate => 'Pick purchase date';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Preparing photos… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Removing backgrounds and picking colors';

  @override
  String get saveFailed => 'Couldn\'t save. Please try again.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items organized',
      one: '1 item organized',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Organize items';

  @override
  String get later => 'Later';

  @override
  String get saveAndFinish => 'Save and finish';

  @override
  String get saveAndNext => 'Save and next';

  @override
  String get nothingToSort => 'Nothing to organize';

  @override
  String get goBackButton => 'Go back';

  @override
  String get allSeasons => 'All seasons';

  @override
  String suggestedSeasons(String seasons) {
    return 'Suggested: $seasons';
  }

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get chooseFromAlbum => 'Choose from album';

  @override
  String get useOriginalPhoto => 'Use original photo';

  @override
  String get useOriginalPhotoHint =>
      'Shows the photo as taken, with its background';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get changeItemPhoto => 'Change item photo';

  @override
  String get addItemPhoto => 'Add item photo';

  @override
  String get addPhotoHint => 'Add a photo and we\'ll pick the colors';

  @override
  String get analyzingPhoto => 'Analyzing photo…';

  @override
  String removeTagLabel(String tag) {
    return 'Remove tag $tag';
  }

  @override
  String get tagExample => 'e.g. black, summer';

  @override
  String get addTag => 'Add tag';

  @override
  String attachTagLabel(String tag) {
    return 'Add tag $tag';
  }

  @override
  String get wearCount => 'Wears';

  @override
  String get decreaseWearCount => 'Decrease number of wears';

  @override
  String get increaseWearCount => 'Increase number of wears';

  @override
  String itemUnarchived(String name) {
    return '$name is back in your wardrobe';
  }

  @override
  String get unarchiveFailed =>
      'Couldn\'t move it back to your wardrobe. Please try again.';

  @override
  String get archiveTitle => 'Archive';

  @override
  String get archiveLoadFailed => 'Couldn\'t load the archive';

  @override
  String get archiveIntro =>
      'Archived items are left out of your wardrobe, home stats and laundry basket.\nTheir wear and wash history is kept.';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String archivedOn(String date) {
    return 'Archived $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n wears in total',
      one: '1 wear in total',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'View $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Move $name back to wardrobe';
  }

  @override
  String get unarchiveShort => 'Restore';

  @override
  String get homeLoadFailed => 'Couldn\'t load your wardrobe';

  @override
  String homeGreeting(String greeting) {
    return '$greeting';
  }

  @override
  String get todaysWardrobe => 'Today\'s wardrobe';

  @override
  String get laundryLoadFailed => 'Couldn\'t load the laundry basket';

  @override
  String get laundryBasket => 'Laundry basket';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n waiting',
      one: '1 waiting',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n more';
  }

  @override
  String get openLaundry => 'Open laundry ›';

  @override
  String expertTip(String tip) {
    return 'Expert tip: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Your basket is empty. Long-press items in your wardrobe, or tap \"Laundry basket\" on an item, to collect them here.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items to organize',
      one: '1 item to organize',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Tap to set category, color and season';

  @override
  String get statTotal => 'All items';

  @override
  String get statClean => 'Clean';

  @override
  String get statNeedsCare => 'To wash';

  @override
  String get logWearFailed => 'Couldn\'t log the wear. Please try again.';

  @override
  String get noLoggableItems => 'No items to log';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items logged',
      one: '1 item logged',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Undo';

  @override
  String get wearLogUndone => 'Wear log undone';

  @override
  String get itemsLoadFailed => 'Couldn\'t load your items';

  @override
  String get todayWearTitle => 'Worn today';

  @override
  String get todayWearEmptyHint =>
      'Add your clothes and log what you wear right here.';

  @override
  String get todayWearHint =>
      'Tap what you\'re wearing, then log it all at once.';

  @override
  String get addFirstItem => 'Add your first item';

  @override
  String get logging => 'Logging…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log $n items for today',
      one: 'Log 1 item for today',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Date & note';

  @override
  String selectItemLabel(String name) {
    return 'Select $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Wear logged · $day';
  }

  @override
  String get undoWearFailed => 'Couldn\'t undo the wear log. Please try again.';

  @override
  String get changeWearDateFailed =>
      'Couldn\'t change the date. Please try again.';

  @override
  String wearDateChanged(String date) {
    return 'Date changed to $date';
  }

  @override
  String get changeBasketFailed =>
      'Couldn\'t update the laundry basket. Please try again.';

  @override
  String get removedFromBasket => 'Removed from the laundry basket';

  @override
  String get addedToBasket => 'Added to the laundry basket';

  @override
  String get editNoteFailed => 'Couldn\'t edit the note. Please try again.';

  @override
  String get noteEdited => 'Note updated';

  @override
  String get deleteWearFailed =>
      'Couldn\'t delete the wear log. Please try again.';

  @override
  String get wearDeleted => 'Wear log deleted';

  @override
  String get archiveFailed => 'Couldn\'t archive the item. Please try again.';

  @override
  String get itemArchived => 'Moved to the archive. Its history is kept';

  @override
  String get itemBackInWardrobe => 'Back in your wardrobe';

  @override
  String get deleteItemFailed => 'Couldn\'t delete the item. Please try again.';

  @override
  String get itemDeleted => 'Item deleted from your wardrobe';

  @override
  String get itemLoadFailed => 'Couldn\'t load the item';

  @override
  String get menuEdit => 'Edit';

  @override
  String get menuUnarchive => 'Move back to wardrobe';

  @override
  String get menuArchive => 'Archive';

  @override
  String get menuDelete => 'Delete';

  @override
  String get logWear => 'Log wear';

  @override
  String get logWearShort => 'Log wear';

  @override
  String get removeFromBasketShort => 'Remove from basket';

  @override
  String get wearHistory => 'Wear history';

  @override
  String get archivedStatus => 'Archived';

  @override
  String get archivedNotice =>
      'Left out of your wardrobe, home stats and laundry basket. Its wear and wash history is kept.';

  @override
  String get archiveDialogTitle => 'Archive this item?';

  @override
  String get archiveDialogBody =>
      'It will be left out of your wardrobe, home stats and laundry basket.\nIts photo and wear and wash history are kept.\nYou can bring it back from the archive anytime.';

  @override
  String get archiveReasonOptional => 'Reason (optional)';

  @override
  String get archiveConfirm => 'Archive';

  @override
  String get deleteWearTitle => 'Delete this wear log?';

  @override
  String get deleteWearBody =>
      'The item\'s wear count and status will be adjusted too. This can\'t be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get deleteItemTitle => 'Delete this item?';

  @override
  String get deleteItemBody =>
      'Its photo and all wear and wash history will be deleted.\nThis can\'t be undone.\nTo keep the history, use \"Archive\" instead.';

  @override
  String get editNote => 'Edit note';

  @override
  String get editNoteSubtitle =>
      'Only this log\'s note changes. Counts and status stay the same.';

  @override
  String get editNoteExample => 'e.g. Outdoor event, a bit warm';

  @override
  String get noPhotoHint => 'No photo · Add one from Edit';

  @override
  String get editDate => 'Edit date';

  @override
  String get deleteLog => 'Delete log';

  @override
  String get historyLoadFailed => 'Couldn\'t load the wear history';

  @override
  String get historyEmpty => 'Nothing logged yet.';

  @override
  String get eventWashed => 'Washed';

  @override
  String get wearLog => 'Worn';

  @override
  String get manageLog => 'Manage log';

  @override
  String get wearsSinceWash => 'Wears since wash';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Goal: wash after $n wears',
      one: '• Goal: wash after 1 wear',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Total wears';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Last washed';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items washed',
      one: '1 item washed',
    );
    return '$_temp0';
  }

  @override
  String get washFailed => 'Couldn\'t mark items as washed. Please try again.';

  @override
  String get laundryIntro =>
      'Items in your basket or due for a wash.\nWash them in groups by color and care method, then mark them as washed.';

  @override
  String get washing => 'Marking as washed…';

  @override
  String get markSelectedWashed => 'Mark selected as washed';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items to wash',
      one: '1 item to wash',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get selectAll => 'Select all';

  @override
  String get laundryEmpty => 'Nothing to wash.';

  @override
  String get clearGroup => 'Deselect group';

  @override
  String get selectGroup => 'Select group';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'View $name, $category · $care, worn $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo backup';

  @override
  String get backupCreating => 'Creating the backup file';

  @override
  String get backupFailed => 'Couldn\'t back up';

  @override
  String get backupExportFailed => 'Couldn\'t export the backup file';

  @override
  String get backupCanceled => 'Backup canceled';

  @override
  String get backupExported => 'Backup file exported';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n photos weren\'t found',
      one: '1 photo wasn\'t found',
    );
    return 'Backup file exported · $_temp0';
  }

  @override
  String get restoreCanceled => 'Restore canceled';

  @override
  String get backupChecking => 'Checking the backup file';

  @override
  String get restoreUnavailable => 'Can\'t restore';

  @override
  String get restoring => 'Restoring';

  @override
  String get restoreFailed => 'Couldn\'t restore';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs logs',
      one: '1 log',
    );
    return 'Backup restored · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Can\'t read the backup file.\nIt may be damaged or not a Closetimo backup.';

  @override
  String get backupErrorNewer =>
      'This backup was made with a newer version of the app.\nUpdate the app and try again.';

  @override
  String get backupErrorVersion => 'This backup format isn\'t supported.';

  @override
  String get backupErrorStorage =>
      'Not enough storage.\nFree up some space and try again.';

  @override
  String get backupErrorIo =>
      'Couldn\'t process the file.\nPlease try again later.';

  @override
  String get backupErrorUnknown =>
      'Something went wrong.\nPlease try again later.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nYour existing data hasn\'t changed.';
  }

  @override
  String get restoreDialogTitle => 'Restore from backup?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Backup: $created\nItems: $items · Logs: $logs · Photos: $photos\n\nYour current wardrobe (items: $currentItems · logs: $currentLogs)\nwill be erased and replaced with the backup.\nThis can\'t be undone.';
  }

  @override
  String get restore => 'Restore';

  @override
  String get browserOpenFailed =>
      'Couldn\'t open the browser. Please try again later.';

  @override
  String get settingsLoadFailed => 'Couldn\'t load settings';

  @override
  String get settingsIntro => 'Make the app your own.';

  @override
  String get manageItemsSection => 'Manage items';

  @override
  String get manageTags => 'Manage tags';

  @override
  String get dataSection => 'Data';

  @override
  String get dataSectionCaption =>
      'Backup files are saved only where you choose (Files, iCloud Drive, Google Drive and so on). They contain your item photos and history.';

  @override
  String get backupData => 'Back up data';

  @override
  String get restoreFromBackup => 'Restore from backup';

  @override
  String get otherSection => 'Other';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get appInfo => 'App version';

  @override
  String get photoAnalysisSection => 'Photo analysis';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Photos are analyzed only on this device and never leave it. Google ML Kit may send diagnostic information (such as device model and performance metrics) to Google. Results are only suggestions you can change anytime.';

  @override
  String get photoAnalysisCaption =>
      'Photos are analyzed only on this device and never sent anywhere. Results are only suggestions you can change anytime.';

  @override
  String get suggestPhotoColors => 'Suggest colors from photos';

  @override
  String get alwaysOn => 'Always on';

  @override
  String get autoRemoveBackground => 'Remove photo backgrounds';

  @override
  String get onDeviceAi => 'Detailed on-device AI analysis';

  @override
  String get onDeviceAiPreparing =>
      'Detailed on-device AI analysis (preparing model)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Turn on Apple Intelligence to use this';

  @override
  String get curatorInitial => 'M';

  @override
  String get curatorName => 'My wardrobe';

  @override
  String get curatorSinceToday => 'Just getting started';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n months with Closetimo',
      one: '1 month with Closetimo',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Couldn\'t change the reminder. Please try again.';

  @override
  String get notificationsDeniedTitle => 'Notifications are off';

  @override
  String get notificationsDeniedBody =>
      'Allow notifications for Closetimo in your phone\'s settings, then turn this on again.';

  @override
  String get close => 'Close';

  @override
  String get openSettings => 'Open settings';

  @override
  String get openSettingsFailed => 'Couldn\'t open your phone\'s settings.';

  @override
  String get remindersSection => 'Reminders';

  @override
  String get remindersCaption =>
      'Scheduled only on this device, without using the internet.';

  @override
  String get laundryReminder => 'Laundry reminder';

  @override
  String get laundryReminderDescription => 'When you have items to wash';

  @override
  String get weeklyReport => 'Weekly wardrobe report';

  @override
  String get weeklyReportDescription => 'Your week in outfits, every Sunday';

  @override
  String get unwornReminder => 'Unworn items';

  @override
  String unwornReminderDescription(int days) {
    return 'On the first Saturday of each month, items not worn in over $days days';
  }

  @override
  String get reminderTime => 'Reminder time';

  @override
  String get reminderTimeHint => 'All active reminders are sent at this time.';

  @override
  String get mergeTagsTitle => 'Merge tags?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '\"$from\" ($fromCount) will be merged into \"$to\" ($toCount). Items with both tags will keep just one.';
  }

  @override
  String get merge => 'Merge';

  @override
  String get changeTagFailed => 'Couldn\'t change the tag. Please try again.';

  @override
  String tagMerged(String tag) {
    return 'Merged into \"$tag\"';
  }

  @override
  String tagRenamed(String tag) {
    return 'Renamed to \"$tag\"';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Delete the tag \"$tag\"?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'The tag will be removed from $n items.',
      one: 'The tag will be removed from 1 item.',
    );
    return '$_temp0 The clothes and their wear history are kept.';
  }

  @override
  String get deleteTagConfirm => 'Delete';

  @override
  String get deleteTagFailed => 'Couldn\'t delete the tag. Please try again.';

  @override
  String tagDeleted(String tag) {
    return 'Tag \"$tag\" deleted';
  }

  @override
  String get tagsLoadFailed => 'Couldn\'t load tags';

  @override
  String get tagManageIntro =>
      'Renaming a tag updates every item that has it. Using an existing name merges the two tags. Deleting a tag keeps your clothes and wear history.';

  @override
  String get tagsEmpty =>
      'No tags yet.\nAdd them when editing an item, or select several items in your wardrobe.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Rename \"$tag\"';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Delete \"$tag\"';
  }

  @override
  String get renameTagTitle => 'Rename tag';

  @override
  String get newName => 'New name';

  @override
  String get change => 'Rename';

  @override
  String bucketAll(String bucket) {
    return 'All: $bucket';
  }

  @override
  String get readyToWear => 'Ready to wear';

  @override
  String seasonItems(String season) {
    return '$season items';
  }

  @override
  String get all => 'All';

  @override
  String get noTagToRemove => 'None of these items had the tag';

  @override
  String get tagAlreadyAttached => 'All of these items already have the tag';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return 'Tag \"$tag\" removed from $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return 'Tag \"$tag\" added to $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Edit tags for $n items',
      one: 'Edit tags for 1 item',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tags to add';

  @override
  String get newTagHint => 'New tag (e.g. black, summer)';

  @override
  String get attach => 'Add';

  @override
  String get attachExistingTags => 'Add a tag you\'ve used';

  @override
  String get detachFromSelected => 'Remove from selected items';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return 'Remove tag $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Removing a tag keeps your clothes and wear history.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Processing $n items…',
      one: 'Processing 1 item…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    return '$n selected';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filter: $summary';
  }

  @override
  String get resetSelection => 'Clear';

  @override
  String get exitSelection => 'Exit selection';

  @override
  String get actionFailed => 'Couldn\'t finish that. Please try again.';

  @override
  String get logWearFailedKeepSelection =>
      'Couldn\'t log the wear. Your selection is unchanged.';

  @override
  String skippedItems(int n) {
    return ' ($n skipped)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items logged',
      one: '1 item logged',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Couldn\'t add to the laundry basket. Please try again.';

  @override
  String get allInBasketAlready =>
      'All of them are already in the laundry basket';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items added to the laundry basket',
      one: '1 item added to the laundry basket',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'No matching items.';

  @override
  String get wardrobeEmpty =>
      'No items yet.\nTap + at the top to add your first one.';

  @override
  String get myWardrobe => 'My wardrobe';

  @override
  String get wardrobeIntro =>
      'Your collection, arranged by cleanliness and how often you wear it.';

  @override
  String get wardrobeLoadFailed => 'Couldn\'t load your wardrobe';

  @override
  String get addToBasketShort => 'Add to basket';

  @override
  String get detailFilter => 'Filters';

  @override
  String get detailFilterHint =>
      'Items must match at least one choice in every row you use.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Show $n items',
      one: 'Show 1 item',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Reset filters';

  @override
  String get todayWearLogged => 'Wear logged for today';

  @override
  String quickActionsLabel(String name) {
    return 'Quick actions for $name';
  }

  @override
  String get removeFromBasket => 'Remove from laundry basket';

  @override
  String get addToBasket => 'Add to laundry basket';

  @override
  String get findByTag => 'Find by tag';

  @override
  String get findByTagHint =>
      'Shows items with any of the chosen tags. Works together with category and occasion filters.';

  @override
  String get showAll => 'Show all';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Apply $n tags',
      one: 'Apply 1 tag',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filters, $n applied',
      one: 'Filters, 1 applied',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Items marked for $season, or with no season set.';
  }

  @override
  String get readyFilterHint =>
      'Items not yet due for a wash and not in the laundry basket. This is based on your logs, so check the actual condition yourself.';

  @override
  String get searchHint => 'Search name, color, brand, tag';

  @override
  String get clearSearch => 'Clear search';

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
  String get sortRecentShort => 'Recently worn';

  @override
  String get sortMostWornShort => 'Most worn';

  @override
  String get sortStatus => 'Sort: Status (clean first)';

  @override
  String get sortRecent => 'Sort: Recently worn';

  @override
  String get sortMostWorn => 'Sort: Most worn';

  @override
  String get sortPicker => 'Choose sort order';

  @override
  String sortLabel(String sort) {
    return 'Sort: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Couldn\'t start the app.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Shirt or blouse';

  @override
  String get subTypeKnit => 'Knitwear';

  @override
  String get subTypeSweatshirt => 'Sweatshirt';

  @override
  String get subTypeHoodie => 'Hoodie';

  @override
  String get subTypeSleeveless => 'Sleeveless top';

  @override
  String get subTypePolo => 'Polo shirt';

  @override
  String get subTypeJeans => 'Jeans';

  @override
  String get subTypeSlacks => 'Dress pants';

  @override
  String get subTypeCottonPants => 'Chinos';

  @override
  String get subTypeShorts => 'Shorts';

  @override
  String get subTypeSkirt => 'Skirt';

  @override
  String get subTypeJogger => 'Joggers';

  @override
  String get subTypeLeggings => 'Leggings';

  @override
  String get subTypeCoat => 'Coat';

  @override
  String get subTypePadding => 'Puffer';

  @override
  String get subTypeJacket => 'Jacket';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Casual jacket';

  @override
  String get subTypeCardigan => 'Cardigan';

  @override
  String get subTypeVest => 'Vest';

  @override
  String get subTypeDress => 'Dress';

  @override
  String get subTypeJumpsuit => 'Jumpsuit';

  @override
  String get subTypeSneakers => 'Sneakers';

  @override
  String get subTypeDressShoes => 'Dress shoes';

  @override
  String get subTypeBoots => 'Boots';

  @override
  String get subTypeSandals => 'Sandals or slides';

  @override
  String get subTypeLoafers => 'Loafers';

  @override
  String get subTypeBackpack => 'Backpack';

  @override
  String get subTypeShoulderBag => 'Shoulder bag';

  @override
  String get subTypeToteBag => 'Tote bag';

  @override
  String get subTypeCrossBag => 'Crossbody bag';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Hat';

  @override
  String get subTypeScarf => 'Scarf';

  @override
  String get subTypeBelt => 'Belt';

  @override
  String get subTypeGloves => 'Gloves';

  @override
  String get subTypeSocks => 'Socks';

  @override
  String get subTypeJewelry => 'Jewelry';

  @override
  String get subTypeWatch => 'Watch';

  @override
  String get subTypeEyewear => 'Glasses or sunglasses';

  @override
  String get subTypeTie => 'Tie';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorWhite => 'White';

  @override
  String get colorGray => 'Gray';

  @override
  String get colorIvory => 'Ivory';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Brown';

  @override
  String get colorNavy => 'Navy';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorSkyblue => 'Light blue';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorKhaki => 'Khaki';

  @override
  String get colorRed => 'Red';

  @override
  String get colorBurgundy => 'Burgundy';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorPurple => 'Purple';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorOrange => 'Orange';

  @override
  String get materialCotton => 'Cotton';

  @override
  String get materialWool => 'Wool or knit';

  @override
  String get materialCashmere => 'Cashmere';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Leather';

  @override
  String get materialLinen => 'Linen';

  @override
  String get materialSilk => 'Silk';

  @override
  String get materialSynthetic => 'Technical or synthetic';

  @override
  String get patternSolid => 'Solid';

  @override
  String get patternStripe => 'Striped';

  @override
  String get patternCheck => 'Plaid or checked';

  @override
  String get patternDot => 'Polka dot';

  @override
  String get patternGraphic => 'Graphic or logo';

  @override
  String get patternFloral => 'Floral';

  @override
  String get categoryOuter => 'Outerwear';

  @override
  String get categoryTop => 'Tops';

  @override
  String get categoryBottom => 'Bottoms';

  @override
  String get categoryOnepiece => 'Dresses';

  @override
  String get categoryShoes => 'Shoes';

  @override
  String get categoryBag => 'Bags';

  @override
  String get categoryAccessory => 'Accessories';

  @override
  String get categoryActivewear => 'Activewear';

  @override
  String get categoryEtc => 'Other';

  @override
  String get categoryUncategorized => 'Uncategorized';

  @override
  String get bucketOthers => 'Everything else';

  @override
  String get seasonSpring => 'Spring';

  @override
  String get seasonSummer => 'Summer';

  @override
  String get seasonAutumn => 'Fall';

  @override
  String get seasonWinter => 'Winter';

  @override
  String get archiveReasonNone => 'No reason';

  @override
  String get archiveReasonSeasonal => 'Out of season';

  @override
  String get archiveReasonNoLongerOwned => 'No longer own it';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Everyday';

  @override
  String get purposeWork => 'Work';

  @override
  String get purposeOuting => 'Going out';

  @override
  String get purposeFormal => 'Formal';

  @override
  String get purposeTravel => 'Travel';

  @override
  String get purposeHome => 'At home';

  @override
  String get careDryClean => 'Dry clean';

  @override
  String get careMachine => 'Machine wash';

  @override
  String get careHandWash => 'Hand wash';

  @override
  String get careUnspecified => 'Unspecified';

  @override
  String get washGroupHandCare => 'Hand wash or dry clean';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Whites and lights';

  @override
  String get washGroupDark => 'Darks and colors';

  @override
  String get washGroupUnsorted => 'No color set';

  @override
  String get untitledItem => 'Untitled item';

  @override
  String get autoNameGenericItem => 'item';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$color $kind';
  }

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Time to do laundry';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items are waiting to be washed.',
      one: '1 item is waiting to be washed.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Your weekly wardrobe report';

  @override
  String get reminderWeeklyEmptyBody =>
      'Nothing logged this week yet. Start with what you\'re wearing today.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      wears,
      locale: localeName,
      other: '$wears wears',
      one: '1 wear',
    );
    return 'This week you wore $_temp0 and logged $_temp1.';
  }

  @override
  String get reminderUnwornTitle => 'Clothes you haven\'t worn in a while';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n items haven\'t',
      one: '1 item hasn\'t',
    );
    return '$_temp0 been worn in over $days days. Why not take a look?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a or $b';
  }

  @override
  String filterColors(String values) {
    return 'Color: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Season: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Occasion: $value';
  }

  @override
  String filterTags(String values) {
    return 'Tags: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Search \"$query\"';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo uses the camera to photograph your clothes and add them to your wardrobe. Photos are stored only on this device.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo needs photo access so you can add pictures of your clothes to your wardrobe. The photos you choose are stored only on this device.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-shirts,tshirts,tees,tee shirt;shirt=dress shirt,dress shirts,blouses,shirts,button-down,button-up;knit=jumper,pullover,sweaters,wool jumper,knit jumper,knitted jumper,turtleneck;sweatshirt=sweatshirts,crewneck sweatshirt;hoodie=hoodies,hooded sweatshirt;sleeveless=sleeveless,tank top,tank,camisole,cami;jeans=denim pants;slacks=dress pants,trousers,suit pants;cotton_pants=chinos,khakis,khaki pants;jogger=joggers,sweatpants,track pants;padding=puffer jacket,puffer coat,down jacket,down coat,parka;coat=overcoat,trench,peacoat;jacket=windbreaker;jumper=casual jackets,bomber,bomber jacket;vest=waistcoat,gilet;dress=dresses,sundress,gown;jumpsuit=overalls,romper;dress_shoes=dress shoes,dress shoe,oxfords,heels,pumps;sneakers=trainers,sneaker;boots=boot;sandals=sandal,slides,flip-flops,flip flops;loafers=loafer;backpack=rucksack;shoulder_bag=shoulder bag;tote_bag=tote bag;cross_bag=crossbody,crossbody bag,messenger bag,belt bag,fanny pack;clutch=clutch;hat=hat,cap,bucket hat;scarf=scarves,shawl;gloves=glove,mittens;socks=sock;jewelry=jewellery,necklace,ring,earrings,earring,bracelet;eyewear=glasses;tie=tie,bow tie;polo=polo shirts;blazer=suit,suits';

  @override
  String get nameKeywordsColors =>
      'gray=charcoal;ivory=off-white,off white;beige=oatmeal;camel=tan;navy=navy blue,dark blue;blue=cobalt;skyblue=light blue,sky blue,baby blue;purple=lavender,lilac,violet;yellow=mustard;burgundy=wine,maroon';

  @override
  String get nameKeywordsMaterials =>
      'wool=merino,lambswool;leather=suede;silk=satin;synthetic=nylon,polyester,fleece,gore-tex,spandex';

  @override
  String get nameKeywordsPatterns =>
      'solid=solid;stripe=striped,stripes,pinstripe;check=checked,checkered,plaid,gingham,tartan;dot=polka dot,polka dots,dotted;graphic=graphic,logo;floral=flower,flowers';

  @override
  String get laundryTip1 =>
      'Wash linen in cold water to protect its natural fibers.';

  @override
  String get laundryTip2 =>
      'Hand wash cashmere knits, then dry them flat in the shade.';

  @override
  String get laundryTip3 =>
      'Turn denim inside out and wash it cold to slow fading.';

  @override
  String get laundryTip4 =>
      'Hand washing with a mild detergent is safest for silk blouses.';

  @override
  String get laundryTip5 =>
      'Separate dark clothes by color and wash them on their own the first time.';

  @override
  String get laundryTip6 =>
      'Dry clean wool coats at the end of the season and store them somewhere airy.';

  @override
  String get laundryTip7 =>
      'Drying white T-shirts briefly in the sun can help keep them bright.';

  @override
  String get laundryTip8 =>
      'Wash heavy fabrics like towels and bedding separately to reduce friction.';

  @override
  String get laundryTip9 =>
      'Cutting the spin cycle by a minute is gentler on clothes and can help them last longer.';

  @override
  String get laundryTip10 =>
      'After a day out, air clothes for 30 minutes before putting them away to keep odors from settling in.';
}
