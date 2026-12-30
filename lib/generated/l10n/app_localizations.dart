import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('he'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('sv'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @itemDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Item details'**
  String get itemDetailTitle;

  /// No description provided for @editItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get editItemTitle;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Wardrobe reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Laundry, weekly report and unworn item reminders'**
  String get reminderChannelDescription;

  /// No description provided for @errorDataSafeRetry.
  ///
  /// In en, this message translates to:
  /// **'Your saved data is safe. Please try again.'**
  String get errorDataSafeRetry;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navWardrobe.
  ///
  /// In en, this message translates to:
  /// **'Wardrobe'**
  String get navWardrobe;

  /// No description provided for @navLaundry.
  ///
  /// In en, this message translates to:
  /// **'Laundry'**
  String get navLaundry;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @colorSwatchLabel.
  ///
  /// In en, this message translates to:
  /// **'Color: {color}'**
  String colorSwatchLabel(String color);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @statusClean.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get statusClean;

  /// No description provided for @statusNeedsWash.
  ///
  /// In en, this message translates to:
  /// **'To wash'**
  String get statusNeedsWash;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Closetimo'**
  String get appName;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get goBack;

  /// No description provided for @addItemAction.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItemAction;

  /// No description provided for @wearDate.
  ///
  /// In en, this message translates to:
  /// **'Date worn'**
  String get wearDate;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @wearSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Worn: {day}'**
  String wearSheetTitle(String day);

  /// No description provided for @wearSheetMultiHint.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Log the selected item for this date.} other{Log the {n} selected items for the same date.}} You can leave the note empty.'**
  String wearSheetMultiHint(int n);

  /// No description provided for @wearSheetSingleHint.
  ///
  /// In en, this message translates to:
  /// **'Add a short note if you like, or leave it empty.'**
  String get wearSheetSingleHint;

  /// No description provided for @wearNoteExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Office meeting, a bit warm'**
  String get wearNoteExample;

  /// No description provided for @logItemsButton.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Log 1 item} other{Log {n} items}}'**
  String logItemsButton(int n);

  /// No description provided for @logButton.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get logButton;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @itemNotFound.
  ///
  /// In en, this message translates to:
  /// **'Item not found'**
  String get itemNotFound;

  /// No description provided for @photoLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the photo. Please check photo access.'**
  String get photoLoadFailed;

  /// No description provided for @photoAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the photos. Please try again.'**
  String get photoAddFailed;

  /// No description provided for @batchCreated.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item added.} other{{n} items added.}} Organize them one by one?'**
  String batchCreated(int n);

  /// No description provided for @batchCreatedPartly.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item added.} other{{n} items added.}} {failed, plural, one{1 photo couldn\'t be added} other{{failed} photos couldn\'t be added}}'**
  String batchCreatedPartly(int n, int failed);

  /// No description provided for @discardFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get discardFormTitle;

  /// No description provided for @discardFormBody.
  ///
  /// In en, this message translates to:
  /// **'What you\'ve entered so far will be lost.'**
  String get discardFormBody;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get discard;

  /// No description provided for @editFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save changes. Please try again.'**
  String get editFailed;

  /// No description provided for @addFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the item. Please try again.'**
  String get addFailed;

  /// No description provided for @itemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Item updated'**
  String get itemUpdated;

  /// No description provided for @savedAddNext.
  ///
  /// In en, this message translates to:
  /// **'Saved. Add your next item'**
  String get savedAddNext;

  /// No description provided for @itemAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your wardrobe'**
  String get itemAdded;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @nameOrPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'A name or a photo is enough'**
  String get nameOrPhotoHint;

  /// No description provided for @autoNameHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to save as \"{name}\"'**
  String autoNameHint(String name);

  /// No description provided for @editItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get editItemSubtitle;

  /// No description provided for @newItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get newItemSubtitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @addMultiplePhotos.
  ///
  /// In en, this message translates to:
  /// **'Add several at once'**
  String get addMultiplePhotos;

  /// No description provided for @itemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get itemNameLabel;

  /// No description provided for @itemNameExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Beige wool coat'**
  String get itemNameExample;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @subTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get subTypeLabel;

  /// No description provided for @categoryHint.
  ///
  /// In en, this message translates to:
  /// **'Not sure yet? You can leave it uncategorized.'**
  String get categoryHint;

  /// No description provided for @colorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get colorLabel;

  /// No description provided for @pickedFromPhoto.
  ///
  /// In en, this message translates to:
  /// **'Picked from your photo. Change it if it\'s off'**
  String get pickedFromPhoto;

  /// No description provided for @colorLimitHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 3. The first is the main color'**
  String get colorLimitHint;

  /// No description provided for @seasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get seasonLabel;

  /// No description provided for @purposeLabel.
  ///
  /// In en, this message translates to:
  /// **'Occasion'**
  String get purposeLabel;

  /// No description provided for @brandLabel.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brandLabel;

  /// No description provided for @brandExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. ZARA'**
  String get brandExample;

  /// No description provided for @materialLabel.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get materialLabel;

  /// No description provided for @patternLabel.
  ///
  /// In en, this message translates to:
  /// **'Pattern'**
  String get patternLabel;

  /// No description provided for @tagLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tagLabel;

  /// No description provided for @tagNote.
  ///
  /// In en, this message translates to:
  /// **'Places, situations, anything'**
  String get tagNote;

  /// No description provided for @washCycleLabel.
  ///
  /// In en, this message translates to:
  /// **'Wash frequency'**
  String get washCycleLabel;

  /// No description provided for @washCycleOnHint.
  ///
  /// In en, this message translates to:
  /// **'Marked \"To wash\" after this many wears.'**
  String get washCycleOnHint;

  /// No description provided for @washCycleOffHint.
  ///
  /// In en, this message translates to:
  /// **'Add it to the laundry basket yourself whenever it needs a wash.'**
  String get washCycleOffHint;

  /// No description provided for @careMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Care method'**
  String get careMethodLabel;

  /// No description provided for @careMethodHint.
  ///
  /// In en, this message translates to:
  /// **'Always follow the care label on the garment. Not sure? Leave it unspecified.'**
  String get careMethodHint;

  /// No description provided for @purchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get purchaseDate;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @addItemSubmit.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItemSubmit;

  /// No description provided for @saveAndAddNext.
  ///
  /// In en, this message translates to:
  /// **'Save and add another'**
  String get saveAndAddNext;

  /// No description provided for @moreInfoOptional.
  ///
  /// In en, this message translates to:
  /// **'More details (optional)'**
  String get moreInfoOptional;

  /// No description provided for @moreInfoSummary.
  ///
  /// In en, this message translates to:
  /// **'Brand · Material · Pattern · Tags · Wash frequency · Care · Purchase date'**
  String get moreInfoSummary;

  /// No description provided for @trackByWears.
  ///
  /// In en, this message translates to:
  /// **'Track by number of wears'**
  String get trackByWears;

  /// No description provided for @pickPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Pick purchase date'**
  String get pickPurchaseDate;

  /// No description provided for @sortingPhotosProgress.
  ///
  /// In en, this message translates to:
  /// **'Preparing photos… {done} / {total}'**
  String sortingPhotosProgress(int done, int total);

  /// No description provided for @sortingPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Removing backgrounds and picking colors'**
  String get sortingPhotosHint;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get saveFailed;

  /// No description provided for @sortedItems.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item organized} other{{n} items organized}}'**
  String sortedItems(int n);

  /// No description provided for @sortItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Organize items'**
  String get sortItemsTitle;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @saveAndFinish.
  ///
  /// In en, this message translates to:
  /// **'Save and finish'**
  String get saveAndFinish;

  /// No description provided for @saveAndNext.
  ///
  /// In en, this message translates to:
  /// **'Save and next'**
  String get saveAndNext;

  /// No description provided for @nothingToSort.
  ///
  /// In en, this message translates to:
  /// **'Nothing to organize'**
  String get nothingToSort;

  /// No description provided for @goBackButton.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBackButton;

  /// No description provided for @allSeasons.
  ///
  /// In en, this message translates to:
  /// **'All seasons'**
  String get allSeasons;

  /// No description provided for @suggestedSeasons.
  ///
  /// In en, this message translates to:
  /// **'Suggested: {seasons}'**
  String suggestedSeasons(String seasons);

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @chooseFromAlbum.
  ///
  /// In en, this message translates to:
  /// **'Choose from album'**
  String get chooseFromAlbum;

  /// No description provided for @useOriginalPhoto.
  ///
  /// In en, this message translates to:
  /// **'Use original photo'**
  String get useOriginalPhoto;

  /// No description provided for @useOriginalPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Shows the photo as taken, with its background'**
  String get useOriginalPhotoHint;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @changeItemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Change item photo'**
  String get changeItemPhoto;

  /// No description provided for @addItemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add item photo'**
  String get addItemPhoto;

  /// No description provided for @addPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Add a photo and we\'ll pick the colors'**
  String get addPhotoHint;

  /// No description provided for @analyzingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Analyzing photo…'**
  String get analyzingPhoto;

  /// No description provided for @removeTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove tag {tag}'**
  String removeTagLabel(String tag);

  /// No description provided for @tagExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. black, summer'**
  String get tagExample;

  /// No description provided for @addTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get addTag;

  /// No description provided for @attachTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Add tag {tag}'**
  String attachTagLabel(String tag);

  /// No description provided for @wearCount.
  ///
  /// In en, this message translates to:
  /// **'Wears'**
  String get wearCount;

  /// No description provided for @decreaseWearCount.
  ///
  /// In en, this message translates to:
  /// **'Decrease number of wears'**
  String get decreaseWearCount;

  /// No description provided for @increaseWearCount.
  ///
  /// In en, this message translates to:
  /// **'Increase number of wears'**
  String get increaseWearCount;

  /// No description provided for @itemUnarchived.
  ///
  /// In en, this message translates to:
  /// **'{name} is back in your wardrobe'**
  String itemUnarchived(String name);

  /// No description provided for @unarchiveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t move it back to your wardrobe. Please try again.'**
  String get unarchiveFailed;

  /// No description provided for @archiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveTitle;

  /// No description provided for @archiveLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the archive'**
  String get archiveLoadFailed;

  /// No description provided for @archiveIntro.
  ///
  /// In en, this message translates to:
  /// **'Archived items are left out of your wardrobe, home stats and laundry basket.\nTheir wear and wash history is kept.'**
  String get archiveIntro;

  /// No description provided for @archiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'No archived items'**
  String get archiveEmpty;

  /// No description provided for @archivedOn.
  ///
  /// In en, this message translates to:
  /// **'Archived {date}'**
  String archivedOn(String date);

  /// No description provided for @totalWearsMeta.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 wear in total} other{{n} wears in total}}'**
  String totalWearsMeta(int n);

  /// No description provided for @archiveItemSemantics.
  ///
  /// In en, this message translates to:
  /// **'View {name}, {category}, {meta}'**
  String archiveItemSemantics(String name, String category, String meta);

  /// No description provided for @unarchiveItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Move {name} back to wardrobe'**
  String unarchiveItemLabel(String name);

  /// No description provided for @unarchiveShort.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get unarchiveShort;

  /// No description provided for @homeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your wardrobe'**
  String get homeLoadFailed;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'{greeting}'**
  String homeGreeting(String greeting);

  /// No description provided for @todaysWardrobe.
  ///
  /// In en, this message translates to:
  /// **'Today\'s wardrobe'**
  String get todaysWardrobe;

  /// No description provided for @laundryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the laundry basket'**
  String get laundryLoadFailed;

  /// No description provided for @laundryBasket.
  ///
  /// In en, this message translates to:
  /// **'Laundry basket'**
  String get laundryBasket;

  /// No description provided for @itemsWaiting.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 waiting} other{{n} waiting}}'**
  String itemsWaiting(int n);

  /// No description provided for @moreItems.
  ///
  /// In en, this message translates to:
  /// **'+{n} more'**
  String moreItems(int n);

  /// No description provided for @openLaundry.
  ///
  /// In en, this message translates to:
  /// **'Open laundry ›'**
  String get openLaundry;

  /// No description provided for @expertTip.
  ///
  /// In en, this message translates to:
  /// **'Expert tip: {tip}'**
  String expertTip(String tip);

  /// No description provided for @laundryPreviewEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your basket is empty. Long-press items in your wardrobe, or tap \"Laundry basket\" on an item, to collect them here.'**
  String get laundryPreviewEmpty;

  /// No description provided for @sortPending.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item to organize} other{{n} items to organize}}'**
  String sortPending(int n);

  /// No description provided for @sortPendingHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to set category, color and season'**
  String get sortPendingHint;

  /// No description provided for @statTotal.
  ///
  /// In en, this message translates to:
  /// **'All items'**
  String get statTotal;

  /// No description provided for @statClean.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get statClean;

  /// No description provided for @statNeedsCare.
  ///
  /// In en, this message translates to:
  /// **'To wash'**
  String get statNeedsCare;

  /// No description provided for @logWearFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t log the wear. Please try again.'**
  String get logWearFailed;

  /// No description provided for @noLoggableItems.
  ///
  /// In en, this message translates to:
  /// **'No items to log'**
  String get noLoggableItems;

  /// No description provided for @loggedItemsForDay.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item logged} other{{n} items logged}} · {day}'**
  String loggedItemsForDay(String day, int n);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @wearLogUndone.
  ///
  /// In en, this message translates to:
  /// **'Wear log undone'**
  String get wearLogUndone;

  /// No description provided for @itemsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your items'**
  String get itemsLoadFailed;

  /// No description provided for @todayWearTitle.
  ///
  /// In en, this message translates to:
  /// **'Worn today'**
  String get todayWearTitle;

  /// No description provided for @todayWearEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add your clothes and log what you wear right here.'**
  String get todayWearEmptyHint;

  /// No description provided for @todayWearHint.
  ///
  /// In en, this message translates to:
  /// **'Tap what you\'re wearing, then log it all at once.'**
  String get todayWearHint;

  /// No description provided for @addFirstItem.
  ///
  /// In en, this message translates to:
  /// **'Add your first item'**
  String get addFirstItem;

  /// No description provided for @logging.
  ///
  /// In en, this message translates to:
  /// **'Logging…'**
  String get logging;

  /// No description provided for @logTodayItems.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Log 1 item for today} other{Log {n} items for today}}'**
  String logTodayItems(int n);

  /// No description provided for @dateAndNote.
  ///
  /// In en, this message translates to:
  /// **'Date & note'**
  String get dateAndNote;

  /// No description provided for @selectItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Select {name}'**
  String selectItemLabel(String name);

  /// No description provided for @wearLoggedForDay.
  ///
  /// In en, this message translates to:
  /// **'Wear logged · {day}'**
  String wearLoggedForDay(String day);

  /// No description provided for @undoWearFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t undo the wear log. Please try again.'**
  String get undoWearFailed;

  /// No description provided for @changeWearDateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the date. Please try again.'**
  String get changeWearDateFailed;

  /// No description provided for @wearDateChanged.
  ///
  /// In en, this message translates to:
  /// **'Date changed to {date}'**
  String wearDateChanged(String date);

  /// No description provided for @changeBasketFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the laundry basket. Please try again.'**
  String get changeBasketFailed;

  /// No description provided for @removedFromBasket.
  ///
  /// In en, this message translates to:
  /// **'Removed from the laundry basket'**
  String get removedFromBasket;

  /// No description provided for @addedToBasket.
  ///
  /// In en, this message translates to:
  /// **'Added to the laundry basket'**
  String get addedToBasket;

  /// No description provided for @editNoteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t edit the note. Please try again.'**
  String get editNoteFailed;

  /// No description provided for @noteEdited.
  ///
  /// In en, this message translates to:
  /// **'Note updated'**
  String get noteEdited;

  /// No description provided for @deleteWearFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the wear log. Please try again.'**
  String get deleteWearFailed;

  /// No description provided for @wearDeleted.
  ///
  /// In en, this message translates to:
  /// **'Wear log deleted'**
  String get wearDeleted;

  /// No description provided for @archiveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t archive the item. Please try again.'**
  String get archiveFailed;

  /// No description provided for @itemArchived.
  ///
  /// In en, this message translates to:
  /// **'Moved to the archive. Its history is kept'**
  String get itemArchived;

  /// No description provided for @itemBackInWardrobe.
  ///
  /// In en, this message translates to:
  /// **'Back in your wardrobe'**
  String get itemBackInWardrobe;

  /// No description provided for @deleteItemFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the item. Please try again.'**
  String get deleteItemFailed;

  /// No description provided for @itemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item deleted from your wardrobe'**
  String get itemDeleted;

  /// No description provided for @itemLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the item'**
  String get itemLoadFailed;

  /// No description provided for @menuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get menuEdit;

  /// No description provided for @menuUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Move back to wardrobe'**
  String get menuUnarchive;

  /// No description provided for @menuArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get menuArchive;

  /// No description provided for @menuDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get menuDelete;

  /// No description provided for @logWear.
  ///
  /// In en, this message translates to:
  /// **'Log wear'**
  String get logWear;

  /// No description provided for @logWearShort.
  ///
  /// In en, this message translates to:
  /// **'Log wear'**
  String get logWearShort;

  /// No description provided for @removeFromBasketShort.
  ///
  /// In en, this message translates to:
  /// **'Remove from basket'**
  String get removeFromBasketShort;

  /// No description provided for @wearHistory.
  ///
  /// In en, this message translates to:
  /// **'Wear history'**
  String get wearHistory;

  /// No description provided for @archivedStatus.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedStatus;

  /// No description provided for @archivedNotice.
  ///
  /// In en, this message translates to:
  /// **'Left out of your wardrobe, home stats and laundry basket. Its wear and wash history is kept.'**
  String get archivedNotice;

  /// No description provided for @archiveDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive this item?'**
  String get archiveDialogTitle;

  /// No description provided for @archiveDialogBody.
  ///
  /// In en, this message translates to:
  /// **'It will be left out of your wardrobe, home stats and laundry basket.\nIts photo and wear and wash history are kept.\nYou can bring it back from the archive anytime.'**
  String get archiveDialogBody;

  /// No description provided for @archiveReasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get archiveReasonOptional;

  /// No description provided for @archiveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveConfirm;

  /// No description provided for @deleteWearTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this wear log?'**
  String get deleteWearTitle;

  /// No description provided for @deleteWearBody.
  ///
  /// In en, this message translates to:
  /// **'The item\'s wear count and status will be adjusted too. This can\'t be undone.'**
  String get deleteWearBody;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this item?'**
  String get deleteItemTitle;

  /// No description provided for @deleteItemBody.
  ///
  /// In en, this message translates to:
  /// **'Its photo and all wear and wash history will be deleted.\nThis can\'t be undone.\nTo keep the history, use \"Archive\" instead.'**
  String get deleteItemBody;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get editNote;

  /// No description provided for @editNoteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only this log\'s note changes. Counts and status stay the same.'**
  String get editNoteSubtitle;

  /// No description provided for @editNoteExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Outdoor event, a bit warm'**
  String get editNoteExample;

  /// No description provided for @noPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'No photo · Add one from Edit'**
  String get noPhotoHint;

  /// No description provided for @editDate.
  ///
  /// In en, this message translates to:
  /// **'Edit date'**
  String get editDate;

  /// No description provided for @deleteLog.
  ///
  /// In en, this message translates to:
  /// **'Delete log'**
  String get deleteLog;

  /// No description provided for @historyLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the wear history'**
  String get historyLoadFailed;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get historyEmpty;

  /// No description provided for @eventWashed.
  ///
  /// In en, this message translates to:
  /// **'Washed'**
  String get eventWashed;

  /// No description provided for @wearLog.
  ///
  /// In en, this message translates to:
  /// **'Worn'**
  String get wearLog;

  /// No description provided for @manageLog.
  ///
  /// In en, this message translates to:
  /// **'Manage log'**
  String get manageLog;

  /// No description provided for @wearsSinceWash.
  ///
  /// In en, this message translates to:
  /// **'Wears since wash'**
  String get wearsSinceWash;

  /// No description provided for @wearsOfCycle.
  ///
  /// In en, this message translates to:
  /// **' /{n}'**
  String wearsOfCycle(int n);

  /// No description provided for @washGoal.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{• Goal: wash after 1 wear} other{• Goal: wash after {n} wears}}'**
  String washGoal(int n);

  /// No description provided for @totalWears.
  ///
  /// In en, this message translates to:
  /// **'Total wears'**
  String get totalWears;

  /// No description provided for @timesSuffix.
  ///
  /// In en, this message translates to:
  /// **'×'**
  String get timesSuffix;

  /// No description provided for @lastWashed.
  ///
  /// In en, this message translates to:
  /// **'Last washed'**
  String get lastWashed;

  /// No description provided for @washedItems.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item washed} other{{n} items washed}}'**
  String washedItems(int n);

  /// No description provided for @washFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t mark items as washed. Please try again.'**
  String get washFailed;

  /// No description provided for @laundryIntro.
  ///
  /// In en, this message translates to:
  /// **'Items in your basket or due for a wash.\nWash them in groups by color and care method, then mark them as washed.'**
  String get laundryIntro;

  /// No description provided for @washing.
  ///
  /// In en, this message translates to:
  /// **'Marking as washed…'**
  String get washing;

  /// No description provided for @markSelectedWashed.
  ///
  /// In en, this message translates to:
  /// **'Mark selected as washed'**
  String get markSelectedWashed;

  /// No description provided for @laundryWaiting.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item to wash} other{{n} items to wash}}'**
  String laundryWaiting(int n);

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get clearSelection;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @laundryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to wash.'**
  String get laundryEmpty;

  /// No description provided for @clearGroup.
  ///
  /// In en, this message translates to:
  /// **'Deselect group'**
  String get clearGroup;

  /// No description provided for @selectGroup.
  ///
  /// In en, this message translates to:
  /// **'Select group'**
  String get selectGroup;

  /// No description provided for @laundryItemSemantics.
  ///
  /// In en, this message translates to:
  /// **'View {name}, {category} · {care}, worn {wears}/{cycle}'**
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  );

  /// No description provided for @backupSubject.
  ///
  /// In en, this message translates to:
  /// **'Closetimo backup'**
  String get backupSubject;

  /// No description provided for @backupCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating the backup file'**
  String get backupCreating;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t back up'**
  String get backupFailed;

  /// No description provided for @backupExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export the backup file'**
  String get backupExportFailed;

  /// No description provided for @backupCanceled.
  ///
  /// In en, this message translates to:
  /// **'Backup canceled'**
  String get backupCanceled;

  /// No description provided for @backupExported.
  ///
  /// In en, this message translates to:
  /// **'Backup file exported'**
  String get backupExported;

  /// No description provided for @backupExportedMissing.
  ///
  /// In en, this message translates to:
  /// **'Backup file exported · {n, plural, one{1 photo wasn\'t found} other{{n} photos weren\'t found}}'**
  String backupExportedMissing(int n);

  /// No description provided for @restoreCanceled.
  ///
  /// In en, this message translates to:
  /// **'Restore canceled'**
  String get restoreCanceled;

  /// No description provided for @backupChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking the backup file'**
  String get backupChecking;

  /// No description provided for @restoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t restore'**
  String get restoreUnavailable;

  /// No description provided for @restoring.
  ///
  /// In en, this message translates to:
  /// **'Restoring'**
  String get restoring;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore'**
  String get restoreFailed;

  /// No description provided for @restoreDone.
  ///
  /// In en, this message translates to:
  /// **'Backup restored · {items, plural, one{1 item} other{{items} items}}, {logs, plural, one{1 log} other{{logs} logs}}'**
  String restoreDone(int items, int logs);

  /// No description provided for @backupErrorFormat.
  ///
  /// In en, this message translates to:
  /// **'Can\'t read the backup file.\nIt may be damaged or not a Closetimo backup.'**
  String get backupErrorFormat;

  /// No description provided for @backupErrorNewer.
  ///
  /// In en, this message translates to:
  /// **'This backup was made with a newer version of the app.\nUpdate the app and try again.'**
  String get backupErrorNewer;

  /// No description provided for @backupErrorVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup format isn\'t supported.'**
  String get backupErrorVersion;

  /// No description provided for @backupErrorStorage.
  ///
  /// In en, this message translates to:
  /// **'Not enough storage.\nFree up some space and try again.'**
  String get backupErrorStorage;

  /// No description provided for @backupErrorIo.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t process the file.\nPlease try again later.'**
  String get backupErrorIo;

  /// No description provided for @backupErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.\nPlease try again later.'**
  String get backupErrorUnknown;

  /// No description provided for @backupErrorDialogBody.
  ///
  /// In en, this message translates to:
  /// **'{message}\nYour existing data hasn\'t changed.'**
  String backupErrorDialogBody(String message);

  /// No description provided for @restoreDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup?'**
  String get restoreDialogTitle;

  /// No description provided for @restoreDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Backup: {created}\nItems: {items} · Logs: {logs} · Photos: {photos}\n\nYour current wardrobe (items: {currentItems} · logs: {currentLogs})\nwill be erased and replaced with the backup.\nThis can\'t be undone.'**
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  );

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @browserOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser. Please try again later.'**
  String get browserOpenFailed;

  /// No description provided for @settingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load settings'**
  String get settingsLoadFailed;

  /// No description provided for @settingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Make the app your own.'**
  String get settingsIntro;

  /// No description provided for @manageItemsSection.
  ///
  /// In en, this message translates to:
  /// **'Manage items'**
  String get manageItemsSection;

  /// No description provided for @manageTags.
  ///
  /// In en, this message translates to:
  /// **'Manage tags'**
  String get manageTags;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get dataSection;

  /// No description provided for @dataSectionCaption.
  ///
  /// In en, this message translates to:
  /// **'Backup files are saved only where you choose (Files, iCloud Drive, Google Drive and so on). They contain your item photos and history.'**
  String get dataSectionCaption;

  /// No description provided for @backupData.
  ///
  /// In en, this message translates to:
  /// **'Back up data'**
  String get backupData;

  /// No description provided for @restoreFromBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get restoreFromBackup;

  /// No description provided for @otherSection.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherSection;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get appInfo;

  /// No description provided for @photoAnalysisSection.
  ///
  /// In en, this message translates to:
  /// **'Photo analysis'**
  String get photoAnalysisSection;

  /// No description provided for @photoAnalysisCaptionAndroid.
  ///
  /// In en, this message translates to:
  /// **'Photos are analyzed only on this device and never leave it. Google ML Kit may send diagnostic information (such as device model and performance metrics) to Google. Results are only suggestions you can change anytime.'**
  String get photoAnalysisCaptionAndroid;

  /// No description provided for @photoAnalysisCaption.
  ///
  /// In en, this message translates to:
  /// **'Photos are analyzed only on this device and never sent anywhere. Results are only suggestions you can change anytime.'**
  String get photoAnalysisCaption;

  /// No description provided for @suggestPhotoColors.
  ///
  /// In en, this message translates to:
  /// **'Suggest colors from photos'**
  String get suggestPhotoColors;

  /// No description provided for @alwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get alwaysOn;

  /// No description provided for @autoRemoveBackground.
  ///
  /// In en, this message translates to:
  /// **'Remove photo backgrounds'**
  String get autoRemoveBackground;

  /// No description provided for @onDeviceAi.
  ///
  /// In en, this message translates to:
  /// **'Detailed on-device AI analysis'**
  String get onDeviceAi;

  /// No description provided for @onDeviceAiPreparing.
  ///
  /// In en, this message translates to:
  /// **'Detailed on-device AI analysis (preparing model)'**
  String get onDeviceAiPreparing;

  /// No description provided for @onDeviceAiNeedsAppleIntelligence.
  ///
  /// In en, this message translates to:
  /// **'Turn on Apple Intelligence to use this'**
  String get onDeviceAiNeedsAppleIntelligence;

  /// No description provided for @curatorInitial.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get curatorInitial;

  /// No description provided for @curatorName.
  ///
  /// In en, this message translates to:
  /// **'My wardrobe'**
  String get curatorName;

  /// No description provided for @curatorSinceToday.
  ///
  /// In en, this message translates to:
  /// **'Just getting started'**
  String get curatorSinceToday;

  /// No description provided for @curatorMonths.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 month with Closetimo} other{{n} months with Closetimo}}'**
  String curatorMonths(int n);

  /// No description provided for @reminderChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the reminder. Please try again.'**
  String get reminderChangeFailed;

  /// No description provided for @notificationsDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notificationsDeniedTitle;

  /// No description provided for @notificationsDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications for Closetimo in your phone\'s settings, then turn this on again.'**
  String get notificationsDeniedBody;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @openSettingsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your phone\'s settings.'**
  String get openSettingsFailed;

  /// No description provided for @remindersSection.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersSection;

  /// No description provided for @remindersCaption.
  ///
  /// In en, this message translates to:
  /// **'Scheduled only on this device, without using the internet.'**
  String get remindersCaption;

  /// No description provided for @laundryReminder.
  ///
  /// In en, this message translates to:
  /// **'Laundry reminder'**
  String get laundryReminder;

  /// No description provided for @laundryReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'When you have items to wash'**
  String get laundryReminderDescription;

  /// No description provided for @weeklyReport.
  ///
  /// In en, this message translates to:
  /// **'Weekly wardrobe report'**
  String get weeklyReport;

  /// No description provided for @weeklyReportDescription.
  ///
  /// In en, this message translates to:
  /// **'Your week in outfits, every Sunday'**
  String get weeklyReportDescription;

  /// No description provided for @unwornReminder.
  ///
  /// In en, this message translates to:
  /// **'Unworn items'**
  String get unwornReminder;

  /// No description provided for @unwornReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'On the first Saturday of each month, items not worn in over {days} days'**
  String unwornReminderDescription(int days);

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get reminderTime;

  /// No description provided for @reminderTimeHint.
  ///
  /// In en, this message translates to:
  /// **'All active reminders are sent at this time.'**
  String get reminderTimeHint;

  /// No description provided for @mergeTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge tags?'**
  String get mergeTagsTitle;

  /// No description provided for @mergeTagsBody.
  ///
  /// In en, this message translates to:
  /// **'\"{from}\" ({fromCount}) will be merged into \"{to}\" ({toCount}). Items with both tags will keep just one.'**
  String mergeTagsBody(String from, int fromCount, String to, int toCount);

  /// No description provided for @merge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get merge;

  /// No description provided for @changeTagFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the tag. Please try again.'**
  String get changeTagFailed;

  /// No description provided for @tagMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged into \"{tag}\"'**
  String tagMerged(String tag);

  /// No description provided for @tagRenamed.
  ///
  /// In en, this message translates to:
  /// **'Renamed to \"{tag}\"'**
  String tagRenamed(String tag);

  /// No description provided for @deleteTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the tag \"{tag}\"?'**
  String deleteTagTitle(String tag);

  /// No description provided for @deleteTagBody.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{The tag will be removed from 1 item.} other{The tag will be removed from {n} items.}} The clothes and their wear history are kept.'**
  String deleteTagBody(int n);

  /// No description provided for @deleteTagConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteTagConfirm;

  /// No description provided for @deleteTagFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the tag. Please try again.'**
  String get deleteTagFailed;

  /// No description provided for @tagDeleted.
  ///
  /// In en, this message translates to:
  /// **'Tag \"{tag}\" deleted'**
  String tagDeleted(String tag);

  /// No description provided for @tagsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load tags'**
  String get tagsLoadFailed;

  /// No description provided for @tagManageIntro.
  ///
  /// In en, this message translates to:
  /// **'Renaming a tag updates every item that has it. Using an existing name merges the two tags. Deleting a tag keeps your clothes and wear history.'**
  String get tagManageIntro;

  /// No description provided for @tagsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tags yet.\nAdd them when editing an item, or select several items in your wardrobe.'**
  String get tagsEmpty;

  /// No description provided for @itemCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item} other{{n} items}}'**
  String itemCount(int n);

  /// No description provided for @renameTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Rename \"{tag}\"'**
  String renameTagLabel(String tag);

  /// No description provided for @deleteTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{tag}\"'**
  String deleteTagLabel(String tag);

  /// No description provided for @renameTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename tag'**
  String get renameTagTitle;

  /// No description provided for @newName.
  ///
  /// In en, this message translates to:
  /// **'New name'**
  String get newName;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get change;

  /// No description provided for @bucketAll.
  ///
  /// In en, this message translates to:
  /// **'All: {bucket}'**
  String bucketAll(String bucket);

  /// No description provided for @readyToWear.
  ///
  /// In en, this message translates to:
  /// **'Ready to wear'**
  String get readyToWear;

  /// No description provided for @seasonItems.
  ///
  /// In en, this message translates to:
  /// **'{season} items'**
  String seasonItems(String season);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noTagToRemove.
  ///
  /// In en, this message translates to:
  /// **'None of these items had the tag'**
  String get noTagToRemove;

  /// No description provided for @tagAlreadyAttached.
  ///
  /// In en, this message translates to:
  /// **'All of these items already have the tag'**
  String get tagAlreadyAttached;

  /// No description provided for @tagRemovedFromItems.
  ///
  /// In en, this message translates to:
  /// **'Tag \"{tag}\" removed from {n, plural, one{1 item} other{{n} items}}'**
  String tagRemovedFromItems(int n, String tag);

  /// No description provided for @tagAddedToItems.
  ///
  /// In en, this message translates to:
  /// **'Tag \"{tag}\" added to {n, plural, one{1 item} other{{n} items}}'**
  String tagAddedToItems(int n, String tag);

  /// No description provided for @editTagsForSelected.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Edit tags for 1 item} other{Edit tags for {n} items}}'**
  String editTagsForSelected(int n);

  /// No description provided for @tagsToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tags to add'**
  String get tagsToAdd;

  /// No description provided for @newTagHint.
  ///
  /// In en, this message translates to:
  /// **'New tag (e.g. black, summer)'**
  String get newTagHint;

  /// No description provided for @attach.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get attach;

  /// No description provided for @attachExistingTags.
  ///
  /// In en, this message translates to:
  /// **'Add a tag you\'ve used'**
  String get attachExistingTags;

  /// No description provided for @detachFromSelected.
  ///
  /// In en, this message translates to:
  /// **'Remove from selected items'**
  String get detachFromSelected;

  /// No description provided for @detachTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove tag {tag}, {n, plural, one{1 item} other{{n} items}}'**
  String detachTagLabel(String tag, int n);

  /// No description provided for @detachTagHint.
  ///
  /// In en, this message translates to:
  /// **'Removing a tag keeps your clothes and wear history.'**
  String get detachTagHint;

  /// No description provided for @processingCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Processing 1 item…} other{Processing {n} items…}}'**
  String processingCount(int n);

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{n} selected'**
  String selectedCount(int n);

  /// No description provided for @filterSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter: {summary}'**
  String filterSummaryLabel(String summary);

  /// No description provided for @resetSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get resetSelection;

  /// No description provided for @exitSelection.
  ///
  /// In en, this message translates to:
  /// **'Exit selection'**
  String get exitSelection;

  /// No description provided for @actionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t finish that. Please try again.'**
  String get actionFailed;

  /// No description provided for @logWearFailedKeepSelection.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t log the wear. Your selection is unchanged.'**
  String get logWearFailedKeepSelection;

  /// No description provided for @skippedItems.
  ///
  /// In en, this message translates to:
  /// **' ({n} skipped)'**
  String skippedItems(int n);

  /// No description provided for @loggedItemsForDaySkipped.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item logged} other{{n} items logged}} · {day}{skipped}'**
  String loggedItemsForDaySkipped(String day, int n, String skipped);

  /// No description provided for @addToBasketFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add to the laundry basket. Please try again.'**
  String get addToBasketFailed;

  /// No description provided for @allInBasketAlready.
  ///
  /// In en, this message translates to:
  /// **'All of them are already in the laundry basket'**
  String get allInBasketAlready;

  /// No description provided for @itemsAddedToBasket.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item added to the laundry basket} other{{n} items added to the laundry basket}}'**
  String itemsAddedToBasket(int n);

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No matching items.'**
  String get noSearchResults;

  /// No description provided for @wardrobeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items yet.\nTap + at the top to add your first one.'**
  String get wardrobeEmpty;

  /// No description provided for @myWardrobe.
  ///
  /// In en, this message translates to:
  /// **'My wardrobe'**
  String get myWardrobe;

  /// No description provided for @wardrobeIntro.
  ///
  /// In en, this message translates to:
  /// **'Your collection, arranged by cleanliness and how often you wear it.'**
  String get wardrobeIntro;

  /// No description provided for @wardrobeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your wardrobe'**
  String get wardrobeLoadFailed;

  /// No description provided for @addToBasketShort.
  ///
  /// In en, this message translates to:
  /// **'Add to basket'**
  String get addToBasketShort;

  /// No description provided for @detailFilter.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get detailFilter;

  /// No description provided for @detailFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Items must match at least one choice in every row you use.'**
  String get detailFilterHint;

  /// No description provided for @showItems.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Show 1 item} other{Show {n} items}}'**
  String showItems(int n);

  /// No description provided for @resultCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 result} other{{n} results}}'**
  String resultCount(int n);

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFilters;

  /// No description provided for @todayWearLogged.
  ///
  /// In en, this message translates to:
  /// **'Wear logged for today'**
  String get todayWearLogged;

  /// No description provided for @quickActionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick actions for {name}'**
  String quickActionsLabel(String name);

  /// No description provided for @removeFromBasket.
  ///
  /// In en, this message translates to:
  /// **'Remove from laundry basket'**
  String get removeFromBasket;

  /// No description provided for @addToBasket.
  ///
  /// In en, this message translates to:
  /// **'Add to laundry basket'**
  String get addToBasket;

  /// No description provided for @findByTag.
  ///
  /// In en, this message translates to:
  /// **'Find by tag'**
  String get findByTag;

  /// No description provided for @findByTagHint.
  ///
  /// In en, this message translates to:
  /// **'Shows items with any of the chosen tags. Works together with category and occasion filters.'**
  String get findByTagHint;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @applyTags.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Apply 1 tag} other{Apply {n} tags}}'**
  String applyTags(int n);

  /// No description provided for @detailFilterActive.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Filters, 1 applied} other{Filters, {n} applied}}'**
  String detailFilterActive(int n);

  /// No description provided for @seasonFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Items marked for {season}, or with no season set.'**
  String seasonFilterHint(String season);

  /// No description provided for @readyFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Items not yet due for a wash and not in the laundry basket. This is based on your logs, so check the actual condition yourself.'**
  String get readyFilterHint;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search name, color, brand, tag'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @tagFilterSingle.
  ///
  /// In en, this message translates to:
  /// **'Tag: {tag}'**
  String tagFilterSingle(String tag);

  /// No description provided for @tagFilterCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 tag} other{{n} tags}}'**
  String tagFilterCount(int n);

  /// No description provided for @sortStatusShort.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sortStatusShort;

  /// No description provided for @sortRecentShort.
  ///
  /// In en, this message translates to:
  /// **'Recently worn'**
  String get sortRecentShort;

  /// No description provided for @sortMostWornShort.
  ///
  /// In en, this message translates to:
  /// **'Most worn'**
  String get sortMostWornShort;

  /// No description provided for @sortStatus.
  ///
  /// In en, this message translates to:
  /// **'Sort: Status (clean first)'**
  String get sortStatus;

  /// No description provided for @sortRecent.
  ///
  /// In en, this message translates to:
  /// **'Sort: Recently worn'**
  String get sortRecent;

  /// No description provided for @sortMostWorn.
  ///
  /// In en, this message translates to:
  /// **'Sort: Most worn'**
  String get sortMostWorn;

  /// No description provided for @sortPicker.
  ///
  /// In en, this message translates to:
  /// **'Choose sort order'**
  String get sortPicker;

  /// No description provided for @sortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort: {sort}'**
  String sortLabel(String sort);

  /// No description provided for @initFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the app.\n{error}'**
  String initFailed(String error);

  /// No description provided for @subTypeTshirt.
  ///
  /// In en, this message translates to:
  /// **'T-shirt'**
  String get subTypeTshirt;

  /// No description provided for @subTypeShirt.
  ///
  /// In en, this message translates to:
  /// **'Shirt or blouse'**
  String get subTypeShirt;

  /// No description provided for @subTypeKnit.
  ///
  /// In en, this message translates to:
  /// **'Knitwear'**
  String get subTypeKnit;

  /// No description provided for @subTypeSweatshirt.
  ///
  /// In en, this message translates to:
  /// **'Sweatshirt'**
  String get subTypeSweatshirt;

  /// No description provided for @subTypeHoodie.
  ///
  /// In en, this message translates to:
  /// **'Hoodie'**
  String get subTypeHoodie;

  /// No description provided for @subTypeSleeveless.
  ///
  /// In en, this message translates to:
  /// **'Sleeveless top'**
  String get subTypeSleeveless;

  /// No description provided for @subTypePolo.
  ///
  /// In en, this message translates to:
  /// **'Polo shirt'**
  String get subTypePolo;

  /// No description provided for @subTypeJeans.
  ///
  /// In en, this message translates to:
  /// **'Jeans'**
  String get subTypeJeans;

  /// No description provided for @subTypeSlacks.
  ///
  /// In en, this message translates to:
  /// **'Dress pants'**
  String get subTypeSlacks;

  /// No description provided for @subTypeCottonPants.
  ///
  /// In en, this message translates to:
  /// **'Chinos'**
  String get subTypeCottonPants;

  /// No description provided for @subTypeShorts.
  ///
  /// In en, this message translates to:
  /// **'Shorts'**
  String get subTypeShorts;

  /// No description provided for @subTypeSkirt.
  ///
  /// In en, this message translates to:
  /// **'Skirt'**
  String get subTypeSkirt;

  /// No description provided for @subTypeJogger.
  ///
  /// In en, this message translates to:
  /// **'Joggers'**
  String get subTypeJogger;

  /// No description provided for @subTypeLeggings.
  ///
  /// In en, this message translates to:
  /// **'Leggings'**
  String get subTypeLeggings;

  /// No description provided for @subTypeCoat.
  ///
  /// In en, this message translates to:
  /// **'Coat'**
  String get subTypeCoat;

  /// No description provided for @subTypePadding.
  ///
  /// In en, this message translates to:
  /// **'Puffer'**
  String get subTypePadding;

  /// No description provided for @subTypeJacket.
  ///
  /// In en, this message translates to:
  /// **'Jacket'**
  String get subTypeJacket;

  /// No description provided for @subTypeBlazer.
  ///
  /// In en, this message translates to:
  /// **'Blazer'**
  String get subTypeBlazer;

  /// No description provided for @subTypeJumper.
  ///
  /// In en, this message translates to:
  /// **'Casual jacket'**
  String get subTypeJumper;

  /// No description provided for @subTypeCardigan.
  ///
  /// In en, this message translates to:
  /// **'Cardigan'**
  String get subTypeCardigan;

  /// No description provided for @subTypeVest.
  ///
  /// In en, this message translates to:
  /// **'Vest'**
  String get subTypeVest;

  /// No description provided for @subTypeDress.
  ///
  /// In en, this message translates to:
  /// **'Dress'**
  String get subTypeDress;

  /// No description provided for @subTypeJumpsuit.
  ///
  /// In en, this message translates to:
  /// **'Jumpsuit'**
  String get subTypeJumpsuit;

  /// No description provided for @subTypeSneakers.
  ///
  /// In en, this message translates to:
  /// **'Sneakers'**
  String get subTypeSneakers;

  /// No description provided for @subTypeDressShoes.
  ///
  /// In en, this message translates to:
  /// **'Dress shoes'**
  String get subTypeDressShoes;

  /// No description provided for @subTypeBoots.
  ///
  /// In en, this message translates to:
  /// **'Boots'**
  String get subTypeBoots;

  /// No description provided for @subTypeSandals.
  ///
  /// In en, this message translates to:
  /// **'Sandals or slides'**
  String get subTypeSandals;

  /// No description provided for @subTypeLoafers.
  ///
  /// In en, this message translates to:
  /// **'Loafers'**
  String get subTypeLoafers;

  /// No description provided for @subTypeBackpack.
  ///
  /// In en, this message translates to:
  /// **'Backpack'**
  String get subTypeBackpack;

  /// No description provided for @subTypeShoulderBag.
  ///
  /// In en, this message translates to:
  /// **'Shoulder bag'**
  String get subTypeShoulderBag;

  /// No description provided for @subTypeToteBag.
  ///
  /// In en, this message translates to:
  /// **'Tote bag'**
  String get subTypeToteBag;

  /// No description provided for @subTypeCrossBag.
  ///
  /// In en, this message translates to:
  /// **'Crossbody bag'**
  String get subTypeCrossBag;

  /// No description provided for @subTypeClutch.
  ///
  /// In en, this message translates to:
  /// **'Clutch'**
  String get subTypeClutch;

  /// No description provided for @subTypeHat.
  ///
  /// In en, this message translates to:
  /// **'Hat'**
  String get subTypeHat;

  /// No description provided for @subTypeScarf.
  ///
  /// In en, this message translates to:
  /// **'Scarf'**
  String get subTypeScarf;

  /// No description provided for @subTypeBelt.
  ///
  /// In en, this message translates to:
  /// **'Belt'**
  String get subTypeBelt;

  /// No description provided for @subTypeGloves.
  ///
  /// In en, this message translates to:
  /// **'Gloves'**
  String get subTypeGloves;

  /// No description provided for @subTypeSocks.
  ///
  /// In en, this message translates to:
  /// **'Socks'**
  String get subTypeSocks;

  /// No description provided for @subTypeJewelry.
  ///
  /// In en, this message translates to:
  /// **'Jewelry'**
  String get subTypeJewelry;

  /// No description provided for @subTypeWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get subTypeWatch;

  /// No description provided for @subTypeEyewear.
  ///
  /// In en, this message translates to:
  /// **'Glasses or sunglasses'**
  String get subTypeEyewear;

  /// No description provided for @subTypeTie.
  ///
  /// In en, this message translates to:
  /// **'Tie'**
  String get subTypeTie;

  /// No description provided for @colorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get colorBlack;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorGray.
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get colorGray;

  /// No description provided for @colorIvory.
  ///
  /// In en, this message translates to:
  /// **'Ivory'**
  String get colorIvory;

  /// No description provided for @colorBeige.
  ///
  /// In en, this message translates to:
  /// **'Beige'**
  String get colorBeige;

  /// No description provided for @colorCamel.
  ///
  /// In en, this message translates to:
  /// **'Camel'**
  String get colorCamel;

  /// No description provided for @colorBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get colorBrown;

  /// No description provided for @colorNavy.
  ///
  /// In en, this message translates to:
  /// **'Navy'**
  String get colorNavy;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorSkyblue.
  ///
  /// In en, this message translates to:
  /// **'Light blue'**
  String get colorSkyblue;

  /// No description provided for @colorDenim.
  ///
  /// In en, this message translates to:
  /// **'Denim'**
  String get colorDenim;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorKhaki.
  ///
  /// In en, this message translates to:
  /// **'Khaki'**
  String get colorKhaki;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorBurgundy.
  ///
  /// In en, this message translates to:
  /// **'Burgundy'**
  String get colorBurgundy;

  /// No description provided for @colorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colorPink;

  /// No description provided for @colorPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get colorPurple;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// No description provided for @materialCotton.
  ///
  /// In en, this message translates to:
  /// **'Cotton'**
  String get materialCotton;

  /// No description provided for @materialWool.
  ///
  /// In en, this message translates to:
  /// **'Wool or knit'**
  String get materialWool;

  /// No description provided for @materialCashmere.
  ///
  /// In en, this message translates to:
  /// **'Cashmere'**
  String get materialCashmere;

  /// No description provided for @materialDenim.
  ///
  /// In en, this message translates to:
  /// **'Denim'**
  String get materialDenim;

  /// No description provided for @materialLeather.
  ///
  /// In en, this message translates to:
  /// **'Leather'**
  String get materialLeather;

  /// No description provided for @materialLinen.
  ///
  /// In en, this message translates to:
  /// **'Linen'**
  String get materialLinen;

  /// No description provided for @materialSilk.
  ///
  /// In en, this message translates to:
  /// **'Silk'**
  String get materialSilk;

  /// No description provided for @materialSynthetic.
  ///
  /// In en, this message translates to:
  /// **'Technical or synthetic'**
  String get materialSynthetic;

  /// No description provided for @patternSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get patternSolid;

  /// No description provided for @patternStripe.
  ///
  /// In en, this message translates to:
  /// **'Striped'**
  String get patternStripe;

  /// No description provided for @patternCheck.
  ///
  /// In en, this message translates to:
  /// **'Plaid or checked'**
  String get patternCheck;

  /// No description provided for @patternDot.
  ///
  /// In en, this message translates to:
  /// **'Polka dot'**
  String get patternDot;

  /// No description provided for @patternGraphic.
  ///
  /// In en, this message translates to:
  /// **'Graphic or logo'**
  String get patternGraphic;

  /// No description provided for @patternFloral.
  ///
  /// In en, this message translates to:
  /// **'Floral'**
  String get patternFloral;

  /// No description provided for @categoryOuter.
  ///
  /// In en, this message translates to:
  /// **'Outerwear'**
  String get categoryOuter;

  /// No description provided for @categoryTop.
  ///
  /// In en, this message translates to:
  /// **'Tops'**
  String get categoryTop;

  /// No description provided for @categoryBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottoms'**
  String get categoryBottom;

  /// No description provided for @categoryOnepiece.
  ///
  /// In en, this message translates to:
  /// **'Dresses'**
  String get categoryOnepiece;

  /// No description provided for @categoryShoes.
  ///
  /// In en, this message translates to:
  /// **'Shoes'**
  String get categoryShoes;

  /// No description provided for @categoryBag.
  ///
  /// In en, this message translates to:
  /// **'Bags'**
  String get categoryBag;

  /// No description provided for @categoryAccessory.
  ///
  /// In en, this message translates to:
  /// **'Accessories'**
  String get categoryAccessory;

  /// No description provided for @categoryActivewear.
  ///
  /// In en, this message translates to:
  /// **'Activewear'**
  String get categoryActivewear;

  /// No description provided for @categoryEtc.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryEtc;

  /// No description provided for @categoryUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get categoryUncategorized;

  /// No description provided for @bucketOthers.
  ///
  /// In en, this message translates to:
  /// **'Everything else'**
  String get bucketOthers;

  /// No description provided for @seasonSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring'**
  String get seasonSpring;

  /// No description provided for @seasonSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer'**
  String get seasonSummer;

  /// No description provided for @seasonAutumn.
  ///
  /// In en, this message translates to:
  /// **'Fall'**
  String get seasonAutumn;

  /// No description provided for @seasonWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter'**
  String get seasonWinter;

  /// No description provided for @archiveReasonNone.
  ///
  /// In en, this message translates to:
  /// **'No reason'**
  String get archiveReasonNone;

  /// No description provided for @archiveReasonSeasonal.
  ///
  /// In en, this message translates to:
  /// **'Out of season'**
  String get archiveReasonSeasonal;

  /// No description provided for @archiveReasonNoLongerOwned.
  ///
  /// In en, this message translates to:
  /// **'No longer own it'**
  String get archiveReasonNoLongerOwned;

  /// No description provided for @purposeSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get purposeSport;

  /// No description provided for @purposeDaily.
  ///
  /// In en, this message translates to:
  /// **'Everyday'**
  String get purposeDaily;

  /// No description provided for @purposeWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get purposeWork;

  /// No description provided for @purposeOuting.
  ///
  /// In en, this message translates to:
  /// **'Going out'**
  String get purposeOuting;

  /// No description provided for @purposeFormal.
  ///
  /// In en, this message translates to:
  /// **'Formal'**
  String get purposeFormal;

  /// No description provided for @purposeTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get purposeTravel;

  /// No description provided for @purposeHome.
  ///
  /// In en, this message translates to:
  /// **'At home'**
  String get purposeHome;

  /// No description provided for @careDryClean.
  ///
  /// In en, this message translates to:
  /// **'Dry clean'**
  String get careDryClean;

  /// No description provided for @careMachine.
  ///
  /// In en, this message translates to:
  /// **'Machine wash'**
  String get careMachine;

  /// No description provided for @careHandWash.
  ///
  /// In en, this message translates to:
  /// **'Hand wash'**
  String get careHandWash;

  /// No description provided for @careUnspecified.
  ///
  /// In en, this message translates to:
  /// **'Unspecified'**
  String get careUnspecified;

  /// No description provided for @washGroupHandCare.
  ///
  /// In en, this message translates to:
  /// **'Hand wash or dry clean'**
  String get washGroupHandCare;

  /// No description provided for @washGroupDenim.
  ///
  /// In en, this message translates to:
  /// **'Denim'**
  String get washGroupDenim;

  /// No description provided for @washGroupLight.
  ///
  /// In en, this message translates to:
  /// **'Whites and lights'**
  String get washGroupLight;

  /// No description provided for @washGroupDark.
  ///
  /// In en, this message translates to:
  /// **'Darks and colors'**
  String get washGroupDark;

  /// No description provided for @washGroupUnsorted.
  ///
  /// In en, this message translates to:
  /// **'No color set'**
  String get washGroupUnsorted;

  /// No description provided for @untitledItem.
  ///
  /// In en, this message translates to:
  /// **'Untitled item'**
  String get untitledItem;

  /// No description provided for @autoNameGenericItem.
  ///
  /// In en, this message translates to:
  /// **'item'**
  String get autoNameGenericItem;

  /// No description provided for @autoNameColorKind.
  ///
  /// In en, this message translates to:
  /// **'{color} {kind}'**
  String autoNameColorKind(String color, String kind);

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day ago} other{{n} days ago}}'**
  String daysAgo(int n);

  /// No description provided for @reminderLaundryTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to do laundry'**
  String get reminderLaundryTitle;

  /// No description provided for @reminderLaundryBody.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item is waiting to be washed.} other{{n} items are waiting to be washed.}}'**
  String reminderLaundryBody(int n);

  /// No description provided for @reminderWeeklyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your weekly wardrobe report'**
  String get reminderWeeklyTitle;

  /// No description provided for @reminderWeeklyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged this week yet. Start with what you\'re wearing today.'**
  String get reminderWeeklyEmptyBody;

  /// No description provided for @reminderWeeklyBody.
  ///
  /// In en, this message translates to:
  /// **'This week you wore {items, plural, one{1 item} other{{items} items}} and logged {wears, plural, one{1 wear} other{{wears} wears}}.'**
  String reminderWeeklyBody(int items, int wears);

  /// No description provided for @reminderUnwornTitle.
  ///
  /// In en, this message translates to:
  /// **'Clothes you haven\'t worn in a while'**
  String get reminderUnwornTitle;

  /// No description provided for @reminderUnwornBody.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 item hasn\'t} other{{n} items haven\'t}} been worn in over {days} days. Why not take a look?'**
  String reminderUnwornBody(int days, int n);

  /// No description provided for @filterOr.
  ///
  /// In en, this message translates to:
  /// **'{a} or {b}'**
  String filterOr(String a, String b);

  /// No description provided for @filterColors.
  ///
  /// In en, this message translates to:
  /// **'Color: {values}'**
  String filterColors(String values);

  /// No description provided for @filterSeasons.
  ///
  /// In en, this message translates to:
  /// **'Season: {values}'**
  String filterSeasons(String values);

  /// No description provided for @filterPurpose.
  ///
  /// In en, this message translates to:
  /// **'Occasion: {value}'**
  String filterPurpose(String value);

  /// No description provided for @filterTags.
  ///
  /// In en, this message translates to:
  /// **'Tags: {values}'**
  String filterTags(String values);

  /// No description provided for @filterQuery.
  ///
  /// In en, this message translates to:
  /// **'Search \"{query}\"'**
  String filterQuery(String query);

  /// No description provided for @iosCameraUsage.
  ///
  /// In en, this message translates to:
  /// **'Closetimo uses the camera to photograph your clothes and add them to your wardrobe. Photos are stored only on this device.'**
  String get iosCameraUsage;

  /// No description provided for @iosPhotoLibraryUsage.
  ///
  /// In en, this message translates to:
  /// **'Closetimo needs photo access so you can add pictures of your clothes to your wardrobe. The photos you choose are stored only on this device.'**
  String get iosPhotoLibraryUsage;

  /// No description provided for @nameKeywordsSubTypes.
  ///
  /// In en, this message translates to:
  /// **'tshirt=t-shirts,tshirts,tees,tee shirt;shirt=dress shirt,dress shirts,blouses,shirts,button-down,button-up;knit=jumper,pullover,sweaters,wool jumper,knit jumper,knitted jumper,turtleneck;sweatshirt=sweatshirts,crewneck sweatshirt;hoodie=hoodies,hooded sweatshirt;sleeveless=sleeveless,tank top,tank,camisole,cami;jeans=denim pants;slacks=dress pants,trousers,suit pants;cotton_pants=chinos,khakis,khaki pants;jogger=joggers,sweatpants,track pants;padding=puffer jacket,puffer coat,down jacket,down coat,parka;coat=overcoat,trench,peacoat;jacket=windbreaker;jumper=casual jackets,bomber,bomber jacket;vest=waistcoat,gilet;dress=dresses,sundress,gown;jumpsuit=overalls,romper;dress_shoes=dress shoes,dress shoe,oxfords,heels,pumps;sneakers=trainers,sneaker;boots=boot;sandals=sandal,slides,flip-flops,flip flops;loafers=loafer;backpack=rucksack;shoulder_bag=shoulder bag;tote_bag=tote bag;cross_bag=crossbody,crossbody bag,messenger bag,belt bag,fanny pack;clutch=clutch;hat=hat,cap,bucket hat;scarf=scarves,shawl;gloves=glove,mittens;socks=sock;jewelry=jewellery,necklace,ring,earrings,earring,bracelet;eyewear=glasses;tie=tie,bow tie;polo=polo shirts;blazer=suit,suits'**
  String get nameKeywordsSubTypes;

  /// No description provided for @nameKeywordsColors.
  ///
  /// In en, this message translates to:
  /// **'gray=charcoal;ivory=off-white,off white;beige=oatmeal;camel=tan;navy=navy blue,dark blue;blue=cobalt;skyblue=light blue,sky blue,baby blue;purple=lavender,lilac,violet;yellow=mustard;burgundy=wine,maroon'**
  String get nameKeywordsColors;

  /// No description provided for @nameKeywordsMaterials.
  ///
  /// In en, this message translates to:
  /// **'wool=merino,lambswool;leather=suede;silk=satin;synthetic=nylon,polyester,fleece,gore-tex,spandex'**
  String get nameKeywordsMaterials;

  /// No description provided for @nameKeywordsPatterns.
  ///
  /// In en, this message translates to:
  /// **'solid=solid;stripe=striped,stripes,pinstripe;check=checked,checkered,plaid,gingham,tartan;dot=polka dot,polka dots,dotted;graphic=graphic,logo;floral=flower,flowers'**
  String get nameKeywordsPatterns;

  /// No description provided for @laundryTip1.
  ///
  /// In en, this message translates to:
  /// **'Wash linen in cold water to protect its natural fibers.'**
  String get laundryTip1;

  /// No description provided for @laundryTip2.
  ///
  /// In en, this message translates to:
  /// **'Hand wash cashmere knits, then dry them flat in the shade.'**
  String get laundryTip2;

  /// No description provided for @laundryTip3.
  ///
  /// In en, this message translates to:
  /// **'Turn denim inside out and wash it cold to slow fading.'**
  String get laundryTip3;

  /// No description provided for @laundryTip4.
  ///
  /// In en, this message translates to:
  /// **'Hand washing with a mild detergent is safest for silk blouses.'**
  String get laundryTip4;

  /// No description provided for @laundryTip5.
  ///
  /// In en, this message translates to:
  /// **'Separate dark clothes by color and wash them on their own the first time.'**
  String get laundryTip5;

  /// No description provided for @laundryTip6.
  ///
  /// In en, this message translates to:
  /// **'Dry clean wool coats at the end of the season and store them somewhere airy.'**
  String get laundryTip6;

  /// No description provided for @laundryTip7.
  ///
  /// In en, this message translates to:
  /// **'Drying white T-shirts briefly in the sun can help keep them bright.'**
  String get laundryTip7;

  /// No description provided for @laundryTip8.
  ///
  /// In en, this message translates to:
  /// **'Wash heavy fabrics like towels and bedding separately to reduce friction.'**
  String get laundryTip8;

  /// No description provided for @laundryTip9.
  ///
  /// In en, this message translates to:
  /// **'Cutting the spin cycle by a minute is gentler on clothes and can help them last longer.'**
  String get laundryTip9;

  /// No description provided for @laundryTip10.
  ///
  /// In en, this message translates to:
  /// **'After a day out, air clothes for 30 minutes before putting them away to keep odors from settling in.'**
  String get laundryTip10;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'cs',
    'da',
    'de',
    'en',
    'es',
    'fi',
    'fr',
    'he',
    'it',
    'ja',
    'ko',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'sv',
    'tr',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'sv':
      return AppLocalizationsSv();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
