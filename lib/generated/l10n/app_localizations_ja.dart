// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get itemDetailTitle => 'アイテム詳細';

  @override
  String get editItemTitle => 'アイテムを編集';

  @override
  String get reminderChannelName => 'クローゼットのお知らせ';

  @override
  String get reminderChannelDescription => '洗濯、週間レポート、しばらく着ていない服のお知らせ';

  @override
  String get errorDataSafeRetry => '保存済みのデータはそのままです。もう一度お試しください。';

  @override
  String get retry => '再試行';

  @override
  String get navHome => 'ホーム';

  @override
  String get navWardrobe => 'クローゼット';

  @override
  String get navLaundry => '洗濯';

  @override
  String get settingsTitle => '設定';

  @override
  String colorSwatchLabel(String color) {
    return 'カラー：$color';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get statusClean => 'きれい';

  @override
  String get statusNeedsWash => '要洗濯';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => '戻る';

  @override
  String get addItemAction => '服を追加';

  @override
  String get wearDate => '着用日';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return '$dayの着用';
  }

  @override
  String wearSheetMultiHint(int n) {
    return '選択した$n点を同じ日付で記録します。メモは空欄でもかまいません。';
  }

  @override
  String get wearSheetSingleHint => 'ひとことメモを残せます。空欄でもかまいません。';

  @override
  String get wearNoteExample => '例：会社で打ち合わせ、少し暑かった';

  @override
  String logItemsButton(int n) {
    return '$n点を記録';
  }

  @override
  String get logButton => '記録';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get pickDate => '日付を選択';

  @override
  String get itemNotFound => 'アイテムが見つかりません';

  @override
  String get photoLoadFailed => '写真を読み込めませんでした。写真へのアクセス許可をご確認ください。';

  @override
  String get photoAddFailed => '写真を追加できませんでした。もう一度お試しください。';

  @override
  String batchCreated(int n) {
    return '$n点を追加しました。1点ずつ整理しますか？';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    return '$n点を追加しました。写真$failed枚は追加できませんでした';
  }

  @override
  String get discardFormTitle => '入力をやめますか？';

  @override
  String get discardFormBody => 'ここまでに入力した内容は失われます。';

  @override
  String get keepEditing => '入力を続ける';

  @override
  String get discard => '破棄';

  @override
  String get editFailed => '変更を保存できませんでした。もう一度お試しください。';

  @override
  String get addFailed => 'アイテムを追加できませんでした。もう一度お試しください。';

  @override
  String get itemUpdated => 'アイテムを更新しました';

  @override
  String get savedAddNext => '保存しました。次の服を追加しましょう';

  @override
  String get itemAdded => 'クローゼットに追加しました';

  @override
  String get required => '必須';

  @override
  String get nameOrPhotoHint => '名前か写真のどちらかだけでも大丈夫です';

  @override
  String autoNameHint(String name) {
    return '空欄の場合は「$name」として保存します';
  }

  @override
  String get editItemSubtitle => 'アイテムを編集';

  @override
  String get newItemSubtitle => '新しいアイテム';

  @override
  String get save => '保存';

  @override
  String get addMultiplePhotos => 'まとめて追加';

  @override
  String get itemNameLabel => '名前';

  @override
  String get itemNameExample => '例：ベージュのウールコート';

  @override
  String get categoryLabel => 'カテゴリー';

  @override
  String get optional => '任意';

  @override
  String get subTypeLabel => '種類';

  @override
  String get categoryHint => '決まっていなければ、未分類のままでも大丈夫です。';

  @override
  String get colorLabel => 'カラー';

  @override
  String get pickedFromPhoto => '写真から選びました。違っていたら変更してください';

  @override
  String get colorLimitHint => '3色まで。最初の色がメインカラーです';

  @override
  String get seasonLabel => '季節';

  @override
  String get purposeLabel => 'シーン';

  @override
  String get brandLabel => 'ブランド';

  @override
  String get brandExample => '例：ZARA';

  @override
  String get materialLabel => '素材';

  @override
  String get patternLabel => '柄';

  @override
  String get tagLabel => 'タグ';

  @override
  String get tagNote => '場所やシーンなど自由に';

  @override
  String get washCycleLabel => '洗濯の目安';

  @override
  String get washCycleOnHint => '設定した回数着ると「要洗濯」と表示されます。';

  @override
  String get washCycleOffHint => '回数に関係なく、洗いたいときに自分で洗濯かごに入れます。';

  @override
  String get careMethodLabel => 'お手入れ方法';

  @override
  String get careMethodHint => '実際のお手入れは、服の洗濯表示に従ってください。わからなければ未指定のままでも大丈夫です。';

  @override
  String get purchaseDate => '購入日';

  @override
  String get saving => '保存中…';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get addItemSubmit => '追加する';

  @override
  String get saveAndAddNext => '保存して次を追加';

  @override
  String get moreInfoOptional => '詳細情報（任意）';

  @override
  String get moreInfoSummary => 'ブランド · 素材 · 柄 · タグ · 洗濯の目安 · お手入れ方法 · 購入日';

  @override
  String get trackByWears => '着用回数で管理';

  @override
  String get pickPurchaseDate => '購入日を選択';

  @override
  String sortingPhotosProgress(int done, int total) {
    return '写真を準備中… $done / $total';
  }

  @override
  String get sortingPhotosHint => '背景を消して、カラーを選んでいます';

  @override
  String get saveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String sortedItems(int n) {
    return '$n点を整理しました';
  }

  @override
  String get sortItemsTitle => 'アイテムを整理';

  @override
  String get later => 'あとで';

  @override
  String get saveAndFinish => '保存して終了';

  @override
  String get saveAndNext => '保存して次へ';

  @override
  String get nothingToSort => '整理するアイテムはありません';

  @override
  String get goBackButton => '戻る';

  @override
  String get allSeasons => 'オールシーズン';

  @override
  String suggestedSeasons(String seasons) {
    return 'おすすめ：$seasons';
  }

  @override
  String get takePhoto => '写真を撮る';

  @override
  String get chooseFromAlbum => 'アルバムから選択';

  @override
  String get useOriginalPhoto => '元の写真を使う';

  @override
  String get useOriginalPhotoHint => '背景を消さず、撮影したままの写真を表示します';

  @override
  String get removePhoto => '写真を削除';

  @override
  String get changeItemPhoto => 'アイテムの写真を変更';

  @override
  String get addItemPhoto => 'アイテムの写真を追加';

  @override
  String get addPhotoHint => '写真を追加すると、カラーを自動で選びます';

  @override
  String get analyzingPhoto => '写真を分析中…';

  @override
  String removeTagLabel(String tag) {
    return 'タグ「$tag」を外す';
  }

  @override
  String get tagExample => '例：黒、夏';

  @override
  String get addTag => 'タグを追加';

  @override
  String attachTagLabel(String tag) {
    return 'タグ「$tag」を付ける';
  }

  @override
  String get wearCount => '着用回数';

  @override
  String get decreaseWearCount => '着用回数を減らす';

  @override
  String get increaseWearCount => '着用回数を増やす';

  @override
  String itemUnarchived(String name) {
    return '「$name」をクローゼットに戻しました';
  }

  @override
  String get unarchiveFailed => 'クローゼットに戻せませんでした。もう一度お試しください。';

  @override
  String get archiveTitle => 'アーカイブ';

  @override
  String get archiveLoadFailed => 'アーカイブを読み込めませんでした';

  @override
  String get archiveIntro =>
      'アーカイブした服は、クローゼット・ホームの統計・洗濯かごに表示されません。\n着用と洗濯の記録はそのまま残ります。';

  @override
  String get archiveEmpty => 'アーカイブした服はありません';

  @override
  String archivedOn(String date) {
    return '$dateにアーカイブ';
  }

  @override
  String totalWearsMeta(int n) {
    return '合計$n回着用';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return '$nameの詳細を見る、$category、$meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return '$nameをクローゼットに戻す';
  }

  @override
  String get unarchiveShort => '戻す';

  @override
  String get homeLoadFailed => 'クローゼットを読み込めませんでした';

  @override
  String homeGreeting(String greeting) {
    return '$greeting、キュレーターさん';
  }

  @override
  String get todaysWardrobe => '今日のクローゼット';

  @override
  String get laundryLoadFailed => '洗濯かごを読み込めませんでした';

  @override
  String get laundryBasket => '洗濯かご';

  @override
  String itemsWaiting(int n) {
    return '$n点が洗濯待ち';
  }

  @override
  String moreItems(int n) {
    return 'ほか$n点';
  }

  @override
  String get openLaundry => '洗濯画面へ ›';

  @override
  String expertTip(String tip) {
    return 'プロのコツ：$tip';
  }

  @override
  String get laundryPreviewEmpty =>
      '洗濯かごは空です。クローゼットで服を長押しするか、詳細画面で「洗濯かご」をタップすると、ここに集まります。';

  @override
  String sortPending(int n) {
    return '未整理 $n点';
  }

  @override
  String get sortPendingHint => 'タップでカテゴリー・カラー・季節を設定';

  @override
  String get statTotal => 'すべての服';

  @override
  String get statClean => 'きれいな服';

  @override
  String get statNeedsCare => '要洗濯';

  @override
  String get logWearFailed => '着用を記録できませんでした。もう一度お試しください。';

  @override
  String get noLoggableItems => '記録できるアイテムがありません';

  @override
  String loggedItemsForDay(String day, int n) {
    return '$n点の着用を記録しました · $day';
  }

  @override
  String get undo => '元に戻す';

  @override
  String get wearLogUndone => '着用記録を取り消しました';

  @override
  String get itemsLoadFailed => 'アイテムを読み込めませんでした';

  @override
  String get todayWearTitle => '今日着た服';

  @override
  String get todayWearEmptyHint => '服を追加すると、ここからすぐに着用を記録できます。';

  @override
  String get todayWearHint => '着た服をタップして選び、まとめて記録しましょう。';

  @override
  String get addFirstItem => '最初の服を追加';

  @override
  String get logging => '記録中…';

  @override
  String logTodayItems(int n) {
    return '今日の$n点を記録';
  }

  @override
  String get dateAndNote => '日付・メモ';

  @override
  String selectItemLabel(String name) {
    return '$nameを選択';
  }

  @override
  String wearLoggedForDay(String day) {
    return '着用を記録しました · $day';
  }

  @override
  String get undoWearFailed => '着用記録を取り消せませんでした。もう一度お試しください。';

  @override
  String get changeWearDateFailed => '着用日を変更できませんでした。もう一度お試しください。';

  @override
  String wearDateChanged(String date) {
    return '着用日を$dateに変更しました';
  }

  @override
  String get changeBasketFailed => '洗濯かごを更新できませんでした。もう一度お試しください。';

  @override
  String get removedFromBasket => '洗濯かごから出しました';

  @override
  String get addedToBasket => '洗濯かごに入れました';

  @override
  String get editNoteFailed => 'メモを編集できませんでした。もう一度お試しください。';

  @override
  String get noteEdited => 'メモを更新しました';

  @override
  String get deleteWearFailed => '着用記録を削除できませんでした。もう一度お試しください。';

  @override
  String get wearDeleted => '着用記録を削除しました';

  @override
  String get archiveFailed => 'アーカイブできませんでした。もう一度お試しください。';

  @override
  String get itemArchived => 'アーカイブに移動しました。記録はそのまま残ります';

  @override
  String get itemBackInWardrobe => 'クローゼットに戻しました';

  @override
  String get deleteItemFailed => 'アイテムを削除できませんでした。もう一度お試しください。';

  @override
  String get itemDeleted => 'クローゼットからアイテムを削除しました';

  @override
  String get itemLoadFailed => 'アイテムを読み込めませんでした';

  @override
  String get menuEdit => '編集';

  @override
  String get menuUnarchive => 'クローゼットに戻す';

  @override
  String get menuArchive => 'アーカイブ';

  @override
  String get menuDelete => '削除';

  @override
  String get logWear => '着用を記録';

  @override
  String get logWearShort => '着用を記録';

  @override
  String get removeFromBasketShort => 'かごから出す';

  @override
  String get wearHistory => '着用履歴';

  @override
  String get archivedStatus => 'アーカイブ中';

  @override
  String get archivedNotice =>
      'クローゼット・ホームの統計・洗濯かごには表示されません。着用と洗濯の記録はそのまま残っています。';

  @override
  String get archiveDialogTitle => 'このアイテムをアーカイブしますか？';

  @override
  String get archiveDialogBody =>
      'クローゼット・ホームの統計・洗濯かごに表示されなくなります。\n写真と、着用・洗濯の記録はそのまま残ります。\nアーカイブからいつでも戻せます。';

  @override
  String get archiveReasonOptional => '理由（任意）';

  @override
  String get archiveConfirm => 'アーカイブ';

  @override
  String get deleteWearTitle => 'この着用記録を削除しますか？';

  @override
  String get deleteWearBody => 'アイテムの着用回数と状態もあわせて調整されます。この操作は取り消せません。';

  @override
  String get delete => '削除';

  @override
  String get deleteItemTitle => 'このアイテムを削除しますか？';

  @override
  String get deleteItemBody =>
      '写真と、着用・洗濯の記録がすべて削除されます。\nこの操作は取り消せません。\n記録を残したい場合は「アーカイブ」をご利用ください。';

  @override
  String get editNote => 'メモを編集';

  @override
  String get editNoteSubtitle => 'この着用記録のメモだけを変更します。回数と状態は変わりません。';

  @override
  String get editNoteExample => '例：屋外イベント、少し暑かった';

  @override
  String get noPhotoHint => '写真なし · 「編集」から追加できます';

  @override
  String get editDate => '日付を編集';

  @override
  String get deleteLog => '記録を削除';

  @override
  String get historyLoadFailed => '着用履歴を読み込めませんでした';

  @override
  String get historyEmpty => 'まだ記録がありません。';

  @override
  String get eventWashed => '洗濯済み';

  @override
  String get wearLog => '着用記録';

  @override
  String get manageLog => '記録を管理';

  @override
  String get wearsSinceWash => '洗濯後の着用回数';

  @override
  String wearsOfCycle(int n) {
    return ' /$n回';
  }

  @override
  String washGoal(int n) {
    return '• 目安：$n回着たら洗濯';
  }

  @override
  String get totalWears => '合計着用回数';

  @override
  String get timesSuffix => '回';

  @override
  String get lastWashed => '前回の洗濯';

  @override
  String washedItems(int n) {
    return '$n点の洗濯が完了しました';
  }

  @override
  String get washFailed => '洗濯済みにできませんでした。もう一度お試しください。';

  @override
  String get laundryIntro =>
      '洗濯かごに入れた服と、洗濯が必要な服です。\n色とお手入れ方法で分けて洗い、終わったら洗濯済みにしましょう。';

  @override
  String get washing => '洗濯済みにしています…';

  @override
  String get markSelectedWashed => '選択した服を洗濯済みにする';

  @override
  String laundryWaiting(int n) {
    return '洗濯待ち $n点';
  }

  @override
  String get clearSelection => '選択を解除';

  @override
  String get selectAll => 'すべて選択';

  @override
  String get laundryEmpty => '洗濯する服はありません。';

  @override
  String get clearGroup => 'グループの選択を解除';

  @override
  String get selectGroup => 'グループを選択';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return '$nameの詳細を見る、$category · $care、着用 $wears/$cycle';
  }

  @override
  String get backupSubject => 'Closetimoのバックアップ';

  @override
  String get backupCreating => 'バックアップファイルを作成しています';

  @override
  String get backupFailed => 'バックアップできませんでした';

  @override
  String get backupExportFailed => 'バックアップファイルを書き出せませんでした';

  @override
  String get backupCanceled => 'バックアップをキャンセルしました';

  @override
  String get backupExported => 'バックアップファイルを書き出しました';

  @override
  String backupExportedMissing(int n) {
    return 'バックアップファイルを書き出しました · 写真$n枚は見つかりませんでした';
  }

  @override
  String get restoreCanceled => '復元をキャンセルしました';

  @override
  String get backupChecking => 'バックアップファイルを確認しています';

  @override
  String get restoreUnavailable => '復元できません';

  @override
  String get restoring => '復元しています';

  @override
  String get restoreFailed => '復元できませんでした';

  @override
  String restoreDone(int items, int logs) {
    return 'バックアップを復元しました · アイテム$items点、記録$logs件';
  }

  @override
  String get backupErrorFormat =>
      'バックアップファイルを読み込めません。\n破損しているか、Closetimoのバックアップではない可能性があります。';

  @override
  String get backupErrorNewer =>
      'このバックアップは、より新しいバージョンのアプリで作成されています。\nアプリをアップデートしてから、もう一度お試しください。';

  @override
  String get backupErrorVersion => '対応していないバックアップ形式です。';

  @override
  String get backupErrorStorage => 'ストレージの空き容量が足りません。\n空きを増やしてから、もう一度お試しください。';

  @override
  String get backupErrorIo => 'ファイルを処理できませんでした。\nしばらくしてから、もう一度お試しください。';

  @override
  String get backupErrorUnknown => '問題が発生しました。\nしばらくしてから、もう一度お試しください。';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\n今あるデータは変更されていません。';
  }

  @override
  String get restoreDialogTitle => 'バックアップから復元しますか？';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'バックアップ：$created\nアイテム：$items点 · 記録：$logs件 · 写真：$photos枚\n\n今のクローゼット（アイテム：$currentItems点 · 記録：$currentLogs件）は\nすべて消去され、バックアップの内容に置き換わります。\nこの操作は取り消せません。';
  }

  @override
  String get restore => '復元';

  @override
  String get browserOpenFailed => 'ブラウザを開けませんでした。しばらくしてから、もう一度お試しください。';

  @override
  String get settingsLoadFailed => '設定を読み込めませんでした';

  @override
  String get settingsIntro => 'アプリを自分好みに調整しましょう。';

  @override
  String get manageItemsSection => 'アイテムの管理';

  @override
  String get manageTags => 'タグを管理';

  @override
  String get dataSection => 'データ';

  @override
  String get dataSectionCaption =>
      'バックアップファイルは、自分で選んだ場所（ファイルアプリ、iCloud Drive、Google Driveなど）にだけ保存されます。アイテムの写真と記録が含まれます。';

  @override
  String get backupData => 'データをバックアップ';

  @override
  String get restoreFromBackup => 'バックアップから復元';

  @override
  String get otherSection => 'その他';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get appInfo => 'アプリのバージョン';

  @override
  String get photoAnalysisSection => '写真の分析';

  @override
  String get photoAnalysisCaptionAndroid =>
      '写真の分析はこのデバイス内だけで行い、写真が外部に送信されることはありません。ただし、Google ML Kitが診断情報（デバイスの機種やパフォーマンス指標など）をGoogleに送信する場合があります。分析結果はあくまで提案なので、いつでも変更できます。';

  @override
  String get photoAnalysisCaption =>
      '写真の分析はこのデバイス内だけで行い、どこにも送信しません。分析結果はあくまで提案なので、いつでも変更できます。';

  @override
  String get suggestPhotoColors => '写真からカラーを提案';

  @override
  String get alwaysOn => '常にオン';

  @override
  String get autoRemoveBackground => '写真の背景を自動で消す';

  @override
  String get onDeviceAi => 'デバイス内AIで詳しく分析';

  @override
  String get onDeviceAiPreparing => 'デバイス内AIで詳しく分析（モデルを準備中）';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Apple Intelligenceをオンにすると使えます';

  @override
  String get curatorInitial => 'キ';

  @override
  String get curatorName => 'キュレーター';

  @override
  String get curatorSinceToday => '今日からスタート';

  @override
  String curatorMonths(int n) {
    return 'キュレーター歴$nか月';
  }

  @override
  String get reminderChangeFailed => 'お知らせの設定を変更できませんでした。もう一度お試しください。';

  @override
  String get notificationsDeniedTitle => '通知がオフになっています';

  @override
  String get notificationsDeniedBody =>
      'スマートフォンの設定でClosetimoの通知を許可してから、もう一度オンにしてください。';

  @override
  String get close => '閉じる';

  @override
  String get openSettings => '設定を開く';

  @override
  String get openSettingsFailed => 'スマートフォンの設定を開けませんでした。';

  @override
  String get remindersSection => 'お知らせ';

  @override
  String get remindersCaption => 'このデバイス内だけで予約し、インターネットは使いません。';

  @override
  String get laundryReminder => '洗濯のお知らせ';

  @override
  String get laundryReminderDescription => '洗濯する服があるときにお知らせします';

  @override
  String get weeklyReport => '週間クローゼットレポート';

  @override
  String get weeklyReportDescription => '毎週日曜日に、1週間の着用記録をお届けします';

  @override
  String get unwornReminder => 'しばらく着ていない服';

  @override
  String unwornReminderDescription(int days) {
    return '毎月第1土曜日に、$days日以上着ていない服をお知らせします';
  }

  @override
  String get reminderTime => 'お知らせの時刻';

  @override
  String get reminderTimeHint => 'オンにしたお知らせは、すべてこの時刻に届きます。';

  @override
  String get mergeTagsTitle => 'タグを統合しますか？';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '「$from」（$fromCount点）を「$to」（$toCount点）に統合します。両方のタグが付いたアイテムには、統合後のタグだけが残ります。';
  }

  @override
  String get merge => '統合';

  @override
  String get changeTagFailed => 'タグを変更できませんでした。もう一度お試しください。';

  @override
  String tagMerged(String tag) {
    return '「$tag」に統合しました';
  }

  @override
  String tagRenamed(String tag) {
    return '名前を「$tag」に変更しました';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'タグ「$tag」を削除しますか？';
  }

  @override
  String deleteTagBody(int n) {
    return '$n点のアイテムからタグだけを外します。服と着用記録はそのまま残ります。';
  }

  @override
  String get deleteTagConfirm => '削除';

  @override
  String get deleteTagFailed => 'タグを削除できませんでした。もう一度お試しください。';

  @override
  String tagDeleted(String tag) {
    return 'タグ「$tag」を削除しました';
  }

  @override
  String get tagsLoadFailed => 'タグを読み込めませんでした';

  @override
  String get tagManageIntro =>
      'タグの名前を変えると、そのタグが付いたすべてのアイテムに反映されます。すでにある名前に変えると、2つのタグが統合されます。タグを削除しても、服と着用記録は残ります。';

  @override
  String get tagsEmpty => 'まだタグがありません。\nアイテムの編集画面か、クローゼットで複数選択して追加できます。';

  @override
  String itemCount(int n) {
    return '$n点';
  }

  @override
  String renameTagLabel(String tag) {
    return '「$tag」の名前を変更';
  }

  @override
  String deleteTagLabel(String tag) {
    return '「$tag」を削除';
  }

  @override
  String get renameTagTitle => 'タグの名前を変更';

  @override
  String get newName => '新しい名前';

  @override
  String get change => '変更';

  @override
  String bucketAll(String bucket) {
    return '$bucket：すべて';
  }

  @override
  String get readyToWear => 'すぐ着られる';

  @override
  String seasonItems(String season) {
    return '$seasonの服';
  }

  @override
  String get all => 'すべて';

  @override
  String get noTagToRemove => '外すタグはありませんでした';

  @override
  String get tagAlreadyAttached => 'すでにすべてのアイテムに付いています';

  @override
  String tagRemovedFromItems(int n, String tag) {
    return '$n点からタグ「$tag」を外しました';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    return '$n点にタグ「$tag」を付けました';
  }

  @override
  String editTagsForSelected(int n) {
    return '選択した$n点のタグを編集';
  }

  @override
  String get tagsToAdd => '付けるタグ';

  @override
  String get newTagHint => '新しいタグ（例：黒、夏）';

  @override
  String get attach => '付ける';

  @override
  String get attachExistingTags => '使ったことのあるタグを付ける';

  @override
  String get detachFromSelected => '選択したアイテムから外す';

  @override
  String detachTagLabel(String tag, int n) {
    return 'タグ「$tag」を外す、$n点';
  }

  @override
  String get detachTagHint => 'タグを外しても、服と着用記録はそのまま残ります。';

  @override
  String processingCount(int n) {
    return '$n点を処理中…';
  }

  @override
  String selectedCount(int n) {
    return '$n点を選択中';
  }

  @override
  String filterSummaryLabel(String summary) {
    return '絞り込み：$summary';
  }

  @override
  String get resetSelection => 'クリア';

  @override
  String get exitSelection => '選択を終了';

  @override
  String get actionFailed => '完了できませんでした。もう一度お試しください。';

  @override
  String get logWearFailedKeepSelection => '着用を記録できませんでした。選択はそのままです。';

  @override
  String skippedItems(int n) {
    return '（$n点は対象外）';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    return '$n点の着用を記録しました · $day$skipped';
  }

  @override
  String get addToBasketFailed => '洗濯かごに入れられませんでした。もう一度お試しください。';

  @override
  String get allInBasketAlready => 'すでにすべて洗濯かごに入っています';

  @override
  String itemsAddedToBasket(int n) {
    return '$n点を洗濯かごに入れました';
  }

  @override
  String get noSearchResults => '一致するアイテムがありません。';

  @override
  String get wardrobeEmpty => 'まだアイテムがありません。\n上の「+」をタップして、最初の服を追加しましょう。';

  @override
  String get myWardrobe => 'マイクローゼット';

  @override
  String get wardrobeIntro => '清潔さと着用頻度で整理された、あなたのコレクションです。';

  @override
  String get wardrobeLoadFailed => 'クローゼットを読み込めませんでした';

  @override
  String get addToBasketShort => 'かごに入れる';

  @override
  String get detailFilter => '絞り込み';

  @override
  String get detailFilterHint =>
      '同じ行の中ではどれか1つでも当てはまり、選んだ行すべての条件を満たすアイテムを表示します。';

  @override
  String showItems(int n) {
    return '$n点を表示';
  }

  @override
  String resultCount(int n) {
    return '$n点見つかりました';
  }

  @override
  String get resetFilters => '条件をリセット';

  @override
  String get todayWearLogged => '今日の着用を記録しました';

  @override
  String quickActionsLabel(String name) {
    return '$nameのクイック操作';
  }

  @override
  String get removeFromBasket => '洗濯かごから出す';

  @override
  String get addToBasket => '洗濯かごに入れる';

  @override
  String get findByTag => 'タグで探す';

  @override
  String get findByTagHint =>
      '選んだタグのいずれかが付いたアイテムを表示します。カテゴリーやシーンの条件と組み合わせて使えます。';

  @override
  String get showAll => 'すべて表示';

  @override
  String applyTags(int n) {
    return '$n件のタグを適用';
  }

  @override
  String detailFilterActive(int n) {
    return '絞り込み、$n件適用中';
  }

  @override
  String seasonFilterHint(String season) {
    return '季節に「$season」が含まれるアイテムと、季節が未設定のアイテムです。';
  }

  @override
  String get readyFilterHint =>
      'まだ洗濯の目安に達しておらず、洗濯かごにも入っていないアイテムです。記録をもとにしているため、実際の状態はご自身でご確認ください。';

  @override
  String get searchHint => '名前・カラー・ブランド・タグで検索';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String tagFilterSingle(String tag) {
    return 'タグ：$tag';
  }

  @override
  String tagFilterCount(int n) {
    return 'タグ$n件';
  }

  @override
  String get sortStatusShort => '状態順';

  @override
  String get sortRecentShort => '最近着た順';

  @override
  String get sortMostWornShort => 'よく着る順';

  @override
  String get sortStatus => '並べ替え：状態順（きれいな服が先）';

  @override
  String get sortRecent => '並べ替え：最近着た順';

  @override
  String get sortMostWorn => '並べ替え：よく着る順';

  @override
  String get sortPicker => '並べ替え方法を選択';

  @override
  String sortLabel(String sort) {
    return '並べ替え：$sort';
  }

  @override
  String initFailed(String error) {
    return 'アプリを起動できませんでした。\n$error';
  }

  @override
  String get subTypeTshirt => 'Tシャツ';

  @override
  String get subTypeShirt => 'シャツ・ブラウス';

  @override
  String get subTypeKnit => 'ニット';

  @override
  String get subTypeSweatshirt => 'スウェット';

  @override
  String get subTypeHoodie => 'パーカー';

  @override
  String get subTypeSleeveless => 'ノースリーブ';

  @override
  String get subTypePolo => 'ポロシャツ';

  @override
  String get subTypeJeans => 'ジーンズ';

  @override
  String get subTypeSlacks => 'スラックス';

  @override
  String get subTypeCottonPants => 'チノパン';

  @override
  String get subTypeShorts => 'ショートパンツ';

  @override
  String get subTypeSkirt => 'スカート';

  @override
  String get subTypeJogger => 'ジョガーパンツ';

  @override
  String get subTypeLeggings => 'レギンス';

  @override
  String get subTypeCoat => 'コート';

  @override
  String get subTypePadding => 'ダウン・中綿';

  @override
  String get subTypeJacket => 'ジャケット';

  @override
  String get subTypeBlazer => 'ブレザー';

  @override
  String get subTypeJumper => 'ブルゾン';

  @override
  String get subTypeCardigan => 'カーディガン';

  @override
  String get subTypeVest => 'ベスト';

  @override
  String get subTypeDress => 'ワンピース';

  @override
  String get subTypeJumpsuit => 'オールインワン';

  @override
  String get subTypeSneakers => 'スニーカー';

  @override
  String get subTypeDressShoes => '革靴・パンプス';

  @override
  String get subTypeBoots => 'ブーツ';

  @override
  String get subTypeSandals => 'サンダル';

  @override
  String get subTypeLoafers => 'ローファー';

  @override
  String get subTypeBackpack => 'リュック';

  @override
  String get subTypeShoulderBag => 'ショルダーバッグ';

  @override
  String get subTypeToteBag => 'トートバッグ';

  @override
  String get subTypeCrossBag => '斜めがけバッグ';

  @override
  String get subTypeClutch => 'クラッチバッグ';

  @override
  String get subTypeHat => '帽子';

  @override
  String get subTypeScarf => 'マフラー・スカーフ';

  @override
  String get subTypeBelt => 'ベルト';

  @override
  String get subTypeGloves => '手袋';

  @override
  String get subTypeSocks => '靴下';

  @override
  String get subTypeJewelry => 'ジュエリー';

  @override
  String get subTypeWatch => '腕時計';

  @override
  String get subTypeEyewear => 'メガネ・サングラス';

  @override
  String get subTypeTie => 'ネクタイ';

  @override
  String get colorBlack => 'ブラック';

  @override
  String get colorWhite => 'ホワイト';

  @override
  String get colorGray => 'グレー';

  @override
  String get colorIvory => 'アイボリー';

  @override
  String get colorBeige => 'ベージュ';

  @override
  String get colorCamel => 'キャメル';

  @override
  String get colorBrown => 'ブラウン';

  @override
  String get colorNavy => 'ネイビー';

  @override
  String get colorBlue => 'ブルー';

  @override
  String get colorSkyblue => 'ライトブルー';

  @override
  String get colorDenim => 'デニム';

  @override
  String get colorGreen => 'グリーン';

  @override
  String get colorKhaki => 'カーキ';

  @override
  String get colorRed => 'レッド';

  @override
  String get colorBurgundy => 'バーガンディ';

  @override
  String get colorPink => 'ピンク';

  @override
  String get colorPurple => 'パープル';

  @override
  String get colorYellow => 'イエロー';

  @override
  String get colorOrange => 'オレンジ';

  @override
  String get materialCotton => 'コットン';

  @override
  String get materialWool => 'ウール・ニット';

  @override
  String get materialCashmere => 'カシミヤ';

  @override
  String get materialDenim => 'デニム';

  @override
  String get materialLeather => 'レザー';

  @override
  String get materialLinen => 'リネン';

  @override
  String get materialSilk => 'シルク';

  @override
  String get materialSynthetic => '機能素材・化繊';

  @override
  String get patternSolid => '無地';

  @override
  String get patternStripe => 'ストライプ・ボーダー';

  @override
  String get patternCheck => 'チェック';

  @override
  String get patternDot => 'ドット';

  @override
  String get patternGraphic => 'グラフィック・ロゴ';

  @override
  String get patternFloral => '花柄';

  @override
  String get categoryOuter => 'アウター';

  @override
  String get categoryTop => 'トップス';

  @override
  String get categoryBottom => 'ボトムス';

  @override
  String get categoryOnepiece => 'ワンピース';

  @override
  String get categoryShoes => 'シューズ';

  @override
  String get categoryBag => 'バッグ';

  @override
  String get categoryAccessory => '小物';

  @override
  String get categoryActivewear => 'スポーツウェア';

  @override
  String get categoryEtc => 'その他';

  @override
  String get categoryUncategorized => '未分類';

  @override
  String get bucketOthers => 'それ以外';

  @override
  String get seasonSpring => '春';

  @override
  String get seasonSummer => '夏';

  @override
  String get seasonAutumn => '秋';

  @override
  String get seasonWinter => '冬';

  @override
  String get archiveReasonNone => '理由なし';

  @override
  String get archiveReasonSeasonal => 'シーズンオフ';

  @override
  String get archiveReasonNoLongerOwned => 'もう持っていない';

  @override
  String get purposeSport => 'スポーツ';

  @override
  String get purposeDaily => '普段使い';

  @override
  String get purposeWork => '仕事';

  @override
  String get purposeOuting => 'お出かけ';

  @override
  String get purposeFormal => 'フォーマル';

  @override
  String get purposeTravel => '旅行';

  @override
  String get purposeHome => '部屋着';

  @override
  String get careDryClean => 'ドライクリーニング';

  @override
  String get careMachine => '洗濯機洗い';

  @override
  String get careHandWash => '手洗い';

  @override
  String get careUnspecified => '未指定';

  @override
  String get washGroupHandCare => '手洗い・ドライ';

  @override
  String get washGroupDenim => 'デニム';

  @override
  String get washGroupLight => '白・淡い色';

  @override
  String get washGroupDark => '濃い色・色柄もの';

  @override
  String get washGroupUnsorted => 'カラー未設定';

  @override
  String get untitledItem => '名前のないアイテム';

  @override
  String get autoNameGenericItem => 'アイテム';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$colorの$kind';
  }

  @override
  String get greetingMorning => 'おはようございます';

  @override
  String get greetingAfternoon => 'こんにちは';

  @override
  String get greetingEvening => 'こんばんは';

  @override
  String daysAgo(int n) {
    return '$n日前';
  }

  @override
  String get reminderLaundryTitle => 'そろそろお洗濯しませんか？';

  @override
  String reminderLaundryBody(int n) {
    return '$n点の服が洗濯を待っています。';
  }

  @override
  String get reminderWeeklyTitle => '今週のクローゼットレポート';

  @override
  String get reminderWeeklyEmptyBody => '今週の着用記録はまだありません。今日着ている服から残してみましょう。';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return '今週は$items点の服を、合計$wears回着ました。';
  }

  @override
  String get reminderUnwornTitle => 'しばらく着ていない服があります';

  @override
  String reminderUnwornBody(int days, int n) {
    return '$days日以上着ていない服が$n点あります。久しぶりに手に取ってみませんか？';
  }

  @override
  String filterOr(String a, String b) {
    return '$aまたは$b';
  }

  @override
  String filterColors(String values) {
    return 'カラー：$values';
  }

  @override
  String filterSeasons(String values) {
    return '季節：$values';
  }

  @override
  String filterPurpose(String value) {
    return 'シーン：$value';
  }

  @override
  String filterTags(String values) {
    return 'タグ：$values';
  }

  @override
  String filterQuery(String query) {
    return '検索：「$query」';
  }

  @override
  String get iosCameraUsage =>
      '服の写真を撮影してクローゼットに追加するために、カメラを使用します。写真はこのデバイスにのみ保存されます。';

  @override
  String get iosPhotoLibraryUsage =>
      '服の写真を選んでクローゼットに追加するために、写真へのアクセスが必要です。選んだ写真はこのデバイスにのみ保存されます。';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=tシャツ,ティーシャツ,カットソー,ロンt,ロンティー,ｔシャツ;shirt=シャツ,ワイシャツ,yシャツ,ブラウス,ボタンダウン;knit=ニット,セーター,タートルネック;sweatshirt=スウェット,スエット,トレーナー,スウェットシャツ,スエットシャツ;hoodie=パーカー,パーカ,フーディー,フーディ;sleeveless=ノースリーブ,タンクトップ,キャミソール,キャミ;polo=ポロシャツ;jeans=ジーンズ,ジーパン,デニムパンツ,gパン;slacks=スラックス,ドレスパンツ,スーツパンツ;cotton_pants=チノパン,チノパンツ,コットンパンツ,綿パン;shorts=ショートパンツ,ショーパン,ハーフパンツ,短パン,半ズボン;skirt=スカート;jogger=ジョガーパンツ,ジョガー,スウェットパンツ,スエットパンツ,トレーニングパンツ,トラックパンツ,ジャージ;leggings=レギンス,スパッツ;coat=コート,トレンチコート;padding=ダウン,ダウンジャケット,ダウンコート,中綿,中綿ジャケット;jacket=ジャケット,ウインドブレーカー,ウィンドブレーカー,マウンテンパーカー,マウンテンパーカ,ライダース,gジャン;blazer=ブレザー,テーラードジャケット;jumper=ブルゾン,ジャンパー,ボンバージャケット,スタジャン,ジャンバー,スカジャン,ma-1;cardigan=カーディガン,カーデ;vest=ベスト,ジレ;dress=ワンピース,ワンピ,ドレス,ジャンパースカート;jumpsuit=オールインワン,ジャンプスーツ,サロペット,オーバーオール,つなぎ;sneakers=スニーカー,運動靴,ランニングシューズ;dress_shoes=革靴,パンプス,ヒール,ハイヒール,ビジネスシューズ,ドレスシューズ;boots=ブーツ,ショートブーツ,ロングブーツ,長靴;sandals=サンダル,スリッパ,ビーチサンダル,ビーサン,ミュール;loafers=ローファー;backpack=リュック,リュックサック,バックパック,デイパック;shoulder_bag=ショルダーバッグ,ショルダーバック,肩掛けバッグ;tote_bag=トートバッグ,トートバック,トート,エコバッグ;cross_bag=クロスボディバッグ,クロスボディ,斜めがけバッグ,斜め掛けバッグ,メッセンジャーバッグ,サコッシュ,ボディバッグ,ボディバック;clutch=クラッチバッグ,クラッチバック,クラッチ;hat=帽子,キャップ,ハット,ニット帽,ビーニー,ベレー帽,バケットハット;scarf=マフラー,スカーフ,ストール;belt=ベルト;gloves=手袋,グローブ;socks=靴下,ソックス;jewelry=ジュエリー,アクセサリー,ネックレス,指輪,リング,ピアス,イヤリング,ブレスレット;watch=腕時計,時計,ウォッチ;eyewear=メガネ,めがね,眼鏡,サングラス;tie=ネクタイ,蝶ネクタイ';

  @override
  String get nameKeywordsColors =>
      'black=黒,黒い,黒色,ブラック;white=白,白い,白色,ホワイト;gray=グレー,灰色,チャコール,チャコールグレー;ivory=アイボリー,生成り,オフホワイト,クリーム色,クリーム;beige=ベージュ,オートミール,グレージュ;camel=キャメル;brown=茶,茶色,茶色い,ブラウン;navy=紺,紺色,ネイビー,濃紺;blue=青,青い,青色,ブルー,コバルトブルー;skyblue=水色,空色,ライトブルー,スカイブルー,サックスブルー;denim=デニム,インディゴ;green=緑,緑色,グリーン;khaki=カーキ,カーキ色,オリーブ;red=赤,赤い,赤色,レッド;burgundy=バーガンディ,バーガンディー,ワインレッド,ボルドー,えんじ,えんじ色;pink=ピンク,ピンク色,桃色;purple=紫,紫色,パープル,ラベンダー;yellow=黄色,黄色い,イエロー,マスタード,からし色;orange=オレンジ,オレンジ色,橙色';

  @override
  String get nameKeywordsMaterials =>
      'cotton=コットン,綿,木綿,コーデュロイ;wool=ウール,メリノ,メリノウール,毛糸;cashmere=カシミヤ,カシミア;denim=デニム,ジーンズ,ジーパン,gジャン;leather=本革,革,合皮,スエード,スウェード,フェイクレザー,エコレザー,黒レザー,レザージャケット,レザーコート,レザーブルゾン,レザーライダース,レザーベスト,レザーシャツ,レザーパンツ,レザースカート,レザーシューズ,レザーブーツ,レザースニーカー,レザーサンダル,レザーローファー,レザーバッグ,レザートート,レザーショルダー,レザーリュック,レザーベルト,レザーグローブ,レザーの;linen=リネン,麻;silk=シルク,絹,サテン;synthetic=ナイロン,ポリエステル,フリース,ゴアテックス,化繊,中綿,アクリル';

  @override
  String get nameKeywordsPatterns =>
      'solid=無地;stripe=ストライプ,ボーダー,縞,縞模様,しましま,ボーダープリント;check=チェック,チェック柄,ギンガムチェック,タータンチェック,格子柄,チェックプリント,千鳥格子;dot=ドット,ドット柄,水玉,水玉模様,ドットプリント;graphic=グラフィック,ロゴ,プリント;floral=花柄,フローラル,小花柄,ボタニカル,花柄プリント,フラワー,フラワープリント';

  @override
  String get laundryTip1 => 'リネンは冷たい水で洗うと、天然繊維をいたわれます。';

  @override
  String get laundryTip2 => 'カシミヤのニットは手洗いし、平らに広げて陰干ししましょう。';

  @override
  String get laundryTip3 => 'デニムは裏返して冷たい水で洗うと、色落ちを抑えられます。';

  @override
  String get laundryTip4 => 'シルクのブラウスは、中性洗剤での手洗いが安心です。';

  @override
  String get laundryTip5 => '濃い色の服は色ごとに分け、最初の1回は単独で洗いましょう。';

  @override
  String get laundryTip6 => 'ウールコートはシーズンの終わりにドライクリーニングし、風通しのよい場所で保管しましょう。';

  @override
  String get laundryTip7 => '白いTシャツは短時間だけ日に当てて干すと、白さを保ちやすくなります。';

  @override
  String get laundryTip8 => 'タオルや寝具などの厚手のものは分けて洗い、摩擦を減らしましょう。';

  @override
  String get laundryTip9 => '脱水を少し短めにすると、服にやさしく洗えます。';

  @override
  String get laundryTip10 => '着た服はしまう前に30分ほど風に当てると、においが残りにくくなります。';
}
