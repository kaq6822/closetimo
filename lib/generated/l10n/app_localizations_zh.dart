// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get itemDetailTitle => '衣物详情';

  @override
  String get editItemTitle => '编辑衣物';

  @override
  String get reminderChannelName => '衣橱提醒';

  @override
  String get reminderChannelDescription => '洗衣、每周报告和久未穿着提醒';

  @override
  String get errorDataSafeRetry => '已保存的数据不受影响，请重试。';

  @override
  String get retry => '重试';

  @override
  String get navHome => '首页';

  @override
  String get navWardrobe => '衣橱';

  @override
  String get navLaundry => '洗衣';

  @override
  String get settingsTitle => '设置';

  @override
  String colorSwatchLabel(String color) {
    return '颜色：$color';
  }

  @override
  String get cancel => '取消';

  @override
  String get statusClean => '干净';

  @override
  String get statusNeedsWash => '需清洗';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => '返回';

  @override
  String get addItemAction => '添加衣物';

  @override
  String get wearDate => '穿着日期';

  @override
  String get ok => '好';

  @override
  String wearSheetTitle(String day) {
    return '$day的穿着';
  }

  @override
  String wearSheetMultiHint(int n) {
    return '将所选的 $n 件衣物记录到同一天。备注可以留空。';
  }

  @override
  String get wearSheetSingleHint => '可以写一句备注，也可以留空。';

  @override
  String get wearNoteExample => '例如：公司开会，有点热';

  @override
  String logItemsButton(int n) {
    return '记录 $n 件';
  }

  @override
  String get logButton => '记录';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get pickDate => '选择日期';

  @override
  String get itemNotFound => '找不到这件衣物';

  @override
  String get photoLoadFailed => '无法加载照片，请检查照片访问权限。';

  @override
  String get photoAddFailed => '无法添加照片，请重试。';

  @override
  String batchCreated(int n) {
    return '已添加 $n 件衣物，要逐件整理吗？';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    return '已添加 $n 件衣物，$failed 张照片未能添加';
  }

  @override
  String get discardFormTitle => '放弃填写？';

  @override
  String get discardFormBody => '目前填写的内容将会丢失。';

  @override
  String get keepEditing => '继续填写';

  @override
  String get discard => '放弃';

  @override
  String get editFailed => '无法保存更改，请重试。';

  @override
  String get addFailed => '无法添加衣物，请重试。';

  @override
  String get itemUpdated => '衣物已更新';

  @override
  String get savedAddNext => '已保存，继续添加下一件吧';

  @override
  String get itemAdded => '已添加到衣橱';

  @override
  String get required => '必填';

  @override
  String get nameOrPhotoHint => '名称或照片，有一项就行';

  @override
  String autoNameHint(String name) {
    return '留空则保存为“$name”';
  }

  @override
  String get editItemSubtitle => '编辑衣物';

  @override
  String get newItemSubtitle => '新衣物';

  @override
  String get save => '保存';

  @override
  String get addMultiplePhotos => '一次添加多件';

  @override
  String get itemNameLabel => '名称';

  @override
  String get itemNameExample => '例如：米色羊毛大衣';

  @override
  String get categoryLabel => '分类';

  @override
  String get optional => '选填';

  @override
  String get subTypeLabel => '类型';

  @override
  String get categoryHint => '还没想好？可以先保留为未分类。';

  @override
  String get colorLabel => '颜色';

  @override
  String get pickedFromPhoto => '已从照片中识别，不准确可以更改';

  @override
  String get colorLimitHint => '最多 3 种，第一种为主色';

  @override
  String get seasonLabel => '季节';

  @override
  String get purposeLabel => '场合';

  @override
  String get brandLabel => '品牌';

  @override
  String get brandExample => '例如：ZARA';

  @override
  String get materialLabel => '材质';

  @override
  String get patternLabel => '图案';

  @override
  String get tagLabel => '标签';

  @override
  String get tagNote => '地点、场合等，随意填写';

  @override
  String get washCycleLabel => '清洗周期';

  @override
  String get washCycleOnHint => '穿够设定的次数后，会标记为“需清洗”。';

  @override
  String get washCycleOffHint => '不计次数，需要洗时自行放入洗衣篮。';

  @override
  String get careMethodLabel => '洗涤方式';

  @override
  String get careMethodHint => '请以衣物上的洗标为准。不确定的话，保留“未指定”即可。';

  @override
  String get purchaseDate => '购买日期';

  @override
  String get saving => '正在保存…';

  @override
  String get saveChanges => '保存更改';

  @override
  String get addItemSubmit => '添加衣物';

  @override
  String get saveAndAddNext => '保存并添加下一件';

  @override
  String get moreInfoOptional => '更多信息（选填）';

  @override
  String get moreInfoSummary => '品牌 · 材质 · 图案 · 标签 · 清洗周期 · 洗涤方式 · 购买日期';

  @override
  String get trackByWears => '按穿着次数管理';

  @override
  String get pickPurchaseDate => '选择购买日期';

  @override
  String sortingPhotosProgress(int done, int total) {
    return '正在处理照片… $done / $total';
  }

  @override
  String get sortingPhotosHint => '正在去除背景并识别颜色';

  @override
  String get saveFailed => '无法保存，请重试。';

  @override
  String sortedItems(int n) {
    return '已整理 $n 件衣物';
  }

  @override
  String get sortItemsTitle => '整理衣物';

  @override
  String get later => '以后再说';

  @override
  String get saveAndFinish => '保存并结束';

  @override
  String get saveAndNext => '保存并继续';

  @override
  String get nothingToSort => '没有待整理的衣物';

  @override
  String get goBackButton => '返回';

  @override
  String get allSeasons => '四季';

  @override
  String suggestedSeasons(String seasons) {
    return '推荐：$seasons';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseFromAlbum => '从相册选择';

  @override
  String get useOriginalPhoto => '使用原图';

  @override
  String get useOriginalPhotoHint => '显示保留背景的原始照片';

  @override
  String get removePhoto => '移除照片';

  @override
  String get changeItemPhoto => '更换衣物照片';

  @override
  String get addItemPhoto => '添加衣物照片';

  @override
  String get addPhotoHint => '添加照片，自动识别颜色';

  @override
  String get analyzingPhoto => '正在分析照片…';

  @override
  String removeTagLabel(String tag) {
    return '移除标签 $tag';
  }

  @override
  String get tagExample => '例如：黑色、夏天';

  @override
  String get addTag => '添加标签';

  @override
  String attachTagLabel(String tag) {
    return '添加标签 $tag';
  }

  @override
  String get wearCount => '穿着次数';

  @override
  String get decreaseWearCount => '减少穿着次数';

  @override
  String get increaseWearCount => '增加穿着次数';

  @override
  String itemUnarchived(String name) {
    return '“$name”已放回衣橱';
  }

  @override
  String get unarchiveFailed => '无法放回衣橱，请重试。';

  @override
  String get archiveTitle => '收纳箱';

  @override
  String get archiveLoadFailed => '无法加载收纳箱';

  @override
  String get archiveIntro => '收纳的衣物不会出现在衣橱、首页统计和洗衣篮中。\n穿着和清洗记录会保留。';

  @override
  String get archiveEmpty => '没有收纳的衣物';

  @override
  String archivedOn(String date) {
    return '收纳于 $date';
  }

  @override
  String totalWearsMeta(int n) {
    return '共穿 $n 次';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return '查看 $name，$category，$meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return '将 $name 放回衣橱';
  }

  @override
  String get unarchiveShort => '放回';

  @override
  String get homeLoadFailed => '无法加载衣橱信息';

  @override
  String homeGreeting(String greeting) {
    return '$greeting，主理人';
  }

  @override
  String get todaysWardrobe => '今日衣橱';

  @override
  String get laundryLoadFailed => '无法加载洗衣篮';

  @override
  String get laundryBasket => '洗衣篮';

  @override
  String itemsWaiting(int n) {
    return '$n 件待洗';
  }

  @override
  String moreItems(int n) {
    return '另有 $n 件';
  }

  @override
  String get openLaundry => '前往洗衣 ›';

  @override
  String expertTip(String tip) {
    return '专家建议：$tip';
  }

  @override
  String get laundryPreviewEmpty => '洗衣篮是空的。在衣橱中长按衣物，或在衣物详情中点按“洗衣篮”，就会放到这里。';

  @override
  String sortPending(int n) {
    return '$n 件待整理';
  }

  @override
  String get sortPendingHint => '点按选择分类、颜色和季节';

  @override
  String get statTotal => '全部衣物';

  @override
  String get statClean => '干净衣物';

  @override
  String get statNeedsCare => '需清洗';

  @override
  String get logWearFailed => '无法记录穿着，请重试。';

  @override
  String get noLoggableItems => '没有可记录的衣物';

  @override
  String loggedItemsForDay(String day, int n) {
    return '已记录 $n 件 · $day';
  }

  @override
  String get undo => '撤销';

  @override
  String get wearLogUndone => '已撤销穿着记录';

  @override
  String get itemsLoadFailed => '无法加载衣物';

  @override
  String get todayWearTitle => '今日穿着';

  @override
  String get todayWearEmptyHint => '添加衣物后，就能在这里直接记录穿着。';

  @override
  String get todayWearHint => '点选今天穿的衣物，一次记录。';

  @override
  String get addFirstItem => '添加第一件衣物';

  @override
  String get logging => '正在记录…';

  @override
  String logTodayItems(int n) {
    return '记录今天的 $n 件';
  }

  @override
  String get dateAndNote => '日期和备注';

  @override
  String selectItemLabel(String name) {
    return '选择 $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return '已记录穿着 · $day';
  }

  @override
  String get undoWearFailed => '无法撤销穿着记录，请重试。';

  @override
  String get changeWearDateFailed => '无法更改日期，请重试。';

  @override
  String wearDateChanged(String date) {
    return '日期已改为 $date';
  }

  @override
  String get changeBasketFailed => '无法更新洗衣篮，请重试。';

  @override
  String get removedFromBasket => '已从洗衣篮移出';

  @override
  String get addedToBasket => '已放入洗衣篮';

  @override
  String get editNoteFailed => '无法编辑备注，请重试。';

  @override
  String get noteEdited => '备注已更新';

  @override
  String get deleteWearFailed => '无法删除穿着记录，请重试。';

  @override
  String get wearDeleted => '穿着记录已删除';

  @override
  String get archiveFailed => '无法收纳衣物，请重试。';

  @override
  String get itemArchived => '已移至收纳箱，记录会保留';

  @override
  String get itemBackInWardrobe => '已放回衣橱';

  @override
  String get deleteItemFailed => '无法删除衣物，请重试。';

  @override
  String get itemDeleted => '已从衣橱中删除';

  @override
  String get itemLoadFailed => '无法加载衣物信息';

  @override
  String get menuEdit => '编辑';

  @override
  String get menuUnarchive => '放回衣橱';

  @override
  String get menuArchive => '收纳';

  @override
  String get menuDelete => '删除';

  @override
  String get logWear => '记录穿着';

  @override
  String get logWearShort => '记录穿着';

  @override
  String get removeFromBasketShort => '移出洗衣篮';

  @override
  String get wearHistory => '穿着历史';

  @override
  String get archivedStatus => '已收纳';

  @override
  String get archivedNotice => '不会出现在衣橱、首页统计和洗衣篮中。穿着和清洗记录会保留。';

  @override
  String get archiveDialogTitle => '收纳这件衣物？';

  @override
  String get archiveDialogBody =>
      '它将不再出现在衣橱、首页统计和洗衣篮中。\n照片以及穿着和清洗记录会保留。\n你可以随时从收纳箱放回衣橱。';

  @override
  String get archiveReasonOptional => '原因（选填）';

  @override
  String get archiveConfirm => '收纳';

  @override
  String get deleteWearTitle => '删除这条穿着记录？';

  @override
  String get deleteWearBody => '衣物的穿着次数和状态也会随之调整。此操作无法撤销。';

  @override
  String get delete => '删除';

  @override
  String get deleteItemTitle => '删除这件衣物？';

  @override
  String get deleteItemBody => '照片以及所有穿着和清洗记录都会被删除。\n此操作无法撤销。\n如需保留记录，请改用“收纳”。';

  @override
  String get editNote => '编辑备注';

  @override
  String get editNoteSubtitle => '只修改这条记录的备注，次数和状态不变。';

  @override
  String get editNoteExample => '例如：户外活动，有点热';

  @override
  String get noPhotoHint => '暂无照片 · 可在“编辑”中添加';

  @override
  String get editDate => '修改日期';

  @override
  String get deleteLog => '删除记录';

  @override
  String get historyLoadFailed => '无法加载穿着历史';

  @override
  String get historyEmpty => '还没有记录。';

  @override
  String get eventWashed => '已清洗';

  @override
  String get wearLog => '穿着记录';

  @override
  String get manageLog => '管理记录';

  @override
  String get wearsSinceWash => '洗后穿着次数';

  @override
  String wearsOfCycle(int n) {
    return ' /$n次';
  }

  @override
  String washGoal(int n) {
    return '• 目标：穿 $n 次后清洗';
  }

  @override
  String get totalWears => '总穿着次数';

  @override
  String get timesSuffix => '次';

  @override
  String get lastWashed => '上次清洗';

  @override
  String washedItems(int n) {
    return '已清洗 $n 件衣物';
  }

  @override
  String get washFailed => '无法标记为已清洗，请重试。';

  @override
  String get laundryIntro => '这里是你放入的或需要清洗的衣物。\n按颜色和洗涤方式分开洗，洗完后标记完成。';

  @override
  String get washing => '正在标记为已清洗…';

  @override
  String get markSelectedWashed => '将所选标记为已清洗';

  @override
  String laundryWaiting(int n) {
    return '$n 件待洗';
  }

  @override
  String get clearSelection => '取消选择';

  @override
  String get selectAll => '全选';

  @override
  String get laundryEmpty => '没有要洗的衣物。';

  @override
  String get clearGroup => '取消选择本组';

  @override
  String get selectGroup => '选择本组';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return '查看 $name，$category · $care，已穿 $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo 备份';

  @override
  String get backupCreating => '正在创建备份文件';

  @override
  String get backupFailed => '无法备份';

  @override
  String get backupExportFailed => '无法导出备份文件';

  @override
  String get backupCanceled => '已取消备份';

  @override
  String get backupExported => '备份文件已导出';

  @override
  String backupExportedMissing(int n) {
    return '备份文件已导出 · $n 张照片未找到';
  }

  @override
  String get restoreCanceled => '已取消恢复';

  @override
  String get backupChecking => '正在检查备份文件';

  @override
  String get restoreUnavailable => '无法恢复';

  @override
  String get restoring => '正在恢复';

  @override
  String get restoreFailed => '恢复失败';

  @override
  String restoreDone(int items, int logs) {
    return '备份已恢复 · $items 件衣物，$logs 条记录';
  }

  @override
  String get backupErrorFormat => '无法读取备份文件。\n文件可能已损坏，或不是 Closetimo 备份。';

  @override
  String get backupErrorNewer => '此备份由较新版本的应用创建。\n请更新应用后重试。';

  @override
  String get backupErrorVersion => '不支持此备份格式。';

  @override
  String get backupErrorStorage => '存储空间不足。\n请清理一些空间后重试。';

  @override
  String get backupErrorIo => '无法处理文件。\n请稍后重试。';

  @override
  String get backupErrorUnknown => '出了点问题。\n请稍后重试。';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\n现有数据没有变化。';
  }

  @override
  String get restoreDialogTitle => '从备份恢复？';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return '备份：$created\n衣物：$items · 记录：$logs · 照片：$photos\n\n当前衣橱（衣物：$currentItems · 记录：$currentLogs）\n将被清空，并替换为备份内容。\n此操作无法撤销。';
  }

  @override
  String get restore => '恢复';

  @override
  String get browserOpenFailed => '无法打开浏览器，请稍后重试。';

  @override
  String get settingsLoadFailed => '无法加载设置';

  @override
  String get settingsIntro => '按你的喜好调整应用。';

  @override
  String get manageItemsSection => '衣物管理';

  @override
  String get manageTags => '管理标签';

  @override
  String get dataSection => '数据';

  @override
  String get dataSectionCaption =>
      '备份文件只会保存到你选择的位置（“文件”应用、iCloud Drive、Google Drive 等），其中包含衣物照片和记录。';

  @override
  String get backupData => '备份数据';

  @override
  String get restoreFromBackup => '从备份恢复';

  @override
  String get otherSection => '其他';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get appInfo => '应用版本';

  @override
  String get photoAnalysisSection => '照片分析';

  @override
  String get photoAnalysisCaptionAndroid =>
      '照片仅在本设备上分析，不会传出设备。Google ML Kit 可能会向 Google 发送诊断信息（如设备型号和性能指标）。分析结果仅供参考，可随时更改。';

  @override
  String get photoAnalysisCaption => '照片仅在本设备上分析，不会发送到任何地方。分析结果仅供参考，可随时更改。';

  @override
  String get suggestPhotoColors => '根据照片推荐颜色';

  @override
  String get alwaysOn => '始终开启';

  @override
  String get autoRemoveBackground => '自动去除照片背景';

  @override
  String get onDeviceAi => '设备端 AI 详细分析';

  @override
  String get onDeviceAiPreparing => '设备端 AI 详细分析（正在准备模型）';

  @override
  String get onDeviceAiNeedsAppleIntelligence => '开启 Apple Intelligence 后即可使用';

  @override
  String get curatorInitial => '主';

  @override
  String get curatorName => '主理人';

  @override
  String get curatorSinceToday => '从今天开始，一起打理衣橱';

  @override
  String curatorMonths(int n) {
    return '已打理衣橱 $n 个月';
  }

  @override
  String get reminderChangeFailed => '无法更改提醒设置，请重试。';

  @override
  String get notificationsDeniedTitle => '通知未开启';

  @override
  String get notificationsDeniedBody => '请在手机设置中允许 Closetimo 发送通知，然后重新开启此项。';

  @override
  String get close => '关闭';

  @override
  String get openSettings => '打开设置';

  @override
  String get openSettingsFailed => '无法打开手机设置。';

  @override
  String get remindersSection => '提醒';

  @override
  String get remindersCaption => '仅在本设备上安排，无需联网。';

  @override
  String get laundryReminder => '洗衣提醒';

  @override
  String get laundryReminderDescription => '有衣物要洗时提醒你';

  @override
  String get weeklyReport => '每周衣橱报告';

  @override
  String get weeklyReportDescription => '每周日回顾一周穿着';

  @override
  String get unwornReminder => '久未穿着的衣物';

  @override
  String unwornReminderDescription(int days) {
    return '每月第一个周六，提醒超过 $days 天没穿的衣物';
  }

  @override
  String get reminderTime => '提醒时间';

  @override
  String get reminderTimeHint => '所有已开启的提醒都会在此时间发送。';

  @override
  String get mergeTagsTitle => '合并标签？';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '“$from”（$fromCount 件）将合并到“$to”（$toCount 件）。同时带有两者的衣物，只会保留一个标签。';
  }

  @override
  String get merge => '合并';

  @override
  String get changeTagFailed => '无法更改标签，请重试。';

  @override
  String tagMerged(String tag) {
    return '已合并到“$tag”';
  }

  @override
  String tagRenamed(String tag) {
    return '已重命名为“$tag”';
  }

  @override
  String deleteTagTitle(String tag) {
    return '删除标签“$tag”？';
  }

  @override
  String deleteTagBody(int n) {
    return '将从 $n 件衣物上移除此标签。衣物和穿着记录会保留。';
  }

  @override
  String get deleteTagConfirm => '删除';

  @override
  String get deleteTagFailed => '无法删除标签，请重试。';

  @override
  String tagDeleted(String tag) {
    return '标签“$tag”已删除';
  }

  @override
  String get tagsLoadFailed => '无法加载标签';

  @override
  String get tagManageIntro =>
      '重命名标签后，所有带此标签的衣物都会更新。改为已有的名称会合并两个标签。删除标签不会影响衣物和穿着记录。';

  @override
  String get tagsEmpty => '还没有标签。\n可在编辑衣物时添加，或在衣橱中选择多件衣物添加。';

  @override
  String itemCount(int n) {
    return '$n 件';
  }

  @override
  String renameTagLabel(String tag) {
    return '重命名“$tag”';
  }

  @override
  String deleteTagLabel(String tag) {
    return '删除“$tag”';
  }

  @override
  String get renameTagTitle => '重命名标签';

  @override
  String get newName => '新名称';

  @override
  String get change => '重命名';

  @override
  String bucketAll(String bucket) {
    return '全部$bucket';
  }

  @override
  String get readyToWear => '可以穿';

  @override
  String seasonItems(String season) {
    return '$season衣物';
  }

  @override
  String get all => '全部';

  @override
  String get noTagToRemove => '这些衣物都没有该标签';

  @override
  String get tagAlreadyAttached => '所有衣物都已有该标签';

  @override
  String tagRemovedFromItems(int n, String tag) {
    return '已从 $n 件衣物移除标签 $tag';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    return '已为 $n 件衣物添加标签 $tag';
  }

  @override
  String editTagsForSelected(int n) {
    return '编辑 $n 件衣物的标签';
  }

  @override
  String get tagsToAdd => '要添加的标签';

  @override
  String get newTagHint => '新标签（例如：黑色、夏天）';

  @override
  String get attach => '添加';

  @override
  String get attachExistingTags => '添加用过的标签';

  @override
  String get detachFromSelected => '从所选衣物移除';

  @override
  String detachTagLabel(String tag, int n) {
    return '移除标签 $tag，$n 件';
  }

  @override
  String get detachTagHint => '移除标签不会影响衣物和穿着记录。';

  @override
  String processingCount(int n) {
    return '正在处理 $n 件…';
  }

  @override
  String selectedCount(int n) {
    return '已选 $n 件';
  }

  @override
  String filterSummaryLabel(String summary) {
    return '筛选：$summary';
  }

  @override
  String get resetSelection => '清空';

  @override
  String get exitSelection => '退出选择';

  @override
  String get actionFailed => '操作未完成，请重试。';

  @override
  String get logWearFailedKeepSelection => '无法记录穿着，已保留你的选择。';

  @override
  String skippedItems(int n) {
    return '（跳过 $n 件）';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    return '已记录 $n 件 · $day$skipped';
  }

  @override
  String get addToBasketFailed => '无法放入洗衣篮，请重试。';

  @override
  String get allInBasketAlready => '所选衣物都已在洗衣篮中';

  @override
  String itemsAddedToBasket(int n) {
    return '已将 $n 件衣物放入洗衣篮';
  }

  @override
  String get noSearchResults => '没有符合条件的衣物。';

  @override
  String get wardrobeEmpty => '还没有衣物。\n点按顶部的 + 添加第一件吧。';

  @override
  String get myWardrobe => '我的衣橱';

  @override
  String get wardrobeIntro => '按清洁状态和穿着频率整理的专属收藏。';

  @override
  String get wardrobeLoadFailed => '无法加载衣橱';

  @override
  String get addToBasketShort => '放入洗衣篮';

  @override
  String get detailFilter => '筛选';

  @override
  String get detailFilterHint => '同一行满足任意一项即可，不同行之间需同时满足。';

  @override
  String showItems(int n) {
    return '查看 $n 件';
  }

  @override
  String resultCount(int n) {
    return '共 $n 件';
  }

  @override
  String get resetFilters => '重置筛选';

  @override
  String get todayWearLogged => '已记录今天的穿着';

  @override
  String quickActionsLabel(String name) {
    return '$name 的快捷操作';
  }

  @override
  String get removeFromBasket => '移出洗衣篮';

  @override
  String get addToBasket => '放入洗衣篮';

  @override
  String get findByTag => '按标签查找';

  @override
  String get findByTagHint => '显示带有任一所选标签的衣物，可与分类和场合筛选同时使用。';

  @override
  String get showAll => '显示全部';

  @override
  String applyTags(int n) {
    return '应用 $n 个标签';
  }

  @override
  String detailFilterActive(int n) {
    return '筛选，已应用 $n 项';
  }

  @override
  String seasonFilterHint(String season) {
    return '季节包含$season或未设置季节的衣物。';
  }

  @override
  String get readyFilterHint => '还不需要清洗且不在洗衣篮中的衣物。结果以记录为准，实际状况请自行确认。';

  @override
  String get searchHint => '搜索名称、颜色、品牌、标签';

  @override
  String get clearSearch => '清除搜索';

  @override
  String tagFilterSingle(String tag) {
    return '标签：$tag';
  }

  @override
  String tagFilterCount(int n) {
    return '$n 个标签';
  }

  @override
  String get sortStatusShort => '状态';

  @override
  String get sortRecentShort => '最近穿着';

  @override
  String get sortMostWornShort => '最常穿';

  @override
  String get sortStatus => '排序：状态（干净优先）';

  @override
  String get sortRecent => '排序：最近穿着';

  @override
  String get sortMostWorn => '排序：最常穿';

  @override
  String get sortPicker => '选择排序方式';

  @override
  String sortLabel(String sort) {
    return '排序：$sort';
  }

  @override
  String initFailed(String error) {
    return '无法启动应用。\n$error';
  }

  @override
  String get subTypeTshirt => 'T恤';

  @override
  String get subTypeShirt => '衬衫';

  @override
  String get subTypeKnit => '针织衫';

  @override
  String get subTypeSweatshirt => '卫衣';

  @override
  String get subTypeHoodie => '连帽卫衣';

  @override
  String get subTypeSleeveless => '无袖上衣';

  @override
  String get subTypePolo => 'Polo衫';

  @override
  String get subTypeJeans => '牛仔裤';

  @override
  String get subTypeSlacks => '西裤';

  @override
  String get subTypeCottonPants => '休闲裤';

  @override
  String get subTypeShorts => '短裤';

  @override
  String get subTypeSkirt => '半身裙';

  @override
  String get subTypeJogger => '运动裤';

  @override
  String get subTypeLeggings => '打底裤';

  @override
  String get subTypeCoat => '大衣';

  @override
  String get subTypePadding => '羽绒服';

  @override
  String get subTypeJacket => '夹克';

  @override
  String get subTypeBlazer => '西装外套';

  @override
  String get subTypeJumper => '休闲外套';

  @override
  String get subTypeCardigan => '开衫';

  @override
  String get subTypeVest => '马甲';

  @override
  String get subTypeDress => '连衣裙';

  @override
  String get subTypeJumpsuit => '连体裤';

  @override
  String get subTypeSneakers => '运动鞋';

  @override
  String get subTypeDressShoes => '皮鞋';

  @override
  String get subTypeBoots => '靴子';

  @override
  String get subTypeSandals => '凉鞋·拖鞋';

  @override
  String get subTypeLoafers => '乐福鞋';

  @override
  String get subTypeBackpack => '双肩包';

  @override
  String get subTypeShoulderBag => '单肩包';

  @override
  String get subTypeToteBag => '托特包';

  @override
  String get subTypeCrossBag => '斜挎包';

  @override
  String get subTypeClutch => '手拿包';

  @override
  String get subTypeHat => '帽子';

  @override
  String get subTypeScarf => '围巾';

  @override
  String get subTypeBelt => '腰带';

  @override
  String get subTypeGloves => '手套';

  @override
  String get subTypeSocks => '袜子';

  @override
  String get subTypeJewelry => '首饰';

  @override
  String get subTypeWatch => '手表';

  @override
  String get subTypeEyewear => '眼镜·墨镜';

  @override
  String get subTypeTie => '领带';

  @override
  String get colorBlack => '黑色';

  @override
  String get colorWhite => '白色';

  @override
  String get colorGray => '灰色';

  @override
  String get colorIvory => '象牙白';

  @override
  String get colorBeige => '米色';

  @override
  String get colorCamel => '驼色';

  @override
  String get colorBrown => '棕色';

  @override
  String get colorNavy => '藏青色';

  @override
  String get colorBlue => '蓝色';

  @override
  String get colorSkyblue => '浅蓝色';

  @override
  String get colorDenim => '牛仔蓝';

  @override
  String get colorGreen => '绿色';

  @override
  String get colorKhaki => '军绿色';

  @override
  String get colorRed => '红色';

  @override
  String get colorBurgundy => '酒红色';

  @override
  String get colorPink => '粉色';

  @override
  String get colorPurple => '紫色';

  @override
  String get colorYellow => '黄色';

  @override
  String get colorOrange => '橙色';

  @override
  String get materialCotton => '棉';

  @override
  String get materialWool => '羊毛·针织';

  @override
  String get materialCashmere => '羊绒';

  @override
  String get materialDenim => '牛仔布';

  @override
  String get materialLeather => '皮革';

  @override
  String get materialLinen => '亚麻';

  @override
  String get materialSilk => '真丝';

  @override
  String get materialSynthetic => '功能性·合成纤维';

  @override
  String get patternSolid => '纯色';

  @override
  String get patternStripe => '条纹';

  @override
  String get patternCheck => '格纹';

  @override
  String get patternDot => '波点';

  @override
  String get patternGraphic => '印花·Logo';

  @override
  String get patternFloral => '花卉';

  @override
  String get categoryOuter => '外套';

  @override
  String get categoryTop => '上装';

  @override
  String get categoryBottom => '下装';

  @override
  String get categoryOnepiece => '连身装';

  @override
  String get categoryShoes => '鞋子';

  @override
  String get categoryBag => '包包';

  @override
  String get categoryAccessory => '配饰';

  @override
  String get categoryActivewear => '运动服';

  @override
  String get categoryEtc => '其他';

  @override
  String get categoryUncategorized => '未分类';

  @override
  String get bucketOthers => '其他类别';

  @override
  String get seasonSpring => '春季';

  @override
  String get seasonSummer => '夏季';

  @override
  String get seasonAutumn => '秋季';

  @override
  String get seasonWinter => '冬季';

  @override
  String get archiveReasonNone => '未注明原因';

  @override
  String get archiveReasonSeasonal => '换季收纳';

  @override
  String get archiveReasonNoLongerOwned => '已不再拥有';

  @override
  String get purposeSport => '运动';

  @override
  String get purposeDaily => '日常';

  @override
  String get purposeWork => '通勤';

  @override
  String get purposeOuting => '外出·聚会';

  @override
  String get purposeFormal => '正式';

  @override
  String get purposeTravel => '旅行';

  @override
  String get purposeHome => '居家';

  @override
  String get careDryClean => '干洗';

  @override
  String get careMachine => '机洗';

  @override
  String get careHandWash => '手洗';

  @override
  String get careUnspecified => '未指定';

  @override
  String get washGroupHandCare => '手洗·干洗';

  @override
  String get washGroupDenim => '牛仔';

  @override
  String get washGroupLight => '白色·浅色';

  @override
  String get washGroupDark => '深色·彩色';

  @override
  String get washGroupUnsorted => '未设置颜色';

  @override
  String get untitledItem => '未命名衣物';

  @override
  String get autoNameGenericItem => '衣物';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$color$kind';
  }

  @override
  String get greetingMorning => '早上好';

  @override
  String get greetingAfternoon => '下午好';

  @override
  String get greetingEvening => '晚上好';

  @override
  String daysAgo(int n) {
    return '$n 天前';
  }

  @override
  String get reminderLaundryTitle => '该洗衣服了';

  @override
  String reminderLaundryBody(int n) {
    return '有 $n 件衣物等待清洗。';
  }

  @override
  String get reminderWeeklyTitle => '本周衣橱报告';

  @override
  String get reminderWeeklyEmptyBody => '本周还没有穿着记录，从今天穿的衣物开始吧。';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return '本周穿了 $items 件衣物，共 $wears 次。';
  }

  @override
  String get reminderUnwornTitle => '有些衣物好久没穿了';

  @override
  String reminderUnwornBody(int days, int n) {
    return '有 $n 件衣物超过 $days 天没穿了，拿出来看看吧。';
  }

  @override
  String filterOr(String a, String b) {
    return '$a或$b';
  }

  @override
  String filterColors(String values) {
    return '颜色：$values';
  }

  @override
  String filterSeasons(String values) {
    return '季节：$values';
  }

  @override
  String filterPurpose(String value) {
    return '场合：$value';
  }

  @override
  String filterTags(String values) {
    return '标签：$values';
  }

  @override
  String filterQuery(String query) {
    return '搜索“$query”';
  }

  @override
  String get iosCameraUsage => 'Closetimo 需要使用相机拍摄衣物照片并添加到衣橱。照片仅存储在本设备上。';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo 需要访问照片，以便你选择衣物照片并添加到衣橱。所选照片仅存储在本设备上。';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t恤,t恤衫,短袖,长袖t恤,体恤,打底衫;shirt=衬衫,衬衣,女衬衫,雪纺衫,格子衫;knit=针织衫,毛衣,毛衫,羊毛衫,羊绒衫,高领毛衣,套头衫;sweatshirt=卫衣,圆领卫衣;hoodie=连帽卫衣,帽衫,连帽衫;sleeveless=无袖上衣,无袖,背心,吊带,吊带衫;polo=polo衫,polo,翻领t恤;jeans=牛仔裤;slacks=西裤,西装裤,正装裤;cotton_pants=休闲裤,卡其裤,工装裤;shorts=短裤,热裤,牛仔短裤;skirt=半身裙,裙子,短裙,长裙,半裙,百褶裙,牛仔裙;jogger=运动裤,卫裤,束脚裤;leggings=打底裤,紧身裤,瑜伽裤,鲨鱼裤;coat=大衣,风衣,呢子大衣,毛呢外套,风衣外套,大衣外套,羊毛外套;padding=羽绒服,棉服,棉衣,棉袄,派克服,羽绒外套,棉外套,羽绒夹克;jacket=夹克,冲锋衣,牛仔外套,皮衣,防风外套,皮外套,皮夹克,冲锋衣外套;blazer=西装外套,西装,西服,小西装;jumper=休闲外套,飞行员夹克,棒球服,拉链外套,外套;cardigan=开衫,针织开衫,针织外套;vest=马甲,马夹,西装马甲,羽绒马甲,羽绒背心,针织背心,西装背心,毛线背心;dress=连衣裙,长袖连衣裙,礼服,吊带裙,衬衫裙,旗袍,背带裙,背心裙,裙装;jumpsuit=连体裤,背带裤,连身裤,连体衣;sneakers=运动鞋,球鞋,跑鞋,板鞋,帆布鞋,小白鞋,休闲鞋,老爹鞋;dress_shoes=皮鞋,高跟鞋,单鞋,牛津鞋;boots=靴子,短靴,长靴,马丁靴,雪地靴;sandals=凉鞋,拖鞋,人字拖,凉拖;loafers=乐福鞋,豆豆鞋;backpack=双肩包,背包,书包;shoulder_bag=单肩包,肩背包,腋下包,单肩背包;tote_bag=托特包,帆布包,帆布袋,手提包;cross_bag=斜挎包,邮差包,斜背包,胸包,斜挎背包,单肩斜挎包;clutch=手拿包,手包,晚宴包;hat=帽子,棒球帽,鸭舌帽,渔夫帽,毛线帽,贝雷帽,草帽;scarf=围巾,丝巾,披肩,围脖;belt=腰带,皮带;gloves=手套;socks=袜子,短袜,长袜,棉袜,丝袜;jewelry=首饰,饰品,项链,戒指,耳环,耳钉,手链,手镯;watch=手表,腕表;eyewear=眼镜,墨镜,太阳镜;tie=领带,领结';

  @override
  String get nameKeywordsColors =>
      'black=黑色,黑,纯黑;white=白色,白,纯白;gray=灰色,灰,深灰,浅灰,炭灰;ivory=象牙白,象牙色,奶油色,奶白,米白,米白色;beige=米色,杏色,燕麦色,卡其色,卡其;camel=驼色,驼,焦糖色;brown=棕色,棕,咖啡色,咖色,褐色,巧克力色;navy=藏青色,藏青,藏蓝,藏蓝色,深蓝,深蓝色,海军蓝;blue=蓝色,蓝,宝蓝,宝蓝色,钴蓝;skyblue=浅蓝色,浅蓝,天蓝,天蓝色;denim=牛仔蓝,牛仔,丹宁;green=绿色,绿,墨绿,墨绿色;khaki=军绿色,军绿,橄榄绿,橄榄色;red=红色,红,大红,正红;burgundy=酒红色,酒红,勃艮第;pink=粉色,粉红,粉红色,浅粉;purple=紫色,紫,薰衣草紫,淡紫;yellow=黄色,黄,姜黄,姜黄色,芥末黄;orange=橙色,橙,橘色,橘红';

  @override
  String get nameKeywordsMaterials =>
      'cotton=纯棉,全棉,棉质,棉布;wool=羊毛,毛呢,呢子,美利奴,羊毛混纺;cashmere=羊绒,山羊绒,开司米;denim=牛仔,牛仔布,丹宁,牛仔裤;leather=皮革,真皮,牛皮,羊皮,麂皮,皮衣,皮夹克,皮裤,皮裙;linen=亚麻,棉麻,麻料;silk=真丝,丝绸,桑蚕丝,缎面;synthetic=尼龙,涤纶,聚酯纤维,摇粒绒,抓绒,速干,gore-tex';

  @override
  String get nameKeywordsPatterns =>
      'solid=纯色,素色,单色;stripe=条纹,横条纹,竖条纹,海魂衫;check=格纹,格子,格子衫,千鸟格,苏格兰格;dot=波点,圆点;graphic=印花,标志,logo,字母;floral=花卉,碎花,花朵';

  @override
  String get laundryTip1 => '亚麻衣物用冷水洗，更能保护天然纤维。';

  @override
  String get laundryTip2 => '羊绒针织衫手洗后，平铺在阴凉处晾干。';

  @override
  String get laundryTip3 => '牛仔衣物翻面后用冷水洗，可以减缓褪色。';

  @override
  String get laundryTip4 => '真丝衬衫用中性洗涤剂手洗最稳妥。';

  @override
  String get laundryTip5 => '深色衣物按颜色分开，第一次清洗时单独洗。';

  @override
  String get laundryTip6 => '羊毛大衣在换季时干洗，再存放在通风处。';

  @override
  String get laundryTip7 => '白色T恤在阳光下短暂晾晒，有助于保持亮白。';

  @override
  String get laundryTip8 => '毛巾、床品等厚重织物单独洗，可以减少摩擦。';

  @override
  String get laundryTip9 => '稍微缩短脱水时间，对衣物更温和。';

  @override
  String get laundryTip10 => '外出回来后，先通风 30 分钟再放进衣橱，不易残留异味。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get itemDetailTitle => '衣物詳情';

  @override
  String get editItemTitle => '編輯衣物';

  @override
  String get reminderChannelName => '衣櫥提醒';

  @override
  String get reminderChannelDescription => '洗衣、每週報告和久未穿著提醒';

  @override
  String get errorDataSafeRetry => '已儲存的資料不受影響，請再試一次。';

  @override
  String get retry => '再試一次';

  @override
  String get navHome => '首頁';

  @override
  String get navWardrobe => '衣櫥';

  @override
  String get navLaundry => '洗衣';

  @override
  String get settingsTitle => '設定';

  @override
  String colorSwatchLabel(String color) {
    return '顏色：$color';
  }

  @override
  String get cancel => '取消';

  @override
  String get statusClean => '乾淨';

  @override
  String get statusNeedsWash => '需清洗';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => '返回';

  @override
  String get addItemAction => '新增衣物';

  @override
  String get wearDate => '穿著日期';

  @override
  String get ok => '好';

  @override
  String wearSheetTitle(String day) {
    return '$day的穿著';
  }

  @override
  String wearSheetMultiHint(int n) {
    return '將所選的 $n 件衣物記錄到同一天。備註可以留空。';
  }

  @override
  String get wearSheetSingleHint => '可以寫一句備註，也可以留空。';

  @override
  String get wearNoteExample => '例如：公司開會，有點熱';

  @override
  String logItemsButton(int n) {
    return '記錄 $n 件';
  }

  @override
  String get logButton => '記錄';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get pickDate => '選擇日期';

  @override
  String get itemNotFound => '找不到這件衣物';

  @override
  String get photoLoadFailed => '無法載入照片，請檢查照片取用權限。';

  @override
  String get photoAddFailed => '無法新增照片，請再試一次。';

  @override
  String batchCreated(int n) {
    return '已新增 $n 件衣物，要逐件整理嗎？';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    return '已新增 $n 件衣物，$failed 張照片無法新增';
  }

  @override
  String get discardFormTitle => '要放棄填寫嗎？';

  @override
  String get discardFormBody => '目前填寫的內容將會遺失。';

  @override
  String get keepEditing => '繼續填寫';

  @override
  String get discard => '放棄';

  @override
  String get editFailed => '無法儲存變更，請再試一次。';

  @override
  String get addFailed => '無法新增衣物，請再試一次。';

  @override
  String get itemUpdated => '衣物已更新';

  @override
  String get savedAddNext => '已儲存，繼續新增下一件吧';

  @override
  String get itemAdded => '已加入衣櫥';

  @override
  String get required => '必填';

  @override
  String get nameOrPhotoHint => '名稱或照片，有一項就可以';

  @override
  String autoNameHint(String name) {
    return '留空會儲存為「$name」';
  }

  @override
  String get editItemSubtitle => '編輯衣物';

  @override
  String get newItemSubtitle => '新衣物';

  @override
  String get save => '儲存';

  @override
  String get addMultiplePhotos => '一次新增多件';

  @override
  String get itemNameLabel => '名稱';

  @override
  String get itemNameExample => '例如：米色羊毛大衣';

  @override
  String get categoryLabel => '分類';

  @override
  String get optional => '選填';

  @override
  String get subTypeLabel => '類型';

  @override
  String get categoryHint => '還沒想好？可以先保留為未分類。';

  @override
  String get colorLabel => '顏色';

  @override
  String get pickedFromPhoto => '已從照片中辨識，不準確可以更改';

  @override
  String get colorLimitHint => '最多 3 種，第一種為主色';

  @override
  String get seasonLabel => '季節';

  @override
  String get purposeLabel => '場合';

  @override
  String get brandLabel => '品牌';

  @override
  String get brandExample => '例如：ZARA';

  @override
  String get materialLabel => '材質';

  @override
  String get patternLabel => '圖案';

  @override
  String get tagLabel => '標籤';

  @override
  String get tagNote => '地點、場合等，自由填寫';

  @override
  String get washCycleLabel => '清洗週期';

  @override
  String get washCycleOnHint => '穿滿設定的次數後，會標示為「需清洗」。';

  @override
  String get washCycleOffHint => '不計次數，需要洗時自行放入洗衣籃。';

  @override
  String get careMethodLabel => '洗滌方式';

  @override
  String get careMethodHint => '請以衣物上的洗標為準。不確定的話，保留「未指定」即可。';

  @override
  String get purchaseDate => '購買日期';

  @override
  String get saving => '儲存中…';

  @override
  String get saveChanges => '儲存變更';

  @override
  String get addItemSubmit => '新增衣物';

  @override
  String get saveAndAddNext => '儲存並新增下一件';

  @override
  String get moreInfoOptional => '更多資訊（選填）';

  @override
  String get moreInfoSummary => '品牌 · 材質 · 圖案 · 標籤 · 清洗週期 · 洗滌方式 · 購買日期';

  @override
  String get trackByWears => '依穿著次數管理';

  @override
  String get pickPurchaseDate => '選擇購買日期';

  @override
  String sortingPhotosProgress(int done, int total) {
    return '正在處理照片… $done / $total';
  }

  @override
  String get sortingPhotosHint => '正在去除背景並辨識顏色';

  @override
  String get saveFailed => '無法儲存，請再試一次。';

  @override
  String sortedItems(int n) {
    return '已整理 $n 件衣物';
  }

  @override
  String get sortItemsTitle => '整理衣物';

  @override
  String get later => '稍後再說';

  @override
  String get saveAndFinish => '儲存並結束';

  @override
  String get saveAndNext => '儲存並繼續';

  @override
  String get nothingToSort => '沒有待整理的衣物';

  @override
  String get goBackButton => '返回';

  @override
  String get allSeasons => '四季';

  @override
  String suggestedSeasons(String seasons) {
    return '建議：$seasons';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseFromAlbum => '從相簿選擇';

  @override
  String get useOriginalPhoto => '使用原始照片';

  @override
  String get useOriginalPhotoHint => '顯示保留背景的原始照片';

  @override
  String get removePhoto => '移除照片';

  @override
  String get changeItemPhoto => '更換衣物照片';

  @override
  String get addItemPhoto => '新增衣物照片';

  @override
  String get addPhotoHint => '加入照片，自動辨識顏色';

  @override
  String get analyzingPhoto => '正在分析照片…';

  @override
  String removeTagLabel(String tag) {
    return '移除標籤 $tag';
  }

  @override
  String get tagExample => '例如：黑色、夏天';

  @override
  String get addTag => '新增標籤';

  @override
  String attachTagLabel(String tag) {
    return '加上標籤 $tag';
  }

  @override
  String get wearCount => '穿著次數';

  @override
  String get decreaseWearCount => '減少穿著次數';

  @override
  String get increaseWearCount => '增加穿著次數';

  @override
  String itemUnarchived(String name) {
    return '「$name」已放回衣櫥';
  }

  @override
  String get unarchiveFailed => '無法放回衣櫥，請再試一次。';

  @override
  String get archiveTitle => '收納箱';

  @override
  String get archiveLoadFailed => '無法載入收納箱';

  @override
  String get archiveIntro => '收納的衣物不會出現在衣櫥、首頁統計和洗衣籃中。\n穿著和清洗紀錄會保留。';

  @override
  String get archiveEmpty => '沒有收納的衣物';

  @override
  String archivedOn(String date) {
    return '收納於 $date';
  }

  @override
  String totalWearsMeta(int n) {
    return '共穿 $n 次';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return '查看 $name，$category，$meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return '將 $name 放回衣櫥';
  }

  @override
  String get unarchiveShort => '放回';

  @override
  String get homeLoadFailed => '無法載入衣櫥資訊';

  @override
  String homeGreeting(String greeting) {
    return '$greeting，策展人';
  }

  @override
  String get todaysWardrobe => '今日衣櫥';

  @override
  String get laundryLoadFailed => '無法載入洗衣籃';

  @override
  String get laundryBasket => '洗衣籃';

  @override
  String itemsWaiting(int n) {
    return '$n 件待洗';
  }

  @override
  String moreItems(int n) {
    return '還有 $n 件';
  }

  @override
  String get openLaundry => '前往洗衣 ›';

  @override
  String expertTip(String tip) {
    return '專家建議：$tip';
  }

  @override
  String get laundryPreviewEmpty => '洗衣籃是空的。在衣櫥中長按衣物，或在衣物詳情中點一下「洗衣籃」，就會放到這裡。';

  @override
  String sortPending(int n) {
    return '$n 件待整理';
  }

  @override
  String get sortPendingHint => '點選分類、顏色和季節';

  @override
  String get statTotal => '全部衣物';

  @override
  String get statClean => '乾淨衣物';

  @override
  String get statNeedsCare => '需清洗';

  @override
  String get logWearFailed => '無法記錄穿著，請再試一次。';

  @override
  String get noLoggableItems => '沒有可記錄的衣物';

  @override
  String loggedItemsForDay(String day, int n) {
    return '已記錄 $n 件 · $day';
  }

  @override
  String get undo => '復原';

  @override
  String get wearLogUndone => '已取消穿著紀錄';

  @override
  String get itemsLoadFailed => '無法載入衣物';

  @override
  String get todayWearTitle => '今日穿著';

  @override
  String get todayWearEmptyHint => '新增衣物後，就能在這裡直接記錄穿著。';

  @override
  String get todayWearHint => '點選今天穿的衣物，一次記錄。';

  @override
  String get addFirstItem => '新增第一件衣物';

  @override
  String get logging => '記錄中…';

  @override
  String logTodayItems(int n) {
    return '記錄今天的 $n 件';
  }

  @override
  String get dateAndNote => '日期與備註';

  @override
  String selectItemLabel(String name) {
    return '選擇 $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return '已記錄穿著 · $day';
  }

  @override
  String get undoWearFailed => '無法取消穿著紀錄，請再試一次。';

  @override
  String get changeWearDateFailed => '無法更改日期，請再試一次。';

  @override
  String wearDateChanged(String date) {
    return '日期已改為 $date';
  }

  @override
  String get changeBasketFailed => '無法更新洗衣籃，請再試一次。';

  @override
  String get removedFromBasket => '已從洗衣籃移出';

  @override
  String get addedToBasket => '已放入洗衣籃';

  @override
  String get editNoteFailed => '無法編輯備註，請再試一次。';

  @override
  String get noteEdited => '備註已更新';

  @override
  String get deleteWearFailed => '無法刪除穿著紀錄，請再試一次。';

  @override
  String get wearDeleted => '穿著紀錄已刪除';

  @override
  String get archiveFailed => '無法收納衣物，請再試一次。';

  @override
  String get itemArchived => '已移至收納箱，紀錄會保留';

  @override
  String get itemBackInWardrobe => '已放回衣櫥';

  @override
  String get deleteItemFailed => '無法刪除衣物，請再試一次。';

  @override
  String get itemDeleted => '已從衣櫥中刪除';

  @override
  String get itemLoadFailed => '無法載入衣物資訊';

  @override
  String get menuEdit => '編輯';

  @override
  String get menuUnarchive => '放回衣櫥';

  @override
  String get menuArchive => '收納';

  @override
  String get menuDelete => '刪除';

  @override
  String get logWear => '記錄穿著';

  @override
  String get logWearShort => '記錄穿著';

  @override
  String get removeFromBasketShort => '移出洗衣籃';

  @override
  String get wearHistory => '穿著歷史';

  @override
  String get archivedStatus => '已收納';

  @override
  String get archivedNotice => '不會出現在衣櫥、首頁統計和洗衣籃中。穿著和清洗紀錄會保留。';

  @override
  String get archiveDialogTitle => '要收納這件衣物嗎？';

  @override
  String get archiveDialogBody =>
      '它將不再出現在衣櫥、首頁統計和洗衣籃中。\n照片以及穿著和清洗紀錄會保留。\n你可以隨時從收納箱放回衣櫥。';

  @override
  String get archiveReasonOptional => '原因（選填）';

  @override
  String get archiveConfirm => '收納';

  @override
  String get deleteWearTitle => '要刪除這筆穿著紀錄嗎？';

  @override
  String get deleteWearBody => '衣物的穿著次數和狀態也會隨之調整。此操作無法復原。';

  @override
  String get delete => '刪除';

  @override
  String get deleteItemTitle => '要刪除這件衣物嗎？';

  @override
  String get deleteItemBody => '照片以及所有穿著和清洗紀錄都會被刪除。\n此操作無法復原。\n如需保留紀錄，請改用「收納」。';

  @override
  String get editNote => '編輯備註';

  @override
  String get editNoteSubtitle => '只修改這筆紀錄的備註，次數和狀態不變。';

  @override
  String get editNoteExample => '例如：戶外活動，有點熱';

  @override
  String get noPhotoHint => '沒有照片 · 可在「編輯」中新增';

  @override
  String get editDate => '修改日期';

  @override
  String get deleteLog => '刪除紀錄';

  @override
  String get historyLoadFailed => '無法載入穿著歷史';

  @override
  String get historyEmpty => '還沒有紀錄。';

  @override
  String get eventWashed => '已清洗';

  @override
  String get wearLog => '穿著紀錄';

  @override
  String get manageLog => '管理紀錄';

  @override
  String get wearsSinceWash => '洗後穿著次數';

  @override
  String wearsOfCycle(int n) {
    return ' /$n次';
  }

  @override
  String washGoal(int n) {
    return '• 目標：穿 $n 次後清洗';
  }

  @override
  String get totalWears => '總穿著次數';

  @override
  String get timesSuffix => '次';

  @override
  String get lastWashed => '上次清洗';

  @override
  String washedItems(int n) {
    return '已清洗 $n 件衣物';
  }

  @override
  String get washFailed => '無法標示為已清洗，請再試一次。';

  @override
  String get laundryIntro => '這裡是你放入的或需要清洗的衣物。\n依顏色和洗滌方式分開洗，洗完後標示完成。';

  @override
  String get washing => '正在標示為已清洗…';

  @override
  String get markSelectedWashed => '將所選標示為已清洗';

  @override
  String laundryWaiting(int n) {
    return '$n 件待洗';
  }

  @override
  String get clearSelection => '取消選取';

  @override
  String get selectAll => '全選';

  @override
  String get laundryEmpty => '沒有要洗的衣物。';

  @override
  String get clearGroup => '取消選取此組';

  @override
  String get selectGroup => '選取此組';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return '查看 $name，$category · $care，已穿 $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimo 備份';

  @override
  String get backupCreating => '正在建立備份檔案';

  @override
  String get backupFailed => '無法備份';

  @override
  String get backupExportFailed => '無法匯出備份檔案';

  @override
  String get backupCanceled => '已取消備份';

  @override
  String get backupExported => '備份檔案已匯出';

  @override
  String backupExportedMissing(int n) {
    return '備份檔案已匯出 · 找不到 $n 張照片';
  }

  @override
  String get restoreCanceled => '已取消還原';

  @override
  String get backupChecking => '正在檢查備份檔案';

  @override
  String get restoreUnavailable => '無法還原';

  @override
  String get restoring => '正在還原';

  @override
  String get restoreFailed => '還原失敗';

  @override
  String restoreDone(int items, int logs) {
    return '備份已還原 · $items 件衣物，$logs 筆紀錄';
  }

  @override
  String get backupErrorFormat => '無法讀取備份檔案。\n檔案可能已損壞，或不是 Closetimo 備份。';

  @override
  String get backupErrorNewer => '此備份由較新版本的 App 建立。\n請更新 App 後再試一次。';

  @override
  String get backupErrorVersion => '不支援此備份格式。';

  @override
  String get backupErrorStorage => '儲存空間不足。\n請釋出一些空間後再試一次。';

  @override
  String get backupErrorIo => '無法處理檔案。\n請稍後再試。';

  @override
  String get backupErrorUnknown => '發生問題。\n請稍後再試。';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\n現有資料沒有變更。';
  }

  @override
  String get restoreDialogTitle => '要從備份還原嗎？';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return '備份：$created\n衣物：$items · 紀錄：$logs · 照片：$photos\n\n目前的衣櫥（衣物：$currentItems · 紀錄：$currentLogs）\n將被清空，並以備份內容取代。\n此操作無法復原。';
  }

  @override
  String get restore => '還原';

  @override
  String get browserOpenFailed => '無法開啟瀏覽器，請稍後再試。';

  @override
  String get settingsLoadFailed => '無法載入設定';

  @override
  String get settingsIntro => '依你的喜好調整 App。';

  @override
  String get manageItemsSection => '衣物管理';

  @override
  String get manageTags => '管理標籤';

  @override
  String get dataSection => '資料';

  @override
  String get dataSectionCaption =>
      '備份檔案只會儲存到你選擇的位置（「檔案」App、iCloud Drive、Google Drive 等），其中包含衣物照片和紀錄。';

  @override
  String get backupData => '備份資料';

  @override
  String get restoreFromBackup => '從備份還原';

  @override
  String get otherSection => '其他';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get appInfo => 'App 版本';

  @override
  String get photoAnalysisSection => '照片分析';

  @override
  String get photoAnalysisCaptionAndroid =>
      '照片只會在這部裝置上分析，不會傳出裝置。Google ML Kit 可能會向 Google 傳送診斷資訊（例如裝置型號和效能指標）。分析結果僅供參考，可隨時更改。';

  @override
  String get photoAnalysisCaption => '照片只會在這部裝置上分析，不會傳送到任何地方。分析結果僅供參考，可隨時更改。';

  @override
  String get suggestPhotoColors => '根據照片建議顏色';

  @override
  String get alwaysOn => '一律開啟';

  @override
  String get autoRemoveBackground => '自動去除照片背景';

  @override
  String get onDeviceAi => '裝置端 AI 詳細分析';

  @override
  String get onDeviceAiPreparing => '裝置端 AI 詳細分析（正在準備模型）';

  @override
  String get onDeviceAiNeedsAppleIntelligence => '開啟 Apple Intelligence 後即可使用';

  @override
  String get curatorInitial => '策';

  @override
  String get curatorName => '策展人';

  @override
  String get curatorSinceToday => '從今天開始，一起打理衣櫥';

  @override
  String curatorMonths(int n) {
    return '已打理衣櫥 $n 個月';
  }

  @override
  String get reminderChangeFailed => '無法更改提醒設定，請再試一次。';

  @override
  String get notificationsDeniedTitle => '通知未開啟';

  @override
  String get notificationsDeniedBody => '請在手機設定中允許 Closetimo 傳送通知，然後重新開啟此項目。';

  @override
  String get close => '關閉';

  @override
  String get openSettings => '開啟設定';

  @override
  String get openSettingsFailed => '無法開啟手機設定。';

  @override
  String get remindersSection => '提醒';

  @override
  String get remindersCaption => '只在這部裝置上排程，不需連網。';

  @override
  String get laundryReminder => '洗衣提醒';

  @override
  String get laundryReminderDescription => '有衣物要洗時提醒你';

  @override
  String get weeklyReport => '每週衣櫥報告';

  @override
  String get weeklyReportDescription => '每週日回顧一週穿著';

  @override
  String get unwornReminder => '久未穿著的衣物';

  @override
  String unwornReminderDescription(int days) {
    return '每月第一個週六，提醒超過 $days 天沒穿的衣物';
  }

  @override
  String get reminderTime => '提醒時間';

  @override
  String get reminderTimeHint => '所有已開啟的提醒都會在此時間傳送。';

  @override
  String get mergeTagsTitle => '要合併標籤嗎？';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '「$from」（$fromCount 件）將合併到「$to」（$toCount 件）。同時帶有兩者的衣物，只會保留一個標籤。';
  }

  @override
  String get merge => '合併';

  @override
  String get changeTagFailed => '無法更改標籤，請再試一次。';

  @override
  String tagMerged(String tag) {
    return '已合併到「$tag」';
  }

  @override
  String tagRenamed(String tag) {
    return '已重新命名為「$tag」';
  }

  @override
  String deleteTagTitle(String tag) {
    return '要刪除標籤「$tag」嗎？';
  }

  @override
  String deleteTagBody(int n) {
    return '將從 $n 件衣物上移除此標籤。衣物和穿著紀錄會保留。';
  }

  @override
  String get deleteTagConfirm => '刪除';

  @override
  String get deleteTagFailed => '無法刪除標籤，請再試一次。';

  @override
  String tagDeleted(String tag) {
    return '標籤「$tag」已刪除';
  }

  @override
  String get tagsLoadFailed => '無法載入標籤';

  @override
  String get tagManageIntro =>
      '重新命名標籤後，所有帶此標籤的衣物都會更新。改為已有的名稱會合併兩個標籤。刪除標籤不會影響衣物和穿著紀錄。';

  @override
  String get tagsEmpty => '還沒有標籤。\n可在編輯衣物時新增，或在衣櫥中選取多件衣物新增。';

  @override
  String itemCount(int n) {
    return '$n 件';
  }

  @override
  String renameTagLabel(String tag) {
    return '重新命名「$tag」';
  }

  @override
  String deleteTagLabel(String tag) {
    return '刪除「$tag」';
  }

  @override
  String get renameTagTitle => '重新命名標籤';

  @override
  String get newName => '新名稱';

  @override
  String get change => '重新命名';

  @override
  String bucketAll(String bucket) {
    return '全部$bucket';
  }

  @override
  String get readyToWear => '可以穿';

  @override
  String seasonItems(String season) {
    return '$season衣物';
  }

  @override
  String get all => '全部';

  @override
  String get noTagToRemove => '這些衣物都沒有此標籤';

  @override
  String get tagAlreadyAttached => '所有衣物都已有此標籤';

  @override
  String tagRemovedFromItems(int n, String tag) {
    return '已從 $n 件衣物移除標籤 $tag';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    return '已為 $n 件衣物加上標籤 $tag';
  }

  @override
  String editTagsForSelected(int n) {
    return '編輯 $n 件衣物的標籤';
  }

  @override
  String get tagsToAdd => '要加上的標籤';

  @override
  String get newTagHint => '新標籤（例如：黑色、夏天）';

  @override
  String get attach => '加上';

  @override
  String get attachExistingTags => '加上用過的標籤';

  @override
  String get detachFromSelected => '從所選衣物移除';

  @override
  String detachTagLabel(String tag, int n) {
    return '移除標籤 $tag，$n 件';
  }

  @override
  String get detachTagHint => '移除標籤不會影響衣物和穿著紀錄。';

  @override
  String processingCount(int n) {
    return '正在處理 $n 件…';
  }

  @override
  String selectedCount(int n) {
    return '已選 $n 件';
  }

  @override
  String filterSummaryLabel(String summary) {
    return '篩選：$summary';
  }

  @override
  String get resetSelection => '清除';

  @override
  String get exitSelection => '結束選取';

  @override
  String get actionFailed => '無法完成操作，請再試一次。';

  @override
  String get logWearFailedKeepSelection => '無法記錄穿著，已保留你的選取項目。';

  @override
  String skippedItems(int n) {
    return '（略過 $n 件）';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    return '已記錄 $n 件 · $day$skipped';
  }

  @override
  String get addToBasketFailed => '無法放入洗衣籃，請再試一次。';

  @override
  String get allInBasketAlready => '所選衣物都已在洗衣籃中';

  @override
  String itemsAddedToBasket(int n) {
    return '已將 $n 件衣物放入洗衣籃';
  }

  @override
  String get noSearchResults => '沒有符合條件的衣物。';

  @override
  String get wardrobeEmpty => '還沒有衣物。\n點一下上方的 + 新增第一件吧。';

  @override
  String get myWardrobe => '我的衣櫥';

  @override
  String get wardrobeIntro => '依清潔狀態和穿著頻率整理的專屬收藏。';

  @override
  String get wardrobeLoadFailed => '無法載入衣櫥';

  @override
  String get addToBasketShort => '放入洗衣籃';

  @override
  String get detailFilter => '篩選';

  @override
  String get detailFilterHint => '同一列符合任一項即可，不同列之間需同時符合。';

  @override
  String showItems(int n) {
    return '查看 $n 件';
  }

  @override
  String resultCount(int n) {
    return '共 $n 件';
  }

  @override
  String get resetFilters => '重設篩選';

  @override
  String get todayWearLogged => '已記錄今天的穿著';

  @override
  String quickActionsLabel(String name) {
    return '$name 的快速操作';
  }

  @override
  String get removeFromBasket => '移出洗衣籃';

  @override
  String get addToBasket => '放入洗衣籃';

  @override
  String get findByTag => '依標籤尋找';

  @override
  String get findByTagHint => '顯示帶有任一所選標籤的衣物，可與分類和場合篩選同時使用。';

  @override
  String get showAll => '顯示全部';

  @override
  String applyTags(int n) {
    return '套用 $n 個標籤';
  }

  @override
  String detailFilterActive(int n) {
    return '篩選，已套用 $n 項';
  }

  @override
  String seasonFilterHint(String season) {
    return '季節包含$season或未設定季節的衣物。';
  }

  @override
  String get readyFilterHint => '還不需要清洗且不在洗衣籃中的衣物。結果以紀錄為準，實際狀況請自行確認。';

  @override
  String get searchHint => '搜尋名稱、顏色、品牌、標籤';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String tagFilterSingle(String tag) {
    return '標籤：$tag';
  }

  @override
  String tagFilterCount(int n) {
    return '$n 個標籤';
  }

  @override
  String get sortStatusShort => '狀態';

  @override
  String get sortRecentShort => '最近穿著';

  @override
  String get sortMostWornShort => '最常穿';

  @override
  String get sortStatus => '排序：狀態（乾淨優先）';

  @override
  String get sortRecent => '排序：最近穿著';

  @override
  String get sortMostWorn => '排序：最常穿';

  @override
  String get sortPicker => '選擇排序方式';

  @override
  String sortLabel(String sort) {
    return '排序：$sort';
  }

  @override
  String initFailed(String error) {
    return '無法啟動 App。\n$error';
  }

  @override
  String get subTypeTshirt => 'T恤';

  @override
  String get subTypeShirt => '襯衫';

  @override
  String get subTypeKnit => '針織衫';

  @override
  String get subTypeSweatshirt => '大學T';

  @override
  String get subTypeHoodie => '帽T';

  @override
  String get subTypeSleeveless => '無袖上衣';

  @override
  String get subTypePolo => 'Polo衫';

  @override
  String get subTypeJeans => '牛仔褲';

  @override
  String get subTypeSlacks => '西裝褲';

  @override
  String get subTypeCottonPants => '休閒褲';

  @override
  String get subTypeShorts => '短褲';

  @override
  String get subTypeSkirt => '裙子';

  @override
  String get subTypeJogger => '運動褲';

  @override
  String get subTypeLeggings => '內搭褲';

  @override
  String get subTypeCoat => '大衣';

  @override
  String get subTypePadding => '羽絨外套';

  @override
  String get subTypeJacket => '夾克';

  @override
  String get subTypeBlazer => '西裝外套';

  @override
  String get subTypeJumper => '休閒外套';

  @override
  String get subTypeCardigan => '針織外套';

  @override
  String get subTypeVest => '背心';

  @override
  String get subTypeDress => '洋裝';

  @override
  String get subTypeJumpsuit => '連身褲';

  @override
  String get subTypeSneakers => '運動鞋';

  @override
  String get subTypeDressShoes => '皮鞋';

  @override
  String get subTypeBoots => '靴子';

  @override
  String get subTypeSandals => '涼鞋·拖鞋';

  @override
  String get subTypeLoafers => '樂福鞋';

  @override
  String get subTypeBackpack => '後背包';

  @override
  String get subTypeShoulderBag => '肩背包';

  @override
  String get subTypeToteBag => '托特包';

  @override
  String get subTypeCrossBag => '斜背包';

  @override
  String get subTypeClutch => '手拿包';

  @override
  String get subTypeHat => '帽子';

  @override
  String get subTypeScarf => '圍巾';

  @override
  String get subTypeBelt => '皮帶';

  @override
  String get subTypeGloves => '手套';

  @override
  String get subTypeSocks => '襪子';

  @override
  String get subTypeJewelry => '飾品';

  @override
  String get subTypeWatch => '手錶';

  @override
  String get subTypeEyewear => '眼鏡·墨鏡';

  @override
  String get subTypeTie => '領帶';

  @override
  String get colorBlack => '黑色';

  @override
  String get colorWhite => '白色';

  @override
  String get colorGray => '灰色';

  @override
  String get colorIvory => '象牙白';

  @override
  String get colorBeige => '米色';

  @override
  String get colorCamel => '駝色';

  @override
  String get colorBrown => '棕色';

  @override
  String get colorNavy => '深藍色';

  @override
  String get colorBlue => '藍色';

  @override
  String get colorSkyblue => '淺藍色';

  @override
  String get colorDenim => '牛仔藍';

  @override
  String get colorGreen => '綠色';

  @override
  String get colorKhaki => '軍綠色';

  @override
  String get colorRed => '紅色';

  @override
  String get colorBurgundy => '酒紅色';

  @override
  String get colorPink => '粉紅色';

  @override
  String get colorPurple => '紫色';

  @override
  String get colorYellow => '黃色';

  @override
  String get colorOrange => '橘色';

  @override
  String get materialCotton => '棉';

  @override
  String get materialWool => '羊毛·針織';

  @override
  String get materialCashmere => '喀什米爾';

  @override
  String get materialDenim => '丹寧';

  @override
  String get materialLeather => '皮革';

  @override
  String get materialLinen => '亞麻';

  @override
  String get materialSilk => '絲綢';

  @override
  String get materialSynthetic => '機能·合成纖維';

  @override
  String get patternSolid => '素色';

  @override
  String get patternStripe => '條紋';

  @override
  String get patternCheck => '格紋';

  @override
  String get patternDot => '點點';

  @override
  String get patternGraphic => '印花·Logo';

  @override
  String get patternFloral => '花卉';

  @override
  String get categoryOuter => '外套';

  @override
  String get categoryTop => '上衣';

  @override
  String get categoryBottom => '下身';

  @override
  String get categoryOnepiece => '連身裝';

  @override
  String get categoryShoes => '鞋子';

  @override
  String get categoryBag => '包包';

  @override
  String get categoryAccessory => '配件';

  @override
  String get categoryActivewear => '運動服';

  @override
  String get categoryEtc => '其他';

  @override
  String get categoryUncategorized => '未分類';

  @override
  String get bucketOthers => '其他類別';

  @override
  String get seasonSpring => '春季';

  @override
  String get seasonSummer => '夏季';

  @override
  String get seasonAutumn => '秋季';

  @override
  String get seasonWinter => '冬季';

  @override
  String get archiveReasonNone => '未註明原因';

  @override
  String get archiveReasonSeasonal => '換季收納';

  @override
  String get archiveReasonNoLongerOwned => '已不再擁有';

  @override
  String get purposeSport => '運動';

  @override
  String get purposeDaily => '日常';

  @override
  String get purposeWork => '上班';

  @override
  String get purposeOuting => '外出·聚會';

  @override
  String get purposeFormal => '正式';

  @override
  String get purposeTravel => '旅行';

  @override
  String get purposeHome => '居家';

  @override
  String get careDryClean => '乾洗';

  @override
  String get careMachine => '機洗';

  @override
  String get careHandWash => '手洗';

  @override
  String get careUnspecified => '未指定';

  @override
  String get washGroupHandCare => '手洗·乾洗';

  @override
  String get washGroupDenim => '丹寧';

  @override
  String get washGroupLight => '白色·淺色';

  @override
  String get washGroupDark => '深色·彩色';

  @override
  String get washGroupUnsorted => '未設定顏色';

  @override
  String get untitledItem => '未命名衣物';

  @override
  String get autoNameGenericItem => '衣物';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$color$kind';
  }

  @override
  String get greetingMorning => '早安';

  @override
  String get greetingAfternoon => '午安';

  @override
  String get greetingEvening => '晚安';

  @override
  String daysAgo(int n) {
    return '$n 天前';
  }

  @override
  String get reminderLaundryTitle => '該洗衣服了';

  @override
  String reminderLaundryBody(int n) {
    return '有 $n 件衣物等待清洗。';
  }

  @override
  String get reminderWeeklyTitle => '本週衣櫥報告';

  @override
  String get reminderWeeklyEmptyBody => '本週還沒有穿著紀錄，從今天穿的衣物開始吧。';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return '本週穿了 $items 件衣物，共 $wears 次。';
  }

  @override
  String get reminderUnwornTitle => '有些衣物好久沒穿了';

  @override
  String reminderUnwornBody(int days, int n) {
    return '有 $n 件衣物超過 $days 天沒穿了，拿出來看看吧。';
  }

  @override
  String filterOr(String a, String b) {
    return '$a或$b';
  }

  @override
  String filterColors(String values) {
    return '顏色：$values';
  }

  @override
  String filterSeasons(String values) {
    return '季節：$values';
  }

  @override
  String filterPurpose(String value) {
    return '場合：$value';
  }

  @override
  String filterTags(String values) {
    return '標籤：$values';
  }

  @override
  String filterQuery(String query) {
    return '搜尋「$query」';
  }

  @override
  String get iosCameraUsage => 'Closetimo 需要使用相機拍攝衣物照片並加入衣櫥。照片只會儲存在這部裝置上。';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo 需要取用照片，讓你選擇衣物照片並加入衣櫥。所選照片只會儲存在這部裝置上。';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t恤,t-shirt,短袖,短t,長袖t恤,長t;shirt=襯衫,女襯衫,雪紡衫,罩衫,格子襯衫;knit=針織衫,毛衣,針織上衣,羊毛衫,高領毛衣,套頭毛衣;sweatshirt=大學t,大學服,衛衣;hoodie=帽t,連帽t恤,連帽上衣,連帽衛衣;sleeveless=無袖上衣,無袖,坦克背心,細肩帶,小可愛,吊帶背心;polo=polo衫,polo;jeans=牛仔褲,丹寧褲;slacks=西裝褲,西褲;cotton_pants=休閒褲,卡其褲,工作褲;shorts=短褲,熱褲,牛仔短褲;skirt=裙子,短裙,長裙,半身裙,百褶裙,牛仔裙;jogger=運動褲,棉褲,縮口褲;leggings=內搭褲,緊身褲,瑜珈褲;coat=大衣,風衣,毛呢大衣,風衣外套,大衣外套,羊毛外套,毛呢外套;padding=羽絨外套,羽絨衣,羽絨服,鋪棉外套;jacket=夾克,防風外套,牛仔外套,皮衣,皮外套,皮夾克,丹寧外套,衝鋒衣;blazer=西裝外套,西裝;jumper=休閒外套,飛行外套,棒球外套,連帽外套,外套;cardigan=針織外套,開襟衫,開襟外套,開襟毛衣;vest=背心,西裝背心,羽絨背心,針織背心,毛線背心;dress=洋裝,連身裙,連衣裙,禮服,旗袍,吊帶裙,背心裙;jumpsuit=連身褲,吊帶褲,連體褲;sneakers=運動鞋,球鞋,休閒鞋,慢跑鞋,帆布鞋,小白鞋;dress_shoes=皮鞋,高跟鞋,牛津鞋,跟鞋;boots=靴子,短靴,長靴,馬丁靴,雪靴;sandals=涼鞋,拖鞋,夾腳拖,涼拖鞋;loafers=樂福鞋;backpack=後背包,雙肩包,書包;shoulder_bag=肩背包,單肩包,腋下包,單肩背包;tote_bag=托特包,帆布袋,帆布包,手提包;cross_bag=斜背包,郵差包,側背包,胸包;clutch=手拿包,晚宴包;hat=帽子,棒球帽,鴨舌帽,漁夫帽,毛帽,貝雷帽,草帽;scarf=圍巾,絲巾,披肩,圍脖;belt=皮帶,腰帶;gloves=手套;socks=襪子,短襪,長襪,棉襪,絲襪;jewelry=飾品,首飾,項鍊,戒指,耳環,手鍊,手環;watch=手錶,腕錶;eyewear=眼鏡,墨鏡,太陽眼鏡;tie=領帶,領結';

  @override
  String get nameKeywordsColors =>
      'black=黑色,黑,純黑;white=白色,白,純白;gray=灰色,灰,深灰,淺灰,炭灰;ivory=象牙白,象牙色,奶油色,奶白,米白,米白色;beige=米色,杏色,燕麥色,卡其色,卡其;camel=駝色,駝,焦糖色;brown=棕色,棕,咖啡色,褐色,巧克力色;navy=深藍色,深藍,藏青色,藏青,海軍藍,丈青,丈青色;blue=藍色,藍,寶藍,寶藍色,鈷藍;skyblue=淺藍色,淺藍,天藍,天藍色,水藍,水藍色;denim=牛仔藍,牛仔,丹寧;green=綠色,綠,墨綠,墨綠色;khaki=軍綠色,軍綠,橄欖綠,橄欖色;red=紅色,紅,大紅,正紅;burgundy=酒紅色,酒紅,勃根地;pink=粉紅色,粉紅,粉色,淺粉;purple=紫色,紫,薰衣草紫,淡紫;yellow=黃色,黃,薑黃,薑黃色,芥末黃;orange=橘色,橘,橙色,橘紅';

  @override
  String get nameKeywordsMaterials =>
      'cotton=純棉,全棉,棉質,棉布;wool=羊毛,毛呢,美麗諾,羊毛混紡;cashmere=喀什米爾,羊絨,山羊絨;denim=牛仔,牛仔布,丹寧,牛仔褲;leather=皮革,真皮,牛皮,羊皮,麂皮,皮衣,皮夾克,皮褲,皮裙;linen=亞麻,棉麻,麻料;silk=絲綢,真絲,蠶絲,緞面,絲質;synthetic=尼龍,聚酯纖維,刷毛,搖粒絨,快乾,排汗,機能布料,gore-tex';

  @override
  String get nameKeywordsPatterns =>
      'solid=素色,素面,單色;stripe=條紋,橫條紋,直條紋;check=格紋,格子,格子襯衫,千鳥格,蘇格蘭格;dot=點點,圓點,波點;graphic=印花,標誌,logo,字母;floral=花卉,碎花,花朵';

  @override
  String get laundryTip1 => '亞麻衣物用冷水洗，更能保護天然纖維。';

  @override
  String get laundryTip2 => '喀什米爾針織衫手洗後，請平鋪在陰涼處晾乾。';

  @override
  String get laundryTip3 => '牛仔衣物翻面後用冷水洗，可以減緩褪色。';

  @override
  String get laundryTip4 => '絲綢襯衫用中性洗劑手洗最安心。';

  @override
  String get laundryTip5 => '深色衣物依顏色分開，第一次清洗時單獨洗。';

  @override
  String get laundryTip6 => '羊毛大衣在換季時乾洗，再存放在通風處。';

  @override
  String get laundryTip7 => '白色T恤在陽光下短暫晾曬，有助於保持亮白。';

  @override
  String get laundryTip8 => '毛巾、寢具等厚重織物分開洗，可以減少摩擦。';

  @override
  String get laundryTip9 => '稍微縮短脫水時間，對衣物更溫和。';

  @override
  String get laundryTip10 => '外出回來後，先通風 30 分鐘再放進衣櫥，較不易殘留異味。';
}
