// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get itemDetailTitle => 'Parça detayı';

  @override
  String get editItemTitle => 'Parçayı düzenle';

  @override
  String get reminderChannelName => 'Gardırop hatırlatıcıları';

  @override
  String get reminderChannelDescription =>
      'Çamaşır, haftalık rapor ve giyilmeyen parça hatırlatıcıları';

  @override
  String get errorDataSafeRetry =>
      'Kayıtlı verileriniz güvende. Lütfen tekrar deneyin.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navWardrobe => 'Gardırop';

  @override
  String get navLaundry => 'Çamaşır';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String colorSwatchLabel(String color) {
    return 'Renk: $color';
  }

  @override
  String get cancel => 'İptal';

  @override
  String get statusClean => 'Temiz';

  @override
  String get statusNeedsWash => 'Yıkanmalı';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Geri';

  @override
  String get addItemAction => 'Parça ekle';

  @override
  String get wearDate => 'Giyme tarihi';

  @override
  String get ok => 'Tamam';

  @override
  String wearSheetTitle(String day) {
    return 'Giyme kaydı · $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Seçili $n parçayı aynı tarihe kaydedin.',
      one: 'Seçili parçayı bu tarihe kaydedin.',
    );
    return '$_temp0 Notu boş bırakabilirsiniz.';
  }

  @override
  String get wearSheetSingleHint =>
      'İsterseniz kısa bir not ekleyin ya da boş bırakın.';

  @override
  String get wearNoteExample => 'Örn. ofis toplantısı, biraz sıcaktı';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parçayı kaydet',
      one: '$n parçayı kaydet',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Kaydet';

  @override
  String get today => 'Bugün';

  @override
  String get yesterday => 'Dün';

  @override
  String get pickDate => 'Tarih seç';

  @override
  String get itemNotFound => 'Parça bulunamadı';

  @override
  String get photoLoadFailed =>
      'Fotoğraf yüklenemedi. Lütfen fotoğraf erişimini kontrol edin.';

  @override
  String get photoAddFailed => 'Fotoğraflar eklenemedi. Lütfen tekrar deneyin.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça eklendi.',
      one: '$n parça eklendi.',
    );
    return '$_temp0 Tek tek düzenlemek ister misiniz?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça eklendi.',
      one: '$n parça eklendi.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed fotoğraf eklenemedi',
      one: '$failed fotoğraf eklenemedi',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Kaydetmeden çıkılsın mı?';

  @override
  String get discardFormBody => 'Şimdiye kadar girdiğiniz bilgiler kaybolacak.';

  @override
  String get keepEditing => 'Düzenlemeye devam et';

  @override
  String get discard => 'Çık';

  @override
  String get editFailed =>
      'Değişiklikler kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get addFailed => 'Parça eklenemedi. Lütfen tekrar deneyin.';

  @override
  String get itemUpdated => 'Parça güncellendi';

  @override
  String get savedAddNext => 'Kaydedildi. Sıradaki parçayı ekleyin';

  @override
  String get itemAdded => 'Gardırobunuza eklendi';

  @override
  String get required => 'Zorunlu';

  @override
  String get nameOrPhotoHint => 'Ad veya fotoğraf yeterli';

  @override
  String autoNameHint(String name) {
    return 'Boş bırakırsanız “$name” adıyla kaydedilir';
  }

  @override
  String get editItemSubtitle => 'Parçayı düzenle';

  @override
  String get newItemSubtitle => 'Yeni parça';

  @override
  String get save => 'Kaydet';

  @override
  String get addMultiplePhotos => 'Toplu ekle';

  @override
  String get itemNameLabel => 'Ad';

  @override
  String get itemNameExample => 'Örn. bej yün kaban';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get optional => 'İsteğe bağlı';

  @override
  String get subTypeLabel => 'Tür';

  @override
  String get categoryHint =>
      'Henüz emin değil misiniz? Kategorisiz bırakabilirsiniz.';

  @override
  String get colorLabel => 'Renk';

  @override
  String get pickedFromPhoto => 'Fotoğraftan seçildi. Uymuyorsa değiştirin';

  @override
  String get colorLimitHint => 'En fazla 3. İlki ana renktir';

  @override
  String get seasonLabel => 'Mevsim';

  @override
  String get purposeLabel => 'Kullanım';

  @override
  String get brandLabel => 'Marka';

  @override
  String get brandExample => 'Örn. ZARA';

  @override
  String get materialLabel => 'Malzeme';

  @override
  String get patternLabel => 'Desen';

  @override
  String get tagLabel => 'Etiketler';

  @override
  String get tagNote => 'Yer, ortam, ne isterseniz';

  @override
  String get washCycleLabel => 'Yıkama sıklığı';

  @override
  String get washCycleOnHint =>
      'Bu sayıda giyildikten sonra “Yıkanmalı” olarak işaretlenir.';

  @override
  String get washCycleOffHint =>
      'Yıkanması gerektiğinde çamaşır sepetine kendiniz ekleyin.';

  @override
  String get careMethodLabel => 'Yıkama yöntemi';

  @override
  String get careMethodHint =>
      'Her zaman giysinin bakım etiketine uyun. Emin değilseniz belirtilmemiş olarak bırakın.';

  @override
  String get purchaseDate => 'Satın alma tarihi';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get addItemSubmit => 'Parçayı ekle';

  @override
  String get saveAndAddNext => 'Kaydet ve yenisini ekle';

  @override
  String get moreInfoOptional => 'Diğer bilgiler (isteğe bağlı)';

  @override
  String get moreInfoSummary =>
      'Marka · Malzeme · Desen · Etiketler · Yıkama sıklığı · Yıkama yöntemi · Satın alma tarihi';

  @override
  String get trackByWears => 'Giyme sayısına göre takip et';

  @override
  String get pickPurchaseDate => 'Satın alma tarihini seç';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Fotoğraflar hazırlanıyor… $done / $total';
  }

  @override
  String get sortingPhotosHint => 'Arka planlar siliniyor, renkler seçiliyor';

  @override
  String get saveFailed => 'Kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça düzenlendi',
      one: '$n parça düzenlendi',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Parçaları düzenle';

  @override
  String get later => 'Daha sonra';

  @override
  String get saveAndFinish => 'Kaydet ve bitir';

  @override
  String get saveAndNext => 'Kaydet ve ilerle';

  @override
  String get nothingToSort => 'Düzenlenecek parça yok';

  @override
  String get goBackButton => 'Geri dön';

  @override
  String get allSeasons => 'Dört mevsim';

  @override
  String suggestedSeasons(String seasons) {
    return 'Öneri: $seasons';
  }

  @override
  String get takePhoto => 'Fotoğraf çek';

  @override
  String get chooseFromAlbum => 'Albümden seç';

  @override
  String get useOriginalPhoto => 'Orijinal fotoğrafı kullan';

  @override
  String get useOriginalPhotoHint =>
      'Fotoğrafı çekildiği gibi, arka planıyla gösterir';

  @override
  String get removePhoto => 'Fotoğrafı kaldır';

  @override
  String get changeItemPhoto => 'Parça fotoğrafını değiştir';

  @override
  String get addItemPhoto => 'Parça fotoğrafı ekle';

  @override
  String get addPhotoHint => 'Fotoğraf ekleyin, renkleri biz seçelim';

  @override
  String get analyzingPhoto => 'Fotoğraf analiz ediliyor…';

  @override
  String removeTagLabel(String tag) {
    return 'Etiketi kaldır: $tag';
  }

  @override
  String get tagExample => 'Örn. siyah, yaz';

  @override
  String get addTag => 'Etiket ekle';

  @override
  String attachTagLabel(String tag) {
    return 'Etiketi ekle: $tag';
  }

  @override
  String get wearCount => 'Giyme sayısı';

  @override
  String get decreaseWearCount => 'Giyme sayısını azalt';

  @override
  String get increaseWearCount => 'Giyme sayısını artır';

  @override
  String itemUnarchived(String name) {
    return 'Gardıroba geri alındı: $name';
  }

  @override
  String get unarchiveFailed =>
      'Gardıroba geri alınamadı. Lütfen tekrar deneyin.';

  @override
  String get archiveTitle => 'Arşiv';

  @override
  String get archiveLoadFailed => 'Arşiv yüklenemedi';

  @override
  String get archiveIntro =>
      'Arşivlenen parçalar gardıropta, ana sayfa istatistiklerinde ve çamaşır sepetinde görünmez.\nGiyme ve yıkama geçmişi korunur.';

  @override
  String get archiveEmpty => 'Arşivlenmiş parça yok';

  @override
  String archivedOn(String date) {
    return 'Arşivlendi: $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Toplam $n kez giyildi',
      one: 'Toplam $n kez giyildi',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Ayrıntıları gör: $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Gardıroba geri al: $name';
  }

  @override
  String get unarchiveShort => 'Gardıroba al';

  @override
  String get homeLoadFailed => 'Gardırobunuz yüklenemedi';

  @override
  String homeGreeting(String greeting) {
    return '$greeting, küratör';
  }

  @override
  String get todaysWardrobe => 'Bugünün gardırobu';

  @override
  String get laundryLoadFailed => 'Çamaşır sepeti yüklenemedi';

  @override
  String get laundryBasket => 'Çamaşır sepeti';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça bekliyor',
      one: '$n parça bekliyor',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    return '+$n parça daha';
  }

  @override
  String get openLaundry => 'Çamaşıra git ›';

  @override
  String expertTip(String tip) {
    return 'Uzman ipucu: $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Sepetiniz boş. Gardırobunuzdaki parçalara uzun basarak ya da parça ekranında “Çamaşır sepeti” düğmesine dokunarak yıkanacakları burada toplayabilirsiniz.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Düzenlenecek $n parça',
      one: 'Düzenlenecek $n parça',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint => 'Kategori, renk ve mevsim seçmek için dokunun';

  @override
  String get statTotal => 'Tüm parçalar';

  @override
  String get statClean => 'Temiz parçalar';

  @override
  String get statNeedsCare => 'Yıkanacak';

  @override
  String get logWearFailed => 'Giyme kaydı eklenemedi. Lütfen tekrar deneyin.';

  @override
  String get noLoggableItems => 'Kaydedilecek parça yok';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça kaydedildi',
      one: '$n parça kaydedildi',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Geri al';

  @override
  String get wearLogUndone => 'Giyme kaydı geri alındı';

  @override
  String get itemsLoadFailed => 'Parçalarınız yüklenemedi';

  @override
  String get todayWearTitle => 'Bugün giyilenler';

  @override
  String get todayWearEmptyHint =>
      'Kıyafetlerinizi ekleyin, giydiklerinizi buradan kaydedin.';

  @override
  String get todayWearHint =>
      'Giydiklerinize dokunun, hepsini tek seferde kaydedin.';

  @override
  String get addFirstItem => 'İlk parçanızı ekleyin';

  @override
  String get logging => 'Kaydediliyor…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bugün için $n parça kaydet',
      one: 'Bugün için $n parça kaydet',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Tarih ve not';

  @override
  String selectItemLabel(String name) {
    return 'Seç: $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Giyme kaydı eklendi · $day';
  }

  @override
  String get undoWearFailed =>
      'Giyme kaydı geri alınamadı. Lütfen tekrar deneyin.';

  @override
  String get changeWearDateFailed =>
      'Tarih değiştirilemedi. Lütfen tekrar deneyin.';

  @override
  String wearDateChanged(String date) {
    return 'Yeni giyme tarihi: $date';
  }

  @override
  String get changeBasketFailed =>
      'Çamaşır sepeti güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get removedFromBasket => 'Çamaşır sepetinden çıkarıldı';

  @override
  String get addedToBasket => 'Çamaşır sepetine eklendi';

  @override
  String get editNoteFailed => 'Not düzenlenemedi. Lütfen tekrar deneyin.';

  @override
  String get noteEdited => 'Not güncellendi';

  @override
  String get deleteWearFailed =>
      'Giyme kaydı silinemedi. Lütfen tekrar deneyin.';

  @override
  String get wearDeleted => 'Giyme kaydı silindi';

  @override
  String get archiveFailed => 'Parça arşivlenemedi. Lütfen tekrar deneyin.';

  @override
  String get itemArchived => 'Arşive taşındı. Geçmişi korunuyor';

  @override
  String get itemBackInWardrobe => 'Gardırobunuza geri alındı';

  @override
  String get deleteItemFailed => 'Parça silinemedi. Lütfen tekrar deneyin.';

  @override
  String get itemDeleted => 'Parça gardırobunuzdan silindi';

  @override
  String get itemLoadFailed => 'Parça yüklenemedi';

  @override
  String get menuEdit => 'Düzenle';

  @override
  String get menuUnarchive => 'Gardıroba geri al';

  @override
  String get menuArchive => 'Arşivle';

  @override
  String get menuDelete => 'Sil';

  @override
  String get logWear => 'Giyildi olarak kaydet';

  @override
  String get logWearShort => 'Giyildi olarak kaydet';

  @override
  String get removeFromBasketShort => 'Çamaşırdan çıkar';

  @override
  String get wearHistory => 'Giyme geçmişi';

  @override
  String get archivedStatus => 'Arşivde';

  @override
  String get archivedNotice =>
      'Gardıropta, ana sayfa istatistiklerinde ve çamaşır sepetinde görünmez. Giyme ve yıkama geçmişi korunur.';

  @override
  String get archiveDialogTitle => 'Bu parça arşivlensin mi?';

  @override
  String get archiveDialogBody =>
      'Gardıropta, ana sayfa istatistiklerinde ve çamaşır sepetinde görünmeyecek.\nFotoğrafı, giyme ve yıkama geçmişi korunur.\nİstediğiniz zaman arşivden geri alabilirsiniz.';

  @override
  String get archiveReasonOptional => 'Neden (isteğe bağlı)';

  @override
  String get archiveConfirm => 'Arşivle';

  @override
  String get deleteWearTitle => 'Bu giyme kaydı silinsin mi?';

  @override
  String get deleteWearBody =>
      'Parçanın giyme sayısı ve durumu da güncellenir. Bu işlem geri alınamaz.';

  @override
  String get delete => 'Sil';

  @override
  String get deleteItemTitle => 'Bu parça silinsin mi?';

  @override
  String get deleteItemBody =>
      'Fotoğrafı ile tüm giyme ve yıkama geçmişi silinecek.\nBu işlem geri alınamaz.\nGeçmişi saklamak için “Arşivle” seçeneğini kullanın.';

  @override
  String get editNote => 'Notu düzenle';

  @override
  String get editNoteSubtitle =>
      'Yalnızca bu kaydın notu değişir. Sayılar ve durum aynı kalır.';

  @override
  String get editNoteExample => 'Örn. açık hava etkinliği, biraz sıcaktı';

  @override
  String get noPhotoHint => 'Fotoğraf yok · Düzenle’den ekleyebilirsiniz';

  @override
  String get editDate => 'Tarihi düzenle';

  @override
  String get deleteLog => 'Kaydı sil';

  @override
  String get historyLoadFailed => 'Giyme geçmişi yüklenemedi';

  @override
  String get historyEmpty => 'Henüz kayıt yok.';

  @override
  String get eventWashed => 'Yıkandı';

  @override
  String get wearLog => 'Giyildi';

  @override
  String get manageLog => 'Kaydı yönet';

  @override
  String get wearsSinceWash => 'Yıkama sonrası giyme';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Hedef: $n kez giyince yıka',
      one: '• Hedef: $n kez giyince yıka',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Toplam giyme';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Son yıkama';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça yıkandı',
      one: '$n parça yıkandı',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Parçalar yıkandı olarak işaretlenemedi. Lütfen tekrar deneyin.';

  @override
  String get laundryIntro =>
      'Sepete eklediğiniz veya yıkanması gereken parçalar.\nRenk ve yıkama yöntemine göre yıkayın, bitince yıkandı olarak işaretleyin.';

  @override
  String get washing => 'Yıkandı olarak işaretleniyor…';

  @override
  String get markSelectedWashed => 'Seçilenleri yıkandı olarak işaretle';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Yıkanacak $n parça',
      one: 'Yıkanacak $n parça',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Seçimi temizle';

  @override
  String get selectAll => 'Tümünü seç';

  @override
  String get laundryEmpty => 'Yıkanacak parça yok.';

  @override
  String get clearGroup => 'Grup seçimini kaldır';

  @override
  String get selectGroup => 'Grubu seç';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Ayrıntıları gör: $name, $category · $care, giyme: $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo yedeği';

  @override
  String get backupCreating => 'Yedek dosyası oluşturuluyor';

  @override
  String get backupFailed => 'Yedeklenemedi';

  @override
  String get backupExportFailed => 'Yedek dosyası dışa aktarılamadı';

  @override
  String get backupCanceled => 'Yedekleme iptal edildi';

  @override
  String get backupExported => 'Yedek dosyası dışa aktarıldı';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotoğraf bulunamadı',
      one: '$n fotoğraf bulunamadı',
    );
    return 'Yedek dosyası dışa aktarıldı · $_temp0';
  }

  @override
  String get restoreCanceled => 'Geri yükleme iptal edildi';

  @override
  String get backupChecking => 'Yedek dosyası kontrol ediliyor';

  @override
  String get restoreUnavailable => 'Geri yüklenemiyor';

  @override
  String get restoring => 'Geri yükleniyor';

  @override
  String get restoreFailed => 'Geri yüklenemedi';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items parça',
      one: '$items parça',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs kayıt',
      one: '$logs kayıt',
    );
    return 'Yedek geri yüklendi · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Yedek dosyası okunamıyor.\nHasarlı olabilir veya bir Closetimo yedeği olmayabilir.';

  @override
  String get backupErrorNewer =>
      'Bu yedek, uygulamanın daha yeni bir sürümüyle oluşturulmuş.\nUygulamayı güncelleyip tekrar deneyin.';

  @override
  String get backupErrorVersion => 'Bu yedek biçimi desteklenmiyor.';

  @override
  String get backupErrorStorage =>
      'Yeterli depolama alanı yok.\nBiraz yer açıp tekrar deneyin.';

  @override
  String get backupErrorIo =>
      'Dosya işlenemedi.\nLütfen daha sonra tekrar deneyin.';

  @override
  String get backupErrorUnknown =>
      'Bir sorun oluştu.\nLütfen daha sonra tekrar deneyin.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nMevcut verileriniz değişmedi.';
  }

  @override
  String get restoreDialogTitle => 'Yedekten geri yüklensin mi?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Yedek: $created\nParça: $items · Kayıt: $logs · Fotoğraf: $photos\n\nMevcut gardırobunuz (parça: $currentItems · kayıt: $currentLogs)\ntamamen silinecek ve yerine yedek yüklenecek.\nBu işlem geri alınamaz.';
  }

  @override
  String get restore => 'Geri yükle';

  @override
  String get browserOpenFailed =>
      'Tarayıcı açılamadı. Lütfen daha sonra tekrar deneyin.';

  @override
  String get settingsLoadFailed => 'Ayarlar yüklenemedi';

  @override
  String get settingsIntro => 'Uygulamayı kendinize göre ayarlayın.';

  @override
  String get manageItemsSection => 'Parça yönetimi';

  @override
  String get manageTags => 'Etiketleri yönet';

  @override
  String get dataSection => 'Veriler';

  @override
  String get dataSectionCaption =>
      'Yedek dosyaları yalnızca seçtiğiniz yere (Dosyalar, iCloud Drive, Google Drive vb.) kaydedilir. Parça fotoğraflarınızı ve geçmişinizi içerir.';

  @override
  String get backupData => 'Verileri yedekle';

  @override
  String get restoreFromBackup => 'Yedekten geri yükle';

  @override
  String get otherSection => 'Diğer';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get appInfo => 'Uygulama sürümü';

  @override
  String get photoAnalysisSection => 'Fotoğraf analizi';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Fotoğraflar yalnızca bu cihazda analiz edilir ve cihazdan asla çıkmaz. Google ML Kit, tanılama bilgilerini (cihaz modeli ve performans ölçümleri gibi) Google’a gönderebilir. Sonuçlar yalnızca öneridir, istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get photoAnalysisCaption =>
      'Fotoğraflar yalnızca bu cihazda analiz edilir ve hiçbir yere gönderilmez. Sonuçlar yalnızca öneridir, istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get suggestPhotoColors => 'Fotoğraflardan renk öner';

  @override
  String get alwaysOn => 'Her zaman açık';

  @override
  String get autoRemoveBackground => 'Fotoğraf arka planını kaldır';

  @override
  String get onDeviceAi => 'Cihazda ayrıntılı yapay zekâ analizi';

  @override
  String get onDeviceAiPreparing =>
      'Cihazda ayrıntılı yapay zekâ analizi (model hazırlanıyor)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Kullanmak için Apple Intelligence’ı açın';

  @override
  String get curatorInitial => 'K';

  @override
  String get curatorName => 'Küratör';

  @override
  String get curatorSinceToday => 'Yolculuğunuz bugün başlıyor';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aydır küratör',
      one: '$n aydır küratör',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Hatırlatıcı değiştirilemedi. Lütfen tekrar deneyin.';

  @override
  String get notificationsDeniedTitle => 'Bildirimler kapalı';

  @override
  String get notificationsDeniedBody =>
      'Telefonunuzun ayarlarından Closetimo bildirimlerine izin verin, sonra bunu tekrar açın.';

  @override
  String get close => 'Kapat';

  @override
  String get openSettings => 'Ayarları aç';

  @override
  String get openSettingsFailed => 'Telefon ayarları açılamadı.';

  @override
  String get remindersSection => 'Hatırlatıcılar';

  @override
  String get remindersCaption =>
      'Yalnızca bu cihazda, internet kullanmadan planlanır.';

  @override
  String get laundryReminder => 'Çamaşır hatırlatıcısı';

  @override
  String get laundryReminderDescription => 'Yıkanacak parçalar olduğunda';

  @override
  String get weeklyReport => 'Haftalık gardırop raporu';

  @override
  String get weeklyReportDescription => 'Her pazar, o hafta giydikleriniz';

  @override
  String get unwornReminder => 'Giyilmeyen parçalar';

  @override
  String unwornReminderDescription(int days) {
    return 'Her ayın ilk cumartesi günü, $days günden uzun süredir giyilmeyen parçalar';
  }

  @override
  String get reminderTime => 'Hatırlatma saati';

  @override
  String get reminderTimeHint =>
      'Açık olan tüm hatırlatıcılar bu saatte gönderilir.';

  @override
  String get mergeTagsTitle => 'Etiketler birleştirilsin mi?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '“$from” ($fromCount) etiketi, “$to” ($toCount) etiketine aktarılacak. İki etiketi de olan parçalarda yalnızca “$to” kalır.';
  }

  @override
  String get merge => 'Birleştir';

  @override
  String get changeTagFailed =>
      'Etiket değiştirilemedi. Lütfen tekrar deneyin.';

  @override
  String tagMerged(String tag) {
    return 'Etiketler birleştirildi: “$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return 'Etiketin yeni adı: “$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return '“$tag” etiketi silinsin mi?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Etiket $n parçadan kaldırılacak.',
      one: 'Etiket $n parçadan kaldırılacak.',
    );
    return '$_temp0 Kıyafetler ve giyme geçmişi korunur.';
  }

  @override
  String get deleteTagConfirm => 'Sil';

  @override
  String get deleteTagFailed => 'Etiket silinemedi. Lütfen tekrar deneyin.';

  @override
  String tagDeleted(String tag) {
    return '“$tag” etiketi silindi';
  }

  @override
  String get tagsLoadFailed => 'Etiketler yüklenemedi';

  @override
  String get tagManageIntro =>
      'Bir etiketi yeniden adlandırınca onu taşıyan tüm parçalar güncellenir. Var olan bir ad kullanırsanız iki etiket birleşir. Etiket silinse de kıyafetleriniz ve giyme geçmişiniz korunur.';

  @override
  String get tagsEmpty =>
      'Henüz etiket yok.\nBir parçayı düzenlerken ya da gardıropta birden fazla parça seçerek ekleyebilirsiniz.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça',
      one: '$n parça',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Yeniden adlandır: “$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Sil: “$tag”';
  }

  @override
  String get renameTagTitle => 'Etiketi yeniden adlandır';

  @override
  String get newName => 'Yeni ad';

  @override
  String get change => 'Değiştir';

  @override
  String bucketAll(String bucket) {
    return 'Tümü: $bucket';
  }

  @override
  String get readyToWear => 'Giymeye hazır';

  @override
  String seasonItems(String season) {
    return 'Mevsim: $season';
  }

  @override
  String get all => 'Tümü';

  @override
  String get noTagToRemove => 'Bu parçaların hiçbirinde bu etiket yoktu';

  @override
  String get tagAlreadyAttached => 'Tüm parçalarda zaten var';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parçadan',
      one: '$n parçadan',
    );
    return '$tag etiketi $_temp0 kaldırıldı';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parçaya',
      one: '$n parçaya',
    );
    return '$tag etiketi $_temp0 eklendi';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parçanın etiketlerini düzenle',
      one: '$n parçanın etiketlerini düzenle',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Eklenecek etiketler';

  @override
  String get newTagHint => 'Yeni etiket (örn. siyah, yaz)';

  @override
  String get attach => 'Ekle';

  @override
  String get attachExistingTags => 'Kullandığınız bir etiketi ekleyin';

  @override
  String get detachFromSelected => 'Seçili parçalardan kaldır';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça',
      one: '$n parça',
    );
    return 'Etiketi kaldır: $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Etiket kaldırılsa da kıyafetleriniz ve giyme geçmişiniz korunur.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça işleniyor…',
      one: '$n parça işleniyor…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seçili',
      one: '$n seçili',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtre: $summary';
  }

  @override
  String get resetSelection => 'Sıfırla';

  @override
  String get exitSelection => 'Seçimden çık';

  @override
  String get actionFailed => 'İşlem tamamlanamadı. Lütfen tekrar deneyin.';

  @override
  String get logWearFailedKeepSelection =>
      'Giyme kaydı eklenemedi. Seçiminiz değişmedi.';

  @override
  String skippedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça atlandı',
      one: '$n parça atlandı',
    );
    return ' ($_temp0)';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça kaydedildi',
      one: '$n parça kaydedildi',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Çamaşır sepetine eklenemedi. Lütfen tekrar deneyin.';

  @override
  String get allInBasketAlready => 'Hepsi zaten çamaşır sepetinde';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça çamaşır sepetine eklendi',
      one: '$n parça çamaşır sepetine eklendi',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Eşleşen parça yok.';

  @override
  String get wardrobeEmpty =>
      'Henüz parça yok.\nİlk parçanızı eklemek için üstteki + düğmesine dokunun.';

  @override
  String get myWardrobe => 'Gardırobum';

  @override
  String get wardrobeIntro =>
      'Temizlik durumuna ve giyme sıklığına göre düzenlenmiş koleksiyonunuz.';

  @override
  String get wardrobeLoadFailed => 'Gardırobunuz yüklenemedi';

  @override
  String get addToBasketShort => 'Çamaşıra ekle';

  @override
  String get detailFilter => 'Filtreler';

  @override
  String get detailFilterHint =>
      'Kullandığınız her satırda seçilen değerlerden en az birine uyan parçalar gösterilir.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parçayı göster',
      one: '$n parçayı göster',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sonuç',
      one: '$n sonuç',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Filtreleri sıfırla';

  @override
  String get todayWearLogged => 'Bugün için giyme kaydı eklendi';

  @override
  String quickActionsLabel(String name) {
    return 'Hızlı işlemler: $name';
  }

  @override
  String get removeFromBasket => 'Çamaşır sepetinden çıkar';

  @override
  String get addToBasket => 'Çamaşır sepetine ekle';

  @override
  String get findByTag => 'Etikete göre bul';

  @override
  String get findByTagHint =>
      'Seçilen etiketlerden herhangi birini taşıyan parçaları gösterir. Kategori ve kullanım filtreleriyle birlikte çalışır.';

  @override
  String get showAll => 'Tümünü göster';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n etiketi uygula',
      one: '$n etiketi uygula',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtreler, $n uygulandı',
      one: 'Filtreler, $n uygulandı',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Mevsimi “$season” olan veya mevsimi belirtilmemiş parçalar.';
  }

  @override
  String get readyFilterHint =>
      'Yıkama zamanı gelmemiş ve çamaşır sepetinde olmayan parçalar. Bu bilgi kayıtlarınıza dayanır, gerçek durumu kendiniz kontrol edin.';

  @override
  String get searchHint => 'Ad, renk, marka, etiket ara';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String tagFilterSingle(String tag) {
    return 'Etiket: $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n etiket',
      one: '$n etiket',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'Durum';

  @override
  String get sortRecentShort => 'Son giyilen';

  @override
  String get sortMostWornShort => 'En çok giyilen';

  @override
  String get sortStatus => 'Sırala: Durum (önce temizler)';

  @override
  String get sortRecent => 'Sırala: Son giyilen';

  @override
  String get sortMostWorn => 'Sırala: En çok giyilen';

  @override
  String get sortPicker => 'Sıralama ölçütü seç';

  @override
  String sortLabel(String sort) {
    return 'Sırala: $sort';
  }

  @override
  String initFailed(String error) {
    return 'Uygulama başlatılamadı.\n$error';
  }

  @override
  String get subTypeTshirt => 'Tişört';

  @override
  String get subTypeShirt => 'Gömlek veya bluz';

  @override
  String get subTypeKnit => 'Triko';

  @override
  String get subTypeSweatshirt => 'Sweatshirt';

  @override
  String get subTypeHoodie => 'Kapüşonlu';

  @override
  String get subTypeSleeveless => 'Kolsuz üst';

  @override
  String get subTypePolo => 'Polo tişört';

  @override
  String get subTypeJeans => 'Kot pantolon';

  @override
  String get subTypeSlacks => 'Kumaş pantolon';

  @override
  String get subTypeCottonPants => 'Chino pantolon';

  @override
  String get subTypeShorts => 'Şort';

  @override
  String get subTypeSkirt => 'Etek';

  @override
  String get subTypeJogger => 'Eşofman altı';

  @override
  String get subTypeLeggings => 'Tayt';

  @override
  String get subTypeCoat => 'Kaban';

  @override
  String get subTypePadding => 'Şişme mont';

  @override
  String get subTypeJacket => 'Ceket';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Mont';

  @override
  String get subTypeCardigan => 'Hırka';

  @override
  String get subTypeVest => 'Yelek';

  @override
  String get subTypeDress => 'Elbise';

  @override
  String get subTypeJumpsuit => 'Tulum';

  @override
  String get subTypeSneakers => 'Spor ayakkabı';

  @override
  String get subTypeDressShoes => 'Klasik ayakkabı';

  @override
  String get subTypeBoots => 'Bot veya çizme';

  @override
  String get subTypeSandals => 'Sandalet veya terlik';

  @override
  String get subTypeLoafers => 'Loafer';

  @override
  String get subTypeBackpack => 'Sırt çantası';

  @override
  String get subTypeShoulderBag => 'Omuz çantası';

  @override
  String get subTypeToteBag => 'Tote çanta';

  @override
  String get subTypeCrossBag => 'Çapraz çanta';

  @override
  String get subTypeClutch => 'Clutch';

  @override
  String get subTypeHat => 'Şapka';

  @override
  String get subTypeScarf => 'Atkı veya eşarp';

  @override
  String get subTypeBelt => 'Kemer';

  @override
  String get subTypeGloves => 'Eldiven';

  @override
  String get subTypeSocks => 'Çorap';

  @override
  String get subTypeJewelry => 'Takı';

  @override
  String get subTypeWatch => 'Saat';

  @override
  String get subTypeEyewear => 'Gözlük';

  @override
  String get subTypeTie => 'Kravat';

  @override
  String get colorBlack => 'Siyah';

  @override
  String get colorWhite => 'Beyaz';

  @override
  String get colorGray => 'Gri';

  @override
  String get colorIvory => 'Fildişi';

  @override
  String get colorBeige => 'Bej';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Kahverengi';

  @override
  String get colorNavy => 'Lacivert';

  @override
  String get colorBlue => 'Mavi';

  @override
  String get colorSkyblue => 'Açık mavi';

  @override
  String get colorDenim => 'Kot mavisi';

  @override
  String get colorGreen => 'Yeşil';

  @override
  String get colorKhaki => 'Haki';

  @override
  String get colorRed => 'Kırmızı';

  @override
  String get colorBurgundy => 'Bordo';

  @override
  String get colorPink => 'Pembe';

  @override
  String get colorPurple => 'Mor';

  @override
  String get colorYellow => 'Sarı';

  @override
  String get colorOrange => 'Turuncu';

  @override
  String get materialCotton => 'Pamuk';

  @override
  String get materialWool => 'Yün veya triko';

  @override
  String get materialCashmere => 'Kaşmir';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Deri';

  @override
  String get materialLinen => 'Keten';

  @override
  String get materialSilk => 'İpek';

  @override
  String get materialSynthetic => 'Teknik veya sentetik';

  @override
  String get patternSolid => 'Düz';

  @override
  String get patternStripe => 'Çizgili';

  @override
  String get patternCheck => 'Ekose';

  @override
  String get patternDot => 'Puantiyeli';

  @override
  String get patternGraphic => 'Baskı veya logo';

  @override
  String get patternFloral => 'Çiçekli';

  @override
  String get categoryOuter => 'Dış giyim';

  @override
  String get categoryTop => 'Üst giyim';

  @override
  String get categoryBottom => 'Alt giyim';

  @override
  String get categoryOnepiece => 'Elbise ve tulum';

  @override
  String get categoryShoes => 'Ayakkabı';

  @override
  String get categoryBag => 'Çanta';

  @override
  String get categoryAccessory => 'Aksesuar';

  @override
  String get categoryActivewear => 'Spor giyim';

  @override
  String get categoryEtc => 'Diğer';

  @override
  String get categoryUncategorized => 'Kategorisiz';

  @override
  String get bucketOthers => 'Geri kalanlar';

  @override
  String get seasonSpring => 'İlkbahar';

  @override
  String get seasonSummer => 'Yaz';

  @override
  String get seasonAutumn => 'Sonbahar';

  @override
  String get seasonWinter => 'Kış';

  @override
  String get archiveReasonNone => 'Neden belirtilmedi';

  @override
  String get archiveReasonSeasonal => 'Mevsimi değil';

  @override
  String get archiveReasonNoLongerOwned => 'Artık bende değil';

  @override
  String get purposeSport => 'Spor';

  @override
  String get purposeDaily => 'Günlük';

  @override
  String get purposeWork => 'İş';

  @override
  String get purposeOuting => 'Gezme';

  @override
  String get purposeFormal => 'Resmî';

  @override
  String get purposeTravel => 'Seyahat';

  @override
  String get purposeHome => 'Ev giyimi';

  @override
  String get careDryClean => 'Kuru temizleme';

  @override
  String get careMachine => 'Makinede yıkama';

  @override
  String get careHandWash => 'Elde yıkama';

  @override
  String get careUnspecified => 'Belirtilmemiş';

  @override
  String get washGroupHandCare => 'Elde yıkama veya kuru temizleme';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Beyazlar ve açık renkler';

  @override
  String get washGroupDark => 'Koyular ve renkliler';

  @override
  String get washGroupUnsorted => 'Rengi belirtilmemiş';

  @override
  String get untitledItem => 'Adsız parça';

  @override
  String get autoNameGenericItem => 'parça';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$color $kind';
  }

  @override
  String get greetingMorning => 'Günaydın';

  @override
  String get greetingAfternoon => 'İyi günler';

  @override
  String get greetingEvening => 'İyi akşamlar';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün önce',
      one: '$n gün önce',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'Çamaşır zamanı';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça yıkanmayı bekliyor.',
      one: '$n parça yıkanmayı bekliyor.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Haftalık gardırop raporunuz';

  @override
  String get reminderWeeklyEmptyBody =>
      'Bu hafta henüz kayıt yok. Bugün giydiklerinizle başlayın.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Bu hafta giyilen parça: $items, toplam giyme: $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Bazı kıyafetler sizi özledi';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parça',
      one: '$n parça',
    );
    return '$_temp0 $days günden uzun süredir giyilmedi. Bir göz atmaya ne dersiniz?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a veya $b';
  }

  @override
  String filterColors(String values) {
    return 'Renk: $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Mevsim: $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Kullanım: $value';
  }

  @override
  String filterTags(String values) {
    return 'Etiketler: $values';
  }

  @override
  String filterQuery(String query) {
    return 'Arama: “$query”';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo, kıyafetlerinizin fotoğrafını çekip gardırobunuza eklemek için kamerayı kullanır. Fotoğraflar yalnızca bu cihazda saklanır.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo, kıyafetlerinizin fotoğraflarını gardırobunuza ekleyebilmeniz için fotoğraf erişimine ihtiyaç duyar. Seçtiğiniz fotoğraflar yalnızca bu cihazda saklanır.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=tişört,tişörtler,tişörtü,tisort,tshirt,t-shirt;shirt=gömlek,gömlekler,gömleği,gomlek,bluz,bluzlar,bluzu,tunik;knit=kazak,kazaklar,kazağı,triko,trikolar,balıkçı yaka,boğazlı kazak,süveter;sweatshirt=sweatshirt,sweat,svetşört;hoodie=kapüşonlu,kapşonlu,hoodie,kapüşonlu sweatshirt,kapşonlu sweatshirt;sleeveless=atlet,askılı,kolsuz,askılı bluz,kolsuz bluz,kolsuz tişört,crop;polo=polo,polo tişört,polo yaka,polo yaka tişört,lakost;jeans=kot pantolon,kot,kotlar,jean,jean pantolon,kot pantolonu;slacks=kumaş pantolon,klasik pantolon,takım pantolonu,pantolon,pantolonu;cotton_pants=chino,chino pantolon,çino,keten pantolon,pamuklu pantolon,kanvas pantolon,gabardin pantolon;shorts=şort,şortlar,şortu,kot şort,bermuda,kapri;skirt=etek,etekler,eteği,mini etek,kot etek;jogger=eşofman,eşofman altı,eşofmanlar,jogger,jogger pantolon;leggings=tayt,taytlar,taytı;coat=kaban,kabanlar,palto,paltolar,trençkot,trenç,pardösü,manto;padding=şişme mont,puffer,puffer mont,şişme,kaz tüyü mont,parka;jacket=ceket,ceketler,ceketi,kot ceket,deri ceket,rüzgarlık,yağmurluk;blazer=blazer,blazer ceket,takım elbise ceketi,takım elbise;jumper=mont,montlar,montu,bomber,bomber ceket,deri mont;cardigan=hırka,hırkalar,hırkası;vest=yelek,yelekler,yeleği,şişme yelek;dress=elbise,elbiseler,elbisesi;jumpsuit=tulum,tulumlar,salopet;sneakers=spor ayakkabı,spor ayakkabısı,sneaker,sneakers,koşu ayakkabısı;dress_shoes=klasik ayakkabı,topuklu,topuklu ayakkabı,stiletto,babet,rugan ayakkabı,oxford;boots=bot,botlar,çizme,çizmeler,botu,postal;sandals=sandalet,sandaletler,terlik,terlikler,parmak arası terlik;loafers=loafer,makosen,mokasen;backpack=sırt çantası,sırt çantaları;shoulder_bag=omuz çantası,çanta,çantası,kol çantası,el çantası;tote_bag=tote,tote çanta,bez çanta;cross_bag=çapraz çanta,çapraz askılı çanta,postacı çantası;clutch=clutch,portföy,portföy çanta,abiye çanta;hat=şapka,şapkalar,şapkası,bere,bereler,kep,kasket;scarf=atkı,atkılar,eşarp,eşarplar,şal,şallar,fular;belt=kemer,kemerler,kemeri;gloves=eldiven,eldivenler,eldiveni;socks=çorap,çoraplar,çorabı,külotlu çorap;jewelry=takı,takılar,kolye,yüzük,küpe,bilezik,bileklik;watch=saat,saatler,kol saati;eyewear=gözlük,gözlükler,güneş gözlüğü,gözlüğü;tie=kravat,kravatlar,papyon';

  @override
  String get nameKeywordsColors =>
      'black=siyah,siyahı,kara;white=beyaz,beyazı;gray=gri,füme,antrasit;ivory=fildişi,krem,kırık beyaz,ekru;beige=bej,ten rengi,taş rengi;camel=camel,deve tüyü,taba;brown=kahverengi,kahve,kahve rengi,çikolata;navy=lacivert,laci;blue=mavi,saks mavisi,saks,kobalt,koyu mavi;skyblue=açık mavi,gök mavisi,bebek mavisi,buz mavisi;denim=kot mavisi,denim mavisi;green=yeşil,zümrüt,koyu yeşil,çağla;khaki=haki,zeytin yeşili,asker yeşili;red=kırmızı;burgundy=bordo,şarap rengi,vişne çürüğü,mürdüm;pink=pembe,pudra,fuşya,gül kurusu,somon;purple=mor,lila,eflatun,lavanta,menekşe;yellow=sarı,hardal,hardal sarısı;orange=turuncu,mercan,kiremit';

  @override
  String get nameKeywordsMaterials =>
      'cotton=pamuk,pamuklu,penye;wool=yün,yünlü,merinos,merino;cashmere=kaşmir;denim=denim,kot,jean;leather=deri,süet,nubuk,suni deri;linen=keten;silk=ipek,ipekli,saten;synthetic=polyester,naylon,polar,sentetik,viskon,akrilik,elastan,likralı,gore-tex';

  @override
  String get nameKeywordsPatterns =>
      'solid=düz,düz renk,desensiz;stripe=çizgili,çizgi;check=ekose,kareli,pötikare,kazayağı;dot=puantiyeli,puantiye,benekli;graphic=baskılı,baskı,logolu,logo,grafik;floral=çiçekli,çiçek desenli,çiçek';

  @override
  String get laundryTip1 =>
      'Doğal liflerini korumak için keteni soğuk suda yıkayın.';

  @override
  String get laundryTip2 =>
      'Kaşmir trikoları elde yıkayın, ardından gölgede düz sererek kurutun.';

  @override
  String get laundryTip3 =>
      'Denimin solmasını yavaşlatmak için ters çevirip soğuk suda yıkayın.';

  @override
  String get laundryTip4 =>
      'İpek bluzlar için en güvenlisi hafif bir deterjanla elde yıkamaktır.';

  @override
  String get laundryTip5 =>
      'Koyu kıyafetleri renklerine göre ayırın ve ilk yıkamada tek başına yıkayın.';

  @override
  String get laundryTip6 =>
      'Yün kabanları sezon sonunda kuru temizlemeye verin ve havadar bir yerde saklayın.';

  @override
  String get laundryTip7 =>
      'Beyaz tişörtleri kısa süre güneşte kurutmak parlak kalmalarına yardımcı olabilir.';

  @override
  String get laundryTip8 =>
      'Sürtünmeyi azaltmak için havlu ve nevresim gibi ağır kumaşları ayrı yıkayın.';

  @override
  String get laundryTip9 =>
      'Biraz daha kısa sıkma, kıyafetlerinizi daha az yıpratır.';

  @override
  String get laundryTip10 =>
      'Kokuların sinmemesi için kıyafetleri kaldırmadan önce 30 dakika havalandırın.';
}
