// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get itemDetailTitle => 'Détails de la pièce';

  @override
  String get editItemTitle => 'Modifier la pièce';

  @override
  String get reminderChannelName => 'Rappels du dressing';

  @override
  String get reminderChannelDescription =>
      'Rappels de lessive, bilan hebdo et pièces oubliées';

  @override
  String get errorDataSafeRetry =>
      'Vos données sont intactes. Veuillez réessayer.';

  @override
  String get retry => 'Réessayer';

  @override
  String get navHome => 'Accueil';

  @override
  String get navWardrobe => 'Dressing';

  @override
  String get navLaundry => 'Lessive';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String colorSwatchLabel(String color) {
    return 'Couleur : $color';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get statusClean => 'Propre';

  @override
  String get statusNeedsWash => 'À laver';

  @override
  String get appName => 'Closetimo';

  @override
  String get goBack => 'Retour';

  @override
  String get addItemAction => 'Ajouter une pièce';

  @override
  String get wearDate => 'Porté le';

  @override
  String get ok => 'OK';

  @override
  String wearSheetTitle(String day) {
    return 'Porté · $day';
  }

  @override
  String wearSheetMultiHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Enregistrez les $n pièces sélectionnées à la même date.',
      one: 'Enregistrez la pièce sélectionnée à cette date.',
    );
    return '$_temp0 La note est facultative.';
  }

  @override
  String get wearSheetSingleHint =>
      'Ajoutez une petite note si vous le souhaitez, ou laissez vide.';

  @override
  String get wearNoteExample => 'ex. Réunion au bureau, un peu chaud';

  @override
  String logItemsButton(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Enregistrer $n pièces',
      one: 'Enregistrer $n pièce',
    );
    return '$_temp0';
  }

  @override
  String get logButton => 'Enregistrer';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get pickDate => 'Choisir une date';

  @override
  String get itemNotFound => 'Pièce introuvable';

  @override
  String get photoLoadFailed =>
      'Impossible de charger la photo. Vérifiez l’accès aux photos.';

  @override
  String get photoAddFailed =>
      'Impossible d’ajouter les photos. Veuillez réessayer.';

  @override
  String batchCreated(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces ajoutées.',
      one: '$n pièce ajoutée.',
    );
    return '$_temp0 Les trier une par une ?';
  }

  @override
  String batchCreatedPartly(int n, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces ajoutées.',
      one: '$n pièce ajoutée.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed photos n’ont pas pu être ajoutées',
      one: '$failed photo n’a pas pu être ajoutée',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardFormTitle => 'Quitter sans enregistrer ?';

  @override
  String get discardFormBody => 'Les informations saisies seront perdues.';

  @override
  String get keepEditing => 'Continuer la saisie';

  @override
  String get discard => 'Quitter';

  @override
  String get editFailed =>
      'Impossible d’enregistrer les modifications. Veuillez réessayer.';

  @override
  String get addFailed => 'Impossible d’ajouter la pièce. Veuillez réessayer.';

  @override
  String get itemUpdated => 'Pièce mise à jour';

  @override
  String get savedAddNext => 'Enregistré. Ajoutez la pièce suivante';

  @override
  String get itemAdded => 'Pièce ajoutée à votre dressing';

  @override
  String get required => 'Obligatoire';

  @override
  String get nameOrPhotoHint => 'Un nom ou une photo suffit';

  @override
  String autoNameHint(String name) {
    return 'Laissez vide pour enregistrer sous « $name »';
  }

  @override
  String get editItemSubtitle => 'Modifier la pièce';

  @override
  String get newItemSubtitle => 'Nouvelle pièce';

  @override
  String get save => 'Enregistrer';

  @override
  String get addMultiplePhotos => 'En ajouter plusieurs';

  @override
  String get itemNameLabel => 'Nom';

  @override
  String get itemNameExample => 'ex. Manteau en laine beige';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get optional => 'Facultatif';

  @override
  String get subTypeLabel => 'Type';

  @override
  String get categoryHint =>
      'Vous hésitez ? Vous pouvez la laisser sans catégorie.';

  @override
  String get colorLabel => 'Couleur';

  @override
  String get pickedFromPhoto => 'Couleur tirée de la photo. Modifiez si besoin';

  @override
  String get colorLimitHint =>
      '3 maximum. La première est la couleur principale';

  @override
  String get seasonLabel => 'Saison';

  @override
  String get purposeLabel => 'Usage';

  @override
  String get brandLabel => 'Marque';

  @override
  String get brandExample => 'ex. ZARA';

  @override
  String get materialLabel => 'Matière';

  @override
  String get patternLabel => 'Motif';

  @override
  String get tagLabel => 'Tags';

  @override
  String get tagNote => 'Lieux, occasions, ce que vous voulez';

  @override
  String get washCycleLabel => 'Fréquence de lavage';

  @override
  String get washCycleOnHint =>
      'Passe en « À laver » après ce nombre de ports.';

  @override
  String get washCycleOffHint =>
      'Ajoutez-la vous-même au panier à linge quand elle a besoin d’être lavée.';

  @override
  String get careMethodLabel => 'Entretien';

  @override
  String get careMethodHint =>
      'Suivez toujours l’étiquette d’entretien du vêtement. Dans le doute, laissez « Non précisé ».';

  @override
  String get purchaseDate => 'Date d’achat';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get addItemSubmit => 'Ajouter';

  @override
  String get saveAndAddNext => 'Enregistrer et ajouter une autre';

  @override
  String get moreInfoOptional => 'Plus de détails (facultatif)';

  @override
  String get moreInfoSummary =>
      'Marque · Matière · Motif · Tags · Fréquence de lavage · Entretien · Date d’achat';

  @override
  String get trackByWears => 'Suivre le nombre de ports';

  @override
  String get pickPurchaseDate => 'Choisir la date d’achat';

  @override
  String sortingPhotosProgress(int done, int total) {
    return 'Préparation des photos… $done / $total';
  }

  @override
  String get sortingPhotosHint =>
      'Suppression des arrière-plans et choix des couleurs';

  @override
  String get saveFailed => 'Impossible d’enregistrer. Veuillez réessayer.';

  @override
  String sortedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces triées',
      one: '$n pièce triée',
    );
    return '$_temp0';
  }

  @override
  String get sortItemsTitle => 'Trier les pièces';

  @override
  String get later => 'Plus tard';

  @override
  String get saveAndFinish => 'Enregistrer et terminer';

  @override
  String get saveAndNext => 'Enregistrer et continuer';

  @override
  String get nothingToSort => 'Rien à trier';

  @override
  String get goBackButton => 'Retour';

  @override
  String get allSeasons => 'Toutes saisons';

  @override
  String suggestedSeasons(String seasons) {
    return 'Suggestion : $seasons';
  }

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get chooseFromAlbum => 'Choisir dans l’album';

  @override
  String get useOriginalPhoto => 'Utiliser la photo d’origine';

  @override
  String get useOriginalPhotoHint =>
      'Affiche la photo telle quelle, avec son arrière-plan';

  @override
  String get removePhoto => 'Retirer la photo';

  @override
  String get changeItemPhoto => 'Changer la photo de la pièce';

  @override
  String get addItemPhoto => 'Ajouter une photo de la pièce';

  @override
  String get addPhotoHint => 'Ajoutez une photo, nous choisirons les couleurs';

  @override
  String get analyzingPhoto => 'Analyse de la photo…';

  @override
  String removeTagLabel(String tag) {
    return 'Retirer le tag $tag';
  }

  @override
  String get tagExample => 'ex. noir, été';

  @override
  String get addTag => 'Ajouter un tag';

  @override
  String attachTagLabel(String tag) {
    return 'Ajouter le tag $tag';
  }

  @override
  String get wearCount => 'Fois portée';

  @override
  String get decreaseWearCount => 'Diminuer le nombre de ports';

  @override
  String get increaseWearCount => 'Augmenter le nombre de ports';

  @override
  String itemUnarchived(String name) {
    return 'De retour dans votre dressing : $name';
  }

  @override
  String get unarchiveFailed =>
      'Impossible de remettre la pièce dans votre dressing. Veuillez réessayer.';

  @override
  String get archiveTitle => 'Archives';

  @override
  String get archiveLoadFailed => 'Impossible de charger les archives';

  @override
  String get archiveIntro =>
      'Les pièces archivées n’apparaissent plus dans le dressing, les statistiques de l’accueil ni le panier à linge.\nLeur historique de port et de lavage est conservé.';

  @override
  String get archiveEmpty => 'Aucune pièce archivée';

  @override
  String archivedOn(String date) {
    return 'Archivée · $date';
  }

  @override
  String totalWearsMeta(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Portée $n fois',
      one: 'Portée $n fois',
    );
    return '$_temp0';
  }

  @override
  String archiveItemSemantics(String name, String category, String meta) {
    return 'Voir $name, $category, $meta';
  }

  @override
  String unarchiveItemLabel(String name) {
    return 'Remettre dans le dressing : $name';
  }

  @override
  String get unarchiveShort => 'Ressortir';

  @override
  String get homeLoadFailed => 'Impossible de charger votre dressing';

  @override
  String homeGreeting(String greeting) {
    return '$greeting !';
  }

  @override
  String get todaysWardrobe => 'Votre dressing du jour';

  @override
  String get laundryLoadFailed => 'Impossible de charger le panier à linge';

  @override
  String get laundryBasket => 'Panier à linge';

  @override
  String itemsWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n en attente',
      one: '$n en attente',
    );
    return '$_temp0';
  }

  @override
  String moreItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '+$n autres',
      one: '+$n autre',
    );
    return '$_temp0';
  }

  @override
  String get openLaundry => 'Voir la lessive ›';

  @override
  String expertTip(String tip) {
    return 'Conseil d’expert : $tip';
  }

  @override
  String get laundryPreviewEmpty =>
      'Votre panier est vide. Appuyez longuement sur des pièces du dressing, ou touchez « Panier à linge » sur une pièce, pour les réunir ici.';

  @override
  String sortPending(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces à trier',
      one: '$n pièce à trier',
    );
    return '$_temp0';
  }

  @override
  String get sortPendingHint =>
      'Touchez pour choisir catégorie, couleur et saison';

  @override
  String get statTotal => 'Total';

  @override
  String get statClean => 'Propres';

  @override
  String get statNeedsCare => 'À laver';

  @override
  String get logWearFailed =>
      'Impossible d’enregistrer le port. Veuillez réessayer.';

  @override
  String get noLoggableItems => 'Aucune pièce à enregistrer';

  @override
  String loggedItemsForDay(String day, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces portées',
      one: '$n pièce portée',
    );
    return '$_temp0 · $day';
  }

  @override
  String get undo => 'Annuler';

  @override
  String get wearLogUndone => 'Enregistrement annulé';

  @override
  String get itemsLoadFailed => 'Impossible de charger vos pièces';

  @override
  String get todayWearTitle => 'Porté aujourd’hui';

  @override
  String get todayWearEmptyHint =>
      'Ajoutez vos vêtements et notez ici ce que vous portez.';

  @override
  String get todayWearHint =>
      'Touchez ce que vous portez, puis enregistrez le tout.';

  @override
  String get addFirstItem => 'Ajouter ma première pièce';

  @override
  String get logging => 'Enregistrement…';

  @override
  String logTodayItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Enregistrer $n pièces',
      one: 'Enregistrer $n pièce',
    );
    return '$_temp0';
  }

  @override
  String get dateAndNote => 'Date et note';

  @override
  String selectItemLabel(String name) {
    return 'Sélectionner $name';
  }

  @override
  String wearLoggedForDay(String day) {
    return 'Marquée comme portée · $day';
  }

  @override
  String get undoWearFailed =>
      'Impossible d’annuler l’enregistrement. Veuillez réessayer.';

  @override
  String get changeWearDateFailed =>
      'Impossible de changer la date. Veuillez réessayer.';

  @override
  String wearDateChanged(String date) {
    return 'Nouvelle date : $date';
  }

  @override
  String get changeBasketFailed =>
      'Impossible de modifier le panier à linge. Veuillez réessayer.';

  @override
  String get removedFromBasket => 'Pièce retirée du panier à linge';

  @override
  String get addedToBasket => 'Pièce ajoutée au panier à linge';

  @override
  String get editNoteFailed =>
      'Impossible de modifier la note. Veuillez réessayer.';

  @override
  String get noteEdited => 'Note mise à jour';

  @override
  String get deleteWearFailed =>
      'Impossible de supprimer l’entrée. Veuillez réessayer.';

  @override
  String get wearDeleted => 'Entrée supprimée';

  @override
  String get archiveFailed =>
      'Impossible d’archiver la pièce. Veuillez réessayer.';

  @override
  String get itemArchived => 'Pièce archivée. Son historique est conservé';

  @override
  String get itemBackInWardrobe => 'De retour dans votre dressing';

  @override
  String get deleteItemFailed =>
      'Impossible de supprimer la pièce. Veuillez réessayer.';

  @override
  String get itemDeleted => 'Pièce supprimée de votre dressing';

  @override
  String get itemLoadFailed => 'Impossible de charger la pièce';

  @override
  String get menuEdit => 'Modifier';

  @override
  String get menuUnarchive => 'Remettre dans le dressing';

  @override
  String get menuArchive => 'Archiver';

  @override
  String get menuDelete => 'Supprimer';

  @override
  String get logWear => 'Marquer comme portée';

  @override
  String get logWearShort => 'Marquer comme porté';

  @override
  String get removeFromBasketShort => 'Retirer du panier à linge';

  @override
  String get wearHistory => 'Historique';

  @override
  String get archivedStatus => 'Archivée';

  @override
  String get archivedNotice =>
      'N’apparaît plus dans le dressing, les statistiques de l’accueil ni le panier à linge. Son historique de port et de lavage est conservé.';

  @override
  String get archiveDialogTitle => 'Archiver cette pièce ?';

  @override
  String get archiveDialogBody =>
      'Elle n’apparaîtra plus dans le dressing, les statistiques de l’accueil ni le panier à linge.\nSa photo et son historique de port et de lavage sont conservés.\nVous pourrez la ressortir des archives à tout moment.';

  @override
  String get archiveReasonOptional => 'Raison (facultatif)';

  @override
  String get archiveConfirm => 'Archiver';

  @override
  String get deleteWearTitle => 'Supprimer cette entrée ?';

  @override
  String get deleteWearBody =>
      'Le nombre de ports et l’état de la pièce seront aussi ajustés. Cette action est irréversible.';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteItemTitle => 'Supprimer cette pièce ?';

  @override
  String get deleteItemBody =>
      'Sa photo et tout son historique de port et de lavage seront supprimés.\nCette action est irréversible.\nPour garder l’historique, choisissez plutôt « Archiver ».';

  @override
  String get editNote => 'Modifier la note';

  @override
  String get editNoteSubtitle =>
      'Seule la note de cette entrée change. Le compteur et l’état restent identiques.';

  @override
  String get editNoteExample => 'ex. Événement en plein air, un peu chaud';

  @override
  String get noPhotoHint => 'Pas de photo · Ajoutez-en une via Modifier';

  @override
  String get editDate => 'Modifier la date';

  @override
  String get deleteLog => 'Supprimer l’entrée';

  @override
  String get historyLoadFailed => 'Impossible de charger l’historique';

  @override
  String get historyEmpty => 'Aucune entrée pour l’instant.';

  @override
  String get eventWashed => 'Lavée';

  @override
  String get wearLog => 'Portée';

  @override
  String get manageLog => 'Gérer l’entrée';

  @override
  String get wearsSinceWash => 'Portée depuis le lavage';

  @override
  String wearsOfCycle(int n) {
    return ' /$n';
  }

  @override
  String washGoal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '• Objectif : laver après $n ports',
      one: '• Objectif : laver après $n port',
    );
    return '$_temp0';
  }

  @override
  String get totalWears => 'Portée au total';

  @override
  String get timesSuffix => '×';

  @override
  String get lastWashed => 'Dernier lavage';

  @override
  String washedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces lavées',
      one: '$n pièce lavée',
    );
    return '$_temp0';
  }

  @override
  String get washFailed =>
      'Impossible de marquer les pièces comme lavées. Veuillez réessayer.';

  @override
  String get laundryIntro =>
      'Les pièces que vous avez ajoutées ou qui sont à laver.\nLavez-les par couleur et type d’entretien, puis marquez-les comme lavées.';

  @override
  String get washing => 'Mise à jour…';

  @override
  String get markSelectedWashed => 'Marquer comme lavées';

  @override
  String laundryWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces à laver',
      one: '$n pièce à laver',
    );
    return '$_temp0';
  }

  @override
  String get clearSelection => 'Tout désélectionner';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get laundryEmpty => 'Rien à laver.';

  @override
  String get clearGroup => 'Désélectionner le groupe';

  @override
  String get selectGroup => 'Sélectionner le groupe';

  @override
  String laundryItemSemantics(
    String name,
    String category,
    String care,
    int wears,
    int cycle,
  ) {
    return 'Voir $name, $category · $care, portée $wears/$cycle';
  }

  @override
  String get backupSubject => 'Sauvegarde Closetimo';

  @override
  String get backupCreating => 'Création du fichier de sauvegarde';

  @override
  String get backupFailed => 'Sauvegarde impossible';

  @override
  String get backupExportFailed =>
      'Impossible d’exporter le fichier de sauvegarde';

  @override
  String get backupCanceled => 'Sauvegarde annulée';

  @override
  String get backupExported => 'Fichier de sauvegarde exporté';

  @override
  String backupExportedMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n photos introuvables',
      one: '$n photo introuvable',
    );
    return 'Fichier de sauvegarde exporté · $_temp0';
  }

  @override
  String get restoreCanceled => 'Restauration annulée';

  @override
  String get backupChecking => 'Vérification du fichier de sauvegarde';

  @override
  String get restoreUnavailable => 'Restauration impossible';

  @override
  String get restoring => 'Restauration en cours';

  @override
  String get restoreFailed => 'Échec de la restauration';

  @override
  String restoreDone(int items, int logs) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items pièces',
      one: '$items pièce',
    );
    String _temp1 = intl.Intl.pluralLogic(
      logs,
      locale: localeName,
      other: '$logs entrées',
      one: '$logs entrée',
    );
    return 'Sauvegarde restaurée · $_temp0, $_temp1';
  }

  @override
  String get backupErrorFormat =>
      'Impossible de lire le fichier de sauvegarde.\nIl est peut-être endommagé ou ne vient pas de Closetimo.';

  @override
  String get backupErrorNewer =>
      'Cette sauvegarde vient d’une version plus récente de l’app.\nMettez l’app à jour, puis réessayez.';

  @override
  String get backupErrorVersion =>
      'Ce format de sauvegarde n’est pas pris en charge.';

  @override
  String get backupErrorStorage =>
      'Espace de stockage insuffisant.\nLibérez de la place, puis réessayez.';

  @override
  String get backupErrorIo =>
      'Impossible de traiter le fichier.\nVeuillez réessayer plus tard.';

  @override
  String get backupErrorUnknown =>
      'Un problème est survenu.\nVeuillez réessayer plus tard.';

  @override
  String backupErrorDialogBody(String message) {
    return '$message\nVos données actuelles n’ont pas changé.';
  }

  @override
  String get restoreDialogTitle => 'Restaurer la sauvegarde ?';

  @override
  String restoreDialogBody(
    String created,
    int items,
    int logs,
    int photos,
    int currentItems,
    int currentLogs,
  ) {
    return 'Sauvegarde : $created\nPièces : $items · Entrées : $logs · Photos : $photos\n\nVotre dressing actuel (pièces : $currentItems · entrées : $currentLogs)\nsera effacé et remplacé par la sauvegarde.\nCette action est irréversible.';
  }

  @override
  String get restore => 'Restaurer';

  @override
  String get browserOpenFailed =>
      'Impossible d’ouvrir le navigateur. Veuillez réessayer plus tard.';

  @override
  String get settingsLoadFailed => 'Impossible de charger les réglages';

  @override
  String get settingsIntro => 'Adaptez l’app à vos goûts.';

  @override
  String get manageItemsSection => 'Gestion des pièces';

  @override
  String get manageTags => 'Gérer les tags';

  @override
  String get dataSection => 'Données';

  @override
  String get dataSectionCaption =>
      'Les sauvegardes sont enregistrées uniquement là où vous le choisissez (Fichiers, iCloud Drive, Google Drive, etc.). Elles contiennent vos photos et votre historique.';

  @override
  String get backupData => 'Sauvegarder les données';

  @override
  String get restoreFromBackup => 'Restaurer une sauvegarde';

  @override
  String get otherSection => 'Autre';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get appInfo => 'Version de l’app';

  @override
  String get photoAnalysisSection => 'Analyse des photos';

  @override
  String get photoAnalysisCaptionAndroid =>
      'Les photos sont analysées uniquement sur cet appareil et ne le quittent jamais. Google ML Kit peut envoyer à Google des informations de diagnostic (modèle de l’appareil, performances, etc.). Les résultats ne sont que des suggestions, modifiables à tout moment.';

  @override
  String get photoAnalysisCaption =>
      'Les photos sont analysées uniquement sur cet appareil et ne sont jamais envoyées ailleurs. Les résultats ne sont que des suggestions, modifiables à tout moment.';

  @override
  String get suggestPhotoColors => 'Suggérer les couleurs d’après la photo';

  @override
  String get alwaysOn => 'Toujours activé';

  @override
  String get autoRemoveBackground => 'Supprimer l’arrière-plan des photos';

  @override
  String get onDeviceAi => 'Analyse détaillée par l’IA de l’appareil';

  @override
  String get onDeviceAiPreparing =>
      'Analyse détaillée par l’IA de l’appareil (préparation du modèle)';

  @override
  String get onDeviceAiNeedsAppleIntelligence =>
      'Activez Apple Intelligence pour l’utiliser';

  @override
  String get curatorInitial => 'M';

  @override
  String get curatorName => 'Mon dressing';

  @override
  String get curatorSinceToday => 'Vous débutez avec Closetimo';

  @override
  String curatorMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Avec Closetimo depuis $n mois',
      one: 'Avec Closetimo depuis $n mois',
    );
    return '$_temp0';
  }

  @override
  String get reminderChangeFailed =>
      'Impossible de modifier le rappel. Veuillez réessayer.';

  @override
  String get notificationsDeniedTitle => 'Notifications désactivées';

  @override
  String get notificationsDeniedBody =>
      'Autorisez les notifications de Closetimo dans les réglages du téléphone, puis réactivez cette option.';

  @override
  String get close => 'Fermer';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get openSettingsFailed =>
      'Impossible d’ouvrir les réglages du téléphone.';

  @override
  String get remindersSection => 'Rappels';

  @override
  String get remindersCaption =>
      'Programmés uniquement sur cet appareil, sans Internet.';

  @override
  String get laundryReminder => 'Rappel de lessive';

  @override
  String get laundryReminderDescription => 'Quand vous avez des pièces à laver';

  @override
  String get weeklyReport => 'Bilan hebdo du dressing';

  @override
  String get weeklyReportDescription =>
      'Vos tenues de la semaine, chaque dimanche';

  @override
  String get unwornReminder => 'Pièces oubliées';

  @override
  String unwornReminderDescription(int days) {
    return 'Le premier samedi du mois, les pièces non portées depuis plus de $days jours';
  }

  @override
  String get reminderTime => 'Heure des rappels';

  @override
  String get reminderTimeHint =>
      'Tous les rappels activés sont envoyés à cette heure.';

  @override
  String get mergeTagsTitle => 'Fusionner les tags ?';

  @override
  String mergeTagsBody(String from, int fromCount, String to, int toCount) {
    return '« $from » ($fromCount) sera fusionné avec « $to » ($toCount). Les pièces portant les deux tags n’en garderont qu’un.';
  }

  @override
  String get merge => 'Fusionner';

  @override
  String get changeTagFailed =>
      'Impossible de modifier le tag. Veuillez réessayer.';

  @override
  String tagMerged(String tag) {
    return 'Fusionné avec « $tag »';
  }

  @override
  String tagRenamed(String tag) {
    return 'Renommé en « $tag »';
  }

  @override
  String deleteTagTitle(String tag) {
    return 'Supprimer le tag « $tag » ?';
  }

  @override
  String deleteTagBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Le tag sera retiré de $n pièces.',
      one: 'Le tag sera retiré de $n pièce.',
    );
    return '$_temp0 Les vêtements et leur historique de port sont conservés.';
  }

  @override
  String get deleteTagConfirm => 'Supprimer';

  @override
  String get deleteTagFailed =>
      'Impossible de supprimer le tag. Veuillez réessayer.';

  @override
  String tagDeleted(String tag) {
    return 'Tag « $tag » supprimé';
  }

  @override
  String get tagsLoadFailed => 'Impossible de charger les tags';

  @override
  String get tagManageIntro =>
      'Renommer un tag met à jour toutes les pièces qui le portent. Utiliser un nom existant fusionne les deux tags. Supprimer un tag conserve vos vêtements et leur historique.';

  @override
  String get tagsEmpty =>
      'Aucun tag pour l’instant.\nAjoutez-en en modifiant une pièce, ou en sélectionnant plusieurs pièces dans le dressing.';

  @override
  String itemCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces',
      one: '$n pièce',
    );
    return '$_temp0';
  }

  @override
  String renameTagLabel(String tag) {
    return 'Renommer « $tag »';
  }

  @override
  String deleteTagLabel(String tag) {
    return 'Supprimer « $tag »';
  }

  @override
  String get renameTagTitle => 'Renommer le tag';

  @override
  String get newName => 'Nouveau nom';

  @override
  String get change => 'Renommer';

  @override
  String bucketAll(String bucket) {
    return 'Tout : $bucket';
  }

  @override
  String get readyToWear => 'Prêtes à porter';

  @override
  String seasonItems(String season) {
    return 'Saison : $season';
  }

  @override
  String get all => 'Tout';

  @override
  String get noTagToRemove => 'Aucune de ces pièces n’avait ce tag';

  @override
  String get tagAlreadyAttached => 'Toutes les pièces l’ont déjà';

  @override
  String tagRemovedFromItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces',
      one: '$n pièce',
    );
    return 'Tag $tag retiré de $_temp0';
  }

  @override
  String tagAddedToItems(int n, String tag) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces',
      one: '$n pièce',
    );
    return 'Tag $tag ajouté à $_temp0';
  }

  @override
  String editTagsForSelected(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Modifier les tags de $n pièces',
      one: 'Modifier les tags de $n pièce',
    );
    return '$_temp0';
  }

  @override
  String get tagsToAdd => 'Tags à ajouter';

  @override
  String get newTagHint => 'Nouveau tag (ex. noir, été)';

  @override
  String get attach => 'Ajouter';

  @override
  String get attachExistingTags => 'Ajouter un tag déjà utilisé';

  @override
  String get detachFromSelected => 'Retirer des pièces sélectionnées';

  @override
  String detachTagLabel(String tag, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces',
      one: '$n pièce',
    );
    return 'Retirer le tag $tag, $_temp0';
  }

  @override
  String get detachTagHint =>
      'Retirer un tag conserve vos vêtements et leur historique.';

  @override
  String processingCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Traitement de $n pièces…',
      one: 'Traitement de $n pièce…',
    );
    return '$_temp0';
  }

  @override
  String selectedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sélectionnées',
      one: '$n sélectionnée',
    );
    return '$_temp0';
  }

  @override
  String filterSummaryLabel(String summary) {
    return 'Filtre : $summary';
  }

  @override
  String get resetSelection => 'Réinitialiser';

  @override
  String get exitSelection => 'Quitter la sélection';

  @override
  String get actionFailed =>
      'Impossible de terminer l’action. Veuillez réessayer.';

  @override
  String get logWearFailedKeepSelection =>
      'Impossible d’enregistrer le port. Votre sélection est conservée.';

  @override
  String skippedItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: ' ($n ignorées)',
      one: ' ($n ignorée)',
    );
    return '$_temp0';
  }

  @override
  String loggedItemsForDaySkipped(String day, int n, String skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces portées',
      one: '$n pièce portée',
    );
    return '$_temp0 · $day$skipped';
  }

  @override
  String get addToBasketFailed =>
      'Impossible d’ajouter au panier à linge. Veuillez réessayer.';

  @override
  String get allInBasketAlready => 'Toutes sont déjà dans le panier à linge';

  @override
  String itemsAddedToBasket(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces ajoutées au panier à linge',
      one: '$n pièce ajoutée au panier à linge',
    );
    return '$_temp0';
  }

  @override
  String get noSearchResults => 'Aucune pièce trouvée.';

  @override
  String get wardrobeEmpty =>
      'Aucune pièce pour l’instant.\nTouchez + en haut pour ajouter la première.';

  @override
  String get myWardrobe => 'Mon dressing';

  @override
  String get wardrobeIntro =>
      'Votre collection, classée par propreté et fréquence de port.';

  @override
  String get wardrobeLoadFailed => 'Impossible de charger votre dressing';

  @override
  String get addToBasketShort => 'Panier à linge';

  @override
  String get detailFilter => 'Filtres';

  @override
  String get detailFilterHint =>
      'Une seule valeur suffit par ligne, mais toutes les lignes utilisées doivent correspondre.';

  @override
  String showItems(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Voir $n pièces',
      one: 'Voir $n pièce',
    );
    return '$_temp0';
  }

  @override
  String resultCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n résultats',
      one: '$n résultat',
    );
    return '$_temp0';
  }

  @override
  String get resetFilters => 'Réinitialiser les filtres';

  @override
  String get todayWearLogged => 'Marquée comme portée aujourd’hui';

  @override
  String quickActionsLabel(String name) {
    return 'Actions rapides pour $name';
  }

  @override
  String get removeFromBasket => 'Retirer du panier à linge';

  @override
  String get addToBasket => 'Ajouter au panier à linge';

  @override
  String get findByTag => 'Rechercher par tag';

  @override
  String get findByTagHint =>
      'Affiche les pièces ayant au moins un des tags choisis. Se combine avec les filtres de catégorie et d’usage.';

  @override
  String get showAll => 'Tout afficher';

  @override
  String applyTags(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Appliquer $n tags',
      one: 'Appliquer $n tag',
    );
    return '$_temp0';
  }

  @override
  String detailFilterActive(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Filtres, $n appliqués',
      one: 'Filtres, $n appliqué',
    );
    return '$_temp0';
  }

  @override
  String seasonFilterHint(String season) {
    return 'Pièces associées à la saison « $season », ou sans saison définie.';
  }

  @override
  String get readyFilterHint =>
      'Pièces pas encore à laver et absentes du panier à linge. Cela repose sur vos saisies : vérifiez vous-même leur état réel.';

  @override
  String get searchHint => 'Nom, couleur, marque, tag';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String tagFilterSingle(String tag) {
    return 'Tag : $tag';
  }

  @override
  String tagFilterCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tags',
      one: '$n tag',
    );
    return '$_temp0';
  }

  @override
  String get sortStatusShort => 'État';

  @override
  String get sortRecentShort => 'Portées récemment';

  @override
  String get sortMostWornShort => 'Les plus portées';

  @override
  String get sortStatus => 'Tri : État (propres d’abord)';

  @override
  String get sortRecent => 'Tri : Portées récemment';

  @override
  String get sortMostWorn => 'Tri : Les plus portées';

  @override
  String get sortPicker => 'Choisir l’ordre de tri';

  @override
  String sortLabel(String sort) {
    return 'Tri : $sort';
  }

  @override
  String initFailed(String error) {
    return 'Impossible de démarrer l’app.\n$error';
  }

  @override
  String get subTypeTshirt => 'T-shirt';

  @override
  String get subTypeShirt => 'Chemise ou blouse';

  @override
  String get subTypeKnit => 'Pull';

  @override
  String get subTypeSweatshirt => 'Sweat';

  @override
  String get subTypeHoodie => 'Sweat à capuche';

  @override
  String get subTypeSleeveless => 'Débardeur';

  @override
  String get subTypePolo => 'Polo';

  @override
  String get subTypeJeans => 'Jean';

  @override
  String get subTypeSlacks => 'Pantalon habillé';

  @override
  String get subTypeCottonPants => 'Chino';

  @override
  String get subTypeShorts => 'Short';

  @override
  String get subTypeSkirt => 'Jupe';

  @override
  String get subTypeJogger => 'Jogging';

  @override
  String get subTypeLeggings => 'Legging';

  @override
  String get subTypeCoat => 'Manteau';

  @override
  String get subTypePadding => 'Doudoune';

  @override
  String get subTypeJacket => 'Veste';

  @override
  String get subTypeBlazer => 'Blazer';

  @override
  String get subTypeJumper => 'Blouson';

  @override
  String get subTypeCardigan => 'Cardigan';

  @override
  String get subTypeVest => 'Gilet sans manches';

  @override
  String get subTypeDress => 'Robe';

  @override
  String get subTypeJumpsuit => 'Combinaison';

  @override
  String get subTypeSneakers => 'Baskets';

  @override
  String get subTypeDressShoes => 'Chaussures de ville';

  @override
  String get subTypeBoots => 'Bottes';

  @override
  String get subTypeSandals => 'Sandales ou claquettes';

  @override
  String get subTypeLoafers => 'Mocassins';

  @override
  String get subTypeBackpack => 'Sac à dos';

  @override
  String get subTypeShoulderBag => 'Sac à épaule';

  @override
  String get subTypeToteBag => 'Tote bag';

  @override
  String get subTypeCrossBag => 'Sac bandoulière';

  @override
  String get subTypeClutch => 'Pochette';

  @override
  String get subTypeHat => 'Chapeau';

  @override
  String get subTypeScarf => 'Écharpe ou foulard';

  @override
  String get subTypeBelt => 'Ceinture';

  @override
  String get subTypeGloves => 'Gants';

  @override
  String get subTypeSocks => 'Chaussettes';

  @override
  String get subTypeJewelry => 'Bijoux';

  @override
  String get subTypeWatch => 'Montre';

  @override
  String get subTypeEyewear => 'Lunettes';

  @override
  String get subTypeTie => 'Cravate';

  @override
  String get colorBlack => 'Noir';

  @override
  String get colorWhite => 'Blanc';

  @override
  String get colorGray => 'Gris';

  @override
  String get colorIvory => 'Ivoire';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorCamel => 'Camel';

  @override
  String get colorBrown => 'Marron';

  @override
  String get colorNavy => 'Bleu marine';

  @override
  String get colorBlue => 'Bleu';

  @override
  String get colorSkyblue => 'Bleu ciel';

  @override
  String get colorDenim => 'Denim';

  @override
  String get colorGreen => 'Vert';

  @override
  String get colorKhaki => 'Kaki';

  @override
  String get colorRed => 'Rouge';

  @override
  String get colorBurgundy => 'Bordeaux';

  @override
  String get colorPink => 'Rose';

  @override
  String get colorPurple => 'Violet';

  @override
  String get colorYellow => 'Jaune';

  @override
  String get colorOrange => 'Orange';

  @override
  String get materialCotton => 'Coton';

  @override
  String get materialWool => 'Laine ou maille';

  @override
  String get materialCashmere => 'Cachemire';

  @override
  String get materialDenim => 'Denim';

  @override
  String get materialLeather => 'Cuir';

  @override
  String get materialLinen => 'Lin';

  @override
  String get materialSilk => 'Soie';

  @override
  String get materialSynthetic => 'Technique ou synthétique';

  @override
  String get patternSolid => 'Uni';

  @override
  String get patternStripe => 'Rayures';

  @override
  String get patternCheck => 'Carreaux';

  @override
  String get patternDot => 'Pois';

  @override
  String get patternGraphic => 'Imprimé ou logo';

  @override
  String get patternFloral => 'Fleurs';

  @override
  String get categoryOuter => 'Vestes et manteaux';

  @override
  String get categoryTop => 'Hauts';

  @override
  String get categoryBottom => 'Bas';

  @override
  String get categoryOnepiece => 'Robes';

  @override
  String get categoryShoes => 'Chaussures';

  @override
  String get categoryBag => 'Sacs';

  @override
  String get categoryAccessory => 'Accessoires';

  @override
  String get categoryActivewear => 'Sport';

  @override
  String get categoryEtc => 'Autre';

  @override
  String get categoryUncategorized => 'Sans catégorie';

  @override
  String get bucketOthers => 'Tout le reste';

  @override
  String get seasonSpring => 'Printemps';

  @override
  String get seasonSummer => 'Été';

  @override
  String get seasonAutumn => 'Automne';

  @override
  String get seasonWinter => 'Hiver';

  @override
  String get archiveReasonNone => 'Sans raison';

  @override
  String get archiveReasonSeasonal => 'Hors saison';

  @override
  String get archiveReasonNoLongerOwned => 'Je ne l’ai plus';

  @override
  String get purposeSport => 'Sport';

  @override
  String get purposeDaily => 'Quotidien';

  @override
  String get purposeWork => 'Travail';

  @override
  String get purposeOuting => 'Sortie';

  @override
  String get purposeFormal => 'Habillé';

  @override
  String get purposeTravel => 'Voyage';

  @override
  String get purposeHome => 'À la maison';

  @override
  String get careDryClean => 'Nettoyage à sec';

  @override
  String get careMachine => 'Lavage machine';

  @override
  String get careHandWash => 'Lavage à la main';

  @override
  String get careUnspecified => 'Non précisé';

  @override
  String get washGroupHandCare => 'À la main ou à sec';

  @override
  String get washGroupDenim => 'Denim';

  @override
  String get washGroupLight => 'Blanc et clair';

  @override
  String get washGroupDark => 'Foncé et couleurs';

  @override
  String get washGroupUnsorted => 'Sans couleur définie';

  @override
  String get untitledItem => 'Pièce sans nom';

  @override
  String get autoNameGenericItem => 'Vêtement';

  @override
  String autoNameColorKind(String color, String kind) {
    return '$kind · $color';
  }

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bonjour';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String daysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'il y a $n jours',
      one: 'il y a $n jour',
    );
    return '$_temp0';
  }

  @override
  String get reminderLaundryTitle => 'C’est l’heure de la lessive';

  @override
  String reminderLaundryBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces attendent d’être lavées.',
      one: '$n pièce attend d’être lavée.',
    );
    return '$_temp0';
  }

  @override
  String get reminderWeeklyTitle => 'Le bilan hebdo de votre dressing';

  @override
  String get reminderWeeklyEmptyBody =>
      'Aucune entrée pour l’instant cette semaine. Commencez par ce que vous portez aujourd’hui.';

  @override
  String reminderWeeklyBody(int items, int wears) {
    return 'Cette semaine, pièces portées : $items, nombre total de ports : $wears.';
  }

  @override
  String get reminderUnwornTitle => 'Vous manquez à certaines pièces';

  @override
  String reminderUnwornBody(int days, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pièces n’ont pas été portées',
      one: '$n pièce n’a pas été portée',
    );
    return '$_temp0 depuis plus de $days jours. Et si vous y jetiez un œil ?';
  }

  @override
  String filterOr(String a, String b) {
    return '$a ou $b';
  }

  @override
  String filterColors(String values) {
    return 'Couleur : $values';
  }

  @override
  String filterSeasons(String values) {
    return 'Saison : $values';
  }

  @override
  String filterPurpose(String value) {
    return 'Usage : $value';
  }

  @override
  String filterTags(String values) {
    return 'Tags : $values';
  }

  @override
  String filterQuery(String query) {
    return 'Recherche « $query »';
  }

  @override
  String get iosCameraUsage =>
      'Closetimo utilise l’appareil photo pour photographier vos vêtements et les ajouter à votre dressing. Les photos sont stockées uniquement sur cet appareil.';

  @override
  String get iosPhotoLibraryUsage =>
      'Closetimo a besoin d’accéder à vos photos pour que vous puissiez ajouter des images de vos vêtements à votre dressing. Les photos choisies sont stockées uniquement sur cet appareil.';

  @override
  String get nameKeywordsSubTypes =>
      'tshirt=t-shirt,t-shirts,tee-shirt,tee-shirts,tee shirt,tshirt;shirt=chemise,chemises,chemisier,chemisiers,blouse,blouses;knit=pull,pulls,pull-over,pullover,tricot,col roulé;sweatshirt=sweat,sweats,sweat-shirt,sweatshirt;hoodie=hoodie,hoodies,sweat à capuche,sweats à capuche,pull à capuche;sleeveless=débardeur,débardeurs,caraco,caracos,sans manches;polo=polo,polos;jeans=jean,jeans,pantalon en jean;slacks=pantalon,pantalons,pantalon habillé,pantalon de costume,pantalon à pinces,pantalon de tailleur;cotton_pants=chino,chinos,pantalon en coton,pantalon chino;shorts=short,shorts,bermuda,bermudas;skirt=jupe,jupes,minijupe,mini-jupe;jogger=jogging,joggings,jogger,joggers,pantalon de survêtement,bas de survêtement,pantalon de jogging;leggings=legging,leggings;coat=manteau,manteaux,trench,pardessus,caban,trench-coat,imperméable;padding=doudoune,doudounes,parka,parkas,anorak;jacket=veste,vestes,coupe-vent;blazer=blazer,blazers,veste de costume;jumper=blouson,blousons,bomber,bombers;cardigan=cardigan,cardigans,gilet en laine,gilet,gilets;vest=gilet sans manches,veste sans manches,gilet de costume,doudoune sans manches;dress=robe,robes;jumpsuit=combinaison,combinaisons,combi,combishort,salopette,salopettes;sneakers=basket,baskets,sneaker,sneakers,tennis;dress_shoes=chaussures de ville,derbies,derby,richelieu,richelieus,escarpin,escarpins,talons;boots=botte,bottes,bottine,bottines,boots;sandals=sandale,sandales,claquette,claquettes,tong,tongs,mules,mule;loafers=mocassin,mocassins;backpack=sac à dos,sacs à dos;shoulder_bag=sac à épaule,sac épaule,sac porté épaule;tote_bag=tote bag,tote,cabas;cross_bag=sac bandoulière,sac à bandoulière,besace,sacoche;clutch=pochette,pochettes;hat=chapeau,chapeaux,casquette,casquettes,bonnet,bonnets,bob,béret;scarf=écharpe,écharpes,foulard,foulards;belt=ceinture,ceintures;gloves=gant,gants,moufles;socks=chaussette,chaussettes;jewelry=bijou,bijoux,collier,colliers,bague,bagues,bracelet,bracelets,boucles d\'oreilles,boucles d’oreilles;watch=montre,montres;eyewear=lunettes,lunettes de soleil;tie=cravate,cravates,nœud papillon,noeud papillon';

  @override
  String get nameKeywordsColors =>
      'black=noir,noire,noirs,noires;white=blanc,blanche,blancs,blanches;gray=gris,grise,grises,anthracite;ivory=ivoire,écru,écrue,crème,blanc cassé;beige=beige,beiges,sable;camel=camel;brown=marron,marrons,brun,brune,bruns,brunes,chocolat;navy=marine,bleu marine,bleu foncé,bleu nuit;blue=bleu,bleue,bleus,bleues,cobalt;skyblue=bleu ciel,bleu clair;denim=denim,bleu jean;green=vert,verte,verts,vertes;khaki=kaki,olive,vert olive,vert kaki;red=rouge,rouges;burgundy=bordeaux,lie de vin,rouge bordeaux;pink=rose,roses,fuchsia;purple=violet,violette,violets,violettes,mauve,lavande,lilas;yellow=jaune,jaunes,moutarde;orange=orange,oranges';

  @override
  String get nameKeywordsMaterials =>
      'cotton=coton;wool=laine,mérinos,maille;cashmere=cachemire;denim=denim,jean;leather=cuir,daim,suède;linen=lin;silk=soie,satin;synthetic=synthétique,nylon,polyester,polaire,gore-tex,élasthanne,acrylique,simili cuir,similicuir';

  @override
  String get nameKeywordsPatterns =>
      'solid=uni,unie,unis,unies;stripe=rayé,rayée,rayés,rayées,rayures,marinière;check=carreaux,à carreaux,écossais,écossaise,vichy,tartan,pied-de-poule;dot=pois,à pois;graphic=imprimé,imprimée,graphique,logo;floral=fleuri,fleurie,fleuris,fleuries,fleurs,floral,florale';

  @override
  String get laundryTip1 =>
      'Lavez le lin à l’eau froide pour protéger ses fibres naturelles.';

  @override
  String get laundryTip2 =>
      'Lavez les mailles en cachemire à la main, puis séchez-les à plat à l’ombre.';

  @override
  String get laundryTip3 =>
      'Retournez le denim sur l’envers et lavez-le à froid pour ralentir la décoloration.';

  @override
  String get laundryTip4 =>
      'Pour les chemisiers en soie, le plus sûr est un lavage à la main avec une lessive douce.';

  @override
  String get laundryTip5 =>
      'Séparez les vêtements foncés par couleur et lavez-les à part la première fois.';

  @override
  String get laundryTip6 =>
      'En fin de saison, faites nettoyer à sec vos manteaux en laine et rangez-les dans un endroit aéré.';

  @override
  String get laundryTip7 =>
      'Sécher brièvement les t-shirts blancs au soleil peut aider à préserver leur éclat.';

  @override
  String get laundryTip8 =>
      'Lavez à part les textiles épais comme les serviettes et le linge de lit pour limiter les frottements.';

  @override
  String get laundryTip9 =>
      'Un essorage un peu plus court ménage vos vêtements.';

  @override
  String get laundryTip10 =>
      'Aérez vos vêtements 30 minutes avant de les ranger pour éviter que les odeurs s’installent.';
}
